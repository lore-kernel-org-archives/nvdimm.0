Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551238;
	b=YtiSaql3TdYTMPOGshb3fLmdtGwZhl+WpBZC2lLnVAb3MWdAx3pTRKnuG3xcmV/2Ghx1
	 pREorVC/j7H7qGP3lTbuQDWAqZq7AQCUWlwgNUrI3UNqtWFr5Xbqw8I8T6Ex6WnBc1k76
	 PZSaxHl7pSy/0vWNLCEV2YxIs5uyZUQn8ENtda50gq0EGfiIsgP2z3o5VpgNeitH7114P
	 Rvg+/FDMjROWfODFMNs32ohUHyvV2Cb/qbOKw2OQQkCzpqYir1tDngoBfxNqzshtEQJHs
	 6E02H36fI3BwUCJ+mt6bc/ZS6ohFyBxx2Vf9yNNaGMNMhdMsRwoklxqGi7TxRE6lT7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551238;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=QyZXzf4gNRQZvIxq+R5r2RKYrNmQxdq4dFJfuaXI9oc=;
	b=ig36m4DzZ68hZhRva2P+HSkdCJw3c0W+6tVlS/MHW+TnZN21NvdnDpWDj+lErLl76koA
	 szt2ivpCZ7hVbaXTnuata+GfpyYT8GxUSf3veRZgYCT2/FeBTL8Uv15ZyYZ9M7Lyk3vbN
	 tMNPhOBtdQ7WqQi5IzYB0OpSqr7ObvT3iKDaxGWzb/hGWQSEGWKJnsanJxFaeS99terBb
	 YUs6UliD+mqgqOelOlDM4lLM23/tqIthscjmL0l+FI/091mxhhRf/Kxn4bLiNizzfLAcj
	 0hHNXcT+W1Brn4IhgZBJ2wEPtQk5+ws6nzGJt3jUZNtYBPkpziwwAMQ/b6iM1HEt9lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209DA606A335;
	Tue, 29 Dec 2026 13:33:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99B881F000D9;
	Tue, 29 Dec 2026 13:33:53 +0000 (UTC)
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
Subject: [PATCH 01/25] badblocks: convert sectors to block units in _badblocks_set()
Date: Tue, 29 Dec 2026 21:33:19 +0800
Message-ID: <20261229133343.253158-2-colyli@fygo.io>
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

The badblocks API takes ranges in sectors, but bb->shift defines the
block size used by the badblocks table. When bb->shift is positive,
each block spans 1 << bb->shift sectors. The table stores both the
offset and the length in units of these blocks.

_badblocks_set() treats bb->shift only as an alignment requirement.
It calls rounddown() and roundup() but discards their results. Even
if it used the rounded values, the offset and length would still be
in sectors.

For example, with bb->shift set to 3, sectors 10 through 24 touch
blocks 1 through 3. _badblocks_set() stores offset 10 and length 15.
Rounding alone would give offset 8 and length 24, still in sectors.
The table needs offset 1 and length 3 in blocks. MD copies the offset
and length directly from the table to its bad block log, so it records
the wrong range.

Since the table can only mark whole blocks bad, include every block
touched by the request, even if only partially covered. Shift the
first and last sector numbers by bb->shift to get their block numbers
and count both endpoints. Use block units throughout the insertion
loop. With a zero shift, the offset and length are unchanged.

Fixes: 1726c7746783 ("badblocks: improve badblocks_set() for multiple ranges handling")
Cc: <stable@vger.kernel.org> # 6.7+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 1d7f14c1d747..943ca4f05ffb 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -841,37 +841,37 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 {
 	int len = 0, added = 0;
 	struct badblocks_context bad;
 	int prev = -1, hint = -1;
 	unsigned long flags;
+	sector_t bb_start, bb_length;
 	u64 *p;
 
 	if (bb->shift < 0)
 		/* badblocks are disabled */
 		return false;
 
 	if (sectors == 0)
 		/* Invalid sectors number */
 		return false;
 
-	if (bb->shift) {
-		/* round the start down, and the end up */
-		sector_t next = s + sectors;
-
-		rounddown(s, 1 << bb->shift);
-		roundup(next, 1 << bb->shift);
-		sectors = next - s;
-	}
+	/*
+	 * Convert the requested sector range to block units according
+	 * to the badblocks block size. Include every block touched by
+	 * the requested range.
+	 */
+	bb_start = s >> bb->shift;
+	bb_length = ((s + sectors - 1) >> bb->shift) - bb_start + 1;
 
 	write_seqlock_irqsave(&bb->lock, flags);
 
 	bad.ack = acknowledged;
 	p = bb->page;
 
 re_insert:
-	bad.start = s;
-	bad.len = sectors;
+	bad.start = bb_start;
+	bad.len = bb_length;
 	len = 0;
 
 	if (badblocks_full(bb))
 		goto out;
 
@@ -917,12 +917,12 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 
 		if (!can_front_overwrite(bb, prev, &bad, &extra)) {
 			if (extra > 0)
 				goto out;
 
-			len = min_t(sector_t,
-				    BB_END(p[prev]) - s, sectors);
+			len = min_t(sector_t, BB_END(p[prev]) - bb_start,
+				    bb_length);
 			hint = prev;
 			goto update_sectors;
 		}
 
 		len = front_overwrite(bb, prev, &bad, extra);
@@ -948,14 +948,14 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 	bb->count++;
 	added++;
 	hint = ++prev;
 
 update_sectors:
-	s += len;
-	sectors -= len;
+	bb_start += len;
+	bb_length -= len;
 
-	if (sectors > 0)
+	if (bb_length > 0)
 		goto re_insert;
 
 	/*
 	 * Check whether the following already set range can be
 	 * merged. (prev < 0) condition is not handled here,
@@ -973,11 +973,11 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 			badblocks_update_acked(bb);
 	}
 
 	write_sequnlock_irqrestore(&bb->lock, flags);
 
-	return sectors == 0;
+	return bb_length == 0;
 }
 
 /*
  * Clear the bad block range from bad block table which is front overlapped
  * with the clearing range. The return value is how many sectors from an
-- 
2.47.3

