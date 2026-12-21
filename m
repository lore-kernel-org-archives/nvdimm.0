Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829831;
	b=GLYq1zM4/DvTPbzmp88rWdKCSetHJMohJcvT7PohxshMctsZMOK5VA+xxJk8xQHtpyzW
	 YURdO9YHHmgVA7UYqM+fFBPVp0e5zfJwq5UanhxN1YfCy0nacuSG+wvnovXOzgd6IVGYd
	 nUsVpXKWtaT84qO+CT57w4C+NOid5B9ggb5T2//E0y6Y44AyJ7DFdzRXVbWQcEt2I3K1w
	 x2KdiCirl/lpdV1RiEbVj03CF8UcgfgM3dd57PcGyqRaCmq8NHa3JHANa8l4ZzMyhiQ4x
	 EzBPs69gVyz0HnkgLl8IVWLvnCjJzvdWfxbVP2kdwfhKQoMWDgkxfIFQggiEZl0wrag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829831;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gvY8YJHrOGA/6nz1HeVSoNzPJjT5cmwxul4GwqVQ7Rs=;
	b=r8gl4JHgsyVMlsOD8I5MwtL9aSSE8YqPwX4U1bqGjWGLi+zLDmYUhx9t06tHfdjncFQN
	 1hZPnqfc+1Fhwosoy7hd54+kgTJnWUzTG866ZgQeKTTX4tTUxCzI4bvQ4BVIHEtVJmQuu
	 zj3e/Oom9dtMoJpdIBo4mVQxv+VNuS11QS4CeGa/QAp9jXcNGZEJIIfK3GOZ8K09LWwHF
	 M4il2H3ecoRhSgGPI1hKXkSV6XuHO32gesNzk2vGNArrCmq6VpxztQWgBfBiBmrBODkMA
	 JtzzKYq2P7gRhVY1GNdv4fl9XNLdyPK3mRAjDKogUgncsCDWWDZoxgU/CveyCKCb79Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WovA77GC;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A16BA606A33F
	for <nvdimm@lists.linux.dev>; Mon, 21 Dec 2026 05:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16BA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WovA77GC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=gvY8YJHrOGA/6nz1HeVSoNzPJjT5cmwxul4GwqVQ7Rs=;
	b=WovA77GCs3EcrsGpuYPdYU3drhx2N+ucSDKJ7mrBh8ALM5MX8UUyPZQoQ+EgJX
	jmLsLW986zr5IdzPJa8ho+1mtENvE59Nm7LFH9By5EokIpfoxyLR5gK5CI/M4Ray
	UFibtvSjWr2rpu3RK68brVsdpE9HQG90TdNVnedKPy/oo=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAn1x68tChr5fC9AA--.41672S2;
	Mon, 21 Dec 2026 13:10:20 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wC3ct25tChrL9MaAQ--.51439S3;
	Mon, 21 Dec 2026 13:10:20 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>, nvdimm@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: [PATCH] nvdimm/bus: never run nd_async_device_unregister() inline
Date: Mon, 21 Dec 2026 13:10:06 +0800
Message-ID: <179782980660.186134.17638367655845171366@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgAn1x68tChr5fC9AA--.41672S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWr43trW7uF18KrWkGr1xXwb_yoWrtw4fpF
	s8Ja45KrW8WFsrWa1rua1qvFyfGw18GF13Z34Ig342k3s8tFyvq3ykXFyjyFWku3y7Ca10
	vrZ8Jrs3CFWUAr7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkFb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
	rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jdqXLUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGsn9bQbrgAAs8

nd_device_unregister(dev, ND_ASYNC) is called from sysfs store paths
(such as size_store() and nd_namespace_store()) while holding both
device_lock(dev) and nvdimm_bus->reconfig_mutex via nvdimm_bus_lock().
It currently queues nd_async_device_unregister() via
async_schedule_domain(), which allocates an async_entry with GFP_ATOMIC
and falls back to running the callback synchronously inline when
allocation fails or pending async work exceeds MAX_WORK.

If async_schedule_domain() falls back to synchronous execution,
nd_async_device_unregister() calls nvdimm_bus_lock(dev) while
reconfig_mutex is already held, triggering an immediate recursive
self-deadlock (reproduced in QEMU with GFP_ATOMIC slab failure injection
and lockdep enabled).

Queue ND_ASYNC unregistration onto a dedicated WQ_MEM_RECLAIM workqueue
using GFP_KERNEL | __GFP_NOFAIL so unregistration never falls back to
inline execution, and flush that workqueue in nd_synchronize().

Fixes: 4d88a97aa9e8 ("libnvdimm, nvdimm: dimm driver and base libnvdimm device-driver infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/nvdimm/bus.c | 36 ++++++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/nvdimm/bus.c b/drivers/nvdimm/bus.c
index 45b7d756e39a..044af67e27eb 100644
--- a/drivers/nvdimm/bus.c
+++ b/drivers/nvdimm/bus.c
@@ -11,6 +11,7 @@
 #include <linux/blkdev.h>
 #include <linux/fcntl.h>
 #include <linux/async.h>
+#include <linux/workqueue.h>
 #include <linux/ndctl.h>
 #include <linux/sched.h>
 #include <linux/cpu.h>
@@ -476,10 +477,17 @@ static int nvdimm_bus_match(struct device *dev, const struct device_driver *drv)
 }
 
 static ASYNC_DOMAIN_EXCLUSIVE(nd_async_domain);
+static struct workqueue_struct *nd_async_wq;
+
+struct nd_async_work {
+	struct work_struct work;
+	struct device *dev;
+};
 
 void nd_synchronize(void)
 {
 	async_synchronize_full_domain(&nd_async_domain);
+	flush_workqueue(nd_async_wq);
 }
 EXPORT_SYMBOL_GPL(nd_synchronize);
 
@@ -497,9 +505,12 @@ static void nd_async_device_register(void *d, async_cookie_t cookie)
 		put_device(parent);
 }
 
-static void nd_async_device_unregister(void *d, async_cookie_t cookie)
+static void nd_async_device_unregister(struct work_struct *work)
 {
-	struct device *dev = d;
+	struct nd_async_work *aw = container_of(work, struct nd_async_work, work);
+	struct device *dev = aw->dev;
+
+	kfree(aw);
 
 	/* flush bus operations before delete */
 	nvdimm_bus_lock(dev);
@@ -555,7 +566,9 @@ void nd_device_unregister(struct device *dev, enum nd_async_mode mode)
 	bool killed;
 
 	switch (mode) {
-	case ND_ASYNC:
+	case ND_ASYNC: {
+		struct nd_async_work *aw;
+
 		/*
 		 * In the async case this is being triggered with the
 		 * device lock held and the unregistration work needs to
@@ -565,10 +578,13 @@ void nd_device_unregister(struct device *dev, enum nd_async_mode mode)
 		if (!kill_device(dev))
 			return;
 
+		aw = kmalloc_obj(*aw, GFP_KERNEL | __GFP_NOFAIL);
+		aw->dev = dev;
+		INIT_WORK(&aw->work, nd_async_device_unregister);
 		get_device(dev);
-		async_schedule_domain(nd_async_device_unregister, dev,
-				&nd_async_domain);
+		queue_work(nd_async_wq, &aw->work);
 		break;
+	}
 	case ND_SYNC:
 		/*
 		 * In the sync case the device is being unregistered due
@@ -1286,9 +1302,14 @@ int __init nvdimm_bus_init(void)
 {
 	int rc;
 
+	nd_async_wq = alloc_workqueue("nd_async", WQ_UNBOUND | WQ_MEM_RECLAIM,
+				      0);
+	if (!nd_async_wq)
+		return -ENOMEM;
+
 	rc = bus_register(&nvdimm_bus_type);
 	if (rc)
-		return rc;
+		goto err_bus;
 
 	rc = register_chrdev(0, "ndctl", &nvdimm_bus_fops);
 	if (rc < 0)
@@ -1318,6 +1339,8 @@ int __init nvdimm_bus_init(void)
 	unregister_chrdev(nvdimm_bus_major, "ndctl");
  err_bus_chrdev:
 	bus_unregister(&nvdimm_bus_type);
+ err_bus:
+	destroy_workqueue(nd_async_wq);
 
 	return rc;
 }
@@ -1329,5 +1352,6 @@ void nvdimm_bus_exit(void)
 	unregister_chrdev(nvdimm_bus_major, "ndctl");
 	unregister_chrdev(nvdimm_major, "dimmctl");
 	bus_unregister(&nvdimm_bus_type);
+	destroy_workqueue(nd_async_wq);
 	ida_destroy(&nd_ida);
 }

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

