Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827157;
	b=LlSx0BdxTZs3OcFPdeuL58so/XeiOGNbq9DqMjSwKgzQyx/IgvfkrcxyEbgOuC05rElt
	 D1ITk/nqpcPD3sOvqwhoxpSUXlY6tCrzqu47xTHVl7nukWGmXENA5mCn9cnZazuJn9m7D
	 r5QuUiaiUwq+A/GyqjhUtrpsKWILkgttGBwxyoyaC52PNpMo5eXc/9m4Rg8taxkcfMXvG
	 +md+ptTyOvpk8qlpXbCLHjYu7L9Bvfn8SJ/uKQIcH6ez2Dw22GxjFsyRaOK8Z+r9ATWAe
	 yE0qhHcVyc9BkEROqxRXsDr/ut1a3TyCtk1jUSYjfzHBGL/6MvMPevGZjdsl+LnF8pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827157;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=pWFcnlw5Nw5PykyY2+F+gkM9WzJszZqdz5v7nOClMjs=;
	b=47aiBMIV8SFZS4tMC8ZfWCo7e0EpBwpCLVJeY2iRpXmK+ILfuLFYdkRp8Aif1DWw8XTn
	 nDZH3ZiABiv7ul60w2zDHUFFBjlhS/FWEciUiUHDRzFMXF8y9q2lv/1BCd0DKrHuA3164
	 PkdwpWP10+LHxiuuPPjFx8PaRS6X2r+LFePAh6BHW6yjrvGs06hnC461Zvs9u28Alg5SL
	 2tYvl86M7LhJg3G5attNuMdx7w/F6Yz+YQYZ3LeT64gxVpz8gGaIK8nJGSaMaUPWdCCAj
	 lgTADagJHvn/0RtfVKg8r9Sxi8JZOjlw+S0H3F8V028+LWFjZ7IAnqtHZN0sNH8YhOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B242606A689;
	Fri,  1 Jan 2027 18:12:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71BA61F000CA;
	Fri,  1 Jan 2027 18:12:34 +0000 (UTC)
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
Subject: [PATCH v2 16/32] badblocks: document the units used for bad block ranges
Date: Sat,  2 Jan 2027 02:11:25 +0800
Message-ID: <20270101181141.463524-17-colyli@fygo.io>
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

Document how to serialize changes to the block size with updates
to the table and why writers must disable local interrupts.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c         | 20 ++++++++------------
 include/linux/badblocks.h | 24 +++++++++++++++++-------
 2 files changed, 25 insertions(+), 19 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index e7b4964fdf26..d03af143a0c1 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -547,12 +547,12 @@ static bool can_merge_front(struct badblocks *bb, int prev,
 	return false;
 }
 
 /*
  * Do forward merge for range indicated by 'bad' and the bad range
- * (from bad table) indexed by 'prev'. The return value is sectors
- * merged from bad->len.
+ * (from bad table) indexed by 'prev'. The return value is the
+ * number of blocks processed from bad->len.
  */
 static int front_merge(struct badblocks *bb, int prev, struct badblocks_context *bad)
 {
 	sector_t sectors = bad->len;
 	sector_t s = bad->start;
@@ -1011,11 +1011,11 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 	return bb_length == 0;
 }
 
 /*
  * Clear the bad block range from bad block table which is front overlapped
- * with the clearing range. The return value is how many sectors from an
+ * with the clearing range. The return value is how many blocks from an
  * already set bad block range are cleared. If the whole bad block range is
  * covered by the clearing range and fully cleared, 'delete' is set as 1 for
  * the caller to reduce bb->count.
  */
 static int front_clear(struct badblocks *bb, int prev,
@@ -1335,23 +1335,19 @@ static int _badblocks_check(struct badblocks *bb, sector_t bb_start,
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
- * We will sometimes want to check for bad blocks in a bi_end_io function,
- * so we use the write_seqlock_irq variant.
+ * Since badblocks_check() may be called from a bi_end_io function,
+ * writers must disable local interrupts while holding the seqlock.
  *
  * When looking for a bad block we specify a range and want to
  * know if any block in the range is bad.  So we binary-search
  * to the last range that starts at-or-before the given endpoint,
  * (or "before the sector after the target range")
diff --git a/include/linux/badblocks.h b/include/linux/badblocks.h
index 2410ef8fd487..5a143598d821 100644
--- a/include/linux/badblocks.h
+++ b/include/linux/badblocks.h
@@ -17,14 +17,24 @@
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
+ *
+ * To change the block size of a live table, hold the write seqlock
+ * and check that the table is empty. Changing the shift would give
+ * existing records a different meaning.
  */
 #define MAX_BADBLOCKS	(PAGE_SIZE/8)
 
 struct badblocks {
 	struct device *dev;	/* set by devm_init_badblocks */
@@ -42,13 +52,13 @@ struct badblocks {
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

