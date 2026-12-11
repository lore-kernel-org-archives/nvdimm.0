Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995141;
	b=KK4WU2CNKDttddEFPRyl+wuYoBJfqnIzAi4OnTuXg9qOeZzrDh0Pz2d4UKEwSITP0pEX
	 yN8yIUFr/2LLsAA4wArNIbAx49GpvjoWGcFWzEedVf+4aloJvgC4rs616kNldrUdP3icM
	 FfNwOa89Pk71D+/blbP14GByp6l7uMjOi9Zpn+5NENfuA3lp7dTdofT2fvmwjEqjV4gTT
	 8i2Y+DDCN/k6X/LHd1pRVxgSCUgVcrbvMwvMtrmwoZpx85LjJoTTCxFToPeUZ04Jz0KAr
	 HuP+7c+5GPtmkA4goYu748sHfH+Mn+Y0FwDytsDnPSViuFLgaiK5pgv90LdhVv6eMgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w6ryxGndIu1HreN7MpZA4oAHwxKTRjeoSsPmMWgEq+Q=;
	b=E7+28ZPxEgBZZlbr2Z1imXaLqpw8aZ+GJAERdf3ltl9ekeAhLDqLa/lefrl8jWYQdDRT
	 tcD81CBL6+nhai7BSfEtW933B482+J4//ME9NVZ9QKDQbhfYpQ6+LwDMV5SyyyouksikH
	 kA40YKlVY5Nuqi97N5bxqEEaVquHECOu8wgI/F60daKDZNIcYUGPT1rAU91yR/0eWoChL
	 7+V9WKhyQsBwg/txDGw8cRODfM0a8oeby28P6Vs6xmNhp7d7q0Z8gKYxrjDKN6qGBG8NM
	 zEZfDkjJgUV3zKRzqegzQHSxy1LPHZZusTmSm4POSSFq1QlaI5Lu7ona7QHMQZE+YNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="duXJk/h/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA1D606A31D;
	Fri, 11 Dec 2026 13:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duXJk/h/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3BC71F0093B;
	Fri, 11 Dec 2026 13:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995141;
	bh=w6ryxGndIu1HreN7MpZA4oAHwxKTRjeoSsPmMWgEq+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=duXJk/h/Q5Yl0FSg8qN1MMYZ1afaLaTjup5g3en5XhYZxamxBBe1wx4UbmqLx5AZi
	 Xjo8DNoNhPUJnKGZ6ucNXEfuZng88o901XknzYMp1/4YlGUzn4s4q99pxSqTzqOkYj
	 0onNeVC25SlD7aVWJjnPvMZIiEf2U4WZFQnIPzxNpeD5Y3QK1EKchFDzuzc522jmMs
	 a3qNG482+LwaEvPqoxnl2pekrTp1UeKjvVVW0o+VB3DQHrOgg9lMpxFE34qw9UCGAZ
	 7ngaA9+Uqc/F4pRgaEwLvqanDekXX5a47NNmSXOIKBE0cndLzSoiEcCr1H8frAgV8U
	 bkBuMY1MHQo3w==
Message-ID: <sashiko-outbox-263488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 34/65] cgroup/cpuset: ignore private nodes when
 matching OOM victims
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
In-Reply-To: <20261211-private-numa-nodes-v7-34-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-34-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 13:18:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] cgroup/cpuset: OOM panic on hot-unplug in
  cpuset_mems_allowed_intersects()
--

commit b7733aeaabd7cb7d94773cf01abeff26581dd09b
Author: Gregory Price (Meta) <gourry@gourry.net>

cgroup/cpuset: ignore private nodes when matching OOM victims

This commit restricts cpuset_mems_allowed_intersects() to common memory
nodes so that private nodes shared between cpusets do not make unrelated
tasks eligible as OOM victims.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 8be1a555d16bb..8811ded41f490 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -4647,15 +4647,18 @@ int cpuset_mem_spread_node(void)
>   * @tsk2: pointer to task_struct of some other task.
>   *
>   * Description: Return true if @tsk1's mems_allowed intersects the
> - * mems_allowed of @tsk2.  Used by the OOM killer to determine if
> - * one of the task's memory usage might impact the memory available
> - * to the other.
> + * mems_allowed of @tsk2 on common memory nodes.  Used by the OOM
> + * killer to determine if one of the task's memory usage might impact the
> + * memory available to the other.
>   **/
> =20
>  int cpuset_mems_allowed_intersects(const struct task_struct *tsk1,
>  				   const struct task_struct *tsk2)
>  {
> -	return nodes_intersects(tsk1->mems_allowed, tsk2->mems_allowed);
> +	nodemask_t shared;
> +
> +	nodes_and(shared, tsk1->mems_allowed, tsk2->mems_allowed);
> +	return nodes_intersects(shared, node_states[N_MEMORY_COMMON]);
>  }

[Severity: High]
Can intersecting with node_states[N_MEMORY_COMMON] cause an OOM panic
during memory hot-unplug?

When a cpuset's last common memory node is offlined, offline_pages()
clears it from node_states[N_MEMORY_COMMON] and rebuilds zonelists before
updating tasks' mems_allowed (and cpuset v1 defers migrating tasks out of
an emptied cpuset to a workqueue via cpuset1_hotplug_update_tasks()).

CPU0                              CPU1
offline_pages()
  node_clear_memory_state(node)
  build_all_zonelists(NULL)
  kcompactd_stop() / kswapd_stop()
                                  __alloc_pages_slowpath()
                                    __alloc_pages_may_oom()
                                      out_of_memory()
                                        select_bad_process()
                                          cpuset_mems_allowed_intersects()
                                            <-- returns 0 for every task
                                        panic("System is deadlocked...")
  node_notify(NODE_REMOVED_LAST_MEMORY)
    cpuset_handle_hotplug()

In that window, a __GFP_HARDWALL allocation started after
build_all_zonelists() passes check_retry_cpuset() and
check_retry_zonelist() and enters out_of_memory() with only the offlined
node (and any private nodes) in current->mems_allowed.

Because current->mems_allowed has no bits in node_states[N_MEMORY_COMMON],
cpuset_mems_allowed_intersects() returns 0 for every task including
current.  select_bad_process() then finds no victim and out_of_memory()
panics the system, even on systems with no private nodes.

Would masking out node_states[N_MEMORY_PRIVATE] with nodes_andnot() and
returning !nodes_empty(shared) avoid rejecting just-offlined common nodes
while still ignoring online private nodes?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D34
