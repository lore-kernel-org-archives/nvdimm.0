Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986359;
	b=LaHJW1Y+EOd5tYUZJk5LO8W90waTlEGkvXkUmi/DoVsT3T11dS2uCCCbLV51YcmPG1y9
	 DHFGAAzftVVaHnxWnMn3Z/ZVwJerCTgOzrrcyrKCAFXNkJAGGhUA1K6svUCxTPMguPCrJ
	 ZAbLR/V/0r5yhFYqQqI7cZp/Kp8TIJb2/VggI+mQk7eBy8RBVf3A48b/pVvB20M72/wV3
	 ODd5UfuzKPwJGNy4ar/e2JE0kw12h9MYI9ycUqWCL0cdDTxWg5yeRUXIbms3nQM/nyvVw
	 4sAnm1M7M2k3zlC7QTvUkl9zh1MQcAq6X+PUIM2LSJMAOY/LhtsZ6tXYwReKVrqCNMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=baKtLvogWOut3qnYVwtuo4+/c7U9k/XKNS8bIuPDt9E=;
	b=oVE5W66jtV5noHQB+RsYWtx+rMwph6g0z6jBk8ssZdsfyhzc3iHg3g9u9vxaPkTByMSf
	 tRINspfQKTnw/kINTNYB+mAeSWIb/O31r9hkMx7OMnRmfFBkT9mV24Di/0ab6ZM6qhA6v
	 VlcHD6ta7ogykggBC89Rquef9oKex9J6uDaAj6s5Yy87oQTFfSqJ6ZRBrcAGfAHOFvgdM
	 c3jLFigYjFB2OjQgbYn9qwDMkqMOIiF3axROB+LI4GhiJW48p+V+TJkAmn728ezA7YH8A
	 rzafqTZgwTEgWI/t7Nv5nxZGMnDvBqNJT3HhohN+kUTJxldoskn2bVUYXxBBijFzOOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bn9Ngc6t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580C3606A31A;
	Fri, 11 Dec 2026 10:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bn9Ngc6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74ECB1F0093B;
	Fri, 11 Dec 2026 10:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986358;
	bh=baKtLvogWOut3qnYVwtuo4+/c7U9k/XKNS8bIuPDt9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bn9Ngc6t8j2+pleV30MiP0FpPdY3HE/6p/KS4L0qotaFSe5wk5InMzNeCw2wtfma+
	 Cywr58t7/IQHMgMYjTn2QV9no9O2Y3z0LEM5zZdduM30RA7pOH7IHY7nxNHXOA4lYD
	 rqaH/GSDnXaQZ3GnVASd2lCfNB3S87CxK7i6ONQpaxisyUm55db0KRKM9c9LqZuJnV
	 TYWwvux81waaEX2inJMISF/vKMzvt45nCBw3Je2MqTc2y9kBb92v9ER1FcF5/fWy//
	 RE3RTiLjTzy5lPpP7yzjMLY1Ygf1dmKceQ7iG8U6A2X+j/fXj/Syl0545ksWrBEQfr
	 C3nIegwBsSN5Q==
Message-ID: <sashiko-outbox-263174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 20/65] mm/ksm: restrict merging to common memory
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Yury
 Norov" <yury.norov@gmail.com>, "Rasmus Villemoes" <linux@rasmusvillemoes.dk>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Oscar
 Salvador" <osalvador@suse.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Kees
 Cook" <kees@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Rientjes" <rientjes@google.com>, "Len
 Brown" <lenb@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Chris Li" <chrisl@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Waiman
 Long" <longman@redhat.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Dave
 Chinner" <david@fromorbit.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, damon@lists.linux.dev, nvdimm@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-20-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-20-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 10:52:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/ksm: ksm_next_page_pmd_entry() drops rmap_items for
  non-common KSM folios
--

commit feebdcd3a9a565ec01591ec04fb34ce85bc125cb
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/ksm: restrict merging to common memory

This commit replaces folio_is_zone_device() checks with
folio_is_common_memory() in get_mergeable_page() and
ksm_next_page_pmd_entry() so KSM skips folios outside common memory.

> diff --git a/mm/ksm.c b/mm/ksm.c
> index c4556f6a81de8..63a8461a89855 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c

[ ... ]

> @@ -2595,7 +2596,8 @@ static int ksm_next_page_pmd_entry(pmd_t *pmdp, uns=
igned long addr, unsigned lon
>  			continue;
>  		folio =3D page_folio(page);
> =20
> -		if (folio_is_zone_device(folio) || !folio_test_anon(folio))
> +		if (!folio_is_common_memory(folio) ||
> +		    !folio_test_anon(folio))
>  			continue;
>  		goto found_unlock;
>  	}

[Severity: High]
Can skipping !folio_is_common_memory() here drop live ksm_rmap_items for
already-merged KSM folios migrated to a private memory node?

Unlike __migrate_device_pages(), which commit 0f41c57aae7f
("mm/migrate_device: fix ksmd oops on a migrated KSM page") updated to
reject KSM folios, generic migration (folio_migrate_flags() ->
folio_migrate_ksm()) moves a KSM folio onto a private node via move_pages().

On the next scan, ksm_next_page_pmd_entry() skips that PTE, so
get_next_rmap_item() or remove_trailing_rmap_items() calls
remove_rmap_item_from_tree() and frees the ksm_rmap_item while the process
still maps the folio.

Without the rmap_item, rmap_walk_ksm() cannot find the mapping, so
try_to_unmap() and try_to_migrate() fail permanently on the folio; this
wedges private-node offlining in offline_pages() and breaks reclaim and
HWPoison unmapping.

With ksm_merge_across_nodes=3D1, stable_tree_search() also allows other
processes' common-memory pages to merge onto a private-node KSM folio,
causing their rmap_items to be dropped on the next scan as well.

Should generic migration reject KSM folios targeting non-common nodes, or
should ksm_next_page_pmd_entry() keep returning folio_test_ksm() folios
while stable_tree_search() skips non-common folios?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D20
