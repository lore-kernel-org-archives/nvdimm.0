Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007045;
	b=gcGszDqNOP+SCy41Ky2uH4gaFsmHbn4SXA/SlwWi8XnZMDdyNUP+6F0/lB+ymrm17kKX
	 a8+VZqqGeol1EQ+9Myp7ujUN6E/xVqogXzAn0snATPr+5WBhHx0wfsdO2SkhbRjOjDhJe
	 zdlyO5ajhOwz7VvCsBrUu/fqJAl34plFqSTQBMBM+rak+pX7nvXOAS1LM3h/XXeBHUZlk
	 9/jEGZ7G6GnWMzDmBAlA1J3OQLiAQV8CUyMoCIPFeEOIxqdBWJA0VvCl/HDOJf0vnI7eJ
	 km+egYoNQZR05dOElezZuffBlF9j4X1BV7MQjfeW4Syue9hzOpbK1SS5fUS0gKifUtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ye8zg4NmUCj8pAi13RyZ7S1Y5J5Q0tGo6p6KKdgoTjQ=;
	b=vweGqt+jjVcZXcrH8rwhdXOIQ0IsLWLIueu4VmoeguBkx/H3iXoOwxSJPF4mJ9rXDnz+
	 ZmCwIWIII3QfSoh1m8qKYezRRMQgByntyJhzsDZImiLXnkkTxlKpRsVPkfUemqYTKhKY9
	 W6qBINmw+CVasTkHnuvWhjhoZjU3P+DrgJUV3V1xtArbbRsNrqiMBNxqiGRS5YP1Pp4Cu
	 gg1OhMP4V612ce9B+DDROWKq87gGG1HeH5BRFNZx7sa6loKfIOtSb1LXixrVwifaS6V24
	 +ey5hxCH5yeaKZxop8S2XL1/7HmgnJGcKNj5ukXTq0sz0fHp2XkwyC2h3W9mfKjh5qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9YJ0znX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1200606A31A;
	Fri, 11 Dec 2026 16:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9YJ0znX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA671F01562;
	Fri, 11 Dec 2026 16:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007044;
	bh=ye8zg4NmUCj8pAi13RyZ7S1Y5J5Q0tGo6p6KKdgoTjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d9YJ0znXfD1zMPKNMHY5ta80ViiNd6VQ5HlUsQBdO3/hp/TtkWCQ9VRdxpLFEzor1
	 x+531MG0YQP20GWEBpSvVGCRZJpa3j/4RcqllFb3xdzEZ/TycPl/e+KVpXI/0Kw08n
	 0jvFozrHeI6Y+QNpSbNLw2DXInOXus5ouPgCbp+Yo8Wio95HdLsDssls+Vl/kKvgci
	 VOtK0zLAoDZyPB7pCgdBxpOvOVBL/2xnar9ALOAJf3bvbB0aaa8ntYmgTNPu/yw/2E
	 G0o7e40tKHwBjpLnlNPSROKubhZS19v0TvM0fmlb+dVxF6ro2ZpN8LUFBbEobuJhdr
	 VmQ8vU67kqP1Q==
Message-ID: <sashiko-outbox-263978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 47/65] mm/compaction: restrict compaction to
 N_MEMORY_COMPACTION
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
In-Reply-To: <20261211-private-numa-nodes-v7-47-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-47-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 16:37:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/compaction: race in compact_store() causes spurious
  -EOPNOTSUPP
--

commit eaf1b168eaec7298691eac5a0acdbd9f3ec630da
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/compaction: restrict compaction to N_MEMORY_COMPACTION

This commit updates compaction paths (compact_nodes(), proactive
compaction, kcompactd startup, and nodeN/compact) to check
N_MEMORY_COMPACTION instead of N_MEMORY_COMMON or N_MEMORY_PRIVATE.

> diff --git a/mm/compaction.c b/mm/compaction.c
> index d59e9aa831ee1..5bd2cc67555e7 100644
> --- a/mm/compaction.c
> +++ b/mm/compaction.c

[ ... ]

> @@ -3028,7 +3028,8 @@ static ssize_t compact_store(struct device *dev,
>  	int nid =3D dev->id;
> =20
>  	if (nid >=3D 0 && nid < nr_node_ids && node_online(nid)) {
> -		if (node_state(nid, N_MEMORY_PRIVATE))
> +		if (node_state(nid, N_MEMORY) &&
> +		    !node_state(nid, N_MEMORY_COMPACTION))
>  			return -EOPNOTSUPP;
> =20
>  		/* Flush pending updates to the LRU lists */

[Severity: Medium]
Can this two-bitmap check race with memory hotplug and return a spurious
-EOPNOTSUPP for a common memory node or a compaction-enabled private node?

compact_store() runs without mem_hotplug_lock, while
node_set_memory_state() sets N_MEMORY before N_MEMORY_COMPACTION in
preemptible context:

CPU0                              CPU1
online_pages()
  node_set_memory_state()
    node_set_state(..., N_MEMORY)
                                  compact_store()
                                    node_state(..., N_MEMORY) -> true
                                    node_state(..., N_MEMORY_COMPACTION)
                                      -> false
                                    return -EOPNOTSUPP  <-- spurious
    node_set_state(...,
      N_MEMORY_COMPACTION)

The same transient window occurs during offline_pages(), where
node_clear_memory_state() clears N_MEMORY_COMPACTION before N_MEMORY.

Taking get_online_mems() in compact_store() would ABBA deadlock with
try_remove_memory() -> try_offline_node() -> compaction_unregister_node(),
so checking a single consistently updated state such as
NODE_DATA(nid)->memory_features would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D47
