Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818165;
	b=JfrVlaoy79//6Nkm1pBPPMFe+B6ylOr6ss/mLZPsmPq4HsHYi8M+izLk7KCnRNig5CB9
	 fFQrGf3eje2iZiVR8/b4z23ZkEtp9i6ZPUu4vJ6EHJpfzeTN42JGnD1IgB8889h94L48a
	 /TSMiEORETGaturp/r9V2mlbQ2g/MaRBC1RUIBvglwMLXa6v2+imJxu16q+Q6BKTRi8OU
	 R54mkjxL1JIPLGT8p8BJhGTpYY5FEVnTuDo5b1FLPEt8F+oDxH454jvIUFU4+OL2I1KMS
	 QT8AfLv/+T+llHjqFg63nSnpv81DNEpqg4XqLzy7v+1ATi6yBxhBDdr1ingbA6AXI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818165;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=MGKgGM7BvptNTNeOMPzqTXRixfFKlP1saJsmgj+QX/8=;
	b=cLZK5HchxrsNk0TzmEZTh/ScU6qsWYzxC85CBmBC2i4Q0ZWmAOHNUhfBcSnQ/pd+oWz/
	 JVVhmjgLe7Qb3AH5EjNUTDaHrDsntgARajHk/PaYdTomd1m2PGd/zrDOoZhvDxa/q71ah
	 Ze4269VQcEwPD8r9CfQ9exOQpgU3LnLETY3CImhH55es8cMF0OI8PvUqlexk7SRPRGTpL
	 8r6sgbK7V0fVSdAOMaRosx8a0Iw62njoDzOf0buBEW8VwY+N5M0uz3sernKFPS0t9cTGR
	 pYk75xJDzuk2D7WGeEyBn0dWTqwtb9ZW6s9dEtwoKtNFj/gpPyhzj2A7PXnotu/02FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8DF606A683
	for <nvdimm@lists.linux.dev>; Fri,  1 Jan 2027 15:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8DF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S8;
	Fri, 01 Jan 2027 23:42:39 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: vishal.l.verma@intel.com,djbw@kernel.org,dave.jiang@intel.com
Cc: alison.schofield@intel.com,iweiny@kernel.org,nvdimm@lists.linux.dev,linux-kernel@vger.kernel.org
Subject:
 [PATCH] nd/btt: use proper memory barriers for arena->rtt synchronization
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814718.715276.17538961117874005715@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S8
X-Coremail-Antispam: 1UD129KBjvJXoWxCw4fGrWDuFyfKFyrJF13Arb_yoW5KF48pr
	Z8KFWDZFZ8XF1UZr4DXFyDuFWSkan5CFy3WryFka4I9F45Jr13ZFWkAFyvvrWUCr1vqrW8
	Zw4jkrWDt34DJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_XrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnI
	WIevJa73UjIFyTuYvjxUyOB_DUUUU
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
with smp_store_release() on both exit paths, and place smp_mb() plus
smp_load_acquire() around the arena->rtt[i] wait loop in btt_write_pg().

Fixes: 5212e11fde4d ("nd_btt: atomic sector updates")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb and checked the
store-buffering interleaving under x86-TSO (before: both sides miss;
after: prevented). Not tested on NVDIMM hardware.
diff --git a/drivers/nvdimm/btt.c b/drivers/nvdimm/btt.c
index d7d2268..fde8cad 100644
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
@@ -1354,10 +1353,17 @@ static int btt_write_pg(struct btt *btt, struct bio_integrity_payload *bip,
 
 		new_postmap = arena->freelist[lane].block;
 
-		/* Wait if the new block is being read from */
-		for (i = 0; i < arena->nfree; i++)
-			while (arena->rtt[i] == (RTT_VALID | new_postmap))
+		/*
+		 * Order the preceding map update before reading arena->rtt[].
+		 * Pairs with smp_mb() in btt_read_pg().
+		 */
+		smp_mb();
+		/* Wait if the new block is being read from. */
+		for (i = 0; i < arena->nfree; i++) {
+			/* Pairs with smp_store_release() in btt_read_pg(). */
+			while (smp_load_acquire(&arena->rtt[i]) == (RTT_VALID | new_postmap))
 				cpu_relax();
+		}
 
 
 		if (new_postmap >= arena->internal_nlba) {

