Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103032;
	b=dIKn3xuvoxRawUmPAprui7gFgIMXiifEETZ7Gxd1qMH1DnENVBxUXN47KLT8YIDIor/f
	 7Wq8lJURCLc2Z0BnO+7BBdwRPgcTLzjGN9/kD7+Kv1EDlbwHcsCHYvR1+Ekyrz/kEuz90
	 Gn9xM8zKHFSNRqXry2rk9L+B+RVFZowT7KRAhag8vQVSSerZ+rr7RRlTux30jZ9kobmqR
	 LoFzoC1DrDTBWKi0ljXa71fvUERbBdZ4Ifn9J4RE+GN4TgX1ITHcWdrPNgefNBcCgUOn0
	 wnw1PGm/2zocELh/3wZesOOGfd08kLCRG6niEH7BhF1+7eiSK8ntyxJuWE2q2A2GUcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SLqppeYcVpicG8GDI4tvqRhyfTsD9Cdi/xzNV7rK8vQ=;
	b=YF280gO3ANr72XwWw7OjOmJAENkmPmzEJJ46eG4BNmqnK3olpgU7KpcmdcNXh7XefeyL
	 6KVU/UMgYbwjdezBGGMAn8ajMYceidNd+WoHdySZU+P8L437OTSP/gOLKm/rY1aB9he9E
	 urB874RolPSbbeZkonDVBmzzfJHspej8ZigqgHMQDHre/261/KvE6ulxXuvA3FdAO8bvl
	 K6SG+asp5N8gaT/4slECLJcVSDujCo8eRuBdb+x8NxPljaGnQ61Ebd/Zz+6BujY/n+s1F
	 V8qw5YmYDY9xE9wI9rvExxQQxdRWYofHodqE9dTwQsX/qcmOoUWQdkCovwP2e1unD9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbYtNGiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBC8606A33A;
	Thu, 24 Dec 2026 09:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbYtNGiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC2C81F008B5;
	Thu, 24 Dec 2026 09:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798103031;
	bh=SLqppeYcVpicG8GDI4tvqRhyfTsD9Cdi/xzNV7rK8vQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DbYtNGiHYre06iqngHnHEpmKax5jG+IM+2tBEusp0/4ah7v/Rh1/o5NzVGuuWW/XW
	 gz5Hv6VuFmqWkEpw1OdYm7ZtH3QtURvYMDasboMEiLiLs+NDUpKz42dcwez0ZR9+35
	 rnHaRDRawVKdfMynfWzN29bpKVPPKGd2xRGCRP2jDYQ6emYZ8kN13LGe0Bsb2iabL+
	 d8wcrEflCraB4XZwind4xp6KC1SeAALd1k+2L+hlrGFV3P2T9yMCOVWXHjygylNd0a
	 Ar+9WR8QHot8r9jkcoR3LB5UXvKc+o9d3DIi8bqgBQnZjvNuvkwEolJFki/qOxpHFl
	 TVaIGyxZ9JyGg==
Message-ID: <sashiko-outbox-287098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9] fuse: avoid touching torn-down DAX pages on inode
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261224084117.94220-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224084117.94220-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 09:03:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dax: permanent fsdev unbind latch causes mutex, timer, and
  lock churn
- [Medium] fs/dax: defeated dead-range coalescing and lock churn on
  striped fsdev files
--

commit d3a5d58d18589fca1c2b95feda2ce11c2c80a8da
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: avoid touching torn-down DAX pages on inode eviction

This commit adds a teardown path for AS_FSDEV_DAX mappings in
dax_break_layout_final() that validates and pins each entry's dev_pagemap
via get_dev_pagemap_dying() before inspecting folios, caching live and
rejected PFN ranges in a per-eviction maple tree.  It also removes the
unbind-time folio reset sweep from drivers/dax/fsdev.c and adds striped
spinlock serialization gated by a static key and RCU-synchronized flag for
post-unbind evictions.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..1daee17309532 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -377,6 +388,97 @@ static void dax_folio_make_shared(struct folio *foli=
o)

[ ... ]

> +void dax_fsdev_note_unbind(void)
> +{
> +	if (!static_branch_unlikely(&dax_fsdev_unbound))
> +		static_branch_enable(&dax_fsdev_unbound);
> +}
> +EXPORT_SYMBOL_GPL(dax_fsdev_note_unbind);
> +
> +/*
> + * Enable PMD-bucket spinlock serialization for AS_FSDEV_DAX faults and
> + * disassociations before a post-unbind fsdev eviction inspects live fol=
ios.
> + * Keep dax_fsdev_evicting.active enabled for a short idle window after =
the
> + * last active eviction exits so bulk sequential evictions (umount/unlin=
k/
> + * reclaim) amortize synchronize_rcu() to a single grace period, while s=
till
> + * returning normal faults to lock-free execution once eviction settles.
> + */
> +static void dax_fsdev_evict_enter(void)
> +{
> +	mutex_lock(&dax_fsdev_evict_mutex);
> +	dax_fsdev_evict_users++;
> +	if (!dax_fsdev_evicting.active) {
> +		WRITE_ONCE(dax_fsdev_evicting.active, true);
> +		synchronize_rcu();
> +	}
> +	mutex_unlock(&dax_fsdev_evict_mutex);
> +}
> +
> +static void dax_fsdev_evict_exit(void)
> +{
> +	mutex_lock(&dax_fsdev_evict_mutex);
> +	if (--dax_fsdev_evict_users =3D=3D 0)
> +		mod_delayed_work(system_dfl_wq, &dax_fsdev_evict_idle_work,
> +				 msecs_to_jiffies(DAX_FSDEV_EVICT_IDLE_MS));
> +	mutex_unlock(&dax_fsdev_evict_mutex);
> +}

[Severity: Medium]
Can the permanent dax_fsdev_unbound latch and unconditional
mod_delayed_work() cause mutex, timer, and lock churn after any single
fsdev_dax unbind?

Once fsdev_clear_pgmap_state() enables dax_fsdev_unbound, it stays enabled
until reboot.  During sequential eviction of N non-empty AS_FSDEV_DAX inodes
(such as umount or unlink), dax_fsdev_evict_users cycles 0 -> 1 -> 0 per
inode, taking the global dax_fsdev_evict_mutex twice per inode.

Each 1 -> 0 transition in dax_fsdev_evict_exit() calls mod_delayed_work(),
which cancels and re-arms the timer even when already pending, producing
O(N) timer churn instead of amortizing bulk evictions.  Queueing the work
only when not already pending avoids the per-inode timer churn.

Intermittent evictions spaced over 100 ms apart also hold
dax_fsdev_evict_mutex across synchronize_rcu(), stalling concurrent
evictions, while evictions every 100 ms keep dax_fsdev_evicting.active set
and force hot faults on unrelated fsdev_dax devices through the spinlock.

[ ... ]

> @@ -995,6 +1134,923 @@ int dax_break_layout(struct inode *inode, loff_t s=
tart, loff_t end,

[ ... ]

> +	/*
> +	 * Fast coalescing path: if [start, end] is completely empty in @mt
> +	 * and touches @cache->last (already stored as DAX_PGMAP_REJECTED in
> +	 * @mt), extend that slot in place so sequential scans across large
> +	 * dead devices occupy a single maple tree slot without ever
> +	 * overwriting a live dev_pagemap.
> +	 */
> +	if (cache->mt_populated && cache->last_valid &&
> +	    cache->last.val =3D=3D DAX_PGMAP_REJECTED &&
> +	    dax_pfn_ranges_touch(cache->last.start, cache->last.end,
> +				 start, end)) {
> +		MA_STATE(mas, &cache->mt, start, start);
> +		void *existing;
> +
> +		rcu_read_lock();
> +		existing =3D mas_walk(&mas);
> +		rcu_read_unlock();
> +
> +		if (!existing && mas.last >=3D end) {
> +			unsigned long m_start =3D min(cache->last.start, start);
> +			unsigned long m_end =3D max(cache->last.end, end);
> +
> +			if (!mtree_store_range(&cache->mt, m_start, m_end,
> +					       DAX_PGMAP_REJECTED,
> +					       GFP_KERNEL)) {
> +				cache->last.start =3D m_start;
> +				cache->last.end =3D m_end;
> +				return;
> +			}
> +		}
> +	}

[Severity: Medium]
Does checking only cache->last here defeat dead-range coalescing on striped
multi-device FUSE extent-map files?

FUSE extent maps support cyclic striping across multiple DAX devices in
fuse_find_extent().  When evicting a file striped across a live device and
a dead device after cache->mt_populated is set, each lookup for the live
device in dax_pgmap_cache_lookup() overwrites cache->last.

On the next 2 MiB dead subsection, the cache->last check misses and falls
through to mtree_insert_range(), which inserts a new slot without merging
adjacent equal values.  A large striped file therefore allocates
O(file_size / 2 MiB) maple-tree slots instead of one slot per dead device.

In addition, because dax_pgmap_cache_try_inline_rejected() always returns
false once cache->mt_populated is true, every 2 MiB dead subsection sets
defer->has_dead and drops and re-acquires xas_lock_irq in
dax_break_layout_final_fsdev() instead of batching across XA_CHECK_SCHED.

Looking up adjacent DAX_PGMAP_REJECTED entries in cache->mt before inserting
would keep dead ranges coalesced across interleaved device lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224084117.9422=
0-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
