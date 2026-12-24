Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082948;
	b=s+YEUEoe9uTqtsLg6QX/w678whwo8uZtQ75niwuwGrbkINFR2Wb8qYAoa8EXnLsXb+ZF
	 d6OdLk64CP7jQ/4ZWmcUBheTj8slBgpgReUzRS+lTx/2H7tU/rG2Z6AI4SN6Q08hWWgq9
	 83SDn0T6rKCe5WtzccPHTBGbjolAnNA6BW9HX0APWd+OZnlo8NfWtggm7icvhmrFVwyNz
	 iWj9kn3E4FcoCmqf94Q+tSRWQ6vOp5IYYkIMly/WkU2ZhA9wmaiwBGsmbR4nQk+LPRUgM
	 FoPLBigarUp/laBKxnskCAfIflaqd2njq7l6Je+B2cznNP4jM1dQZo2rYg3Lsm9Kifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=37k3pgfMMU3oQ4zqwpMwhVhM4k7Ei+GsuBBw15SZJXI=;
	b=L381wI7Pjt/wnq6AsahbTKtJN+RvMKv9cqthoW3ZnZ80lTG+xDq6tHMGXOq9STYtQjSt
	 CKl212zziaS2rgBpN0nmjBO2LtVDrWYRr1u9VmMmSuZRFLKJ3XCtQpOzDXfICCUe23rCN
	 QdHo/qQ9dla2ppoJKxKiTu76pRk1LXJLrRA/W9U6xf7Jb1I5NOX/DH8Eex5MkhIFNzu5Z
	 XaLS4JNZ0oGw6ovMr4Un/utdXwQwcYVqFwxuFdZ2FXaUlw0BvffHvm0BKqxHRMHD8misg
	 hXRt3C2cRdS9OMCv+NhrNrTyL4vg3uBPDfTjBYGDWIDlUFr7jQP/hJnPXqbL0EHhgWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPQW3BbI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8AB606A31A;
	Thu, 24 Dec 2026 03:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPQW3BbI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4DD51F000D9;
	Thu, 24 Dec 2026 03:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082947;
	bh=37k3pgfMMU3oQ4zqwpMwhVhM4k7Ei+GsuBBw15SZJXI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IPQW3BbIHO2m20zg90yLFO5WicMTZna14xbyTRgB4WRvzTvILYcoK+lbhCQU9Blzb
	 td/5lFN9s07A/KyL4S1D1h5HG2Fb09V0yDbRQuGleRQ6mxKy5HD2dk2VbJuOZShQWx
	 WYMFA/nUNzhfNvxjH3lzlMrpJRfTVbySRb6tik3scPQ0yUDhIoIwGvykCUgL0ymg/5
	 jlxbtB5QeJwtob/c1GRcXNjOEc0DDRBZNIqqr9H0fuS6x1enumltZP0MzHxDFh2qIA
	 GxbJJfd8CNLs5hHZIpYcxlTDpdJh2zhS7tfRkzp3x6OmNm9wG83hUvNxW1RW5cGMBX
	 7HEh8muEDucVQ==
Message-ID: <sashiko-outbox-286804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] fuse: avoid touching torn-down DAX pages on inode
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261224031206.81445-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224031206.81445-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 03:29:07 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] fs/dax: dax_break_layout_final() abandons pinned folios on
  device teardown
- [High] fs/dax: dax_break_layout_final() corrupts shared folios after
  device rebind
- [High] fs/dax: global IRQ-off dax_folio_state_lock causes contention
  and long holds
- [Medium] fs/dax: dax_pgmap_contains_pfn() omits vmem_altmap prefix
  validation
- [Medium] fs/dax: dax_associate_entry() mutates folio state without
  dax_folio_state_lock
- [Medium] fs/dax: missing release-acquire ordering on pgmap->nr_range
  publication
- [Medium] fs/dax: dax_break_layout_final() leaves dangling
  folio->mapping on dying pgmap
- [Low] fs/dax: dax_break_layout_final() holds cached_pgmap across entry
  lock sleep
- [Low] fs/dax: HZ/10 polling and single-slot pgmap cache in
  dax_break_layout_final()
--

commit 69a4f3956919a7470b577c71fb022cae4215eff1
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: avoid touching torn-down DAX pages on inode eviction

This commit updates dax_break_layout_final() to acquire a live dev_pagemap
reference before touching each DAX folio, serializes DAX folio state updates
with a new dax_folio_state_lock, and annotates concurrent FUSE dax_error
accesses with READ_ONCE() and WRITE_ONCE().

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..10c2f8df8e268 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -377,16 +378,9 @@ static void dax_folio_make_shared(struct folio *foli=
o)
>  	folio->share =3D 1;
>  }
> =20
> -/**
> - * dax_folio_reset_order - Reset a compound DAX folio to order-0 pages
> - * @folio: The folio to reset
> - *
> - * Splits a compound folio back into individual order-0 pages,
> - * clearing compound state and restoring pgmap pointers.
> - *
> - * Returns: the original folio order (0 if already order-0)
> - */
> -int dax_folio_reset_order(struct folio *folio)
> +static DEFINE_SPINLOCK(dax_folio_state_lock);
> +
> +static int __dax_folio_reset_order(struct folio *folio)

[ ... ]

> @@ -428,9 +422,29 @@ int dax_folio_reset_order(struct folio *folio)
> =20
>  	return order;
>  }
> +
> +/**
> + * dax_folio_reset_order - Reset a compound DAX folio to order-0 pages
> + * @folio: The folio to reset
> + *
> + * Splits a compound folio back into individual order-0 pages,
> + * clearing compound state and restoring pgmap pointers.
> + *
> + * Returns: the original folio order (0 if already order-0)
> + */
> +int dax_folio_reset_order(struct folio *folio)
> +{
> +	unsigned long flags;
> +	int order;
> +
> +	spin_lock_irqsave(&dax_folio_state_lock, flags);
> +	order =3D __dax_folio_reset_order(folio);
> +	spin_unlock_irqrestore(&dax_folio_state_lock, flags);
> +	return order;
> +}
>  EXPORT_SYMBOL_GPL(dax_folio_reset_order);
> =20
> -static inline unsigned long dax_folio_put(struct folio *folio)
> +static unsigned long __dax_folio_put(struct folio *folio)

[ ... ]

> +static inline unsigned long dax_folio_put(struct folio *folio)
> +{
> +	unsigned long flags, ref;
> +
> +	spin_lock_irqsave(&dax_folio_state_lock, flags);
> +	ref =3D __dax_folio_put(folio);
> +	spin_unlock_irqrestore(&dax_folio_state_lock, flags);
> +	return ref;
> +}

[Severity: High]
Will a single global IRQ-off dax_folio_state_lock create severe contention
and IRQ latency regressions across all FS-DAX filesystems?

Every dax_disassociate_entry() call and every entry in
dax_break_layout_final() across XFS, ext4, erofs, and FUSE now contends on
this lock while holding per-inode xas_lock_irq().

For PMD folios, __dax_folio_put() holds IRQs disabled across 512 reset
iterations and 512 refcount checks, while fsdev_clear_folio_state() hammers
this lock for every PFN on probe and unbind (up to 262,144 sub-pages per
PUD folio in a single IRQ-off hold).

[Severity: Medium]
Should dax_associate_entry() also hold dax_folio_state_lock when mutating
folio->mapping, folio->index/folio->share, and compound page state?

Because folio->index and folio->share share a union, two unordered stores in
dax_associate_entry() can race with dax_break_layout_final() on a rebound
device:

CPU0                              CPU1
dax_associate_entry() (I_new)     dax_break_layout_final() (stale I_old)
  dax_folio_init(entry)             spin_lock_irqsave(&dax_folio_state_lock)
  folio->index =3D index (visible)    dax_folio_is_shared(folio) -> true
                                    __dax_folio_put(folio)  <-- corrupts I_=
new
  folio->mapping =3D mapping

dax_iomap_direct_access() also drops dax_read_unlock() before
dax_insert_entry(), so dax_associate_entry() can race with
fsdev_clear_folio_state() -> dax_folio_reset_order() during unbind.

[ ... ]

> +static bool dax_pgmap_contains_pfn(struct dev_pagemap *pgmap,
> +				   unsigned long pfn)
> +{
> +	int i, nr_range =3D READ_ONCE(pgmap->nr_range);
> +
> +	for (i =3D 0; i < nr_range; i++) {
> +		if (pfn >=3D PHYS_PFN(pgmap->ranges[i].start) &&
> +		    pfn <=3D PHYS_PFN(pgmap->ranges[i].end))
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Medium]
Can dax_pgmap_contains_pfn() accept PFNs in the range-0 vmem_altmap reserved
prefix whose struct page entries were never initialized?

Unlike pgmap_pfn_valid() in mm/memremap.c, this helper omits the
pfn >=3D pfn_first(pgmap, i) check.  If a stale DAX entry falls in the altm=
ap
reserved prefix of a rebound FS-DAX device, dax_to_folio() and page_pgmap()
dereference uninitialized struct pages and can fault on a bogus
compound_head pointer.

[Severity: Medium]
Is READ_ONCE(pgmap->nr_range) sufficient to order memmap_init_zone_device()
writes before dax_break_layout_final() dereferences the struct page?

memremap_pages() publishes each initialized range with a plain
pgmap->nr_range++ after pagemap_range() returns, with no release barrier.
On weakly ordered architectures, dax_break_layout_final() can observe the
incremented nr_range before struct page initialization is visible.

Pairing smp_store_release() in memremap_pages() with smp_load_acquire() here
would close this ordering race.

[ ... ]

> +			if (WARN_ON_ONCE(!xa_is_value(entry)))
> +				continue;
> +			entry =3D wait_entry_unlocked_exclusive(&xas, entry);
> +			if (!entry)
> +				continue;

[Severity: Low]
Can wait_entry_unlocked_exclusive() sleep in TASK_UNINTERRUPTIBLE while
cached_pgmap from an earlier iteration is still held?

Unlike the cond_resched() path below, this does not release cached_pgmap
before blocking on DAX_LOCKED, pinning pgmap->ref across the sleep and
stalling memunmap_pages() on a potentially different DAX device until the
entry lock is released.

[ ... ]

> +					cached_pgmap =3D get_dev_pagemap(pfn);
> +					if (cached_pgmap &&
> +					    (READ_ONCE(cached_pgmap->type) !=3D
> +							MEMORY_DEVICE_FS_DAX ||
> +					     !dax_pgmap_contains_pfn(cached_pgmap,
> +								     pfn))) {
> +						put_dev_pagemap(cached_pgmap);
> +						cached_pgmap =3D NULL;
> +					}

[Severity: Medium]
Does skipping __dax_folio_put() when get_dev_pagemap() returns NULL leave a
dangling folio->mapping on non-fsdev FS-DAX providers such as pmem?

pmem_release_disk() does not call dax_folio_reset_order() before
memunmap_pages() kills pgmap->ref, so a concurrent memory_failure() holder
can still reach dax_lock_folio() after the inode is RCU-freed:

CPU0                              CPU1
memory_failure()
  get_dev_pagemap(pfn)
  ...                             memunmap_pages()
                                    percpu_ref_kill(&pgmap->ref)
                                  evict_inode() -> dax_break_layout_final()
                                    get_dev_pagemap(pfn) -> NULL
                                    (skips __dax_folio_put, frees inode)
  dax_lock_folio()
    mapping =3D folio->mapping
    xas_lock_irq(&mapping->i_pages)  <-- use-after-free

[ ... ]

> +					folio =3D dax_to_folio(entry);
> +					if (page_pgmap(&folio->page) =3D=3D
> +							cached_pgmap &&
> +					    (folio->mapping =3D=3D mapping ||
> +					     dax_folio_is_shared(folio))) {
> +						if (folio_ref_count(folio) -
> +						    folio_mapcount(folio)) {
> +							busy_page =3D &folio->page;
> +							busy_pgmap =3D cached_pgmap;
> +							cached_pgmap =3D NULL;
> +							busy_index =3D xas.xa_index;
> +						} else {
> +							__dax_folio_put(folio);
> +						}
> +					}

[Severity: High]
Can dax_folio_is_shared(folio) match an unrelated filesystem's shared folio
after the physical PFN range is rebound to another FS-DAX device?

dax_folio_is_shared() only checks !folio->mapping && folio->share, which
carries no per-mapping identity.  When an evicted FUSE inode has a stale
entry colliding with a shared folio on a rebound filesystem (such as XFS
reflink), this calls __dax_folio_put() on the new owner's live folio,
decrementing folio->share and splitting live compound metadata once share
reaches zero (or stalling eviction on the unrelated owner's pin).

[ ... ]

> +		wait_var_event_timeout(busy_page,
> +				       dax_page_is_idle(busy_page), HZ / 10);
> +		put_dev_pagemap(busy_pgmap);
> +		index =3D busy_index;

[Severity: High]
Does dropping busy_pgmap after the HZ / 10 timeout let memunmap_pages()
unmap vmemmap underneath live GUP or DMA pins?

On FS-DAX pages, try_grab_folio() elevates folio->_refcount without taking
pgmap->ref.  Once memunmap_pages() kills pgmap->ref and drops the per-pfn
references, put_dev_pagemap(busy_pgmap) releases the final reference
blocking wait_for_completion(&pgmap->done) while busy_page is still pinned.

vmemmap is then unmapped, the next iteration sees get_dev_pagemap() return
NULL and exits evict_inode(), and unpin_user_page() later faults on the
freed vmemmap.

On fsdev unbind, fsdev_clear_folio_state() also runs before memunmap_pages()
and calls dax_folio_reset_order() without checking folio_ref_count(),
clearing folio->mapping, folio->share, and compound metadata on still-pinned
folios so the ownership check above skips waiting on them altogether.

[Severity: Low]
Is a 10 Hz polling loop desirable for healthy pinned DAX pages undergoing
eviction?

Previously wait_page_idle_uninterruptible() slept without timers until
wake_up_var(), whereas wait_var_event_timeout(..., HZ / 10) wakes 10 times
per second to re-lock and rescan mapping->i_pages, while stalling
memunmap_pages() for up to 100 ms when teardown starts during the sleep.

Additionally, the single-slot cached_pgmap misses on every stripe boundary
of a multi-device cyclic FUSE extent map.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224031206.8144=
5-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
