Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827208;
	b=PCH6+imo6ciQxVmqMXRaxEuCWqaNixAvbXXCq61IfI1CGKNb+4vM65cNboxYWceattM2
	 XkgrW4+5bkDhUIGkEbc0o+3RXSLjJLfJy/j6dfxOOv2eOr775WZ71yMasoSNUNBUJptEu
	 rDWiU0G1as//i6+PNjhUG50q6w4BqaSAZrGuAw7weje/khpePWnUJx8bi5S4q0HFKxDHa
	 sw/ngWM5HxlzRYtVvb+TFsGFiHzyW1ChRM2c44yFUn/aY7aTADj5Eskmp3Qi6wIYJGVeu
	 KIszZlvC/SAmUGV4Ca2yf8/lJ89LBmIVh23x3kxhOlfUHsBEwGpXyNs0Omd5aWJYXJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827208;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bep+68jdCz/QVnLElF6jBT0MeaHBjPHX7rCIdICymt0=;
	b=HFKDPwR/IpJpIrfz43A5Xkhl08nIZZu7YxPtncBLCXokjFSWpYGjTg+wWoefRh4yRJSS
	 ETAAy+xYlbgTPUGJM5GnLlJHXiFK7a2MtSFrjF7NYiFWYLqzNiaW4juBui00kXbkIYdQZ
	 vQ2j+yFcR5gL2uDy5FQfDC/vVfueoaDNTdLI/uVGyfrMo/ziIfCjPDdzvPI2P15TKno/Y
	 XPKs0bX1YBqoNGp+GILuuHTZIkUXvKeuGS8qSrpKEXRKUAEXsuUzVtGgKyGgAeh4qx3Mf
	 mkYIpAkfx/gdhbezVXYpbez9jmihhzLQvh4WvG5lL970qGuGoWSBuyMKBvulqPDVy5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58064606A6B1;
	Fri,  1 Jan 2027 18:13:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708F01F000D0;
	Fri,  1 Jan 2027 18:13:25 +0000 (UTC)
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
Subject: [PATCH v2 32/32] MAINTAINERS: Add Coly Li as maintainer for badblocks
Date: Sat,  2 Jan 2027 02:11:41 +0800
Message-ID: <20270101181141.463524-33-colyli@fygo.io>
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

I rewrote most of the badblocks code several years ago. Since then,
I have continued to maintain the code and tried to respond promptly
to bug reports and patches on the linux-block mailing list.

Recently, I have been slow to respond to some badblocks bug reports
and fixes because I was not on the To: list. One reason is that
contributors do not always know who to send badblocks patches to.

This patch adds a BADBLOCKS entry to MAINTAINERS and lists me as
the maintainer. Contributors can then find my current email address
and send bug reports and patches directly to me so I can respond
promptly.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..8284cf959884 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4750,10 +4750,17 @@ F:	Documentation/ABI/testing/sysfs-class-backlight
 F:	Documentation/devicetree/bindings/leds/backlight
 F:	drivers/video/backlight/
 F:	include/linux/backlight.h
 F:	include/linux/pwm_backlight.h
 
+BADBLOCKS
+M:	Coly Li <colyli@fygo.io>
+L:	linux-block@vger.kernel.org
+S:	Maintained
+F:	block/badblocks.c
+F:	include/linux/badblocks.h
+
 BARCO P50 GPIO DRIVER
 M:	Santosh Kumar Yadav <santoshkumar.yadav@barco.com>
 M:	Peter Korsgaard <peter.korsgaard@barco.com>
 S:	Maintained
 F:	drivers/platform/x86/barco-p50-gpio.c
-- 
2.47.3

