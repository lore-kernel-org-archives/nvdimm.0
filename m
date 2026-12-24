Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096664;
	b=X0eBbO97VwlmGurwuLtXOOmLq627VMwc7oDvZFemKuamahNsHKoj73aH+v+EVOore1ra
	 ViUyXOPrZrBZaTV6KlZtRLUKDu8rytOme4UU92qmZSIWesVhKKs2uCV/oDz+8c/bW2oqk
	 mcVKP/VoDhCVxefnAEvCQzjAcoJV8ZNzpYnqXZkE7mgHfBkQ0aw6m4BtCFL1XYIgjg5me
	 Jkq2HIvDxRU/mOX7r0Nug4pBlRPITJ9meunQT1JgGGg9As+w2ExS/Pewv8QykoY6Cm/+t
	 wFN32Qc1EKZV+qAlvQtsC9BkWvB90B4+sE9Efb+eyRUIRB92jq3jySnuo0vguA/+TVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BmFEm8O8BDC6fyTKZzS9n/D4u/V134LFnK1Taj2473E=;
	b=uTpWgenAB6pW2LFBz1UcXJ+63GAqCY9rxugPYcjCIzJlTEaPXM2uoWSHiOCPvJvoFCCj
	 I0SRWbC+F/1uV8FK9+duNASFp8buwChL4L+A6o9Z+1MQjdi39FgAWQBH1MqzmaGjUzILe
	 D3N7mCKOFqZGA1Hf2Lb1SmtGnQUIUAQpy3owLxWN/B8UagJPVpCFlp3xM69/LYFn6onoo
	 jCbQS+QD+feT9QA8gTNglFBwaZrK/1He9nnDKt9S3XPrlFyZJJ4kCEVbNJSQuod298fGN
	 my0drs6I0Jlbpp4Mz8LvThTop39xLoyXEYejOJ995t/cXwcw3ug/WanzKT8P0jkNszw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF+x7BBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8512606A31A;
	Thu, 24 Dec 2026 07:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF+x7BBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0A51F000D9;
	Thu, 24 Dec 2026 07:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798096664;
	bh=BmFEm8O8BDC6fyTKZzS9n/D4u/V134LFnK1Taj2473E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZF+x7BBbAy4DpGIhwu7eNxmYzR4lUYyo31co08GJvVridOvtaIvIYl46RNZjJOw4Z
	 p2g8EwqQluXT1xiOubNCChmK2D/Rw7DzdtgN+y1DgaMrFJTfJMTXYljmALEOpxuyiA
	 tqD5JF0lfRfExaoZ2Von2xbVXqe6RhrqtunXQ9f6Nhhwxk0GBxrKFXplikyJsVmfGJ
	 0Q/1WQf7VEXyc3NY17eqEkFrsFsSbSg11kbI3Ydq8Z+0EPIHQxXvxk/v0fpycVOHVF
	 cojPEXFNcEWHpGBNYzHq7FRDj/cuhe+yEGJ/yoBSIBi45pbRjTfqBUXjU0fw+ZYbdH
	 HD63VCnqazS6w==
Message-ID: <sashiko-outbox-286987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] fuse: avoid touching torn-down DAX pages on inode
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261224065853.58968-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224065853.58968-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 07:17:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dax: fsdev_dax_probe() leaks pgmap ops/owner on static device
  probe error
- [Medium] dax: unconditional global striped spinlock on every
  AS_FSDEV_DAX page fault
- [Medium] dax: non-linear cache scan and rejected-ring thrashing in
  fsdev eviction
- [Low] dax: dax_break_layout_final() ignores AS_FSDEV_DAX despite
  auto-setting it
--

commit b68efee7cc2ea4b8a2e49dda5ddc0a7e9facc326
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: avoid touching torn-down DAX pages on inode eviction

This commit adds dax_break_layout_final_fsdev() to take live dev_pagemap
references before inspecting DAX entries during FUSE extent-map inode
eviction, removes the unbind-time folio reset in drivers/dax/fsdev.c, and
serializes fsdev_dax folio state updates with striped spinlocks gated on
AS_FSDEV_DAX.

> diff --git a/drivers/dax/fsdev.c b/drivers/dax/fsdev.c
> index 910665c1f4920..ad0dee5a83da9 100644
> --- a/drivers/dax/fsdev.c
> +++ b/drivers/dax/fsdev.c

[ ... ]

> @@ -340,6 +362,21 @@ static int fsdev_dax_probe(struct dev_dax *dev_dax)
>  	pgmap->ops =3D &fsdev_pagemap_ops;
>  	pgmap->owner =3D dev_dax;
> =20
> +	/*
> +	 * Mark dax_dev as fsdev-backed and register flag cleanups before
> +	 * devm_memremap_pages() so devres LIFO clears PGMAP_FSDEV_DAX and
> +	 * DAXDEV_FSDEV only after memunmap_pages() has killed and drained
> +	 * pgmap->ref and unmapped the ranges.
> +	 */
> +	set_dax_fsdev(dax_dev, true);
> +	rc =3D devm_add_action_or_reset(dev, fsdev_clear_dax_fsdev, dax_dev);
> +	if (rc)
> +		return rc;
> +
> +	rc =3D devm_add_action_or_reset(dev, fsdev_clear_pgmap_flags, pgmap);
> +	if (rc)
> +		return rc;
> +
>  	addr =3D devm_memremap_pages(dev, pgmap);
>  	if (IS_ERR(addr))
>  		return PTR_ERR(addr);

[Severity: Medium]
Can an error here leak pgmap->ops and pgmap->owner on a static dev_dax
device?

For static devices, fsdev_acquire_pgmap() returns the persistent
bus-owned dev_dax->pgmap, and fsdev_clear_pgmap_ops() is not registered
until after devm_memremap_pages().  If either newly added
devm_add_action_or_reset() call or devm_memremap_pages() fails,
fsdev_dax_probe() returns with fsdev_pagemap_ops still installed.

If device_dax later binds to the device, dev_dax_probe() overwrites
pgmap->type without clearing pgmap->ops or pgmap->owner, so a subsequent
memory_failure_dev_pagemap() dispatches through stale or unloaded module
ops.  Registering fsdev_clear_pgmap_ops right after setting pgmap->ops
and pgmap->owner would close this error-path leak.

[ ... ]

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..0876bf1d0ec32 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -377,6 +383,31 @@ static void dax_folio_make_shared(struct folio *foli=
o)
>  	folio->share =3D 1;
>  }
> =20
> +#define DAX_FOLIO_LOCK_BITS	8
> +#define DAX_FOLIO_LOCKS		BIT(DAX_FOLIO_LOCK_BITS)

[ ... ]

> +static spinlock_t *dax_folio_lock_for_pfn(unsigned long pfn)
> +{
> +	return &dax_folio_state_locks[hash_long(pfn >> PMD_ORDER,
> +						DAX_FOLIO_LOCK_BITS)].lock;
> +}

[ ... ]

> @@ -478,11 +510,18 @@ static void dax_associate_entry(void *entry, struct=
 address_space *mapping,
>  				unsigned long address, bool shared)
>  {
>  	unsigned long size =3D dax_entry_size(entry), index;
> +	spinlock_t *lock =3D NULL;
>  	struct folio *folio;
> =20
>  	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
>  		return;
> =20
> +	if (unlikely(mapping_fsdev_dax(mapping))) {
> +		lockdep_assert_held(&mapping->i_pages.xa_lock);
> +		lock =3D dax_folio_lock_for_pfn(dax_to_pfn(entry));
> +		spin_lock(lock);
> +	}

[ ... ]

>  static void dax_disassociate_entry(void *entry, struct address_space *ma=
pping,
>  				bool trunc)
>  {
> +	spinlock_t *lock =3D NULL;
>  	struct folio *folio;
> =20
>  	if (dax_is_zero_entry(entry) || dax_is_empty_entry(entry))
>  		return;
> =20
> +	if (unlikely(mapping_fsdev_dax(mapping))) {
> +		lockdep_assert_held(&mapping->i_pages.xa_lock);
> +		lock =3D dax_folio_lock_for_pfn(dax_to_pfn(entry));
> +		spin_lock(lock);
> +	}

[Severity: Medium]
Does acquiring dax_folio_state_locks unconditionally on every
AS_FSDEV_DAX entry introduce cross-inode contention on the normal fault
path?

Because fuse_init_inode() sets AS_FSDEV_DAX on every FUSE extent-map DAX
inode, every non-zero page fault and entry disassociation takes one of
the 256 global spinlocks nested inside xas_lock_irq(), even when no
fsdev_dax unbind or stale eviction is taking place.  Hashing by
pfn >> PMD_ORDER puts all 512 4 KiB pages in a 2 MiB span on the same
bucket, so concurrent faults across independent files contend with IRQs
disabled.

[ ... ]

> +static void dax_pgmap_cache_add_rejected(struct dax_pgmap_cache *cache,
> +					 unsigned long start,
> +					 unsigned long end)
> +{
> +	unsigned int slot;
> +
> +	if (cache->nr_rejected < DAX_PGMAP_REJ_RANGES)
> +		slot =3D cache->nr_rejected++;
> +	else
> +		slot =3D cache->rej_next++ & (DAX_PGMAP_REJ_RANGES - 1);
> +
> +	cache->rejected[slot].start =3D start;
> +	cache->rejected[slot].end =3D end;
> +}

[ ... ]

> +	for (i =3D 0; i < cache->nr; i++) {
> +		struct dax_pgmap_entry *e =3D &cache->entries[i];
> +
> +		if (pfn >=3D e->start && pfn <=3D e->end) {
> +			cache->last =3D *e;
> +			return e->pgmap;
> +		}
> +		if (e->pgmap->nr_range > 1 &&
> +		    dax_pgmap_pfn_range(e->pgmap, pfn, &start, &end)) {
> +			e->start =3D start;
> +			e->end =3D end;
> +			cache->last =3D *e;
> +			return e->pgmap;
> +		}
> +	}

[ ... ]

> +	pgmap =3D dax_pgmap_cache_find(cache, pfn);
> +	if (!pgmap) {
> +		unsigned long start, end;
> +		bool is_fsdev;
> +
> +		if (dax_pgmap_cache_is_rejected(cache, pfn))
> +			return DAX_FSDEV_EVICT_DONE;

[Severity: Medium]
Can cyclic multi-device FUSE extent maps or fragmented dev_dax devices
defeat O(N) eviction here?

FUSE extent maps support cyclic striping across arbitrary numbers of DAX
devices down to PAGE_SIZE stripes, so cache->last misses on every stripe
transition and dax_pgmap_cache_find() falls back to an O(D * R) linear
scan over cache->entries[] and pgmap->ranges[] under xas_lock_irq().

Because dax_evict_fsdev_entry() searches the live cache before checking
cache->rejected[], every dead or rebound entry in a mixed live-and-dead
map pays a full live-cache scan first.  In addition, cache->rejected[] is
a 4-entry FIFO and dead lookups only cache one subsection, so striping
across more than 4 rebound or unbound devices thrashes with a 100% miss
rate, calling get_dev_pagemap() on every entry and draining put_batch
every 8 entries with xas_pause() root re-walks.  Under OOM with more than
4 live devices, alternating past the first 4 likewise hits
DAX_FSDEV_EVICT_CACHE_FULL and restarts the XArray walk on every stripe.

[ ... ]

> @@ -1097,6 +1606,11 @@ static void *dax_insert_entry(struct xa_state *xas=
, struct vm_fault *vmf,
>  	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
>  		void *old;
> =20
> +		if (unlikely(!dax_is_zero_entry(new_entry) &&
> +			     !mapping_fsdev_dax(mapping) &&
> +			     dax_is_fsdev(iter->iomap.dax_dev)))
> +			mapping_set_fsdev_dax(mapping);
> +
>  		dax_disassociate_entry(entry, mapping, false);

[Severity: Low]
Should dax_break_layout_final() dispatch on mapping_fsdev_dax() instead
of exporting a separate dax_break_layout_final_fsdev()?

dax_insert_entry() automatically sets AS_FSDEV_DAX for any DAXDEV_FSDEV
backing device, which is only needed for non-FUSE callers since
fuse_init_inode() already sets it.  Checking
unlikely(mapping_fsdev_dax(inode->i_mapping)) inside
dax_break_layout_final() would drop the extra exported symbol and header
stub, remove the FUSE_IS_VDAX() branch in fuse_evict_inode(), and keep
AS_FSDEV_DAX handling consistent between fault insertion and eviction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224065853.5896=
8-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
