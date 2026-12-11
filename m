Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980568;
	b=EtSvxIt2vJFwfjk+dWcgkzeVePW2d4IlW1kD4OWj4fpU2FujF94o4xAO7uBoZi0ciE7t
	 UocftCoMb2ucUREiEU612BAKZ9WsGWh5DYoplQaz04Ti85jjhGsjwEWMPf38vD6KQ265e
	 lc/QXKuVGKYEcvoIfAXwy/wEhnDZQxQRYUjasadpI1oBMqfA5bVlM3uhE+9ucI7xP2XWZ
	 u7tNvWXOiP/EBNMpWhodrfxp2DyX29ftU8gzEcxGV+GhjOpSV/fpcDC0TJ+SvdaQlpaKD
	 5iXT327P1Yo757vUc9jd3RWHDhhtYb6eQPaks49JAhfj34wv3Iawn0OPCJXSglt3Ntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980568;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FH0Zpqe3qXuwBDOhtq53pc6uo+VRpzUn4zTnXUuEado=;
	b=akVycOXuVC+yhHYNKVWUT/gcH5R+VnSO6JjYWd7IP3H4XwA+yADDRL8KTgTLj/3vjfrF
	 vaKN2H2aoFcEH50Q+NleGhplr4OYXs4bLSLVHzUw1J/osIYmfP+7hQpvGP1MMz7HEZirK
	 clWOoXflBmdf6t6lqM8f+VtTusKlYKuJZuOMjXQpQDfLJ2HOnmsmygjysMLYcsfqc63Uk
	 WF8S8OdQzwjK+xlF9qe6Ox/9Xez7T1Vh121sWQGJ0XpPSuI/ARkXR2tNCTPMG+gMr5yy6
	 WaUb+EZv43o5dNr3wJjYqkpOrUrTqiH/CF3tMrqw95Pt8HrgEBuHoouDhovW3/fZIBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf78RT6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8701B606A31A;
	Fri, 11 Dec 2026 09:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf78RT6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A821F0092B;
	Fri, 11 Dec 2026 09:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980568;
	bh=FH0Zpqe3qXuwBDOhtq53pc6uo+VRpzUn4zTnXUuEado=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nf78RT6xY6FSKlq5k65SYR3dfvfsUkzWDV8RBmpRD+aPDuKbhVKZsY7rz5erZ8aUu
	 o76jFf7pAJw1z6VpCTaA8ohXo3K1W1mc+TCZIQtqUfRzyGRrAY6EmoBf8qEQ7kFeNs
	 JLx+y5Z0NK330f7U9ukBw6+zppl0IPk9QUSaTqPpIHLlghsbGFWjACf8TEKqOv7Aus
	 NMB50lyGPjdUTI3lj9Zoudiu3ojyVHg75IqtgzdJ78Uh2UGIPLnQ2K0W8I5TshITTy
	 9DmFS7MP+/alEMdm/INjjNP0uk5TC4cIY14EhxoXavk2CpckXDdzheyQYlRQXNxHo2
	 yn5xPrfIqY6/w==
Message-ID: <sashiko-outbox-262976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 16/65] mm/oom_kill: compare OOM constraints against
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
In-Reply-To: <20261211-private-numa-nodes-v7-16-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-16-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 09:16:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: mempolicy_in_oom_domain() does not filter by
  N_MEMORY_COMMON
--

commit 78cdc5ab93f3b4c3d195e5941dbab75c5b392e1f
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/oom_kill: compare OOM constraints against common memory

This commit updates constrained_alloc() to compare mempolicy and cpuset
OOM constraints against N_MEMORY_COMMON instead of N_MEMORY, and to sum
constrained capacity only over nodes in N_MEMORY_COMMON.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index 3fb70495f0826..f2d1ad228478f 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -274,9 +274,9 @@ static enum oom_constraint constrained_alloc(struct o=
om_control *oc)
>  	 * get_page_from_freelist().
>  	 */
>  	if (oc->nodemask &&
> -	    !nodes_subset(node_states[N_MEMORY], *oc->nodemask)) {
> +	    !nodes_subset(node_states[N_MEMORY_COMMON], *oc->nodemask)) {
>  		oc->totalpages =3D total_swap_pages;
> -		for_each_node_mask(nid, *oc->nodemask)
> +		for_each_node_mask_state(nid, *oc->nodemask, N_MEMORY_COMMON)
>  			oc->totalpages +=3D node_present_pages(nid);
>  		return CONSTRAINT_MEMORY_POLICY;
>  	}

[Severity: Medium]
Should mempolicy_in_oom_domain() also filter its intersection by
node_states[N_MEMORY_COMMON]?

While constrained_alloc() and later commit "cgroup/cpuset: ignore
private nodes when matching OOM victims" restrict OOM domain checks to
N_MEMORY_COMMON, mempolicy_in_oom_domain() in mm/mempolicy.c still
checks nodes_intersects(mempolicy->nodes, *mask) on the raw nodemasks.

With CONFIG_CPUSETS=3Dn, oom_cpuset_eligible() still uses
mempolicy_in_oom_domain(), while hotplug never rebinds task policies.
If tasks bound to {0, 2} and {1, 2} share node 2 after it becomes
private, an OOM on node 0 can kill the second task without freeing node 0.

Masking the intersection in mempolicy_in_oom_domain() with
node_states[N_MEMORY_COMMON] would keep victim eligibility aligned with
constrained_alloc().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D16
