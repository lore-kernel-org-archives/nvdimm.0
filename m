Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551312;
	b=LC/qcjPjQ1ADkEyX/ePdrE88wPz4KxWJB90WNRc0DqKH763yFPhDs/nUajkCuKoGkZih
	 AR1XLTEsqzS6az5mNXaMPV5zB76EVf1Z6D2JqbpuAqXpiLCLYzjJh9aM1qhOr/AS8UsDR
	 ZyA/NrGv5dVZtPYeYv2hDJvzW5K52hF1tk0MazbxncOy5zoaFecm8Pgjbf3Z2fY5bg/VB
	 X7sy7siarnXax/uQMy1s1zwHkgOC5oeecPotR7Ru80szZQ/YINGAkZjxLGpMVTFCz8ZU7
	 1YES7mxSl6b/4Rp4RjcWmijYgfKMJIPQkq+97c3Zg1V6h4TieidxZ3qOQG4nn2hi2Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551312;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=pkP96polAxLmGoTO3JGmlZlMtSdpnLNHb42WaslHlvg=;
	b=zgIN+i3CA9JGENiGQWuoYwedgFSbJSfjDQOin46vm8IJ72nXG4JzplF3xZ7tqD9ktpOv
	 AQsll90OZBC8Vxahmkrm6mhkTS8lX+Rjz6SknCLIVyyErfQqb/dgAzgfx1+pqwPK9sZ0s
	 FXyRi8lNqay8zA2NPBu2RkJOFNvwFB5MQ+/f7QvSq1/6pCAQPUHSaLVn79drzaAszZTS8
	 H6m69BVy3aaB92q2G3cCCC1ZrqHLc8EpOspU5ZZdJFbJyMlaSypuwdkXWFwCQk1KqLLbG
	 gYWvTSB9vh3+wwDIDaRrC4zGoVhwdzWFa8vPuAj7q9YT1nJj8teKe8Svo6QVkPquc4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822E4606A6AB;
	Tue, 29 Dec 2026 13:35:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7FC1F000DC;
	Tue, 29 Dec 2026 13:35:08 +0000 (UTC)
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
Subject: [PATCH 20/25] badblocks: preserve the caller's IRQ state in ack_all_badblocks()
Date: Tue, 29 Dec 2026 21:33:38 +0800
Message-ID: <20261229133343.253158-21-colyli@fygo.io>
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

The current MD callers enter ack_all_badblocks() with local interrupts
enabled. As an exported badblocks API, ack_all_badblocks() should not
rely on this assumption.

As a defensive measure, use write_seqlock_irqsave() and
write_sequnlock_irqrestore() to preserve the caller's IRQ state,
as _badblocks_set() and _badblocks_clear() already do.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 804ec8f68269..0b53c6af4305 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1436,14 +1436,16 @@ EXPORT_SYMBOL_GPL(badblocks_clear);
  * persistent metadata can use this function after committing the
  * badblocks table to persistent storage.
  */
 void ack_all_badblocks(struct badblocks *bb)
 {
+	unsigned long flags;
+
 	if (bb->page == NULL || bb->changed)
 		/* no point even trying */
 		return;
-	write_seqlock_irq(&bb->lock);
+	write_seqlock_irqsave(&bb->lock, flags);
 
 	if (bb->changed == 0 && bb->unacked_exist) {
 		u64 *p = bb->page;
 		u64 start = 0;
 		int src, dst = 0;
@@ -1497,11 +1499,11 @@ void ack_all_badblocks(struct badblocks *bb)
 		 * clear them.
 		 */
 		bb->count = dst;
 		bb->unacked_exist = 0;
 	}
-	write_sequnlock_irq(&bb->lock);
+	write_sequnlock_irqrestore(&bb->lock, flags);
 }
 EXPORT_SYMBOL_GPL(ack_all_badblocks);
 
 /**
  * badblocks_show() - sysfs access to bad-blocks list
-- 
2.47.3

