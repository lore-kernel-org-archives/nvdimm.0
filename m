Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080575;
	b=4B6o3jJNSnLDSczqGPHFvfBvB4TOH8gr2ixnqKOorJToim1dTkSO6mFxW92AFjk19QRc
	 0r6KMYX3pM/lbrpH5G3hsON4TRxcqfqCM75Wb0/G1VHmAxYCp7zS5Wz6MRVWSECdLoR2B
	 Unl5QoprgWeiOO1VDcfT303Y4Dh/P7xQftoQz/Hdk1bU9ZZiwMx0lPxao43yY/kHxfU53
	 +jed0aTJE6I+vbx5OSz/01JouV6NajQ3+hl/BGc8HKkWdeSCtUxWYkI1VfJ7sMns9d3Up
	 SuNni82wQV2tOLDzxUQKFZIPu7BSQRHGuy5gy+kPPpWO9uDhoJwixW/12bXCy9G8x2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080575;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h1S4GOi/LqzGNsrNOJzr6q9EE596WgDFnM+2AjCErFs=;
	b=3V0ELL4Qpcu1IL1Ql0bbTklWBB7himWw1zlrhDXzU32EgW3XRWRGjvMUkyhX7Ut8jI8s
	 Ae0iOg1XaDPeMMrAO3iW8WNT7vqZDTY/MVDA1Wn3Ut4BtpM2nyxZdQrKjcob8M6E+4Yky
	 xd62BTxFTyTfWNrkc9R3b29Lmy9yLZlCNn5KiaQu21vqw2obIZeBfWwD1tafuDUMP46gl
	 hKE6+y/wfIBEM5+q2b8pEGRcr4yNUKPRLJJdBxeHCBcam7GRwheB7SAZvjaox1cyqzVht
	 D1bOJYqQCNtwQJ7K0Hdm/vQXb9BGgAr4kdmMFfwgCl5UgjXSwhJDVjBzfMVofHEoM5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTGJbIB3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB954606A333;
	Thu, 24 Dec 2026 02:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTGJbIB3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA7A1F000D9;
	Thu, 24 Dec 2026 02:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080574;
	bh=h1S4GOi/LqzGNsrNOJzr6q9EE596WgDFnM+2AjCErFs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JTGJbIB32SduicnO2fwRnYc/mlbzd1CduTy/WbcWswJj+xTKR85Brg2A80tWg/nZY
	 6BGsxYNKgbl0h85fOiQw549TvCLl86r8ZSFvfUjpZTmj7dR/gsmajp2woKEJq1gn0p
	 N0x6LwTDqp5FJa6IsM3NHYmWm9cSPPlddNAW/HWZ9U3e/LvdbaHTuPE7mLjs0984tY
	 HEKvCMzQjBLOR3Bhc2MReTXfzemr8WBppJADisw2QIofZl5Ehg+FuP4BrSWpERLae4
	 8KbY1tA64LrtQEsjBuhxRtYFzZo9I2LfUOGzpCYiqa4b8bMlHo8XvRZUjXYiMbJgCE
	 p62nX/p5qYUsg==
Message-ID: <sashiko-outbox-286782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] fuse: avoid touching torn-down DAX pages on inode
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261224023352.97985-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224023352.97985-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 02:49:34 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] fs/dax: dax_break_layout_final() collides with rebound DAX
  devices
- [Medium] fs/dax: dax_break_layout_final() races with
  fsdev_clear_folio_state()
- [Medium] fs/dax: dax_break_layout_final() leaves dangling
  folio->mapping on dying pgmap
- [Medium] fs/dax: per-entry get_dev_pagemap() lookups in
  dax_break_layout_final()
- [Low] fs/dax: unsynchronized percpu_ref_is_dying() in
  dax_page_idle_or_dying()
- [Low] fs/dax: HZ/10 polling in dax_break_layout_final() adds wakeups
  and stall
--

commit 1892a80661252798e791a89840bcef68741c4f65
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

fuse: avoid touching torn-down DAX pages on inode eviction

This commit rewrites dax_break_layout_final() to take a live dev_pagemap
reference before inspecting or disassociating each DAX entry, skipping page
dereferences when the pagemap is gone or dying, and annotates concurrent
FUSE dax_error accesses with READ_ONCE() and WRITE_ONCE().

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..41b02844ddc52 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -953,11 +954,10 @@ static int wait_page_idle(struct page *page,
>  				TASK_INTERRUPTIBLE, 0, 0, cb(inode));
>  }
> =20
> -static void wait_page_idle_uninterruptible(struct page *page,
> -					struct inode *inode)
> +static bool dax_page_idle_or_dying(struct page *page,
> +				   struct dev_pagemap *pgmap)
>  {
> -	___wait_var_event(page, dax_page_is_idle(page),
> -			TASK_UNINTERRUPTIBLE, 0, 0, schedule());
> +	return dax_page_is_idle(page) || percpu_ref_is_dying(&pgmap->ref);
>  }

[Severity: Low]
Can percpu_ref_is_dying() here race with memunmap_pages()?

percpu_ref_is_dying() performs an unmarked load of ref->percpu_count_ptr
and expects callers to synchronize against state changes, while
memunmap_pages() -> percpu_ref_kill() updates ref->percpu_count_ptr with
plain writes.  Calling it locklessly violates that contract and introduces
a KCSAN data race.

[ ... ]

> @@ -995,24 +995,101 @@ int dax_break_layout(struct inode *inode, loff_t s=
tart, loff_t end,
>  }
>  EXPORT_SYMBOL_GPL(dax_break_layout);
> =20

[ ... ]

> +			if (!dax_is_zero_entry(entry) &&
> +			    !dax_is_empty_entry(entry)) {
> +				pgmap =3D get_dev_pagemap(dax_to_pfn(entry));
> +				if (pgmap) {
> +					folio =3D dax_to_folio(entry);
> +					if (folio_ref_count(folio) -
> +					    folio_mapcount(folio)) {
> +						busy_page =3D &folio->page;
> +						busy_pgmap =3D pgmap;
> +						busy_index =3D xas.xa_index;
> +						put_unlocked_entry(&xas, entry,
> +								   WAKE_NEXT);
> +						break;
> +					}
> +					dax_disassociate_entry(entry, mapping,
> +							       true);
> +				}
> +				/*
> +				 * If the pagemap is gone or dying, its pages may
> +				 * already be unmapped: drop the stale entry without
> +				 * dereferencing the page.
> +				 */
> +			}

[Severity: High]
What happens if the unbound DAX device is rebound before the stale inode is
evicted?

get_dev_pagemap() looks up the raw physical PFN in the global pgmap_array
without checking pgmap->type, device ownership, vmemmap readiness, or
folio->mapping =3D=3D mapping.

If the range is rebound to device_dax (MEMORY_DEVICE_GENERIC),
memmap_init_zone_device_folio() and free_zone_device_folio() keep every
folio at a baseline refcount of 1.  folio_ref_count(folio) -
folio_mapcount(folio) is then non-zero and dax_page_is_idle() is never
true, so dax_break_layout_final() loops forever in uninterruptible sleep
and hangs inode eviction and unmount.

If the range is rebound to a new fsdev_dax instance, dax_disassociate_entry=
()
runs dax_folio_put() on another owner's live folio, resetting its mapping,
share count, or compound PMD order.

During a concurrent rebind, pagemap_range() also publishes pgmap into
pgmap_array with a live pgmap->ref before arch_add_memory() maps the
vmemmap and memmap_init_zone_device() initializes struct page, so
dax_to_folio() can fault on unmapped or uninitialized vmemmap.

[Severity: Medium]
Can dax_disassociate_entry() race with fsdev_clear_folio_state() during
fsdev_dax unbind?

In fsdev_dax_probe(), devm_add_action_or_reset() registers
fsdev_clear_folio_state_action() after devm_memremap_pages().  On unbind,
LIFO devres teardown runs fsdev_clear_folio_state() while pgmap->ref is
still live, so get_dev_pagemap() continues to succeed:

CPU0                              CPU1
fuse_evict_inode()                fsdev_clear_folio_state_action()
  dax_break_layout_final()          fsdev_clear_folio_state()
    get_dev_pagemap() /* live */      dax_folio_reset_order(folio)
    dax_disassociate_entry()
      dax_folio_put(folio)
        if (dax_folio_is_shared())
                                        folio->share =3D 0;
        --folio->share;  <-- underflows to ULONG_MAX
                                  devm_memremap_pages_release()
                                    memunmap_pages()
                                      percpu_ref_kill(&pgmap->ref)

Without a shared lock between the two paths, concurrent
dax_folio_reset_order() calls can also strip PageHead and compound_head
out from under folio_mapcount() or a live busy_page pin.

[Severity: Medium]
Does skipping dax_disassociate_entry() when get_dev_pagemap() returns NULL
leave a dangling folio->mapping?

When memunmap_pages() calls percpu_ref_kill(&pgmap->ref), get_dev_pagemap()
immediately returns NULL, even while another holder keeps pgmap->ref and
the vmemmap alive:

CPU0                   CPU1                    CPU2
                       memory_failure()
                         get_dev_pagemap()
memunmap_pages()
  percpu_ref_kill()
  wait_for_completion()
                                               evict_inode()
                                                 dax_break_layout_final()
                                                   get_dev_pagemap() =3D=3D=
 NULL
                                                   /* skips disassociate */
                                                 destroy_inode() /* RCU */
                       mf_generic_kill_procs()
                         dax_lock_folio()
                           mapping =3D folio->mapping
                           xas_lock_irq()  <-- use-after-free

Because free_zone_device_folio() does not clear folio->mapping for
MEMORY_DEVICE_FS_DAX, folio->mapping still points into the freed inode.
Once an RCU grace period passes before memory_failure() enters
dax_lock_folio(), it dereferences mapping->host and locks freed memory.

> +
> +			xas_store(&xas, NULL);
> +			mapping->nrpages -=3D 1UL << order;
> +			put_unlocked_entry(&xas, entry, WAKE_ALL);
> +			if (pgmap)
> +				put_dev_pagemap(pgmap);
> +
> +			if (++scanned % XA_CHECK_SCHED)
> +				continue;

[Severity: Medium]
Is calling get_dev_pagemap() and put_dev_pagemap() on every entry too
expensive for large DAX files?

This loop runs on every evicted DAX inode across XFS, ext4, erofs, and
FUSE, doing an out-of-line pgmap_array XArray walk and percpu_ref get/put
for every non-zero, non-empty entry while holding xas_lock_irq() for up to
XA_CHECK_SCHED (4096) entries at a time.  For 4KB-mapped files, this
increases eviction time and IRQ-off latency.

Caching the current dev_pagemap across consecutive entries in the same
pagemap range up to the reschedule point would avoid repeated lookups.

[ ... ]

> +		wait_var_event_timeout(busy_page,
> +				       dax_page_idle_or_dying(busy_page, busy_pgmap),
> +				       HZ / 10);
> +		put_dev_pagemap(busy_pgmap);
> +		index =3D busy_index;

[Severity: Low]
Does polling at HZ / 10 in wait_var_event_timeout() add unnecessary
wakeups and delay device teardown?

For healthy DAX inodes with long-lived page pins, this wakes every 100 ms
to drop busy_pgmap, re-acquire xas_lock_irq(), and re-walk i_pages and
pgmap_array, instead of sleeping until the pin is released.  Conversely,
because memunmap_pages() does not wake busy_page's waitqueue on
percpu_ref_kill(), teardown stalls in wait_for_completion(&pgmap->done)
for up to 100 ms until the timeout expires.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224023352.9798=
5-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
