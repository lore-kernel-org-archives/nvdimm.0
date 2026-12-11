Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990315;
	b=zmWqBfdKwFDXvSjneKAYc4rZWfmiGA0WeT29iqZtC6CbiQNVUf1Xh35TLfRwXUPt/0Kt
	 WknolqnIQHhO7ipM2KKS/mB8br/KM8xc8am4hN7xuIS/87sQmsRDBX5MpNM68Q9xoEhdp
	 6oqe1SY0ekmMeb0gkdr8MGf4xrGw8MTF43cG1P+toJXeNVpuH2+o5rF3oA2+uXlCfgtRm
	 x9EH8giyfWH113fFmip2QGDbFcIEytvFE+NlJr6SBvzjEH0RrfuO3gzxETxXKVMBcCa9r
	 bifszOABo2PlgT/JvFJu3F5AYAMHX5ZvnPtOWoZZ8Wf9O5gS2M7D+cY4hrp2c1VFkNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fxuY7hsZbC4HRIaemdmy4m7moBfCXudxre63U6aW1gw=;
	b=HSgFE88zkEwl16zs4wY89gL0vf1MzMcZLUxIe6dGQWkIClXE2SE2DEK03mtL38IuT2yx
	 fA9T5G8oniqqVbDwivQFiezhgYMIohTtjz4ouxXedk8leN28irbrTTxuURQM5IGD65qOb
	 /HtwK4HJ3I08YsIHuQZZ28rIZJDIJ2iOBqOct6m6Rx8H9GLEGkpPay0xoFB9Z9Be9j5Aw
	 /Y+c2fOvGHcKw5NO2Ly+EyMFQd8OM+O7Rz3go1Y2POc8jEF1k/gL2daRuMK/eBzvLci7d
	 sLumjehqYtQKcInzRhHVrVRsqcJs7CzbJMbBESgQtOs4m6LFSMofMCqZ/WlU/YyKOng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PbSqe5/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3513606A31A;
	Fri, 11 Dec 2026 11:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbSqe5/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9356C1F00A04;
	Fri, 11 Dec 2026 11:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990315;
	bh=fxuY7hsZbC4HRIaemdmy4m7moBfCXudxre63U6aW1gw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PbSqe5/ledjhIV50lumNLXWiPCDfYhXGfYl8c+Wqoy28N8ai/4me9tkqAkUpcKAfT
	 2f0kTygF4/Ad5Vk61GZmD4nbt0niT2uIcaA6ty+pOSRK2iUDeslK8npP1GfuW9bMFo
	 f5iXYn+mUaLfBQR1H7eufzBUcNOO1CcIcWwPPx47dZkobpuLfXMhciZMTStwCSVl1n
	 0FBvSTT3ndM7MyYGUbTuF+KjBRnOP5ibS5sF7W3l8D77Mn7IkL7JcwdCEYs4Gtx2if
	 lVYRV+jQE9rG4kKrGb9sXglCd8KsGPpcolXf3azEHKRZ1RzaJkfnj9hl4C1mIzoR6Z
	 66LgiXGqUknEw==
Message-ID: <sashiko-outbox-263320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 27/65] mm/page_reporting: report only free common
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
In-Reply-To: <20261211-private-numa-nodes-v7-27-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-27-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 11:58:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/page_reporting: non-common frees still trigger
  page_reporting_notify_free()
- [Medium] mm: TOCTOU race on N_MEMORY_COMMON check in
  page_reporting_process_zone()
--

commit 2e180260f637f77b15021bbb8ae0f319dcaf7ba2
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_reporting: report only free common memory

This commit skips zones belonging to nodes outside N_MEMORY_COMMON in
page_reporting_process_zone(), so free page reporting only processes
common memory.

> diff --git a/mm/page_reporting.c b/mm/page_reporting.c
> index de587be178010..1f4d46294647b 100644
> --- a/mm/page_reporting.c
> +++ b/mm/page_reporting.c
> @@ -272,6 +272,10 @@ page_reporting_process_zone(struct page_reporting_de=
v_info *prdev,
>  	unsigned long watermark;
>  	int err =3D 0;
> =20
> +	/* Free memory outside common memory is left to its owner. */
> +	if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
> +		return err;
> +
>  	/* Generate minimum watermark to be able to guarantee progress */
>  	watermark =3D low_wmark_pages(zone) +
>  		    (prdev->capacity << page_reporting_order);

[Severity: Medium]
Should __free_one_page() also skip page_reporting_notify_free() for zones
outside N_MEMORY_COMMON?

When high-order pages are freed on a private node while page reporting is
enabled, __free_one_page() still calls page_reporting_notify_free(order) ->
__page_reporting_notify() -> __page_reporting_request(), scheduling
page_reporting_process().

Each spurious run skips the private zone, then acquires
spin_lock_irq(&zone->lock) and walks every non-empty high-order freelist on
all N_MEMORY_COMMON zones above watermark even though no common pages were
freed.  Passing zone into page_reporting_notify_free() and checking
node_state(zone_to_nid(zone), N_MEMORY_COMMON) after the enabled and order
checks would avoid these wakeups and lock contention.

[Severity: Medium]
Can this N_MEMORY_COMMON check race with a node transitioning from common
memory to private memory?

page_reporting_process() walks zones without get_online_mems(), and
page_reporting_process_zone() checks node_state() once without zone->lock.
Because NODE_DATA(nid) persists across hot-remove, a dax/kmem node can be
offlined and re-onlined as private memory while CPU0 holds no locks:

CPU0                                 CPU1
page_reporting_process_zone()
  node_state(nid, N_MEMORY_COMMON)
  (preempted, no locks held)
                                     offline_pages()
                                       node_clear_memory_state(nid)
                                     online_pages() (private mode)
                                       node_set_memory_state(nid, ...)
                                       undo_isolate_page_range()
  page_reporting_cycle()
    spin_lock_irq(&zone->lock)
    __isolate_free_page()
    prdev->report()  <-- reports private memory

When CPU0 resumes, page_reporting_cycle() isolates free private pages and
hands them to prdev->report(), which may discard their backing and mark them
PageReported.  Re-checking node_state(zone_to_nid(zone), N_MEMORY_COMMON)
under zone->lock in page_reporting_cycle() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D27
