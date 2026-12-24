Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105992;
	b=061kGVZYTcs0DBMTv/73wBT1Vul0RdhjytoPob3qXwjbMTrTdXgEgptx2HeDCY/d42Qq
	 CIgFtixAfmzQu+gnzm/ac2r4DBWj+NU/z2AVLuBeLiRafSiCV/q2A1O5IDSMiAShNyb6N
	 gUX2RCL+/w5FbrFM9byi3SJUYEyoAG0ETEZbjslTSszaTf/RzFvcOVbuLCO3cRYTpPGNM
	 a+ZRzdQWrFZ6AftIhuNRCcp9mdY4E3HHL8ir95AdYoApxUc+jtYaLFH1OwaNssBO5uxfI
	 xgx8XJoiDsuQG44FVczt3/lTwEz211vDqHxrJcBpSnttZ6skk1NF2CtFG5WitMGnJmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RWmzpj8eyxKFekkjCNd8b6Q7wwHUFAeoYHti8T0ZT9I=;
	b=U40D2t1aeD+YN/jANTLZ/aA5k4zogW1piAfsSWJbhfRCJBfrr6D9D9/EPxdVQIgsEn72
	 u4Y9BVZlI6mBk5O1jYG7P2IRsm8kY+QBMBAKT4XhW5i1hmaDj2dppxru3R3qZarIGtivw
	 AbiTzaM3peU5eWrTWIYv0rfMneky/x6erSCZKlXZs+3sxGlizdE0paBqcC4BZsIyMa/pE
	 2GwFLmmd6tWkukjd5XBx4RmMBBaO4gusAOalKPb+nEe95ad3mjvSM/wOpyoUR1wloi5//
	 6V92cYGAQRKR6MMkevUtZbSruU7tGi0EnKVkQ7ufjc565fos8V6Tao9P3wkK8QoqItw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTgNIYGA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D062C606A31A;
	Thu, 24 Dec 2026 09:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTgNIYGA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A54D1F000D9;
	Thu, 24 Dec 2026 09:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105992;
	bh=RWmzpj8eyxKFekkjCNd8b6Q7wwHUFAeoYHti8T0ZT9I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jTgNIYGATbHqcmvoMYeTEqzTxfj/mqEQOW3FR2dD4H8BTkmISX0wCYYRF8kN37p9B
	 sHTwyjvBmO/8ePgQeMX8n/5ffHzbopHYGOTO2tfM17VxHlr/Sbwb93rMkOFutkzvXi
	 gHH0e8ngbZWGLSgDiPZtvCHIG8+5dnDAViQQp9B80nmNFte4RpyjSmIEj4HcCtHihX
	 axH7KC9g5YZjAQ4JsXUNAP2WWW0l2op6XZaGk5XgBwM1fGXfqKE0p0spfiYjbnq2Rv
	 UeNS2zWI1wkHEHRWyIE7Fmtqh2p/TWpSvv0WrCbWtvFIUfbvJPueQXbBisIpG5PJFP
	 8BnvXv5biWg7w==
Message-ID: <sashiko-outbox-287164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10] fuse: avoid touching torn-down DAX pages on inode
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261224092216.7588-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224092216.7588-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 09:53:11 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dax: dax_fault_iter() and dax_insert_entry() race with
  fsdev_dax unbind
- [Medium] dax: GFP_KERNEL allocations in dax_break_layout_final_fsdev()
  during eviction
- [Medium] dax: permanent post-unbind latch adds RCU stalls and fault
  lock contention
- [Medium] dax: dax_fsdev_note_rebind() races with concurrent static
  branch patching
- [Medium] dax: shared cacheline and global atomics in
  dax_fsdev_evict_enter()
- [Medium] dax: multi-range fsdev_dax eviction forces per-inode
  maple-tree allocation
- [Medium] fs/dax: eviction workaround rests on false memunmap_pages()
  drain premise
--

commit 823dfe2613dccc01438a141f562c09883abf4c58
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: avoid touching torn-down DAX pages on inode eviction

This commit adds a separate dax_break_layout_final_fsdev() teardown path for
AS_FSDEV_DAX mappings that acquires dev_pagemap references via
get_dev_pagemap_dying() before inspecting folios, along with a per-eviction
maple-tree PFN cache and striped spinlock serialization for post-unbind
rebound fsdev_dax devices.  It also removes the unbind-time folio state
cleanup in drivers/dax/fsdev.c and annotates concurrent pgmap and FUSE
dax_error accesses.

> diff --git a/drivers/dax/fsdev.c b/drivers/dax/fsdev.c
> index 910665c1f4920..f1d08fc37ac55 100644
> --- a/drivers/dax/fsdev.c
> +++ b/drivers/dax/fsdev.c

[ ... ]

> +static void fsdev_clear_pgmap_state(void *data)
>  {
>  	struct dev_pagemap *pgmap =3D data;
> +	bool was_published =3D pgmap->flags & PGMAP_FSDEV_DAX;

[ ... ]

> +	WRITE_ONCE(pgmap->flags,
> +		   pgmap->flags & ~(PGMAP_FSDEV_DAX | PGMAP_FSDEV_REBOUND));
> +	if (was_published)
> +		dax_fsdev_note_unbind();
> +}

[Severity: Medium]
Does setting dax_fsdev_unbound_seen permanently without tracking unbound PFN
ranges demote all subsequently probed fsdev_dax devices for the rest of
uptime?

Once any single fsdev_dax device is unbound, every later fsdev_dax probe
(including unrelated newly hotplugged devices) sets PGMAP_FSDEV_REBOUND and
enables dax_fsdev_rebound permanently.  Normal inode eviction after a 100 ms
quiet interval then stalls in cond_synchronize_rcu(), and while
dax_fsdev_evicting.active stays true, hot page faults in
dax_associate_entry() and per-entry evictions in dax_evict_fsdev_entry()
contend on the global 256-bucket dax_folio_state_locks array across distinct
inodes and devices.

[ ... ]

> +	 * driver (e.g., device_dax with vmemmap_shift).  This runs only at
> +	 * probe before publishing PGMAP_FSDEV_DAX or exposing the device;
> +	 * running it on unbind before memunmap_pages() would race with
> +	 * eviction waiting on pinned folios, whereas memunmap_pages() already
> +	 * poisons and unmaps the vmemmap after all pgmap refs drain.
>  	 */

[Severity: Medium]
Does memunmap_pages() actually wait for pinned folios to drain on
MEMORY_DEVICE_FS_DAX?

For MEMORY_DEVICE_FS_DAX, PTEs and GUP pins do not hold per-page pgmap->ref
references, so memunmap_pages() drains and frees the vmemmap as soon as
unbind runs if inode eviction has not already started.  Holding pgmap
references in dax_break_layout_final_fsdev() only protects pinned pages when
eviction started before unbind drained pgmap->ref, leaving active VMAs, GUP
pins, and in-flight faults unprotected.

Handling MF_MEM_PRE_REMOVE in FUSE the way XFS does (freezing new faults,
unmapping user VMAs, and invalidating DAX entries while the device is still
alive) would address eviction, active VMAs, and GUP pins together without
adding get_dev_pagemap_dying() and the fsdev-specific eviction machinery to
core MM and fs/dax.c.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..6c9f4f08e9fae 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> +static DEFINE_MUTEX(dax_fsdev_evict_mutex);
> +static atomic_t dax_fsdev_evict_users =3D ATOMIC_INIT(0);
> +static atomic_t dax_fsdev_evict_seq =3D ATOMIC_INIT(0);
> +static unsigned long dax_fsdev_evict_gp_state;
> +static bool dax_fsdev_evict_gp_done;
> +static int dax_fsdev_evict_last_seq;

[Severity: Medium]
Won't packing dax_fsdev_evict_users, dax_fsdev_evict_seq, and
dax_fsdev_evict_gp_done into the same unpadded cacheline cause cacheline
bouncing during parallel inode eviction?

Every mapped inode evicted on a PGMAP_FSDEV_REBOUND device executes three
global atomic RMWs across dax_fsdev_evict_enter() and dax_fsdev_evict_exit()
(atomic_inc_not_zero() and atomic_dec() on dax_fsdev_evict_users, plus
atomic_inc() on dax_fsdev_evict_seq) while also loading
dax_fsdev_evict_gp_done from the same dirtied cacheline.  Using per-CPU
counters or a percpu_ref and isolating read-mostly state would avoid global
cacheline contention under multi-CPU unlink or inode shrinker reclaim.

[ ... ]

> +void dax_fsdev_note_rebind(void)
> +{
> +	if (!static_branch_unlikely(&dax_fsdev_rebound))
> +		static_branch_enable(&dax_fsdev_rebound);
> +}
> +EXPORT_SYMBOL_GPL(dax_fsdev_note_rebind);

[Severity: Medium]
Can this static_branch_unlikely() guard return before later dax_fsdev_rebou=
nd
call sites in fs/dax.c have been patched?

On architectures without HAVE_JUMP_LABEL_BATCH (such as arm64),
__jump_label_update() patches jump entries sequentially one at a time.
Because dax_fsdev_note_rebind() appears earlier in fs/dax.c than
dax_insert_entry(), two concurrent fsdev_dax_probe() calls can interleave:

CPU0                              CPU1
fsdev_dax_probe()                 fsdev_dax_probe()
  dax_fsdev_note_rebind()
    static_branch_enable()
      __jump_label_update()
        patch dax_fsdev_note_rebind()
                                    dax_fsdev_note_rebind()
                                      static_branch_unlikely() =3D=3D true
                                      return  <-- skips jump_label_lock()
                                    publish PGMAP_FSDEV_REBOUND & run_dax()
                                    fault -> dax_insert_entry()
                                      static_branch_unlikely() =3D=3D false
                                      skips mapping_set_fsdev_rebound()
        patch dax_insert_entry()

A mapping faulted in that window misses AS_FSDEV_DAX_REBOUND and bypasses
dax_folio_lock_for_pfn() serialization against concurrent eviction.  Calling
static_branch_enable(&dax_fsdev_rebound) unconditionally avoids this because
static_key_enable_cpuslocked() only takes the lockless fast path after all
sites are patched and key->enabled is set to 1.

[ ... ]

> +static int dax_pgmap_cache_grow_pgmaps(struct dax_pgmap_cache *cache)
> +{
> +	struct dev_pagemap **pgmaps;
> +	unsigned int new_cap;
> +	size_t bytes;
> +
> +	if (cache->nr_pgmaps < cache->cap_pgmaps)
> +		return 0;
> +	if (check_mul_overflow(cache->cap_pgmaps, 2U, &new_cap) ||
> +	    check_mul_overflow((size_t)new_cap, sizeof(*pgmaps), &bytes))
> +		return -ENOMEM;
> +
> +	if (cache->pgmaps =3D=3D cache->inline_pgmaps) {
> +		pgmaps =3D kvmalloc(bytes, GFP_KERNEL);
> +		if (!pgmaps)
> +			return -ENOMEM;
> +		memcpy(pgmaps, cache->inline_pgmaps,
> +		       cache->nr_pgmaps * sizeof(*pgmaps));
> +	} else {
> +		pgmaps =3D kvrealloc(cache->pgmaps, bytes, GFP_KERNEL);

[Severity: Medium]
Is GFP_KERNEL safe here and in the maple-tree insertions
(dax_pgmap_cache_spill_last(), dax_pgmap_cache_mt_fill_gaps(),
dax_pgmap_cache_add_live(), and dax_pgmap_cache_add_rejected_range()) during
inode eviction?

dax_break_layout_final_fsdev() runs from fuse_evict_inode(), which can be
entered during dcache/icache shrinking (such as drop_slab() ->
super_cache_scan() -> prune_dcache_sb() -> iput() -> evict() with
sb->s_umount held and without PF_MEMALLOC).  Using GFP_KERNEL allows
recursive filesystem reclaim and OOM-killer invocation while evicting inodes
to free memory.  Because dax_pgmap_cache already has an OOM fallback via
cache->overflow, GFP_NOFS | __GFP_NOWARN (or GFP_NOWAIT | __GFP_NOWARN)
avoids reclaim recursion.

[ ... ]

> +		if (!cache->mt_populated && !cache->last_valid &&
> +		    !cache->nr_pgmaps && pgmap->nr_range =3D=3D 1) {
> +			cache->pgmaps[cache->nr_pgmaps++] =3D pgmap;
> +			cache->last =3D (struct dax_pfn_range) {
> +				.start =3D start,
> +				.end =3D end,
> +				.val =3D pgmap,
> +			};
> +			cache->last_valid =3D true;
> +		} else {
> +			defer->live_pgmap =3D pgmap;

[Severity: Medium]
Does the pgmap->nr_range =3D=3D 1 restriction force every evicted inode on a
multi-range dynamic fsdev_dax device off the zero-allocation inline fast
path?

When a dynamic dev_dax device has nr_range > 1, even a single-page inode
sets defer->live_pgmap on its first entry, causing
dax_break_layout_final_fsdev() to drop xas_lock_irq(), allocate maple-tree
nodes to populate all pgmap ranges, reacquire xas_lock_irq(), and
immediately destroy the maple tree on exit.  Caching the matched [start,
end] range inline in cache->last and setting cache->has_partial_live =3D tr=
ue
when pgmap->nr_range > 1 would preserve the zero-allocation path for
single-range inodes.

[ ... ]

> @@ -1097,6 +2316,16 @@ static void *dax_insert_entry(struct xa_state *xas=
, struct vm_fault *vmf,
>  	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
>  		void *old;
> =20
> +		if (unlikely(!dax_is_zero_entry(new_entry) &&
> +			     !mapping_fsdev_dax(mapping) &&
> +			     dax_is_fsdev(iter->iomap.dax_dev)))
> +			mapping_set_fsdev_dax(mapping);
> +		if (unlikely(static_branch_unlikely(&dax_fsdev_rebound) &&
> +			     !dax_is_zero_entry(new_entry) &&
> +			     !mapping_fsdev_rebound(mapping) &&
> +			     dax_is_fsdev_rebound(iter->iomap.dax_dev)))
> +			mapping_set_fsdev_rebound(mapping);
> +
>  		dax_disassociate_entry(entry, mapping, false);
>  		dax_associate_entry(new_entry, mapping, vmf->vma,
>  					vmf->address, shared);

[Severity: Medium]
Can dax_insert_entry() and dax_fault_iter() race with a concurrent fsdev_dax
unbind after dax_iomap_direct_access() drops dax_read_lock()?

dax_iomap_direct_access() releases dax_read_unlock() before returning the
PFN to dax_fault_iter(), and fuse_dax_notify_failure() only sets
fb->dax_error without draining in-flight faults:

CPU0                              CPU1
dax_fault_iter()
  dax_iomap_direct_access()
    dax_read_lock()
    dax_direct_access() -> pfn
    dax_read_unlock()
                                  fsdev_dax unbind
                                    fsdev_kill() -> kill_dax()
                                    memunmap_pages() (frees vmemmap)
                                    fsdev_clear_dax_fsdev()
                                      set_dax_fsdev(..., false, false)
  dax_insert_entry()
    dax_is_fsdev_rebound() =3D=3D false
    dax_associate_entry()         <-- misses lock / freed vmemmap UAF
  dax_to_folio() / vmf_insert_*() <-- maps freed or rebound PFN

Once unbind clears DAXDEV_FSDEV_REBOUND and unmaps the vmemmap, the resuming
fault omits AS_FSDEV_DAX_REBOUND (breaking post-rebind spinlock
serialization) and dereferences freed vmemmap or maps physical PFNs that may
already have been rebound to another driver.  The synchronous completion
path in dax_insert_pfn_mkwrite() has the same unprotected pfn_folio(pfn)
dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224092216.7588=
-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
