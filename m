Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281367;
	b=4Wwuf2Yeg57bIYpFMzw1rfIQH/zOUGiviqe0yFxIUGyEiDGVO9jqXmNq/8N98EIfXpX0
	 Yj3Z6NKawghdXjKSJlyCHqngQ9rSYe+gM9qQkRtFRtzskob3i6MLg5pWlQE9ieNu0EUhK
	 PQPagpDHOYJhY81Vhg8jspvaLLIcdgySQ5S2NFNC7xPo+5IlkzgMfpabV5id2ntRWEYl0
	 Dszbea24OB5Nd52pMjJLwsyCIrfQpGiMESpqqkSQsGXqXtJ24AYM9d/RueOGy2JM4akHT
	 HL5PQO9AnMJkPKytZkb14XEA3VQpRZcx5PP8HbcFvG4WwHnI2tsM6p3AIx9UuoJehYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u9ORZ9eHYREXu146HAFSaPZ79opE1623P3eG+5RxTBk=;
	b=K5BkNkrveI7kzPyh5hizp3DJbtOHrflUzlRTgSiF0t/dRDinXtKDXSqjPY7mh+a5Nmv0
	 Rz1KSs11PWX74bNiwtsond6b3hontBCtLmWMgHYc8INfMSNo1qOSzY0TtGy4zR9EuTDqX
	 xd+bovJ4ukCJ3jExtSSZW4K54XsleenwZd0VXusnfTrGzG7JyYx2SYex+5y5SVmbzp/2H
	 EL5RW/kstY4HBPpFbwqjbxJgU9J5NP+dLH2G7XAtYWw0OvEJ5A0CPaNFV127XWmP9rPe3
	 aSMVXC8kNHt/qCyBsn+2yKjUJnOmYPXjr6cteYpxRnIwuWz5IJH+bA7UXMLC6kDmVDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3nWPcoE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253D5606A31A
	for <nvdimm@lists.linux.dev>; Sat, 26 Dec 2026 10:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3nWPcoE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BEDE1F000D9;
	Sat, 26 Dec 2026 10:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798281366;
	bh=u9ORZ9eHYREXu146HAFSaPZ79opE1623P3eG+5RxTBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U3nWPcoEyrBUfXCPa9T0M74s+N9RSGL4DoeCyIyfWSXvyXur20aO66sV/Q0hJ3xeJ
	 w8VzqYZkIpIbjX2INAhT6A569y0sr3Pr6Q8z19oJvLRd+9nNpa5qwqeATO+4vRpC2o
	 UpAYuaNjQfTpnV4oIwjCJUANpuAi4T/lw/AJCnpFmhje/9cwu7IzZxKEP44kJh4v2W
	 M6RxLocfgPjUuXD/0amNbjvlfxyhKZuAssHF6Akx1RS6gOkGaFdN3zk3fzEuszv4UR
	 E01/HvcP1JJVaNq1Ft0jqKqMQw4ZL/yPTrnsu6ZvT8gmUfMZ+Dki3iWq9ds1iaddzv
	 x8rs+qiOHrw1A==
Message-ID: <sashiko-outbox-288819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] mm/truncate: drop inodes cache for dax inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Friendy Su" <friendy.su@sony.com>, "Alistair Popple" <apopple@nvidia.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: nvdimm@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261225103247.917402-1-friendy.su@sony.com>
References: <20261225103247.917402-1-friendy.su@sony.com>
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
Date: Sat, 26 Dec 2026 10:36:05 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] fs/dax: missing empty and zero entry guards in
  dax_check_entry_invalidatable()
- [Critical] mm/dax: TOCTOU race in mapping_try_invalidate() evicts live
  DAX folios
- [High] mm/dax: blocking DAX invalidation in mapping_try_invalidate()
  and reclaim
- [Medium] fs/dax: unnecessarily exported and racy split
  dax_check_entry_invalidatable()
- [Medium] mm/dax: mapping_try_invalidate() misses multi-page and hole
  DAX reclaim
- [Medium] mm/truncate: mapping_try_invalidate() miscounts skipped and
  PMD DAX entries
- [Medium] mm/truncate: per-entry XArray and i_lock churn in
  mapping_try_invalidate()
--

commit 4608028659aabd7d355ceb27dff49528f039c34b
Author: Friendy Su <friendy.su@sony.com>

mm/truncate: drop inodes cache for dax inodes

This commit adds dax_check_entry_invalidatable() in fs/dax.c and updates
mapping_try_invalidate() to invalidate clean DAX XArray entries and add
shrinkable DAX inodes to the inode LRU list.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..b1748f6c3576e 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c
> @@ -2273,3 +2273,14 @@ int dax_remap_file_range_prep(struct file *file_in=
, loff_t pos_in,
>  					       next);
>  }
>  EXPORT_SYMBOL_GPL(dax_remap_file_range_prep);
> +
> +bool dax_check_entry_invalidatable(void *entry)
> +{
> +	struct folio *folio =3D dax_to_folio(entry);
> +
> +	if (folio_ref_count(folio) > 0)
> +		return false;
> +
> +	return true;
> +}

[Severity: Critical]
Can dax_to_folio() here dereference an invalid struct page for DAX_EMPTY
or DAX_ZERO_PAGE entries?

Unlike the other dax_to_folio() callers in fs/dax.c (dax_associate_entry(),
dax_disassociate_entry(), and dax_busy_page()), this function does not
guard against dax_is_empty_entry() or dax_is_zero_entry().  A MAP_PRIVATE
write fault on a DAX file leaves an unlocked DAX_EMPTY entry with PFN 0
in mapping->i_pages via grab_mapping_entry() -> dax_fault_cow_page(), and
a later posix_fadvise(POSIX_FADV_DONTNEED) or drop_caches passes it here.
On systems where PFN 0 has no valid struct page in vmemmap (such as arm64
or RISC-V layouts with ARCH_PFN_OFFSET > 0), pfn_to_page(0) causes an
out-of-bounds vmemmap read and a kernel Oops; where PFN 0 is backed, it
inspects the refcount of unrelated physical page 0.

Similarly, DAX_PMD | DAX_ZERO_PAGE entries store huge_zero_folio's PFN
without pinning it, so after shrink_huge_zero_folio_scan() frees
huge_zero_folio, dax_to_folio() dereferences a stale PFN.  For 4K
DAX_ZERO_PAGE entries, empty_zero_page always has folio_ref_count() > 0
because special zero-page PTEs do not track per-mapping references, so
those entries can never be invalidated through this check.

> +EXPORT_SYMBOL_GPL(dax_check_entry_invalidatable);

[Severity: Medium]
Does dax_check_entry_invalidatable() need to be exported?

Its only caller is built-in mm/truncate.c, and the sibling MM helpers
dax_delete_mapping_entry() and dax_invalidate_mapping_entry_sync() are
not exported.  Splitting the refcount check on a raw private DAX XArray
entry from the locked invalidation also exposes an undocumented internal
encoding and bakes a check-then-invalidate race into the interface; a
single non-exported helper in fs/dax.c performing the checks and removal
under xas_lock_irq() would avoid both.

[ ... ]

> diff --git a/mm/truncate.c b/mm/truncate.c
> index d79ab40dfcd03..e0a6f3032192b 100644
> --- a/mm/truncate.c
> +++ b/mm/truncate.c
> @@ -599,6 +599,27 @@ unsigned long mapping_try_invalidate(struct address_=
space *mapping,
>  			if (xa_is_value(folio)) {
>  				xa_has_values =3D true;
>  				count++;

[Severity: Medium]
Should count only be incremented when a DAX entry is actually invalidated,
and scaled by the entry order?

Because count++ runs unconditionally before the dax_mapping() check,
mapped, pinned, or dirty DAX entries that are skipped still increment
count, while evicted DAX_PMD entries only increment count by 1 instead of
1UL << PMD_ORDER.  inode_lru_isolate() feeds the return value of
invalidate_mapping_pages() into KSWAPD_INODESTEAL / PGINODESTEAL and
mm_account_reclaimed_pages(), so counting skipped entries inflates steal
statistics and falsely reports reclaim progress.

> +
> +				if (dax_mapping(mapping)) {

[Severity: Medium]
Will normal memory reclaim ever reach mapping_try_invalidate() for
multi-page or non-zero-offset DAX inodes?

On non-HIGHMEM systems, __inode_lru_list_add() only queues an inode on
s_inode_lru when mapping_shrinkable() returns true, which only holds when
xa_head is NULL or a single value entry at index 0.  Any DAX inode with
more than one page, an entry at index >=3D 1, or a PMD entry allocates an
xa_node, and because fs/dax.c does not track xa_nodes with the shadow
shrinker, prune_icache_sb() -> inode_lru_isolate() never visits those
inodes under normal memory pressure, leaving them in slab until OOM.
Sparse DAX files with read-faulted holes (DAX_ZERO_PAGE) also remain
pinned even under drop_caches because the zero page always has a non-zero
refcount.

> +
> +					if (!dax_check_entry_invalidatable(folio))
> +						continue;
> +					/*
> +					 * dax_invalidate_mapping_entry_sync() invalidates
> +					 * entry if entry is 'clean'.
> +					 * 'clean' means neithor PAGECACHE_TAG_DIRTY nor
> +					 * PAGECACHE_TAG_TOWRITE is set.
> +					 * Do not call dax_delete_mapping_entry() since it
> +					 * invalidates entry unconditionally.
> +					 */
> +					if (dax_invalidate_mapping_entry_sync(mapping, indices[i])) {

[Severity: Critical]
Can this split check-then-invalidate sequence evict a live mapped or
GUP-pinned DAX folio?

find_lock_entries() returns XArray value snapshots without holding
i_pages.xa_lock or DAX_LOCKED, and __dax_invalidate_entry() only checks
PAGECACHE_TAG_DIRTY and PAGECACHE_TAG_TOWRITE without rechecking
folio_ref_count() or entry identity.  During a concurrent read fault, a
clean locked entry is inserted while folio_ref_count() is still 0:

CPU0                              CPU1
mapping_try_invalidate()          dax_iomap_pte_fault()
  find_lock_entries()               grab_mapping_entry() (DAX_LOCKED)
                                    dax_insert_entry() (clean, ref =3D=3D 0)
  dax_check_entry_invalidatable()
    folio_ref_count() =3D=3D 0
  dax_invalidate_mapping_entry_sync()
    get_next_unlocked_entry()
      (sleeps on DAX_LOCKED)
                                    vmf_insert_page_mkwrite() (ref -> 1)
                                    dax_unlock_entry()
    dax_disassociate_entry()  <-- evicts live mapped folio
    xas_store(&xas, NULL)

Because a single offset-0 DAX file satisfies mapping_shrinkable(),
inode_lru_isolate() reaches mapping_try_invalidate() without blocking
concurrent faults or GUP on the hashed inode.  dax_disassociate_entry()
-> dax_folio_put() -> dax_folio_reset_order() then clears folio->mapping,
PG_head, and compound_head on the live folio (hitting WARN_ON_ONCE in
dax_folio_put() or VM_BUG_ON_PAGE in copy_huge_pmd()), and removing the
XArray entry causes dax_layout_busy_page_range() to miss GUP-pinned pages
so a later truncate or hole-punch can free PMEM blocks still under DMA.

Validating the entry type, lock state, dirty marks, range bounds, and
folio_ref_count() atomically under xas_lock_irq() would close this race.

[Severity: High]
Can calling dax_invalidate_mapping_entry_sync() here deadlock memory
reclaim against DAX_LOCKED?

invalidate_mapping_pages() is documented as non-blocking on locked
entries, whereas dax_invalidate_mapping_entry_sync() calls
get_next_unlocked_entry(), which sleeps in TASK_UNINTERRUPTIBLE until
DAX_LOCKED clears.  dax_iomap_pte_fault() holds DAX_LOCKED across
filesystem extent allocation and GFP_PGTABLE_USER page-table allocations
that can enter fs_reclaim, while reclaim invokes
invalidate_mapping_pages() via inode_lru_isolate():

CPU0                              CPU1
----                              ----
lock(fs_reclaim)
                                  lock(DAX_LOCKED)
lock(DAX_LOCKED)
                                  lock(fs_reclaim)

 *** DEADLOCK ***

CPU0: prune_icache_sb() -> inode_lru_isolate() -> invalidate_mapping_pages()
      -> dax_invalidate_mapping_entry_sync() -> get_next_unlocked_entry()
CPU1: dax_iomap_pte_fault() -> grab_mapping_entry() -> iomap_iter() /
      vmf_insert_page_mkwrite()

This can also stall drop_pagecache_sb() uninterruptibly behind any active
DAX fault or writeback.  A non-blocking helper that skips entries with
DAX_LOCKED set under xas_lock_irq() would preserve trylock semantics.

> +						spin_lock(&mapping->host->i_lock);
> +						if (mapping_shrinkable(mapping))
> +							inode_lru_list_add(mapping->host);
> +						spin_unlock(&mapping->host->i_lock);
> +					}
> +				}

[Severity: Medium]
Is it necessary to re-walk the XArray and take mapping->host->i_lock for
every invalidated DAX entry?

Inside the inner loop, each call to dax_invalidate_mapping_entry_sync()
re-walks mapping->i_pages from the root under xas_lock_irq() and probes
the waitqueue hash table, then acquires mapping->host->i_lock.  On 64-bit
systems, mapping_shrinkable() returns false for the first N - 1 entries
until the XArray becomes empty, and drop_pagecache_sb() holds __iget()
across invalidate_mapping_pages() so inode_lru_list_add() returns early
anyway.  Leaving xa_has_values set also calls clear_shadow_entries() on
every batch only for it to return immediately on dax_mapping().

Batching DAX invalidation over the folio_batch or range under one XArray
cursor and checking mapping_shrinkable() once afterward would avoid this
per-entry lock churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225103247.9174=
02-1-friendy.su@sony.com?part=3D1
