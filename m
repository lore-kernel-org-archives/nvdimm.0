Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110444;
	b=tmftIc7ZA6w+JljbXAYg5FYhE3NeKe+dHYfs0wR/VXLAVj2X+LXQ+o9BZG4GHfdSvEUz
	 kkDeLYzv1JFSwaN5nt0/qkx87b33h7Cl/pVWNrULmyfYW36bRaLR3OrPm+GjUQknX9Sj2
	 BKW2vHQXV7CuzQclj9DUVf4PZOk0sLCKBy34qXMI/Hu0ab7gTokDBeIB/voXBrFA62t8k
	 hKUfyveMA6SU5HfZj4A4uld+6hXWCDd6iWRkPzVtBc4YYUpixvagVdD3F1UM4HbBnI9eo
	 MCvwmW2mtup+8B26DHcUDZuLZLkz7p10bkIjTAgSNq2QMGvCuue9LekWD4IFmRqycNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bTOVgcD77haOncBJZWvarfcDZlcjjVxv9tKJbbVKGYo=;
	b=HzaAyUQZ1pimUTvaD7ODxZi+4+sKJS6v9Zt2ORds8LybjuNKEi533kNwxIqb5KKbG/ob
	 uqB/ibgEUyAtg1dhkoCWytXnMDMCUySPjPKt7B7hUN+VIcSdvWW/xIKElwdQ1810rx6R+
	 etoa6WT8cafnFiya18p2VE2cmNnhpnV2bibGYxSPGgKJvM8NbBaltkdXqf/ay1mUHXJvU
	 6wQIZsJL6TOiYxF9d4XCFiAPPFtcNuYKaHmb3B0GPN2VxfD8aqoG54BKoovW/WZkP0C6z
	 nP2BTMwUnYXylRp+3AX8Ial8YSQZ7Kg/fmacFJ4KSGbaUODftjEDCRVFP/podds0qcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHdgYNok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD53606A31A;
	Thu, 24 Dec 2026 11:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHdgYNok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802901F000D9;
	Thu, 24 Dec 2026 11:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110444;
	bh=bTOVgcD77haOncBJZWvarfcDZlcjjVxv9tKJbbVKGYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UHdgYNokRl0JkIUXM0wZEP91KhjQntKEeFpiealbGAU6lzKDRbYj2tzlbU8a1ZVXx
	 3MYTUsDI7Kcw+vcS6/ZY1wHCg358t4ZxrFHYsouGqHogsqheQ6zhNNEB2EvEYPLZ+G
	 CA1xHdntOwM1U4QUqZAt/s6Lyqvjd/gFe0kpO4UhxjZpwbk5noeSicSeby6XqbqNkx
	 D0C6pqLvY2j4Kzzylui5A1yV375UgVHJJLDbEcjmn/6+gY2rkbR5VlC3CuG8Rx+Ye7
	 Q2CNWis7CWX2gcjShDs4tdA+qzolkvUqtpTIA7AnDkB2oeTSzCaPUUqT/UP05rJu1U
	 vGLG/DnN45d2w==
Message-ID: <sashiko-outbox-287222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11] fuse: revoke extmap DAX mappings on device removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261224104738.10046-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224104738.10046-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 11:07:24 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] fuse: connection-wide DAX revocation can livelock on healthy
  devices
- [High] fuse: async fs_put_dax() deferral breaks close/umount release
  and races reopen
- [High] fuse: unprivileged GUP pins hang
  fuse_ext_map_dax_break_layout() forever
- [Medium] fuse: unscoped DAX revocation causes healthy TLB shootdowns
  and O(D*I) sweeps
- [Medium] fuse: module unload UAF in fuse_dax_notify_failure() without
  module ref
- [Medium] fuse: killsb rwsem deadlock in fuse_ext_map_dax_revoke() with
  splice notify
- [Medium] fuse: quadratic rescan under dax_inodes_lock in
  fuse_ext_map_dax_revoke()
- [Medium] fuse: unconditional wake_up_all() in
  fuse_ext_map_dax_inode_remove()
- [Medium] fuse: dax_error pushed to count cacheline in struct
  fuse_backing
- [Low] fuse: struct fuse_inode grows by 24 bytes without CONFIG_FS_DAX
  guard
--

commit a34038b18924a08602b499f62660e75d54bd75b3
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: revoke extmap DAX mappings on device removal

This commit tracks FUSE extmap-DAX inodes per fuse_conn and revokes their
DAX mappings on MF_MEM_PRE_REMOVE notifications and during deferred
FUSE_BACKING_DAXDEV teardown before fs_put_dax().

> diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
> index 6f454a40adc5f..a98f5f93191b0 100644
> --- a/fs/fuse/backing.c
> +++ b/fs/fuse/backing.c

[ ... ]

> +static void fuse_backing_dax_free_work(struct work_struct *work)
> +{
> +	struct fuse_backing *fb =3D container_of(work, struct fuse_backing,
> +					       dax_free_work);
> +	struct fuse_conn *fc =3D fb->fc;
> +
> +	/*
> +	 * Revoke any remaining DAX entries left in closed-but-cached inodes
> +	 * before detaching as holder of @dax_dev so a later device unbind
> +	 * cannot free vmemmap under stale entries.
> +	 */
> +	fuse_ext_map_dax_revoke(fc);
> +	fs_put_dax(fb->dax_dev, fb);

[Severity: Medium]
Should fuse_ext_map_dax_revoke() be scoped to the affected fuse_backing
or dax_device instead of sweeping every extmap-DAX inode on fc?

Both fuse_backing_dax_free_work() and fuse_dax_notify_failure() revoke
all inodes on fc->dax_inodes, even those backed by unrelated healthy DAX
devices.  On a multi-device mount, closing or unbinding one DAX device
unmaps user page tables, issues cross-CPU TLB shootdowns, and evicts DAX
XArray entries on all healthy files, triggering full re-fault storms.

Closing or unbinding D DAX backings on a connection with I inodes also
runs D full-connection sweeps in parallel, amplifying teardown to O(D * I).

[ ... ]

> @@ -30,6 +71,22 @@ static void fuse_backing_free(struct fuse_backing *fb)
>  		break;
> =20
>  	case FUSE_BACKING_DAXDEV:
> +		WRITE_ONCE(fb->dax_error, true);
> +		/*
> +		 * Defer DAX revocation and fs_put_dax() off the caller's
> +		 * context so fuse_backing_put() from fuse_evict_inode(),
> +		 * dispose_list(), or close() cannot deadlock on fc->killsb,
> +		 * evicting sibling inodes, or caller-held GUP pins.
> +		 */
> +		if (revoke_dax && refcount_inc_not_zero(&fb->fc->count)) {
> +			INIT_WORK(&fb->dax_free_work,
> +				  fuse_backing_dax_free_work);
> +			spin_lock(&fuse_dax_free_lock);
> +			list_add_tail(&fb->dax_free_entry, &fuse_dax_free_list);
> +			spin_unlock(&fuse_dax_free_lock);
> +			fuse_ext_map_dax_queue_work(&fb->dax_free_work);
> +			return;
> +		}
>  		fs_put_dax(fb->dax_dev, fb);
>  		break;

[Severity: High]
Does deferring fs_put_dax() onto fuse_dax_wq break the synchronous DAX
holder release contract on close and umount?

During fuse_kill_sb_anon() and fuse_kill_sb_blk(), kill_*_super() evicts
inodes while fc->count is still non-zero, so refcount_inc_not_zero()
succeeds and umount(2) returns without flushing fuse_dax_wq.  The same
happens on fuse_backing_close_64(), so any non-FUSE consumer claiming the
device immediately after close or umount fails with -EBUSY.

Worse, fuse_backing_open_file() only waits on fuse_dax_free_waitq when
fs_dax_get() returns -EBUSY.  If the device is unbound and rebound while
fb1's work item is still queued, a new holder fb2 attaches immediately:

CPU0                                kworker (fuse_dax_wq)
fuse_backing_put(fb1)
  queue fuse_backing_dax_free_work
/* close_64() or umount returns */
kill_dax(daxdev)  /* unbind */
run_dax(daxdev)   /* rebind */
fs_dax_get(daxdev, fb2, ops) -> 0
                                    fuse_backing_dax_free_work(fb1)
                                      fs_put_dax(daxdev, fb1)
                                        holder_ops =3D NULL  <-- clears fb2=
 ops
                                        cmpxchg(holder_data, fb1, NULL)

In drivers/dax/super.c:fs_put_dax(), holder_ops is unconditionally cleared
before cmpxchg(), firing WARN_ON(prev && prev !=3D holder) and silently
disabling MF_MEM_PRE_REMOVE revocation for fb2.

Even without an unbind, fuse_backing_open_file() has a TOCTOU window
between refcount_dec_and_test(&fb->count) and list_add_tail() where
fuse_dax_free_pending() returns false, so its single non-looping retry
still fails with -EBUSY.

[ ... ]

> @@ -114,13 +176,23 @@ int fuse_backing_close_64(struct fuse_conn *fc, u64=
 backing_id)
> =20
>  static int fuse_dax_notify_failure(struct dax_device *daxdev, u64 offset=
, u64 len, int mf_flags)
>  {
> +	struct fuse_conn *fc =3D NULL;
>  	struct fuse_backing *fb;
> =20
> -	guard(rcu)();
> +	scoped_guard(rcu) {
> +		fb =3D dax_holder(daxdev);
> +		if (fb) {
> +			WRITE_ONCE(fb->dax_error, true);
> +			if ((mf_flags & MF_MEM_PRE_REMOVE) &&
> +			    refcount_inc_not_zero(&fb->fc->count))
> +				fc =3D fb->fc;
> +		}
> +	}
> =20
> -	fb =3D dax_holder(daxdev);
> -	if (fb)
> -		fb->dax_error =3D true;
> +	if (fc) {
> +		fuse_ext_map_dax_revoke(fc);
> +		fuse_conn_put(fc);
> +	}
> =20
>  	return 0;
>  }

[Severity: Medium]
Can fuse.ko be unloaded while fuse_dax_notify_failure() is sleeping in
fuse_ext_map_dax_revoke() or before it calls fuse_conn_put()?

Neither fs_dax_get() nor fuse_backing_open_file() takes a reference on
THIS_MODULE, and fs_put_dax() clears holder_ops without synchronizing
dax_srcu.  When CONFIG_FUSE_FS=3Dm, unmounting and closing /dev/fuse drops
the module refcount to zero while fuse_dax_notify_failure() still holds
an fc reference:

CPU0 (kill_dax)                     CPU1 (umount + rmmod fuse)
dax_holder_notify_failure()
  fuse_dax_notify_failure()
    refcount_inc_not_zero(&fc->count)
    fuse_ext_map_dax_revoke(fc)
      /* sleeps outside RCU */
                                    umount + close /dev/fuse
                                    rmmod fuse -> fuse_fs_cleanup()
                                      fuse_ext_map_dax_exit()
                                      rcu_barrier()
                                      kmem_cache_destroy(...)
                                    free_module(fuse)
    fuse_conn_put(fc)  <-- use-after-free of module text/data

Because fuse_dax_notify_failure() runs outside RCU on the kill_dax()
thread, rcu_barrier() in fuse_fs_cleanup() finishes before fuse_conn_put()
runs and unmaps the module text under it.

> diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
> index 0c55440a67085..5d6b5a2fa7e21 100644
> --- a/fs/fuse/ext_map.c
> +++ b/fs/fuse/ext_map.c

[ ... ]

> +void fuse_ext_map_dax_inode_remove(struct fuse_conn *fc, struct fuse_ino=
de *fi)
> +{
> +	if (!test_bit(FUSE_I_DAX_LIST, &fi->state))
> +		return;
> +
> +	spin_lock(&fc->dax_inodes_lock);
> +	list_del_init(&fi->dax_entry);
> +	clear_bit(FUSE_I_DAX_LIST, &fi->state);
> +	spin_unlock(&fc->dax_inodes_lock);
> +	wake_up_all(&fc->dax_evict_waitq);
> +}

[Severity: Medium]
Can fuse_ext_map_dax_inode_remove() avoid calling wake_up_all() on every
extmap-DAX inode eviction when no revocation waiter is sleeping?

wake_up_all() unconditionally disables local IRQs and acquires the
waitqueue spinlock even when fc->dax_evict_waitq is empty, and in
struct fuse_conn dax_inodes_lock and dax_evict_waitq share the same
cacheline, adding contention under multi-core icache reclaim.

Because fuse_ext_map_dax_revoke() calls prepare_to_wait() while holding
fc->dax_inodes_lock, checking waitqueue_active(&fc->dax_evict_waitq)
under that lock before unlocking would skip wake_up_all() on normal
evictions.

[ ... ]

> +static void fuse_ext_map_dax_break_layout(struct inode *inode)
> +{
> +	filemap_invalidate_lock(inode->i_mapping);
> +	while (!mapping_empty(inode->i_mapping)) {
> +		if (!dax_break_layout_inode(inode,
> +					    signal_pending(current) ?
> +					    NULL : fuse_wait_dax_page))
> +			break;
> +
> +		/*
> +		 * dax_break_layout_inode() only fails with -ERESTARTSYS when
> +		 * signal_pending(current) is set while a page is still pinned.
> +		 * Device removal cannot abort with live DAX entries, so drop
> +		 * invalidate_lock to let multi-page GUP holders make progress
> +		 * and sleep uninterruptibly before rechecking.
> +		 */
> +		filemap_invalidate_unlock(inode->i_mapping);
> +		schedule_timeout_uninterruptible(1);
> +		filemap_invalidate_lock(inode->i_mapping);
> +	}
> +	filemap_invalidate_unlock(inode->i_mapping);
> +}

[Severity: High]
Can an unprivileged user hang fuse_ext_map_dax_break_layout() forever in
uninterruptible sleep by pinning a DAX page with vmsplice()?

vmsplice() into an unread pipe pins mapped FS-DAX pages via
get_user_pages_fast() without FOLL_LONGTERM and retains the page
reference indefinitely, even after munmap() and close().  That keeps
dax_busy_page() returning the pinned page, and unlike XFS's
xfs_dax_notify_failure() this loop never kills pinning processes and
retries uninterruptibly forever.

On device unbind this wedges kill_dax() permanently while holding
down_read(&fc->killsb) (blocking FUSE unmounts) and global
dax_read_lock() (stalling synchronize_srcu(&dax_srcu) for all DAX
devices host-wide).

[ ... ]

> +		down_read(&fc->killsb);
> +		spin_lock(&fc->dax_inodes_lock);
> +		list_for_each_entry_safe(fi, tmp, &fc->dax_inodes, dax_entry) {
> +			struct fuse_mount *fm;
> +
> +			if (fi->dax_revoke_gen >=3D target_gen)
> +				continue;
> +
> +			/*
> +			 * Once fuse_sb_destroy() has finished
> +			 * fuse_conn_destroy() and is about to enter
> +			 * kill_anon_super() / kill_block_super(), evict_inodes()
> +			 * is tearing down all inodes on this mount.  Avoid
> +			 * igrab() (which would cause busy inodes after unmount)
> +			 * and wait for fuse_evict_inode() to finish instead.
> +			 */
> +			fm =3D get_fuse_mount(&fi->inode);
> +			if (fm->dax_unmounting) {
> +				list_move_tail(&fi->dax_entry,
> +					       &fc->dax_evicting_inodes);
> +				continue;
> +			}
> +
> +			inode =3D igrab(&fi->inode);
> +			if (inode) {
> +				list_move_tail(&fi->dax_entry, &fc->dax_inodes);
> +				break;
> +			}
> +
> +			if (inode_state_read_once(&fi->inode) & I_FREEING)
> +				list_move_tail(&fi->dax_entry,
> +					       &fc->dax_evicting_inodes);
> +			else
> +				wait_will_free =3D true;
> +		}

[Severity: Medium]
Does skipping entries with fi->dax_revoke_gen >=3D target_gen from the list
head cause quadratic O(N^2) scanning under fc->dax_inodes_lock?

Because fuse_dax_wq is created with max_active =3D 0, two concurrent
revocations (target_gen 1 and 2) can alternate grabbing inodes from the
head and moving them to the tail, interleaving gen 1 and gen 2 entries.
As the second revocation processes the remaining gen 1 entries, every
skipped gen 2 entry stays at the front and is rescanned on each outer
iteration under spin_lock(&fc->dax_inodes_lock), risking softlockups on
connections with many cached inodes.

Inodes with I_WILL_FREE set similarly fail igrab() without moving to the
tail, so K such inodes at the head repeat igrab() and inode->i_lock on
every outer iteration.

[ ... ]

> +		fuse_ext_map_dax_break_layout(inode);

[Severity: High]
Can fuse_ext_map_dax_revoke() livelock on a healthy DAX device sharing
the same fuse_conn?

When one DAX device is unbound or closed, only its fuse_backing has
dax_error set.  Because fuse_ext_map_dax_revoke() walks every inode on
fc->dax_inodes and fuse_ext_map_iomap_begin() only checks
fie->backing->dax_error on the faulted extent (never fuse_is_bad()),
concurrent faults to a healthy second DAX device succeed whenever
fuse_ext_map_dax_break_layout() drops filemap_invalidate_lock() across
waits.

Those faults continuously repopulate inode->i_mapping and re-establish
pins, livelocking revocation indefinitely while holding
down_read(&fc->killsb) and (on kill_dax()) global dax_read_lock().

[ ... ]

> +		iput(inode);
> +		up_read(&fc->killsb);
> +		cond_resched();
> +	}
> +}

[Severity: Medium]
Can holding down_read(&fc->killsb) across fuse_ext_map_dax_break_layout()
deadlock against a concurrent unmount and a splice notification on
/dev/fuse?

fuse_dev_splice_write() keeps pipe buffers (which can hold vmsplice-pinned
DAX pages) pinned across fuse_dev_do_write() -> fuse_notify_*(), and
those notification handlers acquire down_read(&fc->killsb).  A concurrent
unmount queuing on down_write(&fc->killsb) in fuse_mount_remove() or
fuse_sb_destroy() completes a three-thread cycle:

CPU0 (dax_revoke)       CPU1 (umount)           CPU2 (/dev/fuse splice)
down_read(&fc->killsb)
                                                vmsplice holds DAX page pin
                        down_write(&fc->killsb)
                          /* blocks on CPU0 */
fuse_ext_map_dax_break_layout()
  /* waits on CPU2's DAX pin */
                                                fuse_notify_store()
                                                  down_read(&fc->killsb)
                                                    /* blocks behind CPU1 */

 *** DEADLOCK ***

This permanently wedges fc->killsb, FUSE unmount, and (on kill_dax())
global dax_srcu.

> diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
> index f2acbe44434dd..9037650831b23 100644
> --- a/fs/fuse/fuse_i.h
> +++ b/fs/fuse/fuse_i.h

[ ... ]

> @@ -108,6 +110,9 @@ struct fuse_backing {
>  		};
>  		struct {
>  			struct dax_device *dax_dev;
> +			struct fuse_conn *fc;
> +			struct work_struct dax_free_work;
> +			struct list_head dax_free_entry;
>  			bool dax_error;
>  		};
>  		struct {

[Severity: Medium]
Does placing dax_free_work and dax_free_entry ahead of dax_error push
dax_error onto the same cacheline as refcount_t count?

Previously type, dax_dev, and dax_error all lived in the first 24 bytes
of cacheline 0.  With 48 bytes of teardown-only fields inserted before
dax_error, every DAX fault and I/O in fuse_ext_map_iomap_begin() now
fetches two cachelines and shares cacheline 1 with atomic fb->count,
while sizeof(struct fuse_backing) grows from 80 to 120 bytes (kmalloc-96
to kmalloc-128) for all backing types.

Moving dax_error before dax_free_work and dax_free_entry keeps the hot
read-only fields on cacheline 0.

[ ... ]

> @@ -257,6 +262,12 @@ struct fuse_inode {
>  #ifdef CONFIG_FUSE_PASSTHROUGH
>  	/** @fb: Reference to backing file in passthrough mode */
>  	struct fuse_backing *fb;
> +
> +	/** @dax_entry: Entry on fc->dax_inodes or fc->dax_evicting_inodes */
> +	struct list_head dax_entry;
> +
> +	/** @dax_revoke_gen: Latest completed DAX revocation generation */
> +	u64 dax_revoke_gen;
>  #endif

[Severity: Low]
Should dax_entry and dax_revoke_gen be guarded by CONFIG_FS_DAX in
addition to CONFIG_FUSE_PASSTHROUGH?

fuse_init_inode() already gates extmap-DAX registration on
IS_ENABLED(CONFIG_FS_DAX), so these 24 bytes are unused when
CONFIG_FS_DAX is disabled.  Because fuse_inode_cachep uses
SLAB_HWCACHE_ALIGN, adding 24 bytes unconditionally can bump every FUSE
inode slab object by a full 64-byte cacheline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224104738.1004=
6-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
