Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003784;
	b=tB4+EY4nK3aiFdKwwC65ZaZWix5bu1wW4bSgJve1yH4f2LM1mRT+AI0IxMXYwabUkeCp
	 CJ/bfKADmpkW7ceMa/N2h8r38fw4lzCm7j3BqgcfHeD2tCCDDprI/+m7c3oDErv1yAhm7
	 JLlFUAS7cFMDPQ7+fVRNEy16VQFQqoQtz+KYR9OiWg/yplTVlYEUMLTlCaKJTnK/ubbx7
	 7ZqYtlp9ralpoiOxRa5k+DLdCJ2nKFlqvLeczGDxxE0F6QDUyBbNhrF99OKq7SU3aS+8q
	 9U9HT8GNG1QflSAp7N8FW5qojpu21JVNVX7ZMRkO94BwO2/ixDQNbUHlmSKXfVYTRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003784;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=3ZaMdVeTI/7/Je9NqC7yDEMyUiJKEhyqfM6Mx9JY6oQ=;
	b=mBgHk8fxpKWrDpGJWW/AvoXl5Je5c3MB7x9gWQiiKYVlfmkQUvE3lJeNvgt3ekx/da/L
	 A+dejhby7RHKEG1uTF+MlY8sHexUj4hQoi4Y/iM/yS0G1VCHj3Sp//Zlt68CsVdPS8Teo
	 LfyC5k0L84UkTK6pu21k22dS9MK1IDcwdrFuoBdFVWGxZggVQx8VQXeWjPWWAxrwiSSNl
	 IIXIaJGXmBbjcN4WLMa98UsGAmi0zkn01/EaNNhby9JpnoiLoK3rQslh/OnkHHiGB5lUx
	 P5rLTN5BhYAHuEdLkiH0/a+WjASqw2lSCyW5tC/VfEemkUWyYjtr3+3Hyf+szNW9w/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17522606A33E
	for <nvdimm@lists.linux.dev>; Wed, 23 Dec 2026 05:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17522606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from localhost.localdomain (unknown [159.226.228.11])
	by APP-05 (Coremail) with SMTP id zQCowACnB0EhXCtrlo6nAA--.24931S2;
	Wed, 23 Dec 2026 13:29:30 +0800 (CST)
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
Subject: [PATCH v2] dax: manage dev_dax cdev lifetime in the dax bus
Date: Wed, 23 Dec 2026 13:28:41 +0800
Message-Id: <20261223052841.1032139-1-huanggaobin23@semi.ac.cn>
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
X-CM-TRANSID:zQCowACnB0EhXCtrlo6nAA--.24931S2
X-Coremail-Antispam: 1UD129KBjvAXoW3uw1DCF4rKrW8Zry3JrWfuFg_yoW8GrWkKo
	Z3Kr9xXw1rtF47tFWq9FyfAFW7Zayqkrs5GrW5GrZ3uayUXas8J345u343XFnxZw1rJry7
	Jry0qry5JrWfAr18n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYi7k0a2IF6w4kM7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj4
	1l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0
	I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE
	52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGV
	WUXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAK
	I48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwV
	W8WwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v2
	6r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2
	Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_
	Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMI
	IF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bYuWJUUUUU
	=
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiDAEKDGsrKEmpZQABsn

Both dev_dax_probe() and fsdev_dax_probe() reuse the struct cdev
embedded in struct dax_device (via dax_inode(dax_dev)->i_cdev) and call
cdev_init() and cdev_add() on every driver bind:

	inode = dax_inode(dax_dev);
	cdev = inode->i_cdev;
	cdev_init(cdev, &dax_fops);

Unlike a one-shot device creation path, a dev_dax instance on the dax
bus can be unbound and rebound across its lifetime (for example,
reconfiguring a device or switching between device_dax, fsdev_dax, and
kmem).  If userspace holds an open file descriptor on /dev/daxX.Y when
the driver is unbound:

  1. cdev_del() unmaps the cdev and drops the driver reference
     (kref 2 -> 1), leaving cdev alive and still cached on
     devtmpfs_inode->i_cdev.
  2. Rebinding device_dax or fsdev_dax runs cdev_init() on the live
     struct cdev, which memsets the active object, resets kref back to
     1, clears cdev->list without purging the cached inode link, and
     leaks the previous parent kobject reference.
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

Additionally, if userspace keeps an older device_dax file descriptor or
VMA open across unbind and rebind to fsdev_dax, fsdev_dax_probe() sets
DAXDEV_ALIVE via run_dax(), which would otherwise let the stale
device_dax fd pass __check_vma() and fault against MEMORY_DEVICE_FS_DAX
pages (or dereference a NULL dev_dax->pgmap before probe finishes).

Move the cdev initialization and registration to the dax bus so the
embedded cdev is initialized and added exactly once per dev_dax lifetime
via cdev_device_add() in __devm_create_dev_dax() and removed via
cdev_device_del() in unregister_dev_dax().  Register a bus-level open()
dispatcher (dev_dax_open()) that serializes against probe/remove under
device_lock_interruptible(), resolves the bound dax_device_driver's
file_operations via fops_get() and replace_fops(), and returns -ENXIO
when unbound, bound to a non-cdev driver such as kmem, or dead.

Also guard dax_open() and fsdev_open() against a NULL dax_get_private()
(closing the window with unregister_dev_dax()'s kill_dev_dax()), and
verify READ_ONCE(dev->driver) == &device_dax_driver.drv in __check_vma()
so stale device_dax fds and VMAs cannot map or fault once rebound to
fsdev_dax.

Fixes: 9567da0b408a ("device-dax: Introduce bus + driver model")
Cc: stable@vger.kernel.org
Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
---
Changes since RFC v1 [1]:
- Switched from per-probe cdev_alloc() to a single bus-owned cdev
  registered once per dev_dax lifetime with a driver-aware open()
  dispatcher, fixing both device_dax and fsdev_dax and avoiding the
  stale inode->i_cdev caching / fsdev_dax misrouting issue flagged by
  Sashiko AI review.
- Added the bound-driver check in device_dax __check_vma() so stale
  device_dax fds/VMAs cannot map or fault after rebinding to fsdev_dax.
- Added NULL dax_get_private() guards in both dax_open() and
  fsdev_open().
- Dropped RFC tag after verifying both device_dax and fsdev_dax
  transitions.

[1] https://lore.kernel.org/nvdimm/20261217092550.1333360-1-huanggaobin23@semi.ac.cn/

Notes (not for commit message):
- Related recent thread: Junho Cha's "dax/device: Fail open of a
  disabled device" [2] adds the !dev_dax -> -ENXIO guard in dax_open()
  for the disabled-device second-open Oops.  This patch addresses the
  unbind/rebind cdev_init() UAF across device_dax and fsdev_dax as well
  as cross-driver rebind safety, and can be rebased onto [2] if it lands
  first.
  [2] https://lore.kernel.org/nvdimm/20261209-junhomax-fix-dax-open-disabled-device-v1-1-e00f57ea93b7@xcena.com/
- Tested under KASAN + LOCKDEP + DEBUG_MUTEXES in KVM across 23 fresh
  boots (0 warnings, 0 KASAN, 0 LOCKDEP):
  * device_dax unbind -> bind -> unbind -> close -> open/mmap (3/3)
  * device_dax -> fsdev_dax cross-rebind with live fd+VMA: new open
    routes to fsdev_fops (mmap -> -ENODEV), stale device_dax fd mmap
    fails -ENXIO, stale VMA faults SIGBUS (3/3)
  * fsdev_dax unbind -> bind -> unbind with open fds (3/3)
  * device_dax -> kmem (open -> -ENXIO) -> fsdev_dax -> device_dax
    round-trip with open fd (3/3)
  * parent cxl_region unbind (unregister_dev_dax -> cdev_device_del)
    with open fd+VMA (3/3) and under concurrent open/mmap/fault (3/3)
  * concurrent multi-threaded open/mmap/fault racing 25 live
    device_dax <-> fsdev_dax transitions per boot (5/5; 56,955 opens,
    15,796 mmaps, 7,755 SIGBUS)

Tooling note:
Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
assistant helped draft the initial analysis, patch, and changelog;
I reviewed all code changes and verified the fix under KASAN+LOCKDEP
in KVM.

 drivers/dax/bus.c    | 51 +++++++++++++++++++++++++++++++++++++++++++++++++--
 drivers/dax/bus.h    |  2 ++
 drivers/dax/device.c | 32 +++++++++-----------------------
 drivers/dax/fsdev.c  | 25 ++++---------------------
 4 files changed, 64 insertions(+), 46 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index b809e1a26..d75f325fd 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -2,10 +2,13 @@
 /* Copyright(c) 2017-2018 Intel Corporation. All rights reserved. */
 #include <linux/memremap.h>
 #include <linux/device.h>
+#include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/cdev.h>
 #include <linux/list.h>
 #include <linux/slab.h>
 #include <linux/dax.h>
+#include <linux/fs.h>
 #include <linux/io.h>
 #include "dax-private.h"
 #include "bus.h"
@@ -464,12 +467,13 @@ static void free_dev_dax_ranges(struct dev_dax *dev_dax)
 static void unregister_dev_dax(void *dev)
 {
 	struct dev_dax *dev_dax = to_dev_dax(dev);
+	struct cdev *cdev = dax_inode(dev_dax->dax_dev)->i_cdev;
 
 	dev_dbg(dev, "%s\n", __func__);
 
 	down_write(&dax_region_rwsem);
 	kill_dev_dax(dev_dax);
-	device_del(dev);
+	cdev_device_del(cdev, dev);
 	free_dev_dax_ranges(dev_dax);
 	put_device(dev);
 	up_write(&dax_region_rwsem);
@@ -1449,6 +1453,44 @@ __weak phys_addr_t dax_pgoff_to_phys(struct dev_dax *dev_dax, pgoff_t pgoff,
 }
 EXPORT_SYMBOL_GPL(dax_pgoff_to_phys);
 
+static int dev_dax_open(struct inode *inode, struct file *filp)
+{
+	struct dax_device *dax_dev = inode_dax(inode);
+	struct dev_dax *dev_dax =
+		to_dev_dax(kobj_to_dev(inode->i_cdev->kobj.parent));
+	const struct file_operations *fops = NULL;
+	struct dax_device_driver *dax_drv;
+	int rc;
+
+	rc = device_lock_interruptible(&dev_dax->dev);
+	if (rc)
+		return rc;
+
+	if (dev_dax->dev.driver) {
+		dax_drv = to_dax_drv(dev_dax->dev.driver);
+		if (dax_drv->fops && dax_get_private(dax_dev))
+			fops = fops_get(dax_drv->fops);
+	}
+
+	if (!fops) {
+		device_unlock(&dev_dax->dev);
+		return -ENXIO;
+	}
+
+	replace_fops(filp, fops);
+	if (filp->f_op->open)
+		rc = filp->f_op->open(inode, filp);
+	device_unlock(&dev_dax->dev);
+
+	return rc;
+}
+
+static const struct file_operations dev_dax_fops = {
+	.llseek = noop_llseek,
+	.owner = THIS_MODULE,
+	.open = dev_dax_open,
+};
+
 static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 {
 	struct dax_region *dax_region = data->dax_region;
@@ -1457,6 +1499,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	struct dev_dax *dev_dax;
 	struct inode *inode;
 	struct device *dev;
+	struct cdev *cdev;
 	int rc;
 
 	dev_dax = kzalloc_obj(*dev_dax);
@@ -1533,7 +1576,11 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	dev->parent = parent;
 	dev->type = &dev_dax_type;
 
-	rc = device_add(dev);
+	cdev = inode->i_cdev;
+	cdev_init(cdev, &dev_dax_fops);
+	cdev->owner = THIS_MODULE;
+
+	rc = cdev_device_add(cdev, dev);
 	if (rc) {
 		kill_dev_dax(dev_dax);
 		put_device(dev);
diff --git a/drivers/dax/bus.h b/drivers/dax/bus.h
index bfc31923f..daaf94c2a 100644
--- a/drivers/dax/bus.h
+++ b/drivers/dax/bus.h
@@ -11,6 +11,7 @@ struct dev_dax;
 struct resource;
 struct dax_device;
 struct dax_region;
+struct file_operations;
 
 /* dax bus specific ioresource flags */
 #define IORESOURCE_DAX_STATIC BIT(0)
@@ -42,6 +43,7 @@ struct dax_device_driver {
 	struct device_driver drv;
 	struct list_head ids;
 	enum dax_driver_type type;
+	const struct file_operations *fops;
 	int (*probe)(struct dev_dax *dev);
 	void (*remove)(struct dev_dax *dev);
 };
diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index d0c9b4e03..c142c0362 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -4,7 +4,6 @@
 #include <linux/pagemap.h>
 #include <linux/module.h>
 #include <linux/device.h>
-#include <linux/cdev.h>
 #include <linux/slab.h>
 #include <linux/dax.h>
 #include <linux/fs.h>
@@ -13,6 +12,8 @@
 #include "dax-private.h"
 #include "bus.h"
 
+static struct dax_device_driver device_dax_driver;
+
 static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
 		       unsigned long start, unsigned long end, struct file *file,
 		       const char *func)
@@ -20,7 +21,8 @@ static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
 	struct device *dev = &dev_dax->dev;
 	unsigned long mask;
 
-	if (!dax_alive(dev_dax->dax_dev))
+	if (!dax_alive(dev_dax->dax_dev) ||
+	    READ_ONCE(dev->driver) != &device_dax_driver.drv)
 		return -ENXIO;
 
 	/* prevent private mappings from being established */
@@ -336,6 +338,9 @@ static int dax_open(struct inode *inode, struct file *filp)
 	struct inode *__dax_inode = dax_inode(dax_dev);
 	struct dev_dax *dev_dax = dax_get_private(dax_dev);
 
+	if (!dev_dax)
+		return -ENXIO;
+
 	dev_dbg(&dev_dax->dev, "trace\n");
 	inode->i_mapping = __dax_inode->i_mapping;
 	inode->i_mapping->host = __dax_inode;
@@ -367,11 +372,6 @@ static const struct file_operations dax_fops = {
 	.fop_flags = FOP_MMAP_SYNC,
 };
 
-static void dev_dax_cdev_del(void *cdev)
-{
-	cdev_del(cdev);
-}
-
 static void dev_dax_kill(void *dev_dax)
 {
 	kill_dev_dax(dev_dax);
@@ -382,10 +382,8 @@ static int dev_dax_probe(struct dev_dax *dev_dax)
 	struct dax_device *dax_dev = dev_dax->dax_dev;
 	struct device *dev = &dev_dax->dev;
 	struct dev_pagemap *pgmap;
-	struct inode *inode;
-	struct cdev *cdev;
 	void *addr;
-	int rc, i;
+	int i;
 
 	if (static_dev_dax(dev_dax))  {
 		if (dev_dax->nr_range > 1) {
@@ -436,19 +434,6 @@ static int dev_dax_probe(struct dev_dax *dev_dax)
 	if (IS_ERR(addr))
 		return PTR_ERR(addr);
 
-	inode = dax_inode(dax_dev);
-	cdev = inode->i_cdev;
-	cdev_init(cdev, &dax_fops);
-	cdev->owner = dev->driver->owner;
-	cdev_set_parent(cdev, &dev->kobj);
-	rc = cdev_add(cdev, dev->devt, 1);
-	if (rc)
-		return rc;
-
-	rc = devm_add_action_or_reset(dev, dev_dax_cdev_del, cdev);
-	if (rc)
-		return rc;
-
 	run_dax(dax_dev);
 	return devm_add_action_or_reset(dev, dev_dax_kill, dev_dax);
 }
@@ -456,6 +441,7 @@ static int dev_dax_probe(struct dev_dax *dev_dax)
 static struct dax_device_driver device_dax_driver = {
 	.probe = dev_dax_probe,
 	.type = DAXDRV_DEVICE_TYPE,
+	.fops = &dax_fops,
 };
 
 static int __init dax_init(void)
diff --git a/drivers/dax/fsdev.c b/drivers/dax/fsdev.c
index 598604bf5..352248c8d 100644
--- a/drivers/dax/fsdev.c
+++ b/drivers/dax/fsdev.c
@@ -4,7 +4,6 @@
 #include <linux/pagemap.h>
 #include <linux/module.h>
 #include <linux/device.h>
-#include <linux/cdev.h>
 #include <linux/slab.h>
 #include <linux/dax.h>
 #include <linux/uio.h>
@@ -108,11 +107,6 @@ static const struct dax_operations dev_dax_ops = {
 	.recovery_write = fsdev_dax_recovery_write,
 };
 
-static void fsdev_cdev_del(void *cdev)
-{
-	cdev_del(cdev);
-}
-
 static void fsdev_kill(void *dev_dax)
 {
 	kill_dev_dax(dev_dax);
@@ -217,6 +211,9 @@ static int fsdev_open(struct inode *inode, struct file *filp)
 	struct dax_device *dax_dev = inode_dax(inode);
 	struct dev_dax *dev_dax = dax_get_private(dax_dev);
 
+	if (!dev_dax)
+		return -ENXIO;
+
 	filp->private_data = dev_dax;
 
 	return 0;
@@ -281,9 +278,7 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 	struct dax_device *dax_dev = dev_dax->dax_dev;
 	struct device *dev = &dev_dax->dev;
 	struct dev_pagemap *pgmap;
-	struct inode *inode;
 	u64 data_offset = 0;
-	struct cdev *cdev;
 	void *addr;
 	int rc, i;
 
@@ -354,19 +349,6 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 		       __func__, phys, pgmap_phys, data_offset);
 	}
 
-	inode = dax_inode(dax_dev);
-	cdev = inode->i_cdev;
-	cdev_init(cdev, &fsdev_fops);
-	cdev->owner = dev->driver->owner;
-	cdev_set_parent(cdev, &dev->kobj);
-	rc = cdev_add(cdev, dev->devt, 1);
-	if (rc)
-		return rc;
-
-	rc = devm_add_action_or_reset(dev, fsdev_cdev_del, cdev);
-	if (rc)
-		return rc;
-
 	/* Set the dax operations for fs-dax access path */
 	rc = dax_set_ops(dax_dev, &dev_dax_ops);
 	if (rc)
@@ -389,6 +371,7 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 static struct dax_device_driver fsdev_dax_driver = {
 	.probe = fsdev_dax_probe,
 	.type = DAXDRV_FSDEV_TYPE,
+	.fops = &fsdev_fops,
 };
 
 static int __init dax_init(void)

