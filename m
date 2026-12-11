Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996221;
	b=tuOaocOiMMBTYwtlYzzu+EHdzmF272rexddFKhznsY+JUXwDCSs2mhXUSmtQyU/rSg0e
	 rOAA3Rg/QEeIktD6xj5ucC/1zFDmTMY26gV3r2QCwSwSDHZsxuv99v/096Pi10S86VaWR
	 KuQD2Sx3Z1AWX5w3I/8SLOIUmnvhURc8+wZSiWCXFpUttXNYhUxR5ipvxIcKvVVf+nYX5
	 W0h4Qfm+Q+JQPKMKu/joz63H3T4EBFrz2ghEsgcWjBcVGo5BBxfIj0EG6LIAIfeSAYT3S
	 EPf8K5weBHBRikDfp4j1pVbsprEO7xC8FUZKxqa1UEY3CMFVgyWJ/rc8siDUw5fz4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996221;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iCWZOoVWOGX2QArRuWEIg0iWuEd9fM/Z5wRhtlszQ8o=;
	b=X0z9hxylUGoanz8MJmCRAFcls+Y5zgWR+7Qfkxb2paWmj4+HBHUUl2ylyX7PbmykQarV
	 fu+6LvDFCRgeuRferCCxM/fmn2axwZO9Oa7OqWCUrmBCcsc6r061OIfCyc3mnMRSTwXYJ
	 7T740pUtyOHnOWxbhEaVZdaoTuFqyVfqYlPlgZkxaiDM2ya07OD4f4i7g8JjiNFYhaZ70
	 NH1effbsgYkNFLIsdWJDRSavTI+CyFfuep0MJJAo9D1MNZ1oakaDXSanjxl/w6JYqIfZU
	 MxPXuCEh3oUErS/eA+oJBnIE6WiX0RRNPwbHsLe7dcpw6TS+vv8w8Q6M7A2O1XIumng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYu4S9Iu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3908F606A682;
	Fri, 11 Dec 2026 13:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYu4S9Iu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98ACD1F0092B;
	Fri, 11 Dec 2026 13:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996220;
	bh=iCWZOoVWOGX2QArRuWEIg0iWuEd9fM/Z5wRhtlszQ8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fYu4S9Iu7B8IRS1Y67vL8TI+hHSla82c+Kx+jsmP+VvvhaJRNYlwzHuGe5k1upfjF
	 eplvPIJDo3P7XdOVO/srXuqjwp2SbqAJRKqCL9jQUuUwIhcy0zp7ueM5QgHwNt8jxV
	 1TCcJ6cHQV/hLbbEd8NiEHrVPADbjlcDQzg+qTZtkutY5LionK/d5t+nCy9WuPRE41
	 Ovch7wz2H/Z7avRvkEqwdGDIrplWYta8pskDu9/+G/iB/xyAuaisWZTt/UvULmZ6qC
	 951cVG3ldCPasXolBgXQrzus7LVPK5HNYMOMiWX73eKJGD5RLDIC331b7iUD7atmH+
	 PoKNHq9iG31wA==
Message-ID: <sashiko-outbox-263530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 35/65] mm/mempolicy: don't rebind policies onto
 private nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-35-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-35-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 13:36:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/mempolicy: mpol_rebindable_mems() misses offlining private
  nodes
--

commit 6625d4e410249a3cbe91b5887aaccfd78a53f18d
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/mempolicy: don't rebind policies onto private nodes

This commit excludes private nodes from the nodemask used when recording
the remap base in mpol_set_nodemask() and when rebinding policies in
mpol_rebind_policy().

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 0e06273efd80b..bc8c07bf540ce 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -418,6 +418,18 @@ static int mpol_new_preferred(struct mempolicy *pol,=
 const nodemask_t *nodes)
>  	return 0;
>  }
> =20
> +/*
> + * Policies are rebound over the cpuset's nodes other than private ones.=
 A node
> + * removed since the remap base was recorded keeps its position.
> + */
> +static void mpol_rebindable_mems(nodemask_t *dst, const nodemask_t *node=
s)
> +{
> +	nodes_andnot(*dst, *nodes, node_states[N_MEMORY_PRIVATE]);
> +	/* Cpusets keep common memory in every effective mask. */
> +	if (WARN_ON_ONCE(nodes_empty(*dst)))
> +		*dst =3D *nodes;
> +}

[Severity: Medium]
Can mpol_rebindable_mems() fail to strip a private node that is being
offlined?

In offline_pages(), node_clear_memory_state() clears N_MEMORY_PRIVATE
before build_all_zonelists(), kcompactd_stop(), kswapd_stop(), and
node_notify(NODE_REMOVED_LAST_MEMORY) update cpusets.  Until cpusets catch
up, nodes_andnot() against N_MEMORY_PRIVATE leaves the private node set.

With common nodes 0 and 2 and private node 1 being offlined:

CPU0 (offline_pages)              CPU1 (set_mempolicy(MPOL_BIND, {2}))
node_clear_memory_state(1)
  clear N_MEMORY_PRIVATE bit 1
  clear N_MEMORY_COMMON bit 1
build_all_zonelists()
kcompactd_stop() / kswapd_stop()
                                  mpol_set_nodemask()
                                    nsc->mask1 =3D {0, 2}
                                    mpol_rebindable_mems()
                                      cpuset_mems_allowed =3D {0, 1, 2}
                                        <-- keeps offlining private node 1
node_notify(NODE_REMOVED_LAST_MEMORY)
  cpuset_handle_hotplug()
    cpuset_hotplug_update_tasks()
      mpol_rebind_policy(pol, {0, 2})
        nodes_remap({2}, {0,1,2}, {0,2})
          pol->nodes =3D {0}  <-- policy shifted from node 2 to node 0

Because mpol_set_nodemask() records node 1 in pol->w.cpuset_mems_allowed,
the subsequent hotplug rebind sees {0, 1, 2} !=3D {0, 2} and permanently
remaps the policy from common node 2 to common node 0.

In the same window, a concurrent cpuset_attach_task() or update_nodemask()
can also pass a stale effective_mems mask to mpol_rebind_policy() and
rebind a policy onto the offlining private node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D35
