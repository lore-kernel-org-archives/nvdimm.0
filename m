Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988131;
	b=XLgjydPOQHBgYpaG1VLFQo0xXKD9wZN+zy/XsteMWjg6lOldpYQ2VWdT5M7h6qMs99O+
	 K8SAqdCQbQBWPOSWHPyjzNwW6jTkjasQTbCN5PUxfULghLiEHhSHJxukxjUmlzN9qKejw
	 nTC3IBtJS3Bu4XBvGc+PDlEmk+PaGhh0nk5UGyq/G8U69kEI3IGoDG5hNtRDRF+v8CSdf
	 dJ/TtF2Pfnb4aavSsPmQBVkp5PMhm6hGNTDN2PzOzwSWt6YUA7ms/qq8UXCJBJprbOOLS
	 PwpyUTckcc06HSrckx14WzMMqClaEt9S818bgpCusNk5A+WWHNEglo0/VMR9+dyIYiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kdq5CjfZbnIz3PRPjo4yuZpNA65qJ5E93MItdeBjW7w=;
	b=145gS67kcIowfDZ8JGgEoSFEgyGHf6EEJn5AmGr2Vm+3ltsIo0WGb4QnkqUseyFbbxAY
	 qyeXzVQEWONt7ko2m/iKXXzZmOKGlMtVB8rplONaZpMrUk3LTF4BE0wd633FYPb4QJXZT
	 p1VwqkHQO7FZgPJQxLMaglOaLce+kSkgwKR1+0wu8MT9uagJgI2gBuu+bxh2JwWycCX+2
	 Pb2o/cfw3ClsbFa5iUW2OAWHKejd5NbDR5fymJo2NTAJeD5BQjWiwMx+niR8Rxx5xv+Hv
	 XuT8bmuns/YBTfMzjXOk7/VMJiT4DYU+IRmmSyI/VHNS1NywxsnzWdiBpKubGG6ggaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyZ4s0le;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F14C606A31D;
	Fri, 11 Dec 2026 11:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyZ4s0le
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219C41F0092B;
	Fri, 11 Dec 2026 11:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988130;
	bh=Kdq5CjfZbnIz3PRPjo4yuZpNA65qJ5E93MItdeBjW7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TyZ4s0leXi661FU9GtxYiMkI/qIEwTG4MRvoTMf3eEnWcsXEo+G+iE8SozKt+wRJ5
	 wg+Bfd1qoRh1bjCVF4WDhJU+LqLNQe1lNR5ziXp3aoNRL5sSNcQi4EwSa9e1YklnsO
	 EfbZQuhH3EjGbOm3xILoiVhqCQ/NU7F0VV+C+5tLmoPF64ZD01DLp0aabRsurrXKhR
	 3UQNsv2ZIhoGr+l6uN0F0dXM3xl+eIwdKvBc8bBcyyNTdZSwXkBXaVhgpCAinv4DFE
	 czC90E4C+vhHsCqW7NUz7wVji2XUrOz1z2MAl00YokVzd4l0WX7c/jIs/nbz92Jy04
	 /OrRRFzh8zsiA==
Message-ID: <sashiko-outbox-263253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 23/65] mm/damon: restrict DAMON-native folio
 operations to common memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-23-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-23-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 11:22:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/damon: check N_MEMORY_COMMON after folio_try_get() in
  __damon_get_folio()
--

commit 27a04510e6f5814cb0fa00c77afb06df1364c99f
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/damon: restrict DAMON-native folio operations to common memory

This commit restricts DAMON folio acquisition in damon_folio_acceptable()
and DAMOS virtual-address migration isolation in
damos_va_migrate_dests_add() to folios on N_MEMORY_COMMON nodes.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index c20b69658a38d..29bccc1415356 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c
> @@ -17,6 +17,9 @@
>
>  static bool damon_folio_acceptable(struct folio *folio, bool monitor)
>  {
> +	if (!folio_is_common_memory(folio))
> +		return false;
> +
>  	return folio_test_lru(folio) ||
>  		(monitor && folio_test_hugetlb(folio));
>  }

[Severity: Medium]
Should the N_MEMORY_COMMON check happen in __damon_get_folio() before
folio_try_get() rather than in damon_folio_acceptable()?

Unlike ZONE_DEVICE, online private memory returns a valid struct page from
pfn_to_online_page(), so rejecting it here makes __damon_get_folio() run
folio_try_get() and folio_put() on every private-node PFN lookup.  That
speculative refcount churn can also race with folio_ref_freeze().

In physical-address walkers such as damon_pa_pageout(), a NULL return also
falls back to PAGE_SIZE stepping instead of folio_size(folio), turning a
2 MiB THP into 512 iterations and 1,024 atomic refcount updates without
cond_resched().

Because private nodes are registered as System RAM and damon_pa_young()
reports them as not accessed, cold-memory DAMOS schemes repeatedly
prioritize and scan them.

Checking node_state(page_to_nid(page), N_MEMORY_COMMON) on the online page
in __damon_get_folio() before folio_try_get() would avoid the refcount
churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D23
