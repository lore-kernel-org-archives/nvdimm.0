Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551318;
	b=vBrlMCgI6Av9tn5ufXl92nicLgJsM7LGwj0fjnXNTCDsrUu2g1PUadcFZZd570nJb5YB
	 BnebP4beMgu5HyItWINxerHvbv/08Iu6Lyuu7XjbDsY7l76Q7z9Tc/rP/gASPnnNQ96e9
	 HMUAr2KdhApbb6cEgXmdQ4CWsvMcHszfPCBWXtiBwegJXRLSCfhC+JszRuvpl5ITmx0xF
	 JPJ9/BDvTul8h8ed4gf+jqXwavSIt60POWZNc8+jqMatLlFgwGTMReaG8lxiEav5zGS4q
	 j+bmBj9dcKMH0Ji6RDQjYIuWPzVYVMiZ6ywYNNjb6Wwvlrpu0fdiBgbLNmcrJohNmZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551318;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=c/IDBOIRpL79+fbN/3JBrEt2bsQC+3tCDJX1W1pRK5A=;
	b=Pwy+syl3PwqJbjsHl2+i8x1UnAv0cQDTvYQPxxn+gicUpUPsEi1HBVAvS2sqx2tiL098
	 7QTCVt3SkDRNgltoD7oAYeQAl/FDoZlciQaPvamBycruOkf4NWYEGEQ28khn5xLPiKxWM
	 wnWggcl7nlBh/RyOD74swQ4NbxH/clKcdhRhLjHN9hM8/LV8hYfKhoZ8vJ7vucsKVjBHa
	 1Vgo6fm5xxuflpJDpsUcV3/q7sE5jDapvXb5BjnLyETq9/2nJa+1m3bakwWYa370q7K8X
	 d0kBJdAm7SCfmEZYoNAvry4mj1xVN18iW6rfVHdiJxUEsy0dAiQVQiZKphNCf15pVkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BFC606A685;
	Tue, 29 Dec 2026 13:35:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFA0E1F000DC;
	Tue, 29 Dec 2026 13:35:12 +0000 (UTC)
From: Coly Li <colyli@fygo.io>
To: linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	nvdimm@lists.linux.dev
Cc: Jens Axboe <axboe@kernel.dk>,
	NeilBrown <neil@brown.name>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Zheng Qixing <zhengqixing@huawei.com>,
	Vishal Verma <vishal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 21/25] badblocks: avoid marking the table changed for a no-op front merge
Date: Tue, 29 Dec 2026 21:33:39 +0800
Message-ID: <20261229133343.253158-22-colyli@fygo.io>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229133343.253158-1-colyli@fygo.io>
References: <20261229133343.253158-1-colyli@fygo.io>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

_badblocks_set() increments added in two cases where neither the
recorded bad ranges nor their acknowledgment states change:

1) front_combine() merges two existing records covering adjacent
   ranges with the same ACK state without processing the request.
2) front_merge() returns the number of overlapping blocks without
   modifying the record when the request starts within its range
   and has the same ACK state.

If the entire request is already covered, setting bb->changed in
these cases can cause MD to rewrite the bad block log unnecessarily.

This patch removes the increment after front_combine() and increments
added only if front_merge() changes the record. The returned length
still advances the request past the overlap.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 0b53c6af4305..56cb87e61db0 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -915,22 +915,36 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 		added++;
 		hint = ++prev;
 		goto update_sectors;
 	}
 
-	/* in case p[prev-1] can be merged with p[prev] */
+	/*
+	 * Increment 'added' only when the recorded bad ranges or
+	 * their acknowledgment states change. Merging existing
+	 * records alone does not change the recorded bad ranges.
+	 */
 	if (can_combine_front(bb, prev, &bad)) {
 		front_combine(bb, prev);
 		bb->count--;
-		added++;
 		hint = prev;
 		goto update_sectors;
 	}
 
 	if (can_merge_front(bb, prev, &bad)) {
+		u64 old = p[prev];
+
 		len = front_merge(bb, prev, &bad);
-		added++;
+		/*
+		 * If the request starts in p[prev] and has the same ACK
+		 * state, front_merge() returns the number of overlapping
+		 * blocks without modifying p[prev]. In this case, avoid
+		 * incrementing 'added'. Otherwise, bb->changed may be
+		 * unnecessarily set even when the entire request is
+		 * already covered by existing bad block records.
+		 */
+		if (p[prev] != old)
+			added++;
 		hint = prev;
 		goto update_sectors;
 	}
 
 	if (overlap_front(bb, prev, &bad)) {
-- 
2.47.3

