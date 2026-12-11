Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017329;
	b=gV3g8Dy06lCV3b2OFTRIn1aZvRttZ92h6OGbWqF+T+ll5hdmnFs2+4J+jX5H0cLAtGlC
	 mDy4HsloXuw9w8LRHzHkriI0cGlSTTwzF0PCWpVfgJiccrEgKB9onOnQS+byzmuoMb+k/
	 hvDCtFcfw2crN+x1h4hsRT2CfZiTfLUG3pELsVx4jaHEYASxj87cSRSphpIHrDNfE+0Xh
	 KS1LhhWkIDiyksAMv0V3cvL+fIuKj5j7d6PnyBhSDFzAMMsKiqquvg+7rbP8wcsiniQAO
	 QPEy3GlwlTYZifjWxbEfyntNXDCXueC/Eg4ZDYktXNxgC1pJHQFoAsU+44SUIn48cfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+kpEhbSrQE3H92t3vV5V6ElCuZlvLZxI9wHM14KM54A=;
	b=5O8l+G7WAxgHpgk2IJzYsg381YEqPD/4q2UTPcZbOkzMxT+YG8QdaIUDlZFN8zzwrOeF
	 q7hFvXfyDKpRKNFbFqN0m3rpeCTCeICBqi7yTEDvsoXurqHq1IYadUPjwkdaKi+/giBLR
	 08r4/wvoumV/q1fh/EANp87oD3mEO1bIngAn7/PjGMDGfDBf7x7vx2bkESxa0VId25bVQ
	 UgDEciGNgJ+/+TkE5F5HzuVL05V09T/+oO4xkVaaJys+EJdwqf22rQ51mIuINvkRs74n+
	 O+m36kz760JGyYXt44+U7R4D1Jf8RJWwxlyih0pGFtI8wDpFiNfBqwvDkxQbtDW9F8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/gAjmuj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5F0606A31D;
	Fri, 11 Dec 2026 19:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/gAjmuj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF7F1F01562;
	Fri, 11 Dec 2026 19:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017329;
	bh=+kpEhbSrQE3H92t3vV5V6ElCuZlvLZxI9wHM14KM54A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i/gAjmuj6isX0FLKsVnv3OHSFTH/ClR4ooiy2RbkMq/WjXWO+n9ROTu7C3c2O7qyx
	 yD1o4p0AFaDG3JMskfAA4cQ/hZ8kNdLSFpx5uKuHRU+UjOyuzIVGmL87g0ndqBoBff
	 96MY7gHfYPq5EyyI/0a6ZXqBMx2Khg86FmpkHVqnVPLqzdHs7O4JqEks5kQwa47vtf
	 DZtrmlu7bvTAMRXCV2vgCujUzuCNJEM0yyeWhNhe9ug6XpG868c79fBGczs/Rwabpf
	 wM9yJkfPxHuH+GydnY1TRdA+FJJNv5qe3fvyTpGVsgQXe4mxEC+ovanrnz3dzlH6is
	 l2qFKTSbCRL5A==
Message-ID: <sashiko-outbox-264407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 61/65] dax/kmem: add a private memory mode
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
In-Reply-To: <20261211-private-numa-nodes-v7-61-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-61-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 19:28:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dax/kmem: unlocked node_memory_is_private() check in
  dev_dax_kmem_probe()
--

commit c74169ae5760711943a800f4262d91d108929846
Author: Gregory Price (Meta) <gourry@gourry.net>

dax/kmem: add a private memory mode

This commit adds a writable private sysfs attribute to dax/kmem devices so
memory can be onlined as private memory with mempolicy, reclaim, and
compaction features, and initializes private from the target NUMA node's
existing memory state during probe.

> diff --git a/drivers/dax/kmem.c b/drivers/dax/kmem.c
> index 5ec653bc88f07..237d5bbc2aed3 100644
> --- a/drivers/dax/kmem.c
> +++ b/drivers/dax/kmem.c

[ ... ]

> @@ -457,6 +491,12 @@ static int dev_dax_kmem_probe(struct dev_dax *dev_da=
x)
>  	if (rc < 0)
>  		goto err_resources;
> =20
> +	/*
> +	 * All System RAM on a node is of one kind, so a device whose node
> +	 * already holds private memory starts out private.
> +	 */
> +	data->private =3D node_memory_is_private(numa_node);
> +
>  	rc =3D dax_kmem_do_hotplug(dev_dax, data, online_type);
>  	if (rc < 0)
>  		goto err_hotplug;

[Severity: Medium]
Can node_memory_is_private() race with a concurrent hotplug on the same
NUMA node?

Multiple dev_dax devices can share target_node and run probe or
state_store() concurrently under separate locks.  dev_dax_kmem_probe()
reads NODE_DATA(numa_node)->memory_features outside device_hotplug_lock
and mem_hotplug_lock before dax_kmem_do_hotplug() acquires them.

CPU0 (dev_A)                  CPU1 (dev_B)
state_store()
  ...
  __add_memory_resource()
    mem_hotplug_begin()
    memory_features =3D private
                              dev_dax_kmem_probe()
                                node_memory_is_private(N) <-- uncommitted
    arch_add_memory() fails
    memory_features =3D old
    mem_hotplug_done()
                                dax_kmem_do_hotplug()
                                  __add_memory_resource() <-- onlines priva=
te

Because __add_memory_resource() writes tentative memory_features before
arch_add_memory() succeeds and restores old_features on error under
mem_hotplug_lock, CPU1 can observe the uncommitted private state and
silently online dev_B and the empty node as private memory.

Conversely, if dev_A finishes onlining as private after CPU1 reads false,
dev_B's probe fails with -EBUSY instead of inheriting private mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D61
