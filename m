Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093341;
	b=U4uf3IJwjkdGoqPU08fnieOXlVx55qB3m1KOZHDu1J4zJghu8YgG2X+xyGB/JPWQxTu9
	 2yNiYN//4pdQEJ9Ou8hlqRdxaroUctC8O00WPCp8H/AaelyPvR09hN4JkOczyeNM4Ga9H
	 vDXtKjPWTvXGs5vLzS6zBm31iT2kqks8xqZosktlHuht5eO4SmzAz1v+sgTJcZ6YACSHt
	 x6hY3+/k++KHEMff3GOQ1iV7JPE4vhyPFSTwZLsLyqlRfwU+n2kmccRpQVw6lSqLYAbUT
	 PppwQ8RFQ8w+EUwu7YaIRf6SftEEmt215Zla2gQL0v3th7nhIEoivOaO0vDIlgCLG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dMSOgA2DGoiWukZREF/sE+U9GAjsDuJzEyKRFiAMtNw=;
	b=nT5ykA8TS3AZx7WzBvtUvdV+iPtv5wMEpRr3FzBrvGvWarHkWTnMHixLCftvLFGCc3xA
	 i4+wjykVFKjRW9KLTerEuRag5gtvXcT+FoPb7FZWctxalal9cYprKTSDl0asb7HI6Pibu
	 NS0cXqDC0NtAwrEnTmH8TiYk4rMuNivFWtdqDW2GHfgy7JlCcKz25QlRngZ3RRkob4oAU
	 58Mq8BEqyGB6FM5B912x8+sp0IdI/Va8njKG0g+zpKTzV581CPz9Up3AMEsmYqcjk4DB8
	 XtbXmw0I5V1SweC2H9TWiGah75DrgSj+aTBmI0Ho5fmyEsIqq+M3MWaZmnH5UEUUBWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOqHDqJD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7608606A31A;
	Thu, 24 Dec 2026 06:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOqHDqJD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 331B21F000DA;
	Thu, 24 Dec 2026 06:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798093341;
	bh=dMSOgA2DGoiWukZREF/sE+U9GAjsDuJzEyKRFiAMtNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hOqHDqJDjV5Dcz3cMQc0U8VjEf5MQF+UYkexphLirw504zawOZywLg4b6b6dexKB2
	 yhLzFk9Z9ZkbAZrvQJiHLBE8Z0/ctOhJRHMqNz71jGn+DPT3hjJirfHJKXhzIvkn0i
	 Xr6wpTSlx6uXxrkNitc37EgRHMfb7n40xsusUSR4qNYMg9A+kkDOBFSv/KE/xNHP/c
	 S1iG+JM95zD5p/n0of1A+yBcRBtSI6GPsPNKLUdreCz71MN7M6zPT5fsREIHMMerQp
	 NafDs+ctkQHMBS7wQFF5sI6uJShSoiyjMEGMQ3QnrVEz2xcGI+3EmgVAkTe8Qx3Eiy
	 ij3LELUVCx55A==
Message-ID: <sashiko-outbox-286931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] fuse: avoid touching torn-down DAX pages on inode
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261224060536.83920-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224060536.83920-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 06:22:20 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] fuse: undefined FUSE_IS_EXTMAP_DAX() in fuse_evict_inode()
  breaks build
- [Medium] fs/dax: lockdep_assert_irqs_disabled() under xas_lock_irq()
  breaks PREEMPT_RT
- [Medium] fs/dax: global dax_fsdev_active adds PMD spinlock contention
  to all FS-DAX
- [Medium] dax: uncached rebound/dead pgmaps cause per-entry xas_pause()
  eviction storm
- [Medium] dax: O(M * R) scan in dax_pgmap_cache_find() and OOM grow
  thrashing
--

commit 5f4a222680a181302ea8d3149efe57dfbc4b3ea4
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: avoid touching torn-down DAX pages on inode eviction

This commit adds dax_break_layout_final_fsdev() for FUSE extent-map DAX
inodes so eviction acquires a live dev_pagemap reference and checks
PGMAP_FSDEV_DAX before touching folios, avoiding faults on torn-down
vmemmap.  It also drops the unbind folio-state reset in fsdev_dax and
serializes fsdev folio state updates with striped PMD-hashed spinlocks
gated by a static key.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..eb2fde6e87f28 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -478,11 +525,18 @@ static void dax_associate_entry(void *entry, struct=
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
> +	if (static_branch_unlikely(&dax_fsdev_active)) {
> +		lockdep_assert_irqs_disabled();
> +		lock =3D dax_folio_lock_for_pfn(dax_to_pfn(entry));
> +		spin_lock(lock);
> +	}

[Severity: Medium]
Will lockdep_assert_irqs_disabled() fire a WARN_ON_ONCE on
CONFIG_PREEMPT_RT kernels?

All callers of dax_associate_entry(), dax_disassociate_entry(), and
dax_evict_fsdev_entry() only hold xas_lock_irq(), which on PREEMPT_RT
acquires a sleeping rt_spin_lock() without disabling hardware IRQs.
With CONFIG_LOCKDEP enabled, every DAX entry association, disassociation,
or fsdev eviction will trigger a lockdep warning.  Asserting
lockdep_assert_held(&mapping->i_pages.xa_lock) checks the caller lock
contract without breaking PREEMPT_RT.

[ ... ]

> @@ -499,18 +553,31 @@ static void dax_associate_entry(void *entry, struct=
 address_space *mapping,
>  		folio->mapping =3D mapping;
>  		folio->index =3D index;
>  	}
> +
> +	if (lock)
> +		spin_unlock(lock);
>  }
> =20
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
> +	if (static_branch_unlikely(&dax_fsdev_active)) {
> +		lockdep_assert_irqs_disabled();
> +		lock =3D dax_folio_lock_for_pfn(dax_to_pfn(entry));
> +		spin_lock(lock);
> +	}

[Severity: Medium]
Can binding a single fsdev_dax device add global PMD-granularity spinlock
contention to every other FS-DAX filesystem on the host?

Because dax_fsdev_active is a single global static key, probing one
fsdev_dax device forces dax_associate_entry() and
dax_disassociate_entry() to acquire dax_folio_state_locks[] on every
XFS, ext4, EROFS, and virtiofs page fault, truncation, and eviction, even
though dax_evict_fsdev_entry() ignores pagemaps without PGMAP_FSDEV_DAX.

Hashing pfn >> PMD_ORDER into 256 global buckets collapses all 512 4KB
pages of a 2MB region onto one spinlock and collides unrelated inodes and
NUMA nodes under xas_lock_irq(), degrading scalability under parallel 4KB
fault or eviction workloads.

[ ... ]

> +static void dax_pgmap_cache_add(struct dax_pgmap_cache *cache,
> +				struct dev_pagemap *pgmap)
> +{
> +	if (cache->overflow && !dax_pgmap_cache_grow(cache)) {
> +		cache->entries[cache->nr++] =3D cache->overflow;
> +		cache->overflow =3D NULL;
> +	}
> +	if (!dax_pgmap_cache_grow(cache)) {
> +		cache->entries[cache->nr++] =3D pgmap;
> +		return;
> +	}
> +
> +	/*
> +	 * Under OOM with >DAX_PGMAP_CACHE_INLINE distinct fsdev_dax devices,
> +	 * keep @pgmap in the single overflow slot so the current entry (and
> +	 * any busy wait on it) still retains its pagemap reference cleanly.
> +	 */
> +	if (cache->overflow)
> +		put_dev_pagemap(cache->overflow);
> +	cache->overflow =3D pgmap;
> +}
> +
> +static struct dev_pagemap *
> +dax_pgmap_cache_find(struct dax_pgmap_cache *cache, unsigned long pfn)
> +{
> +	unsigned int i;
> +
> +	if (cache->overflow && pgmap_pfn_valid(cache->overflow, pfn))
> +		return cache->overflow;
> +	for (i =3D 0; i < cache->nr; i++) {
> +		if (pgmap_pfn_valid(cache->entries[i], pfn))
> +			return cache->entries[i];
> +	}
> +	return NULL;
> +}

[Severity: Medium]
Can dax_pgmap_cache_find() scale poorly under xas_lock_irq() for inodes
spanning multiple DAX devices or multi-range pagemaps?

Every DAX entry linearly scans cache->entries[] from index 0 with no
last-hit shortcut, and pgmap_pfn_valid() loops over pgmap->nr_range on
each entry.  For a multi-device or multi-range extent map, this turns
eviction into O(N * M * R) work with IRQs disabled for up to
XA_CHECK_SCHED entries at a time.

In addition, when dax_pgmap_cache_add() runs under OOM with
cache->overflow already set, it calls dax_pgmap_cache_grow() (GFP_KERNEL)
twice back-to-back on every stripe switch beyond slot 4 even though the
first failure leaves cache->nr =3D=3D cache->cap.

[ ... ]

> +	pgmap =3D dax_pgmap_cache_find(cache, pfn);
> +	if (!pgmap) {
> +		pgmap =3D get_dev_pagemap(pfn);
> +		if (!pgmap)
> +			return DAX_FSDEV_EVICT_DONE;
> +		/*
> +		 * Acquire PGMAP_FSDEV_DAX published with smp_store_release()
> +		 * in fsdev_dax_probe() after memremap_pages() and probe-time
> +		 * folio reset have initialized all ranges and struct pages.
> +		 * Defer put_dev_pagemap() until after xas_unlock_irq().
> +		 */
> +		if (!(smp_load_acquire(&pgmap->flags) & PGMAP_FSDEV_DAX) ||
> +		    READ_ONCE(pgmap->type) !=3D MEMORY_DEVICE_FS_DAX ||
> +		    !pgmap_pfn_valid(pgmap, pfn)) {
> +			*put_pgmap =3D pgmap;
> +			return DAX_FSDEV_EVICT_DONE;
> +		}

[ ... ]

> +			scanned++;
> +			if (put_pgmap || !(scanned % XA_CHECK_SCHED)) {
> +				xas_pause(&xas);
> +				xas_unlock_irq(&xas);
> +				if (put_pgmap) {
> +					put_dev_pagemap(put_pgmap);
> +					put_pgmap =3D NULL;
> +				}
> +				if (!(scanned % XA_CHECK_SCHED))
> +					cond_resched();
> +				xas_lock_irq(&xas);
> +			}

[Severity: Medium]
Does leaving rejected or torn-down pagemaps uncached cause an eviction
storm when an fsdev_dax device is unbound or rebound?

When a device is rebound to another driver (such as device_dax), every
DAX entry misses dax_pgmap_cache_find(), calls get_dev_pagemap(), fails
the PGMAP_FSDEV_DAX check, and sets put_pgmap.  That triggers
xas_pause() (resetting xas->xa_node to XAS_RESTART), xas_unlock_irq(),
put_dev_pagemap(), and xas_lock_irq() on every single entry instead of
once per XA_CHECK_SCHED entries.

This turns O(N) sequential leaf iteration into O(N log N) XArray root
re-walks with per-entry lock and refcount cycles.  Torn-down devices
returning NULL from get_dev_pagemap() similarly repeat the full cache
scan and global pgmap_array lookup on every entry.

> diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
> index af6d9e0af190b..ac29f9e72091f 100644
> --- a/fs/fuse/inode.c
> +++ b/fs/fuse/inode.c
> @@ -145,7 +145,9 @@ static void fuse_evict_inode(struct inode *inode)
>  	/* Will write inode on close/munmap and in all other dirtiers */
>  	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
> =20
> -	if (IS_DAX(inode))
> +	if (FUSE_IS_EXTMAP_DAX(inode))
> +		dax_break_layout_final_fsdev(inode);
> +	else if (IS_DAX(inode))
>  		dax_break_layout_final(inode);

[Severity: High]
Where is FUSE_IS_EXTMAP_DAX() defined?

This patch does not define FUSE_IS_EXTMAP_DAX() in fs/fuse/fuse_i.h or
elsewhere, so builds with CONFIG_FUSE_FS enabled fail to compile.
Other FUSE call sites distinguish extent-map DAX from virtiofs DAX with
IS_DAX(inode) && !FUSE_IS_VDAX(inode).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224060536.8392=
0-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
