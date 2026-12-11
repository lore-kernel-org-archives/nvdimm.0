Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004228;
	b=sH1K2YUSBI9RT8PKslMSd/sy1I5lZnM2liA0WmlJVD763xEOS6rQTUcqrx+4C+gePjnA
	 sxXCGOcWexjj0yLtfZnUEdBBoOWDlDbaWGhcZOMmicV6GFUKDvaMTmbX5Xeu/VHV4knv2
	 9zNuRlpKc1cWoz6QwCRbze+Ky7/kc29TdDvupQGJbFLeHTd4BQRCpgSSUCHuzNm05C24H
	 B7YvQHgGGTJgoycyA2bekCWO4jO7dhqHAb/ogjKdEIYNKtuey2Sofl//8jGpUvQArDfuc
	 mtFKbJv+Gh3EmDESysAm70vsC4BMyJpOw70IqCVH2m+5rnXrhJEJQWTJVec2pGsV+dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=grRP2XoxkJzMAyME1OF21AUUsKsXFPbKt/1UU7mzwaQ=;
	b=Q1EXJAIEJElszpumTpiO6yxD2rNBCX9p45RZDy0YO32yAM55Q4bV+YrUfgXg9sqKbgWw
	 soAk1L4etYrrRwjqkw3qutjA7DGJhm315Rpn2/jAE2lmLQHH10vOifsS07p8D/XHPTVxF
	 wyklEJb2PiTrXEAfz6KQ5LpHQ+1YZz2ziOAmnnxXY+MO0FMXtyOqQNbe5P9W7woLx+7U2
	 NToVuM+I0JgorkebylxwLVtSMPf0BS8clYZmCaZ1gTq61F+7yb64Ib6KqfMDz2qMy3Ypc
	 tDzCBWLpc6rqAywA6KQr6qDVEFjCVphO5W2l3PZmXZp6isAQDjoIaJz8tNWGK2hqtTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ivamB7/m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECBB606A31A;
	Fri, 11 Dec 2026 15:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivamB7/m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81291F01567;
	Fri, 11 Dec 2026 15:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004228;
	bh=grRP2XoxkJzMAyME1OF21AUUsKsXFPbKt/1UU7mzwaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ivamB7/mVqTVco1mYVxkcWnMxwEjHohFN91ZsZnpns+QHQ9JNziTTu7y24wVqj85H
	 sk+vt1XyCgYMDsExSt4w/melrM5jsAje0VVgFH5j6jBwCU8wwSH7vfKl0sW03B3C9w
	 yzAs234kwxhliDIAgO6RutVW01nOTAQxbpQQNv5jMA0a3xiDABRVJaylbMmniIc2l4
	 1kveYm7DHhsW/u8pgK9XPSUZDvyKlevC06H0vF51vs1wbHJFnE59nk6hdH/bQBWlXQ
	 1+g13PAXhJyz4AEBYxX4BON8O/dGoe5N4BhQ6DxI24yrJAEXdPrJQAYDGSM2asiqco
	 CsL5gKzyXXHmA==
Message-ID: <sashiko-outbox-263874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 43/65] mm: fail private placement on exhaustion
 instead of OOM killing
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
In-Reply-To: <20261211-private-numa-nodes-v7-43-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-43-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 15:50:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: stale private_alloc_failed misclassifies filemap/memcg
  OOM as SIGBUS
- [Medium] mm: __alloc_pages_may_oom() takes oom_lock before private
  zonelist check
--

commit 453eb3ba7d181a777f49bd07ef54c8392f3a3506
Author: Gregory Price (Meta) <gourry@gourry.net>

mm: fail private placement on exhaustion instead of OOM killing

This commit skips the global OOM killer for ALLOC_ZONELIST_PRIVATE
allocations and records failed order-0 private allocations on the current
task so handle_mm_fault() can convert VM_FAULT_OOM to VM_FAULT_SIGBUS for
user faults.

[ ... ]

> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c6..17f41078b6523 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c

[ ... ]

> @@ -7038,6 +7040,8 @@ vm_fault_t handle_mm_fault(struct vm_area_struct *v=
ma, unsigned long address,
> =20
>  	if (flags & FAULT_FLAG_USER) {
>  		mem_cgroup_exit_user_fault();
> +		if (unlikely(ret & VM_FAULT_OOM) && private_alloc_failed())
> +			ret =3D (ret & ~VM_FAULT_OOM) | VM_FAULT_SIGBUS;
>  		/*
>  		 * The task may have entered a memcg OOM situation but
>  		 * if the allocation error was handled gracefully (no

[Severity: Medium]
Can a stale private_alloc_failed flag from speculative readahead turn an
unrelated common-memory or memcg VM_FAULT_OOM into VM_FAULT_SIGBUS?

__alloc_pages_slowpath() sets private_alloc_failed on any failed order-0
ALLOC_ZONELIST_PRIVATE request, including __GFP_NORETRY readahead.
swap_cache_read_folio_sync() clears it before reading the target swap
entry, but filemap_fault() does not after mmap readahead.

On a retried file-backed fault (FAULT_FLAG_TRIED), failed neighbor
readahead on a private node leaves private_alloc_failed set for the rest
of handle_mm_fault().  If a later non-private step like mem_cgroup_charge()
or pte_alloc() returns VM_FAULT_OOM, the task gets a spurious SIGBUS.

Because this check does not test !task_in_memcg_oom(current), clearing
VM_FAULT_OOM also triggers mem_cgroup_oom_synchronize(false) and silently
aborts cgroup v1 memcg OOM handling.

Skipping set_private_alloc_failed() on __GFP_NORETRY failures (or clearing
it after filemap readahead) and guarding this check with
!task_in_memcg_oom(current) would prevent the misattribution.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 49fef3a6acfe9..927059cdcffc0 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4147,6 +4147,10 @@ __alloc_pages_may_oom(gfp_t gfp_mask, unsigned int=
 order,
>  	 * failures more gracefully we should just bail out here.
>  	 */
> =20
> +	/* Exhausting a private pool is not a system OOM. */
> +	if (unlikely(ac->alloc_flags & ALLOC_ZONELIST_PRIVATE))
> +		goto out;
> +
>  	/* Exhausted what can be done so it's blame time */
>  	if (out_of_memory(&oc) ||
>  	    WARN_ON_ONCE_GFP(gfp_mask & __GFP_NOFAIL, gfp_mask)) {

[Severity: Medium]
Should the ALLOC_ZONELIST_PRIVATE check happen before taking oom_lock in
__alloc_pages_may_oom()?

As placed, failing private allocations contend on the global oom_lock and
retry get_page_from_freelist() at ALLOC_WMARK_HIGH, even though
__alloc_pages_slowpath() already tried ALLOC_WMARK_MIN and private pools
never invoke the global OOM killer.

When concurrent private faults or an unrelated OOM hold oom_lock, a failing
private allocation loses mutex_trylock(&oom_lock), sets
*did_some_progress =3D 1, and sleeps a jiffy.  __alloc_pages_slowpath() then
resets no_progress_loops and restarts up to MAX_RECLAIM_RETRIES passes.

Holding oom_lock across get_page_from_freelist() can also delay real OOM
callers.  Checking ALLOC_ZONELIST_PRIVATE before mutex_trylock(&oom_lock)
(or skipping __alloc_pages_may_oom() in __alloc_pages_slowpath()) avoids
both the lock contention and the retry amplification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D43
