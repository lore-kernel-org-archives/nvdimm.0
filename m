Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551308;
	b=ncdBEG28ic4iM722YevJr/ZZ9b/FtZaLISG4x5JGYnJVkYXmXCU6LUMKcnejxb8a/5b5
	 V8G7w42V4b+YYILinsWyA4xao+UNU+jGD+8PA8aq07gHWg4NCEhmnLgzzauDdsmQ23kUF
	 i/7cF9Obk1A3pRVFe2mHCsfDIxPAL0aNqNujNODvh6O5EHAnRC8gI0lDrc0Whcetudu+m
	 GP/+uDFSCBjRYymYut1cZQm0NTcz7huchNmTTbzspFFEDzvjU+YdX+roPV2AqEAale8IW
	 ySjhVCZZU9rKuB0nT5fybl6W+s0teq6jmlYTSGZq9P2yd4L07vAsGjggpm/Ipn1jtDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551308;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Ob6TSyO9tTJf944XPpJV3Mw0KORSzlwRaLT3hGJKVQk=;
	b=fwUMMqC4gYiSFDtK/hznEto+Tq930FCc2mSwGq4v3kUNQkd9TmnUwzJ0JbA12NF1b4Q5
	 rprnZ06fnwcmJAxno09JHrkOvrTfE1+UZhv9J00G7aNLbCBM80jjvXtwam5rJZeh7pnAl
	 KVZGKCHCmo5SuytQghOD3OPHGR9JxBEYxoP2Wwoa/b65NkwiyQvUrvTj9v07qkrKGo0wt
	 EZvLUeBYnNdf+0H5gxwRVefK+UQ2Nmz2VrAVjqxAUjd1f6gCE9392taNFQ5MueVG0E1Mt
	 i8tEXFyHGcy7wyH3guuRgmV8Fwr8aZPcnnt05Y3779hNX0zeHVd5dnOA1y9QWDMe/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA93F606A692;
	Tue, 29 Dec 2026 13:35:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514471F000D9;
	Tue, 29 Dec 2026 13:35:04 +0000 (UTC)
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
Subject: [PATCH 19/25] badblocks: preserve the caller's IRQ state in _badblocks_clear()
Date: Tue, 29 Dec 2026 21:33:37 +0800
Message-ID: <20261229133343.253158-20-colyli@fygo.io>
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
 block/badblocks.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index ed69320ecd37..804ec8f68269 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1071,10 +1071,11 @@ static int front_splitting_clear(struct badblocks *bb, int prev,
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
@@ -1123,11 +1124,11 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 	if (bb_end <= bb_start)
 		return true;
 
 	bb_length = bb_end - bb_start;
 
-	write_seqlock_irq(&bb->lock);
+	write_seqlock_irqsave(&bb->lock, flags);
 
 	bad.ack = true;
 	p = bb->page;
 
 re_clear:
@@ -1221,11 +1222,11 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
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

