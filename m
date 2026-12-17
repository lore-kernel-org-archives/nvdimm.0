Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499573;
	b=lqhOuNpUowZooRxZBCahzNZgm0GcQ4qKYr/muQMv57s5IdpywIpduBFVDwdi2MNctrol
	 hLpfy4XrYONy6yQpqFodXTvsyWQiMlB2ddmvOaeabg0F+2uLs2Ltqogj3IH5OexOGE6IR
	 p+RW/lQG2GaDoHlVe7rRWl+gb94YdtLmQs1dFqV/l2caTClcHVewOj6gi595iAvywXvSB
	 A3f9mbX1T69gx2c1C7+T7u/vepwztlpspOt0XFS4MrmS4eXS0pAVwMm7iL5mKiVspphpf
	 pZnP8sMldgLqeNAoXTrQtK2Z+gOY2PQnbq+cnPXf5m6hlnxhltOoveQJEqUmwXRGoZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499573;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=j6NLOwlDma3EdOK+wqXQz1pw9YT5U24C7t29Hf+9jok=;
	b=S8PEu+vE3B4CaaT2S1k01OBPdSnb597Z7ZbuY42hrxn+veHBoc1qDmNao5InSACg3pax
	 b7c20ACoiTYbsn3/yyTLJIu8eor0Ww1Q/5+mzHRrgZktQ5dzlHMgIV1vz5dk/JSQeUsjN
	 wILl5Zau2GG/QybPVXr8B+rFnCRTHS38AhIXqTkvMQtkofVaSpnGVyX6fYeiPWpAh7XyV
	 PkWNj4f8LglxDMVExEf7eFE0rCfkKHja9Wr8llFcpPJGYslBHh2t6Ku2X5S5RTsmPRb1s
	 CCszxSFda7yBZ4+Iznbx2+fmH2gPnKfRCNkAVZz+oE67NgzQ97A5wrA/VVSkqkCNVRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA336606A31D
	for <nvdimm@lists.linux.dev>; Thu, 17 Dec 2026 09:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA336606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from localhost.localdomain (unknown [159.226.228.94])
	by APP-01 (Coremail) with SMTP id qwCowAAn7u2jqiNr250uAA--.19808S2;
	Thu, 17 Dec 2026 17:26:03 +0800 (CST)
From: Gaobin Huang <huanggaobin23@semi.ac.cn>
To: nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org
Cc: djbw@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal@kernel.org,
	John@Groves.net,
	junho.cha@xcena.com,
	benjamin.cheatham@amd.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RFC PATCH] dax: allocate a fresh cdev per device_dax probe
Date: Thu, 17 Dec 2026 17:25:50 +0800
Message-Id: <20261217092550.1333360-1-huanggaobin23@semi.ac.cn>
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
X-CM-TRANSID:qwCowAAn7u2jqiNr250uAA--.19808S2
X-Coremail-Antispam: 1UD129KBjvJXoWxtw1xGw18Zr4DKFy3Kr17Wrg_yoW7tF43pF
	W7XFy5trWDGr4vkwn7ZFy8uFyayFn7C3yrGryjgFWa9r15X34jgFySgFyjyFWYkrWxJF4Y
	qr45Wa48uFnrWaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWlnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jr
	ylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GF
	Wl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUgIPSDUUUU
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiCRMEDGsjhNWUjgAAsR

dev_dax_probe() reuses the struct cdev embedded in struct dax_device
(via dax_inode(dax_dev)->i_cdev) and calls cdev_init() on every bind:

	inode = dax_inode(dax_dev);
	cdev = inode->i_cdev;
	cdev_init(cdev, &dax_fops);

Unlike a one-shot device creation path, a dev_dax instance on the dax
bus can be unbound and rebound across its lifetime (for example,
reconfiguring a device via daxctl or unbind/bind).  If userspace holds
an open file descriptor on /dev/daxX.Y when device_dax is unbound:

  1. cdev_del() unmaps the cdev and drops the driver reference
     (kref 2 -> 1), leaving cdev alive and still linked on
     devtmpfs_inode->i_cdev.
  2. Rebinding device_dax runs cdev_init() on the same cdev, which
     memsets the live struct cdev, resets kref back to 1, clears
     cdev->list without purging the cached inode link, and leaks the
     previous parent kobject reference.
  3. A subsequent unbind drops kref 1 -> 0; closing the original fd
     then triggers refcount_t underflow and saturates cdev->kobj.kref:

	refcount_t: underflow; use-after-free.
	WARNING: lib/refcount.c:28 at refcount_warn_saturate+0x95/0xe0
	Call Trace:
	 kobject_put+0x232/0x360
	 cdev_put+0x33/0x50
	 __fput+0x583/0x5b0

  4. Because the saturated kref bypasses kobject_get_unless_zero() in
     cdev_get(), a subsequent open()/mmap() on the unbound /dev/daxX.Y
     reaches dax_open(), where dax_get_private() returns NULL (since
     DAXDEV_ALIVE was cleared), leaving filp->private_data == NULL and
     causing a kernel NULL-pointer dereference Oops in __check_vma()
     via dax_mmap_prepare().

Allocate a fresh dynamic cdev with cdev_alloc() on each probe so an
older cdev held open by userspace remains untouched until its final
close frees it via cdev_dynamic_release().  Retrieve dev_dax in
dax_open() from the cdev's pinned parent kobject (&dev_dax->dev.kobj)
and fail with -ENXIO if dax_get_private() returns NULL.

Note that drivers/dax/fsdev.c uses the same embedded cdev_init()
pattern in fsdev_dax_probe() (with fsdev_dax_from_file() calling
inode_dax()) and should be audited alongside this fix.

Fixes: 9567da0b408a ("device-dax: Introduce bus + driver model")
Cc: stable@vger.kernel.org
Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
---
RFC notes (not for commit message):
- Tested against the unbind -> bind -> unbind -> close -> open/mmap
  sequence on standard CXL RAM dev_dax in KVM (5/5 fresh boots: 0
  refcount warnings, 0 Oopses, open on unbound device returns -ENXIO;
  2/2 fresh boots: post-rebind open/mmap/read/write works cleanly).
  Minimal shell/Python reproducer is available privately on request.
- drivers/dax/fsdev.c:380-389 (fsdev_dax_probe()) uses the same
  embedded cdev_init() pattern (and fsdev_dax_from_file() calls
  inode_dax()).  Before sending a non-RFC series covering both
  device.c and fsdev.c, could you advise whether you prefer:
    (A) cdev_alloc() per probe in both device.c and fsdev.c (note:
        while an old device_dax fd stays open, devtmpfs_inode->i_cdev
        remains cached on the old cdev, so open() would also need to
        check the active driver if rebound to fsdev_dax), or
    (B) tying cdev initialization/registration to dev_dax creation once
        (e.g. cdev_device_add() in devm_create_dev_dax()) and gating
        open() on the bound driver?
- Related recent thread: Junho Cha's "dax/device: Fail open of a
  disabled device" [1] adds the !dev_dax -> -ENXIO check in dax_open()
  for the disabled-device second-open Oops.  This RFC addresses the
  separate unbind -> rebind -> unbind refcount_t underflow / UAF caused
  by re-initializing the still-live embedded cdev via cdev_init(), and
  can be rebased onto [1] if it lands first.  Cc'ing Junho and Ben
  given the overlapping dax_open() / unbind-while-open discussion.

  [1] https://lore.kernel.org/nvdimm/20261209-junhomax-fix-dax-open-disabled-device-v1-1-e00f57ea93b7@xcena.com/

Tooling note:
Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
assistant helped draft the initial analysis, patch, and changelog;
I reviewed all code changes and verified the fix under KASAN+LOCKDEP
in KVM.

 drivers/dax/device.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f488..d269f3b 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -332,9 +332,13 @@ static const struct address_space_operations dev_dax_aops = {
 
 static int dax_open(struct inode *inode, struct file *filp)
 {
-	struct dax_device *dax_dev = inode_dax(inode);
+	struct dev_dax *dev_dax =
+		to_dev_dax(kobj_to_dev(inode->i_cdev->kobj.parent));
+	struct dax_device *dax_dev = dev_dax->dax_dev;
 	struct inode *__dax_inode = dax_inode(dax_dev);
-	struct dev_dax *dev_dax = dax_get_private(dax_dev);
+
+	if (!dax_get_private(dax_dev))
+		return -ENXIO;
 
 	dev_dbg(&dev_dax->dev, "trace\n");
 	inode->i_mapping = __dax_inode->i_mapping;
@@ -382,7 +386,6 @@ static int dev_dax_probe(struct dev_dax *dev_dax)
 	struct dax_device *dax_dev = dev_dax->dax_dev;
 	struct device *dev = &dev_dax->dev;
 	struct dev_pagemap *pgmap;
-	struct inode *inode;
 	struct cdev *cdev;
 	void *addr;
 	int rc, i;
@@ -435,14 +438,19 @@ static int dev_dax_probe(struct dev_dax *dev_dax)
 	if (IS_ERR(addr))
 		return PTR_ERR(addr);
 
-	inode = dax_inode(dax_dev);
-	cdev = inode->i_cdev;
-	cdev_init(cdev, &dax_fops);
+	cdev = cdev_alloc();
+	if (!cdev)
+		return -ENOMEM;
+
+	cdev->ops = &dax_fops;
 	cdev->owner = dev->driver->owner;
 	cdev_set_parent(cdev, &dev->kobj);
 	rc = cdev_add(cdev, dev->devt, 1);
-	if (rc)
+	if (rc) {
+		cdev->kobj.parent = NULL;
+		kobject_put(&cdev->kobj);
 		return rc;
+	}
 
 	rc = devm_add_action_or_reset(dev, dev_dax_cdev_del, cdev);
 	if (rc)
-- 
2.34.1

