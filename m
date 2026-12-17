Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538052;
	b=UqpKifzt/dats1q/yAXt4qvZ1wEc179t7dP0j2qDZKFhDfye+opLIKtTxBkuVMAfTsMt
	 iTHchoNBj0Z5zvj/qBUYXs/wphJKOOAEHkcPyLKRjjLHROmt2vD4MNP+dES+CidxJnS9q
	 /qRmw+hEPOckr5kChC41aJMyltaIcHOTu2OwRMIsoCDCKQT1rODzikjCbVaiUmTUP89Qd
	 LlP/0wIOR6/s+aNYIh2yoYtG4F7wkyJIf1WEKY3cnzl64lyjD6SuhNlQ2afq30RAJE/Jp
	 rRom0o4EZfdtVl9RrhsEYUH8CaMy+JzXQx4S+V7jWdSWrFHD+k/n9qNlf3s4LB9R0Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UkbApr7zb6aCXk1EI9VWoi4BITAIHkspAcIA1RVReq8=;
	b=ax+CDo5MNejr+eYCqj12rSAUS5vSv/Jb7QiEpI56/JpP8dcSkKUEXGbVY2LCRMkz5mbI
	 3siL26bTVyTrjiidJjRavdSDaC50FxX7dhQBsJ2qPsRC3BrSdRYpsICpiYTF/cLibnM3G
	 lSrRXEDpeieJosX2CqZbupMuMkrcehDuQnEqxbcSabdM2jLQ7gV4IjNAzY5AikeRFwpts
	 B3XDgvUbLdQAzhMCPRDdUWs4hk5cUky+LicV+SJnBTnupIw0v3f9R7dA/BWrJ/0DAUb5G
	 vo3EJZncBnkOQWLNGdVXRbqpLRe5hiqZJtwNqga2mjRiZ/nf3A2JdnHww3eo/Cqdlzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY+SiyN+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC51606A31D;
	Thu, 17 Dec 2026 20:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY+SiyN+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 209861F000D9;
	Thu, 17 Dec 2026 20:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538052;
	bh=UkbApr7zb6aCXk1EI9VWoi4BITAIHkspAcIA1RVReq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mY+SiyN+LC/WXUGWoe10MF7f91mf+SSnPHfx6jnjWGp0pneVjiYB5ZfCPmJFhoQd9
	 cpSu3hyArcZxVqXqolTUzBSgb8D0aQ3jbZbLyxcnih0QmdUTQka4wpElxP64ncOM9v
	 /lnmX17r9AB/rx7FF9/RobOzDKFjxFiPNqdBePKs5jTwzDdd27oeBRTNJWsKpelp17
	 250hQ+8Ynsdj10Qk0PoCSjfs7FqzGAsv+nCTZVHdE1xIXGlfCVF6/3/qyCk61/cfGI
	 mBf7b7KrWj6aKcP01eAvamJvPJVr+8cZjUA4wXvV67W/diGw7ZznEIaViy/YGHXfjt
	 kark0oeV0nspg==
Message-ID: <sashiko-outbox-276117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 05/26] mm/memfd_luo: mark restored memfd folio
 rmappable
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
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, "Pratyush
 Yadav" <pratyush@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-5-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-5-ee31b3b253a3@nvidia.com>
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
Date: Thu, 17 Dec 2026 20:07:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/memfd_luo: call page_rmappable_folio() on unfrozen folio
--

commit cd077d435727e4964839ee786fded0cbf4cc16f6
Author: Zi Yan <ziy@nvidia.com>

mm/memfd_luo: mark restored memfd folio rmappable

This commit calls page_rmappable_folio() on folios restored by
kho_restore_folio() in memfd_luo_retrieve_folios() before inserting them in=
to
the shmem page cache.

> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
> index 6b68220275ebe..52051dfb5d53e 100644
> --- a/mm/memfd_luo.c
> +++ b/mm/memfd_luo.c
> @@ -441,6 +441,7 @@ static int memfd_luo_retrieve_folios(struct file *fil=
e,
>  			err =3D -EIO;
>  			goto put_folios;
>  		}
> +		folio =3D page_rmappable_folio(&folio->page);

[Severity: Medium]
Can a concurrent PFN walker observe this folio before page_rmappable_folio()
finishes setting it up?

kho_restore_folio() calls kho_init_folio(), which sets the head page refcou=
nt
to 1 with relaxed set_page_count(page, 1).  Calling page_rmappable_folio()
afterwards leaves the folio unfrozen without a release barrier, breaking the
contract from commit "mm: mark folios rmappable before unfreezing them":

CPU0                                 CPU1
memfd_luo_retrieve_folios()
  kho_restore_folio()
    kho_init_folio()
      set_page_count(page, 1)
                                     __damon_get_folio()
                                       folio_try_get()  <-- missing flags
  page_rmappable_folio(&folio->page)

A speculative PFN walker such as __damon_get_folio() can acquire a reference
before PG_large_rmappable (and later PG_folio across subpages) is published.
Keeping the folio frozen until page_rmappable_folio_unfreeze() runs would
close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D5
