Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114889;
	b=LAnQzo1wH397mys5dNTOnyNbytz6lpPbEFwLYodmMSNNB22L7Big7KPociJVuFTcHfyZ
	 gUaxvX0pcv2xmaRbCSWBQCbh48Eh5OmZqflJW05O7LIAKQ2bMcNWvEjyelfZ+Xl+pTKtI
	 HwbxS+sqbN6VnmBITMw9Octt6yyAlN12dDIP3ACmAcgLvI3BQKZdCXMxmI3lCUQSlwESJ
	 Z0dKftnzZbUR2byO2fRu4LqCgM3Qcn3wUyKlzjpB6iVFmgyjsObSTaH7hBok+06zGoetF
	 jI+kpRaWPMZ3XRmPQbU3sjKUy/TDSOMprl+WeO/65qoCBWYM5Q2nyWWn1Ig6SmMxKDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=66WGbkg82L1fAS6fuH+NprUiih8SrvL5A/ISAJQa2ak=;
	b=PxJMPd+PwflJIclSX9vy1+3JeURHjqsKy6Mhh6r4xUbXB0FtjExPmDYrYzjaSZxbxDgp
	 RdOdY4pUjRkLpv9tlaXzboJTyPim19WcDSakyT8B69DNhG2m4WonfO8jk0m5UU9d6OHVe
	 OeMbg1ORriRie6Mm6LEkjJ9CJ/H110++sKQxs4/pdem06sqWice0Wf/+/TcHoCl3HEly7
	 HzX35HKyfQkFHBj3V9q9F5nr+j7a8mfXDLLHSKF1OQz9mrmYE3GSFJ3XoPE0DVvaIolC7
	 9jC9LIxZzTmO3D2UxgjA0XCTGRUO/oBnvfgdj7sCPrNVbZFeKBCmR54CKmfGt2fMlqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zq+5huYA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59FC606A31A;
	Thu, 24 Dec 2026 12:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zq+5huYA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58C2C1F000D9;
	Thu, 24 Dec 2026 12:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114888;
	bh=66WGbkg82L1fAS6fuH+NprUiih8SrvL5A/ISAJQa2ak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zq+5huYA8mSPPiXcrabwKe8UfytQVcSOtSRKMsgqikLsRk1Ol4DrrvtPCVU+ZL6/q
	 UjRgj90TOKPVjLn1eVX3DaBf73aDURdzEDPtEOMq4eQdE2b2Ws7nNxy2mkk+r22Bam
	 6fmswy87PvNAoKqT+aO4p6x/bahEb90Wm5GpmfHGJfp5Fi6gp2EYYgpl6mwS1vDpcM
	 ik8DnyMgfpdkQp9RQJgOIE2ZtgmV64+xfuzVAozVNB5Hvv6aUmV+qYo4klEvZIrKq7
	 OgwZ7qF4MQ6hzF/Yryo9xI4Hg3oLwZLlg9RD6dTvLjW13fCG/prsvoUDClZuyC6l7u
	 csfYwAyEXvqYg==
Message-ID: <sashiko-outbox-287304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12] fuse: revoke extmap DAX mappings on device removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261224115811.91895-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224115811.91895-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 12:21:27 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] fuse: unprivileged GUP pins permanently hang
  fuse_ext_map_dax_break_range()
- [High] fuse: FUSE_I_DAX_STALE_MAP causes full-inode DAX revocation and
  livelock
- [Medium] fuse: self-deadlock in fuse_backing_close_64() with
  write/splice page pins
- [Medium] fuse: ordering race between fuse_backing_queue_dax_free() and
  flush
- [Medium] fuse: missing async fs_put_dax() flush on dev release and
  backing close
- [Medium] fuse: striped extmap reopen allocates and runs O(D^2) scans
  under spinlock
- [Medium] fuse: unbatched per-extent DAX revocation causes TLB
  shootdown IPI storms
- [Medium] fuse: connection-wide fc->dax_inodes_lock serializes DAX
  opens and evictions
- [Medium] fuse: submount unmount race can skip fuse_dax_flush_conn()
- [Low] fuse: fuse_backing_dax_free_work() wakes flushers before
  module_put()
--

commit 71b8889788321daebd125cdea0d45eda8c1a977e
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: revoke extmap DAX mappings on device removal

This commit replaces the global dax_srcu hold across ->notify_failure() in
drivers/dax/super.c with per-device holder tracking, and adds per-device
extmap-DAX inode tracking and revocation in fs/fuse/ so mappings are torn
down before a DAX device's vmemmap is released.

> diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
> index 6f454a40adc5f..445da9175637b 100644
> --- a/fs/fuse/backing.c
> +++ b/fs/fuse/backing.c

[ ... ]

> @@ -10,16 +10,149 @@

[ ... ]

> +	spin_lock(&fuse_dax_free_lock);
> +	list_del_init(&dax->free_entry);
> +	atomic_dec(&fuse_dax_free_count);
> +	spin_unlock(&fuse_dax_free_lock);
> +	wake_up_all(&fuse_dax_free_waitq);
> +
> +	WARN_ON_ONCE(!list_empty(&dax->inodes) ||
> +		     !list_empty(&dax->revoking_inodes) ||
> +		     !list_empty(&dax->evicting_inodes) ||
> +		     !list_empty(&dax->shared_refs) ||
> +		     !list_empty(&dax->shared_revoking) ||
> +		     !list_empty(&dax->shared_evicting));
> +	kfree(dax);
> +	kfree_rcu(fb, rcu);
> +	module_put(THIS_MODULE);
> +}

[Severity: Low]
Can waking fuse_dax_free_waitq before module_put(THIS_MODULE) cause an
immediate rmmod fuse after final umount to fail transiently with -EBUSY?

fuse_dax_flush_conn() returns as soon as dax->free_entry is removed, so
umount can return to userspace before this worker drops its module
reference.  Since fuse_fs_cleanup() drains fuse_dax_wq before
rcu_barrier(), releasing the module reference after fs_put_dax() and
fuse_conn_put() but before removing dax->free_entry avoids this race.

> +
> +static void fuse_backing_queue_dax_free(struct fuse_backing *fb,
> +					bool revoke_dax)
> +{
> +	struct fuse_dax_backing *dax =3D fb->dax;
> +
> +	lockdep_assert_held(&fuse_dax_free_lock);
> +
> +	WRITE_ONCE(fb->dax_error, true);
> +	if (revoke_dax && refcount_inc_not_zero(&dax->fc->count)) {
> +		dax->revoke_fc =3D dax->fc;
> +	} else {
> +		dax->revoke_fc =3D NULL;
> +		/*
> +		 * fc->count is already 0 (e.g. fuse_backing_files_free()
> +		 * prior to call_rcu(&fc->rcu, delayed_release)); clear
> +		 * dax->fc before returning so a concurrent
> +		 * fuse_dax_notify_failure() under rcu_read_lock() never
> +		 * dereferences a freed fuse_conn.
> +		 */
> +		WRITE_ONCE(dax->fc, NULL);
> +	}
> +
> +	INIT_WORK(&dax->free_work, fuse_backing_dax_free_work);
> +	list_add_tail(&dax->free_entry, &fuse_dax_free_list);
> +	atomic_inc(&fuse_dax_free_count);

[Severity: Medium]
Can fuse_dax_flush_conn() observe fuse_dax_free_count =3D=3D 0 and return
early while fuse_backing_queue_dax_free() is still queuing work for the
same connection?

CPU0 (backing teardown)           CPU1 (final umount)
fuse_backing_queue_dax_free()
  refcount_inc_not_zero(&fc->count)
                                  fuse_mount_destroy()
                                    fuse_conn_put(fc)  /* count > 0 */
                                  fuse_dax_flush_conn()
                                    atomic_read(&fuse_dax_free_count) =3D=
=3D 0
                                    return;  <-- skips wait
  list_add_tail(&dax->free_entry, ...)
  atomic_inc(&fuse_dax_free_count)

Even if atomic_inc(&fuse_dax_free_count) were moved above
refcount_inc_not_zero(), fuse_dax_flush_conn() reads fuse_dax_free_count
without fuse_dax_free_lock or a pairing barrier, so weakly ordered CPUs
can still reorder the check.  umount can then return while fs_put_dax()
and module_put(THIS_MODULE) are still pending, causing immediate DAX
device reuse or rmmod to fail with -EBUSY.

[ ... ]

> @@ -106,21 +278,45 @@ int fuse_backing_close_64(struct fuse_conn *fc, u64=
 backing_id)
> =20
>  		err =3D rhashtable_remove_fast(&fc->backing_64_ht, &fb->hash_node, fus=
e_backing_prm);
>  		WARN_ON(err);
> +#if IS_ENABLED(CONFIG_FS_DAX)
> +		if (fb->type =3D=3D FUSE_BACKING_DAXDEV && fb->dax)
> +			dax_free_id =3D fb->dax->free_id;
> +#endif
>  	}
>  	fuse_backing_put(fb);
> +#if IS_ENABLED(CONFIG_FS_DAX)
> +	if (dax_free_id)
> +		wait_event_interruptible(fuse_dax_free_waitq,
> +					 !fuse_dax_free_id_pending(dax_free_id));
> +#endif

[Severity: Medium]
Can this wait self-deadlock if the /dev/fuse write or splice buffer
resides on a DAX page belonging to the backing being closed?

fuse_notify_backing_remove() calls fuse_backing_close_64() without first
calling fuse_copy_finish(cs), so cs->pg stays pinned from
fuse_copy_fill() across wait_event_interruptible().  On the splice()
path, fuse_dev_splice_write() also holds all pipe_buffer page references
in bufs[] until fuse_dev_do_write() returns:

/dev/fuse writer                  kworker (fuse_dax_wq)
fuse_dev_do_write()
  fuse_copy_fill()  /* pins DAX page in cs->pg */
  fuse_notify_backing_remove()
    fuse_backing_close_64()
      fuse_backing_put(fb)  -----> fuse_backing_dax_free_work()
      wait_event_interruptible()     fuse_ext_map_dax_revoke()
                                       dax_break_layout()
                                         wait_page_idle()  <-- waits on cs-=
>pg

Until signaled, the writer stalls and holds up fuse_backing_dax_free_work(),
any subsequent unmount in fuse_dax_flush_conn(), and device unbind in
kill_dax().

> diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
> index 0c55440a67085..4d5502c265415 100644
> --- a/fs/fuse/ext_map.c
> +++ b/fs/fuse/ext_map.c

[ ... ]

> @@ -376,3 +472,655 @@ int fuse_ext_map_populate(struct fuse_conn *fc, str=
uct fuse_notify_backing_map_o

[ ... ]

> +bool fuse_ext_map_dax_need_attach(struct fuse_inode *fi,
> +				  struct fuse_backing *fb)
> +{
> +	if (!fb || fb->type !=3D FUSE_BACKING_EXTMAP || !fb->nr_dax_devs)
> +		return false;
> +
> +	if (!FUSE_IS_EXTMAP_DAX(&fi->inode))
> +		return false;
> +
> +	/* O(1) lockless fast path for single-device extmap already owning @fi.=
 */
> +	if (fb->nr_dax_devs =3D=3D 1 &&
> +	    READ_ONCE(fi->dax_owner) =3D=3D fuse_ext_map_dax_dev(fb, 0))
> +		return false;
> +
> +	return true;
> +}

[Severity: Medium]
Does returning true whenever fb->nr_dax_devs > 1 regress every reopen of
a striped extmap-DAX inode into heap churn and an O(D^2) scan under
spinlocks?

When the last fd on a striped inode closes, fuse_inode_uncached_io_end()
clears fi->fb while keeping the fuse_dax_inode_ref entries on
fi->dax_entry.  Every later reopen with the same fb drops fi->lock,
allocates nr_dax_devs + 1 pool refs in fuse_ext_map_dax_prepare_attach(),
re-acquires fi->lock and fc->dax_inodes_lock, runs
fuse_dax_shared_has_ref() for each device (O(D^2) list visits, up to
~930k visits at FUSE_MAX_EXTENTS), uses none of the pool, and frees all
of the allocations.  First attach of a fresh multi-device inode hits the
same O(D^2) scan even though fuse_ext_map_collect_dax_devs() already
deduplicated fb->dax_devs[].

[ ... ]

> +void fuse_ext_map_dax_inode_detach_map(struct fuse_inode *fi)
> +{
> +	if (READ_ONCE(fi->dax_owner) =3D=3D FUSE_DAX_OWNER_SHARED &&
> +	    !mapping_empty(&fi->inode.i_data))
> +		set_bit(FUSE_I_DAX_STALE_MAP, &fi->state);
> +}

[Severity: High]
Does unconditionally setting FUSE_I_DAX_STALE_MAP on last close permanently
defeat selective per-range revocation and allow livelock on striped
extmap-DAX inodes?

fuse_open() skips invalidate_inode_pages2() for IS_DAX(inode), so DAX
XArray entries remain in inode->i_data after close, and nothing clears
FUSE_I_DAX_STALE_MAP when the inode is reopened with the exact same
extent map.  When one device A fails or is removed,
fuse_ext_map_dax_revoke_shared_inode() sees FUSE_I_DAX_STALE_MAP and
falls back to fuse_ext_map_dax_break_range(inode, 0, LLONG_MAX, true).

That unmaps healthy sibling device B extents and triggers cross-CPU TLB
shootdowns on them.  Worse, while fuse_wait_dax_page() drops
filemap_invalidate_lock(), concurrent faults on healthy device B succeed
in fuse_ext_map_iomap_begin() because only device A has dax_error set,
so continuous faults and GUP pins on device B can livelock
dax_break_layout() and stall kill_dax() or fuse_dax_wq indefinitely.

[ ... ]

> +static void fuse_ext_map_dax_break_range(struct inode *inode,
> +					 loff_t start, loff_t end,
> +					 bool clear_stale_map)
> +{
> +	filemap_invalidate_lock(inode->i_mapping);
> +	if (!mapping_empty(inode->i_mapping)) {
> +		while (dax_break_layout(inode, start, end,
> +					signal_pending(current) ?
> +					NULL : fuse_wait_dax_page)) {
> +			/*
> +			 * dax_break_layout() only fails with -ERESTARTSYS when
> +			 * signal_pending(current) is set while a page is still
> +			 * pinned.  Device removal cannot abort with live DAX
> +			 * entries, so drop invalidate_lock to let multi-page
> +			 * GUP holders make progress and sleep uninterruptibly
> +			 * before rechecking.
> +			 */
> +			filemap_invalidate_unlock(inode->i_mapping);
> +			schedule_timeout_uninterruptible(1);
> +			filemap_invalidate_lock(inode->i_mapping);
> +		}
> +	}
> +	if (clear_stale_map)
> +		clear_bit(FUSE_I_DAX_STALE_MAP, &get_fuse_inode(inode)->state);
> +	filemap_invalidate_unlock(inode->i_mapping);
> +}

[Severity: High]
Can an unprivileged local user permanently hang DAX device unbind, FUSE
unmount, and backing close in D-state here?

A user with read access to an extmap-DAX file can mmap() it and
vmsplice() a mapped page into an unread pipe: iter_to_pipe() ->
iov_iter_get_pages2() calls get_user_pages_fast() without FOLL_LONGTERM,
which succeeds on FS-DAX pages and keeps folio_ref_count() elevated
indefinitely even after munmap() and close().  Because
fuse_ext_map_dax_break_range() has no timeout or abort path and loops
uninterruptibly on signal_pending(), dax_break_layout() waits forever,
hanging kill_dax() under device_lock(&dev_dax->dev), fuse_dax_wq with a
THIS_MODULE reference, and unmount in fuse_ext_map_dax_wait_revoke() and
fuse_dax_flush_conn().

[ ... ]

> +		if (fie->backing =3D=3D fb)
> +			fuse_ext_map_dax_break_range(inode, start, end - 1,
> +						     false);

[ ... ]

> +	for (i =3D 0; i < fb_extmap->nr_extents; i++) {
> +		if (fb_extmap->extents[i].backing =3D=3D fb)
> +			has_fb =3D true;
> +		else
> +			all_fb =3D false;
> +	}
> +
> +	if (!has_fb) {
> +		fuse_backing_put(fb_extmap);
> +		return;
> +	}
> +
> +	if (all_fb) {
> +		fuse_ext_map_dax_break_range(inode, 0, LLONG_MAX, true);
> +	} else if (fb_extmap->cycle_length) {
> +		fuse_ext_map_dax_revoke_cyclic(inode, fb_extmap, fb);
> +	} else {
> +		for (i =3D 0; i < fb_extmap->nr_extents; i++) {
> +			struct fuse_iext *fie =3D &fb_extmap->extents[i];
> +
> +			if (fie->backing !=3D fb)
> +				continue;
> +			fuse_ext_map_dax_break_range(inode, fie->start,
> +						     fie->end - 1, false);
> +			cond_resched();
> +		}
> +	}

[Severity: Medium]
Can calling fuse_ext_map_dax_break_range() once per stripe trigger a TLB
shootdown IPI storm on large cyclic striped files?

Each call acquires filemap_invalidate_lock() and runs
unmap_mapping_pages() -> unmap_mapping_range_tree(), issuing a full
tlb_gather_mmu() / tlb_finish_mmu() shootdown IPI per VMA.  On a 100 GB
cyclic file with 2 MB stripes across two devices, revoking one device
performs 25,000 unbatched lock cycles and TLB shootdowns per VMA per
inode.

In the non-cyclic loop above, fuse_ext_map_dax_break_range() is also
called for every matching extent without checking whether that range has
populated entries in i_pages.  The classification loop above can also
break early once has_fb && !all_fb is established.

> diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
> index f2acbe44434dd..6dceaaf17dbaf 100644
> --- a/fs/fuse/fuse_i.h
> +++ b/fs/fuse/fuse_i.h

[ ... ]

> @@ -827,6 +872,16 @@ struct fuse_conn {
>  		/** @backing_64_ht: 64 bit ID lookup hash table */
>  		struct rhashtable backing_64_ht;
>  	};
> +#if IS_ENABLED(CONFIG_FS_DAX)
> +	/** @dax_conn_id: Monotonic connection ID for flushing DAX frees */
> +	u64 dax_conn_id;
> +
> +	/** @dax_inodes_lock: Protects extmap-DAX inode tracking lists */
> +	spinlock_t dax_inodes_lock ____cacheline_aligned_in_smp;
> +
> +	/** @dax_evict_waitq: Waitq for draining evicting/revoking DAX inodes */
> +	wait_queue_head_t dax_evict_waitq ____cacheline_aligned_in_smp;
> +#endif

[Severity: Medium]
Does a single connection-wide fc->dax_inodes_lock become a scalability
bottleneck across independent DAX devices on multi-core hosts?

Every first open of an extmap-DAX inode in
fuse_ext_map_dax_commit_attach() and every eviction in
fuse_ext_map_dax_inode_remove() now serializes on this lock, bouncing
its cacheline across CPUs even for files backed by completely separate
FUSE_BACKING_DAXDEV devices.  Moving the lock to struct fuse_dax_backing
(or sharding the lists) would avoid cross-device contention.

> diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
> index 98af2bb405d69..594de954f8406 100644
> --- a/fs/fuse/inode.c
> +++ b/fs/fuse/inode.c

[ ... ]

> @@ -2134,9 +2146,19 @@ EXPORT_SYMBOL(fuse_mount_destroy);
> =20
>  static void fuse_kill_sb_anon(struct super_block *sb)
>  {
> -	fuse_sb_destroy(sb);
> +	struct fuse_mount *fm =3D get_fuse_mount_super(sb);
> +#if IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) && IS_ENABLED(CONFIG_FS_DAX)
> +	u64 conn_id =3D fm->fc->dax_conn_id;
> +#else
> +	u64 conn_id =3D 0;
> +#endif
> +	bool last;
> +
> +	last =3D fuse_sb_destroy(sb);
>  	kill_anon_super(sb);
> -	fuse_mount_destroy(get_fuse_mount_super(sb));
> +	fuse_mount_destroy(fm);
> +	if (last)
> +		fuse_dax_flush_conn(conn_id);
>  }

[Severity: Medium]
Does flushing only in fuse_kill_sb_anon() / fuse_kill_sb_blk() miss the
standard case where the FUSE daemon still holds /dev/fuse open during
umount?

When /dev/fuse is still open, fc->count is at least 2 during umount, so
fuse_mount_destroy() does not invoke fuse_backing_files_free() and
fuse_dax_flush_conn() is a no-op; when the daemon later closes /dev/fuse,
fuse_dev_release() drops the final fc->count and queues fs_put_dax()
asynchronously without flushing, so close() returns 0 while the DAX
device holder is still occupied and immediate reuse by another consumer
fails with -EBUSY.

The same asynchronous return happens in fuse_backing_close_64() when
closing a FUSE_BACKING_EXTMAP that drops the last reference to an
already-closed FUSE_BACKING_DAXDEV (dax_free_id stays 0), and when
wait_event_interruptible() returns -ERESTARTSYS and is ignored.

[ ... ]

> @@ -2152,9 +2174,19 @@ MODULE_ALIAS_FS("fuse");
>  #ifdef CONFIG_BLOCK
>  static void fuse_kill_sb_blk(struct super_block *sb)
>  {
> -	fuse_sb_destroy(sb);
> +	struct fuse_mount *fm =3D get_fuse_mount_super(sb);
> +#if IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) && IS_ENABLED(CONFIG_FS_DAX)
> +	u64 conn_id =3D fm->fc->dax_conn_id;
> +#else
> +	u64 conn_id =3D 0;
> +#endif
> +	bool last;
> +
> +	last =3D fuse_sb_destroy(sb);
>  	kill_block_super(sb);
> -	fuse_mount_destroy(get_fuse_mount_super(sb));
> +	fuse_mount_destroy(fm);
> +	if (last)
> +		fuse_dax_flush_conn(conn_id);
>  }

[Severity: Medium]
Can concurrent unmount of a parent mount and a submount sharing the same
fuse_conn skip fuse_dax_flush_conn() on both fuse_kill_sb_anon() and
fuse_kill_sb_blk()?

CPU0 (parent fm1)                 CPU1 (submount fm2)
fuse_mount_remove(fm1) -> last=3Dfalse
                                  fuse_mount_remove(fm2) -> last=3Dtrue
                                  kill_anon_super(sb2)
                                  fuse_mount_destroy(fm2) /* count 2->1 */
                                  fuse_dax_flush_conn()   /* nothing queued=
 */
kill_block_super(sb1)
fuse_mount_destroy(fm1)           /* count 1->0, queues dax free work */
if (last) /* false! */  <-- skips fuse_dax_flush_conn()

Because last reflects fuse_mount_remove() order rather than which mount
dropped the final fc->count reference, umount can return while
fs_put_dax() and module_put(THIS_MODULE) are still pending on
fuse_dax_wq, causing immediate DAX device reuse or rmmod to fail with
-EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224115811.9189=
5-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
