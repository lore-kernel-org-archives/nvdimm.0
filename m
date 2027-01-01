Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827189;
	b=eMM2e1iQBQt2qqHB/z/HMrZSg6GzaHPczZMtxcFNNmWvaha+FHyeK3m43scZDMciAJVO
	 9pfCB+h6bS8LHBG1NWucIgCh+j3+/erhOvNEOTFvl3sIYdUTTHnt6rb6PoHsXluQao8mP
	 LatwKBhDsi6k3aNMNF+ZnjgxqiLSM17eUOoHhGgO+6BHib5InTNPOyPvm2Cpg3nj4ssk6
	 iE6ProPuYkJ18dv7WcnUZJ87XoBH2qaTnwPnvD2e2+hL4coq4PXhexwzqQV0NYkfOqk2k
	 zK96kuzfs5aOQs4LGY+iDkeFWCCy8OAA2gkgrN21zLoELOKhXnYs72xPB4suoBRyEpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827189;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=rEkLshO5EV1ulyPNMgEEgrCrRzwJ0S3DIw3TMmew6yQ=;
	b=GztjELJ/2C1tsOLibjgolY554EJZ7x55PdnjoRSe8kz+FWeMr7hg9cUqbaKbPu7QYb6M
	 t+0GecCxv27IhrJJaLmroK3FbueKEjLAhYLTk/iZmo5oi7pCKXFqgK0DqF+BRHjUETVEj
	 zHI9JP9rj9PcvHR275aVaRzqbmKUlljh72GBUmEdvoNV1XjKd2XeLg00aw5+jQU5UKGmy
	 u47wSUOrXTg1bNIq2zef/+Bhc2v7oJZfi5P1OEmwU9vskc2P4/Gf3F8eckXjIF5N9lFnM
	 G0Jq4dvxuwNnlvu66tdhbJ49KIcCHD2Oirz00bU1laR0x5o4gyyGvznXiDBgv2CbUiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A66606A693;
	Fri,  1 Jan 2027 18:13:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540C21F000C4;
	Fri,  1 Jan 2027 18:13:06 +0000 (UTC)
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
Subject: [PATCH v2 26/32] badblocks: preserve the caller's IRQ state in _badblocks_clear()
Date: Sat,  2 Jan 2027 02:11:35 +0800
Message-ID: <20270101181141.463524-27-colyli@fygo.io>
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

On a zoned null_blk device without memory backing, null_lock_zone()
acquires the zone spinlock with spin_lock_irq(). Read requests,
regular writes to sequential zones and zone append requests may
all call null_handle_badblocks() while holding this lock.

When badblocks_once is enabled and an I/O request hits a bad block,
null_handle_badblocks() calls badblocks_clear() to clear the
corresponding bad range.

However, _badblocks_clear() uses write_seqlock_irq() and
write_sequnlock_irq(). It is possible that  write_sequnlock_irq()
unconditionally enables local interrupts even though the caller
still holds the zone spinlock.

This patch uses write_seqlock_irqsave() and
write_sequnlock_irqrestore() to preserve the caller's IRQ state,
as _badblocks_set() already does.

Fixes: 800c24391676 ("null_blk: introduce badblocks_once parameter")
Cc: <stable@vger.kernel.org> # 6.15+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 773859bca9f3..14c8c239ff90 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1090,10 +1090,11 @@ static int front_splitting_clear(struct badblocks *bb, int prev,
 /* Do the exact work to clear bad block range from the bad block table */
 static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 {
 	struct badblocks_context bad;
 	int prev = -1, hint = -1;
+	unsigned long flags;
 	sector_t bb_start, bb_end, bb_length;
 	sector_t end;
 	sector_t len = 0;
 	int cleared = 0;
 	u64 *p;
@@ -1103,14 +1104,14 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 		return false;
 
 	if (check_add_overflow(s, sectors, &end))
 		return false;
 
-	write_seqlock_irq(&bb->lock);
+	write_seqlock_irqsave(&bb->lock, flags);
 	if (!badblocks_shift_valid(bb)) {
 		/* badblocks are disabled */
-		write_sequnlock_irq(&bb->lock);
+		write_sequnlock_irqrestore(&bb->lock, flags);
 		return false;
 	}
 
 	/*
 	 * The badblocks table can only clear whole blocks. Round the
@@ -1143,11 +1144,11 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 	 * In both cases there is no complete block to clear. Return
 	 * true before calculating bb_length to avoid unsigned
 	 * underflow when bb_end < bb_start.
 	 */
 	if (bb_end <= bb_start) {
-		write_sequnlock_irq(&bb->lock);
+		write_sequnlock_irqrestore(&bb->lock, flags);
 		return true;
 	}
 
 	bb_length = bb_end - bb_start;
 
@@ -1245,11 +1246,11 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 		goto re_clear;
 
 	if (cleared)
 		badblocks_update_unacked(bb);
 
-	write_sequnlock_irq(&bb->lock);
+	write_sequnlock_irqrestore(&bb->lock, flags);
 
 	if (!cleared)
 		return false;
 
 	return true;
-- 
2.47.3

