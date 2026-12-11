Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992631;
	b=IhBE7QCtdXJbhINXESrwKU9RXjgEp8JspgqyDmySuNJBlIM2Bilj1xhfGAsrxo8EcCMN
	 AvBI7Cbrqsucm0h16WSK6n4niD1Vm2saDiPY/HDiKS9cmtQ5+KM7aE64lqdX1M6M1XrfB
	 4/baxr1I/qcfPyVcxGE4GgiebsxRBqHtLmIENLGh+kJtFZ7kejVkcy9YnCtQJXAyyrLnH
	 38GGnhYCo92AZT0uX2dtgdzV40085dBU/kGP/wPnHCiw9YLB82RAaWUauJlfpl79W2Va/
	 zr+AsMCCpaSf/7UPE5LXgI/iE4ZMZQPivfykuFpoZAP9Rf21ovg/fx6+yG03t92XJEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uFRIBf7ALnRb3e3GoFmLBC/BchGGRSiIVihQZu2a7pg=;
	b=QXi3rKUkYyiaB3W88/l73H9Mbx9/tkgmlSxwMstqPEBC2HVvjFzME0x0iYA8nE7cBIAL
	 G3+XAK298gjLVEQXOY3I2hLCDh0gIb9i9ug2Zd27HGTjFdNXpG3By0OWPLT/XHK8JrEKI
	 gL+f+cHthaSJwonCShWlTl1BEtscB9QzgjZcMJh/HoJ8jkQpNp1m9BOpbH0/HTZ1hEKOC
	 qNJFwzV/sBoC7MC1yo8VkaU1hta0sDXHvHxQU0sGb7Cosxefj2/TJ4njXVFPjPsZCmz6d
	 Qtg2LoAYv4uZqF46S6hUAluN2R+EJZalLw5YClm3yy3nXiQcNIWCvaNF6UXB4oY4ROQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nzaOvf/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192B8606B015;
	Fri, 11 Dec 2026 12:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzaOvf/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FD391F0092B;
	Fri, 11 Dec 2026 12:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992630;
	bh=uFRIBf7ALnRb3e3GoFmLBC/BchGGRSiIVihQZu2a7pg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nzaOvf/HkbbN8qonBs+KZ1q8x4y6Vna2OEo2/kkGOmXJ7L8tbFdCsoddmyP26tUty
	 i4xX/DBtkwNxP2cDd4bebuKx0Vp65Mop1VhTyCfOme9wEbFlwjG2DtX7zqwWyGEbNu
	 /8Jxc0Oa/b9l8aFDsXtPSBdN3lKrwTuKx1l1YYfbuirj3CnJm3Dlu+5Nv/0gUuWaax
	 5WPZ5aT4JSwD6FnrbiusbT7n7BkIbdDUSAz/us7VEWp2jPZNjfmViJdkugxdHW4Cha
	 /UgvkEQZ/Zpxip2cPduOjGDThNxB5DZL4DDfYh0VyL17cI3N9SKtEeDcDS6y1LZV6m
	 j++HAcElBKc4Q==
Message-ID: <sashiko-outbox-263401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 31/65] mm/memory_hotplug: keep private memory out of
 the auto-movable ratio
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
In-Reply-To: <20261211-private-numa-nodes-v7-31-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-31-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 12:37:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs/mm: auto_movable_ratio doc overstates dynamic group
  kernel-zone fallback
--

commit 8c3ee5f5993d2ddf09bbab13f7fa13f9c61dad95
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/memory_hotplug: keep private memory out of the auto-movable ratio

This commit excludes zones and dynamic memory groups on private memory nodes
from auto-movable ratio accounting and onlines private memory to
ZONE_MOVABLE under the auto-movable policy, documenting this behavior under
auto_movable_ratio.

> diff --git a/Documentation/admin-guide/mm/memory-hotplug.rst b/Documentat=
ion/admin-guide/mm/memory-hotplug.rst
> index 0207f87251421..e63bf67be93c0 100644
> --- a/Documentation/admin-guide/mm/memory-hotplug.rst
> +++ b/Documentation/admin-guide/mm/memory-hotplug.rst
> @@ -523,6 +523,17 @@ The following module parameters are currently define=
d:
>  				 present, for example, because of some firmware
>  				 allocations.
> =20
> +				 Memory on private memory nodes is not
> +				 accounted, like ZONE_DEVICE memory: ordinary
> +				 kernel allocations cannot use it, even in a
> +				 kernel zone.
> +				 The ``auto-movable`` policy onlines it to
> +				 ZONE_MOVABLE, which keeps it offlinable, unless
> +				 the ratio is 0 or its memory group already has
> +				 memory in a kernel zone. Explicit
> +				 ``online_kernel`` and ``online_movable`` are not
> +				 affected.

[Severity: Low]
Is this accurate for dynamic memory groups?

In auto_movable_zone_for_pfn(), group->present_kernel_pages is only checked
for static memory groups.  Dynamic memory groups only check online sections
within the current unit (or skip the check when unit_pages =3D=3D nr_pages)=
, so
kernel-zone memory in another unit does not prevent onlining to ZONE_MOVABL=
E.

Should this mention that for dynamic memory groups, the fallback only appli=
es
to the current unit, matching the commit message?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D31
