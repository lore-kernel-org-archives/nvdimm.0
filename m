Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008079;
	b=0yF0MVIQaY6BBOWTW5fHB0PbI9ULeuZjdvRVkOkKLWDytxm3ksljePVzoCkrnmQXYItd
	 3pVb0qRtrfm1XwV8WZR3A7Ph76xoCOtoLtouEwS7q/2hXLQi78wUt4+mgnKo9MHnWPuCD
	 PlrUYGrPFklloxk52hVbElA8Yd3UZa5G4BVNbRb2t/kn7bz+hHCZrP4E519tLyuo8/WtB
	 JKvW2w2imB7fe9zXSMeR31yIzTskewY5g+Zq5FS7RSfHMOmYy7w70rF+N+YMym+4fn22/
	 NZESRn1dfyc2xzP8F3lFg9GHnY4FI8ZhFWiIFjXJJJ0ixrtIUA3BDegS4ufQpDn72rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R6hhYE3eYP7drLsEo93njebR+fSehGcUXouRrw36seU=;
	b=yrYo+eDXD316TnTVhabG8KNNUIIaHw882uRJAnZRW10mHRKXjjo9zCkKRxYAA4n1ugws
	 pO54maQ0+/wmjcAUFjzaTXtcMoz60TlnRV8njGaSPvOSOOBKDPUjYssw+mkyWuUF8kTDe
	 jl/fgoIQK04ay1Il9/ZGZk4l58FpkY10MZWMcTkSvEpRA8RO/AdsZ+mCgZYkXV95tjBPX
	 hnhip3iCja5jdOt3DJay7UMy3LO5W5BO6wgpgnK3we3/wZSyTL3OLK9xfOvsBfuhLqqHC
	 XWV2qrFH71h2LLYnZYp6l0tFwt+s9gKIxesouGcSrHVL8RYslmYasSUwnu3Fo98tfhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhfgOCJl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2319606A331;
	Fri, 11 Dec 2026 16:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhfgOCJl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A2D1F01562;
	Fri, 11 Dec 2026 16:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008079;
	bh=R6hhYE3eYP7drLsEo93njebR+fSehGcUXouRrw36seU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HhfgOCJloqwamfviJH3RvF8At9xF9OWHwnoTejoSZ6wYbIuUpI48B3c7rOYmgh2cg
	 WuLX4DuY0MeNLFAl503urPd0QcBHr04d8ZgDdNcA6p1jMwPEC5sErwj3htJvGtYuRu
	 wxOsXuyPZi6+llqGN/GJGShCs+w0CypKUedZLuOXN6WPnH1cnvvfkxeehuBTzm1arj
	 q6SVbYC0hKFNZ0RgPUt5L8DlxfuyJT6pf4dM6HUEvF60u4yPfWfIF8YLes+xysHDwr
	 oUzrDaqqvbXfD6KZLHEReG7JLjPSgZDQc08e5dRvxL+aMPB2zvcz61E4wozUySh2Zh
	 zATt3LTaOD5yg==
Message-ID: <sashiko-outbox-264019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 49/65] mm/vmscan: keep kswapd's MGLRU OOM kill on
 common nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-49-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-49-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 16:54:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/vmscan: dead per-memcg reclaimability scan in
  lru_gen_age_node()
--

commit 9dedcabb0f4a7a793181bbf4c55fcb5cbe9c0072
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/vmscan: keep kswapd's MGLRU OOM kill on common nodes

This patch restricts kswapd's MGLRU min_ttl OOM kill in
lru_gen_age_node() to nodes in N_MEMORY_COMMON so private memory nodes do
not trigger global OOM kills.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 16e09b04e34f5..86c9589fa08f4 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4578,8 +4578,13 @@ static void lru_gen_age_node(struct pglist_data *p=
gdat, struct scan_control *sc)
>  	 * The main goal is to OOM kill if every generation from all memcgs is
>  	 * younger than min_ttl. However, another possibility is all memcgs are
>  	 * either too small or below min.
> +	 *
> +	 * The kill is global: the victim need not have any memory on this node.
> +	 * A private node is a fixed pool whose exhaustion fails its own
> +	 * allocations instead, so only a common node may OOM kill here.
>  	 */
> -	if (!reclaimable && mutex_trylock(&oom_lock)) {
> +	if (!reclaimable && node_state(pgdat->node_id, N_MEMORY_COMMON) &&
> +	    mutex_trylock(&oom_lock)) {

[Severity: Low]
Should the N_MEMORY_COMMON check also be folded into the initialization of
reclaimable before the mem_cgroup_iter() loop?

Right now reclaimable starts as !min_ttl, so on a private node with
min_ttl_ms set, the loop still calls lruvec_is_reclaimable() on every
memcg while reclaimable stays false, only to discard the result here.

lruvec_is_reclaimable() has no side effects and walks memcg swap margins
and lrugen->nr_pages via lruvec_evictable_size() -> lruvec_gen_size() on
each balance_pgdat() priority pass.  Initializing reclaimable =3D !min_ttl =
||
!node_state(pgdat->node_id, N_MEMORY_COMMON) skips those dead scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D49
