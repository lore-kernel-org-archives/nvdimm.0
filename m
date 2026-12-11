Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973628;
	b=4ZEBcZs09o7hXMSYnroV3qtuetJCyhIyVPsNVm87NeHZYLoCT9DnGzqGy6OoyUmlhwvX
	 4+49Q0CU/gedUqlINS6FyeTb/2TTRAVIGZVLUM5lM6a1i6D24pNzwyX8hQZ/ZPG1s7WTa
	 arCHxZTZYGU+ReGdY7XjSmucb+Ok3JmP4YoOLyQax0nRw9Gwla1TK4UpFOjfxBdZNXDVe
	 KfgS8RLzNLxDXW8iiwIi3C3RZQlMm/PSmYl2XtPlSWPZIWOFXeGd9cGvIulz8Xd7PyR27
	 KFlrmH3ARZCq/lJTRtx9GxpV9zqmJ1Y+heyqCFW3xWYb4QAY1UrHLJqJOgG0vxxXylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e8DXnX6cRgAMJsnu2C3GRlx0ZT7kIKAhrXbiuiP6ORo=;
	b=gtcEQC6tog0L+3Z2uM5Qf00A1BGHdynwu2A5mtyWxXdtqSC7ic5Bmz6E1jGpBgV6xAJk
	 f8eFPg97XXuXmiPkDmffDpPZZwYdupl8O1oxdisPwL/orZJCtk/OX1YHxXhq3B/pud79Q
	 PRHefsYDFVBirIcAdo+9I0WeT8VbVfsbWqWk/L6njekEgG9CQUQ30QX9fJF6iKIZo1khs
	 m2qhVsW944txKu7OQ5Y8BSO5MkVQCTSs/RaNRf9ansUQXwbeFj1cZ3ekUBOAyK0678LRT
	 8P40xIPmb4HmIsKZsMjDMv685pP0bduzaObdhsXU1LnDJhQEiK+w1Mg3fXRwvBHLnkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fk3fq0+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC83606A68B;
	Fri, 11 Dec 2026 07:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fk3fq0+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0731A1F00A10;
	Fri, 11 Dec 2026 07:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973628;
	bh=e8DXnX6cRgAMJsnu2C3GRlx0ZT7kIKAhrXbiuiP6ORo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fk3fq0+4jr1NrsVhZzL1lFRb41mE0rUPmECE9Mqq3pYWWACRDCBr1FXHlWj9rRls9
	 XE/sGSeOvxcdCCEzM8MSGxJWatmSOAtsGMjKgEsomzbWjxpbqZsS48Z2OGx5PMhX1H
	 vIWrx/QoFmIMPgXcOUdAAqtFQOv+KNXG/RrRMB2fI93fNlURMMiHYJkHaP8OLppkoA
	 XhYVNsWk2xk7lrYjCFYvFllunjm38Emp6EYiiQaAVjfIptIDw22x1HkZhljC5jhr+3
	 2fXtffm26pJifd9aD7ZwARA6KyyQgqlKz+pIwVXTFQ2Sis0+l0N8P/hYcpH/EQ/O32
	 DI1m+zrdHYDEQ==
Message-ID: <sashiko-outbox-262756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/65] nodemask: add node-state iterators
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
In-Reply-To: <20261211-private-numa-nodes-v7-1-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-1-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 07:20:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nodemask: duplicate first/next helpers and unaddressed API
  naming feedback
--

commit 26a6cf8bf99d69d92aa1621edb8024c376e6922b
Author: Gregory Price (Meta) <gourry@gourry.net>

nodemask: add node-state iterators

This commit adds first_node_state() and next_node_state() for walking
arbitrary node states, along with for_each_node_mask_state() to iterate
the intersection of a nodemask and a node state.

> diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
> index 607373bd83ee6..90bdcffa42ea9 100644
> --- a/include/linux/nodemask.h
> +++ b/include/linux/nodemask.h
> @@ -411,6 +411,11 @@ enum node_states {
> =20
>  extern nodemask_t node_states[NR_NODE_STATES];
> =20
> +/* Iterate the nodes in a mask that also belong to the specified state. =
*/
> +#define for_each_node_mask_state(node, mask, state)			\
> +	for_each_and_bit(node, nodes_addr(mask),			\
> +			 nodes_addr(node_states[state]), MAX_NUMNODES)
> +
>  #if MAX_NUMNODES > 1
>  static __always_inline int node_state(int node, enum node_states state)
>  {
> @@ -435,6 +440,12 @@ static __always_inline int num_node_state(enum node_=
states state)
>  #define for_each_node_state(__node, __state) \
>  	for_each_node_mask((__node), node_states[__state])
> =20
> +#define first_node_state(state)	first_node(node_states[state])
> +static __always_inline unsigned int next_node_state(int nid, enum node_s=
tates state)
> +{
> +	return next_node(nid, node_states[state]);
> +}
> +
>  #define first_online_node	first_node(node_states[N_ONLINE])
>  #define first_memory_node	first_node(node_states[N_MEMORY])
>  static __always_inline unsigned int next_online_node(int nid)
> @@ -481,6 +492,12 @@ static __always_inline int num_node_state(enum node_=
states state)
>  #define for_each_node_state(node, __state) \
>  	for ( (node) =3D 0; (node) =3D=3D 0; (node) =3D 1)
> =20
> +#define first_node_state(state)	0
> +static __always_inline unsigned int next_node_state(int nid, enum node_s=
tates state)
> +{
> +	return MAX_NUMNODES;
> +}
> +
>  #define first_online_node	0
>  #define first_memory_node	0
>  #define next_online_node(nid)	(MAX_NUMNODES)

[Severity: Low]
As reported by Yury Norov on v1 [1], should first_online_node,
first_memory_node, next_online_node(), and next_memory_node() delegate to
first_node_state() and next_node_state() once below the #endif instead of
duplicating both MAX_NUMNODES branches?

Existing in-tree callers that walk node_states directly, such as
next_node_with_fallback() and for_each_node_with_fallback() in
kernel/workqueue.c, also remain unconverted.

In addition, for_each_node_mask_state() still uses its v1 name rather than
matching the existing nodemask/cpumask naming convention (such as
for_each_node_mask_and() or for_each_node_state_and()).

[1] https://lore.kernel.org/r/awMK9V6TbU9Xtzn9@yury

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D1
