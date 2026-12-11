Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976472;
	b=cDG1WpKYUkXWhiC34dGu4ES4lHJaMq5JKU5GSze98OC4qZ2aGFhNRNH57s8tOt8MOlal
	 ODTS9fv4aZtO+YlRnjoH21f1qheuRbUQYeU7ckDaVtOXmuzbv8gvLuChliqTxEGUhZd0y
	 ehNWea/nhAx1bK5fD8wog4UZvUohciMMpM3WfofmvaXJx0d5is3vKCvo1BHLSETcXx4J6
	 nK8/njFugCQa6/toG7iypwLFw0+CS1C/fx+3SKpO7maVJbOHDWKckoHHih+89EfCRup9c
	 rxSq2UhftYR3AZCf8kx2biwzJJIbIZWBYodkF4A2ppGlhU73nUIx/7TolcEzcKBvt7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SI7J9YjtSpd67wpVhRBgZRDinFzTntU9FK0ZB2TrKhk=;
	b=yJWC7LrL6GpXrT3yRGzdOy8F5W/L7We6Z6H2tsc9wnUW46pghmHJ12YlRXozZ6oZ0HE6
	 K/0AcPvgPDnOasQrTBpHRm4RUUdGuNC9/VydjKqK9t85qgGOMkUgOHvr/hPEF1tNC/yb1
	 p1Mog+t/MK8BQI6U56tVl2R4d7+NXxT655IOD88ClLpfEmIVQdu/9KAXYaWZ3LxBHSqLe
	 zbznZgFCPSf0TSrXCJNifo4yWpsjJjfaFguh/EoND9Q3w+v4JGTIcEQ8ZDJZOJugoH9GC
	 3DMi8l1K+A8CHjGOJR7egCo/VX4R3ychEHO8uFlD7dFDG3n5Kwxb0t5wGn5QE+DWi+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CerRzJfO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B31F606A31A;
	Fri, 11 Dec 2026 08:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CerRzJfO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A80F1F0093B;
	Fri, 11 Dec 2026 08:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976471;
	bh=SI7J9YjtSpd67wpVhRBgZRDinFzTntU9FK0ZB2TrKhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CerRzJfOY76eXLA7141EKLOEhB/VuOo3AOwGfD2+4CH1HdlQwSdXsxvrV7On4RtAI
	 ETI+erODsCG1tsrfNt5iU4hHyrSMj4vxwlpZESXQPcAHXnhPpGjiIWWdPmg4ZPZH1L
	 bsp0WS4QIXoWhnvdDITS8sVLEaXwpoCiXt5Kd8iomwJXuNjS9zdUwQp2xizT65g42a
	 YSoxLLgffI6h2x2JvzHzAFy0iJMAjZcXHdCdsyZknc0xIUt7wfW78i4S+3AoY5tuQh
	 UWtEZriqiZmNeq/tC1Cfsp4vN9Nsl3RaXRKVpBt3l0GcRjefUQQVYBvAXU3SNUj37c
	 UVl55/9q6xjDQ==
Message-ID: <sashiko-outbox-262844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/65] mm/memory-tiers: restrict demotion topology to
 common memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-7-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-7-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 08:07:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/memory-tiers: disable_all_demotion_targets() leaves stale
  targets
--

commit 33f7400f1ecc9cc967c1e690641593adf73b2a18
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/memory-tiers: restrict demotion topology to common memory

This commit restricts memory tier assignment, demotion target calculation,
and the default DRAM performance reference in mm/memory-tiers.c to
N_MEMORY_COMMON nodes instead of all N_MEMORY nodes.

> diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
> index 8eda313cf6192..2bf156cb617b4 100644
> --- a/mm/memory-tiers.c
> +++ b/mm/memory-tiers.c

[ ... ]

> @@ -550,7 +551,7 @@ static struct memory_tier *set_node_memory_tier(int n=
ode)
> =20
>  	lockdep_assert_held_once(&memory_tier_lock);
> =20
> -	if (!node_state(node, N_MEMORY))
> +	if (!node_state(node, N_MEMORY_COMMON))
>  		return ERR_PTR(-EINVAL);
> =20
>  	mt_calc_adistance(node, &adist);

[Severity: Medium]
Can a node that unplugs and returns outside N_MEMORY_COMMON still retain
stale targets in node_demotion[node].preferred?

offline_pages() calls node_clear_memory_state() (clearing N_MEMORY) before
firing NODE_REMOVED_LAST_MEMORY.  In memtier_hotplug_callback(),
clear_node_memory_tier() leaves node_demotion[node].preferred untouched,
and disable_all_demotion_targets() only iterates N_MEMORY, skipping it.

Previously, re-onlining the node ran set_node_memory_tier() and
establish_demotion_targets(), wiping the old mask.  With this change,
returning outside N_MEMORY_COMMON makes set_node_memory_tier() return
-EINVAL, so memtier_hotplug_callback() skips establish_demotion_targets().

Although demote_folio_list() currently exits early when pgdat->memtier is
NULL, next_demotion_node() reads node_demotion[node].preferred directly
and would return stale targets for a non-empty allowed_mask.  Resetting
all possible nodes in disable_all_demotion_targets() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D7
