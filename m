Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101687;
	b=HtbElnFYIUr0JetS43dO3+2LVd9/YpR/hFNR/VmyRv0Lz1fi5hJE5dS0jBz1EmyrTU4z
	 H7dHY/Q79Dm07o/nv26LymQH6tJ6HjypCtrb7fp8BoMQ+hswDZfw7fzh6zyDNeY+gekoq
	 XxsamHIdqOYj9CVvubbCvWhyy7PzrukXN6KMdQIoaMti+ujxjNKoqLL2i9Ku3RZDAeTI5
	 +DCED4ysulNZtevBW+1akeYpTIhIjeWCBFYrcfLFUhITCqsxAshleIpoSWNGk65UcxR0P
	 T6xHk3oVkibG9LuWbqsyqqkwvUAGWO30XEtKItke7MsNNon1rZoS9B5W7cW8ncLU+Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yp9mf8g2SFP+P5iESf011nWTcCGmq9JelcajmW8WZMo=;
	b=Z+vNE3/DuNTFM+EIZWoZ96A4H25kLnl7SCqrVcfbgDKtb9Tcl9MBcLgEnqAWtR688/lb
	 Hopva8NwbT9zVRwiqwnMYWFH+FqU/Du9p43b4Jh/NM9Od8JOX0zoZoMFeX1cYKPO2LNJ9
	 IlwX7OJn1ahY5As3d82JBF49FyYnyCSuHCcjfNE/h8Nm5XS8AhpPdGtY0WasQz66RqRKT
	 Ef2mQrCMYNXtxeHsIGTRxn3fPLN1Jq95wrYcxkdUG6HQ+ZTUkXZzLLWI0HeJs1to2+mZs
	 1/S7ccCtXUj+h8hIYgl8c4dHHla83E75AMsvjz72WQubA49ut9YKujhBtUsQFKJ4M4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlBCI3Wk;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D7C606A327
	for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 08:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D7C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlBCI3Wk
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1632045a91.1
        for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 00:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101685; x=1798706485; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yp9mf8g2SFP+P5iESf011nWTcCGmq9JelcajmW8WZMo=;
        b=zlBCI3WkM8K5sL7cRiFCcxJCfXdW982W3uwhOLaP07o/Bs9UNUEVaxbN3iznvsXQl1
         +zcZgd+3zsWItQlm8Urr8MU8Ky1cnAN/9Hhms6FxZjL6t4GPtixw6OxoVX6gTIA6svhL
         Pl2D8glaV9X7+Mls7E4vB32+1jrHhmsUHWUy1jbdHMd8t0ikQYaUm3CXxSd4Msae89DX
         5pscVffbSY684iuH9cksBubEGN3txTMjV6UV1qCztUHBSJB8UES0Sb6ioIGRYJHB9M/t
         0FZpXcheuJeAG+2A+6JAheJpyTg++O0/h8rvio2k+HHtDRb3+etSnkHV2+G48N5ZGJDj
         7adQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101685; x=1798706485;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yp9mf8g2SFP+P5iESf011nWTcCGmq9JelcajmW8WZMo=;
        b=hlX/Cg5pIdSTdQ/K6yW/s94Ng8dK5ELNiGIHA650etXWmKeO1BRhOjmdkprfrDKi+l
         dDk6uUtWlgViMpt2pBO0iI8EkpvjpOuzF4rQrOxcCBn0hBMhi6fqj8VyWgh0x+vA76yq
         2RcJYAjgBfWX+wcRsHL6zMHayHGgmOxRgYgch8gCRQXBvZXRmDiQM59PoiHtfjNE2ctJ
         lR+qytZNQG1pcbRYHJvRWZgsI2msvOb4sDWJi6hfR9UnmWssnpcwn7jBVHpbHOTOq3Vh
         PUhQ9k51Y2v/9bVLM/JbRIlUe7VjL9wWSZUJLpDIeJQ1gbkDhqrCbppHJhQuHZKZWgbX
         /4Qw==
X-Forwarded-Encrypted: i=1; AL+hErE3zrEist3qls0yoJexd9hB0VjOZOON2bzfZwIESwzc7CzMfB0dQNsFKHe+q+N272zNOz29beQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uERcp3F2leToVE5mSksHUlzE4+5CvkS5k23nStFuU6JXVBGE9H3
	WIEiSkar8N7wfrRrXD2tsiY/hKTNv0oQ12h4lccZRVYamSjgRAo/hkAh
X-Gm-Gg: AZFdTZcrF7fHHZvm8vmPKoq8sNYd+o+Gc1eDJ/V+KpcLFXNQzozfGWDMIaVtIN2Oj3C
	sXme/BRC0fV9MyHIGQcLklj2wMqkC10xHliyQpKzqxx118wSRayukPn2arm7UBgPs+GbXXKyGJc
	44q0188ak3yFyNeYpgZxVooKoCs/3+jqqG0NpH2hU/ob8FgCTjRSFHL8sq3dhEkGw7maeJv6sBE
	UOmFtNBRoYh1cwf1YF9Yaf6kszvBxYTRULD1C8se1z8Scf7cikyUBOb2m3Wbh7mWVXUSoyRQ2fX
	QtW94PCfXimLdXiOCa6/GH+fgVp/4ze0m+2gAGKup65JJIo/JFVhgMIpjlvA1Xo7iJe6eG2oUvv
	Y9XkWK+5yPbX12znB6MDSt8MwjPmnn98fuPxLO1CnkrjF0GmWNYRr3rWwcWd7h7JLig93i9ZjQp
	06rjNeGRKX/ZTjQRCkfS206RS0IyeIpJcGdE3KZbyGChhuOO1WHyxj+kQoUzhtQk/EDXp0D1g18
	LizbPpWmNP4ywnqBV3zRtgzvxC9xdFfsJo7nAVczM7oEvIrZ4aieAlaQR1safqZQPME3CcTw4EG
	aGyyiz5QLGl4H8oqDfDt7aAANIiCaRK0tUZ+BK1weJXVohH5jqY+ZvHOY5Fab3eNUhs0fZys7yW
	Dxod592WIyp/sMgE=
X-Received: by 2002:a17:90b:55c8:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3bbbaebaed5mr6452685a91.1.1798101684402;
        Thu, 24 Dec 2026 00:41:24 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm21250434a91.14.2026.12.24.00.41.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 00:41:24 -0800 (PST)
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
Subject: [PATCH v9] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 16:41:17 +0800
Message-ID: <20261224084117.94220-1-zhuruofan.zrf@alibaba-inc.com>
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
safe teardown path (dax_break_layout_final_fsdev()) that acquires a
dev_pagemap reference before dereferencing each DAX entry's folio.  Add
get_dev_pagemap_dying() using percpu_ref_tryget() so eviction still
acquires a reference while memunmap_pages() is draining existing holders
(such as memory_failure_dev_pagemap() or another evicting inode) and
only skips a pagemap once pgmap->ref has truly reached zero and all
holders are gone.  Retain acquired live pagemap references across busy
waits in a kvmalloc/kvrealloc-backed list until the entire inode scan
completes, and index live and rejected/dead PFN intervals in a per-
eviction maple tree with an O(1) inline last-hit shortcut (zero heap
allocations for single-range or contiguous dead devices, O(log R)
lookups via mas_walk(), and an OOM overflow slot without restarting the
XArray walk).  Batch all put_dev_pagemap() calls strictly outside
xas_lock_irq().  Tag fsdev_dax pagemaps with PGMAP_FSDEV_DAX published
via smp_store_release() only after devm_memremap_pages() and probe-time
folio cleanup have initialized all ranges and struct pages, and annotate
concurrent pgmap->flags and pgmap->nr_range accesses with READ_ONCE()
and WRITE_ONCE().  Register fsdev_clear_pgmap_state() immediately after
installing pgmap->ops/owner and before devm_memremap_pages() so both
probe failures (including on static devices) and devres LIFO unbind
clear pgmap->ops, pgmap->owner, and PGMAP_FSDEV_DAX cleanly after
memunmap_pages() drains pgmap->ref.  dax_break_layout_final_fsdev()
acquires PGMAP_FSDEV_DAX, verifies MEMORY_DEVICE_FS_DAX and valid
non-altmap range bounds, and skips entries whose pagemap has fully
drained, is still probing, belongs to another driver after rebind, or
whose folio belongs to another owner.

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

Serialize post-unbind fsdev_dax folio state updates between
dax_associate_entry(), dax_disassociate_entry(), and
dax_break_layout_final_fsdev() using cacheline-aligned striped spinlocks
hashed by pfn >> PMD_ORDER so compound PMD heads and tails serialize on
the same lock, acquiring the lock before resolving dax_to_folio(entry)
so head/tail transitions cannot tear.  Gate this serialization on a
static key (dax_fsdev_unbound, enabled only when a published fsdev_dax
pagemap is unbound), a per-mapping AS_FSDEV_DAX flag (set for FUSE
extmap-DAX inodes and automatically in dax_insert_entry() whenever a
dax_device is marked DAXDEV_FSDEV by fsdev_dax), and an RCU-synchronized
dax_fsdev_evicting flag in its own padded cacheline.  Before any
fsdev_dax unbind, both faults and bulk evictions bypass RCU, mutex, and
spinlock overhead completely; after an unbind, a short delayed-work idle
window amortizes synchronize_rcu() across bulk evictions, and
dax_fsdev_evict_exit() is called before sleeping on pinned folios so
concurrent faults return to lock-free execution.  Use plain spin_lock()
with lockdep_assert_held(&mapping->i_pages.xa_lock) for PREEMPT_RT
compatibility.  Annotate the concurrent FUSE dax_error accesses with
READ_ONCE() and WRITE_ONCE().

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---

Changes since v8:
- Add get_dev_pagemap_dying() in mm/memremap.c using percpu_ref_tryget()
  and use it in dax_evict_fsdev_entry() so eviction still takes a pagemap
  reference while memunmap_pages() is draining existing holders (such as
  memory_failure_dev_pagemap() or another evicting inode) and only treats
  a pagemap as gone once pgmap->ref has actually reached zero.
- Gate post-unbind eviction RCU/lock serialization behind a static key
  (dax_fsdev_unbound, enabled by dax_fsdev_note_unbind() only when a
  published fsdev_dax pagemap unbinds) so normal faults and bulk evictions
  pay zero mutex/synchronize_rcu()/spinlock overhead when no unbind has
  occurred; amortize synchronize_rcu() across post-unbind bulk evictions
  with a short delayed-work idle window, drop dax_fsdev_evict_exit() before
  sleeping in wait_page_idle_uninterruptible(), and isolate
  dax_fsdev_evicting in its own padded cacheline.
- Replace the manual sorted range array (krealloc_array() + memmove())
  with a per-eviction maple tree (mas_walk() O(log R) lookups with O(1)
  inline last-hit shortcut and contiguous dead-range coalescing,
  gap-filling mtree_insert_range() outside xas_lock_irq() that never
  overwrites live dev_pagemap entries, atomic-before-append live insertion
  with kvrealloc()/kvfree() for pgmaps[] and partial-live deduplication
  under transient OOM, and direct OOM handling without restarting the
  XArray walk or latching permanent growth failure).
- Annotate pgmap_altmap() with READ_ONCE(pgmap->flags), memremap_pages()
  with WRITE_ONCE(pgmap->nr_range, ...), and pgmap_pfn_valid() with
  READ_ONCE(pgmap->nr_range) to eliminate KCSAN data races during
  concurrent probe.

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
- Publish PGMAP_FSDEV_DAX with smp_store_release()/smp_load_acquire().
- Hoist the growable pagemap cache outside the retry loop in
  dax_break_layout_final_fsdev() so multi-device pinned inodes never drop
  live pgmap references mid-eviction, and defer all put_dev_pagemap() calls
  outside xas_lock_irq().
 drivers/dax/fsdev.c      |   92 +++-
 drivers/dax/super.c      |   17 +
 fs/dax.c                 | 1068 +++++++++++++++++++++++++++++++++++++-
 fs/fuse/backing.c        |    2 +-
 fs/fuse/ext_map.c        |    2 +-
 fs/fuse/inode.c          |    1 +
 include/linux/dax.h      |   16 +
 include/linux/memremap.h |   11 +-
 include/linux/pagemap.h  |   11 +
 mm/memremap.c            |   36 +-
 10 files changed, 1219 insertions(+), 37 deletions(-)

diff --git a/drivers/dax/fsdev.c b/drivers/dax/fsdev.c
index 910665c..a740627 100644
--- a/drivers/dax/fsdev.c
+++ b/drivers/dax/fsdev.c
@@ -10,6 +10,7 @@
 #include <linux/uio.h>
 #include <linux/fs.h>
 #include <linux/mm.h>
+#include <linux/sched.h>
 #include "dax-private.h"
 #include "bus.h"
 
@@ -125,21 +126,31 @@ static void fsdev_clear_ops(void *data)
 	dax_set_ops(dev_dax->dax_dev, NULL);
 }
 
-static void fsdev_clear_pgmap_ops(void *data)
+static void fsdev_clear_pgmap_state(void *data)
 {
 	struct dev_pagemap *pgmap = data;
+	bool was_published = pgmap->flags & PGMAP_FSDEV_DAX;
 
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
+	if (was_published)
+		dax_fsdev_note_unbind();
+}
+
+static void fsdev_clear_dax_fsdev(void *data)
+{
+	set_dax_fsdev(data, false);
 }
 
 /*
@@ -191,27 +202,36 @@ static const struct dev_pagemap_ops fsdev_pagemap_ops = {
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
@@ -330,6 +350,18 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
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
@@ -340,26 +372,30 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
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
index 9d161d7..1daee17 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -7,18 +7,29 @@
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
+#include <linux/jiffies.h>
+#include <linux/jump_label.h>
+#include <linux/maple_tree.h>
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
+#include <linux/workqueue.h>
 #include <linux/sizes.h>
 #include <linux/mmu_notifier.h>
 #include <linux/iomap.h>
@@ -377,6 +388,97 @@ static void dax_folio_make_shared(struct folio *folio)
 	folio->share = 1;
 }
 
+#define DAX_FOLIO_LOCK_BITS	8
+#define DAX_FOLIO_LOCKS		BIT(DAX_FOLIO_LOCK_BITS)
+#define DAX_FSDEV_EVICT_IDLE_MS	100
+
+struct dax_folio_lock {
+	spinlock_t lock;	/* serializes fsdev_dax folio state updates */
+} ____cacheline_aligned_in_smp;
+
+static struct dax_folio_lock dax_folio_state_locks[DAX_FOLIO_LOCKS];
+
+static DEFINE_STATIC_KEY_FALSE(dax_fsdev_unbound);
+static DEFINE_MUTEX(dax_fsdev_evict_mutex);
+static unsigned int dax_fsdev_evict_users;
+
+/*
+ * Keep the hot read-mostly eviction active flag in its own padded cacheline,
+ * isolated from dax_fsdev_evict_mutex and dax_fsdev_evict_users.
+ */
+struct dax_fsdev_evict_state {
+	bool active;
+} ____cacheline_aligned_in_smp;
+
+static struct dax_fsdev_evict_state dax_fsdev_evicting;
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
+static void dax_fsdev_evict_idle_fn(struct work_struct *work)
+{
+	mutex_lock(&dax_fsdev_evict_mutex);
+	if (!dax_fsdev_evict_users)
+		WRITE_ONCE(dax_fsdev_evicting.active, false);
+	mutex_unlock(&dax_fsdev_evict_mutex);
+}
+
+static DECLARE_DELAYED_WORK(dax_fsdev_evict_idle_work,
+			    dax_fsdev_evict_idle_fn);
+
+/*
+ * Record that an fsdev_dax device has been unbound.  Before any fsdev_dax
+ * unbind occurs, no stale PFN can collide with a rebound device, so both
+ * normal AS_FSDEV_DAX faults and bulk evictions bypass RCU/locking completely.
+ */
+void dax_fsdev_note_unbind(void)
+{
+	if (!static_branch_unlikely(&dax_fsdev_unbound))
+		static_branch_enable(&dax_fsdev_unbound);
+}
+EXPORT_SYMBOL_GPL(dax_fsdev_note_unbind);
+
+/*
+ * Enable PMD-bucket spinlock serialization for AS_FSDEV_DAX faults and
+ * disassociations before a post-unbind fsdev eviction inspects live folios.
+ * Keep dax_fsdev_evicting.active enabled for a short idle window after the
+ * last active eviction exits so bulk sequential evictions (umount/unlink/
+ * reclaim) amortize synchronize_rcu() to a single grace period, while still
+ * returning normal faults to lock-free execution once eviction settles.
+ */
+static void dax_fsdev_evict_enter(void)
+{
+	mutex_lock(&dax_fsdev_evict_mutex);
+	dax_fsdev_evict_users++;
+	if (!dax_fsdev_evicting.active) {
+		WRITE_ONCE(dax_fsdev_evicting.active, true);
+		synchronize_rcu();
+	}
+	mutex_unlock(&dax_fsdev_evict_mutex);
+}
+
+static void dax_fsdev_evict_exit(void)
+{
+	mutex_lock(&dax_fsdev_evict_mutex);
+	if (--dax_fsdev_evict_users == 0)
+		mod_delayed_work(system_dfl_wq, &dax_fsdev_evict_idle_work,
+				 msecs_to_jiffies(DAX_FSDEV_EVICT_IDLE_MS));
+	mutex_unlock(&dax_fsdev_evict_mutex);
+}
+
 /**
  * dax_folio_reset_order - Reset a compound DAX folio to order-0 pages
  * @folio: The folio to reset
@@ -414,8 +516,9 @@ int dax_folio_reset_order(struct folio *folio)
 	}
 
 	folio_reset_order(folio);
+	ClearPageHead(&folio->page);
 
-	for (int i = 0; i < (1UL << order); i++) {
+	for (int i = 1; i < (1UL << order); i++) {
 		struct page *page = folio_page(folio, i);
 		struct folio *f = (struct folio *)page;
 
@@ -478,11 +581,24 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
 				unsigned long address, bool shared)
 {
 	unsigned long size = dax_entry_size(entry), index;
+	spinlock_t *lock = NULL;
+	bool in_rcu = false;
 	struct folio *folio;
 
 	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
 		return;
 
+	if (unlikely(static_branch_unlikely(&dax_fsdev_unbound) &&
+		     mapping_fsdev_dax(mapping))) {
+		lockdep_assert_held(&mapping->i_pages.xa_lock);
+		rcu_read_lock();
+		in_rcu = true;
+		if (unlikely(READ_ONCE(dax_fsdev_evicting.active))) {
+			lock = dax_folio_lock_for_pfn(dax_to_pfn(entry));
+			spin_lock(lock);
+		}
+	}
+
 	folio = dax_to_folio(entry);
 	index = linear_page_index(vma, address & ~(size - 1));
 	if (shared && (folio->mapping || dax_folio_is_shared(folio))) {
@@ -499,18 +615,41 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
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
 
+	if (unlikely(static_branch_unlikely(&dax_fsdev_unbound) &&
+		     mapping_fsdev_dax(mapping))) {
+		lockdep_assert_held(&mapping->i_pages.xa_lock);
+		rcu_read_lock();
+		in_rcu = true;
+		if (unlikely(READ_ONCE(dax_fsdev_evicting.active))) {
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
@@ -995,6 +1134,923 @@ int dax_break_layout(struct inode *inode, loff_t start, loff_t end,
 }
 EXPORT_SYMBOL_GPL(dax_break_layout);
 
+#define DAX_PGMAP_CACHE_INLINE	4
+#define DAX_PGMAP_PUT_BATCH	8
+#define DAX_PGMAP_REJECTED	xa_mk_value(1)
+
+/*
+ * Cached PFN interval [start, end] (inclusive).
+ * @val is either a live validated struct dev_pagemap * (ref held in
+ * cache->pgmaps[] or cache->overflow) or DAX_PGMAP_REJECTED for rejected,
+ * probing, altmap, or dead ranges.
+ */
+struct dax_pfn_range {
+	unsigned long start;
+	unsigned long end;
+	void *val;
+};
+
+struct dax_pgmap_cache {
+	struct maple_tree mt;
+	bool mt_populated;
+	bool has_partial_live;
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
+};
+
+struct dax_pgmap_put_batch {
+	struct dev_pagemap *entries[DAX_PGMAP_PUT_BATCH];
+	unsigned int nr;
+};
+
+struct dax_evict_defer {
+	struct dev_pagemap *live_pgmap;
+	unsigned long live_pfn;
+	unsigned long live_start;
+	unsigned long live_end;
+
+	struct dev_pagemap *rej_pgmap;
+	unsigned long rej_pfn;
+	bool rej_is_fsdev;
+
+	unsigned long dead_pfn;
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
+	mt_init(&cache->mt);
+	cache->mt_populated = false;
+	cache->has_partial_live = false;
+
+	cache->pgmaps = cache->inline_pgmaps;
+	cache->nr_pgmaps = 0;
+	cache->cap_pgmaps = DAX_PGMAP_CACHE_INLINE;
+
+	cache->last_valid = false;
+	cache->overflow.val = NULL;
+}
+
+static void dax_pgmap_cache_release(struct dax_pgmap_cache *cache)
+{
+	unsigned int i;
+
+	if (cache->overflow.val) {
+		put_dev_pagemap(cache->overflow.val);
+		cache->overflow.val = NULL;
+	}
+	for (i = 0; i < cache->nr_pgmaps; i++)
+		put_dev_pagemap(cache->pgmaps[i]);
+	if (cache->pgmaps != cache->inline_pgmaps)
+		kvfree(cache->pgmaps);
+	if (cache->mt_populated)
+		mtree_destroy(&cache->mt);
+	cache->pgmaps = cache->inline_pgmaps;
+	cache->last_valid = false;
+	cache->mt_populated = false;
+	cache->has_partial_live = false;
+	cache->nr_pgmaps = 0;
+	cache->cap_pgmaps = DAX_PGMAP_CACHE_INLINE;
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
+static bool dax_pfn_ranges_touch(unsigned long a_start, unsigned long a_end,
+				 unsigned long b_start, unsigned long b_end)
+{
+	bool a_le_b = a_start <= b_end ||
+		      (b_end != ULONG_MAX && a_start == b_end + 1);
+	bool b_le_a = b_start <= a_end ||
+		      (a_end != ULONG_MAX && b_start == a_end + 1);
+
+	return a_le_b && b_le_a;
+}
+
+static bool dax_pgmap_cache_contains(const struct dax_pgmap_cache *cache,
+				     const struct dev_pagemap *pgmap)
+{
+	unsigned int i;
+
+	for (i = 0; i < cache->nr_pgmaps; i++) {
+		if (cache->pgmaps[i] == pgmap)
+			return true;
+	}
+	return false;
+}
+
+static bool dax_pgmap_cache_try_inline_rejected(struct dax_pgmap_cache *cache,
+						unsigned long start,
+						unsigned long end)
+{
+	if (cache->mt_populated)
+		return false;
+	if (!cache->last_valid) {
+		cache->last = (struct dax_pfn_range) {
+			.start = start,
+			.end = end,
+			.val = DAX_PGMAP_REJECTED,
+		};
+		cache->last_valid = true;
+		return true;
+	}
+	if (cache->last.val == DAX_PGMAP_REJECTED &&
+	    dax_pfn_ranges_touch(cache->last.start, cache->last.end,
+				 start, end)) {
+		cache->last.start = min(cache->last.start, start);
+		cache->last.end = max(cache->last.end, end);
+		return true;
+	}
+	return false;
+}
+
+static int dax_pgmap_cache_grow_pgmaps(struct dax_pgmap_cache *cache)
+{
+	struct dev_pagemap **pgmaps;
+	unsigned int new_cap;
+	size_t bytes;
+
+	if (cache->nr_pgmaps < cache->cap_pgmaps)
+		return 0;
+	if (check_mul_overflow(cache->cap_pgmaps, 2U, &new_cap) ||
+	    check_mul_overflow((size_t)new_cap, sizeof(*pgmaps), &bytes))
+		return -ENOMEM;
+
+	if (cache->pgmaps == cache->inline_pgmaps) {
+		pgmaps = kvmalloc(bytes, GFP_KERNEL);
+		if (!pgmaps)
+			return -ENOMEM;
+		memcpy(pgmaps, cache->inline_pgmaps,
+		       cache->nr_pgmaps * sizeof(*pgmaps));
+	} else {
+		pgmaps = kvrealloc(cache->pgmaps, bytes, GFP_KERNEL);
+		if (!pgmaps)
+			return -ENOMEM;
+	}
+
+	cache->pgmaps = pgmaps;
+	cache->cap_pgmaps = new_cap;
+	return 0;
+}
+
+static void dax_pgmap_cache_set_overflow(struct dax_pgmap_cache *cache,
+					 struct dev_pagemap *pgmap,
+					 unsigned long start,
+					 unsigned long end)
+{
+	if (cache->overflow.val) {
+		if (cache->last_valid &&
+		    cache->last.val == cache->overflow.val)
+			cache->last_valid = false;
+		put_dev_pagemap(cache->overflow.val);
+	}
+	cache->overflow = (struct dax_pfn_range) {
+		.start = start,
+		.end = end,
+		.val = pgmap,
+	};
+	cache->last = cache->overflow;
+	cache->last_valid = true;
+}
+
+/*
+ * Spill the single inline @last interval into the maple tree before inserting
+ * additional ranges.  Never spill @overflow.val into @mt: every dev_pagemap *
+ * stored in @mt must remain pinned in @pgmaps[] until cache release.
+ */
+static int dax_pgmap_cache_spill_last(struct dax_pgmap_cache *cache)
+{
+	int err;
+
+	if (cache->mt_populated || !cache->last_valid)
+		return 0;
+	if (cache->overflow.val && cache->last.val == cache->overflow.val)
+		return 0;
+
+	err = mtree_insert_range(&cache->mt, cache->last.start,
+				 cache->last.end, cache->last.val, GFP_KERNEL);
+	if (!err)
+		cache->mt_populated = true;
+	return err;
+}
+
+/*
+ * Insert [@start, @end] -> @val into empty gaps of @cache->mt without ever
+ * overwriting an existing live dev_pagemap entry.  Fast path inserts the full
+ * range in one call when empty; on -EEXIST, fills only empty (NULL) sub-ranges.
+ * If @have_last is non-NULL, records the exact sub-range containing @pfn so
+ * @cache->last never spans across an overlapping live entry.
+ */
+static int dax_pgmap_cache_mt_fill_gaps(struct dax_pgmap_cache *cache,
+					unsigned long start, unsigned long end,
+					void *val, unsigned long pfn,
+					unsigned long *out_start,
+					unsigned long *out_end,
+					bool *have_last)
+{
+	unsigned long cur = start;
+	int err;
+
+	if (start > end)
+		return 0;
+
+	err = mtree_insert_range(&cache->mt, start, end, val, GFP_KERNEL);
+	if (!err) {
+		cache->mt_populated = true;
+		if (have_last && pfn >= start && pfn <= end) {
+			*out_start = start;
+			*out_end = end;
+			*have_last = true;
+		}
+		return 0;
+	}
+	if (err != -EEXIST)
+		return err;
+
+	while (cur <= end) {
+		MA_STATE(mas, &cache->mt, cur, cur);
+		unsigned long seg_end;
+		void *existing;
+
+		rcu_read_lock();
+		existing = mas_walk(&mas);
+		rcu_read_unlock();
+
+		seg_end = min(end, mas.last);
+		if (!existing) {
+			err = mtree_insert_range(&cache->mt, cur, seg_end,
+						 val, GFP_KERNEL);
+			if (err)
+				return err;
+			cache->mt_populated = true;
+			if (have_last && pfn >= cur && pfn <= seg_end) {
+				*out_start = cur;
+				*out_end = seg_end;
+				*have_last = true;
+			}
+		} else if (existing == val && have_last &&
+			   pfn >= cur && pfn <= seg_end) {
+			*out_start = mas.index;
+			*out_end = mas.last;
+			*have_last = true;
+		}
+		if (seg_end == ULONG_MAX)
+			break;
+		cur = seg_end + 1;
+	}
+
+	return 0;
+}
+
+static void dax_pgmap_cache_add_live(struct dax_pgmap_cache *cache,
+				     struct dev_pagemap *pgmap,
+				     unsigned long pfn,
+				     unsigned long start, unsigned long end)
+{
+	unsigned long gap_start = start, gap_end = end;
+	bool already_held = false;
+	int i, err;
+
+	if (unlikely(cache->has_partial_live) &&
+	    dax_pgmap_cache_contains(cache, pgmap)) {
+		put_dev_pagemap(pgmap);
+		already_held = true;
+	}
+
+	if (!already_held && dax_pgmap_cache_grow_pgmaps(cache)) {
+		dax_pgmap_cache_set_overflow(cache, pgmap, start, end);
+		return;
+	}
+	if (dax_pgmap_cache_spill_last(cache)) {
+		if (!already_held) {
+			/*
+			 * If @last held an inline live pgmap in @pgmaps[0],
+			 * mark @has_partial_live so future misses for it reuse
+			 * the held reference instead of duplicating it.
+			 */
+			if (cache->last_valid &&
+			    cache->last.val != DAX_PGMAP_REJECTED &&
+			    cache->last.val != cache->overflow.val)
+				cache->has_partial_live = true;
+			dax_pgmap_cache_set_overflow(cache, pgmap, start, end);
+		} else {
+			cache->last = (struct dax_pfn_range) {
+				.start = start,
+				.end = end,
+				.val = pgmap,
+			};
+			cache->last_valid = true;
+		}
+		return;
+	}
+
+	/*
+	 * Insert the single empty gap containing @pfn atomically before
+	 * appending @pgmap to @pgmaps[].  If this fails with -ENOMEM, zero
+	 * references to @pgmap exist in @mt so storing it in @overflow cannot
+	 * leave a dangling pointer in @mt.
+	 */
+	if (cache->mt_populated) {
+		MA_STATE(mas, &cache->mt, pfn, pfn);
+		void *existing;
+
+		rcu_read_lock();
+		existing = mas_walk(&mas);
+		rcu_read_unlock();
+
+		if (existing) {
+			if (!already_held)
+				dax_pgmap_cache_set_overflow(cache, pgmap,
+							     start, end);
+			return;
+		}
+		gap_start = max(start, mas.index);
+		gap_end = min(end, mas.last);
+	}
+
+	err = mtree_insert_range(&cache->mt, gap_start, gap_end, pgmap,
+				 GFP_KERNEL);
+	if (err) {
+		if (!already_held) {
+			dax_pgmap_cache_set_overflow(cache, pgmap, start, end);
+		} else {
+			cache->last = (struct dax_pfn_range) {
+				.start = gap_start,
+				.end = gap_end,
+				.val = pgmap,
+			};
+			cache->last_valid = true;
+		}
+		return;
+	}
+	cache->mt_populated = true;
+	if (!already_held)
+		cache->pgmaps[cache->nr_pgmaps++] = pgmap;
+
+	if (gap_start > start &&
+	    dax_pgmap_cache_mt_fill_gaps(cache, start, gap_start - 1, pgmap, 0,
+					 NULL, NULL, NULL))
+		cache->has_partial_live = true;
+	if (gap_end < end &&
+	    dax_pgmap_cache_mt_fill_gaps(cache, gap_end + 1, end, pgmap, 0,
+					 NULL, NULL, NULL))
+		cache->has_partial_live = true;
+
+	for (i = 0; i < pgmap->nr_range; i++) {
+		unsigned long r_start, r_end;
+
+		if (!dax_pgmap_data_range(pgmap, i, &r_start, &r_end))
+			continue;
+		if (r_start == start && r_end == end)
+			continue;
+		if (dax_pgmap_cache_mt_fill_gaps(cache, r_start, r_end, pgmap,
+						 0, NULL, NULL, NULL)) {
+			cache->has_partial_live = true;
+			break;
+		}
+	}
+
+	cache->last = (struct dax_pfn_range) {
+		.start = gap_start,
+		.end = gap_end,
+		.val = pgmap,
+	};
+	cache->last_valid = true;
+}
+
+static void dax_pgmap_cache_add_rejected_range(struct dax_pgmap_cache *cache,
+					       unsigned long start,
+					       unsigned long end,
+					       unsigned long pfn)
+{
+	unsigned long last_start = 0, last_end = 0;
+	bool have_last = false;
+
+	if (start > end)
+		return;
+
+	if (dax_pgmap_cache_spill_last(cache)) {
+		if (cache->last_valid &&
+		    cache->last.val != DAX_PGMAP_REJECTED)
+			return;
+		if (cache->last_valid &&
+		    dax_pfn_ranges_touch(cache->last.start, cache->last.end,
+					 start, end)) {
+			cache->last.start = min(cache->last.start, start);
+			cache->last.end = max(cache->last.end, end);
+		} else {
+			cache->last = (struct dax_pfn_range) {
+				.start = start,
+				.end = end,
+				.val = DAX_PGMAP_REJECTED,
+			};
+			cache->last_valid = true;
+		}
+		return;
+	}
+
+	/*
+	 * Fast coalescing path: if [start, end] is completely empty in @mt
+	 * and touches @cache->last (already stored as DAX_PGMAP_REJECTED in
+	 * @mt), extend that slot in place so sequential scans across large
+	 * dead devices occupy a single maple tree slot without ever
+	 * overwriting a live dev_pagemap.
+	 */
+	if (cache->mt_populated && cache->last_valid &&
+	    cache->last.val == DAX_PGMAP_REJECTED &&
+	    dax_pfn_ranges_touch(cache->last.start, cache->last.end,
+				 start, end)) {
+		MA_STATE(mas, &cache->mt, start, start);
+		void *existing;
+
+		rcu_read_lock();
+		existing = mas_walk(&mas);
+		rcu_read_unlock();
+
+		if (!existing && mas.last >= end) {
+			unsigned long m_start = min(cache->last.start, start);
+			unsigned long m_end = max(cache->last.end, end);
+
+			if (!mtree_store_range(&cache->mt, m_start, m_end,
+					       DAX_PGMAP_REJECTED,
+					       GFP_KERNEL)) {
+				cache->last.start = m_start;
+				cache->last.end = m_end;
+				return;
+			}
+		}
+	}
+
+	if (!dax_pgmap_cache_mt_fill_gaps(cache, start, end,
+					  DAX_PGMAP_REJECTED, pfn,
+					  &last_start, &last_end,
+					  &have_last) &&
+	    have_last) {
+		cache->last = (struct dax_pfn_range) {
+			.start = last_start,
+			.end = last_end,
+			.val = DAX_PGMAP_REJECTED,
+		};
+		cache->last_valid = true;
+	}
+}
+
+static void dax_pgmap_cache_add_rejected_pgmap(struct dax_pgmap_cache *cache,
+					       struct dev_pagemap *pgmap,
+					       unsigned long pfn,
+					       bool is_fsdev)
+{
+	struct dax_pfn_range matched = {};
+	bool have_matched = false;
+	unsigned long start, end;
+	int i, nr_range;
+
+	if (is_fsdev) {
+		if (dax_pgmap_altmap_range(pgmap, pfn, &start, &end))
+			dax_pgmap_cache_add_rejected_range(cache, start, end,
+							   pfn);
+		return;
+	}
+
+	nr_range = READ_ONCE(pgmap->nr_range);
+	if (nr_range <= 0)
+		return;
+
+	for (i = 0; i < nr_range; i++) {
+		start = PHYS_PFN(pgmap->ranges[i].start);
+		end = PHYS_PFN(pgmap->ranges[i].end);
+		if (start > end)
+			continue;
+		dax_pgmap_cache_add_rejected_range(cache, start, end, pfn);
+		if (pfn >= start && pfn <= end && cache->last_valid &&
+		    cache->last.val == DAX_PGMAP_REJECTED &&
+		    pfn >= cache->last.start && pfn <= cache->last.end) {
+			matched = cache->last;
+			have_matched = true;
+		}
+	}
+
+	if (have_matched) {
+		cache->last = matched;
+		cache->last_valid = true;
+	}
+}
+
+static bool dax_pgmap_cache_lookup(struct dax_pgmap_cache *cache,
+				   unsigned long pfn,
+				   struct dev_pagemap **out_pgmap)
+{
+	void *val;
+
+	if (cache->last_valid &&
+	    pfn >= cache->last.start && pfn <= cache->last.end) {
+		val = cache->last.val;
+		*out_pgmap = (val == DAX_PGMAP_REJECTED) ? NULL : val;
+		return true;
+	}
+
+	if (cache->overflow.val &&
+	    pfn >= cache->overflow.start && pfn <= cache->overflow.end) {
+		cache->last = cache->overflow;
+		cache->last_valid = true;
+		*out_pgmap = cache->overflow.val;
+		return true;
+	}
+
+	if (cache->mt_populated) {
+		MA_STATE(mas, &cache->mt, pfn, pfn);
+
+		rcu_read_lock();
+		val = mas_walk(&mas);
+		rcu_read_unlock();
+		if (val) {
+			cache->last = (struct dax_pfn_range) {
+				.start = mas.index,
+				.end = mas.last,
+				.val = val,
+			};
+			cache->last_valid = true;
+			*out_pgmap = (val == DAX_PGMAP_REJECTED) ? NULL : val;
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
+	int nr_range;
+
+	if (is_fsdev) {
+		if (!dax_pgmap_altmap_range(pgmap, pfn, &start, &end)) {
+			put_batch->entries[put_batch->nr++] = pgmap;
+			return;
+		}
+		if (dax_pgmap_cache_try_inline_rejected(cache, start, end)) {
+			put_batch->entries[put_batch->nr++] = pgmap;
+			return;
+		}
+		defer->rej_pgmap = pgmap;
+		defer->rej_pfn = pfn;
+		defer->rej_is_fsdev = true;
+		return;
+	}
+
+	nr_range = READ_ONCE(pgmap->nr_range);
+	if (nr_range <= 0) {
+		put_batch->entries[put_batch->nr++] = pgmap;
+		return;
+	}
+
+	if (nr_range == 1) {
+		start = PHYS_PFN(pgmap->ranges[0].start);
+		end = PHYS_PFN(pgmap->ranges[0].end);
+		if (start <= end &&
+		    dax_pgmap_cache_try_inline_rejected(cache, start, end)) {
+			put_batch->entries[put_batch->nr++] = pgmap;
+			return;
+		}
+	}
+
+	defer->rej_pgmap = pgmap;
+	defer->rej_pfn = pfn;
+	defer->rej_is_fsdev = false;
+}
+
+enum dax_fsdev_evict_status {
+	DAX_FSDEV_EVICT_DONE,
+	DAX_FSDEV_EVICT_BUSY,
+	DAX_FSDEV_EVICT_NEED_SYNC,
+};
+
+static enum dax_fsdev_evict_status
+dax_evict_fsdev_entry(struct address_space *mapping,
+		      struct dax_pgmap_cache *cache,
+		      struct dax_pgmap_put_batch *put_batch,
+		      struct dax_evict_defer *defer, void *entry,
+		      bool evict_entered, struct page **busy_page)
+{
+	unsigned long pfn = dax_to_pfn(entry);
+	spinlock_t *lock = NULL;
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
+		pgmap = get_dev_pagemap_dying(pfn);
+		if (!pgmap) {
+#ifdef PAGES_PER_SUBSECTION
+			start = SUBSECTION_ALIGN_DOWN(pfn);
+			end = start + PAGES_PER_SUBSECTION - 1;
+			if (!dax_pgmap_cache_try_inline_rejected(cache, start,
+								 end)) {
+				defer->dead_pfn = pfn;
+				defer->dead_start = start;
+				defer->dead_end = end;
+				defer->has_dead = true;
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
+		if (!cache->mt_populated && !cache->last_valid &&
+		    !cache->nr_pgmaps && pgmap->nr_range == 1) {
+			cache->pgmaps[cache->nr_pgmaps++] = pgmap;
+			cache->last = (struct dax_pfn_range) {
+				.start = start,
+				.end = end,
+				.val = pgmap,
+			};
+			cache->last_valid = true;
+		} else {
+			defer->live_pgmap = pgmap;
+			defer->live_pfn = pfn;
+			defer->live_start = start;
+			defer->live_end = end;
+		}
+	}
+
+	if (unlikely(!evict_entered &&
+		     static_branch_unlikely(&dax_fsdev_unbound)))
+		return DAX_FSDEV_EVICT_NEED_SYNC;
+
+	/*
+	 * After any fsdev_dax unbind, serialize against concurrent fsdev_dax
+	 * folio state updates on the same PMD-aligned PFN bucket (e.g. a new
+	 * owner after rebind).  Resolve folio inside the lock so head/tail
+	 * transitions cannot tear.
+	 */
+	lockdep_assert_held(&mapping->i_pages.xa_lock);
+	if (unlikely(evict_entered)) {
+		lock = dax_folio_lock_for_pfn(pfn);
+		spin_lock(lock);
+	}
+	folio = dax_to_folio(entry);
+	if (page_pgmap(&folio->page) == pgmap && folio->mapping == mapping) {
+		if (folio_ref_count(folio) - folio_mapcount(folio))
+			*busy_page = &folio->page;
+		else
+			dax_folio_put(folio);
+	}
+	if (lock)
+		spin_unlock(lock);
+
+	return *busy_page ? DAX_FSDEV_EVICT_BUSY : DAX_FSDEV_EVICT_DONE;
+}
+
+static void dax_evict_drain_defer(struct dax_pgmap_cache *cache,
+				  struct dax_evict_defer *defer)
+{
+	if (defer->live_pgmap) {
+		dax_pgmap_cache_add_live(cache, defer->live_pgmap,
+					 defer->live_pfn, defer->live_start,
+					 defer->live_end);
+		defer->live_pgmap = NULL;
+	}
+	if (defer->rej_pgmap) {
+		dax_pgmap_cache_add_rejected_pgmap(cache, defer->rej_pgmap,
+						   defer->rej_pfn,
+						   defer->rej_is_fsdev);
+		put_dev_pagemap(defer->rej_pgmap);
+		defer->rej_pgmap = NULL;
+	}
+	if (defer->has_dead) {
+		dax_pgmap_cache_add_rejected_range(cache, defer->dead_start,
+						   defer->dead_end,
+						   defer->dead_pfn);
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
+ * Take a dev_pagemap reference via get_dev_pagemap_dying() before looking at
+ * a folio: that keeps the vmemmap alive even while memunmap_pages() is still
+ * draining existing holders (such as memory_failure_dev_pagemap() or another
+ * evicting inode), and entries whose pagemap has fully drained, is still
+ * probing, belongs to another driver after rebind, or whose folio belongs to
+ * another owner are removed without touching the page.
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
+		struct dax_evict_defer defer = {};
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
+							       &busy_page);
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
+			if (defer.live_pgmap || defer.rej_pgmap ||
+			    defer.has_dead ||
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
+		dax_evict_drain_defer(&cache, &defer);
+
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
+		 * Drop our active-eviction reference while sleeping on a
+		 * pinned folio so concurrent AS_FSDEV_DAX faults return to
+		 * lock-free execution once the idle window expires.  Keep all
+		 * acquired pagemap references in @cache while sleeping so
+		 * memunmap_pages() cannot free vmemmap for any page of this
+		 * inode that is still GUP- or DMA-pinned.  Do not hold
+		 * dax_srcu, so kill_dax() is not blocked on the pin.
+		 */
+		if (evict_entered) {
+			dax_fsdev_evict_exit();
+			evict_entered = false;
+		}
+		wait_page_idle_uninterruptible(busy_page, inode);
+		index = retry_index;
+	}
+
+	if (evict_entered)
+		dax_fsdev_evict_exit();
+	dax_pgmap_cache_release(&cache);
+}
+
 void dax_break_layout_final(struct inode *inode)
 {
 	struct page *page;
@@ -1002,6 +2058,11 @@ void dax_break_layout_final(struct inode *inode)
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
@@ -1097,6 +2158,11 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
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
index 2e0797e..f68890f 100644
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
+void dax_fsdev_note_unbind(void);
 
 dax_entry_t dax_lock_folio(struct folio *folio);
 void dax_unlock_folio(struct folio *folio, dax_entry_t cookie);
@@ -174,6 +186,10 @@ static inline int dax_writeback_mapping_range(struct address_space *mapping,
 	return -EOPNOTSUPP;
 }
 
+static inline void dax_fsdev_note_unbind(void)
+{
+}
+
 static inline dax_entry_t dax_lock_folio(struct folio *folio)
 {
 	if (IS_DAX(folio->mapping->host))
diff --git a/include/linux/memremap.h b/include/linux/memremap.h
index e3c2ccf..2a7da43 100644
--- a/include/linux/memremap.h
+++ b/include/linux/memremap.h
@@ -2,6 +2,8 @@
 #ifndef _LINUX_MEMREMAP_H_
 #define _LINUX_MEMREMAP_H_
 
+#include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/mmzone.h>
 #include <linux/range.h>
 #include <linux/ioport.h>
@@ -109,6 +111,7 @@ struct dev_pagemap_ops {
 };
 
 #define PGMAP_ALTMAP_VALID	(1 << 0)
+#define PGMAP_FSDEV_DAX		BIT(1)
 
 /**
  * struct dev_pagemap - metadata for ZONE_DEVICE mappings
@@ -153,7 +156,7 @@ static inline bool pgmap_has_memory_failure(struct dev_pagemap *pgmap)
 
 static inline struct vmem_altmap *pgmap_altmap(struct dev_pagemap *pgmap)
 {
-	if (pgmap->flags & PGMAP_ALTMAP_VALID)
+	if (READ_ONCE(pgmap->flags) & PGMAP_ALTMAP_VALID)
 		return &pgmap->altmap;
 	return NULL;
 }
@@ -231,6 +234,7 @@ void memunmap_pages(struct dev_pagemap *pgmap);
 void *devm_memremap_pages(struct device *dev, struct dev_pagemap *pgmap);
 void devm_memunmap_pages(struct device *dev, struct dev_pagemap *pgmap);
 struct dev_pagemap *get_dev_pagemap(unsigned long pfn);
+struct dev_pagemap *get_dev_pagemap_dying(unsigned long pfn);
 bool pgmap_pfn_valid(struct dev_pagemap *pgmap, unsigned long pfn);
 
 unsigned long memremap_compat_align(void);
@@ -284,6 +288,11 @@ static inline struct dev_pagemap *get_dev_pagemap(unsigned long pfn)
 	return NULL;
 }
 
+static inline struct dev_pagemap *get_dev_pagemap_dying(unsigned long pfn)
+{
+	return NULL;
+}
+
 static inline bool pgmap_pfn_valid(struct dev_pagemap *pgmap, unsigned long pfn)
 {
 	return false;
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
diff --git a/mm/memremap.c b/mm/memremap.c
index accba23..1988800 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -57,9 +57,9 @@ static unsigned long pfn_first(struct dev_pagemap *pgmap, int range_id)
 
 bool pgmap_pfn_valid(struct dev_pagemap *pgmap, unsigned long pfn)
 {
-	int i;
+	int i, nr_range = READ_ONCE(pgmap->nr_range);
 
-	for (i = 0; i < pgmap->nr_range; i++) {
+	for (i = 0; i < nr_range; i++) {
 		struct range *range = &pgmap->ranges[i];
 
 		if (pfn >= PHYS_PFN(range->start) &&
@@ -332,18 +332,18 @@ void *memremap_pages(struct dev_pagemap *pgmap, int nid)
 	 * successfully processed range. This communicates how many
 	 * regions to unwind in the abort case.
 	 */
-	pgmap->nr_range = 0;
+	WRITE_ONCE(pgmap->nr_range, 0);
 	error = 0;
 	for (i = 0; i < nr_range; i++) {
 		error = pagemap_range(pgmap, &params, i, nid);
 		if (error)
 			break;
-		pgmap->nr_range++;
+		WRITE_ONCE(pgmap->nr_range, pgmap->nr_range + 1);
 	}
 
 	if (i < nr_range) {
 		memunmap_pages(pgmap);
-		pgmap->nr_range = nr_range;
+		WRITE_ONCE(pgmap->nr_range, nr_range);
 		return ERR_PTR(error);
 	}
 
@@ -413,6 +413,32 @@ struct dev_pagemap *get_dev_pagemap(unsigned long pfn)
 }
 EXPORT_SYMBOL_GPL(get_dev_pagemap);
 
+/**
+ * get_dev_pagemap_dying() - take a reference on the dev_pagemap for @pfn,
+ *                           even if teardown has started
+ * @pfn: page frame number to lookup page_map
+ *
+ * Unlike get_dev_pagemap(), this uses percpu_ref_tryget() so it succeeds
+ * while memunmap_pages() is still waiting for existing references (such as
+ * memory_failure_dev_pagemap() or another evicting inode) to drain, and
+ * returns NULL only once pgmap->ref has actually reached zero and all
+ * holders are gone.
+ */
+struct dev_pagemap *get_dev_pagemap_dying(unsigned long pfn)
+{
+	struct dev_pagemap *pgmap;
+	resource_size_t phys = PFN_PHYS(pfn);
+
+	rcu_read_lock();
+	pgmap = xa_load(&pgmap_array, PHYS_PFN(phys));
+	if (pgmap && !percpu_ref_tryget(&pgmap->ref))
+		pgmap = NULL;
+	rcu_read_unlock();
+
+	return pgmap;
+}
+EXPORT_SYMBOL_GPL(get_dev_pagemap_dying);
+
 void free_zone_device_folio(struct folio *folio)
 {
 	struct dev_pagemap *pgmap = folio->pgmap;
-- 
2.50.1 (Apple Git-155)

