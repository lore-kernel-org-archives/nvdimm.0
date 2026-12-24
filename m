Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109266;
	b=u/r9FGP0QOaXUadxXrm57ocBcUwA2eomih9JYC0p8cGWztUrn/SzE9WegnmGW026hiig
	 84bzYq1BdAz/Z1wePBm88fFnzoNJ4WMBwIrmDoCt2iI5U4cdEoea+itH4cXSRA+kymmvX
	 Cs3j3JNdAoIGONT7ceTlq3KyUdHYZZiDu9ucel5ZWYadLPnRXDRMWSrykj9ALfecSYIUp
	 1vr1NogEEVhFK8PIlIqdcdP6ZVixo8/xUt3sjL17YOODXTggKjuysQBqRkcSWeQQMm2LB
	 9/o+Zz9TqvYr6BEQacTTchSNN+ZZNyK4vG8xBvwnb/blGf/LIyUYq1TCiN6Fn8v/mpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bxlINNFUenlmBLDhCJ7XOzn2OhsCeDcvt4uJq0ZMoAw=;
	b=pVtKz1d6BfjFWV0MTWFr9mDh6NAolszsdWTw/ks20cvb0aWs9wkfIupxNc4QB/HYcYCp
	 z3awFsktPPDeuNaGBdia3+ADAGgc9YaNuVrcCSWtvzVAcBG28M78Ncl3ROQ7MXOCRHlsi
	 oaIeMGObL3LkORy1RFQN6piB8edade84wfeBJePbZqJoPiwhctFMESE7Y/CYYjo/rusEd
	 Ery3WkFrsKIKTWJRXjtDIrceICllH81loermb16HtJ63p10FGQNfTuaIC2XPYgpMkfPBS
	 nzTkGw9WdlTeqw4SnQghVdhcirRDKvo7/5p7RkyBcYiaNLtJE/uB1nIGzM1Bd9MAg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJaNz+3D;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F114B606A320
	for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 10:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F114B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJaNz+3D
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38d03109f4cso366205eec.0
        for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 02:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109265; x=1798714065; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bxlINNFUenlmBLDhCJ7XOzn2OhsCeDcvt4uJq0ZMoAw=;
        b=hJaNz+3Dal92I23cQQoFJhHPxyl9B659cwupzPqz/Vbg6AyP1y0S897aYGTWwH5vWG
         QnKwWBkL9TzWU/zgS0eGXu4J+WsTLuaXO1AaGZ35QO1ZRDa/tVaYQ1opwhEPM+EwZZwz
         0+aDHDH+2s7xoCREqtKvDrflY69rldN3OXW76pl0PoL0NwPgY4cSlL3F7pw/pf0xjCNr
         nzIWBf4ASjyU1vAF/vMWv0CTH8+YZatCat9o+i0xNJbAFxAhJ9PBBwwW8FrrQyuOdrwv
         zd5dY4VM2Wy6vM1JwDFgBTvUg5ciHuW9en3TgC6hMB175EQktCoqGqmqG3lL912Se3Vg
         3OCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109265; x=1798714065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bxlINNFUenlmBLDhCJ7XOzn2OhsCeDcvt4uJq0ZMoAw=;
        b=StTuIh639sKWok4KfiUy4Iyv17zhiURDga53GSvrGzCcOmwWBK1zT3f2VAOXpOrAMC
         N7JBjdaOxt6FYAw8str05SVx3Gqk7DJs5IrKpgDLabHhiqWGc4iNtlAprbTy1Nu2Thkw
         DtSuHDHOGln4eYzHM26+fowHCWI8xKQgGQ+iVC0aMSbcsvSFk7S0RZqRN0Ue1WE5K7Bj
         iu444fJH6VmiPtUej3JgjwNi3pXVtDJiN4BMvh/0A5D6YORK6jNm0ymRdh3IjgoxII5T
         nzEIioY70+IklvlOlozLAXjH1aMwsMnBV3Svjv2+SXScGFFfvWEJ3jgT+V5uKobiZTqR
         qY7w==
X-Forwarded-Encrypted: i=1; AL+hErHR8rOJgsV823dfd35m0tKVwnvsV/fbtmPuHvokPBl7b/nHIm/dt08MAMo6ZfL6/Um931P4Cx4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHbBOlmN8NpdBTU3jDSKhvP2zvNkWFjjJBjgX0p3qpOh5RsFeMv
	MUZZKCVmDIcXktRVOZ2Qs/6H777Auvj4ACdoU9f+D+r/lOIFDljqXw4k
X-Gm-Gg: AZFdTZcdAfHGB7vG7MotIa43AuzK7RYm5Eklcg+5plRz353Hcyt1sT5rr/3Xib81Lmk
	hB6wGCzxeE934x6XPI3WKzRMKbnG7WSSgu5x8vQKBjFsFDVA+lgzro5OrLOiM9upyIamnK3cg2O
	elBYOFughQm8TCfDEE+0moiFFr3+F/xhMTUuEgoJ7DkvyPYVqqGpXwQo1RYTcRa5oNP16HCHrUb
	JJth3mhNzzv1TT5izKmfMH8/gI12m0j2JwF6qhUKzovLNV8ckyJiNnKlZBAi1osnokjkkO439JL
	zP1oIE5yJL2W80Maww9izJRgsHThgqCIWktOsOJuUssAXKmqmovL5msECxCKZwaOWh+iCW0FLtM
	aaPhrr/Fx9z3EXv8le+3yIj2jBxf2w+Eqz9J/NK3lhg6+dikEVLoIdJ7u6qoxTIGQhVuszELPyJ
	pfSvyz9+bjmy7bY0WzQeiRdgyvM6w8ck1OgUE4RspcSjWDrpBs7KBbK48q0bX38ddsmkzNAuBwV
	yyWAgRJMc/b1/2/h5/tQVe5XOaLcI8LlDg9sZalXXQh64nha6s8gL9KCXx45bJXOKyiuCoSYZco
	6fHzgyrbk7j7NR2tqb6jcRR6o8W2S5TaXX9LGr2ABsFN5XnfvTKaV8krlEBOT4yJJ9BL8DXuCGJ
	kWGnfQ5d2qL9GSJ4=
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr12093470eec.10.1798109264853;
        Thu, 24 Dec 2026 02:47:44 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm4122253eec.7.2026.12.24.02.47.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 02:47:44 -0800 (PST)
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
Subject: [PATCH v11] fuse: revoke extmap DAX mappings on device removal
Date: Thu, 24 Dec 2026 18:47:38 +0800
Message-ID: <20261224104738.10046-1-zhuruofan.zrf@alibaba-inc.com>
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

Track FUSE extmap-DAX inodes on their fuse_conn (fc->dax_inodes /
fc->dax_evicting_inodes, protected by fc->dax_inodes_lock) from
fuse_init_inode() until after dax_break_layout_final() completes in
fuse_evict_inode(), and handle MF_MEM_PRE_REMOVE in
fuse_dax_notify_failure() (as well as FUSE_BACKING_DAXDEV teardown
before fs_put_dax()) while the device and its vmemmap are still alive:

1. Mark fb->dax_error = true with WRITE_ONCE() (paired with READ_ONCE()
   in fuse_ext_map_iomap_begin()) so all subsequent faults fail cleanly
   with -EIO / VM_FAULT_SIGBUS.  Initialize fb->fc before fs_dax_get()
   publishes the holder and take a connection reference via
   refcount_inc_not_zero(&fb->fc->count) under rcu_read_lock().
2. Walk fc->dax_inodes under down_read(&fc->killsb) using a monotonic
   revocation generation (fc->dax_revoke_gen, updated on each inode only
   after revocation completes) so concurrent revocations serialize safely
   and newly created inodes cannot livelock the walk.  For each live
   inode on an active mount, take filemap_invalidate_lock() and call
   dax_break_layout_inode() with a fuse_wait_dax_page() callback that
   drops filemap_invalidate_lock() across schedule() (matching
   ext4_wait_dax_page()) so multi-page GUP holders can fault subsequent
   pages, receive SIGBUS, and release earlier pins without deadlocking,
   while the final unmap and dax_delete_mapping_range() still execute
   under filemap_invalidate_lock().  If signal_pending(current) causes
   dax_break_layout_inode() to return -ERESTARTSYS while a pin remains,
   drop filemap_invalidate_lock(), sleep uninterruptibly for a jiffy,
   and retry so device removal never aborts with live DAX entries.
3. For inodes already undergoing eviction (I_FREEING) or belonging to a
   mount marked fm->dax_unmounting by fuse_sb_destroy() after
   fuse_conn_destroy() completes (immediately before kill_anon_super() /
   kill_block_super() runs evict_inodes()), move them to
   fc->dax_evicting_inodes and wait on fc->dax_evict_waitq until
   fuse_evict_inode() finishes dax_break_layout_final() and removes them
   from the list.  Because fm->dax_unmounting is only set after
   fuse_conn_destroy() returns, a revocation racing with
   fuse_send_destroy() revokes live inodes directly instead of waiting
   for evict_inodes().
4. Defer published FUSE_BACKING_DAXDEV revocation and fs_put_dax() from
   fuse_backing_free() onto a dedicated WQ_UNBOUND workqueue
   (fuse_dax_wq, destroyed before rcu_barrier() in fuse_fs_cleanup()) so
   fuse_backing_put() from fuse_evict_inode(), dispose_list(), or close()
   cannot deadlock on fc->killsb, sibling evicting inodes, or caller-held
   GUP pins.  Track pending frees per dax_device so an immediate reopen
   on the same device waits interruptibly rather than failing with
   -EBUSY, and skip revocation on unpublished open error paths without
   clearing fb->fc.
5. Move fuse_backing_put() outside fi->lock in
   fuse_inode_uncached_io_start() so backing teardown never runs in
   atomic context.

In-flight dax_iomap_rw() accesses remain protected by kill_dax()'s
clear_bit(DAXDEV_ALIVE) + synchronize_srcu(&dax_srcu) right after
MF_MEM_PRE_REMOVE returns.

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
Changes since v10:
- Replace lazy post-memunmap_pages() recovery in fs/dax.c, mm/memremap.c,
  and drivers/dax/ with eager MF_MEM_PRE_REMOVE revocation strictly inside
  fs/fuse/, covering active user VMAs, GUP/DMA pins, in-flight faults, and
  cached inodes while vmemmap is still alive (matching XFS's
  xfs_dax_notify_failure() model).
- Track extmap-DAX inodes per fuse_conn across fuse_init_inode() ->
  fuse_evict_inode(), handle MF_MEM_PRE_REMOVE in fuse_dax_notify_failure(),
  and defer published FUSE_BACKING_DAXDEV revocation + fs_put_dax() to a
  dedicated WQ_UNBOUND workqueue (fuse_dax_wq) with per-dax_device pending
  wait on immediate reopen and no spurious revocation on open error paths.
- Use dax_break_layout_inode() with fuse_wait_dax_page() (dropping
  filemap_invalidate_lock() across schedule(), plus uninterruptible retry on
  signal_pending()) to avoid multi-page GUP deadlocks while serializing the
  final unmap and dax_delete_mapping_range() against concurrent faults.
- Gate evict_inodes() handoff on fm->dax_unmounting set after
  fuse_conn_destroy() in fuse_sb_destroy() so revocation cannot deadlock
  against fuse_send_destroy().
- Move fuse_backing_put() outside fi->lock in fuse_inode_uncached_io_start().

 fs/fuse/backing.c | 103 +++++++++++++++++++++++---
 fs/fuse/ext_map.c | 183 +++++++++++++++++++++++++++++++++++++++++++++-
 fs/fuse/fuse_i.h  |  75 +++++++++++++++++++
 fs/fuse/inode.c   |  27 +++++--
 fs/fuse/iomode.c  |  39 +++++-----
 5 files changed, 393 insertions(+), 34 deletions(-)

diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 7d01990..72782e5 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -10,7 +10,13 @@
 
 #include <linux/file.h>
 #include <linux/dax.h>
+#include <linux/mm.h>
 #include <linux/rhashtable.h>
+#include <linux/wait.h>
+
+static DEFINE_SPINLOCK(fuse_dax_free_lock);
+static LIST_HEAD(fuse_dax_free_list);
+static DECLARE_WAIT_QUEUE_HEAD(fuse_dax_free_waitq);
 
 static struct fuse_backing *fuse_backing_get(struct fuse_backing *fb)
 {
@@ -19,7 +25,42 @@ static struct fuse_backing *fuse_backing_get(struct fuse_backing *fb)
 	return NULL;
 }
 
-static void fuse_backing_free(struct fuse_backing *fb)
+static bool fuse_dax_free_pending(struct dax_device *daxdev)
+{
+	struct fuse_backing *fb;
+
+	guard(spinlock)(&fuse_dax_free_lock);
+	list_for_each_entry(fb, &fuse_dax_free_list, dax_free_entry) {
+		if (fb->dax_dev == daxdev)
+			return true;
+	}
+	return false;
+}
+
+static void fuse_backing_dax_free_work(struct work_struct *work)
+{
+	struct fuse_backing *fb = container_of(work, struct fuse_backing,
+					       dax_free_work);
+	struct fuse_conn *fc = fb->fc;
+
+	/*
+	 * Revoke any remaining DAX entries left in closed-but-cached inodes
+	 * before detaching as holder of @dax_dev so a later device unbind
+	 * cannot free vmemmap under stale entries.
+	 */
+	fuse_ext_map_dax_revoke(fc);
+	fs_put_dax(fb->dax_dev, fb);
+
+	spin_lock(&fuse_dax_free_lock);
+	list_del_init(&fb->dax_free_entry);
+	spin_unlock(&fuse_dax_free_lock);
+	wake_up_all(&fuse_dax_free_waitq);
+
+	fuse_conn_put(fc);
+	kfree_rcu(fb, rcu);
+}
+
+static void __fuse_backing_free(struct fuse_backing *fb, bool revoke_dax)
 {
 	pr_debug("%s: fb=0x%p\n", __func__, fb);
 
@@ -30,6 +71,22 @@ static void fuse_backing_free(struct fuse_backing *fb)
 		break;
 
 	case FUSE_BACKING_DAXDEV:
+		WRITE_ONCE(fb->dax_error, true);
+		/*
+		 * Defer DAX revocation and fs_put_dax() off the caller's
+		 * context so fuse_backing_put() from fuse_evict_inode(),
+		 * dispose_list(), or close() cannot deadlock on fc->killsb,
+		 * evicting sibling inodes, or caller-held GUP pins.
+		 */
+		if (revoke_dax && refcount_inc_not_zero(&fb->fc->count)) {
+			INIT_WORK(&fb->dax_free_work,
+				  fuse_backing_dax_free_work);
+			spin_lock(&fuse_dax_free_lock);
+			list_add_tail(&fb->dax_free_entry, &fuse_dax_free_list);
+			spin_unlock(&fuse_dax_free_lock);
+			fuse_ext_map_dax_queue_work(&fb->dax_free_work);
+			return;
+		}
 		fs_put_dax(fb->dax_dev, fb);
 		break;
 
@@ -40,6 +97,11 @@ static void fuse_backing_free(struct fuse_backing *fb)
 	kfree_rcu(fb, rcu);
 }
 
+static void fuse_backing_free(struct fuse_backing *fb)
+{
+	__fuse_backing_free(fb, true);
+}
+
 void fuse_backing_put(struct fuse_backing *fb)
 {
 	if (fb && refcount_dec_and_test(&fb->count))
@@ -114,13 +176,23 @@ int fuse_backing_close_64(struct fuse_conn *fc, u64 backing_id)
 
 static int fuse_dax_notify_failure(struct dax_device *daxdev, u64 offset, u64 len, int mf_flags)
 {
+	struct fuse_conn *fc = NULL;
 	struct fuse_backing *fb;
 
-	guard(rcu)();
+	scoped_guard(rcu) {
+		fb = dax_holder(daxdev);
+		if (fb) {
+			WRITE_ONCE(fb->dax_error, true);
+			if ((mf_flags & MF_MEM_PRE_REMOVE) &&
+			    refcount_inc_not_zero(&fb->fc->count))
+				fc = fb->fc;
+		}
+	}
 
-	fb = dax_holder(daxdev);
-	if (fb)
-		fb->dax_error = true;
+	if (fc) {
+		fuse_ext_map_dax_revoke(fc);
+		fuse_conn_put(fc);
+	}
 
 	return 0;
 }
@@ -166,10 +238,21 @@ static int fuse_backing_open_file(struct fuse_conn *fc, struct fuse_backing *fb,
 
 		err = -EPERM;
 		if (capable(CAP_SYS_RAWIO)) {
+			/*
+			 * Initialize fb fields before fs_dax_get() publishes
+			 * @fb as the dax_device holder so a concurrent
+			 * fuse_dax_notify_failure() observes a valid fb->fc.
+			 */
+			fb->type = FUSE_BACKING_DAXDEV;
+			fb->dax_dev = daxdev;
+			fb->fc = fc;
 			err = fs_dax_get(daxdev, fb, &fuse_dax_holder_ops);
-			if (!err) {
-				fb->type = FUSE_BACKING_DAXDEV;
-				fb->dax_dev = daxdev;
+			if (err == -EBUSY) {
+				err = wait_event_interruptible(fuse_dax_free_waitq,
+							       !fuse_dax_free_pending(daxdev));
+				if (!err)
+					err = fs_dax_get(daxdev, fb,
+							 &fuse_dax_holder_ops);
 			}
 		}
 		put_dax(daxdev);
@@ -222,7 +305,7 @@ int fuse_backing_open_64(struct fuse_conn *fc, struct fuse_backing_create_in *ma
 	fb->backing_id = map->backing_id;
 	res = fuse_backing_add_64(fc, fb);
 	if (res < 0)
-		fuse_backing_free(fb);
+		__fuse_backing_free(fb, false);
 
 	return res;
 }
@@ -246,7 +329,7 @@ int fuse_backing_open(struct fuse_conn *fc, struct fuse_backing_map *map)
 	if (!IS_ERR(fb)) {
 		res = fuse_backing_id_alloc(fc, fb);
 		if (res < 0) {
-			fuse_backing_free(fb);
+			__fuse_backing_free(fb, false);
 			fb = NULL;
 		}
 	}
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..5d6b5a2 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -7,6 +7,31 @@
 #include <linux/sort.h>
 #include <linux/log2.h>
 #include <linux/math64.h>
+#include <linux/sched.h>
+#include <linux/sched/signal.h>
+#include <linux/wait.h>
+
+static struct workqueue_struct *fuse_dax_wq;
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
 
 struct fuse_iext {
 	u64 start;
@@ -186,7 +211,7 @@ static int fuse_ext_map_iomap_begin(struct inode *inode, loff_t offset, loff_t l
 	if (WARN_ON(fie->backing->type != FUSE_BACKING_DAXDEV))
 		return fuse_EIO("wrong type backing for extent");
 
-	if (fie->backing->dax_error) {
+	if (READ_ONCE(fie->backing->dax_error)) {
 		fuse_make_bad(inode);
 		return fuse_EIO("dax error");
 	}
@@ -376,3 +401,159 @@ err_put:
 	fuse_backing_put(fb);
 	return err;
 }
+
+void fuse_ext_map_dax_conn_init(struct fuse_conn *fc)
+{
+	spin_lock_init(&fc->dax_inodes_lock);
+	INIT_LIST_HEAD(&fc->dax_inodes);
+	INIT_LIST_HEAD(&fc->dax_evicting_inodes);
+	init_waitqueue_head(&fc->dax_evict_waitq);
+}
+
+void fuse_ext_map_dax_inode_init(struct fuse_inode *fi)
+{
+	INIT_LIST_HEAD(&fi->dax_entry);
+}
+
+void fuse_ext_map_dax_inode_add(struct fuse_conn *fc, struct fuse_inode *fi)
+{
+	spin_lock(&fc->dax_inodes_lock);
+	fi->dax_revoke_gen = fc->dax_revoke_gen;
+	list_add_tail(&fi->dax_entry, &fc->dax_inodes);
+	set_bit(FUSE_I_DAX_LIST, &fi->state);
+	spin_unlock(&fc->dax_inodes_lock);
+}
+
+void fuse_ext_map_dax_inode_remove(struct fuse_conn *fc, struct fuse_inode *fi)
+{
+	if (!test_bit(FUSE_I_DAX_LIST, &fi->state))
+		return;
+
+	spin_lock(&fc->dax_inodes_lock);
+	list_del_init(&fi->dax_entry);
+	clear_bit(FUSE_I_DAX_LIST, &fi->state);
+	spin_unlock(&fc->dax_inodes_lock);
+	wake_up_all(&fc->dax_evict_waitq);
+}
+
+static void fuse_wait_dax_page(struct inode *inode)
+{
+	filemap_invalidate_unlock(inode->i_mapping);
+	schedule();
+	filemap_invalidate_lock(inode->i_mapping);
+}
+
+static void fuse_ext_map_dax_break_layout(struct inode *inode)
+{
+	filemap_invalidate_lock(inode->i_mapping);
+	while (!mapping_empty(inode->i_mapping)) {
+		if (!dax_break_layout_inode(inode,
+					    signal_pending(current) ?
+					    NULL : fuse_wait_dax_page))
+			break;
+
+		/*
+		 * dax_break_layout_inode() only fails with -ERESTARTSYS when
+		 * signal_pending(current) is set while a page is still pinned.
+		 * Device removal cannot abort with live DAX entries, so drop
+		 * invalidate_lock to let multi-page GUP holders make progress
+		 * and sleep uninterruptibly before rechecking.
+		 */
+		filemap_invalidate_unlock(inode->i_mapping);
+		schedule_timeout_uninterruptible(1);
+		filemap_invalidate_lock(inode->i_mapping);
+	}
+	filemap_invalidate_unlock(inode->i_mapping);
+}
+
+/*
+ * Unmap user VMAs, drain in-flight faults and GUP/DMA pins, and clear DAX
+ * XArray entries on all extmap-DAX inodes of @fc while the backing device's
+ * vmemmap is still alive.  Wait for any inodes already undergoing eviction or
+ * superblock teardown to finish dax_break_layout_final() before returning.
+ */
+void fuse_ext_map_dax_revoke(struct fuse_conn *fc)
+{
+	u64 target_gen;
+
+	spin_lock(&fc->dax_inodes_lock);
+	target_gen = ++fc->dax_revoke_gen;
+	spin_unlock(&fc->dax_inodes_lock);
+
+	for (;;) {
+		struct fuse_inode *fi, *tmp;
+		struct inode *inode = NULL;
+		bool wait_will_free = false;
+
+		down_read(&fc->killsb);
+		spin_lock(&fc->dax_inodes_lock);
+		list_for_each_entry_safe(fi, tmp, &fc->dax_inodes, dax_entry) {
+			struct fuse_mount *fm;
+
+			if (fi->dax_revoke_gen >= target_gen)
+				continue;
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
+					       &fc->dax_evicting_inodes);
+				continue;
+			}
+
+			inode = igrab(&fi->inode);
+			if (inode) {
+				list_move_tail(&fi->dax_entry, &fc->dax_inodes);
+				break;
+			}
+
+			if (inode_state_read_once(&fi->inode) & I_FREEING)
+				list_move_tail(&fi->dax_entry,
+					       &fc->dax_evicting_inodes);
+			else
+				wait_will_free = true;
+		}
+
+		if (!inode) {
+			bool wait_evict = !list_empty(&fc->dax_evicting_inodes);
+			DEFINE_WAIT(wait);
+
+			if (!wait_evict && !wait_will_free) {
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
+
+		fuse_ext_map_dax_break_layout(inode);
+
+		spin_lock(&fc->dax_inodes_lock);
+		fi = get_fuse_inode(inode);
+		if (fi->dax_revoke_gen < target_gen)
+			fi->dax_revoke_gen = target_gen;
+		spin_unlock(&fc->dax_inodes_lock);
+
+		iput(inode);
+		up_read(&fc->killsb);
+		cond_resched();
+	}
+}
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index f2acbe4..9037650 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -97,6 +97,8 @@ enum fuse_backing_type {
 
 struct fuse_iext;
 
+struct fuse_conn;
+
 /* Container for data related to mapping to backing file */
 struct fuse_backing {
 	enum fuse_backing_type type;
@@ -108,6 +110,9 @@ struct fuse_backing {
 		};
 		struct {
 			struct dax_device *dax_dev;
+			struct fuse_conn *fc;
+			struct work_struct dax_free_work;
+			struct list_head dax_free_entry;
 			bool dax_error;
 		};
 		struct {
@@ -257,6 +262,12 @@ struct fuse_inode {
 #ifdef CONFIG_FUSE_PASSTHROUGH
 	/** @fb: Reference to backing file in passthrough mode */
 	struct fuse_backing *fb;
+
+	/** @dax_entry: Entry on fc->dax_inodes or fc->dax_evicting_inodes */
+	struct list_head dax_entry;
+
+	/** @dax_revoke_gen: Latest completed DAX revocation generation */
+	u64 dax_revoke_gen;
 #endif
 
 	/**
@@ -285,6 +296,8 @@ enum {
 	 * or the fuse server has an exclusive "lease" on distributed fs
 	 */
 	FUSE_I_EXCLUSIVE,
+	/* Tracked on fc->dax_inodes or fc->dax_evicting_inodes */
+	FUSE_I_DAX_LIST,
 };
 
 struct fuse_conn;
@@ -827,6 +840,24 @@ struct fuse_conn {
 		/** @backing_64_ht: 64 bit ID lookup hash table */
 		struct rhashtable backing_64_ht;
 	};
+
+	/** @dax_inodes_lock: Protects extmap-DAX inode lists and generation */
+	spinlock_t dax_inodes_lock;
+
+	/** @dax_inodes: Live extmap-DAX inodes belonging to this connection */
+	struct list_head dax_inodes;
+
+	/**
+	 * @dax_evicting_inodes: Extmap-DAX inodes undergoing eviction or
+	 * superblock teardown whose dax_break_layout_final() is draining
+	 */
+	struct list_head dax_evicting_inodes;
+
+	/** @dax_evict_waitq: Waitq for draining evicting extmap-DAX inodes */
+	wait_queue_head_t dax_evict_waitq;
+
+	/** @dax_revoke_gen: Monotonic generation for DAX revocation walks */
+	u64 dax_revoke_gen;
 #endif
 };
 
@@ -850,6 +881,9 @@ struct fuse_mount {
 	/* Entry on fc->mounts */
 	struct list_head fc_entry;
 	struct rcu_head rcu;
+
+	/* Superblock is about to enter kill_anon_super() / kill_block_super() */
+	bool dax_unmounting;
 };
 
 /*
@@ -1427,4 +1461,45 @@ int fuse_ext_map_mmap(struct file *file, struct vm_area_struct *vma);
 bool fuse_ext_map_is_dax(struct fuse_backing *fb);
 int fuse_ext_map_populate(struct fuse_conn *fc, struct fuse_notify_backing_map_out *arg,
 			  struct fuse_extent *ext);
+#ifdef CONFIG_FUSE_PASSTHROUGH
+int fuse_ext_map_dax_init(void);
+void fuse_ext_map_dax_exit(void);
+void fuse_ext_map_dax_queue_work(struct work_struct *work);
+void fuse_ext_map_dax_conn_init(struct fuse_conn *fc);
+void fuse_ext_map_dax_inode_init(struct fuse_inode *fi);
+void fuse_ext_map_dax_inode_add(struct fuse_conn *fc, struct fuse_inode *fi);
+void fuse_ext_map_dax_inode_remove(struct fuse_conn *fc, struct fuse_inode *fi);
+void fuse_ext_map_dax_revoke(struct fuse_conn *fc);
+#else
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
+static inline void fuse_ext_map_dax_inode_add(struct fuse_conn *fc,
+					      struct fuse_inode *fi)
+{
+}
+
+static inline void fuse_ext_map_dax_inode_remove(struct fuse_conn *fc,
+						 struct fuse_inode *fi)
+{
+}
+
+static inline void fuse_ext_map_dax_revoke(struct fuse_conn *fc)
+{
+}
+#endif
 #endif /* _FS_FUSE_I_H */
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index b93a43a..9cf485b 100644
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
@@ -481,6 +484,7 @@ static void fuse_init_inode(struct inode *inode, struct fuse_attr *attr,
 		    (attr->flags & FUSE_ATTR_DAX)) {
 			inode->i_flags |= S_DAX;
 			inode->i_data.a_ops = &fuse_dax_aops;
+			fuse_ext_map_dax_inode_add(fc, get_fuse_inode(inode));
 		}
 	} else if (S_ISDIR(inode->i_mode))
 		fuse_init_dir(inode);
@@ -1064,6 +1068,7 @@ void fuse_conn_init(struct fuse_conn *fc, struct fuse_mount *fm,
 
 	if (IS_ENABLED(CONFIG_FUSE_PASSTHROUGH))
 		fuse_backing_files_init(fc);
+	fuse_ext_map_dax_conn_init(fc);
 
 	INIT_LIST_HEAD(&fc->mounts);
 	list_add(&fm->fc_entry, &fc->mounts);
@@ -2115,6 +2120,7 @@ EXPORT_SYMBOL_GPL(fuse_conn_destroy);
 static void fuse_sb_destroy(struct super_block *sb)
 {
 	struct fuse_mount *fm = get_fuse_mount_super(sb);
+	struct fuse_conn *fc = fm->fc;
 	bool last;
 
 	if (sb->s_root) {
@@ -2122,6 +2128,10 @@ static void fuse_sb_destroy(struct super_block *sb)
 		if (last)
 			fuse_conn_destroy(fm);
 	}
+
+	down_write(&fc->killsb);
+	fm->dax_unmounting = true;
+	up_write(&fc->killsb);
 }
 
 void fuse_mount_destroy(struct fuse_mount *fm)
@@ -2205,24 +2215,30 @@ static int __init fuse_fs_init(void)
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
@@ -2234,6 +2250,7 @@ static void fuse_fs_cleanup(void)
 	fuse_sysctl_unregister();
 	unregister_filesystem(&fuse_fs_type);
 	unregister_fuseblk();
+	fuse_ext_map_dax_exit();
 
 	/*
 	 * Make sure all delayed rcu free inodes are flushed before we
diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index a571d54..7f2db6b 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -83,25 +83,28 @@ static void fuse_file_cached_io_release(struct fuse_file *ff,
 int fuse_inode_uncached_io_start(struct fuse_inode *fi, struct fuse_backing *fb)
 {
 	struct fuse_backing *oldfb;
-
-	guard(spinlock)(&fi->lock);
-	/* deny conflicting backing files on same fuse inode */
-	oldfb = fuse_inode_backing(fi);
-	if (fb && oldfb && oldfb != fb)
-		return -EBUSY;
-
-	if (fi->iocachectr > 0)
-		return -ETXTBSY;
-
-	fi->iocachectr--;
-
-	/* fuse inode holds a single refcount of backing file */
-	if (fb && !oldfb) {
-		oldfb = fuse_inode_backing_set(fi, fb);
-		WARN_ON_ONCE(oldfb != NULL);
-	} else {
-		fuse_backing_put(fb);
+	struct fuse_backing *put_fb = NULL;
+
+	scoped_guard(spinlock, &fi->lock) {
+		/* deny conflicting backing files on same fuse inode */
+		oldfb = fuse_inode_backing(fi);
+		if (fb && oldfb && oldfb != fb)
+			return -EBUSY;
+
+		if (fi->iocachectr > 0)
+			return -ETXTBSY;
+
+		fi->iocachectr--;
+
+		/* fuse inode holds a single refcount of backing file */
+		if (fb && !oldfb) {
+			oldfb = fuse_inode_backing_set(fi, fb);
+			WARN_ON_ONCE(oldfb);
+		} else {
+			put_fb = fb;
+		}
 	}
+	fuse_backing_put(put_fb);
 	return 0;
 }
 
-- 
2.50.1 (Apple Git-155)

