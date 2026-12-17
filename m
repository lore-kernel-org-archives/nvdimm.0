Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538059;
	b=5cy8HtlxFkf63FvMMoLKcXwNNRqxSclPA8lPsgT0tczLfZbAuqAyIxlozeOa8ME79fiq
	 Kd9ndYNTOX9CXOXRz47V3HfsCaBp7p0UouMx4sjzcWYbE3kX0tQ9flu8c/9+qfJd93f6A
	 Zo46TM51XBkSSkJZ4nRLzOSP4Fj/R16xitqTFtNa5uoKlFtUSWQQvUFhQA1XpUDykzZps
	 oUZvYJsXK6YxHRIqod0sqx+D0MlaqlhQLUykrEpburiKtFE24fHvXoi3N99x+8XWluDVn
	 wKK1Mm6fcQsIpwop/bVyzIlRahSLl62UWgIiebAjKxhI4YRHKcyR/Jk9a++w61VXs4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y4TxnBFLY3Xz2ZM5sg4VNsQyYa8aowJ1Cunx65hEhTA=;
	b=eTjAAq0XE0+q4pJuYaOBQDbjfkanXR8YgxmM7prjKKfPMXQOvrbrMw9a+0NC65J235gN
	 JkzmDCCSac8ZmZ+KapMemqUTVJsWRtqc5gySVKpCdeM632+IIVcO1eX5lYznRdt06lTtG
	 92ESEYFBqV8TCJUe6cUoi4ChWYipU95fFeZAjCtDNJFcYP0dSu1tyYIfdvLM4jURDPFg2
	 NPhfyTSpnaPYoI9VThTD5otzN0FAWxLx2KSh4oPbksE5VM5N6d5WB1+YtwHQ/quGdKkIO
	 pmf0uR17jQDGd+oaCjklVvWG3oqpBSg0k+eILb35mPFp+hWSB2DUthSV/Tz9/biyTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxNyY1n+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42023606A32E;
	Thu, 17 Dec 2026 20:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxNyY1n+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6083B1F000D9;
	Thu, 17 Dec 2026 20:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538058;
	bh=Y4TxnBFLY3Xz2ZM5sg4VNsQyYa8aowJ1Cunx65hEhTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lxNyY1n+TY86aFp+88yQg85ik9leu+mK7gzdmEqXisR9xrvVppO/76fbpTnOPblyn
	 4QdLGo9nnMQ/6+bRMsLgU0oknJgDy20HKvBWXd8B/gBa/eHERjonLx1QvtiqLP0JSy
	 D8XV6pQQdLY5U6A+niyFJJTL8IuU0LEoOW3I/GVBwWO+mFuXjgafxiUdAtSfybamj/
	 gCNgb92vwMn0kOnsZ8Nbt7xHNkQkJbHiako1cx/RLge7dURZnYmauQV3Ofj8hMjoks
	 t0cJyyydFpzGEeV9PdZJ7LE+bL4FnaQnyUm5Ily2PwohyLhqimLL54gJTZFBiChLJS
	 7A9EgDMxHHRvw==
Message-ID: <sashiko-outbox-276125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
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
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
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
Date: Thu, 17 Dec 2026 20:07:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: non-atomic __SetPageFolio() race in
  memfd_luo_retrieve_folios()
- [Medium] mm: duplicate tail-page pass and un-hoistable loop in
  page_rmappable_folio()
--

commit 67f268e3c05aa827b62f509390a5bc69ca92d30c
Author: Zi Yan <ziy@nvidia.com>

mm: add PG_folio for rmappable folios except hugetlb

This commit defines PG_folio along with PageFolio(), __SetPageFolio(), and
folio_test_rmappable(), sets PG_folio on every page of a folio in
page_rmappable_folio(), and propagates PG_folio when splitting large folios.

[ ... ]

> diff --git a/mm/internal.h b/mm/internal.h
> index 23c6b6d19b6af..eba5cff203763 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(str=
uct page *page)
>  {
>  	struct folio *folio =3D (struct folio *)page;
> =20
> -	if (folio && folio_test_large(folio))
> -		folio_set_large_rmappable(folio);
> +	if (folio) {
> +		int i;
> +
> +		for (i =3D 0; i < folio_nr_pages(folio); i++)
> +			__SetPageFolio(folio_page(folio, i));
> +
> +		if (folio_test_large(folio))
> +			folio_set_large_rmappable(folio);
> +	}
>  	return folio;
>  }

[Severity: Medium]
Can __SetPageFolio() race on page->flags.f when page_rmappable_folio() is
called from memfd_luo_retrieve_folios()?

Unlike callers using page_rmappable_folio_unfreeze(),
memfd_luo_retrieve_folios() calls page_rmappable_folio() directly on a
folio from kho_restore_folio().  kho_init_folio() already runs
set_page_count(page, 1) without PG_reserved, so the folio is live:

CPU0                                CPU1
memfd_luo_retrieve_folios()
  kho_restore_folio()
    kho_init_folio()
      set_page_count(page, 1)
  page_rmappable_folio()
    __SetPageFolio(p)               memory_failure()
      __set_bit(PG_folio, ...)        TestSetPageHWPoison(p)
                                        <-- PG_hwpoison update lost

Because __SetPageFolio() uses non-atomic __set_bit(), it can clobber a
concurrent atomic flag update on any head or tail page.

A concurrent PFN walker such as do_migrate_range() can also succeed on
folio_try_get() before the loop finishes and see PG_folio missing or only
partially set, with no release barrier ordering the stores before
_refcount becomes non-zero.

Restoring KHO folios frozen and unfreezing them via
page_rmappable_folio_unfreeze() would close both races.

[Severity: Medium]
Does this loop add avoidable hot-path overhead to every rmappable folio
allocation by reloading folio_nr_pages(folio) on each iteration and
making a second pass over tail pages?

folio_nr_pages() checks PG_head via a volatile test_bit(), while
__SetPageFolio() runs __set_bit() (asm volatile with a memory clobber on
x86).  The compiler cannot hoist the loop bound, so even order-0
allocations reload folio->flags.f and branch repeatedly.

For large folios, hot allocators such as __folio_alloc_noprof() already
sweep all tail pages in __prep_compound_page() right before
page_rmappable_folio_unfreeze().  A second loop re-dirties every struct
page cacheline (32 KiB for an order-9 THP).

Setting PG_folio on page 0 first and branching once on folio_test_large()
with a cached count avoids the repeated loads on order-0, and folding
PG_folio into compound tail preparation would avoid the duplicate pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D13
