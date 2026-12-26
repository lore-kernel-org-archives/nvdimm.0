Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281625;
	b=HwT1si6yLYjlErGUvXvdXDyP5a7b3HHBbv86f9NUboiQ8zlLXuRwq6syNu25q7bjmBsO
	 Gp5xcoBuiAtnhJ5x5C8ausXJRaTrLI3vEhG7G1YEKehSgpLaevr7whfFyiYnc08XfgKc8
	 kpwYF9Y4KlBKkhQrZOi57s0g6bc7npEOMBTA310X/v4elJsI00XYN6w1dKuPRwzjDbE/4
	 PnWuZ4XmBebIcacoQGuHmY9cLBhAkiPmDgTrwUREnzRvU0NO0BlyAbx2G+9alSxKz99wM
	 tDU9j841CSXfOuvqcGlwEymmTSWtz7UyU1GPj18TTBdASWYNraJAvomXC83lxUf/7sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KuNOZG3WXBnRvrhR2/cOdno2kE/osnue96Fypn6bd+k=;
	b=aw0Q0n8+FIC6ae8KoBB0hDnA4uqcU6KABqDIJYYqjWb8zBjTystFqRc8MVDtPwsdFqLT
	 DKcGzCHiolgpjJEYdWmQOiDfaqnb0LZaULScdhhK9Jcn4OdfwCmPtB88JduY6S5hJhuFt
	 aGp9FphNLxQChsSNgorBc60dhsZsGCikmxMnAkqbolwW8iXFqaf+foQV6znr0Qx54NB6J
	 ELA1kH3K2EUaS7EzmQekW+pz6VNOi05ktOf582m/DKs/o2uh8PGlypuxILwBIp5joLTMD
	 Ummf1tJot4D/AgU6uWCgbDmajou35pPEC6/F7SDT8dw2UW9Mk6fo672r+QCUQ8lldoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKDdMTvY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B7D606A31A
	for <nvdimm@lists.linux.dev>; Sat, 26 Dec 2026 10:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKDdMTvY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45DB41F000DA;
	Sat, 26 Dec 2026 10:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798281624;
	bh=KuNOZG3WXBnRvrhR2/cOdno2kE/osnue96Fypn6bd+k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oKDdMTvYFlHhS3/z4fH3gAvIDRpbKc4mb2JFGaCj4UFz1XXulNdGvxCYIqFAkwtty
	 ak2yx9otGC3Vig+JETAz+578D5cHKpdabWDRtiE2H31D4qa2wvIiFbttEPOdb+31sX
	 YF2FDsQICiDgBEDg02mGk1RSF57IfPigW3v+OFirb3HjEInGEPFomti2hPi2lwF65+
	 gn637T6umX4f3ZkJwZWzBmJtLrW1Hx0naMCfKl4buViL975uYQGjYtlhyQ31nIjGVz
	 hwud3UMqX2xkzk+JIKLJkcKROEjN2lOQjDkZnXLnIWscCuGs8VdRR6BpBY30J51ZGD
	 Sgbj1QuCobU4w==
Message-ID: <sashiko-outbox-288821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] mm/truncate: drop inodes cache for dax inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Friendy Su" <friendy.su@sony.com>, "Alistair Popple" <apopple@nvidia.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: nvdimm@lists.linux.dev, linux-mm@kvack.org, Daniel.Palmer@sony.com, Yuezhang.Mo@sony.com
In-Reply-To: <20261225103721.917743-1-friendy.su@sony.com>
References: <20261225103721.917743-1-friendy.su@sony.com>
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
Date: Sat, 26 Dec 2026 10:40:23 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] fs/dax: invalid dax_to_folio() on DAX_EMPTY and
  DAX_ZERO_PAGE entries
- [Critical] mm/dax: TOCTOU race in mapping_try_invalidate() corrupts
  live DAX folios
- [Medium] mm/dax: mapping_try_invalidate() blocks on DAX_LOCKED entries
- [Medium] mm/dax: multi-entry DAX inodes remain unreclaimable under
  memory reclaim
- [Medium] mm/dax: per-entry XArray and i_lock cycling in
  mapping_try_invalidate()
- [Low] fs/dax: unnecessary EXPORT_SYMBOL_GPL and split lockless API on
  dax_check_entry_invalidatable()
- [Low] mm/dax: inaccurate invalidated count for DAX in
  mapping_try_invalidate()
--

commit 3e82955307d757639fc8a80fb16046cee11afab6
Author: Friendy Su <friendy.su@sony.com>

mm/truncate: drop inodes cache for dax inodes

This commit adds dax_check_entry_invalidatable() and calls it alongside
dax_invalidate_mapping_entry_sync() in mapping_try_invalidate() so that
clean DAX mapping entries can be removed and their inodes added to the
inode LRU for eviction.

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
Can dax_to_folio() crash here on DAX_EMPTY or DAX_ZERO_PAGE entries?

A MAP_PRIVATE CoW write fault inserts a DAX_EMPTY entry with PFN 0 via
grab_mapping_entry() and leaves it unlocked after dax_fault_cow_page().
When reclaim or drop_caches reaches this check, pfn_to_page(0) panics on
systems with no struct page at PFN 0, or reads page 0's refcount.

DAX_ZERO_PAGE entries are also unhandled: dax_load_hole() stores
empty_zero_page (whose refcount stays non-zero, blocking reclaim), while
dax_pmd_load_hole() stores huge_zero_folio without a reference, allowing
shrink_huge_zero_folio_scan() to free it and leave a stale PFN.

> +EXPORT_SYMBOL_GPL(dax_check_entry_invalidatable);

[Severity: Low]
Does dax_check_entry_invalidatable() need EXPORT_SYMBOL_GPL()?

CONFIG_FS_DAX is a bool and the only caller is built-in mm/truncate.c,
just like dax_invalidate_mapping_entry_sync() which is not exported.
Performing the check and removal together in one locked fs/dax.c helper
would also avoid exposing raw XArray entries in include/linux/dax.h.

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
> +
> +				if (dax_mapping(mapping)) {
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
Is there a TOCTOU race between dax_check_entry_invalidatable() and
dax_invalidate_mapping_entry_sync() that can corrupt a live DAX folio?

find_lock_entries() copies DAX value entries without locking them or
taking a reference, and __dax_invalidate_entry() only checks
PAGECACHE_TAG_DIRTY and PAGECACHE_TAG_TOWRITE before disassociating and
removing whatever entry is at indices[i]:

CPU0 (reclaim / drop_caches)      CPU1 (read fault / GUP)
mapping_try_invalidate()
  find_lock_entries()
  dax_check_entry_invalidatable()
    folio_ref_count() =3D=3D 0
                                  dax_iomap_fault() -> dax_fault_iter()
                                    vmf_insert_page_mkwrite()
                                    get_user_pages() (pins folio)
  dax_invalidate_mapping_entry_sync()
    __dax_invalidate_entry()
      dax_disassociate_entry()    <-- resets live folio metadata
      xas_store(&xas, NULL)       <-- drops entry while mapped/pinned

dax_disassociate_entry() -> dax_folio_put() then resets folio->mapping,
folio->share, and compound metadata on a mapped or pinned folio.
Removing the entry also hides GUP-pinned pages from
dax_layout_busy_page_range(), letting truncate free blocks under DMA.

The refcount and unmapped checks need to happen under xas_lock_irq()
inside the same invalidation helper that removes the entry.

[Severity: Medium]
Does calling dax_invalidate_mapping_entry_sync() violate the
non-blocking contract of mapping_try_invalidate()?

__dax_invalidate_entry() calls get_next_unlocked_entry(), which sleeps
in TASK_UNINTERRUPTIBLE while DAX_LOCKED is held by a fault or
dax_writeback_one().  This stalls reclaim in inode_lru_isolate() instead
of skipping locked entries as invalidate_mapping_pages() documents.

> +						spin_lock(&mapping->host->i_lock);
> +						if (mapping_shrinkable(mapping))
> +							inode_lru_list_add(mapping->host);
> +						spin_unlock(&mapping->host->i_lock);
> +					}

[Severity: Medium]
Should DAX invalidation and the mapping_shrinkable() check be batched
instead of repeating per entry?

Each iteration re-walks mapping->i_pages under xas_lock_irq() in
__dax_invalidate_entry() and cycles mapping->host->i_lock.  On large DAX
files, all earlier i_lock trips see mapping_shrinkable() return false,
and drop_pagecache_sb() holds __iget() so inode_lru_list_add() no-ops.

Batching the XArray walk and checking mapping_shrinkable() once per
batch, like clear_shadow_entries(), would avoid O(N) lock cycling.

> +				}
> +
>  				continue;
>  			}

[Severity: Medium]
Does this actually prevent OOM under normal memory reclaim for DAX files
with more than one entry or any non-zero offset?

On 64-bit systems, mapping_shrinkable() returns false whenever
mapping->i_pages.xa_head is an xa_node.  Any DAX inode faulted at a
non-zero offset or across multiple pages is skipped by
__inode_lru_list_add() on iput_final() and never enters sb->s_inode_lru.

Because prune_icache_sb() only walks sb->s_inode_lru, automatic reclaim
never reaches mapping_try_invalidate() for those inodes, so they still
accumulate in slab until OOM unless drop_caches is run manually.

[Severity: Low]
Is count updated accurately for DAX entries?

count++ runs before the dax_mapping() checks, so skipped or dirty DAX
entries still increment the return value.  Conversely, invalidating a
DAX_PMD entry only adds 1 instead of 1UL << dax_entry_order(entry),
skewing reclaim stats in inode_lru_isolate().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225103721.9177=
43-1-friendy.su@sony.com?part=3D1
