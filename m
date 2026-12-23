Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046141;
	b=o3N7cqYRuTKgprzaey1WGcPsznfzTf+9pFZ6Gfu+xTvX3wuY9o4kQzX7Dau1ohjJsrUR
	 1g+1acRPT0QUzmUn5OZPVk+VQvTVbCHYb2mL1Cpqwqhtoeaw50KkTpyQPPOLYlDB0vApe
	 C1wt9mzNe2ZxvRftAGscXkDcLwX+2ppNojMTyXhBK+1JA/h1L7NauXKPemERkwRnYuUct
	 D563hP+D4OHeFHlEbhN6KJVPBl5afdDsFfllUokcAn/l41q5PIFlEZC2of7geCnAx0jge
	 LAYp3Y/eqrq51RzHYhL6S0g3hMoLcB8Pc5sgD9VCQJHLI5xRBlYUhidETw/2XCqieLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zRvch5/E0+BAPxd3/oX4qJ7pfkAaqMdtR3nSbyfdp6g=;
	b=qQf6H5TKCUXeRyCqJVmOFYK/OlTOiuMNqCQyBFE794aEbzFr9mT1PAHm5Preb1WTJkhf
	 09mjtyjpJiGdY/NPpGwLx4ykyo0XpwbRCANvr4fYoa86hzWj2v2HH1rTziFivPYaYFT3w
	 hmC3ZQ3RLJ6NkDcsqhLXBhpYlfADyK60GhflvoI5GL4Cnc2ubt+QS2vgJkcL7xJ78PPsW
	 oCmA+IvSdQfQo7lwGpO4Uf+6v8F9WIydKEMn+r5k2+5xeUSLbjdR5LTwy8ogyiVRT02Pe
	 bQirVf+HULtKFoXcRjjyJZnXe/bhQJ0/5LviROtA4OpV8NfS4bqGTybBoLpQ2xmrjew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsSL84kK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8C4606A31F;
	Wed, 23 Dec 2026 17:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsSL84kK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D9DF1F000DA;
	Wed, 23 Dec 2026 17:15:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046141;
	bh=zRvch5/E0+BAPxd3/oX4qJ7pfkAaqMdtR3nSbyfdp6g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JsSL84kKF14E9xsDDBZkloqhU6U5WqAoEpWWvhgahXrFdJBywfu/wxGDsd6plgxJj
	 42Np+xi1IAs4PDCJP3nIzl9P8viZMzWiEj+vjjCRnuUc9eF4dCEviES8Bvis7SB1ML
	 mgVQ1N8++GezlqHGne80EgYKqpo0F5wed7WXqhPziQ2nz6RiFQFLD1g/IiVvI1oUlc
	 Buehj/bxOB+Wp53dOrHGZPlaxmEWOZ6BUZgEbAkJXHZTuM5HAdAvSZeVgbVEIBvRdy
	 bD9vACTeFTeLR7G+B3qhPZUskD+em2KlTyI3P2G782AoNO0h4tpNINzT6w/K1q3vND
	 1b06t5+mrd6qQ==
Message-ID: <sashiko-outbox-286463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fuse: avoid touching torn-down DAX pages on inode
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261223170211.76356-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170211.76356-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 17:15:40 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] fuse: unbinding fsdev_dax leaves live mmap VMAs unmapped and
  corrupts folios
- [High] fuse: unconditional DAX calls in fuse_backing_has_dead_dax()
  break builds
- [High] fuse: fuse_backing_has_dead_dax() misses unbound then rebound
  dev_dax
- [High] fuse: whole-inode dax_zap_mapping_range() leaks live DAX folio
  state
- [High] fuse: keeping DAX fi->fb pinned breaks reopen and delays DAX
  holder release
- [Medium] fs/dax: dax_zap_mapping_range() holds xas_lock_irq without
  yielding
- [Medium] fuse: TOCTOU race between dax_read_unlock() and
  dax_break_layout_final()
- [Medium] fuse: O(nr_extents) DAX liveness scan on every DAX inode
  eviction
- [Low] fs/dax: dax_zap_mapping_range() duplicates
  dax_delete_mapping_range()
- [Low] fuse: missing Fixes trailer for e8bc74b6ed1b in commit message
--

commit a842e9fad81a83af7d90d634ffdaf550fa84926b
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

> fuse: avoid touching torn-down DAX pages on inode eviction
>
> When a fsdev DAX device is unbound, kill_dax() notifies the FUSE holder
> with MF_MEM_PRE_REMOVE.  fuse_dax_notify_failure() only records
> dax_error, while the vmemmap pages backing the device are freed.  DAX
> entries left in an extent-map inode's address_space are invalidated
> later from fuse_evict_inode() via dax_break_layout_final(), which walks
> them with dax_to_folio()/pfn_to_page() and faults on the released
> vmemmap.
>
> Add dax_zap_mapping_range() to drop DAX entries without dereferencing
> their pages.  Keep DAX backings referenced on the inode after the last
> passthrough open until eviction so that fuse_evict_inode() can check
> whether the backing's dax device is still alive.  If it is not, use
> dax_zap_mapping_range() instead of dax_break_layout_final().  New faults
> and I/O are already rejected via dax_error.
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
This is a bug fix for the vmemmap fault on eviction of extent-map DAX
inodes.  Should this include:

  Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..259c8959fb12f 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c
> @@ -945,6 +945,39 @@ void dax_delete_mapping_range(struct address_space *=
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

[Severity: High]
Does adding dax_zap_mapping_range() leave live mmap VMAs mapped and
corrupt their folios when an fsdev_dax device is unbound?

fuse_dax_notify_failure() only sets fb->dax_error =3D true on
MF_MEM_PRE_REMOVE without unmapping user VMAs or invalidating DAX
entries while vmemmap is intact.  Immediately after kill_dax() returns,
fsdev_clear_folio_state_action() runs dax_folio_reset_order() on
actively mapped folios, and devm_memremap_pages_release() frees vmemmap
while user PTEs/PMDs still map those PFNs, faulting when the process
later unmaps or exits.

Should fuse_dax_notify_failure() tear down user mappings and DAX entries
during MF_MEM_PRE_REMOVE (similar to XFS's mf_dax_kill_procs() and
invalidate_inode_pages2_range()) instead of exporting a post-teardown
zap helper?

[Severity: Low]
If dax_zap_mapping_range() is kept, it duplicates
dax_delete_mapping_range() right above it except for omitting
dax_disassociate_entry().  Could both share a static helper with a
disassociate flag?

[ ... ]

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
> +	}
> +	xas_unlock_irq(&xas);
> +}
> +EXPORT_SYMBOL_GPL(dax_zap_mapping_range);

[Severity: Medium]
Can this loop hold mapping->i_pages.xa_lock with IRQs disabled long
enough to trigger lockups or RCU stalls when evicting a large file?

fuse_evict_inode() calls dax_zap_mapping_range() with end =3D LLONG_MAX,
and wait_entry_unlocked_exclusive() never drops the lock for unlocked
entries.  Unlike dax_layout_busy_page_range() and
__dax_clear_dirty_range(), this loop does not call xas_pause(),
xas_unlock_irq(), and cond_resched() every XA_CHECK_SCHED iterations.

> diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
> index 0c55440a67085..03b2e4f0e39c6 100644
> --- a/fs/fuse/ext_map.c
> +++ b/fs/fuse/ext_map.c
> @@ -327,6 +327,38 @@ bool fuse_ext_map_is_dax(struct fuse_backing *fb)
>  	return fb->extents[0].backing->type =3D=3D FUSE_BACKING_DAXDEV;
>  }
> =20
> +bool fuse_backing_has_dead_dax(struct fuse_backing *fb)
> +{
> +	unsigned int i;
> +	bool dead =3D false;
> +	int id;
> +
> +	if (!fb)
> +		return false;
> +
> +	id =3D dax_read_lock();

[Severity: High]
Does calling dax_read_lock(), dax_alive(), and dax_read_unlock()
unconditionally here break the build when CONFIG_FUSE_PASSTHROUGH=3Dy and
CONFIG_DAX=3Dn or CONFIG_DAX=3Dm?

ext_map.o is built whenever CONFIG_FUSE_PASSTHROUGH=3Dy regardless of
CONFIG_DAX or CONFIG_FS_DAX, and dax_alive() has no stub when
CONFIG_DAX=3Dn.  When CONFIG_FUSE_FS=3Dy, CONFIG_FS_DAX=3Dn, and CONFIG_DAX=
=3Dm,
linking vmlinux also fails with undefined references to these symbols.
Guarding the body with IS_ENABLED(CONFIG_FS_DAX) (as other DAX helpers
in ext_map.c do) would avoid this.

> +	switch (fb->type) {
> +	case FUSE_BACKING_DAXDEV:
> +		dead =3D !dax_alive(fb->dax_dev);
> +		break;
> +	case FUSE_BACKING_EXTMAP:
> +		for (i =3D 0; i < fb->nr_extents; i++) {
> +			struct fuse_backing *ext_fb =3D fb->extents[i].backing;
> +
> +			if (!dax_alive(ext_fb->dax_dev)) {
> +				dead =3D true;
> +				break;
> +			}
> +		}
> +		break;
> +	default:
> +		break;
> +	}

[Severity: High]
Can fuse_backing_has_dead_dax() miss a torn-down device if the dev_dax
device is rebound before the cached FUSE inode is evicted?

A dev_dax device reuses the same struct dax_device across unbind and
rebind, and rebinding to fsdev_dax or device_dax calls run_dax(), which
sets DAXDEV_ALIVE again.  Because this check ignores dax_error,
fuse_evict_inode() would then run dax_break_layout_final() on stale PFNs
from the previous binding, risking a fault on unmapped vmemmap or
corrupting the new driver's live folio metadata via dax_folio_put().

> +	dax_read_unlock(id);
> +
> +	return dead;
> +}

[Severity: Medium]
Can kill_dax() tear down folio state and vmemmap while
fuse_evict_inode() is running dax_break_layout_final()?

fuse_backing_has_dead_dax() drops dax_read_lock() before returning, so
fuse_evict_inode() runs dax_break_layout_final() outside dax_srcu:

CPU0                                CPU1
fuse_evict_inode()
  fuse_backing_has_dead_dax()
    dax_read_lock()
    dax_alive() -> true
    dax_read_unlock()
                                    fsdev_kill() -> kill_dax()
                                      clear_bit(DAXDEV_ALIVE, ...)
                                      synchronize_srcu(&dax_srcu)
                                    fsdev_clear_folio_state_action()
                                    devm_memremap_pages_release()
  dax_break_layout_final()
    dax_to_folio() / pfn_to_page()  <-- fault on freed vmemmap

Because dax_read_unlock() already ran, synchronize_srcu(&dax_srcu) does
not wait for dax_break_layout_final(), reproducing the same vmemmap
fault or racing with fsdev_clear_folio_state_action().

[ ... ]

> diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
> index 98af2bb405d69..f9a00239d64af 100644
> --- a/fs/fuse/inode.c
> +++ b/fs/fuse/inode.c
> @@ -146,8 +146,13 @@ static void fuse_evict_inode(struct inode *inode)
>  	/* Will write inode on close/munmap and in all other dirtiers */
>  	WARN_ON(inode_is_dirty(inode, false));
> =20
> -	if (IS_DAX(inode))
> -		dax_break_layout_final(inode);
> +	if (IS_DAX(inode)) {
> +		if (FUSE_IS_EXTMAP_DAX(inode) &&
> +		    fuse_backing_has_dead_dax(fuse_inode_backing(fi)))
> +			dax_zap_mapping_range(inode->i_mapping, 0, LLONG_MAX);
> +		else
> +			dax_break_layout_final(inode);
> +	}

[Severity: High]
If a multi-device FUSE_BACKING_EXTMAP has one dead DAX device and other
still-alive devices, does calling dax_zap_mapping_range() over the whole
inode leak live DAX folio state?

dax_zap_mapping_range() neither waits for busy pages nor calls
dax_disassociate_entry(), so folios on still-alive extents keep a
dangling folio->mapping pointer to the evicted inode's address_space
(causing a use-after-free in memory_failure() -> dax_lock_folio()), leak
folio->share, and leave compound PMD folios unsplit.

Even on a single dead device, zapping XArray entries between kill_dax()
and fsdev_clear_folio_state() allows a concurrent dax_lock_folio() to
see folio->mapping still set, load NULL, and insert a bogus DAX_LOCKED
entry into the dying XArray.

[Severity: Medium]
Can fuse_evict_inode() avoid calling fuse_backing_has_dead_dax() when
mapping_empty(inode->i_mapping) is true?

In normal operation all DAX devices are alive, so every eviction of a
cached extent-map DAX inode takes dax_read_lock() and calls dax_alive()
for every extent (up to FUSE_MAX_EXTENTS =3D 1365), even for files with no
entries in i_pages.  Checking mapping_empty(inode->i_mapping) first
avoids this O(nr_extents) scan during inode reclaim and unmount.

> diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
> index a571d54cf587e..6e99daa38483d 100644
> --- a/fs/fuse/iomode.c
> +++ b/fs/fuse/iomode.c
> @@ -134,7 +134,17 @@ void fuse_inode_uncached_io_end(struct fuse_inode *f=
i)
>  	fi->iocachectr++;
>  	if (!fi->iocachectr) {
>  		wake_up(&fi->direct_io_waitq);
> -		oldfb =3D fuse_inode_backing_set(fi, NULL);
> +		oldfb =3D fuse_inode_backing(fi);
> +		/*
> +		 * Keep DAX backings pinned until inode eviction so
> +		 * fuse_evict_inode() can check whether the dax device was
> +		 * torn down before touching DAX entries.
> +		 */
> +		if (oldfb && (!IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) ||
> +			      !fuse_backing_is_dax(oldfb)))
> +			oldfb =3D fuse_inode_backing_set(fi, NULL);
> +		else
> +			oldfb =3D NULL;
>  	}
>  	spin_unlock(&fi->lock);
>  	if (oldfb)

[Severity: High]
Does leaving fi->fb pinned after the last file closes break reopening
cached inodes with a new backing and delay releasing the DAX device
holder?

When a cached inode is reopened after the FUSE server switches or
recreates its extent-map backing, fuse_inode_uncached_io_start() sees
oldfb !=3D fb and returns -EBUSY (translated to -EIO) even though
fi->iocachectr is 0 and no files are open.

Pinning fi->fb until inode eviction also holds references on the
underlying FUSE_BACKING_DAXDEV backings and delays fs_put_dax(), so
re-registering the DAX device via fs_dax_get() fails with -EBUSY until
every closed cached inode is evicted.  These lifecycle changes are also
undisclosed in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170211.7635=
6-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
