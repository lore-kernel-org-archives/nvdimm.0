Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002774;
	b=pQkgifpcNAW6LETEFbGUBNPIYDKZkl7RMCy8Ii5liOFvNDUBkoFbOUvuFl+KO7EiKMMY
	 Cs4yBx35fpRDGMungXx9itOwiwzxq73zp7X2IxYPLDm9bTwbK0QOdMfYepeK18HtucLwM
	 WHSLQCWlAVeEER4QXZylcHDDMC9PaTXm4swzqHuEhvYbSfP83C/eFGI2GZJdbpi68y7fI
	 Abi1rzuxPMvZBlyryO/mN0KoF56iKjMzvIImczWwsGWQCKVM1OGNTT1Sf4gsQLJfUAQOs
	 FZm8586EBPGy5vub39B1bD/0E0Y1PWBC9L1IdPSBsJJ6RUUWvmjYEWb3T+72pMBE6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UneaezZkGCvU9Jg3c8L5z7ziRD2mM2WfkgpmPdF2oms=;
	b=yblstxhYsDwrANP89MRRvWkxFKqWKmPSXrF9yhoTHa69v1zR4WaOV1J7q6e6gmIwIFFX
	 JgPxyBZUMw/BA/NIaTvOHqKBka9nynjpPZGLVBOzzV0+5dkEJtqeAP0kDQT1/wKFEiilV
	 jjjAU2nzI9cOaDuIyQlHkmC7b2fblyJRsiih5eiZYHZMEqSf82LWfKOXzDQu20ZoLh6FM
	 3oqMnkhpr0osfrGIHpwDoDqlwSzsRq0Iyox//eV3GUyJmY7hM3W6q/uhiGWscXNpSoWOM
	 afcF4BA6vR6T0kHtca7AZdLX1gemLLHXOAR+PtIliPSvYZUaeYh1OnLxpdLLh+VlJrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aesTVBn5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5E1606A331;
	Fri, 11 Dec 2026 15:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aesTVBn5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866291F01571;
	Fri, 11 Dec 2026 15:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002773;
	bh=UneaezZkGCvU9Jg3c8L5z7ziRD2mM2WfkgpmPdF2oms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aesTVBn5w2wImgKQB/g295eW5/EIcYyue1YEsRLLNsfIjthikWfua+w9Sq5Xvals5
	 2sBOF5LQCJg6fPKXsMU7/oed2rq49BTgGQS3QknU+IT1wyRKehubywdjg7pQb3aU4m
	 +7iK9yAOOMyilrLpLp5+RnPV99Nbo+bN+0fQvhG2/ldvYP3HXSaSe83isOosJJFG6J
	 eWSi5q6wJRm+DvU1lG2ymgoVnLjpyGJUSjH0IbuWrmZuOmh9snPdXm17oAIu9thY5x
	 oG2O61KYWkDLglXFXn7PJsYW3ARhZztgGg6/7t12C07zRJh7K+yLdOUOcIu6NDe7de
	 QckGyW9TRnd5w==
Message-ID: <sashiko-outbox-263812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 42/65] mm/page_alloc: relax a private request whose
 node becomes ineligible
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
In-Reply-To: <20261211-private-numa-nodes-v7-42-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-42-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 15:26:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/page_alloc: synthetic __GFP_NOMEMALLOC persists after
  private fallback
--

commit 37aec8d2393c10edd80da5a462be4a3e58724c1e
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_alloc: relax a private request whose node becomes ineligible

This commit relaxes an ALLOC_ZONELIST_PRIVATE allocation onto the common
fallback zonelist when its private node becomes unreachable due to a cpuset
update or memory hotplug.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index bc19caaa0852a..49fef3a6acfe9 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4754,23 +4765,54 @@ check_retry_cpuset(int cpuset_mems_cookie, struct=
 alloc_context *ac)

[ ... ]

> +static bool check_retry_cpuset_zonelist(gfp_t gfp, struct alloc_context =
*ac,
> +					unsigned int cpuset_mems_cookie,
> +					unsigned int zonelist_iter_cookie)
> +{

[ ... ]

> +	ac->nodemask =3D NULL;
> +	if (ac->alloc_flags & ALLOC_ZONELIST_PRIVATE) {
> +		ac->alloc_flags &=3D ~ALLOC_ZONELIST_PRIVATE;
> +		ac->zonelist =3D node_zonelist(ac->preferred_nid, gfp);
> +	}
> +	return true;
>  }

[Severity: Medium]
Does this leave the synthetic __GFP_NOMEMALLOC flag set on gfp_mask after
relaxing onto the common fallback zonelist?

__alloc_frozen_pages_noprof() sets __GFP_NOMEMALLOC on gfp when
ALLOC_ZONELIST_PRIVATE is passed so private requests do not tap emergency
reserves.  When check_retry_cpuset_zonelist() clears ALLOC_ZONELIST_PRIVATE
and restarts __alloc_pages_slowpath(), gfp_mask still carries that flag.

On the common-memory retry under pressure, __gfp_pfmemalloc_flags() still
denies ALLOC_OOM and ALLOC_NO_WATERMARKS reserves, alloc_flags_nonblocking()
denies ALLOC_NON_BLOCK and ALLOC_HIGHATOMIC, and an OOM victim aborts at the
tsk_is_oom_victim(current) && (gfp_mask & __GFP_NOMEMALLOC) check.

Gating reserve suppression on ac->alloc_flags & ALLOC_ZONELIST_PRIVATE inst=
ead
of mutating gfp would restore normal reserve handling after fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D42
