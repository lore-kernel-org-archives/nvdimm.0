Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010164;
	b=gAJHmz+6fYSZw300WEYjbQQH5Xs0oZtFCJT3LSJYMm0DYkWRW10C4iFA94I0vdfGBOQt
	 wUGb3jfjIdNzB+t05IFoDcrhvVY6B6VX8dVgQmcJ/yOXTwqHrTcwyOBCfu8xrE/+iaOAj
	 sWJrGF6K5VsJipeDoeZXCPpWbC0jANDATCcgVD9MVX9cDwgYdIWOr9NZyQ+50RFRFZRbt
	 m+WsImb1pGDAb2p2NRwSvUpt8rq7JzYQUhZ+458tt/el5U22rOvtDy0Nzs/wYchjhPygk
	 16kEuwLnI9Br4OeLsrVZeOSvjOrCfDHvRGmr6+5ECoUaPbnkpR0NC60G8u0k1v1CSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9S2qLCmqf5Y7P9I8/vnKxE/S+FS5IP5PY2ogz5TTCLg=;
	b=A2jUHs9RVtgOwcxp4wXXrDXVzlKmDtT1H4dSe6CRLeCp772n5PjC5GkQjKVFnn5+noPw
	 7O4xEe0png8ovbcf8Su6JwUZvWQYwEkPGFYaCv1+nxWkGGXMK8gEzX3jQvj/j64zyTdKz
	 PcVphFWqe5DOEFC1DYWQxkj1lHhElByoK4Z/2N75amT7Z86HcOXaK6O/fgzVRlNaU4eYP
	 woqGKcc6E2LhutMDQ42wvICtR1yKIiPaVsS5Y4+dzZPYM0AuJSPJxADooctHsjsgEUVDO
	 CTbvb11Veds/EqdCt0TKTLILisSUP0B8y6uTuw1vycSmxlgglUUKdv0HdQkCNqCmmmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZuX5zj5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8A7606A31D;
	Fri, 11 Dec 2026 17:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZuX5zj5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269041F01563;
	Fri, 11 Dec 2026 17:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010163;
	bh=9S2qLCmqf5Y7P9I8/vnKxE/S+FS5IP5PY2ogz5TTCLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gZuX5zj5eAhSMAFmYbMaaMQto71ATq9FE17aGa0VLPz+O6IMK4w4m8EQPoOo1upJI
	 b75gdZRQd8oiXuXdWvqk25TK0PrV2Ql5i4B/LrzcU2hd3GNfsbNozRyy+nAXcx/cv4
	 BqPppXO+MegIUP9qqXLyuUVxBXeySr9eHeRl7W/Fp1joZ81iKk9vFxWeGlCHR7JEVM
	 zRu6XySHT7jsTIlbmrFjHoLp25rS8paHTVLtoEPhcPOY+gx0Msv5mAYoqn+7jMRTul
	 M7wFmB//j/xhgxRgo46zvY8jzbZDokZEb/eXJlEbrsL7o7n7cZ7mAbOSvvc2r439YC
	 Xo4HBDi/n2eHg==
Message-ID: <sashiko-outbox-264126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 52/65] mm/page_alloc: give reclaim-capable private
 nodes watermarks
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
In-Reply-To: <20261211-private-numa-nodes-v7-52-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-52-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 17:29:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/page_alloc: private reclaim nodes get stuck in hopeless
  kswapd state
--

commit db4d383e0fbbd8c381931a6c06e084b92ac16a4b
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_alloc: give reclaim-capable private nodes watermarks

This commit restores non-zero low and high watermarks for reclaim-capable
private memory nodes while keeping their minimum watermark at zero, and
excludes private zones from si_mem_available()'s low watermark sum.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index a70fe2961d211..a092b719bb705 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -6817,8 +6817,8 @@ static void __setup_per_zone_wmarks(void)
>  		u64 tmp;
> =20
>  		spin_lock_irqsave(&zone->lock, flags);
> -		/* No kswapd runs for a private node to restore watermarks. */
> -		if (node_state(zone_to_nid(zone), N_MEMORY_PRIVATE)) {
> +		/* Nodes that reclaim does not serve carry no watermarks. */
> +		if (!node_state(zone_to_nid(zone), N_MEMORY_RECLAIM)) {
>  			zone->_watermark[WMARK_MIN] =3D 0;
>  			zone->_watermark[WMARK_LOW] =3D 0;
>  			zone->_watermark[WMARK_HIGH] =3D 0;
> @@ -6829,7 +6829,14 @@ static void __setup_per_zone_wmarks(void)
>  		}
>  		tmp =3D (u64)pages_min * zone_managed_pages(zone);
>  		tmp =3D div64_ul(tmp, lowmem_pages);
> -		if (is_highmem(zone) || zone_idx(zone) =3D=3D ZONE_MOVABLE) {
> +		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON)) {
> +			/*
> +			 * Private memory holds no emergency reserve: only
> +			 * private requests reach it, and they are denied
> +			 * reserves. LOW and HIGH remain as kswapd thresholds.
> +			 */
> +			zone->_watermark[WMARK_MIN] =3D 0;
> +		} else if (is_highmem(zone) || zone_idx(zone) =3D=3D ZONE_MOVABLE) {

[Severity: Medium]
Can a reclaim-capable private node get stuck in the hopeless kswapd state on
a host with only one common memory node?

With non-zero low and high watermarks, a private N_MEMORY_RECLAIM zone now
tracks ZONE_BELOW_HIGH and hopeless-node state.  If unreclaimable pages fill
the node until kswapd hits MAX_RECLAIM_RETRIES, it becomes hopeless, and
__alloc_pages_may_oom() skips OOM kill until the workload frees its pages.

When freed pages bring the private zone back above high_wmark_pages(zone),
free_frozen_page_commit() skips kswapd_clear_hopeless() whenever
num_node_state(N_MEMORY_COMMON) is 1:

mm/page_alloc.c:free_frozen_page_commit() {
    ...
	if (kswapd_test_hopeless(pgdat) &&
	    num_node_state(N_MEMORY_COMMON) > 1)
		kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);
}

After that, wakeup_kswapd() skips the hopeless node, and direct reclaim at
WMARK_MIN =3D=3D 0 does not reclaim enough to satisfy pgdat_balanced() in
kswapd_try_clear_hopeless().  Background kswapd reclaim stays disabled on
that private node, forcing later workloads to drain to zero and stall in
direct reclaim.

Should free_frozen_page_commit() also clear the hopeless state for private
nodes (for example, when num_node_state(N_MEMORY_COMMON) > 1 ||
node_state(pgdat->node_id, N_MEMORY_PRIVATE))?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D52
