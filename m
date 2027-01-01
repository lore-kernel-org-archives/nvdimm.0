Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827144;
	b=QDfYpmvIzjqsQbmn0Yx5l3BEbP+qu7m4nYnkP6OHjGGIpUiDEcgwM+stlG9zMVQxZNLK
	 qj/+MK8b2xcLnhp0aincQYVCazGqKMA+zPk7bw14qjYtwZHnDiKJJJ8EXnEJ9W8nu9uvs
	 waPhevSJFoKpvspYfutzo7FrNFk1Kym0IYko+MfUI3oX//cmiSwBqWdu4O75o/UqpjvXN
	 h16JCt6K1qhOAZDf+nuC8lSlNHv/fQCXRmgEJ8O1HyPghuYhh9CaX/dXb3hMdfXvw7Mpg
	 a49anSg32LDgTzWL8RBrQTHnb61H6FAvR85r0Z7Okh0jLRBxtgbT31HKAsZnoj1w/wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827144;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=WWTFR2t2KndqjFr2JmYm0M3xMTubhtUkgMSkmmONjQc=;
	b=LJ2HTmP3P3yGpdzcRH/LgoDL320YpgLVCiKizYMW46Rgd1nRBigVdacck69xCa6uf7IJ
	 6yXCv/3pdc5dAis4AgO9dyMUO8UW9J2hJQOB9QSioY/8Uc4WYhxU81JdA7Ggcl0pANwDe
	 te12x/vEuAihWTQLlhpLQp1YSP07/XBQdPdiNgW6X0dWGRdeijjGiKCTWE5Q5QnU1y1ay
	 Kzoi4WEc9vLJaVOi/meLqSuvAuO2gYmSyYkP7121FOrXRSqr/4z/s8TMPm9w/+BDSFPxb
	 CWwH9PttZ6nOe4t06PGpb0erfpGxCCwmSuTEmTPFTgMlwxBOVflWKDnBu0gONDOanKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4309606A684;
	Fri,  1 Jan 2027 18:12:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3B51F000C4;
	Fri,  1 Jan 2027 18:12:21 +0000 (UTC)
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
Subject: [PATCH v2 12/32] md: fix sector offset and length overflow when loading the bad block log
Date: Sat,  2 Jan 2027 02:11:21 +0800
Message-ID: <20270101181141.463524-13-colyli@fygo.io>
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

super_1_load() converts the block offset and count of each bad block
log entry to sectors by shifting both values left by bblog_shift.
It stores the count in a signed int. For example, with bblog_shift
set to 23, an entry covering 512 blocks spans 4294967296 sectors.
The 32-bit count wraps to zero, so badblocks_set() rejects the entry
and super_1_load() fails with -EINVAL.

The block offset is already a u64, but shifting it can still discard
high bits and cause MD to mark the wrong sectors as bad.

Use sector_t for both results and check both shifts for overflow
before calling badblocks_set(). Check for the all-ones end marker
first so that it is not mistaken for an overflowing log entry.

When backporting this patch to kernels earlier than v6.15,
also backport commit d301f164c3fb ("badblocks: use sector_t
instead of int to avoid truncation of badblocks length") if
it is not already present.

Fixes: 2699b67223ac ("md: load/store badblock list from v1.x metadata")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/md.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index a2279ef50391..3221585d3a2b 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -52,10 +52,11 @@
 #include <linux/hdreg.h>
 #include <linux/proc_fs.h>
 #include <linux/random.h>
 #include <linux/major.h>
 #include <linux/module.h>
+#include <linux/overflow.h>
 #include <linux/reboot.h>
 #include <linux/file.h>
 #include <linux/compat.h>
 #include <linux/delay.h>
 #include <linux/raid/md_p.h>
@@ -2042,16 +2043,19 @@ static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_
 		ret = md_set_badblocks_shift(rdev, sb->bblog_shift, MD_BBL_SB);
 		if (ret)
 			return ret;
 		for (i = 0 ; i < (sectors << (9-3)) ; i++, bbp++) {
 			u64 bb = le64_to_cpu(*bbp);
-			int count = bb & (0x3ff);
-			u64 sector = bb >> 10;
-			sector <<= sb->bblog_shift;
-			count <<= sb->bblog_shift;
+			sector_t count, sector;
+
 			if (bb + 1 == 0)
 				break;
+
+			if (check_shl_overflow(bb >> 10, sb->bblog_shift, &sector) ||
+			    check_shl_overflow(bb & 0x3ff, sb->bblog_shift, &count))
+				return -EINVAL;
+
 			if (!badblocks_set(&rdev->badblocks, sector, count, 1))
 				return -EINVAL;
 		}
 	} else if (sb->bblog_offset != 0) {
 		if (le16_to_cpu(sb->bblog_size) > (PAGE_SIZE / 512))
-- 
2.47.3

