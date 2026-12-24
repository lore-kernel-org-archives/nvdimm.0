Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095542;
	b=XbbdsvIvf6rrKNv9nAOXOmapSI6TLwPlOG3ZXHDoaWzGAgus+jNXalDjILV07XUgR8tj
	 vYwqathRRtLWkRpWOXGnWY+GRF4IFNmrVkVtdMS5zefwsI3mYNOkhNHjWgjS60O5Z1YYH
	 SuGOX9mHbAdmzQt8tyCsBD9+qkbS7ppLgJUc53peRygfcrEBFzBEKGr5ExQV8ZFjJ6cJd
	 Lw/EmbMmMT80KeVTJZvoTE2PWRyOLldEq9TQE1rLPherAK2iRTeuynZjODZOq0ibBXtCH
	 kTdnTgMpBrutxHgDVX0af5hnKjJSNgusPO9229JjyTGnjFAb1yCrCB5lp2Bix7z3TwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Nfg7IwbQu/RKQK+6TYD7KG4EcCU+kG43tivrvvLVV8=;
	b=iN4RBuOZ1SEU8s3DcQ83UK90536oAfELEyjARjXgwbVJHFG9f9gKuf9jb1vi7T85yEW6
	 gu9OcVRcClQ3bD/H1+nw2TMxiVMkNNOnV7n5tKoQEBs3aBHdjfCyfGdXbfIEJDlEqUD4P
	 IrVenYf3dSNQYX2zzW0sG7s5koa919wwEUz/jy/+uYqiTZBlyRgDmmb32gPXDTwpBrsJY
	 Pjw70VNVIFPSbj/HDa2aqLsYfav+GucJpzUjfjCd4kId9LhpWD+cHQUvqK9lxoaQR0F21
	 YvOeo4xKK1MMBOEnyerAamYyitfxgtxgUgAC1k3OrCAla06TpFmeAKCVoG5iz41vswA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGju02Xc;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E96606A31A
	for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 06:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGju02Xc
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5047816eec.0
        for <nvdimm@lists.linux.dev>; Wed, 23 Dec 2026 22:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095540; x=1798700340; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Nfg7IwbQu/RKQK+6TYD7KG4EcCU+kG43tivrvvLVV8=;
        b=MGju02XcYFAYMDLKOrNmfvLQOGDWOZKdbdFwqm7FcV7eCb1s+geWn0kcB604Ha+nEM
         cYOi1nh3BF72+veghstB3rs7E15ox5vq1h6dEWxHDAPDT5fhk6uZcstuU7LS0LdAehRe
         mrhcub/it/pBWGQDkOMdyrftNVFjVKlh77ZKdNX/cC4p9nQ3DroRvOIjn5nOOCMzKR14
         AtxxpQbJbu6Jk8sazbs/OhjcRV53GC8Xnbf4ONldBpH2KnJT2IzrNahJuOM7CVFCBpvA
         SQ9S+yof3FfypbCKLhxa7z/ufJR5iJjfAuYx0bbfmA80DXpDNxbhyY7SQpNaoB5uYmVL
         d2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095540; x=1798700340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Nfg7IwbQu/RKQK+6TYD7KG4EcCU+kG43tivrvvLVV8=;
        b=C9Uq+TcTloDBMnYxo9bXPy0cUVnG5h1ezSRRHIfwZGZl5lrSFzuuk5VZInEagtTTMd
         I7DDYAnZvANLYyRNulB1Jx2kXsjG4NZDd8ANUIPc5Z9GaKp+JmTbUGZRf4KAsF5yib95
         bhqKiW2z9ARhYNhJb68KFMvmZB5Gc8WIaNHvdMdBR1EDqRN8Hk4N686rVNGRQGvQclfC
         ARvHK5k5UdpLix2ZiDBcKKNCV4NybMZYiwhS1ULEy/we9+yz2JbZfU+OAQPLXfxBmzw1
         w/prNqREZKLljsCjk96wDfQqqjmd5plevaX674RRTbl0tV3ONARNEacn9ap9Qvbz7n98
         Pu0g==
X-Forwarded-Encrypted: i=1; AL+hErGtwVLxRR3oBzLuKsuc0LFyusWq9LZx/1CjlLc9kKTSBk4FpCfE37P89Om22u/sidzLUY+Lwfg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEBZxnxnbZt35SN5s72ar7quXteOXBBTRH8fKdK2cMS/0SaKMgs
	XJD/TAw3uySS6h7XKod8H9Fvu0jIcXRE/ByJ7eCRZ/fLYWjBeD7pRk7t
X-Gm-Gg: AZFdTZer6SgR7Gukf4nqblyGqbOhmFyWWA/guXGCzJdXulCcP+nADlkN98uOfU/usPO
	abgOd5Yref8jAq0lxfXcefwmpaJYANXsb0P9LnCvMc8ow4x1he395hcbtOOB/Z5jy7Zus+RTGmc
	yPzQIy1nvsAgEHFy9uzFrQTt/F5hFFF13OvmMtcV1tCHq2PYf4S2TwjNZJsCewoH/x4e4R98BZr
	3tjL1yxRdy/kutcX8KbL93cXD7iVqi5Pc1NgxZ9oJmaJTF7Q9L55zbba9sSpIPa0m4+Ld2UcxyX
	RKGhVIiEvOc1lySbHXJDDvbo2wxtIfKghLK6XvRZCCJ2AZqsEk5CWuPZ2g0XR6TPF+OrFBpdZbe
	iQNrpm7KzlXCW1E+o05ZIPV+V7gJ5oZGMv/AA7cph22rzpvhD+/bzdh+bpG0hVeC34LHTdVhDsa
	R29BKKa3w6Ifq7MzLwXx38GpL+TK7o4sTIS4sydwpMDTq1D2c26I9hSLkaSQhjttV237uFC66k7
	+7glPlAiQXkTwNV95Hho+BRMWBFMWIhEalwMprfAfhiiee6aTidL6zkL8RTI0YRfwvaQ4tlifhC
	pe0wuVgwWGqF1zxOp+sdeTJ/mkhw0Kfy1Nvck3ZZnF8SxundBeNgdorqnM6sWLNYpdIuUNVkW0F
	jqyXk0tDaCgKbUTk=
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr7152801eec.16.1798095539318;
        Wed, 23 Dec 2026 22:58:59 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm2790791eec.2.2026.12.23.22.58.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 22:58:58 -0800 (PST)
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
Subject: [PATCH v7] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 14:58:53 +0800
Message-ID: <20261224065853.58968-1-zhuruofan.zrf@alibaba-inc.com>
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

When an fsdev DAX device is unbound, kill_dax() notifies the FUSE holder
with MF_MEM_PRE_REMOVE, and devres then tears down the dev_pagemap and
frees the vmemmap pages backing the device.  DAX entries left in an
extent-map inode's address_space are invalidated later from
fuse_evict_inode() via dax_break_layout_final(), which walks them with
dax_to_folio()/pfn_to_page() and faults on the released vmemmap.

Add a FUSE extent-map specific dax_break_layout_final_fsdev() that takes
a live dev_pagemap reference before dereferencing each DAX entry's folio.
All acquired pagemap references are retained in a growable per-eviction
cache (inline array for common <=4-device inodes, grown with GFP_KERNEL
outside xas_lock_irq() for larger multi-device extent maps, latching
growth failure under OOM to a single overflow slot) across busy waits
until the entire inode scan completes.  Cache both the last matched
pagemap range for O(1) consecutive lookups and rejected/dead ranges so
eviction of stale or rebound mappings stays O(N), and batch all
put_dev_pagemap() calls strictly outside xas_lock_irq().  Tag fsdev_dax
pagemaps with PGMAP_FSDEV_DAX published via smp_store_release() only
after devm_memremap_pages() and the probe-time folio cleanup have
initialized all ranges and struct pages, and register cleanup before
devm_memremap_pages() so devres LIFO clears the flag only after
memunmap_pages() has drained pgmap->ref and unmapped the ranges.
dax_break_layout_final_fsdev() acquires PGMAP_FSDEV_DAX, verifies
MEMORY_DEVICE_FS_DAX and valid non-altmap range bounds, and skips
entries whose pagemap is dead, still probing, belongs to another driver
after rebind, or whose folio belongs to another owner.

Remove the devres unbind registration of fsdev_clear_folio_state() from
drivers/dax/fsdev.c.  Because devres unwinds in LIFO order, running
dax_folio_reset_order() on unbind executed before memunmap_pages()
killed and drained pgmap->ref, racing with eviction and pinned folios
(clearing compound tail state while eviction waited on a pinned head, or
clearing folio->mapping before eviction checked ownership).  Leaving
folio teardown to memunmap_pages() preserves folio metadata until all
live pgmap references and pinned folios drain, after which
memunmap_pages() poisons and frees the vmemmap and subsequent drivers
reinitialize struct pages on probe.  Keep the probe-time sweep before
publication, skipping already-clean folios, honoring altmap offsets, and
calling cond_resched() periodically to avoid softlockups on large DAX
devices.

Serialize fsdev_dax folio state updates between dax_associate_entry(),
dax_disassociate_entry(), and dax_break_layout_final_fsdev() using
cacheline-aligned striped spinlocks hashed by pfn >> PMD_ORDER so
compound PMD heads and tails serialize on the same lock, acquiring the
lock before resolving dax_to_folio(entry) so head/tail transitions cannot
tear.  Gate locking in dax_associate_entry() and dax_disassociate_entry()
on a per-mapping AS_FSDEV_DAX flag (set for FUSE extmap-DAX inodes and
automatically in dax_insert_entry() whenever a dax_device is marked
DAXDEV_FSDEV by fsdev_dax), so XFS, ext4, EROFS, and virtiofs never
acquire dax_folio_state_locks even when fsdev_dax devices are bound.
Use plain spin_lock() with lockdep_assert_held(&mapping->i_pages.xa_lock)
for PREEMPT_RT compatibility.  Annotate the concurrent FUSE dax_error
accesses with READ_ONCE() and WRITE_ONCE().

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---

Changes since v6:
- Switch fuse_evict_inode() from FUSE_IS_EXTMAP_DAX() to IS_DAX(inode) &&
  !FUSE_IS_VDAX(inode) (same semantics, builds cleanly across both
  v7.4-rc7 and trees without FUSE_IS_EXTMAP_DAX()).
- Replace lockdep_assert_irqs_disabled() with
  lockdep_assert_held(&mapping->i_pages.xa_lock) for PREEMPT_RT safety.
- Replace the global dax_fsdev_active static key with a per-mapping
  AS_FSDEV_DAX flag (set in FUSE extmap-DAX inode init and automatically
  in dax_insert_entry() via DAXDEV_FSDEV) so XFS, ext4, EROFS, and
  virtiofs never touch dax_folio_state_locks even when fsdev_dax devices
  are probed on the system.
- Cache rejected pagemap ranges (and dead subsections) in a 4-entry ring
  and batch deferred put_dev_pagemap() calls outside xas_lock_irq() at
  batch-full/XA_CHECK_SCHED/locked-entry wait/exit so stale or rebound
  mappings stay O(N) without per-entry xas_pause() root re-walks.
- Add an O(1) last-hit range shortcut and per-entry cached [start, end]
  bounds to dax_pgmap_cache_find(), and latch grow_failed under OOM so
  dax_pgmap_cache_add() does not retry GFP_KERNEL allocation repeatedly.

Changes since v5:
- Remove the devres unbind sweep (fsdev_clear_folio_state_action) so unbind
  no longer resets folio->mapping or compound tail state before
  memunmap_pages() drains live pgmap references and pinned folios.
- Keep fsdev_clear_folio_state() only at probe time (before publishing
  PGMAP_FSDEV_DAX), skip already-clean folios, honor altmap offsets, and
  yield periodically with cond_resched(); drop locking from
  dax_folio_reset_order() and avoid transiently clearing head->pgmap.
- Replace unpadded per-4KiB dax_folio_state_locks[1024] + spin_lock_irqsave()
  with cacheline-aligned striped locks hashed by pfn >> PMD_ORDER, using
  plain spin_lock() under xas_lock_irq() and resolving dax_to_folio()
  strictly inside the lock.
- Publish PGMAP_FSDEV_DAX with smp_store_release()/smp_load_acquire(),
  dropping the mm/memremap.c hunk.
- Hoist the growable pagemap cache outside the retry loop in
  dax_break_layout_final_fsdev() so multi-device pinned inodes never drop
  live pgmap references mid-eviction, and defer all put_dev_pagemap() calls
  outside xas_lock_irq().
 drivers/dax/fsdev.c      |  72 ++++--
 drivers/dax/super.c      |  17 ++
 fs/dax.c                 | 516 ++++++++++++++++++++++++++++++++++++++-
 fs/fuse/backing.c        |   2 +-
 fs/fuse/ext_map.c        |   2 +-
 fs/fuse/inode.c          |   9 +-
 include/linux/dax.h      |  16 ++
 include/linux/memremap.h |   2 +
 include/linux/pagemap.h  |  11 +
 9 files changed, 627 insertions(+), 20 deletions(-)

diff --git a/drivers/dax/fsdev.c b/drivers/dax/fsdev.c
index 910665c..ad0dee5 100644
--- a/drivers/dax/fsdev.c
+++ b/drivers/dax/fsdev.c
@@ -10,6 +10,7 @@
 #include <linux/uio.h>
 #include <linux/fs.h>
 #include <linux/mm.h>
+#include <linux/sched.h>
 #include "dax-private.h"
 #include "bus.h"
 
@@ -142,6 +143,18 @@ static void fsdev_clear_pgmap_ops(void *data)
 	pgmap->owner = NULL;
 }
 
+static void fsdev_clear_pgmap_flags(void *data)
+{
+	struct dev_pagemap *pgmap = data;
+
+	WRITE_ONCE(pgmap->flags, pgmap->flags & ~PGMAP_FSDEV_DAX);
+}
+
+static void fsdev_clear_dax_fsdev(void *data)
+{
+	set_dax_fsdev(data, false);
+}
+
 /*
  * Page map operations for FS-DAX mode
  * Similar to fsdax_pagemap_ops in drivers/nvdimm/pmem.c
@@ -191,27 +204,36 @@ static const struct dev_pagemap_ops fsdev_pagemap_ops = {
  * At probe time, no filesystem should be mounted yet, so all mappings
  * are stale and must be cleared along with compound state.
  */
-static void fsdev_clear_folio_state(struct dev_dax *dev_dax)
+static void fsdev_clear_folio_state(struct dev_dax *dev_dax,
+				    struct dev_pagemap *pgmap)
 {
+	struct vmem_altmap *altmap = pgmap_altmap(pgmap);
+	unsigned int scanned = 0;
+
 	for (int i = 0; i < dev_dax->nr_range; i++) {
 		struct range *range = &dev_dax->ranges[i].range;
 		unsigned long pfn = PHYS_PFN(range->start);
 		unsigned long end_pfn = PHYS_PFN(range->end) + 1;
 
+		if (!i && altmap)
+			pfn = max(pfn, PHYS_PFN(pgmap->range.start) +
+				       vmem_altmap_offset(altmap));
+
 		while (pfn < end_pfn) {
 			struct folio *folio = pfn_folio(pfn);
-			int order = dax_folio_reset_order(folio);
+			int order = 0;
+
+			if (folio_order(folio) || folio->mapping ||
+			    folio->share)
+				order = dax_folio_reset_order(folio);
 
 			pfn += 1UL << order;
+			if (!(++scanned & 255))
+				cond_resched();
 		}
 	}
 }
 
-static void fsdev_clear_folio_state_action(void *data)
-{
-	fsdev_clear_folio_state(data);
-}
-
 static int fsdev_open(struct inode *inode, struct file *filp)
 {
 	struct dax_device *dax_dev = inode_dax(inode);
@@ -340,6 +362,21 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 	pgmap->ops = &fsdev_pagemap_ops;
 	pgmap->owner = dev_dax;
 
+	/*
+	 * Mark dax_dev as fsdev-backed and register flag cleanups before
+	 * devm_memremap_pages() so devres LIFO clears PGMAP_FSDEV_DAX and
+	 * DAXDEV_FSDEV only after memunmap_pages() has killed and drained
+	 * pgmap->ref and unmapped the ranges.
+	 */
+	set_dax_fsdev(dax_dev, true);
+	rc = devm_add_action_or_reset(dev, fsdev_clear_dax_fsdev, dax_dev);
+	if (rc)
+		return rc;
+
+	rc = devm_add_action_or_reset(dev, fsdev_clear_pgmap_flags, pgmap);
+	if (rc)
+		return rc;
+
 	addr = devm_memremap_pages(dev, pgmap);
 	if (IS_ERR(addr))
 		return PTR_ERR(addr);
@@ -351,15 +388,20 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 
 	/*
 	 * Clear any stale compound folio state left over from a previous
-	 * driver (e.g., device_dax with vmemmap_shift). Also register this
-	 * as a devm action so folio state is cleared on unbind, ensuring
-	 * clean pages for subsequent drivers (e.g., kmem for system-ram).
+	 * driver (e.g., device_dax with vmemmap_shift).  This runs only at
+	 * probe before publishing PGMAP_FSDEV_DAX or exposing the device;
+	 * running it on unbind before memunmap_pages() would race with
+	 * eviction waiting on pinned folios, whereas memunmap_pages() already
+	 * poisons and unmaps the vmemmap after all pgmap refs drain.
 	 */
-	fsdev_clear_folio_state(dev_dax);
-	rc = devm_add_action_or_reset(dev, fsdev_clear_folio_state_action,
-				      dev_dax);
-	if (rc)
-		return rc;
+	fsdev_clear_folio_state(dev_dax, pgmap);
+
+	/*
+	 * Publish PGMAP_FSDEV_DAX after memremap_pages() and the probe sweep
+	 * have finished initializing all ranges and struct pages.  Pairs with
+	 * smp_load_acquire() in dax_evict_fsdev_entry().
+	 */
+	smp_store_release(&pgmap->flags, pgmap->flags | PGMAP_FSDEV_DAX);
 
 	/* Detect whether the data is at a non-zero offset into the memory */
 	if (pgmap->range.start != dev_dax->ranges[0].range.start) {
diff --git a/drivers/dax/super.c b/drivers/dax/super.c
index c35a7a2..8063fae 100644
--- a/drivers/dax/super.c
+++ b/drivers/dax/super.c
@@ -232,6 +232,8 @@ enum dax_device_flags {
 	DAXDEV_NOCACHE,
 	/* handle CPU fetch exceptions during reads */
 	DAXDEV_NOMC,
+	/* device is bound to the fsdev_dax driver */
+	DAXDEV_FSDEV,
 };
 
 /**
@@ -422,6 +424,21 @@ void set_dax_nomc(struct dax_device *dax_dev)
 }
 EXPORT_SYMBOL_GPL(set_dax_nomc);
 
+void set_dax_fsdev(struct dax_device *dax_dev, bool fsdev)
+{
+	if (fsdev)
+		set_bit(DAXDEV_FSDEV, &dax_dev->flags);
+	else
+		clear_bit(DAXDEV_FSDEV, &dax_dev->flags);
+}
+EXPORT_SYMBOL_GPL(set_dax_fsdev);
+
+bool dax_is_fsdev(struct dax_device *dax_dev)
+{
+	return dax_dev && test_bit(DAXDEV_FSDEV, &dax_dev->flags);
+}
+EXPORT_SYMBOL_GPL(dax_is_fsdev);
+
 /**
  * dax_set_ops - set the dax_operations for a dax_device
  * @dax_dev: the dax_device to configure
diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..0876bf1 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -7,16 +7,22 @@
  */
 
 #include <linux/atomic.h>
+#include <linux/bits.h>
 #include <linux/blkdev.h>
 #include <linux/buffer_head.h>
+#include <linux/cache.h>
 #include <linux/dax.h>
 #include <linux/fs.h>
+#include <linux/hash.h>
 #include <linux/highmem.h>
 #include <linux/memcontrol.h>
+#include <linux/memremap.h>
 #include <linux/mm.h>
 #include <linux/mutex.h>
+#include <linux/overflow.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
+#include <linux/slab.h>
 #include <linux/uio.h>
 #include <linux/vmstat.h>
 #include <linux/sizes.h>
@@ -377,6 +383,31 @@ static void dax_folio_make_shared(struct folio *folio)
 	folio->share = 1;
 }
 
+#define DAX_FOLIO_LOCK_BITS	8
+#define DAX_FOLIO_LOCKS		BIT(DAX_FOLIO_LOCK_BITS)
+
+struct dax_folio_lock {
+	spinlock_t lock;	/* serializes fsdev_dax folio state updates */
+} ____cacheline_aligned_in_smp;
+
+static struct dax_folio_lock dax_folio_state_locks[DAX_FOLIO_LOCKS];
+
+static int __init init_dax_folio_locks(void)
+{
+	int i;
+
+	for (i = 0; i < DAX_FOLIO_LOCKS; i++)
+		spin_lock_init(&dax_folio_state_locks[i].lock);
+	return 0;
+}
+fs_initcall(init_dax_folio_locks);
+
+static spinlock_t *dax_folio_lock_for_pfn(unsigned long pfn)
+{
+	return &dax_folio_state_locks[hash_long(pfn >> PMD_ORDER,
+						DAX_FOLIO_LOCK_BITS)].lock;
+}
+
 /**
  * dax_folio_reset_order - Reset a compound DAX folio to order-0 pages
  * @folio: The folio to reset
@@ -414,8 +445,9 @@ int dax_folio_reset_order(struct folio *folio)
 	}
 
 	folio_reset_order(folio);
+	ClearPageHead(&folio->page);
 
-	for (int i = 0; i < (1UL << order); i++) {
+	for (int i = 1; i < (1UL << order); i++) {
 		struct page *page = folio_page(folio, i);
 		struct folio *f = (struct folio *)page;
 
@@ -478,11 +510,18 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
 				unsigned long address, bool shared)
 {
 	unsigned long size = dax_entry_size(entry), index;
+	spinlock_t *lock = NULL;
 	struct folio *folio;
 
 	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
 		return;
 
+	if (unlikely(mapping_fsdev_dax(mapping))) {
+		lockdep_assert_held(&mapping->i_pages.xa_lock);
+		lock = dax_folio_lock_for_pfn(dax_to_pfn(entry));
+		spin_lock(lock);
+	}
+
 	folio = dax_to_folio(entry);
 	index = linear_page_index(vma, address & ~(size - 1));
 	if (shared && (folio->mapping || dax_folio_is_shared(folio))) {
@@ -499,18 +538,31 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
 		folio->mapping = mapping;
 		folio->index = index;
 	}
+
+	if (lock)
+		spin_unlock(lock);
 }
 
 static void dax_disassociate_entry(void *entry, struct address_space *mapping,
 				bool trunc)
 {
+	spinlock_t *lock = NULL;
 	struct folio *folio;
 
 	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
 		return;
 
+	if (unlikely(mapping_fsdev_dax(mapping))) {
+		lockdep_assert_held(&mapping->i_pages.xa_lock);
+		lock = dax_folio_lock_for_pfn(dax_to_pfn(entry));
+		spin_lock(lock);
+	}
+
 	folio = dax_to_folio(entry);
 	dax_folio_put(folio);
+
+	if (lock)
+		spin_unlock(lock);
 }
 
 static struct page *dax_busy_page(void *entry)
@@ -1016,6 +1068,463 @@ void dax_break_layout_final(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(dax_break_layout_final);
 
+#define DAX_PGMAP_CACHE_INLINE	4
+#define DAX_PGMAP_REJ_RANGES	4
+#define DAX_PGMAP_PUT_BATCH	8
+
+struct dax_pfn_range {
+	unsigned long start;
+	unsigned long end;
+};
+
+struct dax_pgmap_entry {
+	struct dev_pagemap *pgmap;
+	unsigned long start;
+	unsigned long end;
+};
+
+struct dax_pgmap_cache {
+	struct dax_pgmap_entry inline_entries[DAX_PGMAP_CACHE_INLINE];
+	struct dax_pgmap_entry *entries;
+	struct dax_pgmap_entry overflow;
+	struct dax_pgmap_entry last;
+	struct dax_pfn_range rejected[DAX_PGMAP_REJ_RANGES];
+	unsigned int nr_rejected;
+	unsigned int rej_next;
+	unsigned int nr;
+	unsigned int cap;
+	bool grow_failed;
+};
+
+struct dax_pgmap_put_batch {
+	struct dev_pagemap *entries[DAX_PGMAP_PUT_BATCH];
+	unsigned int nr;
+};
+
+static void dax_pgmap_put_batch_drain(struct dax_pgmap_put_batch *batch)
+{
+	unsigned int i;
+
+	for (i = 0; i < batch->nr; i++)
+		put_dev_pagemap(batch->entries[i]);
+	batch->nr = 0;
+}
+
+static void dax_pgmap_cache_init(struct dax_pgmap_cache *cache)
+{
+	cache->entries = cache->inline_entries;
+	cache->overflow.pgmap = NULL;
+	cache->last.pgmap = NULL;
+	cache->nr_rejected = 0;
+	cache->rej_next = 0;
+	cache->nr = 0;
+	cache->cap = DAX_PGMAP_CACHE_INLINE;
+	cache->grow_failed = false;
+}
+
+static void dax_pgmap_cache_release(struct dax_pgmap_cache *cache)
+{
+	unsigned int i;
+
+	if (cache->overflow.pgmap) {
+		put_dev_pagemap(cache->overflow.pgmap);
+		cache->overflow.pgmap = NULL;
+	}
+	for (i = 0; i < cache->nr; i++)
+		put_dev_pagemap(cache->entries[i].pgmap);
+	if (cache->entries != cache->inline_entries)
+		kfree(cache->entries);
+	cache->entries = cache->inline_entries;
+	cache->last.pgmap = NULL;
+	cache->nr = 0;
+	cache->cap = DAX_PGMAP_CACHE_INLINE;
+}
+
+static bool dax_pgmap_pfn_range(struct dev_pagemap *pgmap, unsigned long pfn,
+				unsigned long *start_pfn,
+				unsigned long *end_pfn)
+{
+	struct vmem_altmap *altmap = pgmap_altmap(pgmap);
+	int i;
+
+	for (i = 0; i < pgmap->nr_range; i++) {
+		unsigned long start = PHYS_PFN(pgmap->ranges[i].start);
+		unsigned long end = PHYS_PFN(pgmap->ranges[i].end);
+
+		if (pfn < start || pfn > end)
+			continue;
+		if (!i && altmap) {
+			unsigned long first = start + vmem_altmap_offset(altmap);
+
+			if (pfn < first)
+				return false;
+			start = first;
+		}
+		*start_pfn = start;
+		*end_pfn = end;
+		return true;
+	}
+	return false;
+}
+
+static bool dax_pgmap_rejected_range(struct dev_pagemap *pgmap,
+				     unsigned long pfn, bool is_fsdev,
+				     unsigned long *start_pfn,
+				     unsigned long *end_pfn)
+{
+	int i, nr_range = READ_ONCE(pgmap->nr_range);
+
+	if (is_fsdev) {
+		struct vmem_altmap *altmap = pgmap_altmap(pgmap);
+		unsigned long start = PHYS_PFN(pgmap->range.start);
+
+		if (!nr_range || !altmap)
+			return false;
+		if (pfn >= start && pfn < start + vmem_altmap_offset(altmap)) {
+			*start_pfn = start;
+			*end_pfn = start + vmem_altmap_offset(altmap) - 1;
+			return true;
+		}
+		return false;
+	}
+
+	for (i = 0; i < nr_range; i++) {
+		unsigned long start = PHYS_PFN(pgmap->ranges[i].start);
+		unsigned long end = PHYS_PFN(pgmap->ranges[i].end);
+
+		if (pfn >= start && pfn <= end) {
+			*start_pfn = start;
+			*end_pfn = end;
+			return true;
+		}
+	}
+	return false;
+}
+
+static void dax_pgmap_cache_add_rejected(struct dax_pgmap_cache *cache,
+					 unsigned long start,
+					 unsigned long end)
+{
+	unsigned int slot;
+
+	if (cache->nr_rejected < DAX_PGMAP_REJ_RANGES)
+		slot = cache->nr_rejected++;
+	else
+		slot = cache->rej_next++ & (DAX_PGMAP_REJ_RANGES - 1);
+
+	cache->rejected[slot].start = start;
+	cache->rejected[slot].end = end;
+}
+
+static bool dax_pgmap_cache_is_rejected(const struct dax_pgmap_cache *cache,
+					unsigned long pfn)
+{
+	unsigned int i;
+
+	for (i = 0; i < cache->nr_rejected; i++) {
+		if (pfn >= cache->rejected[i].start &&
+		    pfn <= cache->rejected[i].end)
+			return true;
+	}
+	return false;
+}
+
+static int dax_pgmap_cache_grow(struct dax_pgmap_cache *cache)
+{
+	struct dax_pgmap_entry *entries;
+	unsigned int new_cap;
+
+	if (cache->nr < cache->cap)
+		return 0;
+
+	if (check_mul_overflow(cache->cap, 2U, &new_cap))
+		return -ENOMEM;
+
+	if (cache->entries == cache->inline_entries) {
+		entries = kmalloc_array(new_cap, sizeof(*entries), GFP_KERNEL);
+		if (!entries)
+			return -ENOMEM;
+		memcpy(entries, cache->inline_entries,
+		       cache->nr * sizeof(*entries));
+	} else {
+		entries = krealloc_array(cache->entries, new_cap,
+					 sizeof(*entries), GFP_KERNEL);
+		if (!entries)
+			return -ENOMEM;
+	}
+
+	cache->entries = entries;
+	cache->cap = new_cap;
+	return 0;
+}
+
+static void dax_pgmap_cache_add(struct dax_pgmap_cache *cache,
+				const struct dax_pgmap_entry *entry)
+{
+	if (!cache->grow_failed && !dax_pgmap_cache_grow(cache)) {
+		cache->entries[cache->nr++] = *entry;
+		cache->last = *entry;
+		return;
+	}
+
+	/*
+	 * Under OOM with >DAX_PGMAP_CACHE_INLINE distinct fsdev_dax devices,
+	 * stop retrying allocation and keep @entry in the single overflow slot
+	 * so the current entry (and any busy wait on it) retains its pagemap
+	 * reference cleanly.
+	 */
+	cache->grow_failed = true;
+	if (cache->overflow.pgmap) {
+		if (cache->last.pgmap == cache->overflow.pgmap)
+			cache->last.pgmap = NULL;
+		put_dev_pagemap(cache->overflow.pgmap);
+	}
+	cache->overflow = *entry;
+	cache->last = *entry;
+}
+
+static struct dev_pagemap *
+dax_pgmap_cache_find(struct dax_pgmap_cache *cache, unsigned long pfn)
+{
+	unsigned long start, end;
+	unsigned int i;
+
+	if (cache->last.pgmap &&
+	    pfn >= cache->last.start && pfn <= cache->last.end)
+		return cache->last.pgmap;
+
+	if (cache->overflow.pgmap) {
+		if (pfn >= cache->overflow.start &&
+		    pfn <= cache->overflow.end) {
+			cache->last = cache->overflow;
+			return cache->overflow.pgmap;
+		}
+		if (cache->overflow.pgmap->nr_range > 1 &&
+		    dax_pgmap_pfn_range(cache->overflow.pgmap, pfn,
+					&start, &end)) {
+			cache->overflow.start = start;
+			cache->overflow.end = end;
+			cache->last = cache->overflow;
+			return cache->overflow.pgmap;
+		}
+	}
+
+	for (i = 0; i < cache->nr; i++) {
+		struct dax_pgmap_entry *e = &cache->entries[i];
+
+		if (pfn >= e->start && pfn <= e->end) {
+			cache->last = *e;
+			return e->pgmap;
+		}
+		if (e->pgmap->nr_range > 1 &&
+		    dax_pgmap_pfn_range(e->pgmap, pfn, &start, &end)) {
+			e->start = start;
+			e->end = end;
+			cache->last = *e;
+			return e->pgmap;
+		}
+	}
+
+	return NULL;
+}
+
+enum dax_fsdev_evict_status {
+	DAX_FSDEV_EVICT_DONE,
+	DAX_FSDEV_EVICT_BUSY,
+	DAX_FSDEV_EVICT_CACHE_FULL,
+};
+
+static enum dax_fsdev_evict_status
+dax_evict_fsdev_entry(struct address_space *mapping,
+		      struct dax_pgmap_cache *cache,
+		      struct dax_pgmap_put_batch *put_batch, void *entry,
+		      struct page **busy_page,
+		      struct dax_pgmap_entry *pending_entry)
+{
+	unsigned long pfn = dax_to_pfn(entry);
+	spinlock_t *lock = dax_folio_lock_for_pfn(pfn);
+	struct dev_pagemap *pgmap;
+	struct folio *folio;
+
+	pgmap = dax_pgmap_cache_find(cache, pfn);
+	if (!pgmap) {
+		unsigned long start, end;
+		bool is_fsdev;
+
+		if (dax_pgmap_cache_is_rejected(cache, pfn))
+			return DAX_FSDEV_EVICT_DONE;
+
+		pgmap = get_dev_pagemap(pfn);
+		if (!pgmap) {
+#ifdef PAGES_PER_SUBSECTION
+			start = SUBSECTION_ALIGN_DOWN(pfn);
+			dax_pgmap_cache_add_rejected(cache, start,
+						     start +
+						     PAGES_PER_SUBSECTION - 1);
+#endif
+			return DAX_FSDEV_EVICT_DONE;
+		}
+		/*
+		 * Acquire PGMAP_FSDEV_DAX published with smp_store_release()
+		 * in fsdev_dax_probe() after memremap_pages() and probe-time
+		 * folio reset have initialized all ranges and struct pages.
+		 * Defer put_dev_pagemap() until after xas_unlock_irq().
+		 */
+		is_fsdev = (smp_load_acquire(&pgmap->flags) & PGMAP_FSDEV_DAX) &&
+			   READ_ONCE(pgmap->type) == MEMORY_DEVICE_FS_DAX;
+		if (!is_fsdev || !dax_pgmap_pfn_range(pgmap, pfn, &start, &end)) {
+			if (dax_pgmap_rejected_range(pgmap, pfn, is_fsdev,
+						     &start, &end))
+				dax_pgmap_cache_add_rejected(cache, start, end);
+			put_batch->entries[put_batch->nr++] = pgmap;
+			return DAX_FSDEV_EVICT_DONE;
+		}
+		if (cache->nr == cache->cap) {
+			pending_entry->pgmap = pgmap;
+			pending_entry->start = start;
+			pending_entry->end = end;
+			return DAX_FSDEV_EVICT_CACHE_FULL;
+		}
+		cache->entries[cache->nr] = (struct dax_pgmap_entry) {
+			.pgmap = pgmap,
+			.start = start,
+			.end = end,
+		};
+		cache->last = cache->entries[cache->nr++];
+	}
+
+	/*
+	 * Serialize against concurrent fsdev_dax folio state updates on the
+	 * same PMD-aligned PFN bucket (e.g. a new owner after rebind).
+	 * Resolve folio inside the lock so head/tail transitions cannot tear.
+	 */
+	lockdep_assert_held(&mapping->i_pages.xa_lock);
+	spin_lock(lock);
+	folio = dax_to_folio(entry);
+	if (page_pgmap(&folio->page) == pgmap && folio->mapping == mapping) {
+		if (folio_ref_count(folio) - folio_mapcount(folio))
+			*busy_page = &folio->page;
+		else
+			dax_folio_put(folio);
+	}
+	spin_unlock(lock);
+
+	return *busy_page ? DAX_FSDEV_EVICT_BUSY : DAX_FSDEV_EVICT_DONE;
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
+	struct dax_pgmap_put_batch put_batch = {};
+	struct dax_pgmap_cache cache;
+	pgoff_t index = 0;
+
+	if (!dax_mapping(mapping))
+		return;
+
+	dax_pgmap_cache_init(&cache);
+	unmap_mapping_pages(mapping, 0, 0, 0);
+
+	for (;;) {
+		XA_STATE(xas, &mapping->i_pages, index);
+		struct dax_pgmap_entry pending_entry = {};
+		struct page *busy_page = NULL;
+		pgoff_t retry_index = 0;
+		unsigned int scanned = 0;
+		void *entry;
+
+		xas_lock_irq(&xas);
+		xas_for_each(&xas, entry, ULONG_MAX) {
+			unsigned int order;
+
+			if (WARN_ON_ONCE(!xa_is_value(entry)))
+				continue;
+			if (unlikely(dax_is_locked(entry) && put_batch.nr)) {
+				xas_reset(&xas);
+				xas_unlock_irq(&xas);
+				dax_pgmap_put_batch_drain(&put_batch);
+				xas_lock_irq(&xas);
+				entry = xas_load(&xas);
+				if (!entry || xa_is_internal(entry))
+					continue;
+				if (WARN_ON_ONCE(!xa_is_value(entry)))
+					continue;
+			}
+			entry = wait_entry_unlocked_exclusive(&xas, entry);
+			if (!entry || WARN_ON_ONCE(!xa_is_value(entry)))
+				continue;
+			order = dax_entry_order(entry);
+
+			if (!dax_is_zero_entry(entry) &&
+			    !dax_is_empty_entry(entry)) {
+				enum dax_fsdev_evict_status status;
+
+				status = dax_evict_fsdev_entry(mapping, &cache,
+							       &put_batch,
+							       entry,
+							       &busy_page,
+							       &pending_entry);
+				if (status != DAX_FSDEV_EVICT_DONE) {
+					retry_index = xas.xa_index;
+					put_unlocked_entry(&xas, entry,
+							   WAKE_NEXT);
+					break;
+				}
+			}
+
+			xas_store(&xas, NULL);
+			mapping->nrpages -= 1UL << order;
+			put_unlocked_entry(&xas, entry, WAKE_ALL);
+
+			scanned++;
+			if (put_batch.nr == DAX_PGMAP_PUT_BATCH ||
+			    !(scanned % XA_CHECK_SCHED)) {
+				xas_pause(&xas);
+				xas_unlock_irq(&xas);
+				if (put_batch.nr)
+					dax_pgmap_put_batch_drain(&put_batch);
+				if (!(scanned % XA_CHECK_SCHED))
+					cond_resched();
+				xas_lock_irq(&xas);
+			}
+		}
+		xas_unlock_irq(&xas);
+		if (put_batch.nr)
+			dax_pgmap_put_batch_drain(&put_batch);
+
+		if (pending_entry.pgmap) {
+			dax_pgmap_cache_add(&cache, &pending_entry);
+			index = retry_index;
+			continue;
+		}
+		if (!busy_page)
+			break;
+
+		/*
+		 * Keep all acquired pagemap references in @cache while
+		 * sleeping so memunmap_pages() cannot free vmemmap for any
+		 * page of this inode that is still GUP- or DMA-pinned.  Do not
+		 * hold dax_srcu, so kill_dax() is not blocked on the pin.
+		 */
+		wait_page_idle_uninterruptible(busy_page, inode);
+		index = retry_index;
+	}
+
+	dax_pgmap_cache_release(&cache);
+}
+EXPORT_SYMBOL_GPL(dax_break_layout_final_fsdev);
+
 /*
  * Invalidate DAX entry if it is clean.
  */
@@ -1097,6 +1606,11 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
 		void *old;
 
+		if (unlikely(!dax_is_zero_entry(new_entry) &&
+			     !mapping_fsdev_dax(mapping) &&
+			     dax_is_fsdev(iter->iomap.dax_dev)))
+			mapping_set_fsdev_dax(mapping);
+
 		dax_disassociate_entry(entry, mapping, false);
 		dax_associate_entry(new_entry, mapping, vmf->vma,
 					vmf->address, shared);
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
index b93a43a..9fb35aa 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -146,8 +146,12 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
 
-	if (IS_DAX(inode))
-		dax_break_layout_final(inode);
+	if (IS_DAX(inode)) {
+		if (FUSE_IS_VDAX(inode))
+			dax_break_layout_final(inode);
+		else
+			dax_break_layout_final_fsdev(inode);
+	}
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
@@ -481,6 +485,7 @@ static void fuse_init_inode(struct inode *inode, struct fuse_attr *attr,
 		    (attr->flags & FUSE_ATTR_DAX)) {
 			inode->i_flags |= S_DAX;
 			inode->i_data.a_ops = &fuse_dax_aops;
+			mapping_set_fsdev_dax(&inode->i_data);
 		}
 	} else if (S_ISDIR(inode->i_mode))
 		fuse_init_dir(inode);
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e..0370fc3 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -58,6 +58,8 @@ bool dax_synchronous(struct dax_device *dax_dev);
 void set_dax_nocache(struct dax_device *dax_dev);
 void set_dax_nomc(struct dax_device *dax_dev);
 void set_dax_synchronous(struct dax_device *dax_dev);
+void set_dax_fsdev(struct dax_device *dax_dev, bool fsdev);
+bool dax_is_fsdev(struct dax_device *dax_dev);
 size_t dax_recovery_write(struct dax_device *dax_dev, pgoff_t pgoff,
 		void *addr, size_t bytes, struct iov_iter *i);
 /*
@@ -109,6 +111,15 @@ static inline void set_dax_nomc(struct dax_device *dax_dev)
 static inline void set_dax_synchronous(struct dax_device *dax_dev)
 {
 }
+
+static inline void set_dax_fsdev(struct dax_device *dax_dev, bool fsdev)
+{
+}
+
+static inline bool dax_is_fsdev(struct dax_device *dax_dev)
+{
+	return false;
+}
 static inline bool daxdev_mapping_supported(const struct vm_area_desc *desc,
 					    const struct inode *inode,
 					    struct dax_device *dax_dev)
@@ -151,6 +162,7 @@ int fs_dax_get(struct dax_device *dax_dev, void *holder,
 int dax_writeback_mapping_range(struct address_space *mapping,
 		struct dax_device *dax_dev, struct writeback_control *wbc);
 int dax_folio_reset_order(struct folio *folio);
+void dax_break_layout_final_fsdev(struct inode *inode);
 
 dax_entry_t dax_lock_folio(struct folio *folio);
 void dax_unlock_folio(struct folio *folio, dax_entry_t cookie);
@@ -174,6 +186,10 @@ static inline int dax_writeback_mapping_range(struct address_space *mapping,
 	return -EOPNOTSUPP;
 }
 
+static inline void dax_break_layout_final_fsdev(struct inode *inode)
+{
+}
+
 static inline dax_entry_t dax_lock_folio(struct folio *folio)
 {
 	if (IS_DAX(folio->mapping->host))
diff --git a/include/linux/memremap.h b/include/linux/memremap.h
index e3c2ccf..f671ced 100644
--- a/include/linux/memremap.h
+++ b/include/linux/memremap.h
@@ -2,6 +2,7 @@
 #ifndef _LINUX_MEMREMAP_H_
 #define _LINUX_MEMREMAP_H_
 
+#include <linux/bits.h>
 #include <linux/mmzone.h>
 #include <linux/range.h>
 #include <linux/ioport.h>
@@ -109,6 +110,7 @@ struct dev_pagemap_ops {
 };
 
 #define PGMAP_ALTMAP_VALID	(1 << 0)
+#define PGMAP_FSDEV_DAX		BIT(1)
 
 /**
  * struct dev_pagemap - metadata for ZONE_DEVICE mappings
diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a..f4b07f1 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -209,6 +209,7 @@ enum mapping_flags {
 	AS_WRITEBACK_MAY_DEADLOCK_ON_RECLAIM = 9,
 	AS_KERNEL_FILE = 10,	/* mapping for a fake kernel file that shouldn't
 				   account usage to user cgroups */
+	AS_FSDEV_DAX = 11,	/* mapping backed by an unbindable fsdev_dax */
 	/* Bits 16-25 are used for FOLIO_ORDER */
 	AS_FOLIO_ORDER_BITS = 5,
 	AS_FOLIO_ORDER_MIN = 16,
@@ -344,6 +345,16 @@ static inline bool mapping_writeback_may_deadlock_on_reclaim(const struct addres
 	return test_bit(AS_WRITEBACK_MAY_DEADLOCK_ON_RECLAIM, &mapping->flags);
 }
 
+static inline void mapping_set_fsdev_dax(struct address_space *mapping)
+{
+	set_bit(AS_FSDEV_DAX, &mapping->flags);
+}
+
+static inline bool mapping_fsdev_dax(const struct address_space *mapping)
+{
+	return test_bit(AS_FSDEV_DAX, &mapping->flags);
+}
+
 static inline gfp_t mapping_gfp_mask(const struct address_space *mapping)
 {
 	return mapping->gfp_mask;
-- 
2.50.1 (Apple Git-155)

