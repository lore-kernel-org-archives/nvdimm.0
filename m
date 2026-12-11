Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005703;
	b=aycNB6dxqXYp15TZs82VMevm0ShQOKl8AYpKypGYnpa9SjqLwvtr90BXQwH+it9SoR/b
	 ygNo3SQ6TRKBV2TvtnQbLwNjojHpjTKUvuSzclHG5ybLKfx6K8OjPqQTKCjC9aUFMkw0c
	 d4eaJVgxjcFTNRWbk8dDeDk7502+HMdZTZbSBm/820MvOd+0/Zc1EsZqFguyORVDozwTT
	 2JRAKHfAqjxBwwjieMpjmXAwapwMZi6HL1D5P6iO/d0K7oIpLANoH9K+hapK1WMJJTVhU
	 cHJ6w77KsT4KIuxi35ed1gRWL4U9dNaS45TxnqUpN/EjbntbA9pRvucIqWe72TDn4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J7GHyw24OOhCp5su4HrUHpF4aPTW/KQfmzg7M5TP46Y=;
	b=URLCPovww2KtL+wPEiWc13i7oi+ThsyO6pVGkkuiky8L1QxBgrAfNLGVcwYi0d4snEq/
	 2lPdBgBRwEl80qunx6E0SDZ0jj4aN9RvD0x4EVDy2CeehP6crx2xlpPl4e2GffuIi0rwH
	 c0Bx/B86umCdBeJdUvD66N6PsRbbTf3E8abvGj6cw2Zhx69eZGpW5PTLno/UGaGvUT/3+
	 kl+BGMTAK9BZgKC2ROsj+hZuyyulYlrJizn4sM9ny7RUtIwfJiJUAw4jko2SsbB/eymug
	 I6d+BFjaCubI+y7UXkF6gcdFEtydoeiCfVePuevPkPjuZ50Gv2HpaqQt3k0jZj2fHxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuhQrH7r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87032606A31D;
	Fri, 11 Dec 2026 16:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuhQrH7r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4D21F01563;
	Fri, 11 Dec 2026 16:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005703;
	bh=J7GHyw24OOhCp5su4HrUHpF4aPTW/KQfmzg7M5TP46Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FuhQrH7rXL0T3ROs8gB+fIjk3PieAjfhTETEFNI5lTcWSDk2DxmNr7SCrwhW/IBDt
	 HUivNnLYIGBzhMulD44MxgPKVDF2eozJ2MOALEnbmLOR4ZK8N8rJCrJ6dUxmq2UWfn
	 O8iwSehm8FWU3jvEYGeiwyDlStslLWV5vo/M/MMnp7Qhn09JAgBkNQYjRZcokQLwvJ
	 hJFw3qohIT/qnjxQF3PgIvubafYDgdL03M/1TQMsjg94nMsNOyQ1GfNFfqy1lGg1ii
	 QK7IYMMbs7wMuIgXhtj+lcLsp2++NeljhdOF9Cilkd3u/c/+9m3rwE+Z0+NCqzO0Uj
	 IdKkcrtM39uZg==
Message-ID: <sashiko-outbox-263932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 45/65] mm/page_alloc: fall back when a bind policy's
 nodes become private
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
In-Reply-To: <20261211-private-numa-nodes-v7-45-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-45-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 16:14:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: alloc_constraints_unreachable() misses mixed
  movable/private bind
- [Medium] mm: policy_nodemask() returns unreachable private-only bind
  masks
- [Medium] mm: alloc_constraints_unreachable() drops nodemask on
  __GFP_THISNODE
--

commit 5f6d16c45794df46b01149ac419d7432e53ad280
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_alloc: fall back when a bind policy's nodes become private

This commit extends alloc_constraints_unreachable() to also check zonelist
reachability when ac->nodemask intersects node_states[N_MEMORY_PRIVATE],
dropping ac->nodemask when no zone in the zonelist is allowed by both the
nodemask and the cpuset.  It also limits the __GFP_THISNODE early return to
private zonelist requests.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 7d8ece0132ed1..41d89028826df 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4746,17 +4746,20 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned ord=
er,
> =20
>  /*
>   * Whether the slowpath must drop its placement constraints to make prog=
ress.
> - * A private request is unreachable once no node in its zonelist is in i=
ts
> - * nodemask and allowed by the cpuset.
> + * For a private zonelist or a nodemask that includes a private node, ch=
eck
> + * for a zone that the nodemask and cpuset both allow.
>   */
>  static bool alloc_constraints_unreachable(gfp_t gfp,
>  					  const struct alloc_context *ac)
>  {
> -	bool private_zlist;
> +	bool private_zlist, private_node;
>  	struct zoneref *z;
>  	struct zone *zone;
> =20
>  	private_zlist =3D ac->alloc_flags & ALLOC_ZONELIST_PRIVATE;
> +	private_node =3D ac->nodemask &&
> +		       nodes_intersects(*ac->nodemask,
> +					node_states[N_MEMORY_PRIVATE]);

[Severity: Medium]
Should unreachable non-private MPOL_BIND nodemasks be filtered up front in
policy_nodemask() and policy_mbind_nodemask() instead of only falling back =
in
the page-allocator slowpath?

Because private nodes remain in current->mems_allowed,
cpuset_nodemask_valid_mems_allowed() still succeeds for an unrebound shared
policy (such as shmem or tmpfs) naming an allowed private node and a
cpuset-excluded common node.

first_zones_zonelist() then returns the excluded common node, so every page
fault runs full direct reclaim and PSI/ALLOCSTALL accounting before
check_retry_cpuset_zonelist() finally drops ac->nodemask.

Under !CONFIG_CPUSETS, dequeue_hugetlb_folio_nodemask() and
policy_mbind_nodemask() never call alloc_constraints_unreachable(), so
HugeTLB faults and reservations fail despite available common hugepages.
alloc_pages_bulk_noprof() also degrades to single-page slowpath allocations.

Filtering non-private MPOL_BIND policies against node_states[N_MEMORY_COMMO=
N]
intersected with current->mems_allowed in policy_nodemask() and
policy_mbind_nodemask() would avoid returning unreachable masks to these
callers.

[ ... ]

> -	if (!private_zlist)
> +	if (!private_zlist && !private_node)
>  		return cpusets_enabled() && ac->nodemask &&
>  		       !cpuset_nodemask_valid_mems_allowed(ac->nodemask);

[Severity: High]
Can a bind policy naming both a common ZONE_MOVABLE-only node and a private
ZONE_NORMAL node still livelock on non-movable allocations?

When a private node is onlined into ZONE_NORMAL, online_pages() omits it fr=
om
ZONELIST_FALLBACK but still sets N_NORMAL_MEMORY (aliased to N_HIGH_MEMORY =
on
64-bit !CONFIG_HIGHMEM).  apply_policy_zone() checks N_HIGH_MEMORY without
N_MEMORY_COMMON, so GFP_KERNEL and GFP_PGTABLE_USER still get this nodemask.

In __alloc_pages_slowpath(), first_zones_zonelist() finds no zone at or bel=
ow
ZONE_NORMAL and jumps to nopage:.  alloc_constraints_unreachable() then sca=
ns
up to MAX_NR_ZONES - 1 instead of ac->highest_zoneidx:

mm/page_alloc.c:alloc_constraints_unreachable() {
	...
	for_each_zone_zonelist_nodemask(zone, z, ac->zonelist, MAX_NR_ZONES - 1,
					ac->nodemask) {
		if (!cpusets_enabled() ||
		    node_isset(zone_to_nid(zone), cpuset_current_mems_allowed))
			return false;
	}
	...
}

This matches the common node's ZONE_MOVABLE and returns false without
dropping ac->nodemask.  GFP_PGTABLE_USER faults then retry infinitely, and
GFP_KERNEL | __GFP_NOFAIL allocations enter __alloc_pages_may_oom() and
repeatedly OOM-kill unrelated tasks.

> =20
>  	/* A strict local private request keeps its allocation domain. */
> -	if (gfp & __GFP_THISNODE)
> +	if (private_zlist && (gfp & __GFP_THISNODE))
>  		return false;

[Severity: Medium]
Can gating the __GFP_THISNODE check on private_zlist violate MPOL_BIND by
dropping ac->nodemask while keeping ZONELIST_NOFALLBACK?

In alloc_hugetlb_folio_vma() -> alloc_hugetlb_folio_nodemask() (such as
during UFFDIO_COPY), a hugetlb VMA bound to a common node and a private node
while running on a different common node sets __GFP_THISNODE with
ac->zonelist containing only preferred_nid.

alloc_constraints_unreachable() finds no matching zone in
ZONELIST_NOFALLBACK(preferred_nid) and returns true, so
check_retry_cpuset_zonelist() clears ac->nodemask and restarts on the same
single-node zonelist, allocating the hugepage on the excluded local node.

alloc_pool_huge_folio() also passes __GFP_THISNODE with
&node_states[N_MEMORY], causing wasted slowpath restarts on cpuset-excluded
common nodes and private nodes whenever any private node is online.

Keeping if (gfp & __GFP_THISNODE) return false; unconditional avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D45
