Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085267;
	b=TShxcXk0zUkjxerUW9D0+NX/KQmmidL4ZgsZlhSU07eXi7qMN4e5mIlbivrXMh3xYqEq
	 CCS8WPSYpVcFwAksSVIiQO3DPk+pjISuPIZel2Vrvp2/C8W2zZS4f4vuu7RFPsCNtPThP
	 cXlMT7LnjUrcpS1dabZEzIJlAF6CJ1teeqnHdMpyA5yUaD0fL1cHptiKyfDaPcibrEVyA
	 lVSP3pD3LUDQRFFj/LwXTJoK2qe/z7GXCdDU4vB8n2vqXyLd74qB3Z68tjZHIRx+5eKcd
	 ypwwQAZvoG76feqlZUSF9aaknJelVvaDZ7r045kMop5S5DzYCLeVH9eCsLDGahT4pJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ibrDy3V6HrZc2q8K6A2u33cac2pJbgDr27Cr7+j++b0=;
	b=lMuRGaNxPSQtfNSwexgaKLnmy04QhKeINFLy03BcddmEzqO5quth5DvyWR22o17+rdUL
	 9ISG+fI6pZqHN0kwM1nmPcYctYiUMPWXyQW1/Ldwf/eJmKtyfYNDI1p515VKmV5bzVNFw
	 ePfCRC3JLLOj0El7iOmUsKoMeX3fbehuA1WR4yCfZcKR8YGxbBjW6ex9bsGvtAWr51lDm
	 30p31A7lBNjiZLcS+gEk+GUrDJKtjzJ+dAw1HoFjmJiy+C4/2SYB2Zmk7J3TZfskRq9h9
	 BG8BkT8Bp/SnwCjampP+pR4wz16PnerVZBTCb+eiBhB9A9EkynTgrWk311hyh3XNV2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg47HSsF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060AF606A31A;
	Thu, 24 Dec 2026 04:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg47HSsF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6381F000D9;
	Thu, 24 Dec 2026 04:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798085266;
	bh=ibrDy3V6HrZc2q8K6A2u33cac2pJbgDr27Cr7+j++b0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bg47HSsFfdoUWx1BIVQhOK1D8Iuhb1hlexFe+8SkSE2hog2CE1eWlnE3uTjer/0W6
	 PsuhDB+TbXYAOruJibPAnyAomiylxDs2HHep+1GbOalSAvP1gkaDc6i3w+tJsABcad
	 IE/pTKHKd8xodwY4HLERaANd/b8sZvRELd9IvMTr5DF8xpir9n4NGewp+BuGie8IZo
	 N9UdDZ9l71fm7lNcnIRuNuXT3w6wYBeTG0Pus+Gon1DPvDwKnt0/7FQGiXf2CilWY7
	 UTKdeO5stSJOghIQd+8ON7Es1vLJeWogFjgAZo+waHjsm78goZpwGYzZtUm/40WHbz
	 Qq03415JbFCug==
Message-ID: <sashiko-outbox-286845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] fuse: avoid touching torn-down DAX pages on inode
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261224034652.99074-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224034652.99074-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 04:07:45 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] fs/dax: fsdev_clear_folio_state() races with pinned folios on
  unbind
- [High] fs/dax: unpadded dax_folio_state_locks causes false sharing on
  all faults
- [High] fuse: undefined FUSE_IS_EXTMAP_DAX() in fuse_evict_inode()
  breaks build
- [Medium] fs/dax: per-PFN lock striping misses compound PMD head/tail
  serialization
- [Medium] fs/dax: spin_lock_irqsave in dax_folio_reset_order() slows
  probe/unbind
--

commit 59777a71180d978768d5d67e04a97152d72ad474
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: avoid touching torn-down DAX pages on inode eviction

This commit adds dax_break_layout_final_fsdev() for FUSE extent-map
inode eviction so that torn-down fsdev DAX pages are skipped using a
dev_pagemap reference, and introduces striped per-PFN spinlocks to
serialize DAX folio state updates.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..7720e2ea218cc 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -377,16 +379,26 @@ static void dax_folio_make_shared(struct folio *fol=
io)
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
> +#define DAX_FOLIO_LOCK_BITS	10
> +#define DAX_FOLIO_LOCKS		(1UL << DAX_FOLIO_LOCK_BITS)
> +static spinlock_t dax_folio_state_locks[DAX_FOLIO_LOCKS];

[Severity: High]
Does packing 1024 unpadded spinlocks into dax_folio_state_locks[] cause
severe cacheline false sharing across all FS-DAX faults and invalidations?

With 4-byte spinlock_t entries, 16 locks share each 64-byte cacheline,
collapsing the entire global table to 64 cachelines.  dax_associate_entry()
and dax_folio_put() now take a lock from this table on every FS-DAX fault,
truncate, and invalidation across XFS, ext4, EROFS, virtiofs, and FUSE.

Concurrent workloads on unrelated inodes will bounce those 64 cachelines
across CPUs and NUMA nodes instead of scaling under per-inode
mapping->i_pages locks, with shared/CoW faults in dax_insert_entry()
hitting the table twice back-to-back.

In addition, every caller of dax_associate_entry(), dax_folio_put(), and
the inner lock in dax_break_layout_final_fsdev() already holds
xas_lock_irq(), making spin_lock_irqsave()/spin_unlock_irqrestore()
redundant.

[ ... ]

> +static spinlock_t *dax_folio_lock_for_pfn(unsigned long pfn)
> +{
> +	return &dax_folio_state_locks[hash_long(pfn, DAX_FOLIO_LOCK_BITS)];
> +}

[Severity: Medium]
Can hashing raw 4 KiB PFNs miss serialization between a compound PMD head
page and its tail pages?

prep_compound_page() and __dax_folio_reset_order() update compound_head,
pgmap, mapping, and share across all sub-pages while holding only the head
PFN's lock.  Because P_head and a tail PFN P_head + k hash to different
buckets, a stale PTE entry at P_head + k after device rebind can inspect
the head folio without holding its lock:

CPU0 (rebound PMD fault/put)      CPU1 (dax_break_layout_final_fsdev)
lock(P_head)                      lock(P_head + k)
  prep_compound_page(P_head) /      folio =3D dax_to_folio(entry)  /* P_hea=
d */
  __dax_folio_reset_order(P_head)   page_pgmap(&folio->page)  <-- data race
                                    folio->mapping            <-- data race

fsdev_clear_folio_state() can similarly race on a tail PFN with a late PMD
fault on P_head, corrupting tail metadata or skipping pages in the next
PMD block when advancing pfn +=3D 1UL << order from P_head + k.

In addition, dax_associate_entry(), dax_disassociate_entry(), and
fsdev_clear_folio_state() call dax_to_folio() or pfn_folio() before
acquiring the stripe lock.  Hashing pfn >> PMD_ORDER and resolving the
folio inside the lock would keep head and tail accesses serialized.

[ ... ]

> +int dax_folio_reset_order(struct folio *folio)
> +{
> +	unsigned long flags;
> +	spinlock_t *lock;
> +	int order;
> +
> +	lock =3D dax_folio_lock_for_pfn(folio_pfn(folio));
> +	spin_lock_irqsave(lock, flags);
> +	order =3D __dax_folio_reset_order(folio);
> +	spin_unlock_irqrestore(lock, flags);
> +	return order;
> +}

[Severity: Medium]
Will taking spin_lock_irqsave() on every page in dax_folio_reset_order()
severely slow fsdev probe and unbind and risk softlockups on large DAX
devices?

fsdev_clear_folio_state() calls dax_folio_reset_order() for every PFN of
the device on both probe and unbind without calling cond_resched().  On a
128 GiB to 1 TiB fsdev device, order-0 iteration runs tens to hundreds of
millions of hash_long() and spin_lock_irqsave()/spin_unlock_irqrestore()
cycles without yielding.

That loop also continuously dirties all 64 cachelines of
dax_folio_state_locks[], stalling concurrent FS-DAX faults on unrelated
filesystems.  For PMD folios, this also holds local IRQs disabled across
the 512-page loops in __dax_folio_reset_order(), __dax_folio_put(), and
dax_associate_entry().

[ ... ]

> +					lock =3D dax_folio_lock_for_pfn(pfn);
> +					spin_lock_irqsave(lock, flags);
> +					folio =3D dax_to_folio(entry);
> +					if (page_pgmap(&folio->page) =3D=3D pgmap &&
> +					    folio->mapping =3D=3D mapping) {
> +						if (folio_ref_count(folio) -
> +						    folio_mapcount(folio)) {
> +							busy_page =3D &folio->page;
> +							busy_pgmap =3D
> +							    dax_pgmap_cache_take(
> +								    &cache, pgmap);
> +							busy_index =3D xas.xa_index;
> +						} else {
> +							__dax_folio_put(folio);
> +						}
> +					}
> +					spin_unlock_irqrestore(lock, flags);

[ ... ]

> +		wait_var_event(busy_page, dax_page_is_idle(busy_page));
> +		put_dev_pagemap(busy_pgmap);
> +		index =3D busy_index;

[Severity: High]
Can fsdev_clear_folio_state() race with dax_break_layout_final_fsdev() on
unbind when a folio has an active GUP or DMA pin, causing either a vmemmap
use-after-free or a permanent deadlock?

In fsdev_dax_probe(), fsdev_clear_folio_state_action() is registered after
devm_memremap_pages(), so LIFO unbind runs fsdev_clear_folio_state() before
memunmap_pages().  __dax_folio_reset_order() clears folio->mapping and
splits compound PMD folios without checking folio_ref_count(folio).

If dax_break_layout_final_fsdev() observes a pinned PMD folio first, it
sleeps in wait_var_event() holding busy_pgmap without dax_srcu:

CPU0 (fsdev unbind)               CPU1 (fuse_evict_inode)
fsdev_kill()                      dax_break_layout_final_fsdev()
fsdev_clear_folio_state()           takes busy_pgmap for pinned PMD
  __dax_folio_reset_order()         wait_var_event(busy_page, ...)
    clear_compound_head(tails)
memunmap_pages()
  wait_for_completion(&pgmap->done)  /* waits on CPU1's busy_pgmap */
                                  unpin_user_page(tail)
                                    page_folio(tail) !=3D busy_page
                                    <-- tail underflow, permanent deadlock

Because clear_compound_head() detached the tail pages, unpin_user_page()
decrements the tail page's zero refcount instead of busy_page, so
busy_page never becomes idle and both eviction and memunmap_pages() hang.

In the reverse order, if fsdev_clear_folio_state() clears folio->mapping
before dax_break_layout_final_fsdev() checks folio->mapping =3D=3D mapping,
eviction skips the pinned folio and drops pgmap, letting memunmap_pages()
unmap the vmemmap under the live GUP/DMA pin.

> diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
> index af6d9e0af190b..68729fb1a63ed 100644
> --- a/fs/fuse/inode.c
> +++ b/fs/fuse/inode.c
> @@ -145,8 +145,12 @@ static void fuse_evict_inode(struct inode *inode)
>  	/* Will write inode on close/munmap and in all other dirtiers */
>  	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
> =20
> -	if (IS_DAX(inode))
> -		dax_break_layout_final(inode);
> +	if (IS_DAX(inode)) {
> +		if (FUSE_IS_EXTMAP_DAX(inode))
> +			dax_break_layout_final_fsdev(inode);
> +		else
> +			dax_break_layout_final(inode);
> +	}

[Severity: High]
Is FUSE_IS_EXTMAP_DAX() defined anywhere in the tree?

Only FUSE_IS_VDAX() exists in fs/fuse/fuse_i.h, so this breaks compilation
whenever CONFIG_FUSE_FS is enabled.  Other FUSE call sites distinguish
extent-map DAX inodes with !FUSE_IS_VDAX(inode).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224034652.9907=
4-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
