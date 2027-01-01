Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827154;
	b=oki9pijRQQfe/H6NLmSaZwi5Bi/9HfpUuHTBf4w9fCvL9TZco6iGiqjlbpACj/x4QnFR
	 abu0b6nokWUq1WWNTLaoykss8po4mEPhKvGvJxm3C8Uyqxrkv3IC2J80TdSqgCvgvYyxD
	 /pW10Eg6/vd1aJouHnC0NaOpX98TRNsu/2nZzTrt63IWteX/6J1DxKDnk8a0g0XSpagt0
	 Il9Ga2ktU2rTAVYd1+y3nigeFEeynfGQMvrd5kxyKKuQYH8qbqOj0nwgt7RGLG9tK0/3h
	 JKGqeLR5bgrbvK37NI1mN9mC3Z8IEeMTb5AFMmFX5WY1b1ke9gdt5jdPkmUx1nY1LlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827154;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=38s5Fgg4mAN+8Ysxup07Vo4BGfJXZvh34UyWNJGH3RE=;
	b=l0VMGdi7jocgH2+V5ajebmBvaYdbFVZqS1jjHyR5M+ixqMPtQP+xwBowncKzIH11+/rg
	 yUes5BRwmF43mElutnO7m56S407YpM1VBNm5CE4iadB/pXb7Drc9fI+be8+fDLRef/5nh
	 sR049no5nU1XNNkhsM6g2ooHWV5ugA02WN4s5c7vnRHwLU9DvOCcspOtihWjxcs6DSy5e
	 jytNpD+PjC/efsKuPuRDnG46DvG3UrEMDh5QzqHp5P4qi+3TC37T85KR6fq2VzrdvD4Rz
	 Z6rveo0oC4P4uFrGHYdyC70GDZ/yjTh+QdaYCHjUOBm7sSVtILpmlOwsroGPDZCphwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A331D606A31F;
	Fri,  1 Jan 2027 18:12:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42AF11F000C4;
	Fri,  1 Jan 2027 18:12:31 +0000 (UTC)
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
Subject: [PATCH v2 15/32] md/raid1: limit bad ranges to the remaining resync range
Date: Sat,  2 Jan 2027 02:11:24 +0800
Message-ID: <20270101181141.463524-16-colyli@fygo.io>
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

When all in-sync devices have a bad range at sector_nr,
raid1_sync_request() marks min_bad sectors as bad on each write
target. Since is_badblock() returns the entire overlapping bad
range, min_bad can extend past the end of the array.

For example, if the last bad block spans sectors 960 through 1023
and the array ends at sector 999, RAID1 asks each target to mark
64 sectors bad starting at sector 960. Only 40 of those sectors
belong to the array.

Even if the range fits in the array, it can extend beyond the
user-configured sync_max. The bad range path reports min_bad sectors
as skipped and returns before the normal I/O path checks
mddev->resync_max.

During a RAID1 check, one mirror may be readable while another
has a bad range at sector_nr. If there are no write targets,
raid1_sync_request() also uses min_bad to calculate how many
sectors to skip.

Before either path uses min_bad, limit it to the number of sectors
remaining before the end of the array or mddev->resync_max,
whichever comes first. This limits both the range passed to
rdev_set_badblocks() and the number of sectors reported as skipped.

Fixes: 06f603851fa9 ("md/raid1: avoid reading known bad blocks during resync")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/raid1.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index c644b8b682c1..9f49d1dbab97 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -2875,10 +2875,16 @@ static sector_t raid1_sync_request(struct mddev *mddev, sector_t sector_nr,
 	}
 	if (disk < 0)
 		disk = wonly;
 	r1_bio->read_disk = disk;
 
+	if (min_bad > 0) {
+		sector_t limit = min(max_sector, mddev->resync_max);
+
+		min_bad = min(min_bad, limit - sector_nr);
+	}
+
 	if (read_targets == 0 && min_bad > 0) {
 		/* These sectors are bad on all InSync devices, so we
 		 * need to mark them bad on all write targets
 		 */
 		int ok = 1;
-- 
2.47.3

