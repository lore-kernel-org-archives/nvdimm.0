Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049863;
	b=c0gzq5GYD9A/TYZ7yPEloS8kRXBvmZQ7+tUWwSxnZHLA6hO8snoYg+/196BSYWx4vOJi
	 xIZdw/Gqe9mbc2z4Jw8M04GcVIj+GREDOiITtasNVEADNTwQB1Pf4olT45s1IyN8IQGTQ
	 kvNDwyk9D+lb8UYYVs7llSofXUxlq+nOkWjZNcpp6ql+FZSgN82+nYUc/oSee2ynuGUJQ
	 5HM7oEFJ2bYl42OWjw2rTyS4R+5geSkumJ4nf5mfiQVCdugr8WdBbuT9AzwmJGuEs8sf1
	 OJvgc0HSosB6vqHs8OV2IPJ6GeFWq8rsiOAkM/Kq0Yb8HDaa34d2o/SxKWJTq7wQt4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/a0kjFgNw5QN5eJflSqlZ5ZVoDjZ6JZ5r5rriyY4Gmg=;
	b=BsFqLgzIKA0Z94pRPTeYk57KNqjKlJDqCVRX4VcZS+RENhzw24XiXcviOnTHSObJC4uN
	 ybK8AK/OlbCHKcMhx4oAfzd6FCFiDpjRkM2UHMHgiqCu7S4yfXNzDytZ1rJ4d/0GRrIPj
	 A3ukGK3TKqM2T0mtZ0Gh5kgOs55Yf60VDdv+qBh6di9x6rt7LjbkH74y9owYu4nJLSOyj
	 06XT7HO6fj6JKC61NI7/prSeLYMcv4FB9vrpUEcOxVCXXL62Rc3207wsn4eCfW0rrPWxV
	 7W0ukW8XLChV6fQFDp5tbnGv9/SmPLi6AUbneKc8lcrszCkrN8/G77SMEkVzCh33pMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1IYrmdx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426BE606A31A;
	Wed, 23 Dec 2026 18:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1IYrmdx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F6B1F000D9;
	Wed, 23 Dec 2026 18:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049862;
	bh=/a0kjFgNw5QN5eJflSqlZ5ZVoDjZ6JZ5r5rriyY4Gmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P1IYrmdxbWrLvTKXuR33izoNJKs8o1NnqGHT6+CAn+C4v0nS8GLZw6gMOEW9DbOUO
	 GHn5cPLc5Qbc9JiInbdqt+eYbRniB+DO6M71da94EWtpoWOUWshOXs83o3a9h06czs
	 6p5U/0+H87odS6wnSulpI1B9J8aQQx3QfA7vr9P04nGRP64a1i16+A4joJirMdU12R
	 KpZbtl+b8jK5sCn++p8pm8GHAJIoDtCHCzaYAqGoHwqX/O4PbAXOqvNG/JYtrJG6Yv
	 22Ic5rVUTA1vJWi0qS/GhezT3ZrYAstU5is65YtK3UnYcRUQRi6w6HyZxbVikdq+v3
	 mpA5r+HT5aBlw==
Message-ID: <sashiko-outbox-286525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] fuse: avoid touching torn-down DAX pages on inode
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261223175925.94740-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223175925.94740-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 18:17:42 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] fuse: fuse_daxdev_dead() treats live hwpoison as device
  teardown
- [High] fuse: fuse_ext_map_evict_dax() zaps live folios on cyclic maps
- [High] fuse: fuse_ext_map_evict_dax() holds dax_srcu across unbounded
  waits
- [High] fuse: pinning DAX fi->fb breaks reopen and delays DAX holder
  release
- [Low] fs/dax: dax_zap_mapping_range() duplicates
  dax_delete_mapping_range()
- [Low] fuse: unlocked plain read/write data race on fb->dax_error
- [Low] fuse: missing break and redundant zap passes in
  fuse_ext_map_evict_dax()
--

commit a43c5037afa75d34d7608598313ecdcc183013db
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: avoid touching torn-down DAX pages on inode eviction

This commit adds dax_zap_mapping_range() to remove DAX entries from an
address_space without dereferencing their pages, and updates FUSE
extent-map eviction to zap entries belonging to dead DAX devices while
keeping DAX backings pinned on inodes with cached entries.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..085f9555a92f8 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c
> @@ -945,6 +945,46 @@ void dax_delete_mapping_range(struct address_space *=
mapping,
>  }
>  EXPORT_SYMBOL_GPL(dax_delete_mapping_range);
> =20
> +/*
> + * Remove DAX entries from @mapping without dereferencing the pages they
> + * point to.  This is used when the backing dax device has already been
> + * torn down and its vmemmap may no longer be valid.
> + */
> +void dax_zap_mapping_range(struct address_space *mapping,
> +			   loff_t start, loff_t end)
> +{
> +	void *entry;
> +	unsigned int scanned =3D 0;
> +	pgoff_t start_idx =3D start >> PAGE_SHIFT;
> +	pgoff_t end_idx;
> +	XA_STATE(xas, &mapping->i_pages, start_idx);
> +
> +	if (end =3D=3D LLONG_MAX)
> +		end_idx =3D ULONG_MAX;
> +	else
> +		end_idx =3D end >> PAGE_SHIFT;
> +
> +	xas_lock_irq(&xas);
> +	xas_for_each(&xas, entry, end_idx) {
> +		if (!xa_is_value(entry))
> +			continue;
> +		entry =3D wait_entry_unlocked_exclusive(&xas, entry);
> +		if (!entry)
> +			continue;
> +		xas_store(&xas, NULL);
> +		mapping->nrpages -=3D 1UL << dax_entry_order(entry);
> +		put_unlocked_entry(&xas, entry, WAKE_ALL);
> +		if (++scanned % XA_CHECK_SCHED)
> +			continue;
> +		xas_pause(&xas);
> +		xas_unlock_irq(&xas);
> +		cond_resched();
> +		xas_lock_irq(&xas);
> +	}
> +	xas_unlock_irq(&xas);
> +}
> +EXPORT_SYMBOL_GPL(dax_zap_mapping_range);
> +
>  static int wait_page_idle(struct page *page,
>  			void (cb)(struct inode *),
>  			struct inode *inode)

[Severity: Low]
Can dax_zap_mapping_range() share a common helper with
dax_delete_mapping_range() directly above it?  The two functions are
identical except for calling dax_disassociate_entry() and the
XA_CHECK_SCHED yielding, which is already diverging between them.  A
shared static helper taking a bool disassociate parameter would avoid
duplicating the XArray loop.

> diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
> index 0c55440a67085..2b3f6074d611a 100644
> --- a/fs/fuse/ext_map.c
> +++ b/fs/fuse/ext_map.c
> @@ -327,6 +327,74 @@ bool fuse_ext_map_is_dax(struct fuse_backing *fb)
>  	return fb->extents[0].backing->type =3D=3D FUSE_BACKING_DAXDEV;
>  }
> =20
> +#if IS_ENABLED(CONFIG_FS_DAX)
> +static bool fuse_daxdev_dead(struct fuse_backing *fb)
> +{
> +	return fb->dax_error || !dax_alive(fb->dax_dev);
> +}
> +#endif

[Severity: High]
Does checking fb->dax_error here misclassify an ordinary memory failure on
a live DAX device as device removal?

fuse_dax_notify_failure() ignores mf_flags and sets fb->dax_error =3D true
for both MF_MEM_PRE_REMOVE and single-page hardware errors from
fsdev_pagemap_memory_failure() while the device stays bound and alive.

Evicting an inode on that live device then calls dax_zap_mapping_range()
instead of dax_break_layout_final(), skipping dax_disassociate_entry() and
leaving healthy folios with a dangling folio->mapping pointing to the
freed address_space, stale compound order, and unwaited GUP pins.

Once fs_put_dax() clears holder_ops, a later memory_failure_dev_pagemap()
-> mf_generic_kill_procs() -> dax_lock_folio() hits a use-after-free on
the freed address_space, and vmsplice() pins can outlive FUSE_FORGET.
Tracking MF_MEM_PRE_REMOVE separately in fuse_dax_notify_failure() would
avoid zapping live devices.

[Severity: Low]
Is there a data race on fb->dax_error between this plain read and
fuse_dax_notify_failure()?

Both fuse_daxdev_dead() and fuse_dax_notify_failure() run under the shared
dax_read_lock(), so the plain store fb->dax_error =3D true races with this
plain load (and with the existing load in fuse_ext_map_iomap_begin()),
triggering KCSAN warnings.  Using WRITE_ONCE() and READ_ONCE() on
fb->dax_error would annotate the concurrent access.

> +void fuse_ext_map_evict_dax(struct inode *inode, struct fuse_backing *fb)
> +{
> +#if IS_ENABLED(CONFIG_FS_DAX)
> +	unsigned int i;
> +	bool dead =3D false;
> +	int id;
> +
> +	if (mapping_empty(inode->i_mapping))
> +		return;
> +
> +	if (!fb) {
> +		dax_break_layout_final(inode);
> +		return;
> +	}
> +
> +	id =3D dax_read_lock();
> +	if (fb->type =3D=3D FUSE_BACKING_DAXDEV) {
> +		if (fuse_daxdev_dead(fb)) {
> +			dax_read_unlock(id);
> +			dax_zap_mapping_range(inode->i_mapping, 0, LLONG_MAX);
> +		} else {
> +			dax_break_layout_final(inode);
> +			dax_read_unlock(id);
> +		}
> +		return;
> +	}
> +
> +	if (WARN_ON(fb->type !=3D FUSE_BACKING_EXTMAP)) {
> +		dax_break_layout_final(inode);
> +		dax_read_unlock(id);
> +		return;
> +	}

[Severity: High]
Can holding global dax_srcu across dax_break_layout_final() permanently
hang kill_dax() for every DAX device on the system?

dax_break_layout_final() sleeps in TASK_UNINTERRUPTIBLE with no timeout in
wait_page_idle_uninterruptible() until all page references drop.  Because
check_vma_flags() only rejects FOLL_LONGTERM on FS-DAX VMAs, an
unprivileged user with read access can pin a page via vmsplice():

CPU0 (user task)                  CPU1 (DAX unbind)
mmap() -> vmsplice() (FOLL_GET)
munmap() -> unlink() -> close()
  fuse_ext_map_evict_dax()
    dax_read_lock()
    dax_break_layout_final()
      wait_page_idle_uninterruptible()
      <-- stuck on own pipe
                                  kill_dax()
                                    synchronize_srcu(&dax_srcu)
                                    <-- hangs forever

Holding dax_srcu across the per-extent dax_zap_mapping_range() loop (up to
FUSE_MAX_EXTENTS passes with cond_resched()) also stalls global DAX
teardown during large-file or multi-extent evictions.

> +	for (i =3D 0; i < fb->nr_extents; i++) {
> +		struct fuse_backing *ext_fb =3D fb->extents[i].backing;
> +
> +		if (fuse_daxdev_dead(ext_fb)) {
> +			dead =3D true;
> +			if (!fb->cycle_length)
> +				dax_zap_mapping_range(inode->i_mapping,
> +						(fb->extents[i].start),
> +						(fb->extents[i].end - 1));
> +		}
> +	}
> +
> +	if (dead && fb->cycle_length) {
> +		dax_read_unlock(id);
> +		dax_zap_mapping_range(inode->i_mapping, 0, LLONG_MAX);
> +		return;
> +	}
> +
> +	/*
> +	 * For a non-cyclic map, dead ranges were zapped above and all
> +	 * remaining entries still belong to live devices.  dax_srcu
> +	 * prevents a concurrent kill_dax() from tearing them down.
> +	 */
> +	dax_break_layout_final(inode);
> +	dax_read_unlock(id);

[Severity: High]
Won't zapping the entire [0, LLONG_MAX] range on a cyclic extent map
corrupt folios on the surviving live DAX devices?

When one device in a multi-device cyclic map is unbound, this path drops
every entry in inode->i_mapping via dax_zap_mapping_range() and skips
dax_break_layout_final().  Folios on the remaining live devices keep a
dangling folio->mapping pointing to the freed address_space, stale
compound order, and any active GUP pins.

A later memory_failure_dev_pagemap() -> mf_generic_kill_procs() ->
dax_lock_folio() on those live pages hits a use-after-free, reusing them
triggers WARN_ON_ONCE(folio->mapping) in dax_associate_entry(), and
vmsplice() pins can outlive FUSE_FORGET.  The commit message also does not
mention that cyclic maps zap entries from live devices.

[Severity: Low]
Can this loop avoid scanning remaining extents on cyclic maps and skip
redundant work when all extents are dead?

When fb->cycle_length is non-zero and a dead extent is found, the loop
keeps scanning up to FUSE_MAX_EXTENTS entries even though [0, LLONG_MAX]
is zapped unconditionally afterward; adding an else break avoids that
work.

On fragmented non-cyclic maps where all extents are dead, zapping per
extent does up to FUSE_MAX_EXTENTS XArray walks, and
dax_break_layout_final() still runs even when mapping_empty() is true,
taking i_mmap_rwsem for writing plus two extra XArray scans.

[ ... ]

> diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
> index a571d54cf587e..2ae3f15fd7f47 100644
> --- a/fs/fuse/iomode.c
> +++ b/fs/fuse/iomode.c

[ ... ]

> @@ -134,7 +135,21 @@ void fuse_inode_uncached_io_end(struct fuse_inode *f=
i)
>  	fi->iocachectr++;
>  	if (!fi->iocachectr) {
>  		wake_up(&fi->direct_io_waitq);
> -		oldfb =3D fuse_inode_backing_set(fi, NULL);
> +		oldfb =3D fuse_inode_backing(fi);
> +		/*
> +		 * Keep a DAX backing pinned after the last passthrough
> +		 * open only while the inode still has cached pages/DAX
> +		 * entries.  Eviction needs to check whether the backing
> +		 * device was torn down before cleaning them; if the
> +		 * mapping is empty there is nothing to clean and the
> +		 * backing can be released now.
> +		 */
> +		if (oldfb && (!IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) ||
> +			      !fuse_backing_is_dax(oldfb) ||
> +			      mapping_empty(&fi->inode.i_data)))
> +			oldfb =3D fuse_inode_backing_set(fi, NULL);
> +		else
> +			oldfb =3D NULL;
>  	}
>  	spin_unlock(&fi->lock);
>  	if (oldfb)

[Severity: High]
Does leaving fi->fb pinned while DAX entries remain in i_data break
reopening a closed inode with a new backing_id and hold DAX device
ownership until inode eviction?

After a file is mmapped and faulted, DAX entries remain in inode->i_data
across munmap() and close(), keeping fi->fb non-NULL even when
fi->iocachectr is 0.  If the server later opens that cached inode with a
different or recreated backing_id, fuse_inode_uncached_io_start() sees
oldfb !=3D fb and returns -EBUSY, which fuse_file_uncached_io_open() turns
into -EIO until the inode is evicted.

Pinning fi->fb on closed cached inodes also retains references to the
underlying FUSE_BACKING_DAXDEV backings after the server closes all
backing IDs, deferring fs_put_dax() until eviction or unmount so any new
fs_dax_get() fails with -EBUSY.  Neither regression is mentioned in the
commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223175925.9474=
0-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
