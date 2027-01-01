Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827147;
	b=pJ8/yjzfLRFDGRu6YZ6v1qwEQ3CrK0qUZVkk0EphP4XPuf4/XlycPWEcFT4I2ktpmZGp
	 O0PpKNVIPF9mx0F74jeIFxngOM34jUk7LL7BKNOOuSuGRxIhqI6PmPa6yPi39T5mVfcum
	 PDa9eKO8eKbyH/3TDU66wOTN4mxCvuxdKqsWiSeGbaOMRQjKFf8ys+ZBF/3qutaFiTWI5
	 p7IRW5KibEoo7hQKTFtN3PEbmWD41bi++lezG+9xpoyoT57UBXO7JQTqJUGKs+8Irm5/T
	 lHQVsBNkRznxkiYnbowd9e3g6qO0yi5NTFnqruiJGxDjTQD1Xya9sYJvvsAoFdz1dsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827147;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=vhF5ZhHTIcYyuVfrcg/8YuHauj1xYBw+fzaWGi2i9z0=;
	b=H1YNiyyqVJE4IibNYDKJXtfz969unPZGVoZIT9Wt7UChp1l/ZJaq6z1FR0kcRzwSrD9O
	 BGAiRtK9VGWtlhA/xvTK02/gIJEaN1X7cTnGOZY+S2gmUrIkrax0NOW1tWkmSxXzTTfsT
	 0UXVpEWRZZZ8hi87xlCVrYZ+dMcph0njiA5rY+9ytV12f7gkOUl4w8jlKcoA/odJ+JNaU
	 YZMbui0bGP0+c49st860RNRZ51P4DojFcTk5EWTv8Bo1ot++RyzXRTOJ6RX/6VER8N2up
	 xtnL/mrYHiQOHq0nLr0yvyukT4CXLDDsLPGgZEJWKW1+ugHcHBeEnNyum9HUT9oLJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C9E606A683;
	Fri,  1 Jan 2027 18:12:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB2A91F000C4;
	Fri,  1 Jan 2027 18:12:24 +0000 (UTC)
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
Subject: [PATCH v2 13/32] md/raid1-10: fix block size overflow when narrowing write errors
Date: Sat,  2 Jan 2027 02:11:22 +0800
Message-ID: <20270101181141.463524-14-colyli@fygo.io>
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

RAID1 and RAID10 retry a failed write one bad block at a time.
rdev_bb_block_sectors() calculates the block size in sectors with
1 << shift. At shift 31 the result no longer fits in a signed int,
and at shift 32 or higher the shift count is out of range.

Widening the helper alone is not enough. For example, at shift 32
an aligned write starts 4294967296 sectors before the next block
boundary. Storing that distance in an int gives zero before
narrow_write_error() can limit it to the remaining sectors in the
bio, so the retry loop makes no progress.

Read the shift once and use 1ULL for the shift operation. Use
round_up() since the logical block size is a power of two and
roundup() would require 64-bit division on 32-bit systems. Keep
the block size and retry counts in sector_t in both drivers.

rdev_bb_block_sectors() only uses the shift to choose the retry
size. It does not read any badblocks table entries. READ_ONCE()
pairs with WRITE_ONCE() in md_set_badblocks_shift() and ensures
the same value is used for the negative check and the shift.
A seqlock read would not prevent the shift from changing after
the check and before the retry. If the retry fails, badblocks_set()
converts the failed sector range using the current shift under the
write seqlock.

Fixes: cd5ff9a16f08 ("md/raid1:  Handle write errors by updating badblock log.")
Fixes: bd870a16c594 ("md/raid10:  Handle write errors by updating badblock log.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/raid1-10.c | 7 ++++---
 drivers/md/raid1.c    | 6 +++---
 drivers/md/raid10.c   | 6 +++---
 3 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/md/raid1-10.c b/drivers/md/raid1-10.c
index 341a9785e3f2..1fd0a1229940 100644
--- a/drivers/md/raid1-10.c
+++ b/drivers/md/raid1-10.c
@@ -154,17 +154,18 @@ static inline bool raid1_add_bio_to_plug(struct mddev *mddev, struct bio *bio,
 
 	return true;
 }
 
 /* Block size used when narrowing a write error down to badblocks granularity. */
-static inline int rdev_bb_block_sectors(struct md_rdev *rdev)
+static inline sector_t rdev_bb_block_sectors(struct md_rdev *rdev)
 {
 	int lbs = bdev_logical_block_size(rdev->bdev) >> 9;
+	int shift = READ_ONCE(rdev->badblocks.shift);
 
-	if (rdev->badblocks.shift < 0)
+	if (shift < 0)
 		return lbs;
-	return roundup(1 << rdev->badblocks.shift, lbs);
+	return round_up(1ULL << shift, lbs);
 }
 
 /*
  * current->bio_list will be set under submit_bio() context, in this case bitmap
  * io will be added to the list and wait for current io submission to finish,
diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 95f2d78e434e..52485e92afcb 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -2448,14 +2448,14 @@ static void narrow_write_error(struct r1bio *r1_bio, int i)
 	 * blocks.  We must handle this somehow.
 	 *
 	 * We currently own a reference on the rdev.
 	 */
 
-	int block_sectors = rdev_bb_block_sectors(rdev);
+	sector_t block_sectors = rdev_bb_block_sectors(rdev);
 	sector_t sector;
-	int sectors;
-	int sect_to_write = r1_bio->sectors;
+	sector_t sectors;
+	sector_t sect_to_write = r1_bio->sectors;
 
 	sector = r1_bio->sector;
 	sectors = ((sector + block_sectors)
 		   & ~(sector_t)(block_sectors - 1))
 		- sector;
diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8a3bfd0421d3..acb006fd8dc4 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -2744,14 +2744,14 @@ static void narrow_write_error(struct r10bio *r10_bio, int i)
 	 * blocks.  We must handle this.
 	 *
 	 * We currently own a reference to the rdev.
 	 */
 
-	int block_sectors = rdev_bb_block_sectors(rdev);
+	sector_t block_sectors = rdev_bb_block_sectors(rdev);
 	sector_t sector;
-	int sectors;
-	int sect_to_write = r10_bio->sectors;
+	sector_t sectors;
+	sector_t sect_to_write = r10_bio->sectors;
 
 	sector = r10_bio->sector;
 	sectors = ((r10_bio->sector + block_sectors)
 		   & ~(sector_t)(block_sectors - 1))
 		- sector;
-- 
2.47.3

