Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013571;
	b=RXoervdw9WN0qBB+9Kgau8s66xTYPh1UWaeKHpE5ihymWhmuYcjyxYD4ikXb9BrhAuJw
	 SziZRvUltfiepSsGgXLEiCvIj9E4TKgDTxaTxmDlfRtbxds2OuGurfq57lYUw5SzN9evF
	 4zvbVNu7TgHf9Nvi/Sc9ZVTPy9Ew9xmkXvo2SDwpQT2Bm12OUY2695p4PqhlPa3woWJHK
	 VYrB48Edl/x5n8UkHh2MZ0N6DMgH+tZwr2WaGQ6texUw7Hmm7pYyfU3WCfJx9ZtN4maHF
	 Z6ht5fCRDhaejtPAmU+7iQWeBcrv2nPtgp/B2v3EoK5SINvoWGXOYXu5HWRhU0y9KyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EhFcCYwG053lX4l00Y//BvqZT6sYsu8cVaSJc9GdOjg=;
	b=W6duadaCeL/jkaLAlNeNHAzMC//norm8ZCe8XkyvlxCRjqy/O6MNxQDc4a99ANHG9ZkU
	 iOQRukYGdJYr/HUAJ1pqHbMx5vDQ5cHY+/jAMpGCEi+M0uuV64IEnps/hKcc1G0xSkAu6
	 q8AEVETi+aTk8Il8VoYYs/z2RDW1TIwqAw74NVpPT3WPc6dVsnGFuNfKiNU8vRcskDTSA
	 Cfc6RoIObEwMVmC9FTGHy6Bo/7II44D1Am0jom8YUd4BJPOkFDkYXB4DHWbs8iFcSwFXH
	 e9pCR0lISQcfg5ojze+R5i5Otnb7DaiE6lxsDBl8N22jZntJIeMiXIeKDibEHPBzBYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wb5/ioRl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928CA606A31D;
	Fri, 11 Dec 2026 18:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wb5/ioRl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465E81F01562;
	Fri, 11 Dec 2026 18:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013571;
	bh=EhFcCYwG053lX4l00Y//BvqZT6sYsu8cVaSJc9GdOjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wb5/ioRl0Cm8cPRE2wxciEUIJmJSNviz+80RGw2gINGS/jLJVA9er2dRVoITckHq1
	 xGXcN93IrXKLDAiSYFBQYdBO9V0WG8kdZLbe/IGXuxEKRcRVIvn3d8H+OlJKs/6sCw
	 eCrQWPHSObem0UXrW+75T68cpgm1y6tWgVX4PFlxLE76W7FhwkZSwp9N1fSjEFqmMH
	 92w6XY2aqDsbtqH2algDK6371YWJHugtGi/1w9xCDmjk2ZB8wKAfgpfVUgC2Nw/mTr
	 IqyQ12AqwMjow96XwXI8t8veSLph7PX2hC9Jy9RGIPHLX8VRHUah9AO2hc1F2fkNaL
	 kwBfamfQiyq0A==
Message-ID: <sashiko-outbox-264287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 57/65] mm: restrict explicit migration to
 N_MEMORY_MEMPOLICY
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
In-Reply-To: <20261211-private-numa-nodes-v7-57-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-57-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 18:26:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: folio_allows_mempolicy() exposes private folios to
  cpuset_migrate_mm()
--

commit 46da68807ea2104106c6509b7be64c35688da602
Author: Gregory Price (Meta) <gourry@gourry.net>

mm: restrict explicit migration to N_MEMORY_MEMPOLICY

This commit adds folio_allows_mempolicy() and uses it instead of
folio_is_common_memory() in queue_folios_pmd(), queue_folios_pte_range(),
and __add_folio_for_migration() so explicit migration can act on folios
on N_MEMORY_MEMPOLICY private nodes.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 1e3a39e2cced4..42afffa0e7409 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -709,7 +709,7 @@ static void queue_folios_pmd(pmd_t *pmd, unsigned lon=
g addr,
>  		return;
>  	}
>  	folio =3D vm_normal_folio_pmd(walk->vma, addr, pmdval);
> -	if (!folio || !folio_is_common_memory(folio))
> +	if (!folio || !folio_allows_mempolicy(folio))
>  		return;
>  	if (!queue_folio_required(folio, qp))
>  		return;
> @@ -767,7 +767,7 @@ static int queue_folios_pte_range(pmd_t *pmd, unsigne=
d long addr,
>  			continue;
>  		}
>  		folio =3D vm_normal_folio(vma, addr, ptent);
> -		if (!folio || !folio_is_common_memory(folio))
> +		if (!folio || !folio_allows_mempolicy(folio))
>  			continue;
>  		if (folio_test_large(folio) && max_nr !=3D 1)
>  			nr =3D folio_pte_batch(folio, pte, ptent, max_nr);

[Severity: Medium]
Can cpuset_migrate_mm_workfn() now migrate folios off a private
N_MEMORY_MEMPOLICY node?

cpuset_migrate_mm() filters mwork->from against
node_states[N_MEMORY_PRIVATE] at queue time and runs do_migrate_pages()
asynchronously on cpuset_migrate_mm_wq without mem_hotplug_lock.

When a private N_MEMORY_MEMPOLICY node P loses its last memory in
offline_pages(), node_clear_memory_state() clears P from N_MEMORY_PRIVATE
before node_notify(NODE_REMOVED_LAST_MEMORY, ...) calls
cpuset_handle_hotplug(), so nodes_andnot() leaves P in mwork->from:

CPU0 (hotplug)                 kworker (cpuset_migrate_mm_wq)
offline_pages(P)
  node_clear_memory_state(P)
  node_notify(...)
    ... -> cpuset_migrate_mm()
      /* P not in N_MEMORY_PRIVATE, kept in mwork->from */
      queue_work(mwork)
online_pages(P)
/* folios faulted onto P */
                               cpuset_migrate_mm_workfn()
                                 do_migrate_pages(..., MPOL_MF_MOVE_ALL)
                                   migrate_to_node(mm, P, ...)
                                     queue_folios_*()
                                       <-- migrates private folios

If P is re-onlined and folios are faulted onto it before the work item
runs, cpuset_migrate_mm_workfn() calls do_migrate_pages() with
MPOL_MF_MOVE_ALL.  queue_folios_pmd() and queue_folios_pte_range() then
accept and migrate those private folios, including shared ones.

Passing an internal common-only flag from cpuset_migrate_mm_workfn()
through do_migrate_pages() to queue_folios_pmd() and
queue_folios_pte_range() would keep the walk-time guard for cpusets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D57
