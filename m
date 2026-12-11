Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008944;
	b=lEi6Vyi/9b+bRn7CFzSPh670l7yui4YHs2uJJTp8icAxf/PG+al/02skSnK0dm2gmORB
	 L9H/1d/jGfQJSoHKteDAKk8zgqWqPqm+6xP7Le5FZ/f90ycJk8DZdyGamDh0WrE4y6jry
	 cPwxD4JWq9tC5gFBTLgdu6Y9LWDAIK88MYWYo0PVA5Ws3QUa/ECVfehYA2mNuwlX1vrSG
	 vN5wgP6o+VtHMhk21QiWTTyUTC1+FFZRx5EvoD8OfTTVlvdf+OxtLNs6T5Bl072Ak8qQF
	 HVVBR2mbUiJo1e/ktlDlHL2MYo/hHYJ5K9DUBVxofjApc77njPYIObchrzBEe52QpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iEC/egP/gLK/QlptinaNIknhE1gwQ+JM/8kKwfIubHM=;
	b=1GtD1DK+7R3FFm3XCZFBcT+PrUE5G0zwIGSkgVaWPJwUqX/COjLdSDDUGC+Jmn2kORRx
	 33XLCzkkMev9nG0ZO2jzuYgDScvxUExlB4D/hXpMQeKW9hbdJmPnUObNxvtTBiPtumFHv
	 4YdxEvUudH3Hy4zmIcuuPYEjxyPhaLCB5UnpGKQBht9eA0a+g490U4PaZCJJzsk+kyyLG
	 vXW1xr12ibvk1hxgdMv+yFqi3K2vIeq3QUrE4qHx5CNyyEFiCCpIJtYC2gHOVxunad9a4
	 +MLzCxBHODNshaw9uAwS5Es8IqB4eu1Uy75I9nz68mvL6FRB+XF68U5v8fhv1QeTBGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXGtk5AP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B2D606A31D;
	Fri, 11 Dec 2026 17:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXGtk5AP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76121F01562;
	Fri, 11 Dec 2026 17:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008944;
	bh=iEC/egP/gLK/QlptinaNIknhE1gwQ+JM/8kKwfIubHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gXGtk5APsiiBaBmC/nHm/McVj1k8pZ5LLLoUo237eRNn6P2XZGdAblXq3Q2PEg5kE
	 GlzgFSfNBffVJhSYTlwJSM1O7Oc7OG+uCQpukwOYy2EAVFroCP983eqCVyc4VHcV4i
	 OggUr3eKrkqQYwfXivTWBF1nh2lTZOZKyXtIuFWjgk0u9ITJjA6PiRU06z1YtfonSj
	 u2eP99RX1rqedEKHX7w+LPnuHJBoe7Cvguj6uwnNE8F9AEQtl1bpN4kxgCD5Eovm3s
	 DsGb+J3DA2RyNZkX8LZfuJafrIcpGt9dL6P1NeqjWvi/eJb3LkM0lubrPSexLRxRKA
	 Jvx28XfBKx3EA==
Message-ID: <sashiko-outbox-264067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 50/65] mm/shrinker: skip global non-NUMA-aware
 shrinkers on private nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-50-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-50-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 17:09:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: shrink_slab() still runs non-NUMA XFS/Btrfs superblock
  cache shrinkers
- [Low] mm/shrinker: data race reading shrinker->flags before
  shrinker_try_get()
--

commit a043dd042654feefe5a8440cd522ad1757c0df05
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/shrinker: skip global non-NUMA-aware shrinkers on private nodes

This commit skips shrinkers without SHRINKER_NUMA_AWARE during the global
shrink_slab() walk when reclaiming on a node that is not in N_MEMORY_COMMON.

> diff --git a/mm/shrinker.c b/mm/shrinker.c
> index 4fbdade6d2f6d..aa1377be999e0 100644
> --- a/mm/shrinker.c
> +++ b/mm/shrinker.c
> @@ -633,6 +633,7 @@ static unsigned long shrink_slab_memcg(gfp_t gfp_mask=
, int nid,
>  unsigned long shrink_slab(gfp_t gfp_mask, int nid, struct mem_cgroup *me=
mcg,
>  			  int priority)
>  {
> +	bool common_node =3D node_state(nid, N_MEMORY_COMMON);
>  	unsigned long ret, freed =3D 0;
>  	struct shrinker *shrinker;
> =20
> @@ -675,6 +676,9 @@ unsigned long shrink_slab(gfp_t gfp_mask, int nid, st=
ruct mem_cgroup *memcg,
>  			.memcg =3D memcg,
>  		};
> =20
> +		if (!common_node && !(shrinker->flags & SHRINKER_NUMA_AWARE))
> +			continue;
> +
>  		if (!shrinker_try_get(shrinker))
>  			continue;

[Severity: Medium]
Does filtering only on SHRINKER_NUMA_AWARE still allow non-NUMA filesystem
caches such as XFS and Btrfs to be reclaimed from a private node?

alloc_super() sets SHRINKER_NUMA_AWARE on every superblock shrinker.
Although s_dentry_lru and s_inode_lru are empty on private nodes,
super_cache_count() and super_cache_scan() also invoke
sb->s_op->nr_cached_objects() and sb->s_op->free_cached_objects().

xfs_fs_nr_cached_objects() and btrfs_nr_cached_objects() ignore sc->nid and
report global objects on common nodes.  Private-node reclaim then evicts
common-node XFS inodes and Btrfs extent maps, pushes the XFS AIL via
xfs_ail_push_all(), and builds nr_deferred debt while freeing no local page=
s.

Checking node_state(sc->nid, N_MEMORY_COMMON) in xfs_fs_nr_cached_objects()
and btrfs_nr_cached_objects() would avoid thrashing common-node caches while
leaving shmem's NUMA-aware superblock shrinker active.

[Severity: Low]
Can reading shrinker->flags before shrinker_try_get() cause a data race with
shrinker_register() and shrinker_free()?

CPU0                                    CPU1
shrinker_register()                     shrink_slab()
  list_add_tail_rcu(&shrinker->list)      rcu_read_lock()
                                          list_for_each_entry_rcu(...)
  shrinker->flags |=3D SHRINKER_REGISTERED
                                            shrinker->flags  <-- data race

shrinker_free() similarly clears SHRINKER_REGISTERED after list_del_rcu()
and before call_rcu() waits for an RCU grace period.  Because all previous
reclaim-path reads of shrinker->flags ran after shrinker_try_get() succeede=
d,
they were serialized with both writers.

Although SHRINKER_NUMA_AWARE is immutable and writers only toggle
SHRINKER_REGISTERED, this unmarked load triggers KCSAN warnings.  Checking
after shrinker_try_get() (putting the reference when skipped) or using
READ_ONCE()/WRITE_ONCE() on shrinker->flags would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D50
