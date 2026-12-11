Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999209;
	b=HQvCZwSSouxYMt1UBvghni92FOCVWi7Zo0eDqkpqygDs6MfOxO2yC0ZwVU5RsgBgKVIb
	 YVKzada3vrHtKI4C2i0NjXdTvYKm8WBGzG4Xd4KGICMGenZR/V7AkrKe5FB3o7gL00m4V
	 0hhax0F++a7JLEXBhPUfRYn8YJdw8Dovs1r7/xjAl6XL35n87dbq+8/GO1M0XxO6X+8Zp
	 xwO0NoIva9CGOfGfbZNQgug/6j1NujkLkGEFXJCDwITAhGDJxZHj1RRGEBNtWApxV9iRn
	 I4Gro3mnFUh7jBiH/giPQd/jRJ+t2HfxZUxfQ60gTlXKds5jzl2Gg5U8ftKTlnRk4iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T1IJAh0t4vRLVobn+egS6Toymd0/16Sf8byv8a1UeDo=;
	b=DQA40suAbptO1YSyDUE73tb47MA0pllFsiSOVXN3Swti/Hg4DuGp6rcoHN+TewLYaDOC
	 i1EwTTZQ34DJdTPXDaH8w3mQjz7fxDy6U1+KVBQA0nxbjqJxCL7BQzAu3sy86tz5gYO26
	 wxJp0LoIztRTBRochZ0vVS8txamVoCE6hQcHD2xsVJyzjSXCbBal6B5pKfI2zj85urAvo
	 8NhaTz8Fxf7W7N1aa45yk9ft9sDFpUx1mE0u3+u+d6/t2dZw1rD3nCnDSRqEwrz7zYo51
	 7haWyc6yEi2rGemZ42perXMwL7NGO8eWT0z/5t+Cl6zqMqunJyMuyaXbNZbPr5mbKEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtDf0jWQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484B8606A31A;
	Fri, 11 Dec 2026 14:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtDf0jWQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6706E1F01564;
	Fri, 11 Dec 2026 14:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999208;
	bh=T1IJAh0t4vRLVobn+egS6Toymd0/16Sf8byv8a1UeDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtDf0jWQmlqP4A8pj6o5IAtylJH5eirHSuTe32NaiunWlPnwDsGIHKocJ8EEn+nOW
	 M4hlrD+esCBcaSW+EFHUtOC2VrM/ntmoAaHDgarUIxH9FM0JgFoHgkGiUxds9N5NHf
	 6kPcBFgGkbgd1rQ4iN92b2tqseA/WLjpFdG14iMepsqqKB3WenkYJo4Ew+517+5j+W
	 Cd3piovLAwdlfsh7rn8H9kmLW9ymUgxtuw113XyBoW/R7Dz/OMNUtA2xwTAItXrl4j
	 SgPWvYsnujKeekG9EmeKy+00OhSKx0PYul3rtykFuP2CT0mhPnPLN2aGxPoE4DW44N
	 RtnGzoe88O3yA==
Message-ID: <sashiko-outbox-263676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 38/65] mm/page_alloc: keep private memory out of
 reclaim reserves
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
In-Reply-To: <20261211-private-numa-nodes-v7-38-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-38-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 14:26:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: __setup_per_zone_wmarks() skips tracepoint on private-node
  early continue
--

commit d184b7bd7f10f08b580e8a6cf7de1f006909050b
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_alloc: keep private memory out of reclaim reserves

This commit excludes private memory nodes from the global reserve total
and lowmem watermark denominator, and zeros watermarks for zones on
private nodes.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index a94a619a237e8..b7ab5bb7591d0 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -6715,6 +6722,16 @@ static void __setup_per_zone_wmarks(void)
>  		u64 tmp;
> =20
>  		spin_lock_irqsave(&zone->lock, flags);
> +		/* No kswapd runs for a private node to restore watermarks. */
> +		if (node_state(zone_to_nid(zone), N_MEMORY_PRIVATE)) {
> +			zone->_watermark[WMARK_MIN] =3D 0;
> +			zone->_watermark[WMARK_LOW] =3D 0;
> +			zone->_watermark[WMARK_HIGH] =3D 0;
> +			zone->_watermark[WMARK_PROMO] =3D 0;
> +			zone->watermark_boost =3D 0;
> +			spin_unlock_irqrestore(&zone->lock, flags);
> +			continue;
> +		}

[Severity: Low]
Should this early continue still emit trace_mm_setup_per_zone_wmarks(zone)
before unlocking zone->lock?

When a private node transitions from memoryless to populated, its
watermarks are overwritten from non-zero values to 0 without firing the
tracepoint.  Tracers subscribed to kmem:mm_setup_per_zone_wmarks miss the
update and keep stale values, unlike setup_per_zone_lowmem_reserve().

Sharing the tracepoint and spin_unlock_irqrestore() tail with an if/else
would emit the update and avoid duplicating the unlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D38
