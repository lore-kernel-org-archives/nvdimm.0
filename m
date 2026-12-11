Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000040;
	b=WfzyTHAb62vG5yFYiGnVVTjk9KoL3BsZULiZ3FTS2+YDEiHTu+6iMh+7OJqthtpM0dHl
	 +DPxbtzB/ta1KzUM2TDXxsxjC3JfI2xkZQVICypM2JHLU9LqWSmyEjx/z0mWaAY5jPQ4T
	 mGcMi4l3gNIiljFKL7rjAPP+c1yH603rs1Wjs0tBBQbFBR5Nyc2z1OQCubmhmKiBWeuwQ
	 kDeBd1hExq67FHhYYlicutiIkRnKdUfOQkSB8JbUTQOZGlIqMIaWhfVCEfZQpT5ZSnixs
	 2yg0DgEu0CpUz/KyWeX6Wg6IOwJQV0WXZsyGysskHgUn43pkwq6v3Utk/Om0VjUoA1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M/0A8Pn0g3TgVszhJ8fh6tkkN9U6vmhAcpAAWHh2BqE=;
	b=MuXR6YSLoGDJ7aByfDTZSzxLxAb4MIrz6j0lX9jkC545jaCqcqI2f5gvmVXtMJhMy2c1
	 9WftG7hTSMRsR+MuAOA1dedpVfq2D+ss1Ww/8rJZ8DHGRds+3plZcVxCfP9zaGKTelwOg
	 D3gB99fjY/8aHLm4JNOux+0ibRQAotcCFaCysKwA+Cqy4EvQipeMXOiX3v654Pmq0PEps
	 u/pVeWlCW5w8wEMvs5KKnSqSqsJSunbU38Y03isl3Bueg+JGbCZoPq5N59tNdIXIwW2gd
	 VRVulRxgn2h+etHRkGXkR8caNgORwlzVGzr0pc6iNha/+aXiR2wDUKykkcetZJunpFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltAsLaDs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874C1606A32F;
	Fri, 11 Dec 2026 14:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltAsLaDs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B19F1F01562;
	Fri, 11 Dec 2026 14:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000040;
	bh=M/0A8Pn0g3TgVszhJ8fh6tkkN9U6vmhAcpAAWHh2BqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ltAsLaDsvTXzBDX9F+wn6jxkBg/KC0toyjC4QSsHPCVHaNAMox4SH/Z18KeOCNMiu
	 sn/F2WtL/K81AECoShsyo/x+xxTKXq40IRX9Ou2vjUf9UJkFF8ncVRr49zbYgp3dcn
	 93szc02mZtfPrhEgU8r3In33yh4brltwGXx65h9mVkWmxqUydS7TGBwWoggWIU/vyq
	 KtCEMvDWn3tlRvrDi0OG5LuO4AokAv9/ys+scS1H9rdj7p9uhb56erKin3cBWji1Iw
	 UgLKE5VqPsKxZkryuM9fApBZX2e2JA/G/by5SIYMeMHvIahmrdFqZLPCjcmzAwIS3P
	 3A3h0VpW2JwLQ==
Message-ID: <sashiko-outbox-263712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 39/65] mm/page_alloc: refuse contiguous allocation
 from private memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-39-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-39-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 14:40:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: TOCTOU race in alloc_contig_frozen_range_noprof()
  N_MEMORY_PRIVATE check
--

commit 6244c818c4c023c649e405e51d36f507aa9d800f
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_alloc: refuse contiguous allocation from private memory

This commit rejects contiguous range allocations on N_MEMORY_PRIVATE nodes
with -EPERM in alloc_contig_frozen_range_noprof() and documents the error.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index b7ab5bb7591d0..c6dea4756ac60 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -7410,6 +7411,9 @@ int alloc_contig_frozen_range_noprof(unsigned long =
start, unsigned long end,
>  	if (WARN_ON_ONCE((gfp_mask & __GFP_COMP) && order > MAX_FOLIO_ORDER))
>  		return -EINVAL;
> =20
> +	if (node_state(zone_to_nid(cc.zone), N_MEMORY_PRIVATE))
> +		return -EPERM;
> +
>  	gfp_mask =3D current_gfp_context(gfp_mask);
>  	if (__alloc_contig_verify_gfp_mask(gfp_mask, (gfp_t *)&cc.gfp_mask))
>  		return -EINVAL;

[Severity: Medium]
Can this N_MEMORY_PRIVATE check race with a concurrent hotplug retype of the
node to private memory before start_isolate_page_range() runs?

The check runs without mem_hotplug_lock, zone->lock, or pageblock isolation,
so a caller such as alloc_contig_frozen_pages_noprof() can pass it while the
node is still common and then resume after the node is re-onlined as privat=
e:

CPU0                                 CPU1
alloc_contig_frozen_pages_noprof()
  alloc_contig_frozen_range_noprof()
    node_state(..., N_MEMORY_PRIVATE)
      -> false
                                     offline_pages()
                                     ... (re-add as private)
                                     online_pages()
                                       node_set_memory_state(...)
                                       undo_isolate_page_range()
    start_isolate_page_range()       <-- isolates private-node range
    isolate_freepages_range()        <-- allocates private pages

Neither start_isolate_page_range() nor set_migratetype_isolate() checks
N_MEMORY_PRIVATE, and alloc_contig_frozen_pages_noprof() returns the pages
without rechecking check_retry_zonelist().  This runs reclaim on the private
node and hands private pages to common callers such as gigantic hugetlb.

Re-checking node_state(zone_to_nid(cc.zone), N_MEMORY_PRIVATE) right after
start_isolate_page_range() succeeds and jumping to done with -EPERM would
close this window without taking mem_hotplug_lock, since isolation acquires
zone->lock (pairing with undo_isolate_page_range()) and blocks offlining.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D39
