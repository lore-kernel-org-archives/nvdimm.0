Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798866928;
	b=SE6Dow6SR+idrG2UX+oUJKp184VGc8Ju4kbZErIAR4r8AwSVCXk+M+p/FEWcOPoPNiUC
	 3acmrAkcTCGHyAnJWUrt4IYIVLIi2IWJNQzEsZ7FGGFqsaCt2NAR5qzjM+JwkB7Fahtcw
	 vNcl91m19cnDUwWVG8D/KyAMH3Li1BPc2wcLqFMqQIHuPKptHvYwbm/ws5MlX7hvHGriU
	 gEtPH+XkRwaKkRApHZ6IjNo9INpGwR4jOPYwUhLsixR9DWV18+1CYRXYrZKewyJiGccX5
	 bbrF1ABQ0dA9yw7ElvacBhtpt/jxXa5l8BiXTlRT/ZDqP08uERMnENHe1/rfgrlxiVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866928;
	h=DMARC-Filter:Received:From:To:Cc:Date:Message-ID:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=Tan5loxGDBuaTlHMIoJpbz74rFdRvmhyBfpuFv29+4c=;
	b=sbjql3NGYTYbJzQIoGcGQAurijNC6dhPIl5oABfwFlB2N/DdcwrYxm2p/9XdrDtxiiC3
	 5tCtwYZoYxOl+Edd4iZ6zanpyUiIIQ6b1hgReH3uCZd8+C8OA8VpXh/P5vC85KnklcH0R
	 IF4dU9MblftsmgY2r1zA08t8aT9SZyr/kxXNcYSGyzdz9F4VI8J4GyyI1afIFv2AviJ7w
	 fnj8Z6uis4Zo0luvqRbbr3mYoTkGTReolueYFwygwRDgD5VSCMTesEvdqkgavNx45z1LR
	 ZBZVkBwFFBs91SNLp3AjSX0uG9tbOmt8xYeHqLkT6kTQEAYm/WbvU47RgxO4KYvAkPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437A2606A683
	for <nvdimm@lists.linux.dev>; Sat,  2 Jan 2027 05:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437A2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABn8VzlhzhreE5nAQ--.11976S5;
	Sat, 02 Jan 2027 13:15:17 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: vishal.l.verma@intel.com, djbw@kernel.org, dave.jiang@intel.com
Cc: alison.schofield@intel.com, iweiny@kernel.org, nvdimm@lists.linux.dev,
 linux-kernel@vger.kernel.org
Date: Sat, 02 Jan 2027 13:15:17 +0800
Message-ID: <179886691784.2755348.17044632966281227122@otcaix.iscas.ac.cn>
In-Reply-To: <179881814718.715276.17538961117874005715@otcaix.iscas.ac.cn>
References: <179881814718.715276.17538961117874005715@otcaix.iscas.ac.cn>
 <sashiko-outbox-294844@kernel.org>
Subject:
 [PATCH v2] nd/btt: use proper memory barriers for arena->rtt synchronization
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowABn8VzlhzhreE5nAQ--.11976S5
X-Coremail-Antispam: 1UD129KBjvJXoWxCw4fGrWDuFyfKFyrJF13Arb_yoWrXr4Upr
	Z8KFWDXF98XF1Uur4DX3WDuFWS9a95CFy3WryF9a4I9F45Jw43ZrWkAFyvv3yDCrZ7XrW8
	Zw4UCrWkt34DAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7
	AKxVWUAVWUtwCY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUksaBUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

btt_read_pg() publishes arena->rtt[lane] = RTT_VALID | postmap and uses
a compiler-only barrier() to keep that store ahead of the verifying
btt_map_read(), which does not prevent store-load reordering on x86-64
TSO, ARM64, or RISC-V. btt_write_pg() reads arena->rtt[i] without
READ_ONCE() or an acquire barrier, and on weakly ordered architectures
neither pmem_wmb() (store-store only) nor mutex_lock() in
nd_region_acquire_lane() (acquire-only) orders the prior map update
before reading arena->rtt[i].

If btt_read_pg()'s verification read executes before its RTT store
drains while btt_write_pg() finishes remapping and observes RTT_INVALID,
btt_write_pg() can overwrite the block mid-read and expose another
sector's data. Clearing arena->rtt[lane] to RTT_INVALID on exit also
lacks release ordering after btt_data_read() and btt_rw_integrity().

Replace barrier() with WRITE_ONCE() and smp_mb(), clear arena->rtt[lane]
with smp_store_release() on both exit paths, and in btt_write_pg() emit
smp_mb() before scanning arena->rtt[] with READ_ONCE(), followed by a
single smp_acquire__after_ctrl_dep() after the scan loop.

Fixes: 5212e11fde4d ("nd_btt: atomic sector updates")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Replace per-iteration smp_load_acquire() in btt_write_pg()'s RTT scan
  loop with READ_ONCE() plus a single smp_acquire__after_ctrl_dep()
  after the loop to avoid BTT_DEFAULT_NFREE (256) acquire barriers per
  uncontended sector write (flagged by Sashiko review).

Verified against torvalds/linux 4282ca8931bb (git apply --check).
Not tested on NVDIMM hardware.

diff --git a/drivers/nvdimm/btt.c b/drivers/nvdimm/btt.c
index d7d2268..136c5b8 100644
--- a/drivers/nvdimm/btt.c
+++ b/drivers/nvdimm/btt.c
@@ -1241,12 +1241,9 @@ static int btt_read_pg(struct btt *btt, struct bio_integrity_payload *bip,
 				goto out_lane;
 			}
 
-			arena->rtt[lane] = RTT_VALID | postmap;
-			/*
-			 * Barrier to make sure this write is not reordered
-			 * to do the verification map_read before the RTT store
-			 */
-			barrier();
+			WRITE_ONCE(arena->rtt[lane], RTT_VALID | postmap);
+			/* Order RTT store before map_read(); pairs with btt_write_pg(). */
+			smp_mb();
 
 			ret = btt_map_read(arena, premap, &new_map, &new_t,
 						&new_e, NVDIMM_IO_ATOMIC);
@@ -1278,7 +1275,8 @@ static int btt_read_pg(struct btt *btt, struct bio_integrity_payload *bip,
 				goto out_rtt;
 		}
 
-		arena->rtt[lane] = RTT_INVALID;
+		/* Order data/integrity reads before clearing RTT. Pairs with btt_write_pg(). */
+		smp_store_release(&arena->rtt[lane], RTT_INVALID);
 		nd_region_release_lane(btt->nd_region, lane);
 
 		len -= cur_len;
@@ -1289,7 +1287,8 @@ static int btt_read_pg(struct btt *btt, struct bio_integrity_payload *bip,
 	return 0;
 
  out_rtt:
-	arena->rtt[lane] = RTT_INVALID;
+	/* Order data/integrity reads before clearing RTT. Pairs with btt_write_pg(). */
+	smp_store_release(&arena->rtt[lane], RTT_INVALID);
  out_lane:
 	nd_region_release_lane(btt->nd_region, lane);
 	return ret;
@@ -1354,10 +1353,20 @@ static int btt_write_pg(struct btt *btt, struct bio_integrity_payload *bip,
 
 		new_postmap = arena->freelist[lane].block;
 
-		/* Wait if the new block is being read from */
+		/*
+		 * Order the preceding map update before reading arena->rtt[].
+		 * Pairs with smp_mb() in btt_read_pg().
+		 */
+		smp_mb();
+		/* Wait if the new block is being read from. */
 		for (i = 0; i < arena->nfree; i++)
-			while (arena->rtt[i] == (RTT_VALID | new_postmap))
+			while (READ_ONCE(arena->rtt[i]) == (RTT_VALID | new_postmap))
 				cpu_relax();
+		/*
+		 * Order the RTT checks above before writing the block.
+		 * Pairs with smp_store_release() in btt_read_pg().
+		 */
+		smp_acquire__after_ctrl_dep();
 
 
 		if (new_postmap >= arena->internal_nlba) {

