Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016649;
	b=bW7LBjT7kEWJQ67sIB4lX7bmrASUzUzBLlXdNEJ8AIYphyyXr/u1WuopM4v+cVF4dDzo
	 H9+Dggr8EQ2sbTC7oXshT6U9OpALqi0k1ehB0/dN8UTql7oDwsSBoAYr9qi66UhoFhOb3
	 vTFlgcOfma8UH6j8kV32xyE9DBO+JQZd8UMRrXzyHIgGj2P6COwks7B/1IGXjWv8iuT89
	 ShJ0SDFIa75+imoqDTz7m0P05nDufj78J7cS+/Mk67urSl+X1gA86khdHoamO7qkDa6GZ
	 lmz6kMriMZJljyKvxsaEDEbrysR8Gd7SRXbczeH2HReSvJYf5awc1of3lTOXDg+L08A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IS29dEaSXnsXJoYY92bgbrO64siPy5WJFOmFkcNPpgU=;
	b=JAku3MkIjNxJVMpXhlev2uk/KxZmsDVcM6O9ylgR1ie4e4KSPg9q5E6zBFuaFtjCrQty
	 DQAeq9IWflPu6HYxXKrYljmdpA502Ksht/bAxWNK3trDMdpF8IZo0sakk1h6FGLe4kxvI
	 D0eCetPpFkFNbzQETyRwRxrx48WxJMQTc+lkYL8gJIKeOB8VOJkaa3hOsXbHDVyJAHxfk
	 tpVOSRNObQ+RCF2Zmw6j2QCfaHHMEm/dSfMCSLbOQ4fuH4eoM0O5Eslk17y4hjLbeLQ/G
	 R/qQRanXi8NHl/mX0FMUED9hGr3YVHr7nsjoWLn5tpxoZQVLl8nV58msp6tA30SwrvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxrqAVQM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F15606A31A;
	Fri, 11 Dec 2026 19:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxrqAVQM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612701F01562;
	Fri, 11 Dec 2026 19:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016648;
	bh=IS29dEaSXnsXJoYY92bgbrO64siPy5WJFOmFkcNPpgU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fxrqAVQM+zooQ2yqSiYNSqIs0lGbt0WgKlOxCEA2cSrL41adlpCn64/2fpa0a7mBO
	 7gAfl5mEu8qT84u6/GhM5YUAouoSbyyCrbLb99nBQoKlmdsTpS8Es+nLGzNxkFLnEu
	 EqRcv3FVkM1hXFWpIoJtu3IqmCtakISUtZnoRRN0R3uiElk+M3WZU7p6JXh+Gv/PYc
	 QV8Nan4xcTppYdqvMSnsxUUfNXrqgVnealANx8+YdK0nu84Oy3ta5vJa2YQOA+UL9X
	 air2sEdl+CDo+ueUdG6KaghU+/KR7+DtckJe1iqyH19e6ip/civjuKr2wX71H4Z19l
	 Aj6xtCxYy19Tg==
Message-ID: <sashiko-outbox-264388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 60/65] mm/memory_hotplug: online and offline private
 memory nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-60-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-60-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 19:17:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: redundant memory_subsys bus scan in try_remove_memory()
--

commit 5db72c3e9cb614bda9ca45f533f9b330fd215807
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/memory_hotplug: online and offline private memory nodes

This commit adds a node memory feature mask to driver-managed memory
hotplug so drivers can hotplug memory onto private nodes and resets a
node's features back to NODE_MEMORY_FEAT_ALL once its last System RAM
block is removed.

> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index 3bed04b5f1de0..ba6ad6ff3d923 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c

[ ... ]

> @@ -2352,8 +2391,13 @@ static int try_remove_memory(u64 start, u64 size)
> =20
>  	release_mem_region_adjustable(start, size);
> =20
> -	if (nid !=3D NUMA_NO_NODE)
> +	if (nid !=3D NUMA_NO_NODE) {
> +		/* No System RAM left: reset the node's features. */
> +		if (!node_has_system_ram(nid))
> +			WRITE_ONCE(NODE_DATA(nid)->memory_features,
> +				   NODE_MEMORY_FEAT_ALL);
>  		try_offline_node(nid);
> +	}
> =20
>  	mem_hotplug_done();
>  	return 0;

[Severity: Low]
Does try_remove_memory() scan memory_subsys unnecessarily here when
N_MEMORY is already clear on the node?

node_has_system_ram() calls for_each_memory_block() under mem_hotplug_lock
even when NODE_DATA(nid)->memory_features is already NODE_MEMORY_FEAT_ALL.
When node_spanned_pages(nid) is zero, try_offline_node() ->
node_is_memoryless() immediately runs the same bus walk a second time.

In offline_and_remove_memory_ranges(), all ranges are offlined first
(clearing N_MEMORY) before try_remove_memory() runs in a loop, repeating
the extra scan on every range.  On common-memory nodes that still span
ZONE_DEVICE pages, this also turns a previously O(1) check into a bus scan.

Checking memory_features !=3D NODE_MEMORY_FEAT_ALL avoids the scan on
common-memory nodes, and sharing the node_has_memory_blocks() result with
try_offline_node() avoids walking memory_subsys twice on private nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D60
