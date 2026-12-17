Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538061;
	b=sH/mmpaZ6zllE3XA35t5rIdEtZn5Yn2wkfSnXqT/tEmCm4sMhAzkr3o+lA4X3Rb81sBp
	 xAmzSigA8H9vAwXKvtT0782VCZOMtJfOr0Ywmg3YqAgq3c/3t1q5kNmIT3SaMVOzuyo8P
	 DFXjwSavxwn1+HpxDjf93PbIJQj9+IQgvwtTxj0laXohFrVuSbMtU5r0fBgpr/A/1iqoh
	 K4IZy/dXMMMXWzrILjl5qd4kOgSNY+D4dRrWHLKCblLORKbDoLPPOopMqVwj/OfwvyIoQ
	 uf2jwtuIvQxB0fI8HSR/c1HqqYUNDiLlFe1uvJhhDV5nd7Fwdk+KP8cePvcxDwklK4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F9YWdLsHyue6xS4Ujjt+lcLNMi+A1L712Vf6qe4h+C8=;
	b=hSWwUyMNKOA/qcKFVeGgYctv3PVJYAWtpdwasVQJVODiHE/f9bYg3ZHJsHSyJo+W5b1d
	 PGrNOHMsytdHHFrD5KdU0nuGjgrldpUIBTP+IaheoksJ8bB06KQAdn1Pnq9Za91r7rC/8
	 L51pM6uZbFDydoAU4gZQcssN+KyfQBcWTEjrCQQdtyauCIpBwHghylNTxCnUenKUsUWLE
	 iWWO7pgQYjf+nlHDtJJkJ1EoqFQXyRfeIwLrik8kn1JGQWp62fEOEX4ikLdejDTswHaZf
	 o5Dp14PAIhL2rjIBOINDzbmjbn45YJNnqgDhZ14v6+uUMzppiCMU9/MOMZDap0Hyikg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyRhOgPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A8C606A338;
	Thu, 17 Dec 2026 20:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyRhOgPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524D01F000DA;
	Thu, 17 Dec 2026 20:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538061;
	bh=F9YWdLsHyue6xS4Ujjt+lcLNMi+A1L712Vf6qe4h+C8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oyRhOgPU+q/oQ1ioS0rcHhA+xhC1ye9zF/fgJtKSFp7SObgYbf46zv3rrK4xr1aCz
	 HlF9MzdN8T70fA9fmO67I461BFDGcT7HpFrzgTSuxTmunWF/9itJLyIzj5seUYNvrz
	 MmdA+einrE6fZtk+U6ayylMDN/l3uQExb/h1wTtCFSstaImiD1H/+5K/HzXbCGWO84
	 zZNzRh4ZpVJYI9UmHpfA/++O1GhDp831I16jBqgIZUHUhYmazhSD0ruSvXOX9dySEa
	 yjvr1P8Z1bMmO+BhkFHfa88aQwJpuu17Tqv+QaPKvW11YHih3G/bJOn3T6XX6IPeg0
	 F5TAiJNf700Ig==
Message-ID: <sashiko-outbox-276127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 15/26] fs/dax: set PG_folio on a fsdax folio at
 its initialization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Barry
 Song" <baohua@kernel.org>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Byungchul
 Park" <byungchul@sk.com>, "Dev Jain" <dev.jain@arm.com>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Matthew
 Brost" <matthew.brost@intel.com>, "Nico Pache" <nico.pache@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Rik van Riel" <riel@surriel.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Usama Arif" <usama.arif@linux.dev>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, "Dan
 Williams" <djbw@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-15-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-15-ee31b3b253a3@nvidia.com>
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
Date: Thu, 17 Dec 2026 20:07:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] fs/dax: non-atomic __SetPageFolio() race in dax_folio_init() on
  shared extents
- [Medium] fs/dax: redundant O(2^order) PG_folio loop in
  dax_folio_init() under IRQ lock
--

commit 33c3963b31864ec30da1c75d951a73d4947c7b17
Author: Zi Yan <ziy@nvidia.com>

fs/dax: set PG_folio on a fsdax folio at its initialization

This commit sets PG_folio on every struct page of an fsdax folio in
dax_folio_init(), skipping pages that already have PG_folio set.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..03cbd995773ff 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -471,6 +472,19 @@ static void dax_folio_init(void *entry)
>  		prep_compound_page(&folio->page, order);
>  		WARN_ON_ONCE(folio_ref_count(folio));
>  	}
> +
> +	for (i =3D 0; i < (1 << order); i++) {
> +		struct page *page =3D folio_page(folio, i);

[Severity: Medium]
Can this loop be avoided by setting PG_folio once during zone-device memmap
initialization instead of on every fault?

dax_folio_init() runs inside dax_insert_entry() under xas_lock_irq(),
right after prep_compound_page() has already swept all tail pages.  This
adds a second pass over 512 to 8192 struct pages on every PMD
re-association, even though PG_folio is never cleared.

All MEMORY_DEVICE_FS_DAX providers initialize their struct pages from a
template in memmap_init_zone_device_pages() outside any spinlock.  Setting
PG_folio there would remove this per-fault sweep under xas_lock_irq() and
keep idle fsdax pages consistent before and after their first fault.

> +		/*
> +		 * PG_folio is set at the first association.
> +		 * A page with PG_folio can be mapped through a disassociated
> +		 * entry, so skip the non-atomic set to avoid losing concurrent
> +		 * changes to the page flags.
> +		 */
> +		if (!PageFolio(page))
> +			__SetPageFolio(page);
> +	}

[Severity: High]
Can non-atomic __SetPageFolio() here race on page->flags.f when two
reflinked files concurrently fault a shared fsdax extent?

On XFS with DAX and reflink, xfs_dax_read_fault() holds only the per-inode
XFS_MMAPLOCK_SHARED, and dax_insert_entry() locks only the faulting
mapping's xarray.  Two concurrent read faults on different inodes sharing
a block hold disjoint locks and can both enter dax_folio_init():

CPU0 (inode A)                    CPU1 (inode B)
xfs_dax_read_fault()              xfs_dax_read_fault()
  xfs_ilock(ip_A, ...)              xfs_ilock(ip_B, ...)
  ...                               ...
  dax_insert_entry()                dax_insert_entry()
    xas_lock_irq(xas_A)               xas_lock_irq(xas_B)
    dax_associate_entry(...)          dax_associate_entry(...)
      /* mapping =3D=3D NULL */             /* mapping =3D=3D NULL */
      dax_folio_init()                  dax_folio_init()
        prep_compound_page()              if (!PageFolio(head))
          __SetPageHead(head)               __SetPageFolio(head) <-- race

Both __SetPageHead() and __SetPageFolio() perform non-atomic RMW updates on
page->flags.f, so either PG_head or PG_folio can be lost.  A delayed
__SetPageFolio() can also clobber concurrent atomic flag updates such as
PG_dirty or PG_hwpoison once the other CPU maps the folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D15
