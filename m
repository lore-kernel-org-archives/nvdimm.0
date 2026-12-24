Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098703;
	b=zzpErKUXJ1G/0RhSRoxMBlxT4j4MvTQCf/hZv5HHboEBXt+ZApGWQ+Zx0/UiWZJ+fUKh
	 UyMRK4OVYDQSxPfROcshO+FdSlbRBNEMwmHJd5bPAGHpApX8nFbyCKkoUe9EGBuf2LCso
	 y9DJFAayRe8HOsEzLvblcYUBm1bbswYWxRyJiS74+xKZk03PP0mBRNPMDTJcxG0sDXoYE
	 Ow8MqTyhS67YmqMWTdSfQuhOWSCoYojmUwHkWdQ3fxXrBz1neoeMzbgnN334i7IKWVGFv
	 lfurNHkaF+LbfklIrZYCeTp2SPJFEzN5CqOVgROVweY4nuv4Ce6dTLtkLHB7qWMhf5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VK4EpA9P0Y260Bugi9Fw0brT74eTilk8RwVi0ctAlXg=;
	b=ib8AdyqFl1fkKq4zc96U/IgP9V+cyTFZMLlJnIRFpl6dwiw3Ky7nK3kW88REt/EIhoB9
	 XpIXup9cjdqQQFqWSpXiIKjfcHci0L3wgRvwxb+51v9owS5ma2J+6tS1Y3q3rvhVxficP
	 6jV5XriNURrol/6T7UcLul63+kZTvEDu1vfdcG9jmXg1yTmT3vpfsJtSjxu3HCdOP+LyZ
	 kVPFx/EKv4uMP0OZhf0TmxcGl/xHPLlOg/CtRwPg/m0U2ZEfh1Zd3t5+eStFco89LiWww
	 nP8lFUl4YKt7tyflEXxLxLnay5YGedBxC60G4aLRtZplx5Ja97qIUMz5Gu73dCwpm1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nsl491J9;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D92C606A333
	for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 07:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D92C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nsl491J9
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1ded16011so1505252a12.1
        for <nvdimm@lists.linux.dev>; Wed, 23 Dec 2026 23:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098701; x=1798703501; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VK4EpA9P0Y260Bugi9Fw0brT74eTilk8RwVi0ctAlXg=;
        b=Nsl491J9iuFITNhAmtuLYvdh7HaiV0TQAb9TkH3tM1ZPyAYcXfPvJYSOaKJCO/GfvS
         /PITlf1UhjHXuKYd0kWrynFJV60rZp5QFkD7MAJC8kXeTQbvXrr3kgC7a0ej89q3Jadh
         pC4AX1vWAEzgKrEe13VdPs0dw4E8cXX9OtXMmzta89IfR+DRYH0MyTkB6cPWAoUMgNHp
         XTex8ifBXiexF8THuFiwDwZib5Ls/s7fykF0yGlHCKYB1gNtGTln/F/vIwIkx3p0bh+L
         ilWFrA1U85G+oZLkj6oZVDd/t4kPaZDFOASbC9C+z+2ZZQdCzYxoMDTq59CJWXKXYRJ7
         oIgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098701; x=1798703501;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VK4EpA9P0Y260Bugi9Fw0brT74eTilk8RwVi0ctAlXg=;
        b=PRrS/nw8agw36/R9eUZuZBnGDzUaX8asB3+mJNPuDClkbNImAYhe0GjH9uGTkftPbq
         OYEb1C4jxt6KJtzYHN5uM/cP3irqcrpwMBpGbnSYOOjNMHs/5VTL+DfIIEGOt6AEhwPX
         reNm2Ys6diQXcit0DdsY/sx0b90yJHbfdC5CGdsX5SQxLjXlbW7H221ddnAq0STULVIS
         5CqLXVE9nJ8iVe5J4r0ZkwXqspYgG/PHTZsLbDULx7rloe26zIDNaC6mPfLUXGF63G8c
         dOb8cTlVvCE8T8BBV4oSUjGQ5NX4wC9M8cICNS67wxs+QpBolPotlZWV2IvM7DH+Hyty
         3anQ==
X-Forwarded-Encrypted: i=1; AL+hErGqz1UFaybO6dwWEKrWYx+Gr2xxaRa8iF/f5Yrd7qsJlUtPrHbg1tLKFrozVY/Sm8YmbBQAZoE=@lists.linux.dev
X-Gm-Message-State: AB4q+uH3cAZh6zJv6kCUXXPN22Opnr3j97tnDbDT9nK1w98QIwUu9pyx
	ejaU1i50dWSNhGmzUSNZukuL2Zf6+KLKPE79vdKhJlG0fPE85hG9U4C4
X-Gm-Gg: AZFdTZdRpdh7gKChQx3XbJku/9Fi/baz4wFHOO3hc48lVdCPxkF6WvRdaUu9seekvxR
	Bbq0wD2zfHzUXD2/icMl0gDkVhuey6Jia5LBBx+kzFJRdTfEf0658Nvc86VLUJFHMI/NcQD5TYq
	N5+EDat1lBcr4hwkuPCOT5Ie2iT1vNc6AIYG4fqCigIycwy/xhMbfgKJsW7lY57RVt0DEOw/CiX
	P9j4b6kOdpl+H0X3FVtmhD+KKMFqjWneDlI5Pxwl9lm8iOTyTSn5bXu8IwtMBoiFUyNakQfnmc8
	MxboDjcrX+nYbsPcDwATmmx/fjHCjjvb0UfQxoRjniHPu1Bw40RQ6j6Oio+6/yBtq0Aj5O9HYr/
	8cJ+JOpeZrS1NTWliN3hGUCe17q+emzWcvNKJu2MG/fsj1L0B5vhpOd3wdDkxfkUfWicRp99/mN
	59tOxrWV18+MmKAQpoC7EyQC0kNZ/eBlSJQuM9Gstjv2UbP6qa+tNeGErPM8qGLyualHxcOv1GK
	tGlLAduKbDDvpf8zpn6iagES1vLMcOHOqMDjnL+o5dO39hLQOwSCS7oNiUuPul43EowNMRmfvO+
	qSfV2DcD7WZiRaphn28Rxa5eImBjTNr99kPCF5vp9phfXaa+opGfYq418VKUT5/+tP8U10EJYzI
	75eCKvbzkMi47amI=
X-Received: by 2002:a17:90a:928b:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3bbbb4961a3mr5478203a91.41.1798098700599;
        Wed, 23 Dec 2026 23:51:40 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm13093789a91.1.2026.12.23.23.51.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 23:51:40 -0800 (PST)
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
Subject: [PATCH v8] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 15:51:33 +0800
Message-ID: <20261224075133.50669-1-zhuruofan.zrf@alibaba-inc.com>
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

Dispatch AS_FSDEV_DAX mappings inside dax_break_layout_final() to a
safe teardown path (dax_break_layout_final_fsdev()) that takes a live
dev_pagemap reference before dereferencing each DAX entry's folio.
Retain acquired live pagemap references across busy waits until the
entire inode scan completes, and index both live and rejected/dead PFN
intervals in a unified sorted, disjoint range cache (4 inline entries,
grown geometrically with GFP_KERNEL outside xas_lock_irq(), with an
O(1) last-hit shortcut, O(log R) binary search, coalescing of adjacent
rejected/dead ranges, and an OOM overflow slot that avoids restarting
the XArray walk).  Batch all put_dev_pagemap() calls strictly outside
xas_lock_irq().  Tag fsdev_dax pagemaps with PGMAP_FSDEV_DAX published
via smp_store_release() only after devm_memremap_pages() and probe-time
folio cleanup have initialized all ranges and struct pages.  Register
fsdev_clear_pgmap_state() immediately after installing pgmap->ops/owner
and before devm_memremap_pages() so both probe failures (including on
static devices) and devres LIFO unbind clear pgmap->ops, pgmap->owner,
and PGMAP_FSDEV_DAX cleanly after memunmap_pages() drains pgmap->ref.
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
tear.  Gate this locking on a per-mapping AS_FSDEV_DAX flag (set for
FUSE extmap-DAX inodes and automatically in dax_insert_entry() whenever
a dax_device is marked DAXDEV_FSDEV by fsdev_dax) combined with an
RCU-synchronized dax_fsdev_evicting flag enabled lazily only while an
fsdev eviction inspects live folios.  Non-fsdev filesystems (XFS, ext4,
EROFS, virtiofs) never enter the RCU/lock path, and normal AS_FSDEV_DAX
faults incur only a local rcu_read_lock() with zero spinlock traffic
when no fsdev eviction is active.  Use plain spin_lock() with
lockdep_assert_held(&mapping->i_pages.xa_lock) for PREEMPT_RT
compatibility.  Annotate the concurrent FUSE dax_error accesses with
READ_ONCE() and WRITE_ONCE().

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---

Changes since v7:
- Merge fsdev_clear_pgmap_ops() and fsdev_clear_pgmap_flags() into
  fsdev_clear_pgmap_state() and register it immediately after installing
  pgmap->ops/owner and before devm_memremap_pages(), preventing leaked
  pgmap->ops/owner on static-device probe errors while preserving devres
  LIFO cleanup after memunmap_pages().
- Gate dax_folio_state_locks[] in dax_associate_entry() and
  dax_disassociate_entry() behind an RCU-synchronized dax_fsdev_evicting
  flag toggled lazily by dax_fsdev_evict_enter()/dax_fsdev_evict_exit(),
  eliminating spinlock acquisitions on normal AS_FSDEV_DAX faults while
  skipping synchronize_rcu() when evicting empty or dead/rebound inodes.
- Replace the linear pgmap scan and 4-entry rejected ring with a unified
  sorted, disjoint range cache (O(1) last-hit shortcut, O(log R) binary
  search, coalescing of adjacent rejected/dead intervals, and direct
  handling via @overflow under OOM without restarting the XArray walk).
- Unify fsdev teardown dispatch inside dax_break_layout_final() via
  mapping_fsdev_dax(inode->i_mapping), making dax_break_layout_final_fsdev()
  static in fs/dax.c and leaving fuse_evict_inode() unchanged.

Changes since v6:
- Switch fuse_evict_inode() from FUSE_IS_EXTMAP_DAX() to IS_DAX(inode) &&
  !FUSE_IS_VDAX(inode) (later unified into dax_break_layout_final() in v8).
- Replace lockdep_assert_irqs_disabled() with
  lockdep_assert_held(&mapping->i_pages.xa_lock) for PREEMPT_RT safety.
- Replace the global dax_fsdev_active static key with a per-mapping
  AS_FSDEV_DAX flag (set in FUSE extmap-DAX inode init and automatically
  in dax_insert_entry() via DAXDEV_FSDEV) so XFS, ext4, EROFS, and
  virtiofs never touch dax_folio_state_locks even when fsdev_dax devices
  are probed on the system.
- Cache rejected pagemap ranges (and dead subsections) and batch deferred
  put_dev_pagemap() calls outside xas_lock_irq() at batch-full,
  XA_CHECK_SCHED, locked-entry wait, and exit.
- Add an O(1) last-hit range shortcut and latch grow_failed under OOM so
  eviction does not retry GFP_KERNEL allocation repeatedly.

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
 drivers/dax/fsdev.c      |  89 ++--
 drivers/dax/super.c      |  17 +
 fs/dax.c                 | 947 ++++++++++++++++++++++++++++++++++++++-
 fs/fuse/backing.c        |   2 +-
 fs/fuse/ext_map.c        |   2 +-
 fs/fuse/inode.c          |   1 +
 include/linux/dax.h      |  11 +
 include/linux/memremap.h |   2 +
 include/linux/pagemap.h  |  11 +
 9 files changed, 1051 insertions(+), 31 deletions(-)

diff --git a/drivers/dax/fsdev.c b/drivers/dax/fsdev.c
index 910665c..2083f42 100644
--- a/drivers/dax/fsdev.c
+++ b/drivers/dax/fsdev.c
@@ -10,6 +10,7 @@
 #include <linux/uio.h>
 #include <linux/fs.h>
 #include <linux/mm.h>
+#include <linux/sched.h>
 #include "dax-private.h"
 #include "bus.h"
 
@@ -125,21 +126,28 @@ static void fsdev_clear_ops(void *data)
 	dax_set_ops(dev_dax->dax_dev, NULL);
 }
 
-static void fsdev_clear_pgmap_ops(void *data)
+static void fsdev_clear_pgmap_state(void *data)
 {
 	struct dev_pagemap *pgmap = data;
 
 	/*
-	 * fsdev installs pgmap->ops and ->owner at probe. For a static device
-	 * the pgmap is shared and long-lived (owned by the dax bus), so
-	 * leaving fsdev's ops behind on unbind would let a later
-	 * memory_failure -- after rebind to another driver, or after this
-	 * module is unloaded -- dispatch through a stale or freed
-	 * ->memory_failure handler. Clear them so the pgmap carries no fsdev
-	 * state once we are unbound.
+	 * fsdev installs pgmap->ops, ->owner, and PGMAP_FSDEV_DAX at probe.
+	 * For a static device the pgmap is shared and long-lived (owned by
+	 * the dax bus), so leaving fsdev state behind on probe error or
+	 * unbind would let a later memory_failure -- after rebind to another
+	 * driver, or after this module is unloaded -- dispatch through a
+	 * stale or freed ->memory_failure handler.  Registered before
+	 * devm_memremap_pages() so devres LIFO clears these only after
+	 * memunmap_pages() drains pgmap->ref and unmaps the ranges.
 	 */
 	pgmap->ops = NULL;
 	pgmap->owner = NULL;
+	WRITE_ONCE(pgmap->flags, pgmap->flags & ~PGMAP_FSDEV_DAX);
+}
+
+static void fsdev_clear_dax_fsdev(void *data)
+{
+	set_dax_fsdev(data, false);
 }
 
 /*
@@ -191,27 +199,36 @@ static const struct dev_pagemap_ops fsdev_pagemap_ops = {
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
@@ -330,6 +347,18 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 	for (i = 0; i < dev_dax->nr_range; i++)
 		dev_dax->cached_size += range_len(&dev_dax->ranges[i].range);
 
+	/*
+	 * Mark dax_dev as fsdev-backed before mapping, and register pgmap
+	 * cleanup immediately after installing pgmap->ops/owner and before
+	 * devm_memremap_pages() so both probe failures (including on static
+	 * devices) and devres LIFO unbind clear them cleanly after
+	 * memunmap_pages() drains pgmap->ref.
+	 */
+	set_dax_fsdev(dax_dev, true);
+	rc = devm_add_action_or_reset(dev, fsdev_clear_dax_fsdev, dax_dev);
+	if (rc)
+		return rc;
+
 	/*
 	 * Use MEMORY_DEVICE_FS_DAX without setting vmemmap_shift, leaving
 	 * folios at order-0. Unlike device.c (MEMORY_DEVICE_GENERIC), this
@@ -340,26 +369,30 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 	pgmap->ops = &fsdev_pagemap_ops;
 	pgmap->owner = dev_dax;
 
+	rc = devm_add_action_or_reset(dev, fsdev_clear_pgmap_state, pgmap);
+	if (rc)
+		return rc;
+
 	addr = devm_memremap_pages(dev, pgmap);
 	if (IS_ERR(addr))
 		return PTR_ERR(addr);
 
-	/* Drop fsdev's pgmap->ops/owner on unbind so no stale ops survive. */
-	rc = devm_add_action_or_reset(dev, fsdev_clear_pgmap_ops, pgmap);
-	if (rc)
-		return rc;
-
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
index 9d161d7..1d32a1e 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -7,16 +7,23 @@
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
+#include <linux/rcupdate.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
+#include <linux/slab.h>
 #include <linux/uio.h>
 #include <linux/vmstat.h>
 #include <linux/sizes.h>
@@ -377,6 +384,60 @@ static void dax_folio_make_shared(struct folio *folio)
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
+static DEFINE_MUTEX(dax_fsdev_evict_mutex);
+static unsigned int dax_fsdev_evict_users;
+static bool dax_fsdev_evicting;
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
+/*
+ * Enable PMD-bucket spinlock serialization for AS_FSDEV_DAX faults and
+ * disassociations before an fsdev eviction inspects live folios.  While no
+ * fsdev eviction is active, normal AS_FSDEV_DAX faults only take a local
+ * rcu_read_lock() and observe dax_fsdev_evicting == false without touching
+ * dax_folio_state_locks[].
+ */
+static void dax_fsdev_evict_enter(void)
+{
+	mutex_lock(&dax_fsdev_evict_mutex);
+	if (++dax_fsdev_evict_users == 1) {
+		WRITE_ONCE(dax_fsdev_evicting, true);
+		synchronize_rcu();
+	}
+	mutex_unlock(&dax_fsdev_evict_mutex);
+}
+
+static void dax_fsdev_evict_exit(void)
+{
+	mutex_lock(&dax_fsdev_evict_mutex);
+	if (--dax_fsdev_evict_users == 0)
+		WRITE_ONCE(dax_fsdev_evicting, false);
+	mutex_unlock(&dax_fsdev_evict_mutex);
+}
+
 /**
  * dax_folio_reset_order - Reset a compound DAX folio to order-0 pages
  * @folio: The folio to reset
@@ -414,8 +475,9 @@ int dax_folio_reset_order(struct folio *folio)
 	}
 
 	folio_reset_order(folio);
+	ClearPageHead(&folio->page);
 
-	for (int i = 0; i < (1UL << order); i++) {
+	for (int i = 1; i < (1UL << order); i++) {
 		struct page *page = folio_page(folio, i);
 		struct folio *f = (struct folio *)page;
 
@@ -478,11 +540,23 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
 				unsigned long address, bool shared)
 {
 	unsigned long size = dax_entry_size(entry), index;
+	spinlock_t *lock = NULL;
+	bool in_rcu = false;
 	struct folio *folio;
 
 	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
 		return;
 
+	if (unlikely(mapping_fsdev_dax(mapping))) {
+		lockdep_assert_held(&mapping->i_pages.xa_lock);
+		rcu_read_lock();
+		in_rcu = true;
+		if (unlikely(READ_ONCE(dax_fsdev_evicting))) {
+			lock = dax_folio_lock_for_pfn(dax_to_pfn(entry));
+			spin_lock(lock);
+		}
+	}
+
 	folio = dax_to_folio(entry);
 	index = linear_page_index(vma, address & ~(size - 1));
 	if (shared && (folio->mapping || dax_folio_is_shared(folio))) {
@@ -499,18 +573,40 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
 		folio->mapping = mapping;
 		folio->index = index;
 	}
+
+	if (lock)
+		spin_unlock(lock);
+	if (in_rcu)
+		rcu_read_unlock();
 }
 
 static void dax_disassociate_entry(void *entry, struct address_space *mapping,
 				bool trunc)
 {
+	spinlock_t *lock = NULL;
+	bool in_rcu = false;
 	struct folio *folio;
 
 	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
 		return;
 
+	if (unlikely(mapping_fsdev_dax(mapping))) {
+		lockdep_assert_held(&mapping->i_pages.xa_lock);
+		rcu_read_lock();
+		in_rcu = true;
+		if (unlikely(READ_ONCE(dax_fsdev_evicting))) {
+			lock = dax_folio_lock_for_pfn(dax_to_pfn(entry));
+			spin_lock(lock);
+		}
+	}
+
 	folio = dax_to_folio(entry);
 	dax_folio_put(folio);
+
+	if (lock)
+		spin_unlock(lock);
+	if (in_rcu)
+		rcu_read_unlock();
 }
 
 static struct page *dax_busy_page(void *entry)
@@ -995,6 +1091,845 @@ int dax_break_layout(struct inode *inode, loff_t start, loff_t end,
 }
 EXPORT_SYMBOL_GPL(dax_break_layout);
 
+#define DAX_PGMAP_CACHE_INLINE	4
+#define DAX_PGMAP_PUT_BATCH	8
+
+/*
+ * Cached PFN interval [start, end] (inclusive).
+ * @pgmap != NULL: live validated PGMAP_FSDEV_DAX pagemap (ref held in
+ *                 cache->pgmaps[] or cache->overflow).
+ * @pgmap == NULL: rejected/dead range (rebound to non-fsdev, probing,
+ *                 altmap prefix, or dead subsection).
+ */
+struct dax_pfn_range {
+	unsigned long start;
+	unsigned long end;
+	struct dev_pagemap *pgmap;
+};
+
+struct dax_pgmap_cache {
+	struct dax_pfn_range inline_ranges[DAX_PGMAP_CACHE_INLINE];
+	struct dax_pfn_range *ranges;
+	unsigned int nr_ranges;
+	unsigned int cap_ranges;
+
+	struct dev_pagemap *inline_pgmaps[DAX_PGMAP_CACHE_INLINE];
+	struct dev_pagemap **pgmaps;
+	unsigned int nr_pgmaps;
+	unsigned int cap_pgmaps;
+
+	struct dax_pfn_range last;
+	bool last_valid;
+
+	struct dax_pfn_range overflow;
+	bool grow_failed;
+};
+
+struct dax_pgmap_put_batch {
+	struct dev_pagemap *entries[DAX_PGMAP_PUT_BATCH];
+	unsigned int nr;
+};
+
+struct dax_evict_defer {
+	struct dev_pagemap *rej_pgmap;
+	unsigned long rej_pfn;
+	bool rej_is_fsdev;
+	unsigned long dead_start;
+	unsigned long dead_end;
+	bool has_dead;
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
+	cache->ranges = cache->inline_ranges;
+	cache->nr_ranges = 0;
+	cache->cap_ranges = DAX_PGMAP_CACHE_INLINE;
+
+	cache->pgmaps = cache->inline_pgmaps;
+	cache->nr_pgmaps = 0;
+	cache->cap_pgmaps = DAX_PGMAP_CACHE_INLINE;
+
+	cache->last_valid = false;
+	cache->overflow.pgmap = NULL;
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
+	for (i = 0; i < cache->nr_pgmaps; i++)
+		put_dev_pagemap(cache->pgmaps[i]);
+	if (cache->pgmaps != cache->inline_pgmaps)
+		kfree(cache->pgmaps);
+	if (cache->ranges != cache->inline_ranges)
+		kfree(cache->ranges);
+	cache->pgmaps = cache->inline_pgmaps;
+	cache->ranges = cache->inline_ranges;
+	cache->last_valid = false;
+	cache->nr_pgmaps = 0;
+	cache->cap_pgmaps = DAX_PGMAP_CACHE_INLINE;
+	cache->nr_ranges = 0;
+	cache->cap_ranges = DAX_PGMAP_CACHE_INLINE;
+}
+
+static bool dax_pgmap_data_range(struct dev_pagemap *pgmap, int idx,
+				 unsigned long *start_pfn,
+				 unsigned long *end_pfn)
+{
+	unsigned long start = PHYS_PFN(pgmap->ranges[idx].start);
+	unsigned long end = PHYS_PFN(pgmap->ranges[idx].end);
+
+	if (!idx) {
+		struct vmem_altmap *altmap = pgmap_altmap(pgmap);
+
+		if (altmap)
+			start += vmem_altmap_offset(altmap);
+	}
+	if (start > end)
+		return false;
+	*start_pfn = start;
+	*end_pfn = end;
+	return true;
+}
+
+static bool dax_pgmap_pfn_range(struct dev_pagemap *pgmap, unsigned long pfn,
+				unsigned long *start_pfn,
+				unsigned long *end_pfn)
+{
+	int i;
+
+	for (i = 0; i < pgmap->nr_range; i++) {
+		unsigned long start, end;
+
+		if (!dax_pgmap_data_range(pgmap, i, &start, &end))
+			continue;
+		if (pfn >= start && pfn <= end) {
+			*start_pfn = start;
+			*end_pfn = end;
+			return true;
+		}
+	}
+	return false;
+}
+
+static bool dax_pgmap_altmap_range(struct dev_pagemap *pgmap,
+				   unsigned long pfn,
+				   unsigned long *start_pfn,
+				   unsigned long *end_pfn)
+{
+	struct vmem_altmap *altmap = pgmap_altmap(pgmap);
+	unsigned long start = PHYS_PFN(pgmap->range.start);
+
+	if (!pgmap->nr_range || !altmap)
+		return false;
+	if (pfn >= start && pfn < start + vmem_altmap_offset(altmap)) {
+		*start_pfn = start;
+		*end_pfn = start + vmem_altmap_offset(altmap) - 1;
+		return true;
+	}
+	return false;
+}
+
+/*
+ * Insert [@start, @end] -> @pgmap into the sorted, disjoint range array,
+ * merging adjacent/overlapping NULL (rejected/dead) intervals.  Returns false
+ * only when inserting a new non-merged interval would exceed cap_ranges.
+ */
+static bool dax_pgmap_cache_insert_range(struct dax_pgmap_cache *cache,
+					 unsigned long start,
+					 unsigned long end,
+					 struct dev_pagemap *pgmap)
+{
+	unsigned int lo = 0, hi = cache->nr_ranges;
+	unsigned int pos, del_end;
+
+	if (start > end)
+		return true;
+
+	while (lo < hi) {
+		unsigned int mid = lo + (hi - lo) / 2;
+		unsigned long r_end = cache->ranges[mid].end;
+
+		if (r_end < start &&
+		    (pgmap || r_end == ULONG_MAX || r_end + 1 < start))
+			lo = mid + 1;
+		else
+			hi = mid;
+	}
+	pos = lo;
+	del_end = pos;
+
+	while (del_end < cache->nr_ranges) {
+		struct dax_pfn_range *r = &cache->ranges[del_end];
+
+		if (r->start > end &&
+		    (pgmap || end == ULONG_MAX || r->start > end + 1))
+			break;
+
+		if (r->pgmap) {
+			if (r->end < start) {
+				pos = ++del_end;
+				continue;
+			}
+			if (r->start > end)
+				break;
+			WARN_ON_ONCE(1);
+			return true;
+		}
+
+		if (!pgmap) {
+			start = min(start, r->start);
+			end = max(end, r->end);
+			del_end++;
+			continue;
+		}
+		if (r->start < start) {
+			if (r->end >= end)
+				return true;
+			start = r->end + 1;
+			pos = ++del_end;
+			continue;
+		}
+		if (r->end > end) {
+			if (!r->start)
+				return true;
+			end = r->start - 1;
+			break;
+		}
+		del_end++;
+	}
+
+	if (start > end)
+		return true;
+
+	if (del_end == pos) {
+		if (cache->nr_ranges == cache->cap_ranges)
+			return false;
+		memmove(&cache->ranges[pos + 1], &cache->ranges[pos],
+			(cache->nr_ranges - pos) * sizeof(*cache->ranges));
+		cache->nr_ranges++;
+	} else if (del_end > pos + 1) {
+		memmove(&cache->ranges[pos + 1], &cache->ranges[del_end],
+			(cache->nr_ranges - del_end) * sizeof(*cache->ranges));
+		cache->nr_ranges -= del_end - (pos + 1);
+	}
+
+	cache->ranges[pos] = (struct dax_pfn_range) {
+		.start = start,
+		.end = end,
+		.pgmap = pgmap,
+	};
+	cache->last = cache->ranges[pos];
+	cache->last_valid = true;
+	return true;
+}
+
+static int dax_pgmap_cache_grow_ranges(struct dax_pgmap_cache *cache,
+				       unsigned int needed)
+{
+	struct dax_pfn_range *ranges;
+	unsigned int new_cap = cache->cap_ranges;
+
+	if (needed <= cache->cap_ranges - cache->nr_ranges)
+		return 0;
+	if (cache->grow_failed || needed > UINT_MAX - cache->nr_ranges)
+		return -ENOMEM;
+
+	while (new_cap - cache->nr_ranges < needed) {
+		if (check_mul_overflow(new_cap, 2U, &new_cap)) {
+			cache->grow_failed = true;
+			return -ENOMEM;
+		}
+	}
+
+	if (cache->ranges == cache->inline_ranges) {
+		ranges = kmalloc_array(new_cap, sizeof(*ranges), GFP_KERNEL);
+		if (!ranges) {
+			cache->grow_failed = true;
+			return -ENOMEM;
+		}
+		memcpy(ranges, cache->inline_ranges,
+		       cache->nr_ranges * sizeof(*ranges));
+	} else {
+		ranges = krealloc_array(cache->ranges, new_cap,
+					sizeof(*ranges), GFP_KERNEL);
+		if (!ranges) {
+			cache->grow_failed = true;
+			return -ENOMEM;
+		}
+	}
+
+	cache->ranges = ranges;
+	cache->cap_ranges = new_cap;
+	return 0;
+}
+
+static int dax_pgmap_cache_grow_pgmaps(struct dax_pgmap_cache *cache)
+{
+	struct dev_pagemap **pgmaps;
+	unsigned int new_cap;
+
+	if (cache->nr_pgmaps < cache->cap_pgmaps)
+		return 0;
+	if (cache->grow_failed ||
+	    check_mul_overflow(cache->cap_pgmaps, 2U, &new_cap)) {
+		cache->grow_failed = true;
+		return -ENOMEM;
+	}
+
+	if (cache->pgmaps == cache->inline_pgmaps) {
+		pgmaps = kmalloc_array(new_cap, sizeof(*pgmaps), GFP_KERNEL);
+		if (!pgmaps) {
+			cache->grow_failed = true;
+			return -ENOMEM;
+		}
+		memcpy(pgmaps, cache->inline_pgmaps,
+		       cache->nr_pgmaps * sizeof(*pgmaps));
+	} else {
+		pgmaps = krealloc_array(cache->pgmaps, new_cap,
+					sizeof(*pgmaps), GFP_KERNEL);
+		if (!pgmaps) {
+			cache->grow_failed = true;
+			return -ENOMEM;
+		}
+	}
+
+	cache->pgmaps = pgmaps;
+	cache->cap_pgmaps = new_cap;
+	return 0;
+}
+
+static void dax_pgmap_cache_insert_live_ranges(struct dax_pgmap_cache *cache,
+					       struct dev_pagemap *pgmap,
+					       unsigned long pfn)
+{
+	struct dax_pfn_range matched = {};
+	bool have_matched = false;
+	int i;
+
+	for (i = 0; i < pgmap->nr_range; i++) {
+		unsigned long start, end;
+
+		if (!dax_pgmap_data_range(pgmap, i, &start, &end))
+			continue;
+		if (dax_pgmap_cache_insert_range(cache, start, end, pgmap) &&
+		    cache->last_valid && cache->last.pgmap == pgmap &&
+		    pfn >= cache->last.start && pfn <= cache->last.end) {
+			matched = cache->last;
+			have_matched = true;
+		}
+	}
+	if (have_matched) {
+		cache->last = matched;
+		cache->last_valid = true;
+	}
+}
+
+static void dax_pgmap_cache_add_live(struct dax_pgmap_cache *cache,
+				     struct dev_pagemap *pgmap,
+				     unsigned long pfn)
+{
+	unsigned long start, end;
+
+	if (pgmap->nr_range > 0 &&
+	    !dax_pgmap_cache_grow_pgmaps(cache) &&
+	    !dax_pgmap_cache_grow_ranges(cache,
+					 (unsigned int)pgmap->nr_range)) {
+		cache->pgmaps[cache->nr_pgmaps++] = pgmap;
+		dax_pgmap_cache_insert_live_ranges(cache, pgmap, pfn);
+		return;
+	}
+
+	/*
+	 * Under OOM, latch grow_failed and retain @pgmap in the single
+	 * overflow slot so the current entry (and any busy wait on it) keeps
+	 * its pagemap reference cleanly.
+	 */
+	if (cache->overflow.pgmap) {
+		if (cache->last_valid &&
+		    cache->last.pgmap == cache->overflow.pgmap)
+			cache->last_valid = false;
+		put_dev_pagemap(cache->overflow.pgmap);
+	}
+	if (!dax_pgmap_pfn_range(pgmap, pfn, &start, &end)) {
+		start = pfn;
+		end = pfn;
+	}
+	cache->overflow = (struct dax_pfn_range) {
+		.start = start,
+		.end = end,
+		.pgmap = pgmap,
+	};
+	cache->last = cache->overflow;
+	cache->last_valid = true;
+}
+
+static void dax_pgmap_cache_add_rejected_range(struct dax_pgmap_cache *cache,
+					       unsigned long start,
+					       unsigned long end)
+{
+	if (dax_pgmap_cache_insert_range(cache, start, end, NULL))
+		return;
+	if (!dax_pgmap_cache_grow_ranges(cache, 1)) {
+		dax_pgmap_cache_insert_range(cache, start, end, NULL);
+		return;
+	}
+	cache->last = (struct dax_pfn_range) {
+		.start = start,
+		.end = end,
+		.pgmap = NULL,
+	};
+	cache->last_valid = true;
+}
+
+static void dax_pgmap_cache_add_rejected_pgmap(struct dax_pgmap_cache *cache,
+					       struct dev_pagemap *pgmap,
+					       unsigned long pfn,
+					       bool is_fsdev)
+{
+	unsigned long start, end;
+	int i, nr_range;
+
+	if (is_fsdev) {
+		if (dax_pgmap_altmap_range(pgmap, pfn, &start, &end))
+			dax_pgmap_cache_add_rejected_range(cache, start, end);
+		return;
+	}
+
+	nr_range = READ_ONCE(pgmap->nr_range);
+	if (nr_range <= 0)
+		return;
+
+	if (!dax_pgmap_cache_grow_ranges(cache, (unsigned int)nr_range)) {
+		for (i = 0; i < nr_range; i++) {
+			start = PHYS_PFN(pgmap->ranges[i].start);
+			end = PHYS_PFN(pgmap->ranges[i].end);
+			dax_pgmap_cache_insert_range(cache, start, end, NULL);
+		}
+		return;
+	}
+
+	for (i = 0; i < nr_range; i++) {
+		start = PHYS_PFN(pgmap->ranges[i].start);
+		end = PHYS_PFN(pgmap->ranges[i].end);
+		if (pfn >= start && pfn <= end) {
+			cache->last = (struct dax_pfn_range) {
+				.start = start,
+				.end = end,
+				.pgmap = NULL,
+			};
+			cache->last_valid = true;
+			return;
+		}
+	}
+}
+
+static bool dax_pgmap_cache_lookup(struct dax_pgmap_cache *cache,
+				   unsigned long pfn,
+				   struct dev_pagemap **out_pgmap)
+{
+	unsigned int lo = 0, hi = cache->nr_ranges;
+
+	if (cache->last_valid &&
+	    pfn >= cache->last.start && pfn <= cache->last.end) {
+		*out_pgmap = cache->last.pgmap;
+		return true;
+	}
+
+	if (cache->overflow.pgmap &&
+	    pfn >= cache->overflow.start && pfn <= cache->overflow.end) {
+		cache->last = cache->overflow;
+		cache->last_valid = true;
+		*out_pgmap = cache->overflow.pgmap;
+		return true;
+	}
+
+	while (lo < hi) {
+		unsigned int mid = lo + (hi - lo) / 2;
+		const struct dax_pfn_range *r = &cache->ranges[mid];
+
+		if (pfn < r->start) {
+			hi = mid;
+		} else if (pfn > r->end) {
+			lo = mid + 1;
+		} else {
+			cache->last = *r;
+			cache->last_valid = true;
+			*out_pgmap = r->pgmap;
+			return true;
+		}
+	}
+
+	return false;
+}
+
+static void dax_evict_record_rejected(struct dax_pgmap_cache *cache,
+				      struct dax_pgmap_put_batch *put_batch,
+				      struct dax_evict_defer *defer,
+				      struct dev_pagemap *pgmap,
+				      unsigned long pfn, bool is_fsdev)
+{
+	unsigned long start, end;
+	int i, nr_range;
+
+	if (is_fsdev) {
+		if (!dax_pgmap_altmap_range(pgmap, pfn, &start, &end)) {
+			put_batch->entries[put_batch->nr++] = pgmap;
+			return;
+		}
+		if (dax_pgmap_cache_insert_range(cache, start, end, NULL)) {
+			put_batch->entries[put_batch->nr++] = pgmap;
+			return;
+		}
+		if (!cache->grow_failed) {
+			defer->rej_pgmap = pgmap;
+			defer->rej_pfn = pfn;
+			defer->rej_is_fsdev = true;
+			return;
+		}
+		cache->last = (struct dax_pfn_range) {
+			.start = start,
+			.end = end,
+			.pgmap = NULL,
+		};
+		cache->last_valid = true;
+		put_batch->entries[put_batch->nr++] = pgmap;
+		return;
+	}
+
+	nr_range = READ_ONCE(pgmap->nr_range);
+	if (nr_range <= 0) {
+		put_batch->entries[put_batch->nr++] = pgmap;
+		return;
+	}
+
+	if ((unsigned int)nr_range <= cache->cap_ranges - cache->nr_ranges) {
+		for (i = 0; i < nr_range; i++) {
+			start = PHYS_PFN(pgmap->ranges[i].start);
+			end = PHYS_PFN(pgmap->ranges[i].end);
+			dax_pgmap_cache_insert_range(cache, start, end, NULL);
+		}
+		put_batch->entries[put_batch->nr++] = pgmap;
+		return;
+	}
+
+	if (nr_range == 1) {
+		start = PHYS_PFN(pgmap->ranges[0].start);
+		end = PHYS_PFN(pgmap->ranges[0].end);
+		if (dax_pgmap_cache_insert_range(cache, start, end, NULL)) {
+			put_batch->entries[put_batch->nr++] = pgmap;
+			return;
+		}
+	}
+
+	if (!cache->grow_failed) {
+		defer->rej_pgmap = pgmap;
+		defer->rej_pfn = pfn;
+		defer->rej_is_fsdev = false;
+		return;
+	}
+
+	for (i = 0; i < nr_range; i++) {
+		start = PHYS_PFN(pgmap->ranges[i].start);
+		end = PHYS_PFN(pgmap->ranges[i].end);
+		if (pfn >= start && pfn <= end) {
+			cache->last = (struct dax_pfn_range) {
+				.start = start,
+				.end = end,
+				.pgmap = NULL,
+			};
+			cache->last_valid = true;
+			break;
+		}
+	}
+	put_batch->entries[put_batch->nr++] = pgmap;
+}
+
+enum dax_fsdev_evict_status {
+	DAX_FSDEV_EVICT_DONE,
+	DAX_FSDEV_EVICT_BUSY,
+	DAX_FSDEV_EVICT_CACHE_FULL,
+	DAX_FSDEV_EVICT_NEED_SYNC,
+};
+
+static enum dax_fsdev_evict_status
+dax_evict_fsdev_entry(struct address_space *mapping,
+		      struct dax_pgmap_cache *cache,
+		      struct dax_pgmap_put_batch *put_batch,
+		      struct dax_evict_defer *defer, void *entry,
+		      bool evict_entered, struct page **busy_page,
+		      struct dev_pagemap **pending_pgmap,
+		      unsigned long *pending_pfn)
+{
+	unsigned long pfn = dax_to_pfn(entry);
+	spinlock_t *lock = dax_folio_lock_for_pfn(pfn);
+	struct dev_pagemap *pgmap;
+	struct folio *folio;
+
+	if (dax_pgmap_cache_lookup(cache, pfn, &pgmap)) {
+		if (!pgmap)
+			return DAX_FSDEV_EVICT_DONE;
+	} else {
+		unsigned long start, end;
+		bool is_fsdev;
+
+		pgmap = get_dev_pagemap(pfn);
+		if (!pgmap) {
+#ifdef PAGES_PER_SUBSECTION
+			start = SUBSECTION_ALIGN_DOWN(pfn);
+			end = start + PAGES_PER_SUBSECTION - 1;
+			if (!dax_pgmap_cache_insert_range(cache, start, end,
+							  NULL)) {
+				if (!cache->grow_failed) {
+					defer->dead_start = start;
+					defer->dead_end = end;
+					defer->has_dead = true;
+				} else {
+					cache->last = (struct dax_pfn_range) {
+						.start = start,
+						.end = end,
+						.pgmap = NULL,
+					};
+					cache->last_valid = true;
+				}
+			}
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
+			dax_evict_record_rejected(cache, put_batch, defer,
+						  pgmap, pfn, is_fsdev);
+			return DAX_FSDEV_EVICT_DONE;
+		}
+		if (cache->nr_pgmaps < cache->cap_pgmaps &&
+		    (unsigned int)pgmap->nr_range <=
+		    cache->cap_ranges - cache->nr_ranges) {
+			cache->pgmaps[cache->nr_pgmaps++] = pgmap;
+			dax_pgmap_cache_insert_live_ranges(cache, pgmap, pfn);
+		} else {
+			if (!cache->grow_failed) {
+				*pending_pgmap = pgmap;
+				*pending_pfn = pfn;
+				return DAX_FSDEV_EVICT_CACHE_FULL;
+			}
+			/*
+			 * Under OOM, handle the entry directly via @overflow
+			 * without restarting the XArray walk, deferring any
+			 * displaced overflow pgmap ref to @put_batch.
+			 */
+			if (cache->overflow.pgmap) {
+				if (cache->last_valid &&
+				    cache->last.pgmap == cache->overflow.pgmap)
+					cache->last_valid = false;
+				put_batch->entries[put_batch->nr++] =
+					cache->overflow.pgmap;
+			}
+			cache->overflow = (struct dax_pfn_range) {
+				.start = start,
+				.end = end,
+				.pgmap = pgmap,
+			};
+			cache->last = cache->overflow;
+			cache->last_valid = true;
+		}
+	}
+
+	if (!evict_entered)
+		return DAX_FSDEV_EVICT_NEED_SYNC;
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
+static void dax_evict_drain_defer(struct dax_pgmap_cache *cache,
+				  struct dax_evict_defer *defer)
+{
+	if (defer->rej_pgmap) {
+		dax_pgmap_cache_add_rejected_pgmap(cache, defer->rej_pgmap,
+						   defer->rej_pfn,
+						   defer->rej_is_fsdev);
+		put_dev_pagemap(defer->rej_pgmap);
+		defer->rej_pgmap = NULL;
+	}
+	if (defer->has_dead) {
+		dax_pgmap_cache_add_rejected_range(cache, defer->dead_start,
+						   defer->dead_end);
+		defer->has_dead = false;
+	}
+}
+
+/*
+ * Remove all DAX entries from an AS_FSDEV_DAX inode, waiting for pinned
+ * pages to become idle.
+ *
+ * An fsdev DAX device may have been torn down before the inode is evicted,
+ * in which case its vmemmap is gone and the pages must not be dereferenced.
+ * Take a live dev_pagemap reference before looking at a folio: that keeps
+ * the vmemmap alive, and entries whose pagemap is dead, dying, still being
+ * initialized, or belongs to another owner after a rebind are removed
+ * without touching the page.
+ */
+static void dax_break_layout_final_fsdev(struct inode *inode)
+{
+	struct address_space *mapping = inode->i_mapping;
+	struct dax_pgmap_put_batch put_batch = {};
+	struct dax_pgmap_cache cache;
+	bool evict_entered = false;
+	pgoff_t index = 0;
+
+	unmap_mapping_pages(mapping, 0, 0, 0);
+	if (mapping_empty(mapping))
+		return;
+
+	dax_pgmap_cache_init(&cache);
+
+	for (;;) {
+		XA_STATE(xas, &mapping->i_pages, index);
+		struct dev_pagemap *pending_pgmap = NULL;
+		struct dax_evict_defer defer = {};
+		unsigned long pending_pfn = 0;
+		struct page *busy_page = NULL;
+		bool need_sync = false;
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
+							       &defer, entry,
+							       evict_entered,
+							       &busy_page,
+							       &pending_pgmap,
+							       &pending_pfn);
+				if (status != DAX_FSDEV_EVICT_DONE) {
+					if (status == DAX_FSDEV_EVICT_NEED_SYNC)
+						need_sync = true;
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
+			if (defer.rej_pgmap || defer.has_dead ||
+			    put_batch.nr == DAX_PGMAP_PUT_BATCH ||
+			    !(scanned % XA_CHECK_SCHED)) {
+				xas_pause(&xas);
+				xas_unlock_irq(&xas);
+				if (put_batch.nr)
+					dax_pgmap_put_batch_drain(&put_batch);
+				dax_evict_drain_defer(&cache, &defer);
+				if (!(scanned % XA_CHECK_SCHED))
+					cond_resched();
+				xas_lock_irq(&xas);
+			}
+		}
+		xas_unlock_irq(&xas);
+		if (put_batch.nr)
+			dax_pgmap_put_batch_drain(&put_batch);
+
+		if (pending_pgmap) {
+			dax_pgmap_cache_add_live(&cache, pending_pgmap,
+						 pending_pfn);
+			if (!evict_entered) {
+				dax_fsdev_evict_enter();
+				evict_entered = true;
+			}
+			index = retry_index;
+			continue;
+		}
+		if (need_sync) {
+			dax_fsdev_evict_enter();
+			evict_entered = true;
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
+	if (evict_entered)
+		dax_fsdev_evict_exit();
+}
+
 void dax_break_layout_final(struct inode *inode)
 {
 	struct page *page;
@@ -1002,6 +1937,11 @@ void dax_break_layout_final(struct inode *inode)
 	if (!dax_mapping(inode->i_mapping))
 		return;
 
+	if (unlikely(mapping_fsdev_dax(inode->i_mapping))) {
+		dax_break_layout_final_fsdev(inode);
+		return;
+	}
+
 	do {
 		page = dax_layout_busy_page_range(inode->i_mapping, 0,
 						LLONG_MAX);
@@ -1097,6 +2037,11 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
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
index b93a43a..5e348ae 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -481,6 +481,7 @@ static void fuse_init_inode(struct inode *inode, struct fuse_attr *attr,
 		    (attr->flags & FUSE_ATTR_DAX)) {
 			inode->i_flags |= S_DAX;
 			inode->i_data.a_ops = &fuse_dax_aops;
+			mapping_set_fsdev_dax(&inode->i_data);
 		}
 	} else if (S_ISDIR(inode->i_mode))
 		fuse_init_dir(inode);
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e..e8ffdde 100644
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

