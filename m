Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113499;
	b=Cf2TxORIY1y6UJw44nHWs31LaYJzNtsZSYxaNcSzv//kJcG29SjnbuLLMUSscxSlfWrk
	 drL6jCAMtUsfHf48ypDlcMk/BNmyrvCWJhKaSzwCPmvWgfPggG2MBOu1WAlJDTuZp9vpt
	 IoNiPwGvzbyICb4lyRfSzkfnVDEhX0xPbsuyGG/lNWuANlRfTKbvZ2KmX5OMWVv91kqu/
	 DmwXkZvhS1GKcTzEJ8k1uV8NZxvKTOsa0Ns1hvIVQYxB5P4Ev6alFmj137fRd6p03ePgn
	 uylpQk3cBZjVdYCqqNIxnQwGuHmlJPbM+1gT5RvmHFrkD984p4Di4SZAtF7gj12aUFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXXYd0iv0bQCwMdDsGeU9CUqXa2/Zfj6Yum+u8QI2Rw=;
	b=a1Y65qEcnIjaF5gULgjHquXMbM4gW2FPQ7arEeR9Aq6s2/if7HMYlaq47T0rkD20TJuA
	 UNZGAiuyz03KlRP9vcp4BdEQvX2IFe8L4wzVtD1Pd/IB/SMbzhkXcJqsYKjoqSy5+c1rT
	 GrG318QvPnR6iQzprW5tkAr10alLKMNgekCuVczEe1diy5hgNZY3BU5C4bnYYkUR/IxNB
	 bS5D9gEvGQUsrBuzqjwDGFzj4LBr1ptlEvroei4NJ4ZRz8eUtYb6mDyCtpyD9r2HqqFAN
	 ViPSNN4X1ed1SzOiZFwfaWbFdwHyH1F1KEV4n5u/ZZ/5St0ObdYlWyBSMqRbjAZeO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtW7MeqF;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74435606A324
	for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 11:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74435606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtW7MeqF
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso5507508eec.1
        for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 03:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113497; x=1798718297; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXXYd0iv0bQCwMdDsGeU9CUqXa2/Zfj6Yum+u8QI2Rw=;
        b=VtW7MeqFZ1OTFlab48Y7PgquMlRrRsrZOWthEM8j76wV3AhR5z0fknxzaydz9MXzXM
         ij7VQOZxBrRjTnfkCscHH8wf3NN2BEwwdFP2QcQw8RFVr3QeX74AU/3ZQ09ZwGWcgyfL
         3m45ia1Ib/MTDXtWjV3kP12CU202sbaAu5iHXLPXMzWsON42L7POjywJ7KsCq9+ydnw9
         ymC+jOm74yi/tw3kveG2U73xtSPy5yTXmNJl8f3ixCPyrNMuDPUYL6qFBOHl/SN3MFAG
         tZwSE05KcXRKqYo2oUuGnH/cvjCJioUdbvu1/Jin0nK8qtPW2IoeqUMCXGrkU/nnnC/6
         O3TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113497; x=1798718297;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXXYd0iv0bQCwMdDsGeU9CUqXa2/Zfj6Yum+u8QI2Rw=;
        b=JOSoUVurBDCWE1pbAPzSDz0irMIbYBMT9KvEQJAUZ6vS/oR3BRs+OnZyKz46jxPVZS
         JDsI0ixO+ahaB4uiZo3SFmi/cB8SJvOnHhVADIH4kIQRUioTJWcPMrMERl0WHIqSVEV0
         yE0cTrSEx/a17p7f1U6IVuMfO/i2L8er1fmOaTCj8reS54uz+rZMTz+375G6O4DT8W/8
         euEpTAPDaoACyP+Rk0cu7K7AqneZ4SCtkvyd2017dxjo6QRFu9yDBc3JSDrbAikmFjae
         +K/dJh4E3BWLgS+1opxNRJsy0aNeNdC+5KKyP995b7YbFIU6Srbf6rzrxazceTsP3624
         jbIg==
X-Forwarded-Encrypted: i=1; AL+hErH/ygmgstCYXDJvBtj4Fii7Z+6rqiDFwlly6NeEmzWatzMJw1VxDMIkJCeYZ8lwA97Xl6xT4FA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFb61hdAf/7ROwl3MI7SVOzyUqVSypqp/Vn4BWT49/+GSXahoTb
	TAZtcl3YUolNC/2PMpKZNyRLPlrgibZkJIuTpJIFS6dD3qNbfScp8MYV
X-Gm-Gg: AZFdTZdVN35N/GS/vWdvYTQ4FvwPFuxgCA8tnEWwT89jN6fgudTXdtEyNpdwlQayBEQ
	ibsGiAwzSq0GUhzEG7JGHYfdZHA4OaXPyqr/SzUqurEf3N8v6UeaL/i+cB46E8AJeVHEeqBM7FW
	r42H6YlhlFiFKwGs2qZX0IDDRB0sUxsmlFirg0BMtfqw5Qik/b+W0Oz/me1+swm/gaOYh+Z66UI
	Od4bWrhDB/ElrAbjNa5nnKGAOAUGdFdEsgGvulSk6MkPPvEJD+7kbQ/IuWCR7ULFalXyrHRB12k
	sQO7+D8kxyOO6y4hQ3wEhres/lD0MGVCmL0fGbMePaWwujISkDDaeVNnvcOCctjfW7mZMk8WmPE
	ivh7K97t0bhSoaGrRRDZroyNOdNsmvUZae0MlxTJcrX1oSjVyJfm7hB/qf3/YR5Mo9XSD+Yw3UU
	iJBjBm2ho65JnKW/tz807O8bZgGaIjrdG2F1OCnKUs4mMVD4uysmE2LuLr5VkPkQknOOfXhY2OV
	Q6o//ZPhM4d/XuiTctUN1t/CtqSF6vWlwir2y336H43zKN5GK39SIorZ+wM/2zbTSBq8iNRC/5n
	A+6sbdIg1kxFaVSVTBtI1xo5DH3aelUJ5XO5DjTq8f37vgk/opupvXiPmJfJ47eczo4azVgVf1P
	olmAaG83LwcvgUJsRMTWaw+3S270UegEeMv2I
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38b277ec329mr11315799eec.22.1798113496984;
        Thu, 24 Dec 2026 03:58:16 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm54632427c88.8.2026.12.24.03.58.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 03:58:16 -0800 (PST)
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
Subject: [PATCH v12] fuse: revoke extmap DAX mappings on device removal
Date: Thu, 24 Dec 2026 19:58:11 +0800
Message-ID: <20261224115811.91895-1-zhuruofan.zrf@alibaba-inc.com>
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

When an fsdev DAX device backing a FUSE extent-map inode is unbound,
kill_dax() notifies the FUSE holder with MF_MEM_PRE_REMOVE before
fsdev_clear_folio_state() and memunmap_pages() tear down the dev_pagemap
and free its vmemmap.  Currently fuse_dax_notify_failure() only sets
fb->dax_error = true and returns, leaving active user VMAs, GUP pins,
in-flight faults, and DAX XArray entries pointing at the torn-down
device.  When those inodes are later evicted via fuse_evict_inode() ->
dax_break_layout_final(), walking the stale DAX entries dereferences the
released vmemmap.  The same stale-entry problem occurs if a DAX device
backing is closed via fuse_backing_close_64() while closed-but-cached
inodes still hold DAX entries, detaching the dax_device holder before a
subsequent unbind.

Fix both the DAX holder teardown lifecycle and FUSE extmap-DAX
revocation so mappings are revoked per backing device while vmemmap is
still alive:

1. In drivers/dax/super.c, protect holder_ops and holder_data with a
   short-held leaf spinlock (holder_lock), a per-device active callback
   counter (holder_notify_active), and a DAXDEV_REMOVING flag instead
   of holding global dax_srcu across ->notify_failure():
   - dax_holder_notify_failure() snapshots holder_ops and increments
     holder_notify_active under holder_lock, then calls
     ->notify_failure() with no lock and no global dax_srcu held.  Slow
     holder revocations no longer stall synchronize_srcu(&dax_srcu) for
     unrelated DAX devices, and callbacks (such as XFS freeze_super()
     taking sb->s_umount) cannot invert against mount-time locks.
   - fs_put_dax() clears holder_ops first under holder_lock while
     keeping holder_data intact until wait_var_event() drains
     holder_notify_active (or kill_dax() clears holder_data after
     draining), then clears holder_data only if it still matches
     @holder so a late put after kill_dax() + run_dax() cannot clobber
     a new holder or trigger WARN_ON().
   - kill_dax() sets DAXDEV_REMOVING under holder_lock before notifying
     and clears holder_ops, drains holder_notify_active, and clears
     holder_data afterward; fs_dax_get() and fs_dax_get_by_bdev() reject
     attaching once DAXDEV_REMOVING is set.
2. In fs/fuse/, track extmap-DAX inodes per FUSE_BACKING_DAXDEV via a
   separate struct fuse_dax_backing allocated only for DAX device
   backings (keeping struct fuse_backing in kmalloc-96 at 88 bytes with
   dax_error on cacheline 0 away from count on cacheline 1, and guarding
   all DAX tracking fields on fuse_inode, fuse_conn, and fuse_mount with
   CONFIG_FUSE_PASSTHROUGH && CONFIG_FS_DAX for zero overhead when
   CONFIG_FS_DAX=n):
   - Deduplicate each FUSE_BACKING_EXTMAP's unique DAX devices once in
     fuse_ext_map_finish() (zero extra allocation for single-device
     extmaps).  Single-device inodes attach with zero allocations to
     dax->inodes; multi-device or backing-switched inodes pre-allocate
     per-(inode, dax) refs before fi->lock and commit atomically under
     fi->lock -> fc->dax_inodes_lock only after -EBUSY / -ETXTBSY
     validation succeeds (with an O(1) lockless fast path on matching
     reopens).
   - fuse_ext_map_dax_revoke() walks only the failing backing's
     dax->inodes and dax->shared_refs in O(N), revoking exact byte
     ranges for striped non-cyclic and cyclic extmaps (using populated
     XArray scanning after a filemap_invalidate_lock barrier) so healthy
     sibling devices take zero TLB shootdowns and cannot livelock
     revocation.
3. Drop fc->killsb before breaking layouts using per-mount
   fm->dax_revoke_active waited on by fuse_sb_destroy() outside
   fc->killsb after setting fm->dax_unmounting (following
   fuse_conn_destroy()), avoiding fc->killsb deadlocks with
   fuse_notify_*() / fuse_send_destroy() while preventing busy inodes in
   evict_inodes().  Break layouts via dax_break_layout() with
   fuse_wait_dax_page() dropping filemap_invalidate_lock() across
   schedule() (plus an uninterruptible 1-jiffy retry on
   signal_pending()) to prevent multi-page GUP deadlocks while keeping
   the final unmap and dax_delete_mapping_range() serialized against
   concurrent faults.
4. Defer published FUSE_BACKING_DAXDEV revocation and fs_put_dax() onto
   a dedicated WQ_UNBOUND workqueue (fuse_dax_wq, destroyed before
   rcu_barrier() in fuse_fs_cleanup()) using refcount_dec_and_lock() on
   fuse_dax_free_lock.  Pin THIS_MODULE on fs_dax_get() success and run
   fs_put_dax() before fuse_conn_put() and module_put(THIS_MODULE) (with
   WRITE_ONCE(dax->fc, NULL) on zero-count conn teardown and RCU-guarded
   conn lookup in fuse_dax_notify_failure()) to prevent both fuse_conn
   UAF and module-unload UAF on CONFIG_FUSE_FS=m.  Wait interruptibly on
   reopen -EBUSY and fuse_backing_close_64(), flush connection frees on
   final unmount, check waitqueue_active() under fc->dax_inodes_lock on
   separated cachelines, and move fuse_backing_put() outside fi->lock in
   fuse_inode_uncached_io_start().

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
Changes since v11:
- Scope revocation per FUSE_BACKING_DAXDEV instead of connection-wide:
  deduplicate each extmap's unique DAX backings once in
  fuse_ext_map_finish(), track single-device inodes on dax->inodes
  (zero-allocation O(1) fast path) and multi-device inodes via
  pre-allocated per-(inode, dax) refs committed atomically under
  fi->lock -> fc->dax_inodes_lock after -EBUSY/-ETXTBSY validation, and
  revoke only affected byte ranges for striped non-cyclic and cyclic
  extmaps (with overflow-safe u64 offset arithmetic).
- Replace global dax_srcu hold across ->notify_failure() in
  drivers/dax/super.c with a leaf spinlock (holder_lock) +
  atomic_t holder_notify_active + wait_var_event() + DAXDEV_REMOVING
  (cleared at the end of kill_dax() and on dax_dev_get() I_NEW slab
  reuse) so slow revocations do not stall unrelated DAX devices, XFS
  freeze_super() cannot invert against mount-time sb->s_umount, and late
  fs_put_dax() after kill_dax()+run_dax() cannot clobber a new holder.
- Pin THIS_MODULE while a DAX holder is registered, run fs_put_dax()
  before fuse_conn_put() and module_put(THIS_MODULE) in
  fuse_backing_dax_free_work(), clear dax->fc on zero-refconn teardown,
  and guard fuse_dax_notify_failure()'s fc lookup with rcu_read_lock(),
  eliminating both fuse_conn UAF and CONFIG_FUSE_FS=m unload UAF.
- Drop fc->killsb before fuse_ext_map_dax_break_range() using per-mount
  fm->dax_revoke_active waited on by fuse_sb_destroy() outside fc->killsb,
  close reopen TOCTOU with refcount_dec_and_lock(), wait interruptibly
  on reopen -EBUSY and fuse_backing_close_64(), flush connection frees on
  final unmount, make revocation walks O(N), gate wakeups with
  waitqueue_active() on separated cachelines, keep struct fuse_backing
  in kmalloc-96 with dax_error on cacheline 0, and guard all DAX fields
  with CONFIG_FUSE_PASSTHROUGH && CONFIG_FS_DAX.

 drivers/dax/super.c | 202 +++++++-----
 fs/fuse/backing.c   | 275 +++++++++++++++-
 fs/fuse/ext_map.c   | 752 +++++++++++++++++++++++++++++++++++++++++++-
 fs/fuse/fuse_i.h    | 165 ++++++++++
 fs/fuse/inode.c     |  61 +++-
 fs/fuse/iomode.c    |  83 ++++-
 6 files changed, 1421 insertions(+), 117 deletions(-)

diff --git a/drivers/dax/super.c b/drivers/dax/super.c
index c35a7a2..050a54c 100644
--- a/drivers/dax/super.c
+++ b/drivers/dax/super.c
@@ -13,6 +13,7 @@
 #include <linux/dax.h>
 #include <linux/fs.h>
 #include <linux/cacheinfo.h>
+#include <linux/wait_bit.h>
 #include "dax-private.h"
 #include "bus.h"
 
@@ -23,6 +24,8 @@
  * @private: dax driver private data
  * @flags: state and boolean properties
  * @ops: operations for this device
+ * @holder_lock: protects holder_data, holder_ops, and holder state transitions
+ * @holder_notify_active: count of in-flight ->notify_failure() callbacks
  * @holder_data: holder of a dax_device: could be filesystem or mapped device
  * @holder_ops: operations for the inner holder
  */
@@ -32,10 +35,27 @@ struct dax_device {
 	void *private;
 	unsigned long flags;
 	const struct dax_operations *ops;
+	spinlock_t holder_lock; /* protects holder_data/ops & DAXDEV_REMOVING */
+	atomic_t holder_notify_active;
 	void *holder_data;
 	const struct dax_holder_operations *holder_ops;
 };
 
+enum dax_device_flags {
+	/* !alive + rcu grace period == no new operations / mappings */
+	DAXDEV_ALIVE,
+	/* kill_dax() is tearing down the device; deny new holders */
+	DAXDEV_REMOVING,
+	/* gate whether dax_flush() calls the low level flush routine */
+	DAXDEV_WRITE_CACHE,
+	/* flag to check if device supports synchronous flush */
+	DAXDEV_SYNC,
+	/* do not leave the caches dirty after writes */
+	DAXDEV_NOCACHE,
+	/* handle CPU fetch exceptions during reads */
+	DAXDEV_NOMC,
+};
+
 static dev_t dax_devt;
 DEFINE_STATIC_SRCU(dax_srcu);
 static struct vfsmount *dax_mnt;
@@ -100,14 +120,22 @@ struct dax_device *fs_dax_get_by_bdev(struct block_device *bdev, u64 *start_off,
 	dax_dev = xa_load(&dax_hosts, (unsigned long)bdev->bd_disk);
 	if (!dax_dev || !dax_alive(dax_dev) || !igrab(&dax_dev->inode))
 		dax_dev = NULL;
-	else if (holder) {
-		if (!cmpxchg(&dax_dev->holder_data, NULL, holder))
-			dax_dev->holder_ops = ops;
-		else
-			dax_dev = NULL;
-	}
 	dax_read_unlock(id);
 
+	if (dax_dev && holder) {
+		spin_lock(&dax_dev->holder_lock);
+		if (!test_bit(DAXDEV_ALIVE, &dax_dev->flags) ||
+		    test_bit(DAXDEV_REMOVING, &dax_dev->flags) ||
+		    dax_dev->holder_data) {
+			spin_unlock(&dax_dev->holder_lock);
+			put_dax(dax_dev);
+			return NULL;
+		}
+		WRITE_ONCE(dax_dev->holder_data, holder);
+		WRITE_ONCE(dax_dev->holder_ops, ops);
+		spin_unlock(&dax_dev->holder_lock);
+	}
+
 	return dax_dev;
 }
 EXPORT_SYMBOL_GPL(fs_dax_get_by_bdev);
@@ -120,42 +148,38 @@ EXPORT_SYMBOL_GPL(fs_dax_get_by_bdev);
  * fs_put_dax() - release holder ownership of a dax_device
  * @dax_dev: dax device to release (may be NULL)
  * @holder: the holder pointer previously passed to fs_dax_get() or
- *          fs_dax_get_by_bdev(); must match exactly, as it is used
- *          in a cmpxchg to atomically release ownership
+ *          fs_dax_get_by_bdev(); must match the current holder to clear
+ *          ownership
  *
- * Must only be called by the current holder. Clears holder_ops before
- * holder_data to avoid a race where a concurrent fs_dax_get() could have
- * its newly installed holder_ops overwritten.
+ * Clears holder_ops while keeping holder_data intact until any in-flight
+ * dax_holder_notify_failure() callbacks drain via @holder_notify_active,
+ * avoiding holding any lock across ->notify_failure() (which in XFS acquires
+ * sb->s_umount).  Only clears holder state if @holder is still the active
+ * owner so a late put after kill_dax() + run_dax() leaves a new holder
+ * untouched.
  */
 void fs_put_dax(struct dax_device *dax_dev, void *holder)
 {
 	if (dax_dev && holder) {
-		void *prev;
-
-		/*
-		 * Clear holder_ops before releasing holder_data. A concurrent
-		 * dax_holder_notify_failure() that sees NULL ops returns
-		 * -EOPNOTSUPP cleanly. A concurrent fs_dax_get() that acquires
-		 * holder_data after the cmpxchg below is guaranteed to observe
-		 * holder_ops=NULL first (cmpxchg provides release ordering), so
-		 * its subsequent store of new ops will not be overwritten.
-		 */
-		WRITE_ONCE(dax_dev->holder_ops, NULL);
-		prev = cmpxchg(&dax_dev->holder_data, holder, NULL);
-
-		/*
-		 * prev == holder: normal release.
-		 * prev == NULL:   already released by kill_dax() when the
-		 *                 device was removed under a live holder;
-		 *                 not a bug.
-		 * prev != holder (non-NULL): fs_put_dax() called by something
-		 *                 that is not the current holder; an API
-		 *                 contract violation. A lock would be needed
-		 *                 to guard against this, but we WARN_ON()
-		 *                 instead since violating the contract is
-		 *                 a bug.
-		 */
-		WARN_ON(prev && prev != holder);
+		bool owned = false;
+
+		spin_lock(&dax_dev->holder_lock);
+		if (dax_dev->holder_data == holder) {
+			WRITE_ONCE(dax_dev->holder_ops, NULL);
+			owned = true;
+		}
+		spin_unlock(&dax_dev->holder_lock);
+
+		if (owned) {
+			wait_var_event(&dax_dev->holder_notify_active,
+				       !atomic_read(&dax_dev->holder_notify_active) ||
+				       READ_ONCE(dax_dev->holder_data) != holder);
+
+			spin_lock(&dax_dev->holder_lock);
+			if (dax_dev->holder_data == holder)
+				WRITE_ONCE(dax_dev->holder_data, NULL);
+			spin_unlock(&dax_dev->holder_lock);
+		}
 	}
 	put_dax(dax_dev);
 }
@@ -209,31 +233,27 @@ int fs_dax_get(struct dax_device *dax_dev, void *holder,
 	}
 	device_unlock(&dev_dax->dev);
 
-	if (cmpxchg(&dax_dev->holder_data, NULL, holder)) {
+	spin_lock(&dax_dev->holder_lock);
+	if (!test_bit(DAXDEV_ALIVE, &dax_dev->flags) ||
+	    test_bit(DAXDEV_REMOVING, &dax_dev->flags)) {
+		spin_unlock(&dax_dev->holder_lock);
+		iput(&dax_dev->inode);
+		return -ENODEV;
+	}
+	if (dax_dev->holder_data) {
+		spin_unlock(&dax_dev->holder_lock);
 		iput(&dax_dev->inode);
 		return -EBUSY;
 	}
-
-	dax_dev->holder_ops = hops;
+	WRITE_ONCE(dax_dev->holder_data, holder);
+	WRITE_ONCE(dax_dev->holder_ops, hops);
+	spin_unlock(&dax_dev->holder_lock);
 
 	return 0;
 }
 EXPORT_SYMBOL_GPL(fs_dax_get);
 #endif /* CONFIG_FS_DAX */
 
-enum dax_device_flags {
-	/* !alive + rcu grace period == no new operations / mappings */
-	DAXDEV_ALIVE,
-	/* gate whether dax_flush() calls the low level flush routine */
-	DAXDEV_WRITE_CACHE,
-	/* flag to check if device supports synchronous flush */
-	DAXDEV_SYNC,
-	/* do not leave the caches dirty after writes */
-	DAXDEV_NOCACHE,
-	/* handle CPU fetch exceptions during reads */
-	DAXDEV_NOMC,
-};
-
 /**
  * dax_direct_access() - translate a device pgoff to an absolute pfn
  * @dax_dev: a dax_device instance representing the logical memory range
@@ -340,29 +360,36 @@ int dax_holder_notify_failure(struct dax_device *dax_dev, u64 off,
 			      u64 len, int mf_flags)
 {
 	const struct dax_holder_operations *ops;
-	int rc, id;
-
-	id = dax_read_lock();
-	if (!dax_alive(dax_dev)) {
-		rc = -ENXIO;
-		goto out;
-	}
+	int rc;
 
 	/*
-	 * Read holder_ops once: a concurrent fs_put_dax() can clear it without
-	 * synchronizing against readers. Without the single fetch the compiler
-	 * could reload between the NULL check and the call and dereference a
-	 * NULL ops.
+	 * Track active notifications per device via holder_notify_active with
+	 * no lock or global dax_srcu held across ->notify_failure(): a slow
+	 * holder revocation does not stall synchronize_srcu(&dax_srcu) for
+	 * unrelated DAX devices and callbacks (e.g. XFS freeze_super()) cannot
+	 * invert against mount-time locks, while fs_put_dax()/kill_dax() drain
+	 * all active callbacks before clearing holder_data.
 	 */
-	ops = READ_ONCE(dax_dev->holder_ops);
+	spin_lock(&dax_dev->holder_lock);
+	if (!test_bit(DAXDEV_ALIVE, &dax_dev->flags)) {
+		spin_unlock(&dax_dev->holder_lock);
+		return -ENXIO;
+	}
+
+	ops = dax_dev->holder_ops;
 	if (!ops) {
-		rc = -EOPNOTSUPP;
-		goto out;
+		spin_unlock(&dax_dev->holder_lock);
+		return -EOPNOTSUPP;
 	}
 
+	atomic_inc(&dax_dev->holder_notify_active);
+	spin_unlock(&dax_dev->holder_lock);
+
 	rc = ops->notify_failure(dax_dev, off, len, mf_flags);
-out:
-	dax_read_unlock(id);
+
+	if (atomic_dec_and_test(&dax_dev->holder_notify_active))
+		wake_up_var(&dax_dev->holder_notify_active);
+
 	return rc;
 }
 EXPORT_SYMBOL_GPL(dax_holder_notify_failure);
@@ -474,22 +501,44 @@ void kill_dax(struct dax_device *dax_dev)
 	if (!dax_dev)
 		return;
 
-	if (dax_dev->holder_data != NULL)
-		dax_holder_notify_failure(dax_dev, 0, U64_MAX,
-				MF_MEM_PRE_REMOVE);
+	spin_lock(&dax_dev->holder_lock);
+	set_bit(DAXDEV_REMOVING, &dax_dev->flags);
+	spin_unlock(&dax_dev->holder_lock);
+
+	dax_holder_notify_failure(dax_dev, 0, U64_MAX, MF_MEM_PRE_REMOVE);
 
 	clear_bit(DAXDEV_ALIVE, &dax_dev->flags);
 	synchronize_srcu(&dax_srcu);
 
-	/* clear holder data */
-	dax_dev->holder_ops = NULL;
-	dax_dev->holder_data = NULL;
+	/*
+	 * Clear holder_ops and drain any parallel ->notify_failure()
+	 * callbacks before clearing holder_data so holder_data stays valid
+	 * for active callbacks and a late fs_put_dax() observing NULL
+	 * holder_data knows all callbacks for its holder have finished.
+	 */
+	spin_lock(&dax_dev->holder_lock);
+	WRITE_ONCE(dax_dev->holder_ops, NULL);
+	spin_unlock(&dax_dev->holder_lock);
+
+	wait_var_event(&dax_dev->holder_notify_active,
+		       !atomic_read(&dax_dev->holder_notify_active));
+
+	spin_lock(&dax_dev->holder_lock);
+	WRITE_ONCE(dax_dev->holder_data, NULL);
+	clear_bit(DAXDEV_REMOVING, &dax_dev->flags);
+	spin_unlock(&dax_dev->holder_lock);
+	/* Order holder_data clear before waking fs_put_dax() wait_var_event(). */
+	smp_mb();
+	wake_up_var(&dax_dev->holder_notify_active);
 }
 EXPORT_SYMBOL_GPL(kill_dax);
 
 void run_dax(struct dax_device *dax_dev)
 {
+	spin_lock(&dax_dev->holder_lock);
+	clear_bit(DAXDEV_REMOVING, &dax_dev->flags);
 	set_bit(DAXDEV_ALIVE, &dax_dev->flags);
+	spin_unlock(&dax_dev->holder_lock);
 }
 EXPORT_SYMBOL_GPL(run_dax);
 
@@ -578,6 +627,7 @@ static struct dax_device *dax_dev_get(dev_t devt)
 
 	dax_dev = to_dax_dev(inode);
 	if (inode_state_read_once(inode) & I_NEW) {
+		clear_bit(DAXDEV_REMOVING, &dax_dev->flags);
 		set_bit(DAXDEV_ALIVE, &dax_dev->flags);
 		inode->i_cdev = &dax_dev->cdev;
 		inode->i_mode = S_IFCHR;
@@ -682,6 +732,8 @@ static void init_once(void *_dax_dev)
 
 	memset(dax_dev, 0, sizeof(*dax_dev));
 	inode_init_once(inode);
+	spin_lock_init(&dax_dev->holder_lock);
+	atomic_set(&dax_dev->holder_notify_active, 0);
 }
 
 static int dax_fs_init(void)
diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 7d01990..6aa191d 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -10,16 +10,149 @@
 
 #include <linux/file.h>
 #include <linux/dax.h>
+#include <linux/mm.h>
+#include <linux/module.h>
 #include <linux/rhashtable.h>
+#include <linux/wait.h>
 
-static struct fuse_backing *fuse_backing_get(struct fuse_backing *fb)
+struct fuse_backing *fuse_backing_get(struct fuse_backing *fb)
 {
 	if (fb && refcount_inc_not_zero(&fb->count))
 		return fb;
 	return NULL;
 }
 
-static void fuse_backing_free(struct fuse_backing *fb)
+#if IS_ENABLED(CONFIG_FS_DAX)
+static DEFINE_SPINLOCK(fuse_dax_free_lock);
+static LIST_HEAD(fuse_dax_free_list);
+static DECLARE_WAIT_QUEUE_HEAD(fuse_dax_free_waitq);
+static atomic64_t fuse_dax_free_seq = ATOMIC64_INIT(0);
+static atomic_t fuse_dax_free_count = ATOMIC_INIT(0);
+
+static bool fuse_dax_free_pending(struct dax_device *daxdev)
+{
+	struct fuse_dax_backing *dax;
+
+	guard(spinlock)(&fuse_dax_free_lock);
+	list_for_each_entry(dax, &fuse_dax_free_list, free_entry) {
+		if (dax->dax_dev == daxdev)
+			return true;
+	}
+	return false;
+}
+
+static int fuse_dax_wait_free_pending(struct dax_device *daxdev)
+{
+	return wait_event_interruptible(fuse_dax_free_waitq,
+					!fuse_dax_free_pending(daxdev));
+}
+
+static bool fuse_dax_free_id_pending(u64 free_id)
+{
+	struct fuse_dax_backing *dax;
+
+	guard(spinlock)(&fuse_dax_free_lock);
+	list_for_each_entry(dax, &fuse_dax_free_list, free_entry) {
+		if (dax->free_id == free_id)
+			return true;
+	}
+	return false;
+}
+
+static bool fuse_dax_conn_free_pending(u64 conn_id)
+{
+	struct fuse_dax_backing *dax;
+
+	guard(spinlock)(&fuse_dax_free_lock);
+	list_for_each_entry(dax, &fuse_dax_free_list, free_entry) {
+		if (dax->conn_id == conn_id)
+			return true;
+	}
+	return false;
+}
+
+void fuse_dax_flush_conn(u64 conn_id)
+{
+	if (!conn_id || !atomic_read(&fuse_dax_free_count))
+		return;
+
+	wait_event(fuse_dax_free_waitq, !fuse_dax_conn_free_pending(conn_id));
+}
+
+static void fuse_backing_dax_free_work(struct work_struct *work)
+{
+	struct fuse_dax_backing *dax = container_of(work,
+						    struct fuse_dax_backing,
+						    free_work);
+	struct fuse_backing *fb = dax->fb;
+	struct fuse_conn *fc = dax->revoke_fc;
+
+	/*
+	 * Revoke any remaining DAX entries left in closed-but-cached inodes
+	 * before detaching as holder of @dax_dev so a later device unbind
+	 * cannot free vmemmap under stale entries.
+	 */
+	if (fc)
+		fuse_ext_map_dax_revoke(dax, fc);
+
+	/*
+	 * Detach holder and drain any in-flight fuse_dax_notify_failure()
+	 * BEFORE dropping @fc and our module ref so neither @fc nor fuse.ko
+	 * can be freed while a callback is executing.
+	 */
+	fs_put_dax(dax->dax_dev, fb);
+
+	if (fc)
+		fuse_conn_put(fc);
+
+	spin_lock(&fuse_dax_free_lock);
+	list_del_init(&dax->free_entry);
+	atomic_dec(&fuse_dax_free_count);
+	spin_unlock(&fuse_dax_free_lock);
+	wake_up_all(&fuse_dax_free_waitq);
+
+	WARN_ON_ONCE(!list_empty(&dax->inodes) ||
+		     !list_empty(&dax->revoking_inodes) ||
+		     !list_empty(&dax->evicting_inodes) ||
+		     !list_empty(&dax->shared_refs) ||
+		     !list_empty(&dax->shared_revoking) ||
+		     !list_empty(&dax->shared_evicting));
+	kfree(dax);
+	kfree_rcu(fb, rcu);
+	module_put(THIS_MODULE);
+}
+
+static void fuse_backing_queue_dax_free(struct fuse_backing *fb,
+					bool revoke_dax)
+{
+	struct fuse_dax_backing *dax = fb->dax;
+
+	lockdep_assert_held(&fuse_dax_free_lock);
+
+	WRITE_ONCE(fb->dax_error, true);
+	if (revoke_dax && refcount_inc_not_zero(&dax->fc->count)) {
+		dax->revoke_fc = dax->fc;
+	} else {
+		dax->revoke_fc = NULL;
+		/*
+		 * fc->count is already 0 (e.g. fuse_backing_files_free()
+		 * prior to call_rcu(&fc->rcu, delayed_release)); clear
+		 * dax->fc before returning so a concurrent
+		 * fuse_dax_notify_failure() under rcu_read_lock() never
+		 * dereferences a freed fuse_conn.
+		 */
+		WRITE_ONCE(dax->fc, NULL);
+	}
+
+	INIT_WORK(&dax->free_work, fuse_backing_dax_free_work);
+	list_add_tail(&dax->free_entry, &fuse_dax_free_list);
+	atomic_inc(&fuse_dax_free_count);
+	spin_unlock(&fuse_dax_free_lock);
+	fuse_ext_map_dax_queue_work(&dax->free_work);
+}
+#endif /* CONFIG_FS_DAX */
+
+static void __fuse_backing_free(struct fuse_backing *fb, bool revoke_dax)
 {
 	pr_debug("%s: fb=0x%p\n", __func__, fb);
 
@@ -30,7 +163,27 @@ static void fuse_backing_free(struct fuse_backing *fb)
 		break;
 
 	case FUSE_BACKING_DAXDEV:
+		WRITE_ONCE(fb->dax_error, true);
+#if IS_ENABLED(CONFIG_FS_DAX)
+		/*
+		 * Defer published DAX revocation and fs_put_dax() off the
+		 * caller's context so fuse_backing_put() from
+		 * fuse_evict_inode(), dispose_list(), close(), or
+		 * fuse_dax_notify_failure()->fuse_conn_put() cannot deadlock
+		 * on holder_notify_active, sibling evicting inodes, or caller
+		 * GUP pins.
+		 */
+		if (revoke_dax) {
+			spin_lock(&fuse_dax_free_lock);
+			fuse_backing_queue_dax_free(fb, true);
+			return;
+		}
 		fs_put_dax(fb->dax_dev, fb);
+		kfree(fb->dax);
+		module_put(THIS_MODULE);
+#else
+		fs_put_dax(fb->dax_dev, fb);
+#endif
 		break;
 
 	case FUSE_BACKING_EXTMAP:
@@ -40,10 +193,26 @@ static void fuse_backing_free(struct fuse_backing *fb)
 	kfree_rcu(fb, rcu);
 }
 
+static void fuse_backing_free(struct fuse_backing *fb)
+{
+	__fuse_backing_free(fb, true);
+}
+
 void fuse_backing_put(struct fuse_backing *fb)
 {
-	if (fb && refcount_dec_and_test(&fb->count))
-		fuse_backing_free(fb);
+	if (!fb)
+		return;
+
+#if IS_ENABLED(CONFIG_FS_DAX)
+	if (fb->type == FUSE_BACKING_DAXDEV) {
+		if (refcount_dec_and_lock(&fb->count, &fuse_dax_free_lock))
+			fuse_backing_queue_dax_free(fb, true);
+		return;
+	}
+#endif
+
+	if (refcount_dec_and_test(&fb->count))
+		__fuse_backing_free(fb, true);
 }
 
 void fuse_backing_files_init(struct fuse_conn *fc)
@@ -94,6 +263,9 @@ int fuse_backing_add_64(struct fuse_conn *fc, struct fuse_backing *fb)
 int fuse_backing_close_64(struct fuse_conn *fc, u64 backing_id)
 {
 	struct fuse_backing *fb;
+#if IS_ENABLED(CONFIG_FS_DAX)
+	u64 dax_free_id = 0;
+#endif
 	int err;
 
 	if (!fc->backing_id_64)
@@ -106,21 +278,45 @@ int fuse_backing_close_64(struct fuse_conn *fc, u64 backing_id)
 
 		err = rhashtable_remove_fast(&fc->backing_64_ht, &fb->hash_node, fuse_backing_prm);
 		WARN_ON(err);
+#if IS_ENABLED(CONFIG_FS_DAX)
+		if (fb->type == FUSE_BACKING_DAXDEV && fb->dax)
+			dax_free_id = fb->dax->free_id;
+#endif
 	}
 	fuse_backing_put(fb);
+#if IS_ENABLED(CONFIG_FS_DAX)
+	if (dax_free_id)
+		wait_event_interruptible(fuse_dax_free_waitq,
+					 !fuse_dax_free_id_pending(dax_free_id));
+#endif
 
 	return 0;
 }
 
+#if IS_ENABLED(CONFIG_FS_DAX)
 static int fuse_dax_notify_failure(struct dax_device *daxdev, u64 offset, u64 len, int mf_flags)
 {
-	struct fuse_backing *fb;
+	struct fuse_backing *fb = dax_holder(daxdev);
+	struct fuse_conn *fc = NULL;
 
-	guard(rcu)();
+	if (!fb)
+		return 0;
+
+	WRITE_ONCE(fb->dax_error, true);
+	if (!(mf_flags & MF_MEM_PRE_REMOVE) || !fb->dax)
+		return 0;
+
+	scoped_guard(rcu) {
+		struct fuse_conn *tmp = READ_ONCE(fb->dax->fc);
+
+		if (tmp && refcount_inc_not_zero(&tmp->count))
+			fc = tmp;
+	}
 
-	fb = dax_holder(daxdev);
-	if (fb)
-		fb->dax_error = true;
+	if (fc) {
+		fuse_ext_map_dax_revoke(fb->dax, fc);
+		fuse_conn_put(fc);
+	}
 
 	return 0;
 }
@@ -128,6 +324,7 @@ static int fuse_dax_notify_failure(struct dax_device *daxdev, u64 offset, u64 le
 static const struct dax_holder_operations fuse_dax_holder_ops = {
 	.notify_failure		= fuse_dax_notify_failure,
 };
+#endif /* CONFIG_FS_DAX */
 
 static int fuse_backing_open_file(struct fuse_conn *fc, struct fuse_backing *fb, struct file *file)
 {
@@ -157,7 +354,8 @@ static int fuse_backing_open_file(struct fuse_conn *fc, struct fuse_backing *fb,
 		if (!fc->passthrough || !fc->backing_id_64)
 			return -EINVAL;
 
-		if (!IS_REACHABLE(CONFIG_DEV_DAX_FSDEV))
+		if (!IS_ENABLED(CONFIG_FS_DAX) ||
+		    !IS_REACHABLE(CONFIG_DEV_DAX_FSDEV))
 			return -EINVAL;
 
 		daxdev = fsdev_dax_from_file(file);
@@ -165,13 +363,60 @@ static int fuse_backing_open_file(struct fuse_conn *fc, struct fuse_backing *fb,
 			return -EINVAL;
 
 		err = -EPERM;
+#if IS_ENABLED(CONFIG_FS_DAX)
 		if (capable(CAP_SYS_RAWIO)) {
+			struct fuse_dax_backing *dax;
+
+			dax = kzalloc_obj(*dax);
+			if (!dax) {
+				put_dax(daxdev);
+				return -ENOMEM;
+			}
+			dax->fb = fb;
+			dax->fc = fc;
+			dax->dax_dev = daxdev;
+			dax->free_id = atomic64_inc_return(&fuse_dax_free_seq);
+			dax->conn_id = fc->dax_conn_id;
+			INIT_LIST_HEAD(&dax->free_entry);
+			INIT_LIST_HEAD(&dax->inodes);
+			INIT_LIST_HEAD(&dax->revoking_inodes);
+			INIT_LIST_HEAD(&dax->evicting_inodes);
+			INIT_LIST_HEAD(&dax->shared_refs);
+			INIT_LIST_HEAD(&dax->shared_revoking);
+			INIT_LIST_HEAD(&dax->shared_evicting);
+
+			/*
+			 * Initialize fb fields before fs_dax_get() publishes
+			 * @fb as the dax_device holder so a concurrent
+			 * fuse_dax_notify_failure() observes a valid fb->dax.
+			 */
+			fb->type = FUSE_BACKING_DAXDEV;
+			fb->dax_dev = daxdev;
+			fb->dax = dax;
 			err = fs_dax_get(daxdev, fb, &fuse_dax_holder_ops);
-			if (!err) {
-				fb->type = FUSE_BACKING_DAXDEV;
-				fb->dax_dev = daxdev;
+			if (err == -EBUSY) {
+				do {
+					err = fuse_dax_wait_free_pending(daxdev);
+					if (err)
+						break;
+					err = fs_dax_get(daxdev, fb,
+							 &fuse_dax_holder_ops);
+				} while (err == -EBUSY &&
+					 fuse_dax_free_pending(daxdev));
+			}
+			if (err) {
+				fb->dax = NULL;
+				kfree(dax);
+			} else {
+				/*
+				 * Pin fuse.ko until after fs_put_dax() drains
+				 * any in-flight fuse_dax_notify_failure() and
+				 * fuse_conn_put() completes.
+				 */
+				__module_get(THIS_MODULE);
 			}
 		}
+#endif
 		put_dax(daxdev);
 		return err;
 
@@ -222,7 +467,7 @@ int fuse_backing_open_64(struct fuse_conn *fc, struct fuse_backing_create_in *ma
 	fb->backing_id = map->backing_id;
 	res = fuse_backing_add_64(fc, fb);
 	if (res < 0)
-		fuse_backing_free(fb);
+		__fuse_backing_free(fb, false);
 
 	return res;
 }
@@ -246,7 +491,7 @@ int fuse_backing_open(struct fuse_conn *fc, struct fuse_backing_map *map)
 	if (!IS_ERR(fb)) {
 		res = fuse_backing_id_alloc(fc, fb);
 		if (res < 0) {
-			fuse_backing_free(fb);
+			__fuse_backing_free(fb, false);
 			fb = NULL;
 		}
 	}
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..4d5502c 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -7,6 +7,9 @@
 #include <linux/sort.h>
 #include <linux/log2.h>
 #include <linux/math64.h>
+#include <linux/sched.h>
+#include <linux/sched/signal.h>
+#include <linux/wait.h>
 
 struct fuse_iext {
 	u64 start;
@@ -22,6 +25,9 @@ void fuse_ext_map_destroy(struct fuse_backing *fb)
 	for (i = 0; i < fb->nr_extents; i++)
 		fuse_backing_put(fb->extents[i].backing);
 
+	kvfree(fb->dax_devs);
+	fb->dax_devs = NULL;
+	fb->nr_dax_devs = 0;
 	kvfree(fb->extents);
 	fb->extents = NULL;
 	fb->nr_extents = 0;
@@ -133,6 +139,96 @@ static int fuse_iext_cmp(const void *a, const void *b)
  * valid cyclic extent lists can be indexed in O(1) at fault time. And
  * when search is needed, arrays can be bisected for balanced O(log2 n).
  */
+#if IS_ENABLED(CONFIG_FS_DAX)
+static int fuse_dax_ptr_cmp(const void *a, const void *b)
+{
+	const struct fuse_dax_backing *x =
+		*(const struct fuse_dax_backing * const *)a;
+	const struct fuse_dax_backing *y =
+		*(const struct fuse_dax_backing * const *)b;
+
+	if (x < y)
+		return -1;
+	return x > y;
+}
+
+static int fuse_ext_map_collect_dax_devs(struct fuse_backing *fb)
+{
+	struct fuse_dax_backing *first = fb->extents[0].backing->dax;
+	struct fuse_dax_backing **tmp, **devs;
+	unsigned int i, count = 0, unique = 0;
+	bool uniform = true;
+
+	for (i = 1; i < fb->nr_extents; i++) {
+		if (fb->extents[i].backing->dax != first) {
+			uniform = false;
+			break;
+		}
+	}
+
+	if (uniform) {
+		fb->nr_dax_devs = first ? 1 : 0;
+		return 0;
+	}
+
+	tmp = kvmalloc_array(fb->nr_extents, sizeof(*tmp), GFP_KERNEL);
+	if (!tmp)
+		return -ENOMEM;
+
+	for (i = 0; i < fb->nr_extents; i++) {
+		struct fuse_dax_backing *dax = fb->extents[i].backing->dax;
+
+		if (dax)
+			tmp[count++] = dax;
+	}
+
+	if (!count) {
+		kvfree(tmp);
+		return 0;
+	}
+
+	sort(tmp, count, sizeof(*tmp), fuse_dax_ptr_cmp, NULL);
+	for (i = 0; i < count; i++) {
+		if (!unique || tmp[i] != tmp[unique - 1])
+			tmp[unique++] = tmp[i];
+	}
+
+	if (unique == 1) {
+		/*
+		 * Only reached if some extents lacked dax metadata; keep a
+		 * 1-element array so callers do not assume extents[0] holds it.
+		 */
+		devs = kvmalloc_array(1, sizeof(*devs), GFP_KERNEL);
+		if (!devs) {
+			kvfree(tmp);
+			return -ENOMEM;
+		}
+		devs[0] = tmp[0];
+		fb->dax_devs = devs;
+		fb->nr_dax_devs = 1;
+		kvfree(tmp);
+		return 0;
+	}
+
+	devs = kvmalloc_array(unique, sizeof(*devs), GFP_KERNEL);
+	if (!devs) {
+		kvfree(tmp);
+		return -ENOMEM;
+	}
+
+	memcpy(devs, tmp, unique * sizeof(*devs));
+	kvfree(tmp);
+	fb->dax_devs = devs;
+	fb->nr_dax_devs = unique;
+	return 0;
+}
+#else
+static inline int fuse_ext_map_collect_dax_devs(struct fuse_backing *fb)
+{
+	return 0;
+}
+#endif
+
 static int fuse_ext_map_finish(struct fuse_backing *fb, bool cyclic)
 {
 	struct fuse_iext *ext = fb->extents;
@@ -165,7 +261,7 @@ static int fuse_ext_map_finish(struct fuse_backing *fb, bool cyclic)
 	if (uniform)
 		fb->ext_len = len;
 
-	return 0;
+	return fuse_ext_map_collect_dax_devs(fb);
 }
 
 static int fuse_ext_map_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
@@ -186,7 +282,7 @@ static int fuse_ext_map_iomap_begin(struct inode *inode, loff_t offset, loff_t l
 	if (WARN_ON(fie->backing->type != FUSE_BACKING_DAXDEV))
 		return fuse_EIO("wrong type backing for extent");
 
-	if (fie->backing->dax_error) {
+	if (READ_ONCE(fie->backing->dax_error)) {
 		fuse_make_bad(inode);
 		return fuse_EIO("dax error");
 	}
@@ -376,3 +472,655 @@ err_put:
 	fuse_backing_put(fb);
 	return err;
 }
+
+#if IS_ENABLED(CONFIG_FS_DAX)
+/*
+ * Sentinel for fi->dax_owner indicating that @fi has been associated with
+ * multiple FUSE_BACKING_DAXDEV backings and its fi->dax_entry is the head of
+ * a list of fuse_dax_inode_ref nodes.
+ */
+#define FUSE_DAX_OWNER_SHARED ((struct fuse_dax_backing *)-1UL)
+
+struct fuse_dax_inode_ref {
+	struct fuse_inode *fi;
+	struct fuse_dax_backing *dax;
+	struct list_head inode_entry;
+	struct list_head dax_entry;
+};
+
+static struct workqueue_struct *fuse_dax_wq;
+static atomic64_t fuse_dax_conn_seq = ATOMIC64_INIT(0);
+
+int fuse_ext_map_dax_init(void)
+{
+	fuse_dax_wq = alloc_workqueue("fuse_dax", WQ_UNBOUND, 0);
+	if (!fuse_dax_wq)
+		return -ENOMEM;
+
+	return 0;
+}
+
+void fuse_ext_map_dax_exit(void)
+{
+	destroy_workqueue(fuse_dax_wq);
+	fuse_dax_wq = NULL;
+}
+
+void fuse_ext_map_dax_queue_work(struct work_struct *work)
+{
+	queue_work(fuse_dax_wq, work);
+}
+
+void fuse_ext_map_dax_conn_init(struct fuse_conn *fc)
+{
+	fc->dax_conn_id = atomic64_inc_return(&fuse_dax_conn_seq);
+	spin_lock_init(&fc->dax_inodes_lock);
+	init_waitqueue_head(&fc->dax_evict_waitq);
+}
+
+void fuse_ext_map_dax_inode_init(struct fuse_inode *fi)
+{
+	INIT_LIST_HEAD(&fi->dax_entry);
+	fi->dax_owner = NULL;
+}
+
+static bool fuse_dax_need_wake(struct fuse_conn *fc)
+{
+	lockdep_assert_held(&fc->dax_inodes_lock);
+	/*
+	 * Paired with prepare_to_wait(&fc->dax_evict_waitq, ...) executed
+	 * while holding fc->dax_inodes_lock in fuse_ext_map_dax_revoke().
+	 */
+	return waitqueue_active(&fc->dax_evict_waitq);
+}
+
+static bool fuse_dax_shared_has_ref(struct fuse_inode *fi,
+				    struct fuse_dax_backing *dax)
+{
+	struct fuse_dax_inode_ref *ref;
+
+	list_for_each_entry(ref, &fi->dax_entry, inode_entry) {
+		if (ref->dax == dax)
+			return true;
+	}
+	return false;
+}
+
+static struct fuse_dax_backing *fuse_ext_map_dax_dev(struct fuse_backing *fb,
+						     unsigned int idx)
+{
+	if (fb->dax_devs)
+		return fb->dax_devs[idx];
+	return fb->extents[0].backing->dax;
+}
+
+bool fuse_ext_map_dax_need_attach(struct fuse_inode *fi,
+				  struct fuse_backing *fb)
+{
+	if (!fb || fb->type != FUSE_BACKING_EXTMAP || !fb->nr_dax_devs)
+		return false;
+
+	if (!FUSE_IS_EXTMAP_DAX(&fi->inode))
+		return false;
+
+	/* O(1) lockless fast path for single-device extmap already owning @fi. */
+	if (fb->nr_dax_devs == 1 &&
+	    READ_ONCE(fi->dax_owner) == fuse_ext_map_dax_dev(fb, 0))
+		return false;
+
+	return true;
+}
+
+void fuse_ext_map_dax_free_attach(struct fuse_dax_attach_ctx *ctx)
+{
+	struct fuse_dax_inode_ref *ref, *tmp;
+
+	list_for_each_entry_safe(ref, tmp, &ctx->pool, inode_entry) {
+		list_del(&ref->inode_entry);
+		kfree(ref);
+	}
+}
+
+int fuse_ext_map_dax_prepare_attach(struct fuse_inode *fi,
+				    struct fuse_backing *fb,
+				    struct fuse_dax_attach_ctx *ctx,
+				    bool force_pool)
+{
+	unsigned int needed = 0, i;
+
+	INIT_LIST_HEAD(&ctx->pool);
+
+	if (!fb || fb->type != FUSE_BACKING_EXTMAP || !fb->nr_dax_devs)
+		return 0;
+
+	if (!FUSE_IS_EXTMAP_DAX(&fi->inode))
+		return 0;
+
+	/*
+	 * Zero-allocation fast path for first attach of a single-device
+	 * extmap; otherwise pre-allocate up to nr_dax_devs + 1 refs (new
+	 * devices plus one promotion ref for an existing single-device owner)
+	 * so commit under fi->lock -> fc->dax_inodes_lock cannot fail.
+	 */
+	if (force_pool || fb->nr_dax_devs > 1 || READ_ONCE(fi->dax_owner))
+		needed = fb->nr_dax_devs + 1;
+
+	for (i = 0; i < needed; i++) {
+		struct fuse_dax_inode_ref *ref = kzalloc_obj(*ref, GFP_KERNEL);
+
+		if (!ref) {
+			fuse_ext_map_dax_free_attach(ctx);
+			return -ENOMEM;
+		}
+		list_add_tail(&ref->inode_entry, &ctx->pool);
+	}
+
+	return 0;
+}
+
+static struct fuse_dax_inode_ref *
+fuse_dax_pop_pool_ref(struct fuse_dax_attach_ctx *ctx)
+{
+	struct fuse_dax_inode_ref *ref;
+
+	ref = list_first_entry_or_null(&ctx->pool, struct fuse_dax_inode_ref,
+				       inode_entry);
+	if (ref)
+		list_del_init(&ref->inode_entry);
+	return ref;
+}
+
+int fuse_ext_map_dax_commit_attach(struct fuse_conn *fc, struct fuse_inode *fi,
+				   struct fuse_backing *fb,
+				   struct fuse_dax_attach_ctx *ctx,
+				   bool *wake)
+{
+	unsigned int i;
+
+	lockdep_assert_held(&fi->lock);
+	*wake = false;
+
+	if (!fb || fb->type != FUSE_BACKING_EXTMAP || !fb->nr_dax_devs)
+		return 0;
+
+	if (!FUSE_IS_EXTMAP_DAX(&fi->inode))
+		return 0;
+
+	spin_lock(&fc->dax_inodes_lock);
+	/*
+	 * If the zero-allocation path raced with another thread attaching a
+	 * different single-device backing to @fi, bail out cleanly without
+	 * mutating any state so the caller can allocate pool refs and retry.
+	 */
+	if (fb->nr_dax_devs == 1 && list_empty(&ctx->pool)) {
+		struct fuse_dax_backing *dax = fuse_ext_map_dax_dev(fb, 0);
+		struct fuse_dax_backing *owner = fi->dax_owner;
+
+		if (dax && !dax->dead && owner && owner != dax) {
+			spin_unlock(&fc->dax_inodes_lock);
+			return -EAGAIN;
+		}
+	}
+
+	for (i = 0; i < fb->nr_dax_devs; i++) {
+		struct fuse_dax_backing *dax = fuse_ext_map_dax_dev(fb, i);
+		struct fuse_dax_backing *owner;
+
+		if (!dax || dax->dead)
+			continue;
+
+		owner = fi->dax_owner;
+		if (!owner) {
+			WRITE_ONCE(fi->dax_owner, dax);
+			list_add_tail(&fi->dax_entry, &dax->inodes);
+		} else if (owner != dax) {
+			if (owner != FUSE_DAX_OWNER_SHARED) {
+				struct fuse_dax_inode_ref *old_ref;
+
+				old_ref = fuse_dax_pop_pool_ref(ctx);
+				if (WARN_ON_ONCE(!old_ref)) {
+					spin_unlock(&fc->dax_inodes_lock);
+					return -EAGAIN;
+				}
+				list_del_init(&fi->dax_entry);
+				old_ref->fi = fi;
+				old_ref->dax = owner;
+				list_add_tail(&old_ref->inode_entry,
+					      &fi->dax_entry);
+				list_add_tail(&old_ref->dax_entry,
+					      &owner->shared_refs);
+				WRITE_ONCE(fi->dax_owner,
+					   FUSE_DAX_OWNER_SHARED);
+				if (!mapping_empty(&fi->inode.i_data))
+					set_bit(FUSE_I_DAX_STALE_MAP,
+						&fi->state);
+				if (fuse_dax_need_wake(fc))
+					*wake = true;
+			}
+			if (!fuse_dax_shared_has_ref(fi, dax)) {
+				struct fuse_dax_inode_ref *ref;
+
+				ref = fuse_dax_pop_pool_ref(ctx);
+				if (WARN_ON_ONCE(!ref)) {
+					spin_unlock(&fc->dax_inodes_lock);
+					return -EAGAIN;
+				}
+				ref->fi = fi;
+				ref->dax = dax;
+				list_add_tail(&ref->inode_entry,
+					      &fi->dax_entry);
+				list_add_tail(&ref->dax_entry,
+					      &dax->shared_refs);
+			}
+		}
+	}
+	spin_unlock(&fc->dax_inodes_lock);
+
+	return 0;
+}
+
+void fuse_ext_map_dax_wake_waiters(struct fuse_conn *fc)
+{
+	wake_up_all(&fc->dax_evict_waitq);
+}
+
+void fuse_ext_map_dax_inode_detach_map(struct fuse_inode *fi)
+{
+	if (READ_ONCE(fi->dax_owner) == FUSE_DAX_OWNER_SHARED &&
+	    !mapping_empty(&fi->inode.i_data))
+		set_bit(FUSE_I_DAX_STALE_MAP, &fi->state);
+}
+
+void fuse_ext_map_dax_inode_remove(struct fuse_conn *fc, struct fuse_inode *fi)
+{
+	LIST_HEAD(free_refs);
+	struct fuse_dax_inode_ref *ref, *tmp;
+	bool wake = false;
+
+	if (!READ_ONCE(fi->dax_owner))
+		return;
+
+	spin_lock(&fc->dax_inodes_lock);
+	if (fi->dax_owner == FUSE_DAX_OWNER_SHARED) {
+		list_for_each_entry_safe(ref, tmp, &fi->dax_entry, inode_entry) {
+			list_del_init(&ref->dax_entry);
+			list_move(&ref->inode_entry, &free_refs);
+		}
+	} else if (fi->dax_owner) {
+		list_del_init(&fi->dax_entry);
+	}
+	WRITE_ONCE(fi->dax_owner, NULL);
+	wake = fuse_dax_need_wake(fc);
+	spin_unlock(&fc->dax_inodes_lock);
+
+	list_for_each_entry_safe(ref, tmp, &free_refs, inode_entry) {
+		list_del(&ref->inode_entry);
+		kfree(ref);
+	}
+
+	if (wake)
+		wake_up_all(&fc->dax_evict_waitq);
+}
+
+static void fuse_wait_dax_page(struct inode *inode)
+{
+	filemap_invalidate_unlock(inode->i_mapping);
+	schedule();
+	filemap_invalidate_lock(inode->i_mapping);
+}
+
+static void fuse_ext_map_dax_break_range(struct inode *inode,
+					 loff_t start, loff_t end,
+					 bool clear_stale_map)
+{
+	filemap_invalidate_lock(inode->i_mapping);
+	if (!mapping_empty(inode->i_mapping)) {
+		while (dax_break_layout(inode, start, end,
+					signal_pending(current) ?
+					NULL : fuse_wait_dax_page)) {
+			/*
+			 * dax_break_layout() only fails with -ERESTARTSYS when
+			 * signal_pending(current) is set while a page is still
+			 * pinned.  Device removal cannot abort with live DAX
+			 * entries, so drop invalidate_lock to let multi-page
+			 * GUP holders make progress and sleep uninterruptibly
+			 * before rechecking.
+			 */
+			filemap_invalidate_unlock(inode->i_mapping);
+			schedule_timeout_uninterruptible(1);
+			filemap_invalidate_lock(inode->i_mapping);
+		}
+	}
+	if (clear_stale_map)
+		clear_bit(FUSE_I_DAX_STALE_MAP, &get_fuse_inode(inode)->state);
+	filemap_invalidate_unlock(inode->i_mapping);
+}
+
+static struct fuse_backing *fuse_inode_backing_get(struct fuse_inode *fi)
+{
+	guard(spinlock)(&fi->lock);
+	return fuse_backing_get(fuse_inode_backing(fi));
+}
+
+static void fuse_ext_map_dax_revoke_cyclic(struct inode *inode,
+					   struct fuse_backing *fb_extmap,
+					   struct fuse_backing *fb)
+{
+	pgoff_t idx = 0;
+
+	/*
+	 * Barrier against in-flight faults that checked fb->dax_error before
+	 * WRITE_ONCE(fb->dax_error, true) so every populated entry for @fb is
+	 * visible in i_pages before we scan.
+	 */
+	filemap_invalidate_lock(inode->i_mapping);
+	filemap_invalidate_unlock(inode->i_mapping);
+
+	for (;;) {
+		struct fuse_iext *fie;
+		u64 ncycle, seq_off, start, end, off;
+
+		rcu_read_lock();
+		if (!xa_find(&inode->i_mapping->i_pages, &idx, ULONG_MAX,
+			     XA_PRESENT)) {
+			rcu_read_unlock();
+			break;
+		}
+		rcu_read_unlock();
+
+		if (idx > (pgoff_t)(LLONG_MAX >> PAGE_SHIFT)) {
+			fuse_ext_map_dax_break_range(inode, 0, LLONG_MAX,
+						     false);
+			break;
+		}
+
+		off = (u64)idx << PAGE_SHIFT;
+		fie = fuse_find_extent(fb_extmap, off, &ncycle);
+		if (!fie)
+			break;
+
+		if (check_mul_overflow(ncycle, fb_extmap->cycle_length, &seq_off) ||
+		    check_add_overflow(fie->start, seq_off, &start) ||
+		    check_add_overflow(fie->end, seq_off, &end) ||
+		    end <= start || end - 1 > LLONG_MAX) {
+			fuse_ext_map_dax_break_range(inode, 0, LLONG_MAX,
+						     false);
+			break;
+		}
+
+		if (fie->backing == fb)
+			fuse_ext_map_dax_break_range(inode, start, end - 1,
+						     false);
+
+		if ((end >> PAGE_SHIFT) <= idx || (end >> PAGE_SHIFT) > ULONG_MAX)
+			break;
+		idx = end >> PAGE_SHIFT;
+		cond_resched();
+	}
+}
+
+static void fuse_ext_map_dax_revoke_shared_inode(struct inode *inode,
+						 struct fuse_backing *fb)
+{
+	struct fuse_inode *fi = get_fuse_inode(inode);
+	struct fuse_backing *fb_extmap;
+	bool has_fb = false;
+	bool all_fb = true;
+	unsigned int i;
+
+	fb_extmap = fuse_inode_backing_get(fi);
+	if (!fb_extmap || fb_extmap->type != FUSE_BACKING_EXTMAP ||
+	    test_bit(FUSE_I_DAX_STALE_MAP, &fi->state)) {
+		fuse_ext_map_dax_break_range(inode, 0, LLONG_MAX, true);
+		fuse_backing_put(fb_extmap);
+		return;
+	}
+
+	for (i = 0; i < fb_extmap->nr_extents; i++) {
+		if (fb_extmap->extents[i].backing == fb)
+			has_fb = true;
+		else
+			all_fb = false;
+	}
+
+	if (!has_fb) {
+		fuse_backing_put(fb_extmap);
+		return;
+	}
+
+	if (all_fb) {
+		fuse_ext_map_dax_break_range(inode, 0, LLONG_MAX, true);
+	} else if (fb_extmap->cycle_length) {
+		fuse_ext_map_dax_revoke_cyclic(inode, fb_extmap, fb);
+	} else {
+		for (i = 0; i < fb_extmap->nr_extents; i++) {
+			struct fuse_iext *fie = &fb_extmap->extents[i];
+
+			if (fie->backing != fb)
+				continue;
+			fuse_ext_map_dax_break_range(inode, fie->start,
+						     fie->end - 1, false);
+			cond_resched();
+		}
+	}
+
+	fuse_backing_put(fb_extmap);
+}
+
+static void fuse_ext_map_dax_put_mount_active(struct fuse_mount *fm)
+{
+	rcu_read_lock();
+	if (atomic_dec_and_test(&fm->dax_revoke_active))
+		wake_up_var(&fm->dax_revoke_active);
+	rcu_read_unlock();
+}
+
+void fuse_ext_map_dax_wait_revoke(struct fuse_mount *fm)
+{
+	wait_var_event(&fm->dax_revoke_active,
+		       !atomic_read(&fm->dax_revoke_active));
+}
+
+/*
+ * Unmap user VMAs, drain in-flight faults and GUP/DMA pins, and clear DAX
+ * XArray entries on all extmap-DAX inodes backed by @dax while the device's
+ * vmemmap is still alive.  Wait for any inodes already undergoing eviction or
+ * superblock teardown to finish dax_break_layout_final() before returning.
+ */
+void fuse_ext_map_dax_revoke(struct fuse_dax_backing *dax,
+			     struct fuse_conn *fc)
+{
+	WRITE_ONCE(dax->fb->dax_error, true);
+
+	spin_lock(&fc->dax_inodes_lock);
+	WRITE_ONCE(dax->dead, true);
+	spin_unlock(&fc->dax_inodes_lock);
+
+	/* Phase 1: single-device inodes exclusively owned by @dax (O(N)). */
+	for (;;) {
+		struct fuse_inode *fi;
+		struct fuse_inode *first_will_free = NULL;
+		struct fuse_mount *fm = NULL;
+		struct inode *inode = NULL;
+		bool wait_will_free = false;
+
+		down_read(&fc->killsb);
+		spin_lock(&fc->dax_inodes_lock);
+		while ((fi = list_first_entry_or_null(&dax->inodes,
+						      struct fuse_inode,
+						      dax_entry))) {
+			if (fi == first_will_free)
+				break;
+
+			/*
+			 * Once fuse_sb_destroy() has finished
+			 * fuse_conn_destroy() and is about to enter
+			 * kill_anon_super() / kill_block_super(), evict_inodes()
+			 * is tearing down all inodes on this mount.  Avoid
+			 * igrab() (which would cause busy inodes after unmount)
+			 * and wait for fuse_evict_inode() to finish instead.
+			 */
+			fm = get_fuse_mount(&fi->inode);
+			if (fm->dax_unmounting) {
+				list_move_tail(&fi->dax_entry,
+					       &dax->evicting_inodes);
+				continue;
+			}
+
+			inode = igrab(&fi->inode);
+			if (inode) {
+				atomic_inc(&fm->dax_revoke_active);
+				list_move_tail(&fi->dax_entry,
+					       &dax->revoking_inodes);
+				break;
+			}
+
+			if (inode_state_read_once(&fi->inode) & I_FREEING) {
+				list_move_tail(&fi->dax_entry,
+					       &dax->evicting_inodes);
+			} else {
+				if (!first_will_free)
+					first_will_free = fi;
+				list_move_tail(&fi->dax_entry, &dax->inodes);
+				wait_will_free = true;
+			}
+		}
+
+		if (!inode) {
+			bool wait_pending = !list_empty(&dax->evicting_inodes) ||
+					    !list_empty(&dax->revoking_inodes);
+			DEFINE_WAIT(wait);
+
+			if (!wait_pending && !wait_will_free) {
+				spin_unlock(&fc->dax_inodes_lock);
+				up_read(&fc->killsb);
+				break;
+			}
+
+			prepare_to_wait(&fc->dax_evict_waitq, &wait,
+					TASK_UNINTERRUPTIBLE);
+			spin_unlock(&fc->dax_inodes_lock);
+			up_read(&fc->killsb);
+			if (wait_will_free)
+				schedule_timeout(1);
+			else
+				schedule();
+			finish_wait(&fc->dax_evict_waitq, &wait);
+			continue;
+		}
+		spin_unlock(&fc->dax_inodes_lock);
+		up_read(&fc->killsb);
+
+		fuse_ext_map_dax_break_range(inode, 0, LLONG_MAX, false);
+
+		{
+			bool wake = false;
+
+			spin_lock(&fc->dax_inodes_lock);
+			fi = get_fuse_inode(inode);
+			if (fi->dax_owner == dax) {
+				list_del_init(&fi->dax_entry);
+				WRITE_ONCE(fi->dax_owner, NULL);
+				wake = fuse_dax_need_wake(fc);
+			}
+			spin_unlock(&fc->dax_inodes_lock);
+			if (wake)
+				wake_up_all(&fc->dax_evict_waitq);
+		}
+
+		iput(inode);
+		fuse_ext_map_dax_put_mount_active(fm);
+		cond_resched();
+	}
+
+	/* Phase 2: multi-device / striped inodes referencing @dax (O(N)). */
+	for (;;) {
+		struct fuse_dax_inode_ref *ref;
+		struct fuse_dax_inode_ref *first_will_free = NULL;
+		struct fuse_mount *fm = NULL;
+		struct inode *inode = NULL;
+		bool wait_will_free = false;
+
+		down_read(&fc->killsb);
+		spin_lock(&fc->dax_inodes_lock);
+		while ((ref = list_first_entry_or_null(&dax->shared_refs,
+						       struct fuse_dax_inode_ref,
+						       dax_entry))) {
+			struct fuse_inode *fi = ref->fi;
+
+			if (ref == first_will_free)
+				break;
+
+			fm = get_fuse_mount(&fi->inode);
+			if (fm->dax_unmounting) {
+				list_move_tail(&ref->dax_entry,
+					       &dax->shared_evicting);
+				continue;
+			}
+
+			inode = igrab(&fi->inode);
+			if (inode) {
+				atomic_inc(&fm->dax_revoke_active);
+				list_move_tail(&ref->dax_entry,
+					       &dax->shared_revoking);
+				break;
+			}
+
+			if (inode_state_read_once(&fi->inode) & I_FREEING) {
+				list_move_tail(&ref->dax_entry,
+					       &dax->shared_evicting);
+			} else {
+				if (!first_will_free)
+					first_will_free = ref;
+				list_move_tail(&ref->dax_entry,
+					       &dax->shared_refs);
+				wait_will_free = true;
+			}
+		}
+
+		if (!inode) {
+			bool wait_pending = !list_empty(&dax->shared_evicting) ||
+					    !list_empty(&dax->shared_revoking);
+			DEFINE_WAIT(wait);
+
+			if (!wait_pending && !wait_will_free) {
+				spin_unlock(&fc->dax_inodes_lock);
+				up_read(&fc->killsb);
+				break;
+			}
+
+			prepare_to_wait(&fc->dax_evict_waitq, &wait,
+					TASK_UNINTERRUPTIBLE);
+			spin_unlock(&fc->dax_inodes_lock);
+			up_read(&fc->killsb);
+			if (wait_will_free)
+				schedule_timeout(1);
+			else
+				schedule();
+			finish_wait(&fc->dax_evict_waitq, &wait);
+			continue;
+		}
+		spin_unlock(&fc->dax_inodes_lock);
+		up_read(&fc->killsb);
+
+		fuse_ext_map_dax_revoke_shared_inode(inode, dax->fb);
+
+		{
+			bool wake;
+
+			spin_lock(&fc->dax_inodes_lock);
+			list_del_init(&ref->dax_entry);
+			list_del_init(&ref->inode_entry);
+			wake = fuse_dax_need_wake(fc);
+			spin_unlock(&fc->dax_inodes_lock);
+			kfree(ref);
+			if (wake)
+				wake_up_all(&fc->dax_evict_waitq);
+		}
+
+		iput(inode);
+		fuse_ext_map_dax_put_mount_active(fm);
+		cond_resched();
+	}
+}
+#endif /* CONFIG_FS_DAX */
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index f2acbe4..6dceaaf 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -96,6 +96,30 @@ enum fuse_backing_type {
 };
 
 struct fuse_iext;
+struct fuse_conn;
+struct fuse_backing;
+
+/*
+ * Auxiliary tracking state allocated only for FUSE_BACKING_DAXDEV backings,
+ * keeping struct fuse_backing compact (kmalloc-96) for all other backing types.
+ */
+struct fuse_dax_backing {
+	struct fuse_backing *fb;
+	struct fuse_conn *fc;
+	struct fuse_conn *revoke_fc;
+	struct dax_device *dax_dev;
+	u64 free_id;
+	u64 conn_id;
+	struct work_struct free_work;
+	struct list_head free_entry;
+	struct list_head inodes;
+	struct list_head revoking_inodes;
+	struct list_head evicting_inodes;
+	struct list_head shared_refs;
+	struct list_head shared_revoking;
+	struct list_head shared_evicting;
+	bool dead;
+};
 
 /* Container for data related to mapping to backing file */
 struct fuse_backing {
@@ -108,13 +132,16 @@ struct fuse_backing {
 		};
 		struct {
 			struct dax_device *dax_dev;
+			struct fuse_dax_backing *dax;
 			bool dax_error;
 		};
 		struct {
 			struct fuse_iext *extents;
 			unsigned int nr_extents;
+			unsigned int nr_dax_devs;
 			u64 ext_len;
 			u64 cycle_length;
+			struct fuse_dax_backing **dax_devs;
 		};
 	};
 	u64 backing_id;
@@ -257,6 +284,19 @@ struct fuse_inode {
 #ifdef CONFIG_FUSE_PASSTHROUGH
 	/** @fb: Reference to backing file in passthrough mode */
 	struct fuse_backing *fb;
+#if IS_ENABLED(CONFIG_FS_DAX)
+	/**
+	 * @dax_entry: Entry on owning fuse_dax_backing inode list, or head of
+	 * fuse_dax_inode_ref list when dax_owner == FUSE_DAX_OWNER_SHARED
+	 */
+	struct list_head dax_entry;
+
+	/**
+	 * @dax_owner: Owning fuse_dax_backing, NULL if untracked, or
+	 * FUSE_DAX_OWNER_SHARED when associated with multiple DAX backings
+	 */
+	struct fuse_dax_backing *dax_owner;
+#endif
 #endif
 
 	/**
@@ -285,6 +325,11 @@ enum {
 	 * or the fuse server has an exclusive "lease" on distributed fs
 	 */
 	FUSE_I_EXCLUSIVE,
+	/*
+	 * Shared extmap-DAX inode may contain cached entries from an earlier
+	 * extent map after close/reopen or backing switch
+	 */
+	FUSE_I_DAX_STALE_MAP,
 };
 
 struct fuse_conn;
@@ -827,6 +872,16 @@ struct fuse_conn {
 		/** @backing_64_ht: 64 bit ID lookup hash table */
 		struct rhashtable backing_64_ht;
 	};
+#if IS_ENABLED(CONFIG_FS_DAX)
+	/** @dax_conn_id: Monotonic connection ID for flushing DAX frees */
+	u64 dax_conn_id;
+
+	/** @dax_inodes_lock: Protects extmap-DAX inode tracking lists */
+	spinlock_t dax_inodes_lock ____cacheline_aligned_in_smp;
+
+	/** @dax_evict_waitq: Waitq for draining evicting/revoking DAX inodes */
+	wait_queue_head_t dax_evict_waitq ____cacheline_aligned_in_smp;
+#endif
 #endif
 };
 
@@ -850,6 +905,12 @@ struct fuse_mount {
 	/* Entry on fc->mounts */
 	struct list_head fc_entry;
 	struct rcu_head rcu;
+#if IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) && IS_ENABLED(CONFIG_FS_DAX)
+	/* Active fuse_ext_map_dax_revoke() references on inodes of this mount */
+	atomic_t dax_revoke_active;
+	/* Superblock is about to enter kill_anon_super() / kill_block_super() */
+	bool dax_unmounting;
+#endif
 };
 
 /*
@@ -1346,12 +1407,24 @@ void fuse_file_release(struct inode *inode, struct fuse_file *ff,
 
 /* backing.c */
 #ifdef CONFIG_FUSE_PASSTHROUGH
+struct fuse_backing *fuse_backing_get(struct fuse_backing *fb);
 void fuse_backing_put(struct fuse_backing *fb);
+#if IS_ENABLED(CONFIG_FS_DAX)
+void fuse_dax_flush_conn(u64 conn_id);
+#else
+static inline void fuse_dax_flush_conn(u64 conn_id)
+{
+}
+#endif
 #else
 
 static inline void fuse_backing_put(struct fuse_backing *fb)
 {
 }
+
+static inline void fuse_dax_flush_conn(u64 conn_id)
+{
+}
 #endif
 
 struct fuse_backing *fuse_backing_lookup(struct fuse_conn *fc, u64 backing_id);
@@ -1427,4 +1500,96 @@ int fuse_ext_map_mmap(struct file *file, struct vm_area_struct *vma);
 bool fuse_ext_map_is_dax(struct fuse_backing *fb);
 int fuse_ext_map_populate(struct fuse_conn *fc, struct fuse_notify_backing_map_out *arg,
 			  struct fuse_extent *ext);
+#if IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) && IS_ENABLED(CONFIG_FS_DAX)
+struct fuse_dax_attach_ctx {
+	struct list_head pool;
+};
+
+int fuse_ext_map_dax_init(void);
+void fuse_ext_map_dax_exit(void);
+void fuse_ext_map_dax_queue_work(struct work_struct *work);
+void fuse_ext_map_dax_conn_init(struct fuse_conn *fc);
+void fuse_ext_map_dax_inode_init(struct fuse_inode *fi);
+bool fuse_ext_map_dax_need_attach(struct fuse_inode *fi,
+				  struct fuse_backing *fb);
+int fuse_ext_map_dax_prepare_attach(struct fuse_inode *fi,
+				    struct fuse_backing *fb,
+				    struct fuse_dax_attach_ctx *ctx,
+				    bool force_pool);
+int fuse_ext_map_dax_commit_attach(struct fuse_conn *fc, struct fuse_inode *fi,
+				   struct fuse_backing *fb,
+				   struct fuse_dax_attach_ctx *ctx,
+				   bool *wake);
+void fuse_ext_map_dax_free_attach(struct fuse_dax_attach_ctx *ctx);
+void fuse_ext_map_dax_wake_waiters(struct fuse_conn *fc);
+void fuse_ext_map_dax_inode_detach_map(struct fuse_inode *fi);
+void fuse_ext_map_dax_inode_remove(struct fuse_conn *fc, struct fuse_inode *fi);
+void fuse_ext_map_dax_revoke(struct fuse_dax_backing *dax,
+			     struct fuse_conn *fc);
+void fuse_ext_map_dax_wait_revoke(struct fuse_mount *fm);
+#else
+struct fuse_dax_attach_ctx {
+};
+
+static inline int fuse_ext_map_dax_init(void)
+{
+	return 0;
+}
+
+static inline void fuse_ext_map_dax_exit(void)
+{
+}
+
+static inline void fuse_ext_map_dax_conn_init(struct fuse_conn *fc)
+{
+}
+
+static inline void fuse_ext_map_dax_inode_init(struct fuse_inode *fi)
+{
+}
+
+static inline bool fuse_ext_map_dax_need_attach(struct fuse_inode *fi,
+						struct fuse_backing *fb)
+{
+	return false;
+}
+
+static inline int fuse_ext_map_dax_prepare_attach(struct fuse_inode *fi,
+						  struct fuse_backing *fb,
+						  struct fuse_dax_attach_ctx *ctx,
+						  bool force_pool)
+{
+	return 0;
+}
+
+static inline int fuse_ext_map_dax_commit_attach(struct fuse_conn *fc,
+						 struct fuse_inode *fi,
+						 struct fuse_backing *fb,
+						 struct fuse_dax_attach_ctx *ctx,
+						 bool *wake)
+{
+	return 0;
+}
+
+static inline void fuse_ext_map_dax_free_attach(struct fuse_dax_attach_ctx *ctx)
+{
+}
+
+static inline void fuse_ext_map_dax_wake_waiters(struct fuse_conn *fc)
+{
+}
+
+static inline void fuse_ext_map_dax_inode_detach_map(struct fuse_inode *fi)
+{
+}
+
+static inline void fuse_ext_map_dax_inode_remove(struct fuse_conn *fc,
+						 struct fuse_inode *fi)
+{
+}
+
+static inline void fuse_ext_map_dax_wait_revoke(struct fuse_mount *fm)
+{
+}
+#endif
 #endif /* _FS_FUSE_I_H */
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index b93a43a..752414b 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -106,6 +106,8 @@ static struct inode *fuse_alloc_inode(struct super_block *sb)
 	if (IS_ENABLED(CONFIG_FUSE_PASSTHROUGH))
 		fuse_inode_backing_set(fi, NULL);
 
+	fuse_ext_map_dax_inode_init(fi);
+
 	return &fi->inode;
 
 out_free_forget:
@@ -148,6 +150,7 @@ static void fuse_evict_inode(struct inode *inode)
 
 	if (IS_DAX(inode))
 		dax_break_layout_final(inode);
+	fuse_ext_map_dax_inode_remove(fc, fi);
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
@@ -1064,6 +1067,7 @@ void fuse_conn_init(struct fuse_conn *fc, struct fuse_mount *fm,
 
 	if (IS_ENABLED(CONFIG_FUSE_PASSTHROUGH))
 		fuse_backing_files_init(fc);
+	fuse_ext_map_dax_conn_init(fc);
 
 	INIT_LIST_HEAD(&fc->mounts);
 	list_add(&fm->fc_entry, &fc->mounts);
@@ -2112,16 +2116,24 @@ void fuse_conn_destroy(struct fuse_mount *fm)
 }
 EXPORT_SYMBOL_GPL(fuse_conn_destroy);
 
-static void fuse_sb_destroy(struct super_block *sb)
+static bool fuse_sb_destroy(struct super_block *sb)
 {
 	struct fuse_mount *fm = get_fuse_mount_super(sb);
-	bool last;
+	bool last = false;
 
 	if (sb->s_root) {
 		last = fuse_mount_remove(fm);
 		if (last)
 			fuse_conn_destroy(fm);
 	}
+
+#if IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) && IS_ENABLED(CONFIG_FS_DAX)
+	down_write(&fm->fc->killsb);
+	fm->dax_unmounting = true;
+	up_write(&fm->fc->killsb);
+	fuse_ext_map_dax_wait_revoke(fm);
+#endif
+	return last;
 }
 
 void fuse_mount_destroy(struct fuse_mount *fm)
@@ -2133,9 +2145,19 @@ EXPORT_SYMBOL(fuse_mount_destroy);
 
 static void fuse_kill_sb_anon(struct super_block *sb)
 {
-	fuse_sb_destroy(sb);
+	struct fuse_mount *fm = get_fuse_mount_super(sb);
+#if IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) && IS_ENABLED(CONFIG_FS_DAX)
+	u64 conn_id = fm->fc->dax_conn_id;
+#else
+	u64 conn_id = 0;
+#endif
+	bool last;
+
+	last = fuse_sb_destroy(sb);
 	kill_anon_super(sb);
-	fuse_mount_destroy(get_fuse_mount_super(sb));
+	fuse_mount_destroy(fm);
+	if (last)
+		fuse_dax_flush_conn(conn_id);
 }
 
 static struct file_system_type fuse_fs_type = {
@@ -2151,9 +2173,19 @@ MODULE_ALIAS_FS("fuse");
 #ifdef CONFIG_BLOCK
 static void fuse_kill_sb_blk(struct super_block *sb)
 {
-	fuse_sb_destroy(sb);
+	struct fuse_mount *fm = get_fuse_mount_super(sb);
+#if IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) && IS_ENABLED(CONFIG_FS_DAX)
+	u64 conn_id = fm->fc->dax_conn_id;
+#else
+	u64 conn_id = 0;
+#endif
+	bool last;
+
+	last = fuse_sb_destroy(sb);
 	kill_block_super(sb);
-	fuse_mount_destroy(get_fuse_mount_super(sb));
+	fuse_mount_destroy(fm);
+	if (last)
+		fuse_dax_flush_conn(conn_id);
 }
 
 static struct file_system_type fuseblk_fs_type = {
@@ -2205,24 +2237,30 @@ static int __init fuse_fs_init(void)
 	if (!fuse_inode_cachep)
 		goto out;
 
-	err = register_fuseblk();
+	err = fuse_ext_map_dax_init();
 	if (err)
 		goto out2;
 
-	err = register_filesystem(&fuse_fs_type);
+	err = register_fuseblk();
 	if (err)
 		goto out3;
 
-	err = fuse_sysctl_register();
+	err = register_filesystem(&fuse_fs_type);
 	if (err)
 		goto out4;
 
+	err = fuse_sysctl_register();
+	if (err)
+		goto out5;
+
 	return 0;
 
- out4:
+ out5:
 	unregister_filesystem(&fuse_fs_type);
- out3:
+ out4:
 	unregister_fuseblk();
+ out3:
+	fuse_ext_map_dax_exit();
  out2:
 	kmem_cache_destroy(fuse_inode_cachep);
  out:
@@ -2234,6 +2272,7 @@ static void fuse_fs_cleanup(void)
 	fuse_sysctl_unregister();
 	unregister_filesystem(&fuse_fs_type);
 	unregister_fuseblk();
+	fuse_ext_map_dax_exit();
 
 	/*
 	 * Make sure all delayed rcu free inodes are flushed before we
diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index a571d54..2ca3d94 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -82,26 +82,78 @@ static void fuse_file_cached_io_release(struct fuse_file *ff,
 /* Start strictly uncached io mode where cache access is not allowed */
 int fuse_inode_uncached_io_start(struct fuse_inode *fi, struct fuse_backing *fb)
 {
+	struct fuse_conn *fc = get_fuse_conn(&fi->inode);
 	struct fuse_backing *oldfb;
+	struct fuse_backing *put_fb = NULL;
+	struct fuse_dax_attach_ctx dax_ctx;
+	bool attached = false;
+	bool force_pool = false;
+	bool wake = false;
+	int err;
 
-	guard(spinlock)(&fi->lock);
-	/* deny conflicting backing files on same fuse inode */
-	oldfb = fuse_inode_backing(fi);
-	if (fb && oldfb && oldfb != fb)
-		return -EBUSY;
+	/* Fast path: non-DAX or already attached with matching backing. */
+	scoped_guard(spinlock, &fi->lock) {
+		oldfb = fuse_inode_backing(fi);
+		if (fb && oldfb && oldfb != fb)
+			return -EBUSY;
+
+		if (fi->iocachectr > 0)
+			return -ETXTBSY;
+
+		if (!fb || oldfb || !fuse_ext_map_dax_need_attach(fi, fb)) {
+			fi->iocachectr--;
+			if (fb && !oldfb) {
+				oldfb = fuse_inode_backing_set(fi, fb);
+				WARN_ON_ONCE(oldfb);
+			} else {
+				put_fb = fb;
+			}
+			attached = true;
+		}
+	}
+	if (attached) {
+		fuse_backing_put(put_fb);
+		return 0;
+	}
 
-	if (fi->iocachectr > 0)
-		return -ETXTBSY;
+retry:
+	err = fuse_ext_map_dax_prepare_attach(fi, fb, &dax_ctx, force_pool);
+	if (err)
+		return err;
+
+	err = 0;
+	scoped_guard(spinlock, &fi->lock) {
+		oldfb = fuse_inode_backing(fi);
+		if (fb && oldfb && oldfb != fb) {
+			err = -EBUSY;
+		} else if (fi->iocachectr > 0) {
+			err = -ETXTBSY;
+		} else if (!oldfb) {
+			err = fuse_ext_map_dax_commit_attach(fc, fi, fb,
+							     &dax_ctx, &wake);
+			if (!err) {
+				fi->iocachectr--;
+				oldfb = fuse_inode_backing_set(fi, fb);
+				WARN_ON_ONCE(oldfb);
+			}
+		} else {
+			fi->iocachectr--;
+			put_fb = fb;
+		}
+	}
 
-	fi->iocachectr--;
+	fuse_ext_map_dax_free_attach(&dax_ctx);
+	if (wake)
+		fuse_ext_map_dax_wake_waiters(fc);
 
-	/* fuse inode holds a single refcount of backing file */
-	if (fb && !oldfb) {
-		oldfb = fuse_inode_backing_set(fi, fb);
-		WARN_ON_ONCE(oldfb != NULL);
-	} else {
-		fuse_backing_put(fb);
+	if (err == -EAGAIN) {
+		force_pool = true;
+		goto retry;
 	}
+	if (err)
+		return err;
+
+	fuse_backing_put(put_fb);
 	return 0;
 }
 
@@ -115,6 +167,8 @@ static int fuse_file_uncached_io_open(struct inode *inode,
 
 	err = fuse_inode_uncached_io_start(fi, fb);
 	if (err) {
+		if (err == -ENOMEM)
+			return err;
 		if (err == -EBUSY)
 			return fuse_EIO("mismatched backing");
 		return fuse_EIO("conflicting caching mode");
@@ -135,6 +189,7 @@ void fuse_inode_uncached_io_end(struct fuse_inode *fi)
 	if (!fi->iocachectr) {
 		wake_up(&fi->direct_io_waitq);
 		oldfb = fuse_inode_backing_set(fi, NULL);
+		fuse_ext_map_dax_inode_detach_map(fi);
 	}
 	spin_unlock(&fi->lock);
 	if (oldfb)
-- 
2.50.1 (Apple Git-155)

