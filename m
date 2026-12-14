Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217499;
	b=y8+qab6UHWj2iNw6d5RW9NU33ESv0TAWI4lNE0/kcgT6SnjkknFv6P8EVnjOOcOV6m6x
	 fTY+6pkdx5jhnB+akqUc/LmBGSjNCJQg8oD1/n7TmM0Uv0/8pJ1g57jW/B22O6bsg7lc7
	 9p/DPpeP931MulXMW0qFfZTreVUm7DYqtR+GlvVG1c1fmrEwhwNGUSJWt0Pj2vVvilRGn
	 QAMEnGmzgeU0cKb1kbMB++KgKsOMDz8i3W/MzTzVCjy4G3CQVLpNrMAtgKCPbAN90V3si
	 mWzLek813vsTH7raQPZ3eN7YJG7GbqQQuyuDXxKvrzw+iRVvvJBaZqvuIFWosgZYJiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=l1Mi/trJcruFRBZnh+K2uWrf69lzZjTjKAN3d5bWGo4=;
	b=XFWEOinPuY13Bv/7oR+cHAeOABncfV38NMoyEUu+GGPWwxPjLhOvI1AYDkZSieK8rcFz
	 bdfPgPE8c5ymXYcOagGMeVGtQL/g9PdYNXDugcDw8rkenrHRpLqW4XVExT16LV8yhKoHW
	 bg7ROORqqonrqs4/YwzxnL+r3HmvuZPoIv3L8Pdu8+GjkSJDSxMw4JCLyxkgNybIwPyeM
	 wbLVG3WIVpcieUliw6yux8gz5vo+km41HGff+TMsVduBEFXxsoSsdMIZh8yJyLTQ7cYVJ
	 Hn3nMyew/Is4VrBHuG7t2t26nvLPCbkljJGyQ7w2Tp7ny3sISsfUzRxm0Lr1f47pYjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ea2hF95Y;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1289460A380B
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 03:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1289460A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ea2hF95Y
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4e937c5bd4fso2277707b6e.2
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 19:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217498; x=1797822298; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1Mi/trJcruFRBZnh+K2uWrf69lzZjTjKAN3d5bWGo4=;
        b=Ea2hF95YKJ/OH7YFlyFR3bM+L1Ys9+KJhl/Ie5nuvaGk5R4yF3cpngcKfqAgZiO/KG
         VNi/n+JBzyEHX6Eecv7WEZj/kG6qR5rbjh6y/l6CHjG31PPEXl6TDs5t3QxZuM504+1Q
         OPvfVFCe2/a2nWDrlI54qgDKVhlnXEnW16N/8b+y4h+NuNeVws3zq77Tt3tziH9vdCS5
         DmHMTvw7lkvPLunPX9GQ+w3k+TyP7bz2cLDm91CWOMhv/TSECwXG+baVP1BB2znMmEOk
         btnk147OpweSzY3M/l1qXe2jys3pDdIad2IOENW1AvzsLY0d/6h400LywKllWqW58dxh
         sMeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217498; x=1797822298;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1Mi/trJcruFRBZnh+K2uWrf69lzZjTjKAN3d5bWGo4=;
        b=OJQjSablQkKpeg6F+kUcmp4tJyotQMzCuybTBhFbTNfm17VuKhT6XhhDen7vwuL3Jq
         PPw8V4MpAcgx3hiTkyuq+BqhK9HsgFxlmRJe5pvj65oTkmkrB72j2yR+DtTXCWpmAKS4
         JHfLpePxp5Rt1HbSgmjlds9Ejg5dwE/9uZI9iUVKauHzxAyqz6huYT9cq+mvhQOLwBLT
         E/w17XYdfGMmAh0zFLmQD6YWI2ZQaA7N42/nPF2cddwpiCXKkJ5YUs2FUEmMFp1dcXSe
         53U8raA9nR/ls/3EFDTIqlfzXraZ32LDXIWvkPD8HxA/2TB8QVVrt+4o6f7Bo6q/xQ+V
         Qbvg==
X-Forwarded-Encrypted: i=1; AL+hErGzEjEL7Eh/wlRczKBLgHoePF++jHT1Gx/vmzl/YG8Szyr4u4obC89FJQnMeRNpOe6Ncs0pOH4=@lists.linux.dev
X-Gm-Message-State: APuU4Z+V1C0TC7JQtSa/zRuWb/9A/U8kNEKCswWzTnFWCeDQt7da2kO4
	BfPTNP+OSv7yYFSGymGPntasnYSRyZjXQ/BHJr7ZVGJ+vM8vh5KU4n5iLIZmQ0J+GG0wl2ZJIbj
	Az4kdjc7IH0M/QgOkvhBmc1GsoA==
X-Received: from oicuy6-n1.prod.google.com ([2002:a05:6809:20c6:10b0:580:10d5:eda7])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6d95:b0:504:5fe1:c8d4 with SMTP id 5614622812f47-57fedcc85ccmr6244969b6e.59.1797217497676;
 Sun, 13 Dec 2026 19:04:57 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:47 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-7-souravpanda@google.com>
Subject: [PATCH 6/7] dax/device: add fallocate() discard support
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Memory handed out through a device-dax instance cannot be given back.
A process can stop using part of the device, but nothing tells the
provider, so a host backing the device for a guest keeps every page the
guest has touched.

Implement ->fallocate() for FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE.
When the dax_region has a discard callback, punching a hole releases the
backing of the range and it reads back as zeroes.  dax_pmem installs the
callback if the nd_region provides one, which virtio-pmem does once
VIRTIO_PMEM_F_DISCARD is negotiated.  madvise(MADV_REMOVE) ends up in
the same place.

Offset and length must be multiples of the provider's granularity, which
has nothing to do with dev_dax->align.  It is exported in a new
read-only discard_granularity attribute; 0 means the device cannot
discard, and fallocate() then fails with -EOPNOTSUPP.

Before the provider is called the range has to be unreachable:

 - Mappings are removed with unmap_mapping_range() over the range
   rounded out to dev_dax->align.  Device-dax only installs entries of
   that size, so a 2M discard inside a 1G mapping zaps the 1G entry and
   the next access faults it back in at 1G.  Nothing is split.

 - Faults must not repopulate the range while it is being released.  A
   per-device percpu rw-semaphore is held for write across the unmap and
   the discard, and dev_dax_huge_fault() takes it for read.  The
   mapping's invalidate_lock would work as well, but with a shared rwsem
   in the fault path 16 processes faulting on one device lost up to 64%
   of their throughput to cache line contention in a fault-heavy
   microbenchmark.  With the percpu lock they match an unpatched kernel.
   The cost moves to the write side: an isolated discard waits for an
   RCU grace period (about 4ms instead of 0.3ms in the same setup),
   while back-to-back discards do not.  A misaligned request is rejected
   before the lock is taken, and devices that cannot discard do not take
   it at all.

 - Pages can still be referenced without being mapped, for example when
   pinned for DMA or sitting in a pipe after vmsplice().  After the
   unmap an idle folio has a refcount of one, so a higher count fails
   the call with -EBUSY before any range is released.

A file opened under device_dax can outlive the driver binding, and by
then another dax driver may have marked the dax_device alive again.
dax_fallocate() therefore also checks that device_dax is still the bound
driver and returns -ENODEV if it is not.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 Documentation/ABI/testing/sysfs-bus-dax |  10 ++
 drivers/dax/bus.c                       |  42 ++++++
 drivers/dax/bus.h                       |   5 +
 drivers/dax/dax-private.h               |  17 +++
 drivers/dax/device.c                    | 175 +++++++++++++++++++++++-
 drivers/dax/pmem.c                      |  15 ++
 6 files changed, 263 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-dax b/Documentation/ABI/testing/sysfs-bus-dax
index 60703fffa99e0..503a3de532f60 100644
--- a/Documentation/ABI/testing/sysfs-bus-dax
+++ b/Documentation/ABI/testing/sysfs-bus-dax
@@ -175,3 +175,13 @@ Description:
 		A device can only be onlined from the "unplugged" state, so a
 		device must be returned to "unplugged" before it can be onlined
 		into a different state.
+
+What:		/sys/bus/dax/devices/daxX.Y/discard_granularity
+Date:		December, 2026
+KernelVersion:	v7.5
+Contact:	nvdimm@lists.linux.dev
+Description:
+		(RO) The alignment in bytes required of the offset and length
+		of fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) and
+		madvise(MADV_REMOVE) on this device, a power of two no smaller
+		than the page size.  0 if the device cannot discard.
diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index e40c25401cf06..5fa3886ce77fa 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -690,6 +690,29 @@ struct dax_region *alloc_dax_region(struct device *parent, int region_id,
 }
 EXPORT_SYMBOL_GPL(alloc_dax_region);
 
+/**
+ * dax_region_set_discard - let the devices of a region discard ranges
+ * @dax_region: region whose devices gain fallocate() hole punching
+ * @discard: releases the backing of physical ranges
+ * @granularity: alignment in bytes that @discard requires, a power of two
+ *               no smaller than PAGE_SIZE
+ *
+ * Must be called before any dev_dax is created in @dax_region.
+ */
+void dax_region_set_discard(struct dax_region *dax_region,
+			    int (*discard)(struct dax_region *dax_region,
+					   const struct range *ranges,
+					   unsigned int nr),
+			    u64 granularity)
+{
+	if (!discard || granularity < PAGE_SIZE ||
+	    (granularity & (granularity - 1)))
+		return;
+	dax_region->discard = discard;
+	dax_region->discard_granularity = granularity;
+}
+EXPORT_SYMBOL_GPL(dax_region_set_discard);
+
 static void dax_mapping_release(struct device *dev)
 {
 	struct dax_mapping *mapping = to_dax_mapping(dev);
@@ -1377,6 +1400,16 @@ static ssize_t memmap_on_memory_store(struct device *dev,
 }
 static DEVICE_ATTR_RW(memmap_on_memory);
 
+static ssize_t discard_granularity_show(struct device *dev,
+					struct device_attribute *attr,
+					char *buf)
+{
+	struct dev_dax *dev_dax = to_dev_dax(dev);
+
+	return sysfs_emit(buf, "%llu\n", dev_dax->discard_granularity);
+}
+static DEVICE_ATTR_RO(discard_granularity);
+
 static umode_t dev_dax_visible(struct kobject *kobj, struct attribute *a, int n)
 {
 	struct device *dev = container_of(kobj, struct device, kobj);
@@ -1404,6 +1437,7 @@ static struct attribute *dev_dax_attributes[] = {
 	&dev_attr_resource.attr,
 	&dev_attr_numa_node.attr,
 	&dev_attr_memmap_on_memory.attr,
+	&dev_attr_discard_granularity.attr,
 	NULL,
 };
 
@@ -1425,6 +1459,7 @@ static void dev_dax_release(struct device *dev)
 	put_dax(dax_dev);
 	free_dev_dax_id(dev_dax);
 	kfree(dev_dax->pgmap);
+	percpu_free_rwsem(&dev_dax->discard_rwsem);
 	kfree(dev_dax);
 }
 
@@ -1468,6 +1503,12 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 		return ERR_PTR(-ENOMEM);
 
 	dev_dax->region = dax_region;
+	if (dax_region->discard) {
+		rc = percpu_init_rwsem(&dev_dax->discard_rwsem);
+		if (rc)
+			goto err_id;
+		dev_dax->discard_granularity = dax_region->discard_granularity;
+	}
 	if (is_static(dax_region)) {
 		if (dev_WARN_ONCE(parent, data->id < 0,
 				"dynamic id specified to static region\n")) {
@@ -1564,6 +1605,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 err_range:
 	free_dev_dax_id(dev_dax);
 err_id:
+	percpu_free_rwsem(&dev_dax->discard_rwsem);
 	kfree(dev_dax);
 
 	return ERR_PTR(rc);
diff --git a/drivers/dax/bus.h b/drivers/dax/bus.h
index bfc31923f3ff4..aa6a607ebdf22 100644
--- a/drivers/dax/bus.h
+++ b/drivers/dax/bus.h
@@ -31,6 +31,11 @@ struct dev_dax_data {
 };
 
 struct dev_dax *devm_create_dev_dax(struct dev_dax_data *data);
+void dax_region_set_discard(struct dax_region *dax_region,
+			    int (*discard)(struct dax_region *dax_region,
+					   const struct range *ranges,
+					   unsigned int nr),
+			    u64 granularity);
 
 enum dax_driver_type {
 	DAXDRV_KMEM_TYPE,
diff --git a/drivers/dax/dax-private.h b/drivers/dax/dax-private.h
index 607a53a91f58b..acaf7d7158bca 100644
--- a/drivers/dax/dax-private.h
+++ b/drivers/dax/dax-private.h
@@ -8,6 +8,7 @@
 #include <linux/device.h>
 #include <linux/cdev.h>
 #include <linux/idr.h>
+#include <linux/percpu-rwsem.h>
 
 /* private routines between core files */
 struct dax_device;
@@ -27,6 +28,9 @@ void dax_bus_exit(void);
  * @res: resource tree to track instance allocations
  * @seed: allow userspace to find the first unbound seed device
  * @youngest: allow userspace to find the most recently created device
+ * @discard: optional provider hook that releases the backing of physical
+ *           ranges, see dax_fallocate()
+ * @discard_granularity: alignment in bytes that @discard requires
  */
 struct dax_region {
 	int id;
@@ -38,6 +42,9 @@ struct dax_region {
 	struct resource res;
 	struct device *seed;
 	struct device *youngest;
+	int (*discard)(struct dax_region *dax_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 };
 
 /**
@@ -80,6 +87,13 @@ struct dev_dax_range {
  * @memmap_on_memory: allow kmem to put the memmap in the memory
  * @nr_range: size of @ranges
  * @ranges: range tuples of memory used
+ * @device_dax_bound: device_dax is the bound driver (see dev_dax_probe())
+ * @discard_granularity: the region's discard granularity, 0 if it cannot
+ *                       discard; a copy because @region may be freed
+ *                       while the dev_dax is still open
+ * @discard_rwsem: taken for read by page faults and for write by
+ *                 dax_fallocate(); only initialized when
+ *                 @discard_granularity is non-zero
  */
 struct dev_dax {
 	struct dax_region *region;
@@ -95,6 +109,9 @@ struct dev_dax {
 	bool memmap_on_memory;
 	int nr_range;
 	struct dev_dax_range *ranges;
+	bool device_dax_bound;
+	u64 discard_granularity;
+	struct percpu_rw_semaphore discard_rwsem;
 };
 
 /*
diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index 9c956085d9122..9bc96b842c0d6 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -10,6 +10,7 @@
 #include <linux/fs.h>
 #include <linux/mm.h>
 #include <linux/mman.h>
+#include <linux/falloc.h>
 #include "dax-private.h"
 #include "bus.h"
 
@@ -226,11 +227,15 @@ static vm_fault_t dev_dax_huge_fault(struct vm_fault *vmf, unsigned int order)
 	vm_fault_t rc = VM_FAULT_SIGBUS;
 	int id;
 	struct dev_dax *dev_dax = filp->private_data;
+	/* Only a device that can discard has to exclude dax_fallocate() */
+	bool discard = dev_dax->discard_granularity;
 
 	dev_dbg(&dev_dax->dev, "%s: op=%s addr=%#lx order=%d\n", current->comm,
 		(vmf->flags & FAULT_FLAG_WRITE) ? "write" : "read",
 		vmf->address & ~((1UL << (order + PAGE_SHIFT)) - 1), order);
 
+	if (discard)
+		percpu_down_read(&dev_dax->discard_rwsem);
 	id = dax_read_lock();
 	if (order == 0)
 		rc = __dev_dax_pte_fault(dev_dax, vmf);
@@ -242,6 +247,8 @@ static vm_fault_t dev_dax_huge_fault(struct vm_fault *vmf, unsigned int order)
 		rc = VM_FAULT_SIGBUS;
 
 	dax_read_unlock(id);
+	if (discard)
+		percpu_up_read(&dev_dax->discard_rwsem);
 
 	return rc;
 }
@@ -276,6 +283,167 @@ static const struct vm_operations_struct dax_vm_ops = {
 	.pagesize = dev_dax_pagesize,
 };
 
+/*
+ * Discard: fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) and
+ * madvise(MADV_REMOVE) release the backing of a range through the region's
+ * discard hook, after which it reads back as zeroes.  The range is aligned
+ * to the provider's granularity, which is independent of dev_dax->align.
+ */
+
+#define DEV_DAX_DISCARD_BATCH	16
+
+static u64 dev_dax_bytes(struct dev_dax *dev_dax)
+{
+	u64 size = 0;
+	int i;
+
+	for (i = 0; i < dev_dax->nr_range; i++)
+		size += range_len(&dev_dax->ranges[i].range);
+	return size;
+}
+
+static bool dax_range_busy(const struct range *r)
+{
+	unsigned long pfn = PHYS_PFN(r->start);
+	unsigned long end_pfn = PHYS_PFN(r->end) + 1;
+	unsigned long iter = 0;
+
+	/*
+	 * After unmap_mapping_range() with discard_rwsem held for write, an
+	 * unreferenced MEMORY_DEVICE_GENERIC folio has refcount == 1.  Any
+	 * higher refcount indicates an active FOLL_PIN (DMA/GUP) or FOLL_GET
+	 * (e.g. vmsplice pipe) reference.  A folio only partly covered by the
+	 * range is conservatively checked as a whole.
+	 */
+	while (pfn < end_pfn) {
+		struct folio *folio = pfn_folio(pfn);
+
+		if (folio_ref_count(folio) > 1)
+			return true;
+		pfn = folio_pfn(folio) + folio_nr_pages(folio);
+		if ((++iter & 1023) == 0)
+			cond_resched();
+	}
+	return false;
+}
+
+/*
+ * Clip @dax_range to the device byte range [cur, end).  The ranges of a
+ * device are contiguous and in offset order, so the one that holds @cur
+ * starts at or before it; anything else is left for the caller to reject.
+ */
+static bool dax_intersect_range(const struct dev_dax_range *dax_range,
+				u64 cur, u64 end, struct range *r, u64 *next)
+{
+	u64 rstart = (u64)dax_range->pgoff << PAGE_SHIFT;
+	u64 rend = rstart + range_len(&dax_range->range);
+
+	if (rstart > cur || rend <= cur)
+		return false;
+	rend = min(end, rend);
+	r->start = dax_range->range.start + (cur - rstart);
+	r->end = dax_range->range.start + (rend - rstart) - 1;
+	*next = rend;
+	return true;
+}
+
+/*
+ * Discard the device byte range [start, end).  The caller holds
+ * discard_rwsem for write and dax_read_lock() and has unmapped the range.
+ * Every part of the range is checked before any of it is discarded.
+ */
+static int dax_discard_range(struct dev_dax *dev_dax, u64 start, u64 end,
+			     u64 gran)
+{
+	struct dax_region *dax_region = dev_dax->region;
+	struct range batch[DEV_DAX_DISCARD_BATCH];
+	unsigned int nr = 0;
+	u64 cur = start;
+	int i, rc;
+
+	for (i = 0; i < dev_dax->nr_range && cur < end; i++) {
+		struct range r;
+
+		if (!dax_intersect_range(&dev_dax->ranges[i], cur, end, &r, &cur))
+			continue;
+		if (!IS_ALIGNED(r.start - dax_region->res.start, gran) ||
+		    !IS_ALIGNED(range_len(&r), gran))
+			return -EINVAL;
+		if (dax_range_busy(&r))
+			return -EBUSY;
+	}
+	if (cur < end)
+		return -EINVAL;
+
+	cur = start;
+	for (i = 0; i < dev_dax->nr_range && cur < end; i++) {
+		if (!dax_intersect_range(&dev_dax->ranges[i], cur, end,
+					 &batch[nr], &cur))
+			continue;
+		if (++nr == ARRAY_SIZE(batch)) {
+			rc = dax_region->discard(dax_region, batch, nr);
+			if (rc)
+				return rc;
+			nr = 0;
+		}
+	}
+	if (nr)
+		return dax_region->discard(dax_region, batch, nr);
+	return 0;
+}
+
+/*
+ * A file opened under device_dax can outlive the driver binding, and another
+ * dax driver (e.g. fsdev_dax) may mark the dax_device alive again after a
+ * rebind.  Only discard while device_dax still owns the device.  Caller holds
+ * dax_read_lock(): dev_dax_kill() clears device_dax_bound before kill_dax()
+ * waits for all readers, so a reader that starts afterwards sees it cleared.
+ */
+static bool dev_dax_discard_allowed(struct dev_dax *dev_dax)
+{
+	return dax_alive(dev_dax->dax_dev) &&
+	       READ_ONCE(dev_dax->device_dax_bound);
+}
+
+static long dax_fallocate(struct file *filp, int mode, loff_t offset,
+			  loff_t len)
+{
+	struct dev_dax *dev_dax = filp->private_data;
+	u64 gran = dev_dax->discard_granularity;
+	u64 start = offset, end = start + len;
+	u64 unmap_start, unmap_end;
+	int rc, id;
+
+	if (mode != (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) || !gran)
+		return -EOPNOTSUPP;
+	/*
+	 * vfs_fallocate() has rejected negative and overflowing ranges.  Check
+	 * the alignment before taking discard_rwsem for write, which stalls
+	 * page faults and can wait for an RCU grace period: a page-sized
+	 * MADV_REMOVE should not cost that.
+	 */
+	if (!IS_ALIGNED(start | end, gran))
+		return -EINVAL;
+
+	percpu_down_write(&dev_dax->discard_rwsem);
+	id = dax_read_lock();
+	if (!dev_dax_discard_allowed(dev_dax)) {
+		rc = -ENODEV;
+	} else if (end > dev_dax_bytes(dev_dax)) {
+		rc = -EINVAL;
+	} else {
+		/* Zap whole entries; they fault back in at dev_dax->align */
+		unmap_start = round_down(start, dev_dax->align);
+		unmap_end = round_up(end, dev_dax->align);
+		unmap_mapping_range(filp->f_mapping, unmap_start,
+				    unmap_end - unmap_start, 1);
+		rc = dax_discard_range(dev_dax, start, end, gran);
+	}
+	dax_read_unlock(id);
+	percpu_up_write(&dev_dax->discard_rwsem);
+	return rc;
+}
+
 static int dax_mmap_prepare(struct vm_area_desc *desc)
 {
 	struct file *filp = desc->file;
@@ -370,6 +538,7 @@ static const struct file_operations dax_fops = {
 	.release = dax_release,
 	.get_unmapped_area = dax_get_unmapped_area,
 	.mmap_prepare = dax_mmap_prepare,
+	.fallocate = dax_fallocate,
 	.fop_flags = FOP_MMAP_SYNC,
 };
 
@@ -378,8 +547,11 @@ static void dev_dax_cdev_del(void *cdev)
 	cdev_del(cdev);
 }
 
-static void dev_dax_kill(void *dev_dax)
+static void dev_dax_kill(void *data)
 {
+	struct dev_dax *dev_dax = data;
+
+	WRITE_ONCE(dev_dax->device_dax_bound, false);
 	kill_dev_dax(dev_dax);
 }
 
@@ -454,6 +626,7 @@ static int dev_dax_probe(struct dev_dax *dev_dax)
 	if (rc)
 		return rc;
 
+	WRITE_ONCE(dev_dax->device_dax_bound, true);
 	run_dax(dax_dev);
 	return devm_add_action_or_reset(dev, dev_dax_kill, dev_dax);
 }
diff --git a/drivers/dax/pmem.c b/drivers/dax/pmem.c
index bee93066a8497..3f12f2924bb58 100644
--- a/drivers/dax/pmem.c
+++ b/drivers/dax/pmem.c
@@ -4,8 +4,18 @@
 #include <linux/module.h>
 #include "../nvdimm/pfn.h"
 #include "../nvdimm/nd.h"
+#include "dax-private.h"
 #include "bus.h"
 
+/* Forward a dev_dax discard to the nd_region provider (e.g. virtio-pmem) */
+static int dax_pmem_discard(struct dax_region *dax_region,
+			    const struct range *ranges, unsigned int nr)
+{
+	struct nd_region *nd_region = to_nd_region(dax_region->dev->parent);
+
+	return nvdimm_discard(nd_region, ranges, nr);
+}
+
 static struct dev_dax *__dax_pmem_probe(struct device *dev)
 {
 	struct range range;
@@ -56,6 +66,11 @@ static struct dev_dax *__dax_pmem_probe(struct device *dev)
 			IORESOURCE_DAX_STATIC);
 	if (!dax_region)
 		return ERR_PTR(-ENOMEM);
+	if (nd_region->discard &&
+	    IS_ALIGNED(range.start - nd_region->ndr_start,
+		       nd_region->discard_granularity))
+		dax_region_set_discard(dax_region, dax_pmem_discard,
+				       nd_region->discard_granularity);
 
 	data = (struct dev_dax_data) {
 		.dax_region = dax_region,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

