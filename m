Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015929;
	b=4ImAIc8a1QtaxQmOON/3ItIovaQwtRjyTDsq4F+afrN/BReITYG9cEIHyWOYyw8o3Gre
	 vDshuvCin093w0rEdrk+rA0MgnIC38lm/8Y28yh3JN+NCJox/ZOc1SRnVkCekXGYnmAyy
	 CYDTvmxhnSTCV9OWCjV+bW08G+HqymaSsnWs89KiGZdrji+VOIXK1dqlQ+bVBfkZLywqn
	 m5soSL5ATqoLBBFFS7KPRJNnuv54V+wg0AK0GoE3/ORHBM9o+qgm4NaZVN1y1bdMnsOfF
	 ELFPIqu3K/85vwQu+RdfOQNObFDcJuSlIYnngWrMFymRpgzrtBBxtRmYo7Ml06J5MNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pEO8DrXUVOkjFaPgVl9vJtDHSk87gXkpJkFQJXdWFO4=;
	b=GKQJtR8GxRKXI4W3jLjG4NKK4Vc7mFAKKFJ4GCc1zt2PTOHAScFbs+QnfHHSLJrB/L9X
	 Q/3w4D3wZU/riwq+xUHBEvhxf0QBwFnz1YR5KpW6oyFWRYg/mNJoaXslMWRMtUWLeEXAu
	 rhJt4oml6JfZtQOXvc26A9GVAtsoP8Qe/N3MV0A9V5QB6HwVYE9r15OxqMvE9tk68+HHG
	 zY/F9TkI1LWTAm453/gvgtoTquQEdI/BaUBFiqA6eIrgsfrJJlQOxDQwEYVUONJVOVUcr
	 PjIqc0DqfwTfkuRgafz4PYRsMFKfvnGxrvKAWLi7Ii98Iv1dvYASZgtd3DyGFoiLJug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EY0BwwVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486E3606A31D;
	Fri, 11 Dec 2026 19:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EY0BwwVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 602911F01562;
	Fri, 11 Dec 2026 19:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015928;
	bh=pEO8DrXUVOkjFaPgVl9vJtDHSk87gXkpJkFQJXdWFO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EY0BwwVsx88ew9ldE6l5+PZq6PX8FGHpWkYBkPlO3rZen3SfDdyf6EEIO2jwmGey2
	 qg+/5AKYECG328Fvm9Kx4QSrspdc0gWqN7ZzKoTAg52n30MXlOxtmg0K/gHZffcrdH
	 197Rc4RtiEuYvGdIBEDwIR+MfEqx67xhDqLrmxH98gzUtQN6UJbcZZWwXnvBGgNPvu
	 KDCpjIqTVHKe0jX1221XD9lol6xemF+TAhjbhURiNY8MnpAxOuTuQPOj9XK8qABZtn
	 3XZk0VBYk5GAdlX6SL2QIVCtIUsKhMpoY8IpVluBLMdVmwVLfORjJ2vLshYZ5955q6
	 Ffm+ISDvTELRw==
Message-ID: <sashiko-outbox-264364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 59/65] mm/migrate: route explicit NUMA migration to
 private nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-59-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-59-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 19:05:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: explicit migration can target non-mempolicy private nodes
  via TOCTOU
- [Medium] mm: migrate_to_node() lets cpuset migration place pages on
  private nodes
--

commit 9da42a90c5e3913975420c95b1dedd5f51c458a2
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/migrate: route explicit NUMA migration to private nodes

This commit adds an alloc_flags field to struct migration_target_control
and updates migrate_to_node(), do_move_pages_to_node(), and
alloc_migration_target() to route explicit migration allocations to
private nodes in N_MEMORY_MEMPOLICY via ALLOC_ZONELIST_PRIVATE.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 36a86404c3198..63f464618393f 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1344,7 +1344,7 @@ static bool migrate_folio_add(struct folio *folio, =
struct list_head *foliolist,
>  static long migrate_to_node(struct mm_struct *mm, int source, int dest,
>  			    int flags)
>  {
> -	nodemask_t nmask;
> +	nodemask_t nmask, dest_mask;
>  	struct vm_area_struct *vma;
>  	LIST_HEAD(pagelist);
>  	long nr_failed;
> @@ -1355,6 +1355,14 @@ static long migrate_to_node(struct mm_struct *mm, =
int source, int dest,
>  		.reason =3D MR_SYSCALL,
>  	};
> =20
> +	/* Private placement is reachable only through the private zonelist. */
> +	if (node_state(dest, N_MEMORY_MEMPOLICY) &&
> +	    node_state(dest, N_MEMORY_PRIVATE)) {
> +		init_nodemask_of_node(&dest_mask, dest);
> +		mtc.nmask =3D &dest_mask;
> +		mtc.alloc_flags =3D ALLOC_ZONELIST_PRIVATE;
> +	}
> +
>  	nodes_clear(nmask);
>  	node_set(source, nmask);

[Severity: Medium]
Can this allow asynchronous cpuset migration to place common pages on a
private node?

do_migrate_pages() is also called by cpuset_migrate_mm_workfn().
cpuset_migrate_mm() strips N_MEMORY_PRIVATE from mwork->to when queuing
the work item, not when the worker runs:

cpuset / kworker                  memory hotplug
cpuset_migrate_mm()
  nodes_andnot(mwork->to, ...,
               N_MEMORY_PRIVATE)
  queue_work(mwork)
                                  offline node N (common)
                                  online node N (private, MEMPOLICY)
cpuset_migrate_mm_workfn()
  do_migrate_pages()
    migrate_to_node(..., N, ...)
      mtc.alloc_flags =3D ALLOC_ZONELIST_PRIVATE
      migrate_pages()             <-- places common pages on private node

Because migrate_to_node() enables ALLOC_ZONELIST_PRIVATE for all callers,
cpuset migration can silently move common memory onto a private node,
breaking cpuset's rule that private nodes are never cpuset migration
destinations.  Gating private zonelist routing on a flag set only by the
migrate_pages(2) syscall path would avoid this.

[ ... ]

> diff --git a/mm/migrate.c b/mm/migrate.c
> index 64c8245dbb3d0..1d3fd1bbbee47 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c

[ ... ]

> @@ -2326,6 +2329,7 @@ static int store_status(int __user *status, int sta=
rt, int value, int nr)
> =20
>  static int do_move_pages_to_node(struct list_head *pagelist, int node)
>  {
> +	nodemask_t nmask;
>  	int err;
>  	struct migration_target_control mtc =3D {
>  		.nid =3D node,
> @@ -2333,6 +2337,13 @@ static int do_move_pages_to_node(struct list_head =
*pagelist, int node)
>  		.reason =3D MR_SYSCALL,
>  	};
> =20
> +	/* A private node is reachable only through its private zonelist. */
> +	if (node_state(node, N_MEMORY_PRIVATE)) {
> +		init_nodemask_of_node(&nmask, node);
> +		mtc.nmask =3D &nmask;
> +		mtc.alloc_flags =3D ALLOC_ZONELIST_PRIVATE;
> +	}
> +
>  	err =3D migrate_pages(pagelist, alloc_migration_target, NULL,
>  		(unsigned long)&mtc, MIGRATE_SYNC, MR_SYSCALL, NULL);
>  	if (err)

[Severity: Medium]
Can do_move_pages_to_node() migrate userspace pages onto a private node
that does not have N_MEMORY_MEMPOLICY set?

do_pages_move() checks node_state(node, N_MEMORY_MEMPOLICY) without
memory hotplug synchronization and queues folios onto pagelist across
loop iterations.  If the node is offlined and re-onlined as a private
node without N_MEMORY_MEMPOLICY before the batch is flushed, even
jumping to out_flush still calls do_move_pages_to_node():

CPU0 (move_pages)                CPU1 (memory hotplug)
do_pages_move()
  node_state(N, N_MEMORY_MEMPOLICY)
  add_page_for_migration(...)
                                 offline node N
                                 online node N (private, no MEMPOLICY)
  out_flush:
    do_move_pages_to_node(..., N)
      node_state(N, N_MEMORY_PRIVATE)
      mtc.alloc_flags =3D ALLOC_ZONELIST_PRIVATE
      migrate_pages()            <-- lands on non-mempolicy private node

Since build_zonelists() populates ZONELIST_PRIVATE for all
N_MEMORY_PRIVATE nodes, the allocation succeeds on the non-mempolicy
private node.  Once placed there, folio_allows_mempolicy() returns false
so move_pages(2), migrate_pages(2), and mbind(2) cannot migrate those
folios back off, stranding userspace memory on a driver-exclusive node.

Both do_move_pages_to_node() and migrate_to_node() also latch
ALLOC_ZONELIST_PRIVATE once for the entire batch without revalidating
N_MEMORY_MEMPOLICY in alloc_migration_target(), leaving the same window
open mid-scan or mid-batch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D59
