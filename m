Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827135;
	b=SYiprJmb3LUehmu9ylYGzFzuYVw/gAQzdgCF3EtVzhTA7ljWvGB5mFnDD6N4gHdNCpgm
	 LapVnwtr2clYM7qIs4Ap9tUu4H/5YxM+/YwUuu7ElOzVGBbHVLLsAzZv/os2V+LXNe5Hu
	 bW1+4xL6Ymb+S4/+X78RL9Q0B8gaGdzgM4IFaDMtArLju4dw4UGZOZhARXYbox1bBFw4Y
	 +I+Sb/ve+oKisuCYVLGwynQEA4QapFYKgyGzjEd+vpqpg501w9roiOzRUvDZDfGJ/fBwU
	 +qAjb0g71JmdDrkv1r68vBCuwqrSbseWYE0ANmrpSu4VktvD6Bi5fEfRHWO8RnvXj8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827135;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=O/ZQNzTZRbe3avOTjh1zXj/Eav1RxkaUUje+Es8eMTg=;
	b=GXKbPorlzuEEFlYwzd9r00UP4gsLT8sL3y7FeyOhDWscizZOFYBw8Cv3d1Ca/i1yKmrO
	 AlI6KllAd57gy9zaqRQcXFcHaW2dZfl27kiEw9VUK7a+H7rMSei0VXk7zNlJIHWeXyZJF
	 RjfLxly40kJCdC2cxQWjqKDt73I9H1DZaaUpDHsZuxYp1MoYdyWpkrS/FKbmPzzpYHzy6
	 Qg2RXCabkChBSDvTzfEBm03mcsQoRBdjPBPuGpv8x4hn+xa57xROL+WTFMtDV8PBU+ZH7
	 YOHE3WfXPXBS4Ep3GFFUKRQ//2ORogRl4DWhuSzJ+SbMXsZ8Fx5ftfsBsTIanfU6zRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F006F606A687;
	Fri,  1 Jan 2027 18:12:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233D81F000C4;
	Fri,  1 Jan 2027 18:12:11 +0000 (UTC)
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
Subject: [PATCH v2 09/32] badblocks: validate the shift count before converting sector ranges
Date: Sat,  2 Jan 2027 02:11:18 +0800
Message-ID: <20270101181141.463524-10-colyli@fygo.io>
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

bb->shift defines the block size used by the badblocks table. When
bb->shift is positive, each block represents 1ULL << bb->shift
sectors. Converting between sectors and blocks requires right or
left shifting sector_t values by bb->shift bits.

Currently the badblocks code checks whether bb->shift is negative,
which indicates that badblocks are disabled, but does not check
its upper bound. If bb->shift is greater than or equal to the bit
width of sector_t, both left and right shifts result in undefined
behavior.

Although the MD driver already checks the upper bound of the shift
count when loading badblocks metadata, the badblocks API should
not rely on individual callers to provide a valid shift count.

This patch introduces badblocks_shift_valid() to check whether
bb->shift is within the valid range before converting between
sectors and blocks in _badblocks_set(), _badblocks_clear(),
badblocks_check() and badblocks_show(). An oversized shift is
handled in the same way as a negative shift.

Also limit bb->shift so that the maximum record length of
BB_MAX_LEN blocks can always be represented in sectors. Otherwise,
the table may contain a record whose length cannot be converted
back to sectors without overflowing sector_t.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Fixes: 16c791a5af3e ("md/bad-block-log: add sysfs interface for accessing bad-block-log.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 408e5df1b501..bab35dcdb150 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -6,10 +6,12 @@
  *
  * Copyright (c) 2015, Intel Corporation.
  */
 
 #include <linux/badblocks.h>
+#include <linux/bits.h>
+#include <linux/log2.h>
 #include <linux/seqlock.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/overflow.h>
@@ -834,10 +836,21 @@ static bool try_adjacent_combine(struct badblocks *bb, int prev)
 		return true;
 	}
 	return false;
 }
 
+
+static bool badblocks_shift_valid(const struct badblocks *bb)
+{
+	/*
+	 * A table entry length is at most BB_MAX_LEN blocks. Converting
+	 * that length to sectors must not overflow sector_t.
+	 */
+	return (bb->shift >= 0 &&
+		bb->shift < (BITS_PER_TYPE(sector_t) - ilog2(BB_MAX_LEN)));
+}
+
 /* Do exact work to set bad block range into the bad block table */
 static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 			   int acknowledged)
 {
 	int len = 0, added = 0;
@@ -854,11 +867,11 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 
 	if (check_add_overflow(s, sectors, &end))
 		return false;
 
 	write_seqlock_irqsave(&bb->lock, flags);
-	if (bb->shift < 0) {
+	if (!badblocks_shift_valid(bb)) {
 		write_sequnlock_irqrestore(&bb->lock, flags);
 		return false;
 	}
 
 	/*
@@ -1067,11 +1080,11 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 
 	if (check_add_overflow(s, sectors, &end))
 		return false;
 
 	write_seqlock_irq(&bb->lock);
-	if (bb->shift < 0) {
+	if (!badblocks_shift_valid(bb)) {
 		/* badblocks are disabled */
 		write_sequnlock_irq(&bb->lock);
 		return false;
 	}
 
@@ -1349,11 +1362,11 @@ int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 	if (check_add_overflow(s, sectors, &end))
 		return 0;
 
 retry:
 	seq = read_seqbegin(&bb->lock);
-	if (bb->shift < 0) {
+	if (!badblocks_shift_valid(bb)) {
 		if (read_seqretry(&bb->lock, seq))
 			goto retry;
 		WARN(1, "badblocks_check: invalid shift\n");
 		return 0;
 	}
@@ -1495,11 +1508,11 @@ ssize_t badblocks_show(struct badblocks *bb, char *page, int unack)
 	u64 *p = bb->page;
 	unsigned seq;
 
 retry:
 	seq = read_seqbegin(&bb->lock);
-	if (bb->shift < 0) {
+	if (!badblocks_shift_valid(bb)) {
 		if (read_seqretry(&bb->lock, seq))
 			goto retry;
 		return 0;
 	}
 
-- 
2.47.3

