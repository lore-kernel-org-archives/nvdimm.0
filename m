Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904318;
	b=kQHEchuJuzUb6PF4bK/QiVKVkgDF84QdHWJCyXLP725V3WNlS3s2Snr4DghtYBBnaDRo
	 XD6JlQuCgb44z6CQcrtr4iNEq/+rkdPnu0XmnbmvWaV2NUPkVQKTUvqnzsWG7DXUsd1mY
	 yL7cAhSoICG+3DMGsVCix7Sz4BBhELGA3WD6BMoLXfaGrBgyWgNZiePBjzy/9iwM+WBBt
	 RFvxFHEmDZXyl0R4gFI7t8g7h7fxNdTvmKJi8o/NgbCvjx91FSaE/+JpPiXl3aC6dXqjB
	 zeSPgmNMZ1OxfvI8MsTCyz7/z0WGQaJD+PVr5N3/q+wtFR/NgJ9JbV2jo6lcHx4OR2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904318;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=gC2Jkzia32MLk8joD0qcTHguZUh5XNiU+De9ZLOGuoE=;
	b=Pv/zDWlFFQjflyONv7mW3WYnDAeD8/7PkCcjrETMp45z7sLpWULTyREXRUBoMCj3syFA
	 s04uHQhtR+rKwrN+xf1GyNJSVAiTpnh/3zRPSwoQeCsCS6NymELBmsSevBjx+ZLoSC8RG
	 xjeRPp8qzMaIoIN9VKFyvFb8jYG1yYd6AIHO7+EAmmcarr/58ZCO/8WgTAb6s857Y6PwO
	 7ZvADUX9eIdD/MBe56Eue6dO30F2DFMUyI8MubMYSqgIOLfOBHAtOuHjzB8Wv+GFq1yw1
	 /nE0aOH9SGp9Qs0hTRTTgerJmttWRPeDiYjcHDLSukpP+DzScy0SfZOLHyspJrKYoag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D80606A31A
	for <nvdimm@lists.linux.dev>; Tue, 22 Dec 2026 01:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from localhost.localdomain (unknown [159.226.228.94])
	by APP-01 (Coremail) with SMTP id qwCowAAn8O+x1ylrlGeJAA--.61410S2;
	Tue, 22 Dec 2026 09:51:53 +0800 (CST)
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
Subject: [PATCH] libnvdimm/bus: flush async registration before kill_device() in ND_SYNC
Date: Tue, 22 Dec 2026 09:51:43 +0800
Message-Id: <20261222015143.80524-1-huanggaobin23@semi.ac.cn>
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
X-CM-TRANSID:qwCowAAn8O+x1ylrlGeJAA--.61410S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGrWUCryUZrWktr43WFWDtwb_yoW5Zw15p3
	45Ja45GrWvgr4kua1xZrWxZFyru3WIkw4rZrWrt34Ikr95Jr90yrWFqFW7Xay8ArW7CF10
	vr9xtrsYkr4UArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6w4l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUgYFCDUUUU
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiBgUJDGsp1fEGYwAAsF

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
synchronization in case a concurrent ND_ASYNC unregistration releases
the device.  Also guard kill_device() on dev->p in case asynchronous
device_add() failed before initializing dev->p, and synchronize again
if another thread already claimed the kill state via ND_ASYNC so
ND_SYNC still returns only after unregistration completes.

Fixes: 8aac0e233891 ("libnvdimm/bus: Prevent duplicate device_unregister() calls")
Cc: stable@vger.kernel.org
Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
---
Tooling note:
Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
assistant helped draft the initial analysis, patch, and changelog;
I reviewed all code changes and verified the fix under KASAN+LOCKDEP
in KVM.

 drivers/nvdimm/bus.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/nvdimm/bus.c b/drivers/nvdimm/bus.c
index 45b7d75..3189c58 100644
--- a/drivers/nvdimm/bus.c
+++ b/drivers/nvdimm/bus.c
@@ -571,21 +571,23 @@ void nd_device_unregister(struct device *dev, enum nd_async_mode mode)
 		break;
 	case ND_SYNC:
 		/*
-		 * In the sync case the device is being unregistered due
-		 * to a state change of the parent. Claim the kill state
-		 * to synchronize against other unregistration requests,
-		 * or otherwise let the async path handle it if the
-		 * unregistration was already queued.
+		 * Flush any pending async registration so dev->p is
+		 * initialized before kill_device() inspects it. Hold a
+		 * reference across nd_synchronize() in case a concurrent
+		 * ND_ASYNC unregistration releases @dev.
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
-		nd_synchronize();
-		device_unregister(dev);
+		if (killed)
+			device_unregister(dev);
+		else
+			nd_synchronize();
+		put_device(dev);
 		break;
 	}
 }
-- 
2.34.1

