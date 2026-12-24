Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104146;
	b=CxMdRMaDWT24OzWn8q8/Z/cQJc5u9SakV0cCBK8xie2QSKETwnoS3clSt4Xd3J9SjfBd
	 ztcC1mDwVs223z8q1WsqtZogSEafhhaq83sHZe9PkWnspcuLigQLdHazRBSVEBlM6eZhv
	 YcqsKyTDGvN99jwwoRgYsW9Zv3ErdtOd2LbD8SBcZ77S//zmSIKQrT4l2wp5X+9jF9xAI
	 zmEDBivgN4hQVtiMEn999ikA+nQhIKaAypOe3lUR0MftTEjXMq7IiEoS0SHH7q8/1UTZS
	 Nmze9gQVBm2FSr5S2De6xvcppgeKNxYgTfzgnIr6C6ZA4Ep+G2u/LY6BGGTs86UVf8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+r6eVDauuJry3q2jmWiOaUboNJw3x+GKWenz6kZkVPw=;
	b=w4SXpMcBDwfltONAyXaOqbhHrSt8gZmxthvS1QsvCriGV7LaL9+MpD6O4J3upiNjf3bH
	 zJdLde/lu+lbdljHL/uycxtcMyMYYa9LL67eSiAFN/yQef8rXvJa44E4qHv8fCww2FbJW
	 vCqi7TwkGKsB31/ICO0TOxRVyjPMgQf7CPZQGx06Fsh5NnGnuxlhk5SCjXMqEzcqmvB38
	 SGxn2vDsoIMPhn4aiVlVghSR/pKEKj8WCtUKXDBJyU/tGh7dxbai1TMql+nSpnzUpmfRP
	 LwU8DKBVWexaKC71KfBDv1gNvRNgW07HLcn86dUr90BZDsnVD0RZzrC/iKWx4LjZmDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suJCyJMN;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCDA606A31F
	for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 09:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suJCyJMN
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1aefd1bf74aso2425315c88.1
        for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 01:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104143; x=1798708943; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+r6eVDauuJry3q2jmWiOaUboNJw3x+GKWenz6kZkVPw=;
        b=suJCyJMN2qJB69L6tEYxNahlhH0kc/O1MMrbKRgB2Xvm1CdEtAao2H05Glorl/lXw8
         6G+SjaLdBpwXlF/snhsMeUJeC7wnzwjuH1LNC94JoySL0UJJcQ5dfVON5ZMijm+znSZa
         sM+BwrOsbEB71IkK5COuESSe/szl42Xs0+ysH1ZUPKn1SXgjFteHomlrkeJEu/4YWUcD
         +xkHlQvZl3X/v/FKq2C61784m0/86WJsQsa8Y2jacAKjrLpKUM9Y9b95Lu+fZFbYZG2n
         DbszHl9TO/fGNLdSCJykYcfOwJuKTomN6kdJvUTLq4VYOb68sLKC44Bggdb5ySgAnhDB
         zBZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104143; x=1798708943;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+r6eVDauuJry3q2jmWiOaUboNJw3x+GKWenz6kZkVPw=;
        b=Af2HNqGPbt54l5bGshA58+Rb5lC6SqcBIoCkL7Mz1l7cc+l7LDDlg9h8y3IY9VtZ/B
         ltskmI7cIdsgjArDETGZabp9xOjCNe4Eis5oLBPn1HtRNcRPQiSsn0cVH7V1iMIkCcdK
         5DC9DVQNUakREYSjRqXsktd67vTI8dFb+fsJMVo7PaJdoDoAdaAWPaBOQ4qaAVCMGCq0
         1Rlah0IoPyXIFT2dIBrFAbryO+tUz9ifZcj5HOogP68m+2O7hoWYW0DDOufB0Odxk6Cu
         XEwsucVRDfcgbZJIle2ZCLh1lepWNdI9liDpjbEV33ahPX6ATLeFKEmBo935vXfLD4PT
         oylQ==
X-Forwarded-Encrypted: i=1; AL+hErHw+sId0PmPrDjP/Sbr7auKuYBlzhM1jR4nt8mzy5JJwUAlzSF4RGtcjRV2Y1df4ZTgc8VBL0o=@lists.linux.dev
X-Gm-Message-State: AB4q+uE0L1eJddOlg9y9neBma6U1ORiFv1Tud4kKuXlTk/UzdoLKOaU/
	wkDKYppY12sMPkIAgaxrKvQW9DE4181LPMggvrcctGUnlt5R9WVCouPJ
X-Gm-Gg: AZFdTZdB9RfXWk8eTgeg1OvUSx5LiBVAmOFVJc2G/PzvmT/jA2AOhPznVHgTPWIPXYH
	GXXqJ+0zcRp8oWzt9qyYpP/EmNGix+Q7VaM2iQFX8GtJkvoC22IyGRRFJLPGP6YMm7Yy9lhRRYn
	hcWMHc5qX0QueTZUnkR4FftACFkgT1ybIE5FbnpVkT8wVwVn5evWEPM5IJANw4qF3J2OOjdNb4H
	tYR2DA7uYl4Ghl3FVPIgZ74Edc2S833LEb4UAiELQn4u4Jy+DbX8lqTzsbCHaVCiv3M+NxUkdga
	lxYvUFcMX3gtGKOvGezbrzf0qo1zk26XAX0HXZsVmSyBLpMVQjIwDvnqDUYKpZPBayJvlrwkenC
	eJRZZptrbmYPx5PB7lBUBHVIS7jXTBOKbRPLEY8z9rjTZEqfrmkAj/zQwuc+Vyx/26K8+jjL8Cz
	XR+fL6g77DA7uLBfHpHjcVdQHTB9WL2/7rrq9UoiuXaR/nIchQML0wmGWocG9FYnITn59YJ8arf
	HcwIfdPa4RE/rc4gRaBZ8cM2VERUf3pauuzZhOf09QNgkt6vN5KKzo/fENrSyoK2/9TwUZv3MLl
	PgBom/sZCAzueQH2+a3VYilPN6jrX1IgYgRBkdhkZj02FWrA6eNgTwSeTv42+df6+2+Ux8UotGP
	QW7nNdNhQ+4hT/74=
X-Received: by 2002:a05:701a:cc47:20b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1c9b9c975f9mr7783025c88.3.1798104142809;
        Thu, 24 Dec 2026 01:22:22 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46751396c88.9.2026.12.24.01.22.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 01:22:22 -0800 (PST)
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
Subject: [PATCH v10] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 17:22:16 +0800
Message-ID: <20261224092216.7588-1-zhuruofan.zrf@alibaba-inc.com>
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
eviction maple tree with an O(1) inline last-hit shortcut, neighbor
coalescing directly in the maple tree (so interleaved live lookups do
not fragment dead ranges), a coalescing inline dead-range batch (so
multi-device dead subsections do not drop xas_lock_irq() every 2 MiB),
gap-filling insertion that never overwrites live dev_pagemap entries,
and an OOM overflow slot without restarting the XArray walk.  Batch all
put_dev_pagemap() calls strictly outside xas_lock_irq().  Tag fsdev_dax
pagemaps with PGMAP_FSDEV_DAX (and PGMAP_FSDEV_REBOUND when probed
after a prior fsdev_dax unbind) published via smp_store_release() only
after devm_memremap_pages() and probe-time folio cleanup have
initialized all ranges and struct pages, and annotate concurrent
pgmap->flags and pgmap->nr_range accesses with READ_ONCE() and
WRITE_ONCE().  Register fsdev_clear_pgmap_state() immediately after
installing pgmap->ops/owner and before devm_memremap_pages() so both
probe failures (including on static devices) and devres LIFO unbind
clear pgmap->ops, pgmap->owner, and fsdev pgmap flags cleanly after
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

Serialize post-rebind fsdev_dax folio state updates between
dax_associate_entry(), dax_disassociate_entry(), and
dax_break_layout_final_fsdev() using cacheline-aligned striped spinlocks
hashed by pfn >> PMD_ORDER so compound PMD heads and tails serialize on
the same lock, acquiring the lock before resolving dax_to_folio(entry)
so head/tail transitions cannot tear.  Scope this serialization strictly
to post-unbind rebound devices via PGMAP_FSDEV_REBOUND,
DAXDEV_FSDEV_REBOUND, AS_FSDEV_DAX_REBOUND, a static key
(dax_fsdev_rebound), and an RCU-synchronized dax_fsdev_evicting flag in
its own padded cacheline: unrelated fsdev_dax devices bound before an
unbind (and unbinds without fsdev_dax rebind) remain permanently
lock-free and mutex-free.  When evictions do encounter a rebound
fsdev_dax pagemap, an idle-timer-held atomic reference keeps sequential
enter/exit lockless with zero mutex or timer churn, 0->1 transitions
wait in parallel via cond_synchronize_rcu() outside
dax_fsdev_evict_mutex, and dax_fsdev_evict_exit() is called before
sleeping on pinned folios so concurrent faults return to lock-free
execution.  Use plain spin_lock() with
lockdep_assert_held(&mapping->i_pages.xa_lock) for PREEMPT_RT
compatibility.  Annotate the concurrent FUSE dax_error accesses with
READ_ONCE() and WRITE_ONCE().

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---

Changes since v9:
- Scope RCU/spinlock eviction serialization strictly to post-unbind
  rebound fsdev_dax devices (PGMAP_FSDEV_REBOUND / DAXDEV_FSDEV_REBOUND /
  AS_FSDEV_DAX_REBOUND / dax_fsdev_rebound static key, sampled in
  fsdev_dax_probe() after devm_request_mem_region()), leaving unrelated
  fsdev_dax devices bound before an unbind and unbinds without fsdev_dax
  rebind permanently lock-free, mutex-free, and timer-free.
- Eliminate per-inode mutex, timer, and serialized synchronize_rcu()
  churn in dax_fsdev_evict_enter()/dax_fsdev_evict_exit(): hold a +1
  idle-timer reference in atomic dax_fsdev_evict_users so sequential
  evictions take a lockless atomic_inc_not_zero() / atomic_dec() fast
  path, release dax_fsdev_evict_mutex before cond_synchronize_rcu() via
  start_poll_synchronize_rcu() so concurrent waiters synchronize in
  parallel, and replace mod_delayed_work() with queue_delayed_work()
  re-armed only from dax_fsdev_evict_idle_fn() on activity.
- Coalesce dead/rejected ranges against both left (start - 1) and right
  (end + 1) neighbors directly in cache->mt via mas_walk() so interleaved
  live-device lookups overwriting cache->last do not fragment dead ranges
  into per-2MiB maple-tree slots.
- Add an inline coalescing dead_batch[8] in struct dax_evict_defer
  (consulted on lookup before get_dev_pagemap_dying()) so multi-device
  dead subsections batch across XA_CHECK_SCHED instead of dropping
  xas_lock_irq() on every 2 MiB subsection.

Changes since v8:
- Add get_dev_pagemap_dying() in mm/memremap.c using percpu_ref_tryget()
  and use it in dax_evict_fsdev_entry() so eviction still takes a pagemap
  reference while memunmap_pages() is draining existing holders (such as
  memory_failure_dev_pagemap() or another evicting inode) and only treats
  a pagemap as gone once pgmap->ref has actually reached zero.
- Gate post-unbind eviction RCU/lock serialization behind a static key
  with a delayed-work idle window, drop dax_fsdev_evict_exit() before
  sleeping in wait_page_idle_uninterruptible(), and isolate
  dax_fsdev_evicting in its own padded cacheline.
- Replace the manual sorted range array (krealloc_array() + memmove())
  with a per-eviction maple tree (mas_walk() O(log R) lookups with O(1)
  inline last-hit shortcut, gap-filling mtree_insert_range() that never
  overwrites live dev_pagemap entries, atomic-before-append live insertion
  with kvrealloc()/kvfree() for pgmaps[] and partial-live deduplication
  under transient OOM, and direct OOM handling without restarting the
  XArray walk).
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
- Unify fsdev teardown dispatch inside dax_break_layout_final() via
  mapping_fsdev_dax(inode->i_mapping), making dax_break_layout_final_fsdev()
  static in fs/dax.c and leaving fuse_evict_inode() unchanged.

Changes since v6:
- Replace lockdep_assert_irqs_disabled() with
  lockdep_assert_held(&mapping->i_pages.xa_lock) for PREEMPT_RT safety.
- Replace the global dax_fsdev_active static key with per-mapping flags
  so XFS, ext4, EROFS, and virtiofs never touch dax_folio_state_locks.
- Cache rejected pagemap ranges (and dead subsections) and batch deferred
  put_dev_pagemap() calls outside xas_lock_irq().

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
 drivers/dax/fsdev.c      |  103 +++-
 drivers/dax/super.c      |   30 +
 fs/dax.c                 | 1231 +++++++++++++++++++++++++++++++++++++-
 fs/fuse/backing.c        |    2 +-
 fs/fuse/ext_map.c        |    2 +-
 fs/fuse/inode.c          |    1 +
 include/linux/dax.h      |   34 ++
 include/linux/memremap.h |   12 +-
 include/linux/pagemap.h  |   22 +
 mm/memremap.c            |   36 +-
 10 files changed, 1436 insertions(+), 37 deletions(-)

diff --git a/drivers/dax/fsdev.c b/drivers/dax/fsdev.c
index 910665c..f1d08fc 100644
--- a/drivers/dax/fsdev.c
+++ b/drivers/dax/fsdev.c
@@ -10,6 +10,7 @@
 #include <linux/uio.h>
 #include <linux/fs.h>
 #include <linux/mm.h>
+#include <linux/sched.h>
 #include "dax-private.h"
 #include "bus.h"
 
@@ -125,21 +126,32 @@ static void fsdev_clear_ops(void *data)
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
+	WRITE_ONCE(pgmap->flags,
+		   pgmap->flags & ~(PGMAP_FSDEV_DAX | PGMAP_FSDEV_REBOUND));
+	if (was_published)
+		dax_fsdev_note_unbind();
+}
+
+static void fsdev_clear_dax_fsdev(void *data)
+{
+	set_dax_fsdev(data, false, false);
 }
 
 /*
@@ -191,27 +203,36 @@ static const struct dev_pagemap_ops fsdev_pagemap_ops = {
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
@@ -307,6 +328,8 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 	struct inode *inode;
 	u64 data_offset = 0;
 	struct cdev *cdev;
+	unsigned int flags;
+	bool rebound;
 	void *addr;
 	int rc, i;
 
@@ -330,6 +353,20 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
 	for (i = 0; i < dev_dax->nr_range; i++)
 		dev_dax->cached_size += range_len(&dev_dax->ranges[i].range);
 
+	/*
+	 * Sample whether any prior fsdev_dax unbind occurred AFTER reserving
+	 * the physical memory regions above: devm_release_mem_region() on
+	 * unbind runs strictly after fsdev_clear_pgmap_state() calls
+	 * dax_fsdev_note_unbind(), so any device reusing previously unbound
+	 * PFNs is guaranteed to see rebound == true, while unrelated devices
+	 * bound before an unbind remain lock-free.
+	 */
+	rebound = dax_fsdev_has_unbound();
+	set_dax_fsdev(dax_dev, true, rebound);
+	rc = devm_add_action_or_reset(dev, fsdev_clear_dax_fsdev, dax_dev);
+	if (rc)
+		return rc;
+
 	/*
 	 * Use MEMORY_DEVICE_FS_DAX without setting vmemmap_shift, leaving
 	 * folios at order-0. Unlike device.c (MEMORY_DEVICE_GENERIC), this
@@ -340,26 +377,36 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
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
+	flags = PGMAP_FSDEV_DAX;
+	if (rebound) {
+		dax_fsdev_note_rebind();
+		flags |= PGMAP_FSDEV_REBOUND;
+	}
+	/*
+	 * Publish PGMAP_FSDEV_DAX (and PGMAP_FSDEV_REBOUND if probing after a
+	 * prior unbind) after memremap_pages(), the probe sweep, and enabling
+	 * the rebound static key.  Pairs with smp_load_acquire() in
+	 * dax_evict_fsdev_entry().
+	 */
+	smp_store_release(&pgmap->flags, pgmap->flags | flags);
 
 	/* Detect whether the data is at a non-zero offset into the memory */
 	if (pgmap->range.start != dev_dax->ranges[0].range.start) {
diff --git a/drivers/dax/super.c b/drivers/dax/super.c
index c35a7a2..3a84cba 100644
--- a/drivers/dax/super.c
+++ b/drivers/dax/super.c
@@ -232,6 +232,10 @@ enum dax_device_flags {
 	DAXDEV_NOCACHE,
 	/* handle CPU fetch exceptions during reads */
 	DAXDEV_NOMC,
+	/* device is bound to the fsdev_dax driver */
+	DAXDEV_FSDEV,
+	/* fsdev_dax device probed after an earlier fsdev_dax unbind */
+	DAXDEV_FSDEV_REBOUND,
 };
 
 /**
@@ -422,6 +426,32 @@ void set_dax_nomc(struct dax_device *dax_dev)
 }
 EXPORT_SYMBOL_GPL(set_dax_nomc);
 
+void set_dax_fsdev(struct dax_device *dax_dev, bool fsdev, bool rebound)
+{
+	if (fsdev)
+		set_bit(DAXDEV_FSDEV, &dax_dev->flags);
+	else
+		clear_bit(DAXDEV_FSDEV, &dax_dev->flags);
+
+	if (fsdev && rebound)
+		set_bit(DAXDEV_FSDEV_REBOUND, &dax_dev->flags);
+	else
+		clear_bit(DAXDEV_FSDEV_REBOUND, &dax_dev->flags);
+}
+EXPORT_SYMBOL_GPL(set_dax_fsdev);
+
+bool dax_is_fsdev(struct dax_device *dax_dev)
+{
+	return dax_dev && test_bit(DAXDEV_FSDEV, &dax_dev->flags);
+}
+EXPORT_SYMBOL_GPL(dax_is_fsdev);
+
+bool dax_is_fsdev_rebound(struct dax_device *dax_dev)
+{
+	return dax_dev && test_bit(DAXDEV_FSDEV_REBOUND, &dax_dev->flags);
+}
+EXPORT_SYMBOL_GPL(dax_is_fsdev_rebound);
+
 /**
  * dax_set_ops - set the dax_operations for a dax_device
  * @dax_dev: the dax_device to configure
diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..6c9f4f0 100644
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
@@ -377,6 +388,177 @@ static void dax_folio_make_shared(struct folio *folio)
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
+static DEFINE_STATIC_KEY_FALSE(dax_fsdev_rebound);
+static atomic_t dax_fsdev_unbound_seen = ATOMIC_INIT(0);
+
+static DEFINE_MUTEX(dax_fsdev_evict_mutex);
+static atomic_t dax_fsdev_evict_users = ATOMIC_INIT(0);
+static atomic_t dax_fsdev_evict_seq = ATOMIC_INIT(0);
+static unsigned long dax_fsdev_evict_gp_state;
+static bool dax_fsdev_evict_gp_done;
+static int dax_fsdev_evict_last_seq;
+
+/*
+ * Keep the hot read-mostly eviction active flag in its own padded cacheline,
+ * isolated from dax_fsdev_evict_mutex and eviction tracking counters.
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
+static void dax_fsdev_evict_idle_fn(struct work_struct *work);
+static DECLARE_DELAYED_WORK(dax_fsdev_evict_idle_work,
+			    dax_fsdev_evict_idle_fn);
+
+static void dax_fsdev_evict_idle_fn(struct work_struct *work)
+{
+	int seq;
+
+	mutex_lock(&dax_fsdev_evict_mutex);
+	seq = atomic_read(&dax_fsdev_evict_seq);
+	if (seq != dax_fsdev_evict_last_seq) {
+		dax_fsdev_evict_last_seq = seq;
+		queue_delayed_work(system_dfl_wq, &dax_fsdev_evict_idle_work,
+				   msecs_to_jiffies(DAX_FSDEV_EVICT_IDLE_MS));
+		mutex_unlock(&dax_fsdev_evict_mutex);
+		return;
+	}
+
+	/*
+	 * Reclaim the idle-timer's +1 reference (1 -> 0) once no eviction is
+	 * active.  If another eviction is still active (users > 1) or entered
+	 * concurrently, stay active and re-check after the next idle window.
+	 */
+	if (atomic_cmpxchg(&dax_fsdev_evict_users, 1, 0) != 1) {
+		dax_fsdev_evict_last_seq = atomic_read(&dax_fsdev_evict_seq);
+		queue_delayed_work(system_dfl_wq, &dax_fsdev_evict_idle_work,
+				   msecs_to_jiffies(DAX_FSDEV_EVICT_IDLE_MS));
+		mutex_unlock(&dax_fsdev_evict_mutex);
+		return;
+	}
+
+	WRITE_ONCE(dax_fsdev_evict_gp_done, false);
+	WRITE_ONCE(dax_fsdev_evicting.active, false);
+	mutex_unlock(&dax_fsdev_evict_mutex);
+}
+
+/*
+ * Record that a published fsdev_dax pagemap has been unbound.  Any subsequent
+ * fsdev_dax probe that reserves memory after this point may reuse previously
+ * unbound PFNs and marks its dax_device/pagemap as rebound; unrelated devices
+ * bound before the unbind remain permanently lock-free and mutex-free.
+ */
+void dax_fsdev_note_unbind(void)
+{
+	atomic_set_release(&dax_fsdev_unbound_seen, 1);
+}
+EXPORT_SYMBOL_GPL(dax_fsdev_note_unbind);
+
+bool dax_fsdev_has_unbound(void)
+{
+	return atomic_read_acquire(&dax_fsdev_unbound_seen) != 0;
+}
+EXPORT_SYMBOL_GPL(dax_fsdev_has_unbound);
+
+void dax_fsdev_note_rebind(void)
+{
+	if (!static_branch_unlikely(&dax_fsdev_rebound))
+		static_branch_enable(&dax_fsdev_rebound);
+}
+EXPORT_SYMBOL_GPL(dax_fsdev_note_rebind);
+
+/*
+ * Enable PMD-bucket spinlock serialization for rebound AS_FSDEV_DAX_REBOUND
+ * faults and disassociations before an eviction inspects live folios on a
+ * PGMAP_FSDEV_REBOUND pagemap.
+ *
+ * The idle timer holds a +1 reference in dax_fsdev_evict_users across the
+ * idle window so sequential evictions take the lockless atomic_inc_not_zero()
+ * fast path with zero mutex and zero timer operations.  On 0->1 transitions,
+ * dax_fsdev_evict_mutex is released before cond_synchronize_rcu() so
+ * concurrent evictions wait in parallel without blocking on the mutex.
+ */
+static void dax_fsdev_evict_enter(void)
+{
+	unsigned long gp_state;
+
+	if (atomic_inc_not_zero(&dax_fsdev_evict_users)) {
+		atomic_inc(&dax_fsdev_evict_seq);
+		/* Pairs with smp_store_release() after cond_synchronize_rcu(). */
+		if (likely(smp_load_acquire(&dax_fsdev_evict_gp_done)))
+			return;
+		mutex_lock(&dax_fsdev_evict_mutex);
+		goto wait_locked;
+	}
+
+	mutex_lock(&dax_fsdev_evict_mutex);
+	if (atomic_inc_not_zero(&dax_fsdev_evict_users)) {
+		atomic_inc(&dax_fsdev_evict_seq);
+wait_locked:
+		/* Pairs with smp_store_release() after cond_synchronize_rcu(). */
+		if (smp_load_acquire(&dax_fsdev_evict_gp_done)) {
+			mutex_unlock(&dax_fsdev_evict_mutex);
+			return;
+		}
+		gp_state = dax_fsdev_evict_gp_state;
+		mutex_unlock(&dax_fsdev_evict_mutex);
+		goto wait_gp;
+	}
+
+	WRITE_ONCE(dax_fsdev_evict_gp_done, false);
+	WRITE_ONCE(dax_fsdev_evicting.active, true);
+	/* Ensure active == true is visible before polling the RCU GP. */
+	smp_mb();
+	gp_state = start_poll_synchronize_rcu();
+	dax_fsdev_evict_gp_state = gp_state;
+	dax_fsdev_evict_last_seq = atomic_inc_return(&dax_fsdev_evict_seq);
+	/* 1 for this caller + 1 held by dax_fsdev_evict_idle_work. */
+	atomic_set_release(&dax_fsdev_evict_users, 2);
+	queue_delayed_work(system_dfl_wq, &dax_fsdev_evict_idle_work,
+			   msecs_to_jiffies(DAX_FSDEV_EVICT_IDLE_MS));
+	mutex_unlock(&dax_fsdev_evict_mutex);
+
+wait_gp:
+	cond_synchronize_rcu(gp_state);
+	/* Publish completed GP to lockless fast-path readers. */
+	smp_store_release(&dax_fsdev_evict_gp_done, true);
+}
+
+static void dax_fsdev_evict_exit(void)
+{
+	/* Order all folio accesses before dropping the eviction reference. */
+	smp_mb__before_atomic();
+	atomic_dec(&dax_fsdev_evict_users);
+}
+
 /**
  * dax_folio_reset_order - Reset a compound DAX folio to order-0 pages
  * @folio: The folio to reset
@@ -414,8 +596,9 @@ int dax_folio_reset_order(struct folio *folio)
 	}
 
 	folio_reset_order(folio);
+	ClearPageHead(&folio->page);
 
-	for (int i = 0; i < (1UL << order); i++) {
+	for (int i = 1; i < (1UL << order); i++) {
 		struct page *page = folio_page(folio, i);
 		struct folio *f = (struct folio *)page;
 
@@ -478,11 +661,24 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
 				unsigned long address, bool shared)
 {
 	unsigned long size = dax_entry_size(entry), index;
+	spinlock_t *lock = NULL;
+	bool in_rcu = false;
 	struct folio *folio;
 
 	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
 		return;
 
+	if (unlikely(static_branch_unlikely(&dax_fsdev_rebound) &&
+		     mapping_fsdev_rebound(mapping))) {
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
@@ -499,18 +695,41 @@ static void dax_associate_entry(void *entry, struct address_space *mapping,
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
 
+	if (unlikely(static_branch_unlikely(&dax_fsdev_rebound) &&
+		     mapping_fsdev_rebound(mapping))) {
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
@@ -995,6 +1214,1001 @@ int dax_break_layout(struct inode *inode, loff_t start, loff_t end,
 }
 EXPORT_SYMBOL_GPL(dax_break_layout);
 
+#define DAX_PGMAP_CACHE_INLINE	4
+#define DAX_PGMAP_PUT_BATCH	8
+#define DAX_PGMAP_DEAD_BATCH	8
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
+struct dax_dead_range {
+	unsigned long start;
+	unsigned long end;
+	unsigned long pfn;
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
+	struct dax_dead_range dead[DAX_PGMAP_DEAD_BATCH];
+	unsigned int nr_dead;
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
+	 * Neighbor coalescing: if [start, end] is completely empty in @mt,
+	 * check adjacent left (start - 1) and right (end + 1) slots directly
+	 * in @mt so interleaved live-device lookups overwriting @cache->last
+	 * never defeat dead-range coalescing.  Because [start, end] is
+	 * verified empty and any merged neighbor is verified
+	 * DAX_PGMAP_REJECTED, mtree_store_range() can never overwrite a live
+	 * dev_pagemap.
+	 */
+	if (cache->mt_populated) {
+		MA_STATE(mas, &cache->mt, start, start);
+		void *existing;
+
+		rcu_read_lock();
+		existing = mas_walk(&mas);
+		rcu_read_unlock();
+
+		if (!existing && mas.last >= end) {
+			unsigned long m_start = start;
+			unsigned long m_end = end;
+
+			if (start > 0) {
+				MA_STATE(lmas, &cache->mt,
+					 start - 1, start - 1);
+				void *left;
+
+				rcu_read_lock();
+				left = mas_walk(&lmas);
+				rcu_read_unlock();
+
+				if (left == DAX_PGMAP_REJECTED)
+					m_start = lmas.index;
+			}
+			if (end < ULONG_MAX) {
+				MA_STATE(rmas, &cache->mt, end + 1, end + 1);
+				void *right;
+
+				rcu_read_lock();
+				right = mas_walk(&rmas);
+				rcu_read_unlock();
+
+				if (right == DAX_PGMAP_REJECTED)
+					m_end = rmas.last;
+			}
+
+			if (m_start != start || m_end != end) {
+				if (!mtree_store_range(&cache->mt, m_start,
+						       m_end,
+						       DAX_PGMAP_REJECTED,
+						       GFP_KERNEL)) {
+					cache->last = (struct dax_pfn_range) {
+						.start = m_start,
+						.end = m_end,
+						.val = DAX_PGMAP_REJECTED,
+					};
+					cache->last_valid = true;
+					return;
+				}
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
+static bool dax_evict_defer_has_dead(const struct dax_evict_defer *defer,
+				     unsigned long pfn)
+{
+	unsigned int i;
+
+	for (i = 0; i < defer->nr_dead; i++) {
+		if (pfn >= defer->dead[i].start && pfn <= defer->dead[i].end)
+			return true;
+	}
+	return false;
+}
+
+#ifdef PAGES_PER_SUBSECTION
+static void dax_evict_record_dead(struct dax_pgmap_cache *cache,
+				  struct dax_evict_defer *defer,
+				  unsigned long start, unsigned long end,
+				  unsigned long pfn)
+{
+	unsigned int i = 0;
+
+	if (dax_pgmap_cache_try_inline_rejected(cache, start, end))
+		return;
+
+	while (i < defer->nr_dead) {
+		if (!dax_pfn_ranges_touch(defer->dead[i].start,
+					  defer->dead[i].end, start, end)) {
+			i++;
+			continue;
+		}
+		start = min(start, defer->dead[i].start);
+		end = max(end, defer->dead[i].end);
+		defer->dead[i] = defer->dead[--defer->nr_dead];
+		i = 0;
+	}
+
+	defer->dead[defer->nr_dead++] = (struct dax_dead_range) {
+		.start = start,
+		.end = end,
+		.pfn = pfn,
+	};
+}
+#endif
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
+	bool is_rebound;
+
+	if (dax_pgmap_cache_lookup(cache, pfn, &pgmap)) {
+		if (!pgmap)
+			return DAX_FSDEV_EVICT_DONE;
+	} else {
+		unsigned long start, end;
+		bool is_fsdev;
+
+		if (dax_evict_defer_has_dead(defer, pfn))
+			return DAX_FSDEV_EVICT_DONE;
+
+		pgmap = get_dev_pagemap_dying(pfn);
+		if (!pgmap) {
+#ifdef PAGES_PER_SUBSECTION
+			start = SUBSECTION_ALIGN_DOWN(pfn);
+			end = start + PAGES_PER_SUBSECTION - 1;
+			dax_evict_record_dead(cache, defer, start, end, pfn);
+#endif
+			return DAX_FSDEV_EVICT_DONE;
+		}
+		/*
+		 * Acquire PGMAP_FSDEV_DAX (and PGMAP_FSDEV_REBOUND) published
+		 * with smp_store_release() in fsdev_dax_probe() after
+		 * memremap_pages() and probe-time folio reset have initialized
+		 * all ranges and struct pages.  Defer put_dev_pagemap() until
+		 * after xas_unlock_irq().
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
+	is_rebound = !!(READ_ONCE(pgmap->flags) & PGMAP_FSDEV_REBOUND);
+	if (unlikely(!evict_entered && is_rebound))
+		return DAX_FSDEV_EVICT_NEED_SYNC;
+
+	/*
+	 * When touching a post-unbind rebound fsdev_dax pagemap, serialize
+	 * against concurrent fsdev_dax folio state updates on the same
+	 * PMD-aligned PFN bucket (e.g. a new owner after rebind).  Resolve
+	 * folio inside the lock so head/tail transitions cannot tear.
+	 */
+	lockdep_assert_held(&mapping->i_pages.xa_lock);
+	if (unlikely(is_rebound)) {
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
+	unsigned int i;
+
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
+	for (i = 0; i < defer->nr_dead; i++)
+		dax_pgmap_cache_add_rejected_range(cache, defer->dead[i].start,
+						   defer->dead[i].end,
+						   defer->dead[i].pfn);
+	defer->nr_dead = 0;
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
+			    defer.nr_dead == DAX_PGMAP_DEAD_BATCH ||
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
@@ -1002,6 +2216,11 @@ void dax_break_layout_final(struct inode *inode)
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
@@ -1097,6 +2316,16 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
 		void *old;
 
+		if (unlikely(!dax_is_zero_entry(new_entry) &&
+			     !mapping_fsdev_dax(mapping) &&
+			     dax_is_fsdev(iter->iomap.dax_dev)))
+			mapping_set_fsdev_dax(mapping);
+		if (unlikely(static_branch_unlikely(&dax_fsdev_rebound) &&
+			     !dax_is_zero_entry(new_entry) &&
+			     !mapping_fsdev_rebound(mapping) &&
+			     dax_is_fsdev_rebound(iter->iomap.dax_dev)))
+			mapping_set_fsdev_rebound(mapping);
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
index 2e0797e..a4108ad 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -58,6 +58,9 @@ bool dax_synchronous(struct dax_device *dax_dev);
 void set_dax_nocache(struct dax_device *dax_dev);
 void set_dax_nomc(struct dax_device *dax_dev);
 void set_dax_synchronous(struct dax_device *dax_dev);
+void set_dax_fsdev(struct dax_device *dax_dev, bool fsdev, bool rebound);
+bool dax_is_fsdev(struct dax_device *dax_dev);
+bool dax_is_fsdev_rebound(struct dax_device *dax_dev);
 size_t dax_recovery_write(struct dax_device *dax_dev, pgoff_t pgoff,
 		void *addr, size_t bytes, struct iov_iter *i);
 /*
@@ -109,6 +112,21 @@ static inline void set_dax_nomc(struct dax_device *dax_dev)
 static inline void set_dax_synchronous(struct dax_device *dax_dev)
 {
 }
+
+static inline void set_dax_fsdev(struct dax_device *dax_dev, bool fsdev,
+				 bool rebound)
+{
+}
+
+static inline bool dax_is_fsdev(struct dax_device *dax_dev)
+{
+	return false;
+}
+
+static inline bool dax_is_fsdev_rebound(struct dax_device *dax_dev)
+{
+	return false;
+}
 static inline bool daxdev_mapping_supported(const struct vm_area_desc *desc,
 					    const struct inode *inode,
 					    struct dax_device *dax_dev)
@@ -151,6 +169,9 @@ int fs_dax_get(struct dax_device *dax_dev, void *holder,
 int dax_writeback_mapping_range(struct address_space *mapping,
 		struct dax_device *dax_dev, struct writeback_control *wbc);
 int dax_folio_reset_order(struct folio *folio);
+void dax_fsdev_note_unbind(void);
+bool dax_fsdev_has_unbound(void);
+void dax_fsdev_note_rebind(void);
 
 dax_entry_t dax_lock_folio(struct folio *folio);
 void dax_unlock_folio(struct folio *folio, dax_entry_t cookie);
@@ -174,6 +195,19 @@ static inline int dax_writeback_mapping_range(struct address_space *mapping,
 	return -EOPNOTSUPP;
 }
 
+static inline void dax_fsdev_note_unbind(void)
+{
+}
+
+static inline bool dax_fsdev_has_unbound(void)
+{
+	return false;
+}
+
+static inline void dax_fsdev_note_rebind(void)
+{
+}
+
 static inline dax_entry_t dax_lock_folio(struct folio *folio)
 {
 	if (IS_DAX(folio->mapping->host))
diff --git a/include/linux/memremap.h b/include/linux/memremap.h
index e3c2ccf..77a85be 100644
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
@@ -109,6 +111,8 @@ struct dev_pagemap_ops {
 };
 
 #define PGMAP_ALTMAP_VALID	(1 << 0)
+#define PGMAP_FSDEV_DAX		BIT(1)
+#define PGMAP_FSDEV_REBOUND	BIT(2)
 
 /**
  * struct dev_pagemap - metadata for ZONE_DEVICE mappings
@@ -153,7 +157,7 @@ static inline bool pgmap_has_memory_failure(struct dev_pagemap *pgmap)
 
 static inline struct vmem_altmap *pgmap_altmap(struct dev_pagemap *pgmap)
 {
-	if (pgmap->flags & PGMAP_ALTMAP_VALID)
+	if (READ_ONCE(pgmap->flags) & PGMAP_ALTMAP_VALID)
 		return &pgmap->altmap;
 	return NULL;
 }
@@ -231,6 +235,7 @@ void memunmap_pages(struct dev_pagemap *pgmap);
 void *devm_memremap_pages(struct device *dev, struct dev_pagemap *pgmap);
 void devm_memunmap_pages(struct device *dev, struct dev_pagemap *pgmap);
 struct dev_pagemap *get_dev_pagemap(unsigned long pfn);
+struct dev_pagemap *get_dev_pagemap_dying(unsigned long pfn);
 bool pgmap_pfn_valid(struct dev_pagemap *pgmap, unsigned long pfn);
 
 unsigned long memremap_compat_align(void);
@@ -284,6 +289,11 @@ static inline struct dev_pagemap *get_dev_pagemap(unsigned long pfn)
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
index 73af18a..3c16c94 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -209,6 +209,8 @@ enum mapping_flags {
 	AS_WRITEBACK_MAY_DEADLOCK_ON_RECLAIM = 9,
 	AS_KERNEL_FILE = 10,	/* mapping for a fake kernel file that shouldn't
 				   account usage to user cgroups */
+	AS_FSDEV_DAX = 11,	/* mapping backed by an unbindable fsdev_dax */
+	AS_FSDEV_DAX_REBOUND = 12, /* mapping faulted on post-unbind fsdev_dax */
 	/* Bits 16-25 are used for FOLIO_ORDER */
 	AS_FOLIO_ORDER_BITS = 5,
 	AS_FOLIO_ORDER_MIN = 16,
@@ -344,6 +346,26 @@ static inline bool mapping_writeback_may_deadlock_on_reclaim(const struct addres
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
+static inline void mapping_set_fsdev_rebound(struct address_space *mapping)
+{
+	set_bit(AS_FSDEV_DAX_REBOUND, &mapping->flags);
+}
+
+static inline bool mapping_fsdev_rebound(const struct address_space *mapping)
+{
+	return test_bit(AS_FSDEV_DAX_REBOUND, &mapping->flags);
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

