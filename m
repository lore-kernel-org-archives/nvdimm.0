Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551268;
	b=i5Rw9M2GsC7UwoF6j1vPuLDQt8Gjr88fqUNLUlkVuq/BcZX6Pxutvl2s4ChA5R1X5w2G
	 5+DC8I9bP+iRxOt8cHUuklhAlrnmUw+aODUON9oTnS2uok8rZCqqjqzZAY7VROEw7a8ba
	 v7OX0QO1S9nrCClyigfLs5e06McKipLOhnaW+9jDZKkYLd7/J8M0OfHVTFSlnp9lAggnE
	 SjpSLEdy8uyUs3zWY+csfn/Gq4JqUZ7/hOY4slWgwKz7lGLtLKCS+sF/hDhVgMOIf60m7
	 N7fyMOwNT9IOzf4cuK8Ia2h7vM4/9o03eAizwkiQUD5l+CQjMVQrgNvCRqymmKEuynw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551268;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=53wYOGXh460hPOcdXfoEmcqr4qY7EnXvGTh90tsFksU=;
	b=j9LmI8ULkK/wGjvburb9Mp3qPV4RtknmSHJaUTrLiMru6yneE0ET5nCzDhj3PhqDeFeb
	 sCuhhI3iv37GYzF/YauLeQyXLsBfs0XR2Xt8VRcrT4zgCcqFK79QInVekbHMAvH1FvpfF
	 e9nfKyzLsUxPRbep9cy/0KV5Wp0fTymdFLunq66rjpMIfHk3JGxaAB45vU7GpdwX4S6LW
	 iLB+oGbqGN7gqMyZGnt9JvK8yB4zA0TU5ZIp7HqZ6zI3MWJF3D4jzAQBfhgXvaTUD1Ql/
	 12UzMpcitmbG2Un2JL8CprjpDTFCncp8XiiRd2edLrDM83hbQw+GgsnG4hwpQw4PUxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D218A606A335;
	Tue, 29 Dec 2026 13:34:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04BB1F000DB;
	Tue, 29 Dec 2026 13:34:24 +0000 (UTC)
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
Subject: [PATCH 09/25] badblocks: document the units used for bad block ranges
Date: Tue, 29 Dec 2026 21:33:27 +0800
Message-ID: <20261229133343.253158-10-colyli@fygo.io>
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

The badblocks API takes sector ranges as input, while the badblocks
table stores the starting block number and block count of each bad
range. The badblocks block size is defined by bb->shift. When
bb->shift is positive, each block spans 1ULL << bb->shift sectors.

The existing comments describe the starting block number as a
sector number, which is only correct when bb->shift is zero. They
also do not explain that the 9-bit length field stores the block
count minus one.

This patch documents the badblocks block size and the layout of
the 64-bit record in include/linux/badblocks.h. It clarifies that
the start and len members of struct badblocks_context hold the
starting block number and the actual number of blocks, respectively.
The badblocks_check() documentation now explains the units used by
the caller and the table instead of repeating the record layout.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c         | 10 +++-------
 include/linux/badblocks.h | 20 +++++++++++++-------
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index ec77c33837be..cedcd35ee2c5 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1306,18 +1306,14 @@
  * @first_bad:	pointer to store the first bad range's start sector
  * @bad_sectors: pointer to store the length of that range in sectors
  *
  * We can record which blocks on each device are 'bad' and so just
  * fail those blocks, or that stripe, rather than the whole device.
- * Entries in the bad-block table are 64bits wide.  This comprises:
- * Length of bad-range, in sectors: 0-511 for lengths 1-512
- * Start of bad-range, sector offset, 54 bits (allows 8 exbibytes)
- * 'Acknowledged' flag - 1 bit. - the most significant bit.
  *
- * When bb->shift is positive, the table stores both the start offset
- * and length in badblock units rather than sectors. Each badblock
- * spans 1 << bb->shift sectors, allowing larger devices to be covered.
+ * The caller specifies the range to check in sectors and receives the
+ * first overlapping bad range in sectors. The badblocks table uses
+ * blocks of 1ULL << bb->shift sectors.
  *
  * Locking of the bad-block table uses a seqlock so badblocks_check
  * might need to retry if it is very unlucky.
  * We will sometimes want to check for bad blocks in a bi_end_io function,
  * so we use the write_seqlock_irq variant.
diff --git a/include/linux/badblocks.h b/include/linux/badblocks.h
index 996493917f36..4f89bd5ebf2f 100644
--- a/include/linux/badblocks.h
+++ b/include/linux/badblocks.h
@@ -16,14 +16,20 @@
 #define BB_LEN(x)	(((x) & BB_LEN_MASK) + 1)
 #define BB_ACK(x)	(!!((x) & BB_ACK_MASK))
 #define BB_END(x)	(BB_OFFSET(x) + BB_LEN(x))
 #define BB_MAKE(a, l, ack) (((a)<<9) | ((l)-1) | ((u64)(!!(ack)) << 63))
 
-/* Bad block numbers are stored sorted in a single page.
- * 64bits is used for each block or extent.
- * 54 bits are sector number, 9 bits are extent size,
- * 1 bit is an 'acknowledged' flag.
+/*
+ * The badblocks table stores bad block ranges in a single page,
+ * sorted by starting block number. Each 64-bit record contains:
+ *  - 54 bits for the starting block number.
+ *  - 9 bits for the block count minus one (1 to 512 blocks).
+ *  - 1 bit for the acknowledgment flag.
+ *
+ * The badblocks block size is defined by bb->shift. When bb->shift
+ * is zero, one block is one sector. When bb->shift is positive,
+ * each block spans 1ULL << bb->shift sectors.
  */
 #define MAX_BADBLOCKS	(PAGE_SIZE/8)
 
 struct badblocks {
 	struct device *dev;	/* set by devm_init_badblocks */
@@ -41,13 +47,13 @@ struct badblocks {
 	sector_t sector;
 	sector_t size;		/* in sectors */
 };
 
 struct badblocks_context {
-	sector_t	start;
-	sector_t	len;
-	int		ack;
+	sector_t	start;	/* Starting block number */
+	sector_t	len;	/* Actual number of blocks */
+	int		ack;	/* Acknowledgment state */
 };
 
 int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 		    sector_t *first_bad, sector_t *bad_sectors);
 bool badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
-- 
2.47.3

