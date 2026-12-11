Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011093;
	b=0koAklMKSz4FzkUiHaX8vhTfg6J/oKuElmh05Q3aBR1jCgHSwwJ90DwzUyCszUTxBeMP
	 cYLPjd72RtnYipHIobCHLIps2xLv2v1DEVS249EPM4sJT7BslQc2wnAcCvQoyc8xfWqCt
	 tK0w/vdzEtEuH6NHjyboqnUKAmc/3JIP8LbHGKj5yxpkex7QJlbrTFq2QBmyFqxMtoG4k
	 NhbhHdHVs95nPtvCXszlEnrzFPPOOhYRS3rH3397Sr3tyWFHQMIwZhLPBdGCJQsMRlX+h
	 5Y4hbiAbrGCNX6DyaKRKHXTl8k6tE8b5GM2fTkT70U9MR6aBN364d+dOHSYaVPPcr8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011093;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vh8hYxBfDpSdKJoDpoAVedW0hFlITipAkOMMuNfls+s=;
	b=Ms+yyFtf8TzUY0BgDQb6ksa7CMJ+6c5oOoSAuo3KHEIQsTlyZ2/2LhKy2Xj9NILSlo4K
	 G+4qkYE4NKAWzgxRELehAfWwxqxiTmBTf0icbj0zjO8gkzEjnv4OI237TWnuOvPCBoRuk
	 pA3WfmFJpkgkwpIEcH16HB04xUeGW+VqMUX1s6VVHNYZwvhxqgk4NNMZLkvDvW2NaCEV5
	 M+fOxDZaFaisVktsMJvsb05TKz4W7SI7GaxhE0Lz0CqZZ2IVDxZbWbQR6RwQkUfoQ9t/F
	 GZBeP1W/wZngOLOSFc0eH9P7buDMl2nwSJblW8jBR7iozsPy2mzfIMbebGcXZyj2eCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaxdwI9J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C68606A681;
	Fri, 11 Dec 2026 17:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaxdwI9J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5D451F01564;
	Fri, 11 Dec 2026 17:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011093;
	bh=Vh8hYxBfDpSdKJoDpoAVedW0hFlITipAkOMMuNfls+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jaxdwI9JlgM6RlzwTHJ3NQaV2FJ860TpNacME/9zeKen6v0PVrNyqKbcZMtiIY2SU
	 Jye6Vk44YNr38qDwAkzoIyC7FA1uedroIY/woX6VaZefD2Jg6U3vMUiNoS/ZbCvr9o
	 U/JkqlBdGj1xsFKkCh40hkbcUWWkTpRu3f38k8QXY+VN41KPHwqtmplKf7Z9VsSqN+
	 Aw4ecb1x/T8a9dzX/xZ/wtE9BrNkiWdGAnpfPyMDdbk6Ksgt8XZYlYx8c7MwFW9ped
	 YqRIobZYa7bsRRlZy+64iZWkg5s3NytkuOju+Q1YCX2ulYXEjPgnBgnw5MQ3lqhFz5
	 NFJtsamDgGR1A==
Message-ID: <sashiko-outbox-264162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 53/65] mm/vmscan: allow explicit reclaim of
 N_MEMORY_RECLAIM nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-53-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-53-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 17:44:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/vmscan: lockless node_state() check in reclaim_store() races
  with hotplug
--

commit 9a5952e8b4eef032d6216340595c7b3a584a22de
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/vmscan: allow explicit reclaim of N_MEMORY_RECLAIM nodes

This commit switches MGLRU's debugfs interface from N_MEMORY_COMMON to
N_MEMORY_RECLAIM and updates nodeN/reclaim to reject nodes that have
N_MEMORY set without N_MEMORY_RECLAIM.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 857d6a66a5d10..d244e51e4fdd2 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -8643,7 +8643,7 @@ static ssize_t reclaim_store(struct device *dev,
>  {
>  	int ret, nid =3D dev->id;
> =20
> -	if (node_state(nid, N_MEMORY_PRIVATE))
> +	if (node_state(nid, N_MEMORY) && !node_state(nid, N_MEMORY_RECLAIM))
>  		return -EOPNOTSUPP;
> =20
>  	ret =3D user_proactive_reclaim((char *)buf, NULL, NODE_DATA(nid));

[Severity: Low]
Can this two-bit node_state() check race with memory hotplug and spuriously
return -EOPNOTSUPP?

reclaim_store() reads N_MEMORY and N_MEMORY_RECLAIM without holding
mem_hotplug_lock.  During first-memory online, node_set_memory_state() sets
N_MEMORY before N_MEMORY_RECLAIM, leaving a window where both conditions
hold on a common or reclaim-capable private node:

CPU0                                 CPU1
online_pages()
  node_set_memory_state()
    node_set_state(nid, N_MEMORY)
                                     reclaim_store()
                                       node_state(nid, N_MEMORY) =3D=3D 1
                                       !node_state(nid, N_MEMORY_RECLAIM)
                                         <-- returns -EOPNOTSUPP
    node_set_state(nid,
                   N_MEMORY_RECLAIM)

The same window occurs during last-memory offline, because
node_clear_memory_state() clears N_MEMORY_RECLAIM before N_MEMORY.  A
concurrent write to nodeN/reclaim can then fail with -EOPNOTSUPP and cause
userspace tooling to treat a reclaim-capable node as unsupported.

Checking !(READ_ONCE(NODE_DATA(nid)->memory_features) &
NODE_MEMORY_FEAT_RECLAIM), as node_memory_is_private() does, would avoid
this multi-bit race without taking get_online_mems().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D53
