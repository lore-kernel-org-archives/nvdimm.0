Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991989;
	b=J+2aqw9fISOgneZSqUuMzTg7zXNwn6J/9PGH4oBY5vOmAJ0w1fkc3VtX78CZawsdx+47
	 R6MjMbg31+W/TU4jTi36qL7QWpbLHB4Y7EyPWmNNOCB95Zm7ihqieImT8zNQFwUy3iR8F
	 E+1e6NlSn3OOQgDFEfFomsr7CCImijjlc4cspgIF0FpmZmsLjpUOiPc6pDJBwOCTbYNxc
	 fJjTZxk1fbAW8wPqvTfSBzZ8MOjJaXWoMyBTQiKCjSsQ49Y+r5qYPIbxtz/E9gX2SgWW/
	 S5Xp4jgTuI5EyEOdMjhE40vruSTUbsWQZW5iRhNP9BW+PBGDfA4POqPL8lWDf5Q9SgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c0kwZyiZo33EvbsakJFa1CZzu7UseXeWwohsGqHhvFY=;
	b=bSItv0XrqT5NgMeCiOUU/1p+jHMtFNygfDbTS77cyRzMqcCzO8FFYFynsq7tOPzQ1Ju1
	 gdI5x32ktUzvbhKSpuRecCUb0E3Tcmd9UDMK44N3WfuNRu+L12jp3gFGEjqd5Kp8boxtQ
	 RgDP3owmawo8p0EMtkuZfLcWwLJ3SakVzeO0d2MkohUf7AYWyI1BEMWIdJD15zPbAp08x
	 AkC1e6UcWMcW8P9fWBNoHRgP269Eqy+hq6tDUgMgS5k5Rpl0DJ69mU9Quusee/8N3csGD
	 0+jzz4G1BShY26yV/ZgjE+1ztm9oIf4iq9W/7QMfldPoMxdMbzuysPs0EbBfDN7eg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OB+V6Idj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E31606A31A;
	Fri, 11 Dec 2026 12:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OB+V6Idj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F02E1F0092B;
	Fri, 11 Dec 2026 12:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991989;
	bh=c0kwZyiZo33EvbsakJFa1CZzu7UseXeWwohsGqHhvFY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OB+V6IdjMrEyLiKUGP3a3MCz7vyAtxib38cjAMRRBBbE3C96F6wG4Azo24OnJK1e9
	 qopV4aYkUKqpN6DEmjJ3qJedly6EJCJX2YuFBEZxGy0ttL+BMY7ZSRbIgQjNbzPOc/
	 RJhyfnVYWe5WeyxhjDfTAcghjiY2kqU1WvmgRSXSn9Z1UBXF4aAaWy90/K6nYqF5HC
	 eyrFJ+ivqNfio9Uh6ogYtZ2li4KGcDEEn17rdT9+3ieOl4VQq0DU/oMGsO0SafBijb
	 EW6oE6wMnDq7o8ugcKqxYt4cblF+VNfFXFBjrUUfBevMw75AaQH++32c7Qk9De0lve
	 Xi/1+D/usEdhg==
Message-ID: <sashiko-outbox-263383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 30/65] mm: keep private memory out of the system
 memory totals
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
In-Reply-To: <20261211-private-numa-nodes-v7-30-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-30-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 12:26:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: nr_free_pages() and common_file_pages() scan all NUMA
  zones unconditionally
--

commit 5db96cc3ccf78fa939fe69cd1a75ad9ecd26b4c7
Author: Gregory Price (Meta) <gourry@gourry.net>

mm: keep private memory out of the system memory totals

This commit excludes private memory nodes from totalram_pages(),
nr_free_pages(), and MemAvailable's file pagecache count, and switches
several direct NR_FREE_PAGES readers over to nr_free_pages().

> diff --git a/mm/show_mem.c b/mm/show_mem.c
> index b938cbcd774a1..1ff750df3df35 100644
> --- a/mm/show_mem.c
> +++ b/mm/show_mem.c
> @@ -30,6 +30,24 @@ static inline void show_node(struct zone *zone)
>  		printk("Node %d ", zone_to_nid(zone));
>  }
> =20
> +/* File LRU pages on common nodes, whose reclaim frees common memory. */
> +static unsigned long common_file_pages(void)
> +{
> +	unsigned long nr =3D 0;
> +	int nid;
> +
> +	if (!IS_ENABLED(CONFIG_NUMA))
> +		return global_node_page_state(NR_ACTIVE_FILE) +
> +		       global_node_page_state(NR_INACTIVE_FILE);
> +
> +	for_each_online_node(nid) {
> +		if (!node_memory_is_private(nid))
> +			nr +=3D node_page_state(NODE_DATA(nid), NR_ACTIVE_FILE) +
> +			      node_page_state(NODE_DATA(nid), NR_INACTIVE_FILE);
> +	}
> +	return nr;
> +}
> +

[ ... ]

> @@ -73,11 +90,27 @@ long si_mem_available(void)
>  }
>  EXPORT_SYMBOL_GPL(si_mem_available);
> =20
> +/* Free pages of common memory, the memory totalram_pages() counts. */
> +unsigned long nr_free_pages(void)
> +{
> +	unsigned long nr =3D 0;
> +	int nid;
> +
> +	if (!IS_ENABLED(CONFIG_NUMA))
> +		return global_zone_page_state(NR_FREE_PAGES);
> +
> +	for_each_online_node(nid) {
> +		if (!node_memory_is_private(nid))
> +			nr +=3D sum_zone_node_page_state(nid, NR_FREE_PAGES);
> +	}
> +	return nr;
> +}

[Severity: Medium]
Can nr_free_pages() and common_file_pages() keep an O(1) fast path when no
private memory nodes exist?

Previously, nr_free_pages() was an inline read of
global_zone_page_state(NR_FREE_PAGES), and si_mem_available() read the glob=
al
file LRU counters directly.  On every CONFIG_NUMA kernel, nr_free_pages() n=
ow
walks all online nodes and MAX_NR_ZONES zones via sum_zone_node_page_state(=
).

Because global_dirtyable_memory() now calls nr_free_pages(), buffered-write
dirty throttling hits this O(nodes * MAX_NR_ZONES) scan via
balance_dirty_pages() -> balance_domain_limits() -> domain_dirty_avail() ->
global_dirtyable_memory(), adding cross-node overhead on large NUMA systems.

common_file_pages() similarly walks all online nodes in si_mem_available().
A static branch enabled only when a private memory node is online would keep
the O(1) global vmstat reads in the common case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D30
