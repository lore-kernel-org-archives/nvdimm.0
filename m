Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827131;
	b=yOOnhhimnDRNDVFLGC0Mswyv5chpSkDj/Fn1G+S+G7wg0tzbkeJsU4QkqG9MpIpy+wf4
	 2vgW+vum3rumgjpql9i9JiX1LYb5AXvj+7SO4C0S1Aw3j99i9UFE34F55nuzxIfmOX+N3
	 RRy2anmkTaWudayClbv2OcLMwOXxW5EEaxeLEVPAuD7BY8kw7l2D7nJtyZZCKFNwOCkK6
	 VFO0Cy1GyDHlCWmuykbZIlPIt5grq8+ScLfuAMRNkLS72ZufnywV8IBUJTPGfDhZBnrTC
	 34ObInajaKrLJBZqp/MXBH7OKniW2Be5k9DlbT6L/LSZYD38AGLSvOCS8wRD68c/1bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827131;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=VoYoSMUh7sfAITbnhiC49ekXoC6uHhyCdepgIv3F+1Q=;
	b=rkBGIK21FEyemcslQRwBD13peLNMvOGNqGs4wnZoNWvfKtASLyzvhtJXX11609rUhGhJ
	 x62AewbFqRJR1aNAMKR1L6DTu7B8c8LuGGP5qSulULj0DC7FgP947m/5jB0JaPkGNLkNo
	 sJW+OyXJyzOiixHXC7BA7Ar7onnJsJ1ZJWbnkc4eJa+6oOQxNeM7+k9vvZAardeRpS7nw
	 5vebDHRn2TmDncLVJMcG76FxuSOfu9z+e2syTWExsdXXIcc9um1SLnJ5GwL3QrgfwTshS
	 mN3nN36f75jFSs6VG60U+f/xmnib6G17ZIDFWE91cfsflACJHKJEjGs9UynTx3bfTyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C285B606A684;
	Fri,  1 Jan 2027 18:12:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA1391F000C4;
	Fri,  1 Jan 2027 18:12:08 +0000 (UTC)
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
Subject: [PATCH v2 08/32] badblocks: check for sector range overflow before block conversion
Date: Sat,  2 Jan 2027 02:11:17 +0800
Message-ID: <20270101181141.463524-9-colyli@fygo.io>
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

_badblocks_set(), _badblocks_clear() and badblocks_check() calculate
the exclusive end of a sector range by adding the sector count to
the start sector without checking for overflow.

If the addition overflows, the exclusive end becomes smaller than
the start sector. When converting the sector range to block units
according to the badblocks block size defined by bb->shift, this
may cause the following problems:

1) In _badblocks_set() and badblocks_check(), calculating bb_length
   may cause unsigned underflow and result in an excessively large
   block count.

2) In _badblocks_clear(), the sector range is incorrectly considered
   to cover no complete block, and the function returns success
   without clearing any bad blocks.

This patch uses check_add_overflow() to calculate the exclusive end
of the sector range before converting it to block units. If the
addition overflows, _badblocks_set() and _badblocks_clear() return
false, and badblocks_check() returns 0 without modifying its output
parameters.

Also reject overflowing sector + length input in badblocks_store()
with -EINVAL. badblocks_store() maps every false return from
badblocks_set() to -ENOSPC, so an overflowing sysfs write would
otherwise look like a full table even when space remains.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 9be5d51a27f2..408e5df1b501 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -843,16 +843,20 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 	int len = 0, added = 0;
 	struct badblocks_context bad;
 	int prev = -1, hint = -1;
 	unsigned long flags;
 	sector_t bb_start, bb_length;
+	sector_t end;
 	u64 *p;
 
 	if (sectors == 0)
 		/* Invalid sectors number */
 		return false;
 
+	if (check_add_overflow(s, sectors, &end))
+		return false;
+
 	write_seqlock_irqsave(&bb->lock, flags);
 	if (bb->shift < 0) {
 		write_sequnlock_irqrestore(&bb->lock, flags);
 		return false;
 	}
@@ -861,11 +865,11 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 	 * Convert the requested sector range to block units according
 	 * to the badblocks block size. Include every block touched by
 	 * the requested range.
 	 */
 	bb_start = s >> bb->shift;
-	bb_length = ((s + sectors - 1) >> bb->shift) - bb_start + 1;
+	bb_length = ((end - 1) >> bb->shift) - bb_start + 1;
 
 	bad.ack = acknowledged;
 	p = bb->page;
 
 re_insert:
@@ -1050,18 +1054,22 @@ static int front_splitting_clear(struct badblocks *bb, int prev,
 static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 {
 	struct badblocks_context bad;
 	int prev = -1, hint = -1;
 	sector_t bb_start, bb_end, bb_length;
+	sector_t end;
 	sector_t len = 0;
 	int cleared = 0;
 	u64 *p;
 
 	if (sectors == 0)
 		/* Invalid sectors number */
 		return false;
 
+	if (check_add_overflow(s, sectors, &end))
+		return false;
+
 	write_seqlock_irq(&bb->lock);
 	if (bb->shift < 0) {
 		/* badblocks are disabled */
 		write_sequnlock_irq(&bb->lock);
 		return false;
@@ -1073,11 +1081,11 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 	 * sector range to block units. Otherwise, clearing a partially
 	 * covered block could make bad sectors outside the requested
 	 * range appear good.
 	 */
 	bb_start = s ? ((s - 1) >> bb->shift) + 1 : 0;
-	bb_end = (s + sectors) >> bb->shift;
+	bb_end = end >> bb->shift;
 
 	/*
 	 * If the clearing range covers no complete block, the following
 	 * two cases are possible.
 	 * (Assume bb->shift is 3 in both examples)
@@ -1329,16 +1337,20 @@ static int _badblocks_check(struct badblocks *bb, sector_t bb_start,
  */
 int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 			sector_t *first_bad, sector_t *bad_sectors)
 {
 	sector_t bb_start, bb_length;
+	sector_t end;
 	unsigned int seq;
 	int rv;
 
 	if (WARN_ON(sectors == 0))
 		return 0;
 
+	if (check_add_overflow(s, sectors, &end))
+		return 0;
+
 retry:
 	seq = read_seqbegin(&bb->lock);
 	if (bb->shift < 0) {
 		if (read_seqretry(&bb->lock, seq))
 			goto retry;
@@ -1351,11 +1363,11 @@ int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 	 * Round the start down to the first badblock block size boundary
 	 * and round the length from that boundary up to include every
 	 * badblock block touched by the original sector range.
 	 */
 	bb_start = s >> bb->shift;
-	bb_length = ((s + sectors - 1) >> bb->shift) - bb_start + 1;
+	bb_length = ((end - 1) >> bb->shift) - bb_start + 1;
 
 	rv = _badblocks_check(bb, bb_start, bb_length,
 			      &bb_start, &bb_length);
 	/*
 	 * _badblocks_check() takes the requested range by value, so reuse
@@ -1547,10 +1559,11 @@ EXPORT_SYMBOL_GPL(badblocks_show);
 ssize_t badblocks_store(struct badblocks *bb, const char *page, size_t len,
 			int unack)
 {
 	unsigned long long sector;
 	sector_t length;
+	unsigned long long end;
 	char newline;
 	int fields;
 
 	fields = sscanf(page, "%llu %llu%c", &sector, &length, &newline);
 	switch (fields) {
@@ -1569,10 +1582,18 @@ ssize_t badblocks_store(struct badblocks *bb, const char *page, size_t len,
 		break;
 	default:
 		return -EINVAL;
 	}
 
+	/*
+	 * Reject ranges that overflow sector_t before calling
+	 * badblocks_set(). Otherwise an overflowing request returns
+	 * false from badblocks_set() and is reported as -ENOSPC.
+	 */
+	if (check_add_overflow(sector, (unsigned long long)length, &end))
+		return -EINVAL;
+
 	if (!badblocks_set(bb, sector, length, !unack))
 		return -ENOSPC;
 
 	return len;
 }
-- 
2.47.3

