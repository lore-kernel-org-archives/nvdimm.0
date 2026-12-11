Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975619;
	b=pdhr4hiO/HywqfnmDLAZLvqNWgXGUGJXrqrrNTy3+4Fqnv88U9gVePCGwvMs5Gezcvni
	 +prMxFBXmum+01dxQK5asmURaUGuIL59Kag3RQqtz5MRDM1UZVcdouznWmsVSHqlIyRuI
	 bmtXOklHDl/dKo32mtL3tndrA/ujcZtu4hkw7IRQgEwE1+3QlF9uK43XlGkRpwigXkvKM
	 g/hhmQIZcJzW0PxTdM2Kz/dAHmUVg1ZFBLXAsG6GBXa60LRpeZk8hG844TqIdxgFkilhh
	 D/CRf1mOPYGTlXSFS2oyVcTilykifFxV3B7mA1FLdxwsHnQFvGUrOKa5h4jE6QHH3SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975619;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zAHktWkoP3Qam3h1aK/q7/Jv/0erWIyrwBc1zZe83hs=;
	b=U9BTNU4+/HI0U3dyfXu+sGRJlp11oNiaYYQ6TaElfmDttPtZsKuXgEKOeZWdGqCZTjgY
	 0xRg8f8IrdyOfcKAExtt4PHegMWzbZncM7o6qHDsfim5aSPCVOKUreDicazn8+fb+f8vO
	 BHcQZUqTQ2XH2OjLN4CQEZ3sGml/v5p62iDr2z8ZO4rA8nFH8yPLsLHFZtBvaJN9v2+lI
	 P3eQVTxNbBdM7bIhGuHkDeqNS8aCEoBEKuuHT3IllQIFXURH0JBDGImovOYpDWZYIgWXo
	 37B8m9YrQ+dAkqAC1khJx2lATC9MlL9FsdczCZrJgSyIIiOkzdAPMdTKGf738rtPJlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTFtaW1i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28E9606A32E;
	Fri, 11 Dec 2026 07:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTFtaW1i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F571F0092B;
	Fri, 11 Dec 2026 07:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796975618;
	bh=zAHktWkoP3Qam3h1aK/q7/Jv/0erWIyrwBc1zZe83hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NTFtaW1iC+WQzpIrLSYjKqZ1rchzU7hslcUFAm5wwdF5L4CfV//rCDVbHBUWKJMAh
	 SXZdUoWtdcDwnAOWLFpR75sX7/UDWkwP467zoSAwLjU9UgAgU7DzrRaxsPkDHZovbs
	 VTJ94Q6yQKrE1Be2LeEr38zdv2gzH05ZAhq1QKVZr+hA6D3COjYSQ5Vo28AGZWtRMi
	 TuJpPkt+u7pdMAiAzpC+QJBzJdAHlIv73HW2vzp1N+PjFIYfn7RJt+4/RsAzozu6D7
	 fpi3qap2SqNcGoeFA8QVS85NB3o2giPQvPQZLhoPlYk53D+FUkFcs6REF7HiaVQaBW
	 SHS7UN0Kcd49A==
Message-ID: <sashiko-outbox-262819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/65] mm/mempolicy: keep interleave and tmpfs mount
 policies on common memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-5-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-5-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 07:53:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: unbounded relative nodelist in mpol_parse_str() corrupts
  mpol_to_str()
- [Medium] mm/mempolicy: do_mbind() passes unfiltered nmask to
  queue_pages_range()
--

commit 4612247dcec993fcd7fe49d2290b157491d72e50
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/mempolicy: keep interleave and tmpfs mount policies on common memory

This commit restricts boot interleave policies, weighted interleave sysfs
entries, mpol_set_nodemask(), and tmpfs mpol=3D nodelists to N_MEMORY_COMMON
so private nodes are excluded from ordinary memory policy nodemasks.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 03974f08d3ae4..0bd4a02f4393c 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c

[ ... ]

> @@ -439,9 +439,15 @@ static int mpol_set_nodemask(struct mempolicy *pol,
>  	if (!pol || pol->mode =3D=3D MPOL_LOCAL)
>  		return 0;
> =20
> -	/* Check N_MEMORY */
> +	/* Check N_MEMORY_COMMON */
>  	nodes_and(nsc->mask1,
> -		  cpuset_current_mems_allowed, node_states[N_MEMORY]);
> +		  cpuset_current_mems_allowed, node_states[N_MEMORY_COMMON]);
> +	/*
> +	 * Memory hot-remove can leave the cpuset with no common node for a
> +	 * moment. A relative mask cannot be folded onto an empty set.
> +	 */
> +	if (nodes_empty(nsc->mask1))
> +		return -EINVAL;

[Severity: Medium]
Does do_mbind() still pass the unfiltered user nmask to queue_pages_range()
after mpol_set_nodemask() strips private nodes from new->nodes?

Before this change, N_MEMORY could only drop memoryless nodes, which cannot
hold mapped folios. With N_MEMORY_COMMON, mpol_set_nodemask() strips private
nodes into new->nodes without updating nmask, and do_mbind() still passes
that unfiltered nmask to queue_pages_range().

Because queue_folio_required() tests folio_nid(folio) against qp->nmask with
MPOL_MF_INVERT, folios on a stripped private node are skipped. An mbind()
with MPOL_BIND across a common and private node and MPOL_MF_MOVE |
MPOL_MF_STRICT leaves folios stranded on the private node and returns 0.

Passing (new && new->mode !=3D MPOL_LOCAL) ? &new->nodes : nmask to
queue_pages_range() would align migration with the effective policy nodemas=
k.

[ ... ]

> @@ -3545,6 +3549,11 @@ int mpol_parse_str(char *str, struct mempolicy **m=
pol)
>  			goto out;
>  	}
> =20
> +	/* A relative nodelist names positions in the allowed set, not nodes. */
> +	if (nodelist && !(mode_flags & MPOL_F_RELATIVE_NODES) &&
> +	    !nodes_subset(nodes, node_states[N_MEMORY_COMMON]))
> +		goto out;
> +
>  	new =3D mpol_new(mode, mode_flags, &nodes);
>  	if (IS_ERR(new))
>  		goto out;

[Severity: Medium]
Can skipping the subset check for MPOL_F_RELATIVE_NODES cause mpol_to_str()
to emit a malformed mount option?

Previously, nodes_subset(nodes, node_states[N_MEMORY]) bounded every parsed
bit to < nr_node_ids. With that check skipped for relative policies,
nodelist_parse() accepts any bit below MAX_NUMNODES and mpol_parse_str()
stores the mask directly in new->nodes.

In mpol_to_str(), !nodes_empty(nodes) tests MAX_NUMNODES bits while
nodemask_pr_args(&nodes) caps %*pbl formatting at nr_node_ids bits via
__nodemask_pr_numnodes().

Mounting tmpfs with a relative nodelist whose positions are all >=3D
nr_node_ids succeeds, but reading /proc/mounts emits a trailing colon with
an empty nodelist (for example mpol=3Dbind=3Drelative:), which fails on rem=
ount.
Mixed lists silently drop positions >=3D nr_node_ids.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D5
