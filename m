Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997290;
	b=dfKRmqbVXLlAjRbhsvZmxVBwf4jRfR2bimD8epoyoqZeMTLWS4XO6h4zSRX3CvzKRDuH
	 0JFA3dcIp2EW605eeM/ohmJpdh18H/vhA7/za7tjDrH7Rh042tYYODsbIehRm9eMJGMON
	 UxcIKBlEqREJ5cQ3PQhrW2fVqXJMHjQNHFoM+wVMAgA+Kwm8SIwP5gvriQivJCtM+XSwx
	 glCQlLRqi10g+17To0OiL1tfdUv3JCC62gwPxJ2wYhw8yqpTcaW51C8yqeyIsUwsmMoDr
	 at1HgclKbPaaRAjZMy8lEPHaO37Yr5nBbO96Jveb/pDthWEiYmmS+XFW+8RlXWzpWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PbHorRWId7DEWqGE58pYDu08Pt3XVfofISlM1bRNhaY=;
	b=VdJaxGKsMkeGBnUEP+WTih1QJUN1hmZ1N4YhjO7pn2uWLS3B+Zgs6/4DHa2RQxHt9skM
	 o5e4pXf3+5CQtUWs1H4KJL9A9RBW/fbgjZXeHsKboWtdybRItSnT1ysI9nJxn/qY3rw2Z
	 y81ZjPs8zHO7Mke1iVT7MxAW5XMQHZF9gKt+f826+B18/3xRc0pz8ZwZB1L/Ambnjk14p
	 d5zVK/tLCjaRJs7eu4D/ajF/ldLU+8BTfW4g3SGu8efYt/Wg0M3G+zb1Y6yeWidCH67NZ
	 QnX/AwDZ6y+xhatYSYWrJcMv2rxUHWZVe1e/mCIpGyEgo11kdlk/8NvRJF5vdfikuMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myFnIgSy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598F0606A325;
	Fri, 11 Dec 2026 13:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myFnIgSy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D48E51F0093B;
	Fri, 11 Dec 2026 13:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997289;
	bh=PbHorRWId7DEWqGE58pYDu08Pt3XVfofISlM1bRNhaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=myFnIgSyVedlbCa+b2egHAo2SYQZfNvqPfu8PJ18mPDhW+AnEuGPAjcq2JTK+dsiq
	 62MfbAgpOkV3S7KKWpMxOeKhiVlo5fnxXVwsNRd9eenQozL3aUSw2ZTTzE7cemE0Jd
	 vd5mT8KMfj+GXR16+4CcjlXXcSxLNw+VkfviCYoWBrw+mx3vIz+j/i8tJAlDrizXXi
	 SBTe5oysNrZ0Lp56ULp+CxbnO9GrR4ggRCJE9yu+jc51U0E2YlUQUbdoRwDXindIIo
	 80wHhfFLJ3OhHG3jZUlk3EOFjWkSfgWPtyTpF4gdqKEHzHipAVlM46+v6unVUmsO27
	 iZeF2Agxp4Zvg==
Message-ID: <sashiko-outbox-263571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 36/65] mm/mempolicy: keep private nodes out of
 migrate_pages() destinations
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
In-Reply-To: <20261211-private-numa-nodes-v7-36-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-36-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 13:54:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/mempolicy: kernel_migrate_pages() leaves private nodes in
  old mask
--

commit a077a3a6522e40b20e10dfdf9b54058a9042cc7c
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/mempolicy: keep private nodes out of migrate_pages() destinations

This commit removes private memory nodes from the destination nodemask in
kernel_migrate_pages() before calling do_migrate_pages(), returning -EINVAL
if no destination nodes remain.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index bc8c07bf540ce..1e3a39e2cced4 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1962,6 +1962,8 @@ static int kernel_migrate_pages(pid_t pid, unsigned=
 long maxnode,
>  	}
> =20
>  	task_nodes =3D cpuset_mems_allowed(current);
> +	/* Private memory is not a migration destination. */
> +	nodes_andnot(task_nodes, task_nodes, node_states[N_MEMORY_PRIVATE]);
>  	if (!nodes_and(*new, *new, task_nodes))
>  		goto out_put;

[Severity: Medium]
Should private nodes also be stripped from *old before calling
do_migrate_pages()?

Leaving N_MEMORY_PRIVATE in *old while stripping it from *new shifts node
weights and ordinal positions in node_remap().  With private node 1 and
common nodes 0, 2, 3, migrating {0,1,2} to {0,1,3} trims *new to {0,3} and
remaps node 2 to node 0 instead of node 3, leaving node 3 empty.

Each private node left in *old also causes a wasted full-mm page-table walk
in migrate_to_node() -> queue_pages_range(), since queue_folios_pmd() and
queue_folios_pte_range() skip non-common folios.  cpuset_migrate_mm()
strips N_MEMORY_PRIVATE from both from and to to avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D36
