Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551264;
	b=4fdYHbVm0/odgip5OsL1ryAnyZuzD52LOwuPhFluuGBcpWID2ySAaaSaUF/3QJNFUGnq
	 pNnyWESm9nhlEHj3WqyaucB2KgYzhsWtYiu7q1zSQIXOC3NOBGCHEu2HKlkKrOH1AhiYv
	 Oejd3AMB/wKbNWSJPhTtP0ayltRqwGxef8TuDw4xZjmZUnDclVplW95wTCW7GGgp0aMOn
	 IuFUXoAVMpzl0k1yIN3qJQ53dR41wSEA4W8JRwDKvFwbrPbCQK0yy+U1yjzZhVVnORXqJ
	 vVcKnn1hrQ7oGArkUI7iXumUdohTAh00j1JGjLrGGWtcI28624B2pjVzdXdRcl1lGuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551264;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ZJmyVS19c/kbd6F1BW6+8OmYD+iS4OaSCZ0wMd8Vjm8=;
	b=w7L46R41PkfdT0yu/Y432QI+QImKJiylB11HgPgo3v4oGYwoqU05dFuYZK9FcEwnj+wp
	 1Ppq/nkN83V6qgkLSOiFfSAw3PlXNeMay7EeBxewxet3TCxZ2u2ndnSTXHs4yWnq7YgTV
	 Dnhgk9J+nWLsMu7FCgP+Ua8dGh+38fE4ufYkApyIQfNGKqXt6VdzRf8xSeWrkKosioKT+
	 P1+rmWKStJZwcOBDk3m8SJD1fUh0CQoYviv8NpIzw1HdIdV8AowPYjnRIApcOHh8qMJCp
	 9KxjN6WPXAQ/VH914jyoxJlxmhXZjrdUzwP48pq9i/GZe5hSnI6EfX+4KrTR14vSE7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1C2606A684;
	Tue, 29 Dec 2026 13:34:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3F71F000DB;
	Tue, 29 Dec 2026 13:34:19 +0000 (UTC)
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
Subject: [PATCH 08/25] badblocks: validate the shift count before converting sector ranges
Date: Tue, 29 Dec 2026 21:33:26 +0800
Message-ID: <20261229133343.253158-9-colyli@fygo.io>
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

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Fixes: 16c791a5af3e ("md/bad-block-log: add sysfs interface for accessing bad-block-log.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index e68379961e66..ec77c33837be 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -6,10 +6,11 @@
  *
  * Copyright (c) 2015, Intel Corporation.
  */
 
 #include <linux/badblocks.h>
+#include <linux/bits.h>
 #include <linux/seqlock.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/overflow.h>
@@ -834,10 +835,15 @@ static bool try_adjacent_combine(struct badblocks *bb, int prev)
 		return true;
 	}
 	return false;
 }
 
+static bool badblocks_shift_valid(const struct badblocks *bb)
+{
+	return (bb->shift >= 0 && bb->shift < BITS_PER_TYPE(sector_t));
+}
+
 /* Do exact work to set bad block range into the bad block table */
 static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 			   int acknowledged)
 {
 	int len = 0, added = 0;
@@ -846,12 +852,11 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 	unsigned long flags;
 	sector_t bb_start, bb_length;
 	sector_t end;
 	u64 *p;
 
-	if (bb->shift < 0)
-		/* badblocks are disabled */
+	if (!badblocks_shift_valid(bb))
 		return false;
 
 	if (sectors == 0)
 		/* Invalid sectors number */
 		return false;
@@ -1058,12 +1063,11 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 	sector_t end;
 	sector_t len = 0;
 	int cleared = 0;
 	u64 *p;
 
-	if (bb->shift < 0)
-		/* badblocks are disabled */
+	if (!badblocks_shift_valid(bb))
 		return false;
 
 	if (sectors == 0)
 		/* Invalid sectors number */
 		return false;
@@ -1336,11 +1340,11 @@ int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 	sector_t bb_start, bb_length;
 	sector_t end;
 	unsigned int seq;
 	int rv;
 
-	if (WARN_ON(bb->shift < 0 || sectors == 0))
+	if (WARN_ON(!badblocks_shift_valid(bb) || sectors == 0))
 		return 0;
 
 	if (check_add_overflow(s, sectors, &end))
 		return 0;
 
@@ -1462,11 +1466,11 @@ ssize_t badblocks_show(struct badblocks *bb, char *page, int unack)
 	size_t len;
 	int i;
 	u64 *p = bb->page;
 	unsigned seq;
 
-	if (bb->shift < 0)
+	if (!badblocks_shift_valid(bb))
 		return 0;
 
 retry:
 	seq = read_seqbegin(&bb->lock);
 
-- 
2.47.3

