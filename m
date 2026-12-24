Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084018;
	b=yXytpwHIVDb1vSsWg8CcFag0mn6iT3Ui/y98xi7KioKM/vtAp/zL42E/wlo7McXOR3F6
	 fY+uyLY0aHifuSBxJ8EbUapqid8Buprm0/cFuGNypRbQhgd3kAVQPz6NVCXmOd+Nlj2LV
	 crWQX8gTUFbwW2nMcgimN71ElxRMcAHH4IgNZxnsl8NkSvlzSnz4c+7x8nG/woSl2bzCg
	 I7s5Acryqw7HCnRZt8zldfRsqssrrXIlrwwFw80gCnPIHCwScq1nitdN0v7+gX5Nn5SLU
	 V4HbSaSlKypfAv+8mdhuKKfvZ4E9xP6J2dBwJfVZ387xgHjeSTcetG5We5elG92N6bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7kKj+XwnQKuCiu0tLxsdU60zb4f3XG9bPJGFtUeRH/o=;
	b=S/yHWnDXNPL1cgxmdfKM2ISzs+nstOp1q0h3VrjEejftRamhl7+JnczXhlkLBdyNTmLj
	 cK6E3TAow2SLDjqdbbu9DroTneGX/a+iO5ymIWJE9s4fDOfcVPddgB9xTmVPEHiDCTp4A
	 MBUgaTArNlXIeqLakiO8FWe/Fe//zj+cOh3hkifQJfsgMZ/1jLvYBYF3lIZ3sJTjdZWuP
	 7ImYSYTNNm/L60ELB6hW4zrGnEibUI46iB5X+nk5IC+Ypvdd1UbLKHT8mXovtoqIDdNXP
	 p2ASF83zxZA1lIWdgHVzVfvM6N+JVNEFsAKQiyjt0n6ci7VYyxmkUEolKWvxSLhZyag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMldTwKb;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB8D606A31F
	for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 03:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMldTwKb
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3482239c88.1
        for <nvdimm@lists.linux.dev>; Wed, 23 Dec 2026 19:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798084017; x=1798688817; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7kKj+XwnQKuCiu0tLxsdU60zb4f3XG9bPJGFtUeRH/o=;
        b=vMldTwKbMCZG5wGKVF0O+yEis05Akv3Y+7CqbhLnCFsrm8G8ySjtFnPlnuqsLmJ9u9
         y2diMv8AUyaQ28OJtdfe2y7XKLkuAaM1olqVF+KMMjThkh3YkzC3B6WZN2tCjTHOedTs
         dKZrkjpil6f4RvM5cjulOF21/jHjn2MOtMdPjKiOZLk+9b6eQVm6brEXmNccpkhMVoH5
         4wHJqYBic95emWPHv1JWGIPu0gCw9TVet3KKmB7RL2lrV3u0PDY+guz1zyl5B5vFngPW
         7Ctb9mXm9t+u64ex+J1sy1IU5TZU0Jvv8QafTI3jIfkLjSXdQAkYptD8Yhcx0ouKYf5M
         gmhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084017; x=1798688817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7kKj+XwnQKuCiu0tLxsdU60zb4f3XG9bPJGFtUeRH/o=;
        b=bVfrWZeCYdhTSG0cBwYnam7ZflBwfmaSmjcbzanLNj9kbqdWEZupXdxSYOBjMa9EeD
         8WjI06m3jd4kksWExSBgHUljjjbY1jETh2vg+ObtAqvm0mSdJa/pClwfGBTBF7ZgQMZ+
         W3xtpL25BRE6XFOhw8KFhEOdBjvKJSooxdBZ4rttMZneUulyj0/ujV+FFwn6zhbhuDUw
         OS0nNCOIcMObY/ciX6vDER/XRO2KINtSu1wxfd621T9poPDBZVHCIJKJM2oZS2bLle8v
         GZ7Xu0tFZCevdLC9uoOSYWRFXP4tzmOvn7NwI0UFePDkAZTpZBYMe9SIeiLdX4g5Q7CE
         mXHQ==
X-Forwarded-Encrypted: i=1; AL+hErE1IvLwehPMGgkEzLnzRgVpVobI8CstviIxhGhPAA0drLklPx44BQfZACINq7y33URC5TJ6kKU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGhfDyxsTEN4Ioxqow5C2sU+C1NxNPfkZBFYHflmpmts+xDqzuK
	Oqy+3pakvRJCegtc7MAcbSAivqCVCQ8rHtXVrVxwINXxcKn5msL3sCEg
X-Gm-Gg: AZFdTZfq/J9gf7KrWUSgN26ZhER+bPTRGvX3YKI6Ay98JvgfmlTEbboYeVvbk3pLt0q
	mVM7IDldoOnOHQpQZ9XB9FFhTwaBcKTMDq2wml0MongDk4WQ0u8wjiNVyqOJeOvOXoFdZAdMKFT
	A1eSfpH4sTxogmibjOlcWU8oMhZOryIgz/mX7tZYbhejxHaEAQwmjH1tx9F68u1l7BjmJPAaeg8
	VMW2b2JbdcXZfBBzZ2SI2bDwzAP6qSFb7ATglLjgY0IwQ70efKe+wfNsgXAeaVbfu6KEDqC4XzQ
	Z5MIT3T6fpOWrQ9vkZkwgk8cGUgJbdr+vfAAmhtqXrDkMwk9TFOhR38ZAQl/R2mxJqDJjUg+n+k
	u/GaVB++QTTKrqM+Au2wOAHKJZgsQ5D1oPqFZCM2NkdYaIhn4Hf+lPp4Fn1rU5cmVXeOGW6MA0W
	J7evHtD6MqcPzHKyYG3+py28L/ZKHi1QeZXdrzbr8WHGTltbFc3867lAsrBIu5K+4+1re12ctqQ
	rIgZ2ZVsovz3vSnYxM11deQzyRrydUJzGqeY/qHx4oWcgmhlOz2Idbn5uIJ8Igs4LXf/p1lFyJ9
	3TBZsKL3rnBL6/vGEz3pPBrp3ikzCLIcpe1scGaRgjEaljtrjnPkbxQhIAmu2FkZT96ZJjV378B
	eA5cWbUGdhLfzjO8=
X-Received: by 2002:a05:7023:c9e2:20b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1c9b6883eedmr6778433c88.10.1798084017243;
        Wed, 23 Dec 2026 19:46:57 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm44673531c88.12.2026.12.23.19.46.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:46:56 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	fuse-devel@lists.linux.dev
Cc: Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	John Groves <jgroves@micron.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 11:46:52 +0800
Message-ID: <20261224034652.99074-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

When a fsdev DAX device is unbound, kill_dax() notifies the FUSE holder
with MF_MEM_PRE_REMOVE, while the vmemmap pages backing the device are
freed.  DAX entries left in an extent-map inode's address_space are
invalidated later from fuse_evict_inode() via dax_break_layout_final(),
which walks them with dax_to_folio()/pfn_to_page() and faults on the
released vmemmap.

Add a FUSE extent-map specific dax_break_layout_final_fsdev() that takes
a live dev_pagemap reference before dereferencing each DAX entry's folio.
The reference keeps the vmemmap alive while the page is inspected or
waited for, and a small pagemap cache is reused across consecutive
entries in the same pagemap range.  Verify that a pagemap has initialized
the entry's range including the vmem_altmap prefix, is an FS-DAX pagemap,
and owns the folio before touching it; pair the nr_range publication with
release/acquire ordering.  Each entry is classified from its own page's
pagemap, so cyclic extent maps with live and dead devices only drop
entries whose device is gone, and live devices still disassociate
normally.  FUSE extent maps never create shared DAX folios, so stale
entries that collide with another owner's folio after a rebind are
dropped without modifying that folio.

Serialize DAX folio state updates with per-PFN striped locks shared by
dax_folio_reset_order(), dax_folio_put(), dax_associate_entry() and the
eviction path so dax_disassociate_entry() cannot race with
fsdev_clear_folio_state() or observe torn compound state.  Waiting for
pinned pages keeps the pagemap reference until the page becomes idle,
so memunmap_pages() cannot free the vmemmap under a live pin, and does
not hold dax_srcu or poll with a timeout.  Release the cache before
sleeping on a locked entry.  On fsdev unbind, fsdev_clear_folio_state()
resets every folio before memunmap_pages() kills pgmap->ref, so entries
skipped after the pagemap is gone no longer have folio->mapping pointing
at the evicted inode.  Annotate the concurrent FUSE dax_error accesses
with READ_ONCE() and WRITE_ONCE().

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/dax.c            | 299 +++++++++++++++++++++++++++++++++++++++++---
 fs/fuse/backing.c   |   2 +-
 fs/fuse/ext_map.c   |   2 +-
 fs/fuse/inode.c     |   8 +-
 include/linux/dax.h |   5 +
 mm/memremap.c       |   7 +-
 6 files changed, 299 insertions(+), 24 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..7720e2e 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -12,6 +12,7 @@
 #include <linux/dax.h>
 #include <linux/fs.h>
 #include <linux/highmem.h>
+#include <linux/hash.h>
 #include <linux/memcontrol.h>
 #include <linux/mm.h>
 #include <linux/mutex.h>
@@ -21,6 +22,7 @@
 #include <linux/vmstat.h>
 #include <linux/sizes.h>
 #include <linux/mmu_notifier.h>
+#include <linux/memremap.h>
 #include <linux/iomap.h>
 #include <linux/rmap.h>
 #include <linux/pgalloc.h>
@@ -377,16 +379,26 @@ static void dax_folio_make_shared(struct folio *folio)
 	folio->share = 1;
 }
 
-/**
- * dax_folio_reset_order - Reset a compound DAX folio to order-0 pages
- * @folio: The folio to reset
- *
- * Splits a compound folio back into individual order-0 pages,
- * clearing compound state and restoring pgmap pointers.
- *
- * Returns: the original folio order (0 if already order-0)
- */
-int dax_folio_reset_order(struct folio *folio)
+#define DAX_FOLIO_LOCK_BITS	10
+#define DAX_FOLIO_LOCKS		(1UL << DAX_FOLIO_LOCK_BITS)
+static spinlock_t dax_folio_state_locks[DAX_FOLIO_LOCKS];
+
+static int __init init_dax_folio_locks(void)
+{
+	int i;
+
+	for (i = 0; i < DAX_FOLIO_LOCKS; i++)
+		spin_lock_init(&dax_folio_state_locks[i]);
+	return 0;
+}
+fs_initcall(init_dax_folio_locks);
+
+static spinlock_t *dax_folio_lock_for_pfn(unsigned long pfn)
+{
+	return &dax_folio_state_locks[hash_long(pfn, DAX_FOLIO_LOCK_BITS)];
+}
+
+static int __dax_folio_reset_order(struct folio *folio)
 {
 	struct dev_pagemap *pgmap = page_pgmap(&folio->page);
 	int order = folio_order(folio);
@@ -428,9 +440,31 @@ int dax_folio_reset_order(struct folio *folio)
 
 	return order;
 }
+
+/**
+ * dax_folio_reset_order - Reset a compound DAX folio to order-0 pages
+ * @folio: The folio to reset
+ *
+ * Splits a compound folio back into individual order-0 pages,
+ * clearing compound state and restoring pgmap pointers.
+ *
+ * Returns: the original folio order (0 if already order-0)
+ */
+int dax_folio_reset_order(struct folio *folio)
+{
+	unsigned long flags;
+	spinlock_t *lock;
+	int order;
+
+	lock = dax_folio_lock_for_pfn(folio_pfn(folio));
+	spin_lock_irqsave(lock, flags);
+	order = __dax_folio_reset_order(folio);
+	spin_unlock_irqrestore(lock, flags);
+	return order;
+}
 EXPORT_SYMBOL_GPL(dax_folio_reset_order);
 
-static inline unsigned long dax_folio_put(struct folio *folio)
+static unsigned long __dax_folio_put(struct folio *folio)
 {
 	unsigned long ref;
 	int order, i;
@@ -443,7 +477,7 @@ static inline unsigned long dax_folio_put(struct folio *folio)
 	if (ref)
 		return ref;
 
-	order = dax_folio_reset_order(folio);
+	order = __dax_folio_reset_order(folio);
 
 	/* Debug check: verify refcounts are zero for all sub-folios */
 	for (i = 0; i < (1UL << order); i++) {
@@ -455,6 +489,18 @@ static inline unsigned long dax_folio_put(struct folio *folio)
 	return ref;
 }
 
+static inline unsigned long dax_folio_put(struct folio *folio)
+{
+	unsigned long flags, ref;
+	spinlock_t *lock;
+
+	lock = dax_folio_lock_for_pfn(folio_pfn(folio));
+	spin_lock_irqsave(lock, flags);
+	ref = __dax_folio_put(folio);
+	spin_unlock_irqrestore(lock, flags);
+	return ref;
+}
+
 static void dax_folio_init(void *entry)
 {
 	struct folio *folio = dax_to_folio(entry);
@@ -477,14 +523,17 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
 				struct vm_area_struct *vma,
 				unsigned long address, bool shared)
 {
-	unsigned long size = dax_entry_size(entry), index;
+	unsigned long size = dax_entry_size(entry), index, flags;
 	struct folio *folio;
+	spinlock_t *lock;
 
 	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
 		return;
 
 	folio = dax_to_folio(entry);
 	index = linear_page_index(vma, address & ~(size - 1));
+	lock = dax_folio_lock_for_pfn(dax_to_pfn(entry));
+	spin_lock_irqsave(lock, flags);
 	if (shared && (folio->mapping || dax_folio_is_shared(folio))) {
 		if (folio->mapping)
 			dax_folio_make_shared(folio);
@@ -499,6 +548,7 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
 		folio->mapping = mapping;
 		folio->index = index;
 	}
+	spin_unlock_irqrestore(lock, flags);
 }
 
 static void dax_disassociate_entry(void *entry, struct address_space *mapping,
@@ -953,12 +1003,6 @@ static int wait_page_idle(struct page *page,
 				TASK_INTERRUPTIBLE, 0, 0, cb(inode));
 }
 
-static void wait_page_idle_uninterruptible(struct page *page,
-					struct inode *inode)
-{
-	___wait_var_event(page, dax_page_is_idle(page),
-			TASK_UNINTERRUPTIBLE, 0, 0, schedule());
-}
 
 /*
  * Unmaps the inode and waits for any DMA to complete prior to deleting the
@@ -995,6 +1039,14 @@ int dax_break_layout(struct inode *inode, loff_t start, loff_t end,
 }
 EXPORT_SYMBOL_GPL(dax_break_layout);
 
+static void wait_page_idle_uninterruptible(struct page *page,
+					struct inode *inode)
+{
+	___wait_var_event(page, dax_page_is_idle(page),
+			TASK_UNINTERRUPTIBLE, 0, 0, schedule());
+}
+
+
 void dax_break_layout_final(struct inode *inode)
 {
 	struct page *page;
@@ -1016,6 +1068,215 @@ void dax_break_layout_final(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(dax_break_layout_final);
 
+#define DAX_PGMAP_CACHE_SIZE	4
+
+static bool dax_pgmap_contains_pfn(struct dev_pagemap *pgmap,
+				   unsigned long pfn)
+{
+	struct vmem_altmap *altmap = pgmap_altmap(pgmap);
+	int i, nr_range;
+
+	/*
+	 * Pairs with smp_store_release() in memremap_pages() so struct page
+	 * initialization is visible before the range is published.
+	 */
+	nr_range = smp_load_acquire(&pgmap->nr_range);
+
+	for (i = 0; i < nr_range; i++) {
+		unsigned long start = PHYS_PFN(pgmap->ranges[i].start);
+		unsigned long end = PHYS_PFN(pgmap->ranges[i].end);
+
+		if (pfn < start || pfn > end)
+			continue;
+		if (!i && altmap &&
+		    pfn < start + vmem_altmap_offset(altmap))
+			return false;
+		return true;
+	}
+	return false;
+}
+
+struct dax_pgmap_cache {
+	struct dev_pagemap *entries[DAX_PGMAP_CACHE_SIZE];
+};
+
+static void dax_pgmap_cache_release(struct dax_pgmap_cache *cache)
+{
+	int i;
+
+	for (i = 0; i < DAX_PGMAP_CACHE_SIZE; i++) {
+		if (cache->entries[i]) {
+			put_dev_pagemap(cache->entries[i]);
+			cache->entries[i] = NULL;
+		}
+	}
+}
+
+static struct dev_pagemap *dax_pgmap_cache_take(struct dax_pgmap_cache *cache,
+						struct dev_pagemap *pgmap)
+{
+	int i;
+
+	for (i = 0; i < DAX_PGMAP_CACHE_SIZE; i++) {
+		if (cache->entries[i] == pgmap) {
+			cache->entries[i] = NULL;
+			return pgmap;
+		}
+	}
+	return NULL;
+}
+
+static struct dev_pagemap *dax_pgmap_cache_get(struct dax_pgmap_cache *cache,
+					       unsigned long pfn)
+{
+	struct dev_pagemap *pgmap;
+	int i, slot;
+
+	for (i = 0; i < DAX_PGMAP_CACHE_SIZE; i++) {
+		pgmap = cache->entries[i];
+		if (pgmap && dax_pgmap_contains_pfn(pgmap, pfn))
+			return pgmap;
+	}
+
+	pgmap = get_dev_pagemap(pfn);
+	if (!pgmap)
+		return NULL;
+	if (READ_ONCE(pgmap->type) != MEMORY_DEVICE_FS_DAX ||
+	    !dax_pgmap_contains_pfn(pgmap, pfn)) {
+		put_dev_pagemap(pgmap);
+		return NULL;
+	}
+
+	for (i = 0; i < DAX_PGMAP_CACHE_SIZE; i++) {
+		if (!cache->entries[i]) {
+			cache->entries[i] = pgmap;
+			return pgmap;
+		}
+	}
+	slot = hash_long(pfn, 2) & (DAX_PGMAP_CACHE_SIZE - 1);
+	put_dev_pagemap(cache->entries[slot]);
+	cache->entries[slot] = pgmap;
+	return pgmap;
+}
+
+/*
+ * Remove all DAX entries from a FUSE extent-map inode, waiting for pinned
+ * pages to become idle.
+ *
+ * An fsdev DAX device may have been torn down before the inode is evicted,
+ * in which case its vmemmap is gone and the pages must not be dereferenced.
+ * Take a live dev_pagemap reference before looking at a folio: that keeps
+ * the vmemmap alive, and entries whose pagemap is dead, dying, still being
+ * initialized, or belongs to another owner after a rebind are removed
+ * without touching the page.
+ */
+void dax_break_layout_final_fsdev(struct inode *inode)
+{
+	struct address_space *mapping = inode->i_mapping;
+	pgoff_t index = 0;
+
+	if (!dax_mapping(mapping))
+		return;
+
+	unmap_mapping_pages(mapping, 0, 0, 0);
+
+	for (;;) {
+		XA_STATE(xas, &mapping->i_pages, index);
+		struct dax_pgmap_cache cache = {};
+		struct page *busy_page = NULL;
+		struct dev_pagemap *busy_pgmap = NULL;
+		pgoff_t busy_index = 0;
+		unsigned int scanned = 0;
+		void *entry;
+
+		xas_lock_irq(&xas);
+		xas_for_each(&xas, entry, ULONG_MAX) {
+			struct dev_pagemap *pgmap;
+			unsigned int order;
+			unsigned long pfn, flags;
+			spinlock_t *lock;
+
+			if (WARN_ON_ONCE(!xa_is_value(entry)))
+				continue;
+			if (dax_is_locked(entry))
+				dax_pgmap_cache_release(&cache);
+			entry = wait_entry_unlocked_exclusive(&xas, entry);
+			if (!entry)
+				continue;
+			order = dax_entry_order(entry);
+
+			if (!dax_is_zero_entry(entry) &&
+			    !dax_is_empty_entry(entry)) {
+				pfn = dax_to_pfn(entry);
+				pgmap = dax_pgmap_cache_get(&cache, pfn);
+				if (pgmap) {
+					struct folio *folio;
+
+					lock = dax_folio_lock_for_pfn(pfn);
+					spin_lock_irqsave(lock, flags);
+					folio = dax_to_folio(entry);
+					if (page_pgmap(&folio->page) == pgmap &&
+					    folio->mapping == mapping) {
+						if (folio_ref_count(folio) -
+						    folio_mapcount(folio)) {
+							busy_page = &folio->page;
+							busy_pgmap =
+							    dax_pgmap_cache_take(
+								    &cache, pgmap);
+							busy_index = xas.xa_index;
+						} else {
+							__dax_folio_put(folio);
+						}
+					}
+					spin_unlock_irqrestore(lock, flags);
+					if (busy_page) {
+						put_unlocked_entry(&xas, entry,
+								   WAKE_NEXT);
+						break;
+					}
+				}
+				/*
+				 * If the pagemap is gone or dying, not an
+				 * FS-DAX pagemap, has not finished
+				 * initializing its range, or does not own
+				 * this folio, drop the stale entry without
+				 * touching the page.  FUSE extent maps are
+				 * not shared, so a folio whose mapping is
+				 * not ours belongs to another owner.
+				 */
+			}
+
+			xas_store(&xas, NULL);
+			mapping->nrpages -= 1UL << order;
+			put_unlocked_entry(&xas, entry, WAKE_ALL);
+
+			if (++scanned % XA_CHECK_SCHED)
+				continue;
+			dax_pgmap_cache_release(&cache);
+			xas_pause(&xas);
+			xas_unlock_irq(&xas);
+			cond_resched();
+			xas_lock_irq(&xas);
+		}
+		dax_pgmap_cache_release(&cache);
+		xas_unlock_irq(&xas);
+
+		if (!busy_page)
+			break;
+
+		/*
+		 * Keep the pagemap reference while sleeping so memunmap_pages()
+		 * cannot free the vmemmap while a GUP or DMA pin still holds
+		 * the page.  Do not hold dax_srcu, so kill_dax() is not blocked
+		 * on the pin.  Releasing the page wakes the variable wait.
+		 */
+		wait_var_event(busy_page, dax_page_is_idle(busy_page));
+		put_dev_pagemap(busy_pgmap);
+		index = busy_index;
+	}
+}
+EXPORT_SYMBOL_GPL(dax_break_layout_final_fsdev);
+
 /*
  * Invalidate DAX entry if it is clean.
  */
diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 7d01990..288234e 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -120,7 +120,7 @@ static int fuse_dax_notify_failure(struct dax_device *daxdev, u64 offset, u64 le
 
 	fb = dax_holder(daxdev);
 	if (fb)
-		fb->dax_error = true;
+		WRITE_ONCE(fb->dax_error, true);
 
 	return 0;
 }
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..25749a1 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -186,7 +186,7 @@ static int fuse_ext_map_iomap_begin(struct inode *inode, loff_t offset, loff_t l
 	if (WARN_ON(fie->backing->type != FUSE_BACKING_DAXDEV))
 		return fuse_EIO("wrong type backing for extent");
 
-	if (fie->backing->dax_error) {
+	if (READ_ONCE(fie->backing->dax_error)) {
 		fuse_make_bad(inode);
 		return fuse_EIO("dax error");
 	}
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index b93a43a..63c5a08 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -146,8 +146,12 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
 
-	if (IS_DAX(inode))
-		dax_break_layout_final(inode);
+	if (IS_DAX(inode)) {
+		if (FUSE_IS_EXTMAP_DAX(inode))
+			dax_break_layout_final_fsdev(inode);
+		else
+			dax_break_layout_final(inode);
+	}
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e..6f31ad0 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -233,6 +233,10 @@ static inline int __must_check dax_break_layout(struct inode *inode,
 static inline void dax_break_layout_final(struct inode *inode)
 {
 }
+
+static inline void dax_break_layout_final_fsdev(struct inode *inode)
+{
+}
 #endif
 
 bool dax_alive(struct dax_device *dax_dev);
@@ -270,6 +274,7 @@ static inline int __must_check dax_break_layout_inode(struct inode *inode,
 	return dax_break_layout(inode, 0, LLONG_MAX, cb);
 }
 void dax_break_layout_final(struct inode *inode);
+void dax_break_layout_final_fsdev(struct inode *inode);
 int dax_dedupe_file_range_compare(struct inode *src, loff_t srcoff,
 				  struct inode *dest, loff_t destoff,
 				  loff_t len, bool *is_same,
diff --git a/mm/memremap.c b/mm/memremap.c
index accba23..00261b5 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -338,7 +338,12 @@ void *memremap_pages(struct dev_pagemap *pgmap, int nid)
 		error = pagemap_range(pgmap, &params, i, nid);
 		if (error)
 			break;
-		pgmap->nr_range++;
+		/*
+		 * Publish the initialized range after its struct pages so
+		 * dax_break_layout_final_fsdev() can acquire nr_range and
+		 * safely inspect them.
+		 */
+		smp_store_release(&pgmap->nr_range, pgmap->nr_range + 1);
 	}
 
 	if (i < nr_range) {
-- 
2.50.1 (Apple Git-155)

