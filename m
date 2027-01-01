Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827192;
	b=OzPwO8Q9s2x/R/Ltwd209GAKg+/QWj4o0tK73iLajhKXoRIpW3Ey0Pn9+xNrhxjkiksb
	 j37IorgeybwT61AlhcWHPTI9gtT0qfohRuWbCwbJ43vGGb8yIqArecUD4oB0kgxaqDJkO
	 Smf+V0jy0A87kM9Ooh2MxG6szlSWENeyJgHn2DDY5/ILc0ew79wkkk7grRz5Cwod+B7f0
	 O8ysnQ6oqoUCf+CcBJT4kJ10uiBX9QGx96c9FrmaUQVF7Out/svhAzOLGP71Ahr22jD25
	 CD7CxNIOACq54fpCYNZVIpaOUOxypzMHWx8WucrwW7V78WgW57lKHQQ58iUpJ75kUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827192;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=mCRm1lMCOVPQwEu9fumEB2QnFNjibF7mty4hdGyxSsw=;
	b=ji1KnhEnS3ErY4EkQqdxmZ6+MkEHZwb5DUuVNf6V/lzgI3B/vxnlasqRNrVNgWw0xcba
	 Y3/WvCT/au0xyvsfgouH3RgI2/vmVMxILk3iXLdrvbgubNXAVho7ZwVC5mA86CSMHG07K
	 /vDFs6K2kBGC03pburC1paE6EvAKFEGhejvXMMp6dgp6G/QEfPT/Pk9//EdW+S6mMACAQ
	 piIK1Aes/s7/zcnBByS0tagjbVUpObK9IMS+3GDLG70ZlQVGpysDL1O4ah5istHoHHuDN
	 LtiH/S2vbBbq1Q+CprgvWWC2gP5/0z7AEo07xkcw7EjDTCWHJwpYaUMpLo4i1takIkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578BE606A6BF;
	Fri,  1 Jan 2027 18:13:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804B21F000C4;
	Fri,  1 Jan 2027 18:13:09 +0000 (UTC)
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
Subject: [PATCH v2 27/32] badblocks: preserve the caller's IRQ state in ack_all_badblocks()
Date: Sat,  2 Jan 2027 02:11:36 +0800
Message-ID: <20270101181141.463524-28-colyli@fygo.io>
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
index 14c8c239ff90..90f5b55ec880 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1495,14 +1495,16 @@ EXPORT_SYMBOL_GPL(badblocks_clear);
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
@@ -1555,11 +1557,11 @@ void ack_all_badblocks(struct badblocks *bb)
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

