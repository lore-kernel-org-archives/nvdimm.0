Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984216;
	b=I5a+BEBqcDuAFAQrh9kydIRJRhbjajVgN5cbJHajsKEThcOCSqaZbdRglXPmpobjtWnb
	 X5tfSCxwkPcLd2LtZMODWS4Cn2SVNH3nnczYdynurupr+ed+VRQurgmU5x/Vczdw+FPhs
	 iMnDGqUBN6NycQXBNYHP3U25hoS/R0IntzR2si1COmoF0u5qTZ0hwURZ8agr+7EyLwVyZ
	 WyyviK6GMijOCR/xOm53DYEP3NGNae6e/58o/MvKVCfsnAoBhqWZO95iBM0E5BWuiqSfl
	 u0SLb+YR0nPdNW6VqaLU7evlKwVFj4MLFGwKfh1uzJh7G3d2enQlaV66vEX2BunZ0rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cuXMKG/2F5wtRsw+zm3V7NOuLYIeHNNH0T+2CiLRuKg=;
	b=HJ2kpSM8CnA7f0vJxiWisg8jZHn1VkHzOPsg5QPuUflAITBmvuIXpyaoiOLK8Nn7oMDV
	 W0m8rBnp/qCfc8lYjd60AYJOFBfpAXP3q5CfT0XN3I41lW2BhHNtfk19YWHCDcbOm7R2z
	 qA3w/DWfiRRBahrC2fvBKu+qq3twRVLjuKnd9iry2KAJuWnS3nWwEBZtFc46crgFK+hTR
	 nAKE7OTh8m/o5/lwGMJvoDp4xPqEQZpKrIZ3eHd6jTyAtq/zwTtIs3ynUX11MTm0u/qgE
	 xF6emH9pvbD9b7XvUUrBbJobP7zFXXrRVn5V3x3qoYLdhBClAN0gYXoNUX0DTXFO3pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUTfIx9m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D21606A33F;
	Fri, 11 Dec 2026 10:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUTfIx9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2148A1F0092B;
	Fri, 11 Dec 2026 10:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984216;
	bh=cuXMKG/2F5wtRsw+zm3V7NOuLYIeHNNH0T+2CiLRuKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jUTfIx9mSDs/BH5cqleyU8IifNjQw21auH8lsqaPRTjexxf0ui76SHQ6EoN8Dh1DQ
	 0e4T4cqmxUWbRiUIVuZ+ubj1ynjnyecWOKO5WDR5FXYjdHuoX7fHhoQBd1lyVVYI6p
	 LRZ64IvjQR0pwxwNvsNR3zWH11zVAgJl9LJre9yAechPKfsXqTkSRb5VrC5GagU73f
	 je5+XQax7I5GsBMQLxCvrOsWTz3XN2lqMML0MBjPQPkLlsna7L2o9ndATjXoqUN7I1
	 jzAbtHqh3IKfM0I6cjUybj+vAgSz47GTJKA03OicFoyG1qPAAegXK5+K4QiJfuttNb
	 3bCY8jw/KFZqg==
Message-ID: <sashiko-outbox-263071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 17/65] PM: hibernate: size the image from common
 memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-17-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-17-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 10:16:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PM: hibernate: minimum_image_size() counts unreclaimable
  non-common LRU pages
--

commit 5ffaa8f69c2f3da78df08b0add0659def51e5a41
Author: Gregory Price (Meta) <gourry@gourry.net>

PM: hibernate: size the image from common memory

This commit restricts free page counting in count_free_highmem_pages(),
hibernate_preallocate_memory(), and enough_free_mem() to zones on
N_MEMORY_COMMON nodes while still summing metadata pages across all
populated zones.

> diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> index d5dba0e50b2eb..912804bee361c 100644
> --- a/kernel/power/snapshot.c
> +++ b/kernel/power/snapshot.c

[ ... ]

> @@ -1868,6 +1871,9 @@ int hibernate_preallocate_memory(void)
>  	size =3D 0;
>  	for_each_populated_zone(zone) {
>  		size +=3D snapshot_additional_pages(zone);
> +		/* Image pages come from ordinary allocations. */
> +		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
> +			continue;
>  		if (is_highmem(zone))
>  			highmem +=3D zone_page_state(zone, NR_FREE_PAGES);
>  		else

[Severity: Medium]
Should minimum_image_size() also restrict its reclaimable page counts to
N_MEMORY_COMMON nodes?

Later in hibernate_preallocate_memory(), minimum_image_size() subtracts
global reclaimable slab and anon/file LRU counts from saveable.  However,
shrink_all_memory() only scans ZONELIST_FALLBACK (built from
N_MEMORY_COMMON), so pages on non-common nodes cannot be reclaimed.

When non-common nodes hold LRU or reclaimable slab pages and saveable
exceeds the target size, minimum_image_size() underestimates the floor.
That drives shrink_all_memory() to over-reclaim common memory and leaves
avail_normal inflated above actual common normal capacity.

Summing node_page_state_pages() and node_page_state() over
for_each_node_state(nid, N_MEMORY_COMMON) would match the nodes
shrink_all_memory() can reclaim.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D17
