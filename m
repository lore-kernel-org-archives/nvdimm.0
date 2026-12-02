Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236861;
	b=iUgWvrkWQ7sUrnWVyOQNYgusJdqdvq5UzRmGy3fGETeX0N9MbTExF4U9x72YsY8CIHXk
	 PV0IRTQmSgcDGfr3/p1H1WNHel4I+PWjONXQ+d+etWlexErAAn8/wc/TH7pWJIK2qCSvS
	 UQUX+B1YeG1E6p6reHP5DL4KnvW8oAecJibXojPhEOmMiiAjGp/lzVwuaGM7NYWlzJbNi
	 XA/rSHD1MJp+mpxBCQ5W/5DDns51lGrTD+cCAavqihFD7n02+IPwPJbd22VjfBgq3qW7p
	 MxsRoPwO+l+w0CAH3CycvX/O6qY4C/mNxJyUeRNo6JR++BjWmSQ6J7munSNZyZnQPTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236861;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Bm1uwSmplDgkQCHew1RUwnq2Rd4+a5K/ZDwPrPx/EVg=;
	b=YozlmvsDNuvpfDuwrmwEaMEMRm0yNGyUv8twZDagMEx0miClXVYncvq0nEorCvG51uvY
	 A1pNiOtcxXUS4JlpeM7AkyjLXbjCag1wi0uz+r3LBZ6a7CJxmtUjhYnOmeXFXQiiGSJgW
	 hO6yUeDawEKrDd2AxX/ambQrA2KvwPYZC9oAVKDiz2pMRJlqJEGum073xi4zK9gBglQuf
	 p8qB4x0bozsyDeWEvE42IlQqKLp/hm/8yMFfhs6tN1rDh9wPfFKyF1IuJGQFJmVa/eBkl
	 xVAoRduI03KImG1eEyhSFl+M/xpSqOgF0yUSaZT6QXbUETAi86PnMwsu27RsatiEwRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltJv6j5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0ECE606A6B2;
	Wed,  2 Dec 2026 18:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltJv6j5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58F151F00931;
	Wed,  2 Dec 2026 18:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796236861;
	bh=Bm1uwSmplDgkQCHew1RUwnq2Rd4+a5K/ZDwPrPx/EVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ltJv6j5mJsFmTG5CxD0fXRgOw5njRkHhun41XScvT6qk06MShWDwOhosqE+qMYTLV
	 LzOi2/aMhU+wqbPyCib5TahCkebmhQWrFDj2Qy/L2wsFx0vNgOujwWsDRWAS4m73Cp
	 BIAW7EwYFt47jWsIqzrIIvdWMDB1W8d/Y3J0JUtjHczvO2RWiw5Sb5EkWBYdChtVzt
	 LjXfHiFP9YTMCo/0yvywF61GAmehipU6b5FKJLYgkZyIN8Ue74/umfFEDpE9pwlIrO
	 YMp5tFw1FndOWYnfIUmlABubhemNSyVX3tjGeHZcT3TqYfv9yDDXk8tDS4KbqivYs7
	 Whnse9guYlbag==
Message-ID: <sashiko-outbox-246441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrea Righi" <arighi@nvidia.com>
Cc: bpf@vger.kernel.org, sched-ext@lists.linux.dev, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261202182648.2239421-4-arighi@nvidia.com>
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 18:41:00 +0000
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: pending bpf_arena_free_pages() frees reallocated pages
  after unmap
- [Medium] bpf: redundant TLB flushes and VMA zapping in
  bpf_arena_unmap_ext_pages()
--

commit c1c5f31a6539d777582fe2bfea7ec8bf0b090c7d
Author: Andrea Righi <arighi@nvidia.com>

bpf: Let kernel code import pages into an arena

This commit adds bpf_arena_map_ext_pages() and bpf_arena_unmap_ext_pages()
so kernel code can map external pages into a BPF arena and synchronously
revoke them.

> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> index 3721001fa1a16..32105f59cf0dd 100644
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c
[ ... ]
> @@ -1603,6 +1609,92 @@ static void arena_free_irq(struct irq_work *iw)
[ ... ]
> +int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv)
> +{
> +	struct bpf_arena *arena =3D container_of(map, struct bpf_arena, map);
> +	struct mem_cgroup *new_memcg, *old_memcg;
> +	struct arena_import *imp;
> +	long pgoff, page_cnt =3D 0;
> +	unsigned long flags;
> +
> +	if (map->map_type !=3D BPF_MAP_TYPE_ARENA || (addr & ~PAGE_MASK))
> +		return -EINVAL;
> +	/* Pages were mapped: the user range is set */
> +	if (!READ_ONCE(arena->user_vm_start))
> +		return -ENOENT;
> +	pgoff =3D compute_pgoff(arena, addr);
> +
> +	/* A concurrent free releases the pages before this finds them gone */
> +	guard(mutex)(&arena->zap_mutex);
> +
> +	/* No other rqspinlock is held, so this one can only time out */
> +	while (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
> +		cond_resched();
> +	imp =3D arena_find_import(arena, pgoff);
> +	if (imp && IMPORT_START(imp) =3D=3D pgoff && imp->priv =3D=3D priv)
> +		page_cnt =3D imp->page_cnt;
> +	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
> +	if (!page_cnt)
> +		return -ENOENT;

[Severity: Medium]
Can a pending bpf_arena_free_pages() on the same import end up freeing
unrelated pages that were reallocated at addr after
bpf_arena_unmap_ext_pages() returns?

When a non-sleepable BPF program calls bpf_arena_free_pages() (or when
arena_free_range() hits spinlock contention), arena_free_pages() queues an
arena_free_span by raw uaddr onto arena->free_spans and schedules
arena->free_irq and arena->free_work.  A sleepable bpf_arena_free_pages()
can also block on arena->zap_mutex behind bpf_arena_unmap_ext_pages().

Because bpf_arena_unmap_ext_pages() does not flush pending free work and
returns the pgoff range to arena->rt, a subsequent allocation can reuse
that virtual address range before the pending free runs:

CPU0                                  CPU1 (kworker)
bpf_arena_free_pages(addr)
  arena_free_pages(..., false)
    llist_add(..., &arena->free_spans)
    irq_work_queue(&arena->free_irq)

bpf_arena_unmap_ext_pages(addr)
  mutex_lock(&arena->zap_mutex)
  __arena_free_range(addr)
    arena_import_it_remove(imp)
    ...
    range_tree_set(&arena->rt, ...)
    arena_release_import(imp)
  mutex_unlock(&arena->zap_mutex)

bpf_arena_alloc_pages()
  range_tree_find(&arena->rt, ...)
  /* reallocates addr */
                                      arena_free_worker()
                                        arena_free_range(addr)
                                          /* unmaps and frees new pages */

> +
> +	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
> +	while (__arena_free_range(arena, (u32)addr, page_cnt))
> +		cond_resched();

[Severity: Medium]
Does calling __arena_free_range() here do redundant page-table walks,
duplicate TLB shootdowns, and unnecessary user VMA zapping after imp has
already been found?

Under arena->spinlock with IRQs disabled, __arena_free_range() searches
arena->imports again, calls arena_unmap_import() to clear the kernel PTEs,
and then walks the same [kaddr, kaddr + (page_cnt << PAGE_SHIFT)) range a
second time in apply_to_existing_page_range().  After dropping the lock, it
calls flush_tlb_kernel_range() on that range and immediately flushes the
same range a second time via arena_flush_import():

kernel/bpf/arena.c:__arena_free_range() {
    ...
	flush_tlb_kernel_range(kaddr, kaddr + (page_cnt * PAGE_SIZE));
	list_for_each_entry(imp, &imports, head)
		arena_flush_import(arena, imp);

	if (page_cnt > 1)
		/* bulk zap if multiple pages being freed */
		zap_pages(arena, full_uaddr, page_cnt);
    ...
}

When page_cnt > 1, it also calls zap_pages() across all user VMAs in
arena->vma_list even though imported pages are never mapped into user VMAs
(arena_vm_fault() rejects them).  Unmapping imp directly under
arena->spinlock and then flushing, returning the range to arena->rt, and
calling arena_release_import() would avoid the extra walks and TLB
shootdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202182648.2239=
421-1-arighi@nvidia.com?part=3D3
