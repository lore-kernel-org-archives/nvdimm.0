Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099855;
	b=dI/DGGf6D9Wh6iVojbrOMh52iNwI63m4WLOmtz4oBL+lIpn5hnRu/FGXZmdRRhU6D66R
	 xNSJmporyez+QAp1Xio7+xsuaQplcxNuo7r2lKM/S9HHUsSs0f8T0x9NWGt+z5kvmLaf/
	 tIRf4tngx66ugzOJJhihmrTeKtyD5AaFa+hrY4sDWgJo1ilT+ijX03ouK2AlXRjlDe3OA
	 CBsBUwG1BFaGyQbMWjkNIoXDSmEI7G3PQUQQXeDMcMI6TlLwbeaiOL4wHDFD7dsQKURfE
	 MB3OHllokXk5tq282Nc47FdPamm+DxsqL27970PU3eiTOE/W54LLg/RdwLXFNoW9yhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099855;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wX/VPACeSHuVuyeuov1W46aarV1Ll9GzJ8A72h+0rCk=;
	b=31IdNAtY72SezJ3ohu4QgZ6ZovzrnSyeQj0HQrC7xZNGYY91Mhez7wUDWDLpxuhJPJXt
	 AN79rWji1TzmSFbvG7lGbiaJQSgs8tdDaRd8sBI7osezB4wjFPpEv7lfvXGzntNyb7zGX
	 7qi3U9rrOjLLyOcVlBCr0lR8ssB3yMCHqqgP3omO+09GHr1LwEJ7Kf9dS3PFMBckYntLP
	 coUyuGI7SEvevERew816fvRtIVd8LMYx3mdlOYK4Fe4PIk1oFikIEJygxDoCuR37h/c9H
	 AAMWoLQkvZAahglMgSDNHVcOCvJXCYGdFyjL+hpIc2Brbz6uTQvV1+3oHro7E0RJXGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln8MfZYY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87C6606A31A;
	Thu, 24 Dec 2026 08:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln8MfZYY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4683F1F000D9;
	Thu, 24 Dec 2026 08:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099855;
	bh=wX/VPACeSHuVuyeuov1W46aarV1Ll9GzJ8A72h+0rCk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ln8MfZYY4OQvwU2Q1N6GwO3wyHSe7plymwtT5QIQqkSPsUbbSnYq4ZCk4dxinWlNo
	 mPAUjLQoFlj/Ea/Sfp/i+gYXYqcWu3PTyLrx9+3L/MYhKOmMacoHijty801c8yrZap
	 b0pT3yml3EMiMoasHXAbGPxDG8cppynf2hnVPlezfBlAJcYtRaYM9t5zQ1Ny5zdxX8
	 3zvcxsp0rByGF3jCRYPkajDL3YjwNaB6L5lZrDXpC59GCmPu6DS+XIna7g8kQX3ETo
	 Tqt/ijaW8Y5FnVeNr0HWQAeEaZw44o2Sghe1lWoN4RVVLYKQEHUcn0Cg9ChQzQq4PG
	 rAZmn849CMGPg==
Message-ID: <sashiko-outbox-287052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] fuse: avoid touching torn-down DAX pages on inode
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261224075133.50669-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224075133.50669-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 08:10:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dax: dying pgmap skipped in dax_evict_fsdev_entry() leaves
  dangling mapping
- [Medium] dax: per-inode synchronize_rcu() in dax_fsdev_evict_enter()
  stalls eviction
- [Medium] fs/dax: costly krealloc_array() and O(R^2) memmove() under
  xas_lock_irq()
- [Low] dax: data races on pgmap->nr_range and pgmap->flags during probe
--

commit 9d2adc568df91e446ea0be89058a09b2f217addb
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: avoid touching torn-down DAX pages on inode eviction

This commit adds a safe DAX layout teardown path for AS_FSDEV_DAX mappings
so inode eviction takes a live dev_pagemap reference before touching folios,
serializing concurrent folio state updates with striped spinlocks gated
behind an RCU-synchronized flag.

> diff --git a/drivers/dax/fsdev.c b/drivers/dax/fsdev.c
> index 910665c1f4920..2083f42873a12 100644
> --- a/drivers/dax/fsdev.c
> +++ b/drivers/dax/fsdev.c

[ ... ]

> @@ -340,26 +369,30 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
>  	pgmap->ops =3D &fsdev_pagemap_ops;
>  	pgmap->owner =3D dev_dax;
> =20
> +	rc =3D devm_add_action_or_reset(dev, fsdev_clear_pgmap_state, pgmap);
> +	if (rc)
> +		return rc;
> +
>  	addr =3D devm_memremap_pages(dev, pgmap);
>  	if (IS_ERR(addr))
>  		return PTR_ERR(addr);

[ ... ]

> +	/*
> +	 * Publish PGMAP_FSDEV_DAX after memremap_pages() and the probe sweep
> +	 * have finished initializing all ranges and struct pages.  Pairs with
> +	 * smp_load_acquire() in dax_evict_fsdev_entry().
> +	 */
> +	smp_store_release(&pgmap->flags, pgmap->flags | PGMAP_FSDEV_DAX);

[Severity: Low]
Can updating pgmap->flags here after devm_memremap_pages() race with plain
reads in pgmap_altmap()?

Once devm_memremap_pages() inserts pgmap into pgmap_array, a concurrent
memory_failure_dev_pagemap() -> pgmap_pfn_valid() -> pfn_first() ->
pgmap_altmap() reads pgmap->flags without READ_ONCE(), triggering KCSAN
data-race reports.  Reading pgmap->flags with READ_ONCE() in pgmap_altmap()
avoids this.

Similarly, dax_evict_record_rejected() and
dax_pgmap_cache_add_rejected_pgmap() read pgmap->nr_range with READ_ONCE()
while memremap_pages() is still updating it with a plain pgmap->nr_range++
after publishing the first range; updating it with WRITE_ONCE() in
memremap_pages() closes that race as well.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..1d32a1e29c949 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -377,6 +384,60 @@ static void dax_folio_make_shared(struct folio *foli=
o)
>  	folio->share =3D 1;
>  }
> =20
> +#define DAX_FOLIO_LOCK_BITS	8
> +#define DAX_FOLIO_LOCKS		BIT(DAX_FOLIO_LOCK_BITS)
> +
> +struct dax_folio_lock {
> +	spinlock_t lock;	/* serializes fsdev_dax folio state updates */
> +} ____cacheline_aligned_in_smp;
> +
> +static struct dax_folio_lock dax_folio_state_locks[DAX_FOLIO_LOCKS];
> +
> +static DEFINE_MUTEX(dax_fsdev_evict_mutex);
> +static unsigned int dax_fsdev_evict_users;
> +static bool dax_fsdev_evicting;

[ ... ]

> +static void dax_fsdev_evict_enter(void)
> +{
> +	mutex_lock(&dax_fsdev_evict_mutex);
> +	if (++dax_fsdev_evict_users =3D=3D 1) {
> +		WRITE_ONCE(dax_fsdev_evicting, true);
> +		synchronize_rcu();
> +	}
> +	mutex_unlock(&dax_fsdev_evict_mutex);
> +}

[Severity: Medium]
Won't calling dax_fsdev_evict_enter() per inode trigger a full
synchronize_rcu() on every sequentially evicted faulted FUSE DAX file?

FUSE sets .drop_inode =3D inode_just_drop, so bulk dentry/inode reclaim in
super_cache_scan() -> prune_dcache_sb(), umount, or unlink runs
dax_break_layout_final_fsdev() one inode at a time.  Each faulted inode
transitions dax_fsdev_evict_users 0 -> 1 -> 0, serializing on
dax_fsdev_evict_mutex and paying a full synchronize_rcu() latency even when
no device unbind has occurred.

Because dax_fsdev_evict_exit() does not run until after the retry loop
finishes, a single evicted inode sleeping in wait_page_idle_uninterruptible=
()
also leaves dax_fsdev_evicting true globally, forcing all concurrent
AS_FSDEV_DAX faults onto dax_folio_state_locks[].

In addition, dax_fsdev_evict_mutex, dax_fsdev_evict_users, and
dax_fsdev_evicting sit adjacent in .bss, so eviction counter updates
false-share a cacheline with hot READ_ONCE(dax_fsdev_evicting) reads on
every fault.

[ ... ]

> @@ -995,6 +1091,845 @@ int dax_break_layout(struct inode *inode, loff_t s=
tart, loff_t end,
>  }
>  EXPORT_SYMBOL_GPL(dax_break_layout);

[ ... ]

> +	if (del_end =3D=3D pos) {
> +		if (cache->nr_ranges =3D=3D cache->cap_ranges)
> +			return false;
> +		memmove(&cache->ranges[pos + 1], &cache->ranges[pos],
> +			(cache->nr_ranges - pos) * sizeof(*cache->ranges));
> +		cache->nr_ranges++;

[ ... ]

> +	} else {
> +		ranges =3D krealloc_array(cache->ranges, new_cap,
> +					sizeof(*ranges), GFP_KERNEL);
> +		if (!ranges) {
> +			cache->grow_failed =3D true;
> +			return -ENOMEM;
> +		}
> +	}

[Severity: Medium]
Can growing cache->ranges with krealloc_array(..., GFP_KERNEL) stall or fail
during inode reclaim, and can the sorted array insertion cause quadratic
memmove() latency under xas_lock_irq()?

On an unbound fsdev DAX device, dax_evict_fsdev_entry() caches dead ranges
at 2 MiB PAGES_PER_SUBSECTION granularity.  For a fragmented or multi-device
striped FUSE extent map spanning more than 1024 non-adjacent subsections,
doubling cap_ranges to 2048 requests a 48 KiB physically contiguous
allocation (> PAGE_ALLOC_COSTLY_ORDER), which stalls in direct compaction or
fails under reclaim and permanently latches grow_failed.  Using kvrealloc()
(or a non-contiguous structure) avoids costly contiguous allocations.

When those non-adjacent subsections are visited out of PFN order,
dax_pgmap_cache_insert_range() also shifts O(R) entries with memmove() while
holding xas_lock_irq(), giving O(R^2) copy work with local IRQs disabled.

[ ... ]

> +		pgmap =3D get_dev_pagemap(pfn);
> +		if (!pgmap) {
> +#ifdef PAGES_PER_SUBSECTION
> +			start =3D SUBSECTION_ALIGN_DOWN(pfn);
> +			end =3D start + PAGES_PER_SUBSECTION - 1;
> +			if (!dax_pgmap_cache_insert_range(cache, start, end,
> +							  NULL)) {
> +				if (!cache->grow_failed) {
> +					defer->dead_start =3D start;
> +					defer->dead_end =3D end;
> +					defer->has_dead =3D true;
> +				} else {
> +					cache->last =3D (struct dax_pfn_range) {
> +						.start =3D start,
> +						.end =3D end,
> +						.pgmap =3D NULL,
> +					};
> +					cache->last_valid =3D true;
> +				}
> +			}
> +#endif
> +			return DAX_FSDEV_EVICT_DONE;
> +		}

[Severity: Medium]
Can treating get_dev_pagemap() =3D=3D NULL as already unmapped leave a dang=
ling
folio->mapping while memunmap_pages() is still draining holders?

memunmap_pages() calls percpu_ref_kill(&pgmap->ref) before
wait_for_completion(&pgmap->done), so get_dev_pagemap() starts returning
NULL while vmemmap and struct folios are still live and in use by existing
holders:

CPU0 (memory_failure)     CPU1 (unbind)            CPU2 (evict inode A)
get_dev_pagemap(P)
  /* holds pgmap->ref */
                          memunmap_pages()
                            percpu_ref_kill()
                            wait_for_completion()
                                                   dax_evict_fsdev_entry()
                                                     get_dev_pagemap(P)
                                                       -> NULL
                                                     /* skips folio_put */
                                                   xas_store(&xas, NULL)
                                                   free inode A / mapping
dax_lock_folio(folio)
  folio->mapping          <-- use-after-free

When fs_put_dax() has already cleared holder_ops,
memory_failure_dev_pagemap() falls through to mf_generic_kill_procs() ->
dax_lock_folio().  Depending on whether an RCU grace period elapsed, CPU0
either dereferences the freed address_space or locks a NULL XArray entry
with dax_lock_entry(&xas, NULL) while returning 0, leaking an xa_node.

The same window affects overlapping evictions during unbind: if one evicting
inode holds pgmap->ref while waiting on a pinned page, a second evicting
inode sees get_dev_pagemap() =3D=3D NULL, skips
wait_page_idle_uninterruptible(), and frees its mapping while its own folios
are still GUP- or DMA-pinned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224075133.5066=
9-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
