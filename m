Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827109;
	b=koNvqp4zqMoBbOZBRUGFWTXIZCZxJMQTrUBIBJOgiAHBGGPGlDv4+6FHnYh9tmL44gUI
	 RWlmoOJWykFW/Z90Or06RpF1/xu2OhXNgMR1lOJ//t1GvukJ4HRM6c0reXAaWu1/v90ms
	 vOOEO1NYUqaQ0y9IDG9sbyHYKbTsBVZa5rEfn7sXX9hnlwSK9rBCZvvsDNa9KX090aL5u
	 LWal0ODvE2CgGih0VUW9LA8yzxPDHF4EfqFw9RTerlCAL0y0Zs109tmSw/LbASRpwRrYp
	 bPlYTVbL7XSU9YkGjDm5+MPXruCZXyZZxJUTdzKNYrrlwLTbzrKDtidjVo9x4bQSsxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827109;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=CbPUMRxKBuPyX28cCFanC5RbquENH7mNLiYgZBXprPc=;
	b=QwXUNzVugPH8VMShqJ1fbSeSlPFExqk8KvWjhvsb+FInnn+lT57LmjoeNm5v3Sgz8kRX
	 kl6hMUgIfl8rP7uIZqMR7sfBLtGyb/6vd0+yTIsTqi4fQ65CsApiEFQtdzxxJVsLHNhEi
	 6P9VPk6HSBr244Zh1hPgj8T7oOT6KHHhLbV/nGX1FS6UjItKJUyhzHpzvuJZ3196C99YS
	 mkOzn0Tb8D8K35FKK925jl/aLb/BMXS56N+3+9NzS6p4E0/+hn8WkcL2BWM/3S21yidjN
	 JII6aPL8OHDmWJokUqwu5U7Ri9t+BuQxQhC/B12pNm0kngmW1eGAjOiK1nK2nv0BZaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7611A606A31F;
	Fri,  1 Jan 2027 18:11:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D64A1F000CA;
	Fri,  1 Jan 2027 18:11:46 +0000 (UTC)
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
Subject: [PATCH v2 01/32] badblocks: convert sectors to block units in _badblocks_set()
Date: Sat,  2 Jan 2027 02:11:10 +0800
Message-ID: <20270101181141.463524-2-colyli@fygo.io>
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

MD can reload the bad block log while a member is recording an I/O
error. If the two endpoints use different shifts, the block count
can wrap or include unrelated blocks. Check bb->shift and convert
both endpoints under the write seqlock so that the range and the
table use the same block size.

Fixes: 1726c7746783 ("badblocks: improve badblocks_set() for multiple ranges handling")
Cc: <stable@vger.kernel.org> # 6.7+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 40 ++++++++++++++++++++--------------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 1d7f14c1d747..eae1523e91b3 100644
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
 
-	if (bb->shift < 0)
-		/* badblocks are disabled */
-		return false;
-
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
+	write_seqlock_irqsave(&bb->lock, flags);
+	if (bb->shift < 0) {
+		write_sequnlock_irqrestore(&bb->lock, flags);
+		return false;
 	}
 
-	write_seqlock_irqsave(&bb->lock, flags);
+	/*
+	 * Convert the requested sector range to block units according
+	 * to the badblocks block size. Include every block touched by
+	 * the requested range.
+	 */
+	bb_start = s >> bb->shift;
+	bb_length = ((s + sectors - 1) >> bb->shift) - bb_start + 1;
 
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

