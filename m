Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827150;
	b=rE+wMae1edxCM1fPR9qXqAYqClTEqYGJe1sZzKxHR97TsxNk1Fn3y6R+YIzFQC8zYwPz
	 hRXwgELkHr9dpwUCjnUDo7z8cQwXpwtsGBCAMXET30WJXrAGfhj5EPBcnxLCTFHiTVvEu
	 HggmNUHhdsR3yUIq5MraejldBsis67h2/3f0GT2+owCPTwHEjELMIRM6r2qhHxUZga1G9
	 GvLEt7PxMYGAt0n/aWyCZM/ZSc/zoUuYPTOATwZQKX/yQ8NUtMCn3j0JASNky+mNbC49y
	 znQE4+H2t7/hoQZcpiaNxkcIJV43T5V7uHiZbe/XvyKi0O6X2OsPyyKmY5F++ooyCuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827150;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=lS+MKxrJj+8i9/Gnib4nod4ya0TTs2awE3wheknB/Uo=;
	b=WAGcWcbfPRKLc5I8FOC6MQIpmLR6tJpg3fWqQ5Jj+4DbCmnxQmnHvOSaU8ky5umOTv9B
	 pe1IE/P4vIhfBJ38CGAghyMIraVJZLPKapfbbx4Ftcxr+JSDDnRqcniAVEHDDsn7PUo8R
	 MafNA8anTpOOv1iT/CT+2Xheq3cP6cHyMSqmO1mgb207WUu8jm10fkXSHuGhVfnvjoG5Q
	 41OhX8meiv5bGl+v1IxywpoQKBZagrw6VeVef1nogbZWhvOiWQirwRk7mawKTCWIHwjD0
	 q/8cI3cVCXHqhb4TkQ014N7iAFru7jO2qjybuLuFGOjVAtnYakN14c1mNN7YHd3OJEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28AF606A684;
	Fri,  1 Jan 2027 18:12:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148C71F000C4;
	Fri,  1 Jan 2027 18:12:27 +0000 (UTC)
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
Subject: [PATCH v2 14/32] md/raid1: fix bad range length truncation during resync
Date: Sat,  2 Jan 2027 02:11:23 +0800
Message-ID: <20270101181141.463524-15-colyli@fygo.io>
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

raid1_sync_request() uses min_bad to track how many sectors starting
at sector_nr are bad on all in-sync devices. Although is_badblock()
checks at most RESYNC_SECTORS sectors, it returns the full length
of the first overlapping bad range. This length can exceed INT_MAX.

For example, with a bad block log shift of 23, a 512-block record
covers 4294967296 sectors. If resync starts at the beginning of
that range, assigning bad_sectors to min_bad truncates it to zero.
If the only in-sync device has this range marked bad, RAID1 skips
marking the range bad on the recovery target.

Use sector_t for min_bad to preserve the full sector count.

Keep this fix separate from the resync range check because they
target different stable kernels. The truncation was introduced in
v6.15 when bad_sectors changed from int to sector_t but min_bad
remained an int. The missing range check dates back to v3.1 and
also affects kernels where both variables are int.

Fixes: d301f164c3fb ("badblocks: use sector_t instead of int to avoid truncation of badblocks length")
Cc: <stable@vger.kernel.org> # 6.15+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/raid1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 52485e92afcb..c644b8b682c1 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -2724,11 +2724,11 @@ static sector_t raid1_sync_request(struct mddev *mddev, sector_t sector_nr,
 	int wonly = -1;
 	int write_targets = 0, read_targets = 0;
 	sector_t sync_blocks;
 	bool still_degraded = false;
 	int good_sectors = RESYNC_SECTORS;
-	int min_bad = 0; /* number of sectors that are bad in all devices */
+	sector_t min_bad = 0; /* number of sectors that are bad in all devices */
 	int idx = sector_to_idx(sector_nr);
 	int page_idx = 0;
 
 	if (!mempool_initialized(&conf->r1buf_pool))
 		if (init_resync(conf))
-- 
2.47.3

