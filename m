Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985528;
	b=XdDPGVS6etgSocG+Ps0PgkuxwchZdsn4DeHDWr462X7silMuo06UiuOXIHofWNJt3nCq
	 L87bwPnh4ZyMueUtpyBly+69GL/VBpNyeWKAi/akX1BbivqkryX7wbv+l4coYNubsfJLW
	 wtKZwWAyujRLEgkemgWsQuqcx2FwwWzJ26Sfq0gjxsgpO+d87IEfJ+BC1aeEvzyAmC/1F
	 pjKnxHtbQia5SSr5p9XxYd3MiayNM6BddSrt6MKlyD4aN2b1s2qq6KdXPjYSwirAbTAbJ
	 T5s+SLihygGqcg0sIgEZ9ROc//qrIpoL3S5FvTJ8R6BHtyjKxkgJN+ILPhtPeErwHAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wq2dy1mYRs0n5DQ8QIe213gmL6T9AqsJn4lGuGBuKkA=;
	b=shu+DCHqMge9RQrRgjp2pR73TllxHi9Adizn/GYPMyBHDabPK6vPcn0lg83bizvS93P3
	 aZIpvDGxt1oPWrS/UYlSue5DBvktrhrnmRZobZzBQW/ceR83G7y59Me429houG0U1J18q
	 4D10QzjVcVRECdY9edf9RUp5Esaw2o6D0XTzhrZ3kl96S/ZgE1juzkw06VpkxqB5/EHYV
	 P4OF+V+o/r7FkeSt8jltgCeORQqR45GyHafEZaNFlQKR9NJpu+us/23DjsAK9cOXyXv6i
	 5WijfdMgF9h9PnT4MmYe2b7VnE+E/3N+azmaulKw4ySsGgWj4faHfPpE2+q8rlZjwxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URW4eqCx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B64606A31D;
	Fri, 11 Dec 2026 10:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URW4eqCx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192441F0093B;
	Fri, 11 Dec 2026 10:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985527;
	bh=Wq2dy1mYRs0n5DQ8QIe213gmL6T9AqsJn4lGuGBuKkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=URW4eqCxGaT18cDcRoaPq39XRsjy4NktSH+C1JDPZoXd1npLIwlj6KCco+/hdYGa/
	 nMBGFAARXQwxNPWVQu7GJMTv6FbvdfRSS9mpV/TSliulzeZ/T6EX+h2VPq+8wYA3rW
	 E90on+75g/qA0uiOVVr8yJ+VXBUQYtC0WoqCJLJQb0Y8hb1tnAiWcDE2uPsaa6Gb5R
	 iL5dhcjZoRkBzt908Jo2kPveyeNKP1NHxoDBBzxrOJ1JYYXBaMQieeIyPaFS7zqtyN
	 SifPi/OafzZPo7vHK+UeKztfnuS9nQE0G/TWDwlaWuIY7sRdFTfxDQ9JP45mtTi5zd
	 C6mvU9yugEItQ==
Message-ID: <sashiko-outbox-263120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 19/65] mm: add folio_is_common_memory() and
 page_is_common_memory()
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
In-Reply-To: <20261211-private-numa-nodes-v7-19-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-19-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 10:38:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: folio_is_common_memory() and page_is_common_memory() omit
  const
- [Low] mm: commit message references non-existent page_is_zone_device()
--

commit 793868849cc90188a7e66f798661696774b6283d
Author: Gregory Price (Meta) <gourry@gourry.net>

mm: add folio_is_common_memory() and page_is_common_memory()

This commit adds folio_is_common_memory() and page_is_common_memory()
helpers in mm/internal.h to check whether a folio or page is non-device
memory on an N_MEMORY_COMMON node.

> Add folio_is_common_memory() and page_is_common_memory() for those
> services. ZONE_DEVICE folios are never common memory, so the helpers
> can replace the folio_is_zone_device() and page_is_zone_device() checks
> those services already make. Following commits convert them.

[Severity: Low]
There is no page_is_zone_device() helper in the tree; the page-level
predicate in include/linux/mmzone.h is is_zone_device_page().

> diff --git a/mm/internal.h b/mm/internal.h
> index 1503ae305f756..c584651a1115b 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -66,6 +66,21 @@ bool madvise_free_try_prepare_folio(struct folio *foli=
o, int nr_mappings);
>  void node_set_memory_state(int nid);
>  void node_clear_memory_state(int nid);
> =20
> +/*
> + * Common memory is available to generic MM services. ZONE_DEVICE folios=
 do
> + * not qualify even when their NUMA node is common.
> + */
> +static inline bool folio_is_common_memory(struct folio *folio)
> +{
> +	return !folio_is_zone_device(folio) &&
> +	       node_state(folio_nid(folio), N_MEMORY_COMMON);
> +}
> +
> +static inline bool page_is_common_memory(struct page *page)
> +{
> +	return folio_is_common_memory(page_folio(page));
> +}

[Severity: Low]
Should folio_is_common_memory() and page_is_common_memory() take const
pointers?

The existing predicates they replace, folio_is_zone_device() and
is_zone_device_page(), both accept const pointers, as do folio_nid() and
page_folio().  Without const, callers holding a const struct folio * or
const struct page * cannot use these helpers without casting it away.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D19
