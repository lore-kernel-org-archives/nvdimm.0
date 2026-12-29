Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551245;
	b=hVFDZymKWjmP43STVKVyV/gj5ozhaPUFbem3jcnO+JKlZB+pgHqUN5eEDlbMfrBRjfPu
	 hx3dEFm+ZHVtDpUrdveIW3UKg++LkwCZZv1pl7p0t1fu3G/e2tBVzMw5MqUiICM8IZea/
	 FeDlVTRnuN1Jc5WT+DWOVfJxuqNYWm9CzE5y8u3BgEc6obow4sCF4jaz9U80//rmYDtdO
	 17Z+mjW/rxUse/5/zHwYJ3AfsOnleNEWyxCjk3gv4uQgHBjdNAzTWp42aDJy1XhDKQoY0
	 npxA4IXFlQtxJBOHXoGcNPeQ4EkbAU9lqYrYaopqOtly2KPWIU8a0bNzS2blhuLzuZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551245;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Oqoilu364hknnM1H7Uc35EMaSO6KIoT0xEMNPwY6UAc=;
	b=cEm1MDoQH3B3HUc7at4OhRS0llbUP7Qe4DKjIsU7akkKEAh7Q+mf+pD+qW/bqgAMPWwI
	 GPMRBCbTnEoHZWpbeMyAAFOQW5RXZ0CC2zp4BzjDwKxQUX5fPiXxc7IO74TfmwivLVulk
	 lgOLz7aZTtldhqGrXeGekh0jPgq3pxNUtdkPDRrsTmyzG4fXP9Nd6HL3+qOB8qOhabJ57
	 pflcqmlQHW6vwuhIrCyspukOiCWglTOmnukJYfvMwfHNJ8HUv5jb3z4lYhzQb8IAztTbA
	 f2JBt9NabGQEBakGH2iyzZLmJQNMIHZsJaL70bSaiGb6OdELd87FNA595XhtVU2w0wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A009606A335;
	Tue, 29 Dec 2026 13:34:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A02A1F000D9;
	Tue, 29 Dec 2026 13:34:01 +0000 (UTC)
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
Subject: [PATCH 03/25] badblocks: convert sectors to block units in badblocks_check()
Date: Tue, 29 Dec 2026 21:33:21 +0800
Message-ID: <20261229133343.253158-4-colyli@fygo.io>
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

Callers of badblocks_check() specify the range to check in sectors
and expect the first overlapping bad range in sectors as well. The
badblocks table, however, stores offsets and lengths in blocks.
bb->shift defines the block size, not just the alignment of the
request. When bb->shift is positive, each block spans 1 << bb->shift
sectors, so the lookup needs a unit conversion in both directions.

badblocks_check() discards the results of rounddown() and roundup().
Even using the rounded values would still leave the search range in
sectors. The lookup can therefore miss a bad block, and when it does
find an overlap, it returns the block offset and block count directly
to the caller.

For example, with bb->shift set to 3, sectors 10 through 24 touch
blocks 1 through 3. If only block 3 is bad, searching blocks 10
through 24 misses it. Although the request overlaps just one sector
of block 3, badblocks_check() must report the entire bad range as
start sector 24 and length 8, not block offset 3 and length 1.

Convert the first and last sector numbers of the request to block
numbers and include both in the search so that even partially
covered blocks are checked.

Keep _badblocks_check() in block units throughout the search. After
a successful seqlock read, convert the start and length of the first
overlapping record back to sectors for both acknowledged and
unacknowledged results.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Fixes: 3ea3354cb9f0 ("badblocks: improve badblocks_check() for multiple ranges handling")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 65 +++++++++++++++++++++++++++--------------------
 1 file changed, 37 insertions(+), 28 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 9e09701b0a43..7c6956be8dcc 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1203,54 +1203,55 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 
 	return true;
 }
 
 /* Do the exact work to check bad blocks range from the bad block table */
-static int _badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
-			    sector_t *first_bad, sector_t *bad_sectors)
+static int _badblocks_check(struct badblocks *bb, sector_t bb_start,
+			    sector_t bb_length,
+			    sector_t *first_bad, sector_t *bad_blocks)
 {
 	int prev = -1, hint = -1, set = 0;
 	struct badblocks_context bad;
 	int unacked_badblocks = 0;
 	int acked_badblocks = 0;
 	u64 *p = bb->page;
 	sector_t len;
 	int rv;
 
 re_check:
-	bad.start = s;
-	bad.len = sectors;
+	bad.start = bb_start;
+	bad.len = bb_length;
 
 	if (badblocks_empty(bb)) {
-		len = sectors;
+		len = bb_length;
 		goto update_sectors;
 	}
 
 	prev = prev_badblocks(bb, &bad, hint);
 
 	/* start after all badblocks */
 	if ((prev >= 0) &&
 	    ((prev + 1) >= bb->count) && !overlap_front(bb, prev, &bad)) {
-		len = sectors;
+		len = bb_length;
 		goto update_sectors;
 	}
 
 	/* Overlapped with front badblocks record */
 	if ((prev >= 0) && overlap_front(bb, prev, &bad)) {
 		if (BB_ACK(p[prev]))
 			acked_badblocks++;
 		else
 			unacked_badblocks++;
 
-		if (BB_END(p[prev]) >= (s + sectors))
-			len = sectors;
+		if (BB_END(p[prev]) >= (bb_start + bb_length))
+			len = bb_length;
 		else
-			len = BB_END(p[prev]) - s;
+			len = BB_END(p[prev]) - bb_start;
 
 		if (set == 0) {
 			*first_bad = BB_OFFSET(p[prev]);
-			*bad_sectors = BB_LEN(p[prev]);
+			*bad_blocks = BB_LEN(p[prev]);
 			set = 1;
 		}
 		goto update_sectors;
 	}
 
@@ -1260,20 +1261,20 @@ static int _badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 		hint = prev + 1;
 		goto update_sectors;
 	}
 
 	/* not cover any badblocks range in the table */
-	len = sectors;
+	len = bb_length;
 
 update_sectors:
 	/* This situation should never happen */
-	WARN_ON(sectors < len);
+	WARN_ON(bb_length < len);
 
-	s += len;
-	sectors -= len;
+	bb_start += len;
+	bb_length -= len;
 
-	if (sectors > 0)
+	if (bb_length > 0)
 		goto re_check;
 
 	if (unacked_badblocks > 0)
 		rv = -1;
 	else if (acked_badblocks > 0)
@@ -1287,22 +1288,24 @@ static int _badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 /**
  * badblocks_check() - check a given range for bad sectors
  * @bb:		the badblocks structure that holds all badblock information
  * @s:		sector (start) at which to check for badblocks
  * @sectors:	number of sectors to check for badblocks
- * @first_bad:	pointer to store location of the first badblock
- * @bad_sectors: pointer to store number of badblocks after @first_bad
+ * @first_bad:	pointer to store the first bad range's start sector
+ * @bad_sectors: pointer to store the length of that range in sectors
  *
  * We can record which blocks on each device are 'bad' and so just
  * fail those blocks, or that stripe, rather than the whole device.
  * Entries in the bad-block table are 64bits wide.  This comprises:
  * Length of bad-range, in sectors: 0-511 for lengths 1-512
  * Start of bad-range, sector offset, 54 bits (allows 8 exbibytes)
- *  A 'shift' can be set so that larger blocks are tracked and
- *  consequently larger devices can be covered.
  * 'Acknowledged' flag - 1 bit. - the most significant bit.
  *
+ * When bb->shift is positive, the table stores both the start offset
+ * and length in badblock units rather than sectors. Each badblock
+ * spans 1 << bb->shift sectors, allowing larger devices to be covered.
+ *
  * Locking of the bad-block table uses a seqlock so badblocks_check
  * might need to retry if it is very unlucky.
  * We will sometimes want to check for bad blocks in a bi_end_io function,
  * so we use the write_seqlock_irq variant.
  *
@@ -1319,30 +1322,36 @@ static int _badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
  * plus the start/length of the first bad section we overlap.
  */
 int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 			sector_t *first_bad, sector_t *bad_sectors)
 {
+	sector_t bb_start, bb_length;
 	unsigned int seq;
 	int rv;
 
 	WARN_ON(bb->shift < 0 || sectors == 0);
 
-	if (bb->shift > 0) {
-		/* round the start down, and the end up */
-		sector_t target = s + sectors;
-
-		rounddown(s, 1 << bb->shift);
-		roundup(target, 1 << bb->shift);
-		sectors = target - s;
-	}
+	/*
+	 * Convert the sector range to badblock block size units.
+	 * Round the start down to the first badblock block size boundary
+	 * and round the length from that boundary up to include every
+	 * badblock block touched by the original sector range.
+	 */
+	bb_start = s >> bb->shift;
+	bb_length = ((s + sectors - 1) >> bb->shift) - bb_start + 1;
 
 retry:
 	seq = read_seqbegin(&bb->lock);
-	rv = _badblocks_check(bb, s, sectors, first_bad, bad_sectors);
+	rv = _badblocks_check(bb, bb_start, bb_length, first_bad, bad_sectors);
 	if (read_seqretry(&bb->lock, seq))
 		goto retry;
 
+	if (rv) {
+		*first_bad <<= bb->shift;
+		*bad_sectors <<= bb->shift;
+	}
+
 	return rv;
 }
 EXPORT_SYMBOL_GPL(badblocks_check);
 
 /**
-- 
2.47.3

