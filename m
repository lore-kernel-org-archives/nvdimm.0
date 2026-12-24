Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081932;
	b=XEsTP86hHLXt6/F8JQf3hJyq2wSq4RJZK/zc6AfARiluoT87xIvW3xGERv+boTgBREj+
	 yFo8ANKROAfv36K7EYg1z7G+ZzbMhUgW0MJT9YfNst+DhrJ6lllzVYG4l5Zu7jI2Gcf+y
	 6XyZfUfa0KswuWb8dMAU39PxmMEPk3baWdvtQA2PuOOn4XpcZPdNvLaBfNJsN8KofJ//t
	 rSKhAWYydZxDkW/BS9XQwyIhRTWI0D7QhBy5zNtRU2Xjb8SnNfteHQYvPTJDPjQkzCVNB
	 rOmJ8ju6V5ae6lwgV8WUm5JOTINrujrBn6GedoFOwIqD3AC/fjpWfV4/bRGzDJJMrtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hzZVnO0TtVMG/Y10/DQrH1piyswtx1y2d8cjCj1zoWs=;
	b=4wwl2R+i7E/zFNH7+uz0Ak02BYimwKyGyE9DeWB9JASNkOxUzdPzKJUl4BL6Gj3i2R4v
	 CPFHNIMcQyygVs/94dxyUYFIWrgMa0MhLffsiAOBOmEww/FOrG3/dpVgvZJ7Y5a0Ton2q
	 JCIDMWb+vmaa0RihoIa/ZFBNANzXmkDeR/QYrJZsU04W6Paf41z4pYmwyqixBaqtTqtZs
	 KumuyG6WUixadC2dwnCT25NoGJiWSXxTG8QB6ERFzFIbeWzdz1aygwXJW071hxLGOwvWj
	 6VtAjMpdhpRl+LqcDEePKXPOYSdDE8s8i5th1Ro6+n2ZeYOYQlQOqTM1BkLrvNTe00w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAMoRHl3;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703E2606A31F
	for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 03:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAMoRHl3
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3457395c88.1
        for <nvdimm@lists.linux.dev>; Wed, 23 Dec 2026 19:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081932; x=1798686732; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzZVnO0TtVMG/Y10/DQrH1piyswtx1y2d8cjCj1zoWs=;
        b=FAMoRHl33wZJzKnSMOeh7k9n1iC17jooS/osokF3kE3mVLFGEQsN2jqy5D3Wm5myHd
         N7VTJiXnMPI4D0jy5ksKfVH1YaD1JN3EtYxDE8+sl/0JjCQUyIZRhKyuCuGbf1Kgl8KZ
         SRprplM9tJ+1IUQ3Twvd36+I3HIGchq5bPiv6bRv2KnTfnhzpQsjOalA4Dyw0tDmKL8B
         pGp1RZ4u5Mb3tH7lVHHDXX3jlTCFyC9VlcM9cOtdNinQNEnA+wtD4GDgJq0V+clr3dji
         3NpQP977noNrk0yKBLJmQbPNhWmLlgS5HjTBkuSZXuBIpiPrgu6qPk6fy3HdsXzIXdCj
         cuPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081932; x=1798686732;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzZVnO0TtVMG/Y10/DQrH1piyswtx1y2d8cjCj1zoWs=;
        b=FdvMjFTkmXH6Wi9ENMQXganUt7KywzDueW9NFSAB/qbl7h1Q+VKgskqs5zjl6G9CPh
         JG2rakqCYDGD8Xx7wEG7tJkmGW7CQ+m2qL1NmtAzVPXCMLoET2NULUT2YYD/lHL1dycu
         GelpNlbTcPF3nwG2neZZrTvP48N7sPPsYcE2GkG4ZovwbZ9i01m+sxi5Dgo8luLMX2Xp
         EWY40vH6wwwc60sLV7Ifa/ItqbkDFaZIw5nQ7NV52aPm7rhi3Yy3xtRy1Gw2b7u3ZAnF
         629d8+SdS7WPWxK9xibP3rBl4VN+TBZcIcZgaCXiwNXoxHIsLZ52xJHbPQlStiEYWiEB
         6Efw==
X-Forwarded-Encrypted: i=1; AL+hErHyPJjG9ooiSRXj2pnSUUUPjDI0SEDDtV2hrCkSydIIKzQgFYQ6UR92rYxEPoEYC0T1FLqgR8A=@lists.linux.dev
X-Gm-Message-State: AB4q+uHOwGIGDQUPRrTQcJ5krFq/Pc2laUoH6xTZ473v4mKMpOOmIhM7
	uAlUFJ1sW6HcWMBA8/bwHibwJ7keAS5uHvD/XXN3EssVXR/H/d1/NggV
X-Gm-Gg: AZFdTZf0IkXOsM9GSx97FGBGEnRBicPs+FdK0Yz+y0vkuFUdN0AjoGMyA4cR9OACFW5
	WBocSNBUN72h3+G4Flipe4rnBkdFMgn8uxLwI9m35052o08WCuw0siSyNL92m61AZiBOqDkuJf6
	k4RttWFxfrUujZBlBY+cL9RDmJqE/HFi27+t9KPThXFXrq17OEjDbp3QiYglB+EH5Xr0sUH9GRN
	NFozfzfG3plVOrPmUhFMV91CzIz1Lpx+Uh73ikZyWRC9qJNahW2BkHDJdGOFrKj4a2IGopSxGY3
	hJwAxvPSI2UJLEvAK5ZHk4nr8vOvp9wTCpI53aH1t7frd9wKvW3SwosQ4Cb1/jO0lnVCYhGMdYz
	EGkeHlzU1xlwQoGsm4g0SGlSdwq2ywf54xgX1bvvRYC4yiR0Fot7b0IMrj2ffLgaI6mWdAMyh+S
	rmAqXh3K5Hje9j4ngJW59JXpMIfHsLQ8hcG4Zk2bT42j+FU+en7wF6ck07SYrbsyEMePQjmN8Fo
	L9ynmFWh+vsy9SwP/P+S74QTTr6lnaZB5hbKfRhmXZaz3gKXgfp/s/NC6j+U+mZjjxfFYM6HCrP
	2mwgp1bqL8W3T6DUhlV3FkcQ1WjiTgCdm285SQLbEiKLoDsErNWbJ7qLg0eyfn1FYSbkIXO0wHJ
	pvT1joyDcmn+prgs=
X-Received: by 2002:a05:7022:b059:10b0:1b6:2e5c:5464 with SMTP id a92af1059eb24-1c9b731bbcfmr7053155c88.18.1798081931442;
        Wed, 23 Dec 2026 19:12:11 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm45902518c88.1.2026.12.23.19.12.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:12:10 -0800 (PST)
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
Subject: [PATCH v4] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 11:12:06 +0800
Message-ID: <20261224031206.81445-1-zhuruofan.zrf@alibaba-inc.com>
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

Make dax_break_layout_final() take a live dev_pagemap reference before
dereferencing each DAX entry's folio.  The reference keeps the vmemmap
mapped while the page is inspected or waited for, and the cached pagemap
is reused across consecutive entries in the same pagemap range.  Verify
that a newly fetched pagemap has already initialized the entry's range,
is an FS-DAX pagemap, and owns the folio, so a stale entry that collides
with a device being rebound is removed without touching the new owner's
pages.  Each entry is classified from its own page's pagemap, so cyclic
extent maps with a mix of live and dead devices only drop entries whose
device is gone, and a live device that reported a hardware memory error is
still disassociated normally.

Serialize folio state updates with dax_folio_state_lock, shared by
dax_folio_reset_order(), dax_folio_put() and the eviction path, so
dax_disassociate_entry() cannot race with fsdev_clear_folio_state() or
read compound state while it is being reset.  fsdev_clear_folio_state()
runs before the pagemap reference is killed, so entries skipped after
the pagemap is gone no longer have a folio->mapping pointing at the
evicted inode.

Waiting for pinned pages uses a timeout without holding dax_srcu, so a
pinned page cannot block kill_dax()'s synchronize_srcu() for any DAX
device, and the pagemap reference is dropped as soon as the device starts
tearing down.  Annotate the concurrent FUSE dax_error accesses with
READ_ONCE() and WRITE_ONCE().

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/dax.c          | 201 +++++++++++++++++++++++++++++++++++++++-------
 fs/fuse/backing.c |   2 +-
 fs/fuse/ext_map.c |   2 +-
 3 files changed, 174 insertions(+), 31 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..10c2f8d 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -21,6 +21,7 @@
 #include <linux/vmstat.h>
 #include <linux/sizes.h>
 #include <linux/mmu_notifier.h>
+#include <linux/memremap.h>
 #include <linux/iomap.h>
 #include <linux/rmap.h>
 #include <linux/pgalloc.h>
@@ -377,16 +378,9 @@ static void dax_folio_make_shared(struct folio *folio)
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
+static DEFINE_SPINLOCK(dax_folio_state_lock);
+
+static int __dax_folio_reset_order(struct folio *folio)
 {
 	struct dev_pagemap *pgmap = page_pgmap(&folio->page);
 	int order = folio_order(folio);
@@ -428,9 +422,29 @@ int dax_folio_reset_order(struct folio *folio)
 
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
+	int order;
+
+	spin_lock_irqsave(&dax_folio_state_lock, flags);
+	order = __dax_folio_reset_order(folio);
+	spin_unlock_irqrestore(&dax_folio_state_lock, flags);
+	return order;
+}
 EXPORT_SYMBOL_GPL(dax_folio_reset_order);
 
-static inline unsigned long dax_folio_put(struct folio *folio)
+static unsigned long __dax_folio_put(struct folio *folio)
 {
 	unsigned long ref;
 	int order, i;
@@ -443,7 +457,7 @@ static inline unsigned long dax_folio_put(struct folio *folio)
 	if (ref)
 		return ref;
 
-	order = dax_folio_reset_order(folio);
+	order = __dax_folio_reset_order(folio);
 
 	/* Debug check: verify refcounts are zero for all sub-folios */
 	for (i = 0; i < (1UL << order); i++) {
@@ -455,6 +469,16 @@ static inline unsigned long dax_folio_put(struct folio *folio)
 	return ref;
 }
 
+static inline unsigned long dax_folio_put(struct folio *folio)
+{
+	unsigned long flags, ref;
+
+	spin_lock_irqsave(&dax_folio_state_lock, flags);
+	ref = __dax_folio_put(folio);
+	spin_unlock_irqrestore(&dax_folio_state_lock, flags);
+	return ref;
+}
+
 static void dax_folio_init(void *entry)
 {
 	struct folio *folio = dax_to_folio(entry);
@@ -953,12 +977,6 @@ static int wait_page_idle(struct page *page,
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
@@ -995,24 +1013,149 @@ int dax_break_layout(struct inode *inode, loff_t start, loff_t end,
 }
 EXPORT_SYMBOL_GPL(dax_break_layout);
 
+static bool dax_pgmap_contains_pfn(struct dev_pagemap *pgmap,
+				   unsigned long pfn)
+{
+	int i, nr_range = READ_ONCE(pgmap->nr_range);
+
+	for (i = 0; i < nr_range; i++) {
+		if (pfn >= PHYS_PFN(pgmap->ranges[i].start) &&
+		    pfn <= PHYS_PFN(pgmap->ranges[i].end))
+			return true;
+	}
+	return false;
+}
+
+/*
+ * Remove all DAX entries from @mapping, waiting for pinned pages to become
+ * idle.
+ *
+ * A backing DAX device may have been torn down before the inode is evicted,
+ * in which case its vmemmap is gone and the pages must not be dereferenced.
+ * Take a live dev_pagemap reference before looking at a folio: that keeps
+ * the vmemmap alive, and entries whose pagemap is already dead, dying, or
+ * does not belong to this mapping are removed without touching the page.
+ */
 void dax_break_layout_final(struct inode *inode)
 {
-	struct page *page;
+	struct address_space *mapping = inode->i_mapping;
+	pgoff_t index = 0;
 
-	if (!dax_mapping(inode->i_mapping))
+	if (!dax_mapping(mapping))
 		return;
 
-	do {
-		page = dax_layout_busy_page_range(inode->i_mapping, 0,
-						LLONG_MAX);
-		if (!page)
-			break;
+	unmap_mapping_pages(mapping, 0, 0, 0);
 
-		wait_page_idle_uninterruptible(page, inode);
-	} while (true);
+	for (;;) {
+		XA_STATE(xas, &mapping->i_pages, index);
+		struct page *busy_page = NULL;
+		struct dev_pagemap *busy_pgmap = NULL;
+		struct dev_pagemap *cached_pgmap = NULL;
+		pgoff_t busy_index = 0;
+		unsigned int scanned = 0;
+		void *entry;
 
-	if (!page)
-		dax_delete_mapping_range(inode->i_mapping, 0, LLONG_MAX);
+		xas_lock_irq(&xas);
+		xas_for_each(&xas, entry, ULONG_MAX) {
+			unsigned int order;
+			unsigned long pfn, flags;
+
+			if (WARN_ON_ONCE(!xa_is_value(entry)))
+				continue;
+			entry = wait_entry_unlocked_exclusive(&xas, entry);
+			if (!entry)
+				continue;
+			order = dax_entry_order(entry);
+
+			if (!dax_is_zero_entry(entry) &&
+			    !dax_is_empty_entry(entry)) {
+				pfn = dax_to_pfn(entry);
+				if (!cached_pgmap ||
+				    !dax_pgmap_contains_pfn(cached_pgmap, pfn)) {
+					if (cached_pgmap) {
+						put_dev_pagemap(cached_pgmap);
+						cached_pgmap = NULL;
+					}
+					cached_pgmap = get_dev_pagemap(pfn);
+					if (cached_pgmap &&
+					    (READ_ONCE(cached_pgmap->type) !=
+							MEMORY_DEVICE_FS_DAX ||
+					     !dax_pgmap_contains_pfn(cached_pgmap,
+								     pfn))) {
+						put_dev_pagemap(cached_pgmap);
+						cached_pgmap = NULL;
+					}
+				}
+				if (cached_pgmap) {
+					struct folio *folio;
+
+					spin_lock_irqsave(&dax_folio_state_lock,
+							  flags);
+					folio = dax_to_folio(entry);
+					if (page_pgmap(&folio->page) ==
+							cached_pgmap &&
+					    (folio->mapping == mapping ||
+					     dax_folio_is_shared(folio))) {
+						if (folio_ref_count(folio) -
+						    folio_mapcount(folio)) {
+							busy_page = &folio->page;
+							busy_pgmap = cached_pgmap;
+							cached_pgmap = NULL;
+							busy_index = xas.xa_index;
+						} else {
+							__dax_folio_put(folio);
+						}
+					}
+					spin_unlock_irqrestore(
+						&dax_folio_state_lock, flags);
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
+				 * touching the page.
+				 */
+			}
+
+			xas_store(&xas, NULL);
+			mapping->nrpages -= 1UL << order;
+			put_unlocked_entry(&xas, entry, WAKE_ALL);
+
+			if (++scanned % XA_CHECK_SCHED)
+				continue;
+			if (cached_pgmap) {
+				put_dev_pagemap(cached_pgmap);
+				cached_pgmap = NULL;
+			}
+			xas_pause(&xas);
+			xas_unlock_irq(&xas);
+			cond_resched();
+			xas_lock_irq(&xas);
+		}
+		if (cached_pgmap)
+			put_dev_pagemap(cached_pgmap);
+		xas_unlock_irq(&xas);
+
+		if (!busy_page)
+			break;
+
+		/*
+		 * Do not hold dax_srcu while waiting: kill_dax() synchronizes the
+		 * global SRCU and must not block on a pinned page.  The pagemap
+		 * reference keeps the vmemmap mapped while we sleep; the periodic
+		 * timeout lets us notice when get_dev_pagemap() starts failing.
+		 */
+		wait_var_event_timeout(busy_page,
+				       dax_page_is_idle(busy_page), HZ / 10);
+		put_dev_pagemap(busy_pgmap);
+		index = busy_index;
+	}
 }
 EXPORT_SYMBOL_GPL(dax_break_layout_final);
 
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
-- 
2.50.1 (Apple Git-155)

