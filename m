Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551299;
	b=JIoa/EcOiRT5N8PYxAoAVXnP60P16sD/UqChub5W6lQp4FMsLjU5sttDwDtDyv4Ow3jA
	 4HrqCkKsMA4HdVH5uY7K4EIxDX+aAZLsE8dhz3XfQ8MCxQH6yH4pER1D02lMba57QCndq
	 fsjwxkmjYOG1XYUElAQ32/66gdIo6x2bM0D6EWjwi5K3F2xA8D4Sw3dXFuP2rHQWFnUzS
	 FM2eIwM4k6o7XqqAJiwsagMfkVMu4aDhk4lvQvM1jjXYakPD8iQS1PIz8zQDWmuY7QxlO
	 lSrWAy6O/W1IvJwzVPbArnRpThkjMz2RPoAJQbawvSfLdprgZHxXM0WEk5LZC8etanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551299;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=o6ZxNWBw+YOzEU9G1emhMt6mNyJ0fjlLS+yHDcAvEuQ=;
	b=Nlku5TFMLs7jDj/SGao85wOvU5EzhdP8leENS6+7TZPJAUkIn6W9gF0jYK32QlFtxsPd
	 7Fsuq3puVD6Xi5zyWn02lMiuX8ZgJVd1xXcGxzzddBWa5rvKgBBfnHD2tfPCgEhRwXgph
	 yw9qiH4GGM4tECrlJezpPsKuqfOhltS84emisOfbtLB6Jhvwj8kXL7ORedzR+KnbS/sUC
	 /LU3WcioBjknenXF7zio6nGEgx/nRAki+JK7JeEGQMc01RELry0JzGckRnA3qKllQFGIS
	 qzOnsjZ27+pIgkFCdp7Kw9IC2WsMdsUiZvn89vrh1o0BWBx36LwU2GYTAwkhddSyOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDCE606A6A1;
	Tue, 29 Dec 2026 13:34:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FBE21F000D9;
	Tue, 29 Dec 2026 13:34:56 +0000 (UTC)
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
Subject: [PATCH 17/25] badblocks: initialize unacked_exist and changed in __badblocks_init()
Date: Tue, 29 Dec 2026 21:33:35 +0800
Message-ID: <20261229133343.253158-18-colyli@fygo.io>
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

__badblocks_init() resets the record count and allocates a zeroed
page for the badblocks table, but leaves bb->unacked_exist and
bb->changed untouched.

This implicitly assumes that the caller supplies a zero-initialized
badblocks structure. This assumption may not hold in two cases:

1) The caller allocates the badblocks structure without zeroing it.
2) The caller reuses the badblocks structure after badblocks_exit().

In both cases, the flags may incorrectly indicate that the empty
badblocks table contains unacknowledged records or has been modified.

This patch initializes bb->unacked_exist and bb->changed to zero
alongside bb->count in __badblocks_init().

Fixes: 9e0e252a048b ("badblocks: Add core badblock management code")
Cc: <stable@vger.kernel.org> # 4.5+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/block/badblocks.c b/block/badblocks.c
index 07bf45a0897e..65ef4b34ba1c 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1587,10 +1587,12 @@ EXPORT_SYMBOL_GPL(badblocks_store);
 static int __badblocks_init(struct device *dev, struct badblocks *bb,
 		int enable)
 {
 	bb->dev = dev;
 	bb->count = 0;
+	bb->unacked_exist = 0;
+	bb->changed = 0;
 	if (enable)
 		bb->shift = 0;
 	else
 		bb->shift = -1;
 	if (dev)
-- 
2.47.3

