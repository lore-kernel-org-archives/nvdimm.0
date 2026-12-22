Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906135;
	b=RgsYnLor6xbCINqMYYndibh/X+KYrmJfa9uxHnkuLKrWJ2Pp9Qf5XaFJFx6/vqgEGHCo
	 TV6oK7hs/Pxj5XCd6lnvijBdvsoY5rdmbA5HoTaCBj4mEhcUaJSJp50I8nJ5pAhf9wNub
	 8FLcmy1lOoooLR+MWo8A0vZtvjCwnS9O1lBV2YMCJ4ijTwFpdf8eLSne85NnLhD9K2r+1
	 5QSHgI9yoehuFgxzLCNsEwBD7ngrpMUBPTbNKZPKdRMIHyoyfj3QTCUMTm9Xi3MnQXTBR
	 oBSEa54+uwwC9p/BwCeQiNI7b3R6UUfCQri7zMybVVgSQByvFeQzdv2tqmnEuKBMVVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906135;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=6PAYVacAEZQ3y4ef524N09OV+j5dK7rnRvXuQ12NE3Q=;
	b=ga0TY7Xwf3gFnUpxVZneIVD9/MqfW05GWVASQ1wJmWy2UNQ8gvekPazLVg/I8SFrB7m9
	 mlPX54jC3jAvRk1LmlBQ+kpWj8PWEdXXNEhJSPHDskssNjDwCUhyb52B9kUowWG9g7EwO
	 84ak1QZol1wpVF298lQ4ximpWySoHFT7JOSF58cDbmjrbpH55yFV6I54KmYFALub9qOUn
	 ELQCtKZdtragcYPvWVyhLMqNveu2fQrahXoqS5+QnAcxM7BnEUXMZ0kX+KuV3TQkDNkb/
	 UIrMqERHuuaStiQ/+NFQTWOhsMS3WGp4wsHlHGOuQ7Vf1+iLxNNePiZRRJzgjTdGOkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BEF606A31A
	for <nvdimm@lists.linux.dev>; Tue, 22 Dec 2026 02:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from localhost.localdomain (unknown [159.226.228.94])
	by APP-05 (Coremail) with SMTP id zQCowAAXe0TK3ilr+v2RAA--.11318S2;
	Tue, 22 Dec 2026 10:22:10 +0800 (CST)
From: Gaobin Huang <huanggaobin23@semi.ac.cn>
To: nvdimm@lists.linux.dev
Cc: djbw@kernel.org,
	vishal@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	iweiny@kernel.org,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] libnvdimm/bus: flush async registration before kill_device() in ND_SYNC
Date: Tue, 22 Dec 2026 10:22:00 +0800
Message-Id: <20261222022200.93385-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:zQCowAAXe0TK3ilr+v2RAA--.11318S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGrWUCryUZrWktr43WFWDtwb_yoWrWr1Up3
	4UJa45GrWvgr4Duw4xZ3yxZFyru3WIkw4rZryrt34IkrWDJr98trZ0qFW7Xa48ArZrCFy0
	qr9Iqr4vkrWUArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU53DG3UUUUU==
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiDAIJDGsp1UcpvQAAsP

nd_device_register() schedules device_add(dev) asynchronously on
nd_async_domain after device_initialize(dev), leaving dev->p == NULL
until nd_async_device_register() runs device_add().

In nd_device_unregister(..., ND_SYNC), kill_device(dev) is currently
called before nd_synchronize():

	device_lock(dev);
	killed = kill_device(dev);
	device_unlock(dev);

	if (!killed)
		return;

	nd_synchronize();
	device_unregister(dev);

If a parent tears down a newly created region or child device before
nd_async_device_register() has executed device_add() (for example,
binding and immediately unbinding a CXL PMEM cxl_region, which calls
cxlr_release_nvdimm() -> nvdimm_region_delete()), kill_device()
unconditionally dereferences dev->p->dead while dev->p is still NULL:

	BUG: KASAN: null-ptr-deref in kill_device+0x4b/0xa0
	Read of size 1 at addr 0000000000000108 by task sh/103
	Call Trace:
	 kill_device+0x4b/0xa0
	 nd_device_unregister+0x58/0xc0
	 nvdimm_region_delete+0x26/0x30
	 devres_release_all+0xfb/0x150
	 cxlr_release_nvdimm+0x73/0xb0

Flush pending async registrations with nd_synchronize() before calling
kill_device(dev), holding a temporary device reference across the
synchronization in case a concurrent ND_ASYNC unregistration or failed
async registration releases the device.  Guard kill_device() on dev->p
in case asynchronous device_add() failed before initializing dev->p,
and keep the unconditional nd_synchronize() after kill_device() so any
async child registrations queued before kill_device() (or a concurrent
ND_ASYNC unregistration that won kill_device()) are drained before
device_unregister(dev) or returning.

Fixes: 8aac0e233891 ("libnvdimm/bus: Prevent duplicate device_unregister() calls")
Cc: stable@vger.kernel.org
Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
---
Changes since v1 [1]:
- Call nd_synchronize() unconditionally after device_unlock(dev) rather
  than only on the !killed path, so async child registrations queued by
  a probe running between the pre-kill nd_synchronize() and
  kill_device() are drained before device_unregister(dev) (flagged by
  Sashiko AI review).

[1] https://lore.kernel.org/nvdimm/20261222015143.80524-1-huanggaobin23@semi.ac.cn/

Tooling note:
Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
assistant helped draft the initial analysis, patch, and changelog;
I reviewed all code changes and verified the fix under KASAN+LOCKDEP
in KVM.

 drivers/nvdimm/bus.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/nvdimm/bus.c b/drivers/nvdimm/bus.c
index 45b7d756e..a27624f4a 100644
--- a/drivers/nvdimm/bus.c
+++ b/drivers/nvdimm/bus.c
@@ -571,21 +571,28 @@ void nd_device_unregister(struct device *dev, enum nd_async_mode mode)
 		break;
 	case ND_SYNC:
 		/*
-		 * In the sync case the device is being unregistered due
-		 * to a state change of the parent. Claim the kill state
-		 * to synchronize against other unregistration requests,
-		 * or otherwise let the async path handle it if the
-		 * unregistration was already queued.
+		 * Flush any pending async registration so dev->p is
+		 * initialized before kill_device() inspects it.  Hold a
+		 * reference across nd_synchronize() in case a concurrent
+		 * ND_ASYNC unregistration or failed async registration
+		 * releases @dev.
 		 */
+		get_device(dev);
+		nd_synchronize();
+
 		device_lock(dev);
-		killed = kill_device(dev);
+		killed = dev->p ? kill_device(dev) : false;
 		device_unlock(dev);
 
-		if (!killed)
-			return;
-
+		/*
+		 * Drain any async child registrations queued before
+		 * kill_device(), as well as any concurrent ND_ASYNC
+		 * unregistration if another caller won kill_device().
+		 */
 		nd_synchronize();
-		device_unregister(dev);
+		if (killed)
+			device_unregister(dev);
+		put_device(dev);
 		break;
 	}
 }
-- 
2.34.1

