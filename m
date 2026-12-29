Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551291;
	b=i2KK0b+POCUilRRecnnniBlelMATxiLYoaHm0uJ1pGib343EuX2ah+ftoP8f2t18QpLw
	 GsorhFNpBUXfaFVvh96cKHsYX2eW0ubrUazAitlxfBt3paLnulzxe23zqxzURjCcBJdVh
	 6rPW8+7ahugHY2n43FF1HC9ZLSeI3NMbb2lk7q0tcULgWMa9BscresNGCT9c6NAdjJAqR
	 Bcp6SyXgQ/gPd8zcJRtuiIChoSQi1L/jU4xVVebSV55RmagtcnjTeOlWaODxFMyjU+AY2
	 G9AcyEB1cJE21kjFFVX0lGv4jtVkYSz0lL0UvGxU778ARF2FdVxgpv3TYdszHST7BEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551291;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=QzM0eJjz2hBY9K+jRCrPEEvjZUKC9jNFynhnJ+s0d2I=;
	b=poHylPtrOoISKQ5H4wy20lWnw0jBRfdc6Tx3EcqDP1zngPKBjJeToPQ8FVoDGvaq3rk7
	 6z6ynJuGUiOi+XTD3aZ6pnmVCBUqf1HcrzxMazrQGDGEtFuI8Y7NwNN4J/Mwf3ognC4lV
	 nfTtSYV4yAH7X864wE57QgJe7xEFi7wTqimoPTLSqmTmvrg8TA0kb70SUGiSPhsEEh/fk
	 13Z/phDnIQivCi4xe+u8W9aKSTY4no4OSDepnhLXGjskpI6UHyzloTUEG7obg2LAeQdVu
	 /KAN32g64JRdRbKjVBYTlRdTwoSck2nsdpfys53A8Wuru56G4pSFKlaxBRGk6GeMQOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD855606A68E;
	Tue, 29 Dec 2026 13:34:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2B771F000E4;
	Tue, 29 Dec 2026 13:34:47 +0000 (UTC)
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
Subject: [PATCH 15/25] badblocks: avoid setting unacked_exist for an ignored request
Date: Tue, 29 Dec 2026 21:33:33 +0800
Message-ID: <20261229133343.253158-16-colyli@fygo.io>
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

_badblocks_set() can merge two acknowledged records covering adjacent
ranges before processing an unacknowledged request. The merge increments
added even if the resulting range already covers the entire request.

In that case, _badblocks_set() ignores the request to preserve the
existing acknowledgment. Since added is nonzero, the exit path
still sets bb->unacked_exist even when all records are acknowledged.

Only insert_at() can introduce the first unacknowledged record into
the badblocks table. Merging records preserves their ACK state, and
overwriting a record can only change its state from unacknowledged
to acknowledged.

This patch moves the flag update to insert_at(). Set bb->unacked_exist
only when inserting an unacknowledged record and the flag is clear.

Fixes: 1726c7746783 ("badblocks: improve badblocks_set() for multiple ranges handling")
Cc: <stable@vger.kernel.org> # 6.7+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 6024b35709d3..73659ef61eb7 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -787,8 +787,11 @@ static int insert_at(struct badblocks *bb, int at, struct badblocks_context *bad)
 	len = min_t(sector_t, bad->len, BB_MAX_LEN);
 	if (at < bb->count)
 		memmove(p + at + 1, p + at, (bb->count - at) * 8);
 	p[at] = BB_MAKE(bad->start, len, bad->ack);
 
+	if (!bad->ack && !bb->unacked_exist)
+		bb->unacked_exist = 1;
+
 	return len;
 }
 
@@ -985,12 +988,10 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 	if (added) {
 		set_changed(bb);
 
-		if (!acknowledged)
-			bb->unacked_exist = 1;
-		else
+		if (acknowledged)
 			badblocks_update_unacked(bb);
 	}
 
 	write_sequnlock_irqrestore(&bb->lock, flags);
 
 	return bb_length == 0;
-- 
2.47.3

