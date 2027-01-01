Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827112;
	b=pnaViMNxOltymqt52NyaSXFqK+hE2QC4rogpZ4M5Jf65UzNF76dwUfA2uMGgfByflOJS
	 /uLZroYxee2I6ZihfIfG7InrGmxHgT3YLEgYZP1xeE0KT7fsktIopZOC4OkiHuUkakmKs
	 GAvwV4L1CtQvERfdeXuwTNnRvU+EyEBj52F+VlYn271Iv+YG6MoL6jPTcCGfr+qxZIXAO
	 mEQTyd9HOc0jcwM9m2T1MR6OxxPIsx32BB7CCUOFKE5slQKAqXK8Mtx96UvZoR4naAIw7
	 vJMZq/KRZfixsINe0+934wxATItMftNBNrAiMeUHi3nQ3DW7jrLz8oRfDUE3erbw5iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827112;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=p3sGNFL0HCg5hnn8iS4TVxZbSnWzZUBzw27zV60uUf0=;
	b=x0ueKyDdmQEfP2sRbXgjGgx+59c0LcT9rOu6aj4t4ARwVXBpm2nAmjJ1Gs+PBdsbX+Tt
	 BrHuuSz1lkexF/tQZmByaUdo4pUm825aDt6at33T9rGhKGYXTXZ+MRN+Nfaq64E665wbu
	 g9ntRQO6vumYj+sk5WpVj2ggXF7Rk8A0BlADMqKPsZdtSp5MdvlHmKaG9CCueis7+hLZI
	 2U+NKmgDIwfOBWlGqceYH4OKsNIIvTMai+zO5yQ/6Jg24GIu9/i6nGYU2zv6zbznSY7BF
	 3EWHIa+XcTbufy1fz5a1kF5s39eoVNOm3TOKBmnZSlftrNProJ9u4zIvu3PWwRp8Llw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FED606A683;
	Fri,  1 Jan 2027 18:11:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB32C1F000C4;
	Fri,  1 Jan 2027 18:11:49 +0000 (UTC)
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
Subject: [PATCH v2 02/32] badblocks: convert sectors to block units in _badblocks_clear()
Date: Sat,  2 Jan 2027 02:11:11 +0800
Message-ID: <20270101181141.463524-3-colyli@fygo.io>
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

_badblocks_clear() can clear the wrong block even when the request is
block-aligned. For example, with bb->shift set to 3 and blocks 1 and
8 marked bad, clearing sectors 8 through 15 should clear block 1.
Instead, the clearing loop treats the request as eight blocks starting
at block 8. It clears block 8 and leaves block 1 marked bad.

The problem is that bb->shift defines the block size used by the
badblocks table, not just an alignment requirement. _badblocks_clear()
discards the results of roundup() and rounddown(), but even using them
would leave the offset and length in sectors rather than blocks.

Only clear blocks fully covered by the request, since sectors outside
the request may still be bad. Convert the sector range to block units
by rounding the start up and the exclusive end down.

When the request covers no complete block, there are two cases.
Both examples assume bb->shift is 3.

1) bb_end < bb_start

   Sectors 2 through 5 lie entirely inside block 0, giving bb_start = 1
   and bb_end = 0. Subtracting bb_start from bb_end would wrap the
   unsigned block count to the maximum value of sector_t. The clearing
   loop could then clear unrelated blocks.

2) bb_end == bb_start

   Sectors 4 through 11 straddle blocks 0 and 1 but cover neither in
   full. Both bb_start and bb_end are 1, so the block count is zero.

Return success in both cases before computing bb_length. Otherwise,
use the block offset and length for overlap and split decisions and
track the remaining range in blocks throughout the clearing loop.

Check bb->shift and convert both endpoints under the write seqlock
so that the range and the table use the same block size.

Fixes: db448eb68629 ("badblocks: improve badblocks_clear() for multiple ranges handling")
Cc: <stable@vger.kernel.org> # 6.7+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 86 ++++++++++++++++++++++++++++++-----------------
 1 file changed, 56 insertions(+), 30 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index eae1523e91b3..8c97f1f85cd7 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1048,62 +1048,88 @@ static int front_splitting_clear(struct badblocks *bb, int prev,
 /* Do the exact work to clear bad block range from the bad block table */
 static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 {
 	struct badblocks_context bad;
 	int prev = -1, hint = -1;
+	sector_t bb_start, bb_end, bb_length;
 	sector_t len = 0;
 	int cleared = 0;
 	u64 *p;
 
-	if (bb->shift < 0)
-		/* badblocks are disabled */
-		return false;
-
 	if (sectors == 0)
 		/* Invalid sectors number */
 		return false;
 
-	if (bb->shift) {
-		sector_t target;
+	write_seqlock_irq(&bb->lock);
+	if (bb->shift < 0) {
+		/* badblocks are disabled */
+		write_sequnlock_irq(&bb->lock);
+		return false;
+	}
 
-		/* When clearing we round the start up and the end down.
-		 * This should not matter as the shift should align with
-		 * the block size and no rounding should ever be needed.
-		 * However it is better the think a block is bad when it
-		 * isn't than to think a block is not bad when it is.
-		 */
-		target = s + sectors;
-		roundup(s, 1 << bb->shift);
-		rounddown(target, 1 << bb->shift);
-		sectors = target - s;
+	/*
+	 * The badblocks table can only clear whole blocks. Round the
+	 * start up and the exclusive end down when converting the
+	 * sector range to block units. Otherwise, clearing a partially
+	 * covered block could make bad sectors outside the requested
+	 * range appear good.
+	 */
+	bb_start = s ? ((s - 1) >> bb->shift) + 1 : 0;
+	bb_end = (s + sectors) >> bb->shift;
+
+	/*
+	 * If the clearing range covers no complete block, the following
+	 * two cases are possible.
+	 * (Assume bb->shift is 3 in both examples)
+	 *
+	 * 1) The converted bb_end < bb_start
+	 *	Sector:     0 1 2 3 4 5 6 7 | 8 9 10 11 12 13 14 15
+	 *	Badblock:  [       0       ] [          1          ]
+	 *	Clear:         [=======]
+	 *		bb_start = ((2 - 1) >> 3) + 1 = 1;
+	 *		bb_end = (2 + 4) >> 3 = 0;
+	 * 2) The converted bb_end == bb_start
+	 *	Sector:     0 1 2 3 4 5 6 7 | 8 9 10 11 12 13 14 15
+	 *	Badblock:  [       0       ] [          1          ]
+	 *	Clear:             [==================]
+	 *		bb_start = ((4 - 1) >> 3) + 1 = 1;
+	 *		bb_end = (4 + 8) >> 3 = 1;
+	 *
+	 * In both cases there is no complete block to clear. Return
+	 * true before calculating bb_length to avoid unsigned
+	 * underflow when bb_end < bb_start.
+	 */
+	if (bb_end <= bb_start) {
+		write_sequnlock_irq(&bb->lock);
+		return true;
 	}
 
-	write_seqlock_irq(&bb->lock);
+	bb_length = bb_end - bb_start;
 
 	bad.ack = true;
 	p = bb->page;
 
 re_clear:
-	bad.start = s;
-	bad.len = sectors;
+	bad.start = bb_start;
+	bad.len = bb_length;
 
 	if (badblocks_empty(bb)) {
-		len = sectors;
+		len = bb_length;
 		cleared++;
 		goto update_sectors;
 	}
 
 
 	prev = prev_badblocks(bb, &bad, hint);
 
 	/* Start before all badblocks */
 	if (prev < 0) {
 		if (overlap_behind(bb, &bad, 0)) {
-			len = BB_OFFSET(p[0]) - s;
+			len = BB_OFFSET(p[0]) - bb_start;
 			hint = 0;
 		} else {
-			len = sectors;
+			len = bb_length;
 		}
 		/*
 		 * Both situations are to clear non-bad range,
 		 * should be treated as successful
 		 */
@@ -1111,19 +1137,19 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 		goto update_sectors;
 	}
 
 	/* Start after all badblocks */
 	if ((prev + 1) >= bb->count && !overlap_front(bb, prev, &bad)) {
-		len = sectors;
+		len = bb_length;
 		cleared++;
 		goto update_sectors;
 	}
 
 	/* Clear will split a bad record but the table is full */
 	if (badblocks_full(bb) && (BB_OFFSET(p[prev]) < bad.start) &&
-	    (BB_END(p[prev]) > (bad.start + sectors))) {
-		len = sectors;
+	    (BB_END(p[prev]) > (bad.start + bad.len))) {
+		len = bb_length;
 		goto update_sectors;
 	}
 
 	if (overlap_front(bb, prev, &bad)) {
 		if ((BB_OFFSET(p[prev]) < bad.start) &&
@@ -1133,11 +1159,11 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 				len = front_splitting_clear(bb, prev, &bad);
 				bb->count += 1;
 				cleared++;
 			} else {
 				/* No space to split, give up */
-				len = sectors;
+				len = bb_length;
 			}
 		} else {
 			int deleted = 0;
 
 			len = front_clear(bb, prev, &bad, &deleted);
@@ -1157,19 +1183,19 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 		cleared++;
 		goto update_sectors;
 	}
 
 	/* Not cover any badblocks range in the table */
-	len = sectors;
+	len = bb_length;
 	/* Clear non-bad range should be treated as successful */
 	cleared++;
 
 update_sectors:
-	s += len;
-	sectors -= len;
+	bb_start += len;
+	bb_length -= len;
 
-	if (sectors > 0)
+	if (bb_length > 0)
 		goto re_clear;
 
 	if (cleared) {
 		badblocks_update_acked(bb);
 		set_changed(bb);
-- 
2.47.3

