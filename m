Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012629;
	b=oQ6NS+93fnpIwKV8756cp5DdD4xq8dt1/Rd+QEdWSPNwvSUsBN4fB3Ol4RvmYtGAKBBR
	 dBAKcdnQji4BrlpbVvTa4AT6KERNey1N6Ghh7pl0B+CTcnHcSkn7nU7s54aK7ikuklPdW
	 +76Yik8lvCv7naq8yQSqzS6X09tSqBN17+7PPw6wOAq8NPjjjjMO7p/hMesVtRwe2B1Ed
	 FwYAqoR/z0/Mxo7movBYMShWiJNacfjiscqujnzf+BIybYdjAQNGvSUwCeGuzpekNQ8Kk
	 bWPmXDhqB4tglh7Zlg2dK6Zm/bnIQJmOTG/iH3ps2RV1aK5ClEAbAnQ4Fg34VYdGG9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kIMFywqlXSlSSqaiLX+NQewNzvbJYbvbZ2zJ5FDuCQE=;
	b=XgBo6T0zMwRxvt4KfwYcHtWDEzVabaWXe/EACfEptxKnhArZwtJiBoJUAIlOjp3QJ8pf
	 +56KgFIWzNQD3F2X6FrNh4Wp1OwSYk86Etzt0BbjTtBr4NQiZ78WzPVaEMQ4hFgFljloc
	 xhGh6bhluU5GCkjJvAZROM0tuWEvCuxdrETyYX24Cg67ioWKUaryKmFJQB/4AI/cYBzhE
	 Za0PznQCKJFLxCKjDA8M4WCxZUW9fLLrQy4vyVJyLg0WPY1AC+cpr++ivw96qJAYu/6+A
	 8U4vRGkKUMJacZ90CWE090t9/yjXttZD8cmDsvye0abtxDddJMkZwf54RbvHRHdruzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RaciLoEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658B0606A330;
	Fri, 11 Dec 2026 18:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RaciLoEA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31721F01563;
	Fri, 11 Dec 2026 18:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012629;
	bh=kIMFywqlXSlSSqaiLX+NQewNzvbJYbvbZ2zJ5FDuCQE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RaciLoEAeTFzecVbMU6bNEZOF9hI+juPurv5P7+wupjlTFSIVPmSBlKMzKmDgMEjX
	 w6N1sqROeZiGMJUkgI8Dl5xcgZk/FIZzMzP+M+NchTKSwBwU6i31iC+OoTw8SkgyiM
	 QELuwL21GRboj2aIu0BOIeuySIdusDqelLVpqGfMbLsFfTF9tu3YpBw5x+Jwi7n3Jc
	 a4anBPl5XGc8lfoBeeRGsqlxhJYubvsD4X6hLPuBb7M0Iteh3TozIwi7UmbjlGxulT
	 SAKmrKOv+2tLF6ELlZdYbPS8aoMMFZG/q35JWsj7OhBo0ybKgtNq+b8A9NPi77K2Gg
	 HQlGbL/Y7/Ipg==
Message-ID: <sashiko-outbox-264227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 55/65] mm/vmscan: reclaim private nodes for memcg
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
In-Reply-To: <20261211-private-numa-nodes-v7-55-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-55-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 18:10:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: full-struct copy in build_reclaim_zonelist() risks torn
  reads and latency
- [Medium] mm: non-atomic full-struct zonelist copy in
  build_reclaim_zonelist()
--

commit 88966c0b1734a2efe3ddb89be141b3ec2ec01161
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/vmscan: reclaim private nodes for memcg

This commit adds a per-node ZONELIST_RECLAIM zonelist built from
N_MEMORY_RECLAIM and switches memcg reclaim in
try_to_free_mem_cgroup_pages() to walk it so reclaim-capable private
nodes are included.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index a092b719bb705..1db222367a413 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -6093,6 +6097,24 @@ static void update_policy_zone(pg_data_t *pgdat)
>  	}
>  }
> =20
> +static void build_reclaim_zonelist(pg_data_t *pgdat)
> +{
> +	struct zonelist *lists =3D pgdat->node_zonelists;
> +
> +	/*
> +	 * Preserve the exact fallback order when the candidates match: a second
> +	 * build reads the node_load penalties the fallback build just added.
> +	 */
> +	if (nodes_equal(node_states[N_MEMORY_RECLAIM],
> +			node_states[N_MEMORY_COMMON])) {
> +		lists[ZONELIST_RECLAIM] =3D lists[ZONELIST_FALLBACK];
> +		return;
> +	}

[Severity: Medium]
Can this whole-struct assignment to lists[ZONELIST_RECLAIM] tear
zoneref->zone pointers for concurrent memcg reclaimers?

During memory hotplug, online_pages() -> __build_all_zonelists() rebuilds
zonelists in place under write_seqlock_irqsave(&zonelist_update_seq, ...)
without stop_machine().  Concurrently, try_to_free_mem_cgroup_pages()
walks ZONELIST_RECLAIM via shrink_zones() without zonelist_update_seq.

The compiler lowers the struct assignment to memcpy() over
sizeof(struct zonelist) bytes, which does not guarantee atomic pointer
stores (for example, x86_64 __memcpy uses rep movsb under
X86_FEATURE_FSRM).  A concurrent reader can observe a torn zone pointer:

CPU0                                CPU1
online_pages()
  __build_all_zonelists()
    write_seqlock_irqsave(...)
    build_reclaim_zonelist()
      memcpy(&lists[ZONELIST_RECLAIM],
             &lists[ZONELIST_FALLBACK],
             sizeof(struct zonelist))
                                    try_to_free_mem_cgroup_pages()
                                      shrink_zones()
                                        zonelist_zone(z)  <-- torn zone *
                                        zone->zone_pgdat  <-- page fault

In addition, copying the full struct zonelist (up to ~80 KiB per node
with CONFIG_NODES_SHIFT=3D10) copies unused entries past the NULL sentinel
for every possible node with interrupts disabled, extending IRQ-off
latency and allocator stalls on zonelist_update_seq.

Copying only the populated entries up to and including the NULL sentinel
using WRITE_ONCE() on zoneref->zone would avoid both the torn reads and
the unused tail copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D55
