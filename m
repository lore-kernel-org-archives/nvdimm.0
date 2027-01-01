Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827141;
	b=fQLpgDT4/tx7JIOdhaSdX4SP9849i0Jx1oI0obTaVI9ytGbCZXoOTehWDHDTHbzGYSzl
	 eNNnN/mUbocAH4EsxicIYBShGyRdqoHzGAZreNiHOgPcpOXkkj/cfnY4cVO4ILZdwJveU
	 ZRHOXAbAgxWQbM+uzWsPr2yDjx35T0LW4ke1f1WTRyAgSDrcY0s3oenfT0vT7nR5TW9kL
	 iBSXO3ytX4ZJb/UQj9yV/9cT14fDxoPaxxCE//4XUbhKdkMgJPc2NDdp455/xhy11Hk7A
	 +cdPyyl0Yq+H2f4GJq6BzJid9A/TMxuJhTBTE44AIQ/Z0BcrosvR/gk+x4f6u+6qWCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827141;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=taGjjSdNgEOoC2Rs1OSvJSxnKNHeM50l8jhAiHWt5EM=;
	b=yAZJS52KPTj6K5EJ1hDLoDHSSjPMkHogqabcVvMvKN/vCL76VTv+5iPVkxHx2R+Z8ZRe
	 zotfQ4bYch+klSf/NwfeRvdbVJEhmhyzhPWQUXYNtOPNSdeyVG0hMMZpoPfQpavdMmXxQ
	 7JXAlRQLosjZW1Iqps8A4XPHfrwMm5WGJwYQR3oktjMDoXhsc6RZp7m4qL3/8J62uuhBj
	 VAL+n5J/Kzq3w0sTwBR+JfriUo6KeMpqesbSSzeRxQNMV4nKk1YOjLfzs7YSLGTPUcIX1
	 ntBPjFW4jUvWgMJZKL09f5vRwtItA2m2FBlZBSYwpKumC8plEbe4MFSHlL8cQsgGaHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5787D606A684;
	Fri,  1 Jan 2027 18:12:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E2EF1F000C4;
	Fri,  1 Jan 2027 18:12:18 +0000 (UTC)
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
Subject: [PATCH v2 11/32] md: serialize bad block log shift changes with table updates
Date: Sat,  2 Jan 2027 02:11:20 +0800
Message-ID: <20270101181141.463524-12-colyli@fygo.io>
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

A clustered array can reload a member's superblock while raid1d
records a write error. super_1_load() writes the shift without
taking the badblocks seqlock. A concurrent insertion can then use
a block size that no longer matches the log.

There is also a problem on a second load of the same superblock.
When the table already contains entries, super_1_load() skips the
log read and resets the shift to zero. For example, an entry for
block 3 at shift 3 would then refer to sector 3 instead of sectors
24 through 31.

Use the shift from the superblock whenever space is reserved for
the log, even when the log is empty or already loaded. Check the
table under the write seqlock before changing the shift. If the
table has acquired entries in different units, reject the reload
with -EINVAL and leave those entries alone. Keep the lock out of
the disk read and the calls to badblocks_set().

When enabling an external bad block log, set ExternalBbl before
releasing the write seqlock. Otherwise rdev_set_badblocks() could
insert a bad range and skip the unacknowledged_bad_blocks notification
before state_store() sets the flag.

Reject shifts that cannot convert BB_MAX_LEN blocks to sectors
without overflowing sector_t, matching badblocks_shift_valid().

Fixes: 486adf72ccc0 ("md: bad block list should default to disabled.")
Fixes: 1d7e3e96117a ("Reload superblock if METADATA_UPDATED is received")
Cc: <stable@vger.kernel.org> # 3.10+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/md.c | 65 ++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 54 insertions(+), 11 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 73fe58cf261b..a2279ef50391 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1865,10 +1865,50 @@ static __le32 calc_sb_1_csum(struct mdp_superblock_1 *sb)
 	csum = (newcsum & 0xffffffff) + (newcsum >> 32);
 	sb->sb_csum = disk_csum;
 	return cpu_to_le32(csum);
 }
 
+enum md_bbl_src {
+	MD_BBL_SB,
+	MD_BBL_EXT,
+};
+
+static int md_set_badblocks_shift(struct md_rdev *rdev, int shift,
+				  enum md_bbl_src source)
+{
+	struct badblocks *bb = &rdev->badblocks;
+	unsigned long flags;
+	int ret = 0;
+
+	/*
+	 * Match badblocks_shift_valid(): BB_MAX_LEN << shift must fit
+	 * in sector_t.
+	 */
+	if (shift < 0 ||
+	    shift >= (BITS_PER_TYPE(sector_t) - ilog2(BB_MAX_LEN))) {
+		pr_err("md: %pg: bogus bblog_shift %d for badblocks.\n",
+		       rdev->bdev, shift);
+		return -EINVAL;
+	}
+
+	/* A local write error may have added a record during log I/O. */
+	write_seqlock_irqsave(&bb->lock, flags);
+
+	if (bb->shift != shift) {
+		if (badblocks_empty(bb))
+			WRITE_ONCE(bb->shift, shift);
+		else
+			ret = -EINVAL;
+	}
+	if (!ret && source == MD_BBL_EXT)
+		set_bit(ExternalBbl, &rdev->flags);
+
+	write_sequnlock_irqrestore(&bb->lock, flags);
+
+	return ret;
+}
+
 static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_version)
 {
 	struct mdp_superblock_1 *sb;
 	u32 features;
 	int ret;
@@ -1997,17 +2037,13 @@ static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_
 		if (!sync_page_io(rdev, bb_sector, sectors << 9,
 				  rdev->bb_page, REQ_OP_READ, true))
 			return -EIO;
 		bbp = (__le64 *)page_address(rdev->bb_page);
 
-		/* check for badblocks api. */
-		if (sb->bblog_shift >= BITS_PER_TYPE(sector_t)) {
-			pr_err("md: %pg: bogus bblog_shift %u for badblocks.\n",
-			       rdev->bdev, sb->bblog_shift);
-			return -EINVAL;
-		}
-		rdev->badblocks.shift = sb->bblog_shift;
+		ret = md_set_badblocks_shift(rdev, sb->bblog_shift, MD_BBL_SB);
+		if (ret)
+			return ret;
 		for (i = 0 ; i < (sectors << (9-3)) ; i++, bbp++) {
 			u64 bb = le64_to_cpu(*bbp);
 			int count = bb & (0x3ff);
 			u64 sector = bb >> 10;
 			sector <<= sb->bblog_shift;
@@ -2018,11 +2054,20 @@ static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_
 				return -EINVAL;
 		}
 	} else if (sb->bblog_offset != 0) {
 		if (le16_to_cpu(sb->bblog_size) > (PAGE_SIZE / 512))
 			return -EINVAL;
-		rdev->badblocks.shift = 0;
+		/*
+		 * Log space is reserved but we are not loading entries
+		 * (already loaded, or feature not set yet). Do not force
+		 * shift to 0: on reload that reinterprets existing table
+		 * entries. Keep/apply the superblock shift under the
+		 * badblocks lock instead.
+		 */
+		ret = md_set_badblocks_shift(rdev, sb->bblog_shift, MD_BBL_SB);
+		if (ret)
+			return ret;
 	}
 
 	if ((le32_to_cpu(sb->feature_map) &
 	    (MD_FEATURE_PPL | MD_FEATURE_MULTIPLE_PPLS))) {
 		rdev->ppl.offset = (__s16)le16_to_cpu(sb->ppl.offset);
@@ -3344,13 +3389,11 @@ state_store(struct md_rdev *rdev, const char *buf, size_t len)
 				err = add_bound_rdev(rdev);
 			}
 		} else
 			err = -EBUSY;
 	} else if (cmd_match(buf, "external_bbl") && (rdev->mddev->external)) {
-		set_bit(ExternalBbl, &rdev->flags);
-		rdev->badblocks.shift = 0;
-		err = 0;
+		err = md_set_badblocks_shift(rdev, 0, MD_BBL_EXT);
 	} else if (cmd_match(buf, "-external_bbl") && (rdev->mddev->external)) {
 		clear_bit(ExternalBbl, &rdev->flags);
 		err = 0;
 	}
 	if (need_update_sb)
-- 
2.47.3

