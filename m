Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827195;
	b=p0YehOUE2ZwaSbsuLC8Hxb4T6BIbIWh4tSFGDenMylWqC9HfYHdIF8xuKXUkdEV2CwS/
	 l4jlgAdE66b2lnuT0GPlciZroNEnbRfN4IBoHxhnWiNVaLP9rRZnsH+g10btfZ+toIWdx
	 OVYJR7ShHLoAC+R9xBvhl3nL4xbCEcC7/O0uJIZC2G9lGGi0nAvqqJwlDa6k+6am0wIsz
	 yKsLdS4i1n2/bh7Cy9L7oRQYr/kdXBkpPlM0oafYMDtxVHzQ1g7ShhRLYwGYRnzNSmLPH
	 Nb9NdaBMYo378PQ0l+9VbCo5qE7wb0V64abOZi9gzRb9WR/IZhl5r0HW9Lt0uanW2Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827195;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=1FSRuMFNtHFc4Y2ZfitSN9DuU7VuSAYBpCVAjQD/KHs=;
	b=Svs9cSR4Hu737jj7lAHqiABdxyjxBTIFF1Fj5qia14rGcnEJitOyQiKPnsFySDrfzzi/
	 2/TwUMxrWXl8dtrZHG0JbOW7YOZnmwz3yDq8+lobFumjLP+h6wweqY92S4FSUorJUVZAa
	 LqHLz0fq14SWgWTU2EyaurQZM5/aDFZnW3eHyuNUEW+d05lV4S28USdbjUv1DLI8D4Yym
	 qojNu2ktJwxkJMYrMaJyU0Cs0fMfSkPTTlwRhm4OzuwdXC0EyDZI4dDkjt8enrIpIiHEo
	 qB/ZDfoWPZj8vUVi16avEr8g5c1FWVoD6ICxHUZM78jYf4UsRvpT1c60+/8SGuIxwog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2917606A689;
	Fri,  1 Jan 2027 18:13:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5F71F000C4;
	Fri,  1 Jan 2027 18:13:12 +0000 (UTC)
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
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Hannes Reinecke <hare@kernel.org>
Subject: [PATCH v2 28/32] badblocks: avoid marking the table changed for a no-op front merge
Date: Sat,  2 Jan 2027 02:11:37 +0800
Message-ID: <20270101181141.463524-29-colyli@fygo.io>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101181141.463524-1-colyli@fygo.io>
References: <20270101181141.463524-1-colyli@fygo.io>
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
index 90f5b55ec880..a9b2d2c7b70a 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -938,22 +938,36 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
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

