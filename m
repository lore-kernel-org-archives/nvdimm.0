Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827122;
	b=eL+wA3Mq5dSU2Txl4INORrMqWcE79M4M4gekPQXfobLpWyvSTJ4cuw1sg+RJRedfAxQk
	 8qunCprYVR5Qh1cLBHC2naO65ZGlGFabkK3tGhGCxBs41QuYuUWW1AARakHnuzfNh4l6b
	 Qvt0mbSC1TGiiYXYFm47YsRILIYh2tBjMZQBB1TnwhEAhPmKOyrB6wH8McnFONoLzWQ8g
	 +mx95g5xmUVNCuSPm6Rz3EV5ey1iddQYVVFOXLgUzlxG3Xt2kjqtK7Y9iYDEBTueS/V3w
	 4OE0tY5+NjC9/U4tL5llbdAB+j3lpR6+NbqlPEOffXy+4wczUFeBGiSOMtx3dTfSm9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827122;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=wht6GaLUwJcZPnlW2Sub3fjc4VocXUGf6DbSp+DMmKM=;
	b=Z5zRZxUXNy75rVcYKlNYZ4/HFmqXUJQtVJhWY4Qwi3SDYRUV3W9RUfNVK2bS3WNLdHQ3
	 43eIILp7KFx4LfwQucjkOfqbNzYpYVXlXPHW0CdtNG7bsBr8mQNypwB+W5dlRIXQAxyzT
	 u3OVG3KlYRSbBOHx00yOIBNlKMTdSIS2vdDli+G8jcGII/GQsQynZ5y9VrXJ7kGjGEj5X
	 AOUKU27iqeu1lpHP5HkHP/JbYl4BHDHk9e3cPq64/rrsYvGcbpcUF9BS71rmLOOzzfOTC
	 z4AWfPGBkxf64C+uMXuSjTk3UUF9SI0MNGph74z4SNgy6rKuGRYxbk8Z1ZR/y9/FcSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39600606A31F;
	Fri,  1 Jan 2027 18:12:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 606361F000D1;
	Fri,  1 Jan 2027 18:11:59 +0000 (UTC)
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
Subject: [PATCH v2 05/32] md: clamp badblock ranges that start before data_offset
Date: Sat,  2 Jan 2027 02:11:14 +0800
Message-ID: <20270101181141.463524-6-colyli@fygo.io>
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

badblocks_check() returns the entire first overlapping bad range in
device sectors. When bb->shift is positive, that range is rounded to
badblock units and can start before rdev->data_offset if data_offset
is not aligned to the badblocks block size.

is_badblock() then subtracts data_offset from first_bad. If first_bad
is smaller than data_offset, the unsigned subtraction wraps. Callers
such as raid1_write_request() treat the wrapped value as a far-away
bad sector, skip the intended split, and may write through the bad
range.

Clamp first_bad up to data_offset and trim bad_sectors by the same
amount before converting to array-relative sectors.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/md.h | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.h b/drivers/md/md.h
index 6440da292105..189d3d9bafba 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -301,12 +301,30 @@ static inline int is_badblock(struct md_rdev *rdev, sector_t s, sector_t sectors
 {
 	if (unlikely(rdev->badblocks.count)) {
 		int rv = badblocks_check(&rdev->badblocks, rdev->data_offset + s,
 					sectors,
 					first_bad, bad_sectors);
-		if (rv)
+		if (rv) {
+			/*
+			 * badblocks_check() reports the entire overlapping
+			 * bad range in device sectors. With a positive
+			 * badblocks shift that range can start before
+			 * data_offset when data_offset is not block-aligned.
+			 * Clamp to the device data area before converting
+			 * to array-relative sectors.
+			 */
+			if (*first_bad < rdev->data_offset) {
+				sector_t delta = rdev->data_offset - *first_bad;
+
+				*first_bad = rdev->data_offset;
+				if (*bad_sectors > delta)
+					*bad_sectors -= delta;
+				else
+					*bad_sectors = 0;
+			}
 			*first_bad -= rdev->data_offset;
+		}
 		return rv;
 	}
 	return 0;
 }
 
-- 
2.47.3

