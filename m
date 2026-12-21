Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857788;
	b=JogHbZkKGhwssEhriZLUNW6Ev+m3Cljtl3cWVNBrcLD7SLJEgnYcHY7DuySqxhSZIwif
	 gZ9dyzKRK8Nd9GsPrqNuz0ddK1fWAO2pf4YS1SsCwb7ZYRUzrFGKvqzLFCsu8aYqOv9+0
	 sVNmGHQ6hmT+vvx/iJZJz3wElJFs8+zMrMI3ipu1MXSccrdRIjo/v8jwYPQUkvr8yBjFW
	 TXKQSmT++06dhtRxjUqeBgvAnDW7xkSsgK69MjLLPJ7KTI/NaO1Nm7dLwRKVSBbhJxQhc
	 s7iSOClmILOjsKsEN3UvX/hXRLQFVpr5tQuVLIdp3QBhy4MDKeYDtskkywa0xPdKX+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857788;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MmlYTtHnY9wlI52kdZauSCEd0k871bgpw9gdu+LGyyo=;
	b=J4vu68JfaiqKy1SnUIbL4mIb7JtWl1UUHmDObxgJpaviQFhkGCCF4PIQZ5L0ZlhSIaKo
	 FjM/XbVyUxtsqv8rboJkF+h8NIwZ+/jqTiJ/petUQXtWnjGCd/n4p4JZadZV+ABUoVVHD
	 C/ufSTyys7N/fnMU4JC5nGXi/TciXsgUq5h2e0fMNQyYdSBBE14GbBMv94cipWY6AcL4a
	 HqzZnglTwQat/SLK1F/vTemDZH+3iQBkNLfCeYBlMbe7iuuEW47owluWfiOwZ+SF6Nhc3
	 g0EDn8NFy5GVRFHnXnNcYdXMOc7vr2Z+XO3WCCAM4Om8E291MMRu2ftVM8tHcIOsq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TJFAIxof;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C73E606A31A
	for <nvdimm@lists.linux.dev>; Mon, 21 Dec 2026 12:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C73E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TJFAIxof
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=MmlYTtHnY9wlI52kdZauS
	CEd0k871bgpw9gdu+LGyyo=; b=TJFAIxof+8ns162D24KVWXxlPyM9TvX31sE1d
	dnYlFYdNUHjSbOvE8xNjeLjIO1r8vf2a/1PeGHTlMBLDUkIwLirw5tH46FSiwdzD
	NXdgkhfJbTkzVM/AfJWQGK5mSibNJkvOkan+psPi+XA6gsZHoZv1Y7gCk8b/lYck
	biFuF8=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCXzxr2ISlrOjyLAA--.47188S2;
	Mon, 21 Dec 2026 20:56:22 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAHtFnxISlrhXMxAQ--.46896S2;
	Mon, 21 Dec 2026 20:56:18 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>, nvdimm@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvdimm/bus: never run nd_async_device_unregister() inline
Date: Mon, 21 Dec 2026 20:56:11 +0800
Message-ID: <179785777145.243232.2582849879419517359@whu.edu.cn>
In-Reply-To: <179782980660.186134.17638367655845171366@whu.edu.cn>
References: <179782980660.186134.17638367655845171366@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgCXzxr2ISlrOjyLAA--.47188S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3XFy5GF1rCFyUAF43tr43ZFb_yoW7Wr17pF
	45Ja45KrW8Xr4DWa1rua1DZFyfKw18GF13Z34Ig3s093s8JFyvq3yvvFy2yFZ5u3y7CF40
	vrW5Jrs3CFWUAr7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jdqXLUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGsn9OU23wAAsw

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

Queue ND_ASYNC unregistration onto a dedicated WQ_UNBOUND workqueue
using GFP_KERNEL | __GFP_NOFAIL so unregistration never falls back to
inline execution, flush that workqueue in nd_synchronize(), and destroy
it in nvdimm_bus_exit() after driver_unregister() and before
class_unregister() and bus_unregister().

Fixes: 4d88a97aa9e8 ("libnvdimm, nvdimm: dimm driver and base libnvdimm device-driver infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

Thank you for the feedback on v1.  Here is v2 addressing the review
comments.  Please let me know if you have any further suggestions.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

Changes in v2:
- Destroy nd_async_wq in nvdimm_bus_exit() after
  driver_unregister(&nd_bus_driver.drv) and before class_unregister() and
  bus_unregister(), preventing work items queued by a racing sysfs store
  from running after the bus and class are torn down.
- Drop WQ_MEM_RECLAIM from alloc_workqueue("nd_async", WQ_UNBOUND, 0),
  since GFP_KERNEL | __GFP_NOFAIL allocation does not provide memory
  reclaim forward-progress guarantees.
 drivers/nvdimm/bus.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/nvdimm/bus.c b/drivers/nvdimm/bus.c
index 45b7d756e39a..fca359bea10d 100644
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
@@ -1286,9 +1302,13 @@ int __init nvdimm_bus_init(void)
 {
 	int rc;
 
+	nd_async_wq = alloc_workqueue("nd_async", WQ_UNBOUND, 0);
+	if (!nd_async_wq)
+		return -ENOMEM;
+
 	rc = bus_register(&nvdimm_bus_type);
 	if (rc)
-		return rc;
+		goto err_bus;
 
 	rc = register_chrdev(0, "ndctl", &nvdimm_bus_fops);
 	if (rc < 0)
@@ -1318,6 +1338,8 @@ int __init nvdimm_bus_init(void)
 	unregister_chrdev(nvdimm_bus_major, "ndctl");
  err_bus_chrdev:
 	bus_unregister(&nvdimm_bus_type);
+ err_bus:
+	destroy_workqueue(nd_async_wq);
 
 	return rc;
 }
@@ -1325,6 +1347,7 @@ int __init nvdimm_bus_init(void)
 void nvdimm_bus_exit(void)
 {
 	driver_unregister(&nd_bus_driver.drv);
+	destroy_workqueue(nd_async_wq);
 	class_unregister(&nd_class);
 	unregister_chrdev(nvdimm_bus_major, "ndctl");
 	unregister_chrdev(nvdimm_major, "dimmctl");

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

