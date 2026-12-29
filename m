Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551248;
	b=rAufMahTvzOHOavIPraXp5Pt9h5WZZ8yH9sIN50XDiwJqRm4JuiJffPIrY4dpGVyQAom
	 AkFp01u7C9SCVkNw+oK3XJyz3aeNtYgSVg8LDhE3Tb5TYcjDqVHdOHVi8mgEFdt94IylL
	 niC74Wu6dUA2la5JaBJs5m8dqhLQUavMR9nOA3aZWQSGDhzt18OfMFXm/ea5Mn9TKi+OY
	 /E6PTnV/BiQyE4Yhm7d+DnBMgqj3QwvqggshHi7pXWnODidE6zxFt8ypk+fed3OTR1ByC
	 7YeJXYdzvUHTw99NqCF6SEcHqGmVF9Uj8pq8yAVKP6p60O2GXw7lWO18Rz2B7vg9v5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551248;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=WtF4H0NYq2Lc3RWeB8EmCadwedChYjyxeOKRBFK3+fk=;
	b=uhJ0Vp7otGpNcAM+rUu3h6eyV/FJalaDez15JTS/HtIT6U9+H4Up3IOmp201P2ZSFpoe
	 e912rsAUaS6N2Ome7woByAgdT8P4Q30P4XDNi6XVO2HFu8yoeSFIIy+SwGU9vGOQfB/PP
	 DkS9tj3FSkwS80bh18UzPr2b2XYhqePuI7XHIDWOx4nrs00qXkvg3cZ8TKTVKcLcf/bTA
	 Pw6jNgCdNwmWk4HZOjjhMM9+VuDwE0fdqMXbMyWa32aXA/cBeJhovhQZaoCuQt0HKV+jj
	 aNlyNWQ1y3ueDmYPwRHi7uD6d6nGvLzUU+QNKjcKfnl3/AXmCbm1pmLbN4X6MFzoO0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8734F606A683;
	Tue, 29 Dec 2026 13:34:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9EF1F000DA;
	Tue, 29 Dec 2026 13:34:05 +0000 (UTC)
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
Subject: [PATCH 04/25] badblocks: return early on invalid input to badblocks_check()
Date: Tue, 29 Dec 2026 21:33:22 +0800
Message-ID: <20261229133343.253158-5-colyli@fygo.io>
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

badblocks_check() warns if badblocks are disabled or the requested
sector count is zero, but continues to convert the range to block
units. A negative shift count makes the conversion undefined. An
empty range starting inside a block can be converted to a one-block
lookup and incorrectly report a bad block.

This patch checks the return value of WARN_ON() and returns 0 if
the input is invalid, avoiding the subsequent sector range conversion
and badblocks table lookup.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Fixes: 3ea3354cb9f0 ("badblocks: improve badblocks_check() for multiple ranges handling")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 7c6956be8dcc..5fada2621715 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1326,11 +1326,12 @@ int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 {
 	sector_t bb_start, bb_length;
 	unsigned int seq;
 	int rv;
 
-	WARN_ON(bb->shift < 0 || sectors == 0);
+	if (WARN_ON(bb->shift < 0 || sectors == 0))
+		return 0;
 
 	/*
 	 * Convert the sector range to badblock block size units.
 	 * Round the start down to the first badblock block size boundary
 	 * and round the length from that boundary up to include every
-- 
2.47.3

