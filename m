Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986944;
	b=tNWgiZpteXUzpeyOL0qPcrmkn+ZjPdrNJF4ybyV+DfS9x/tggivSt4sMPB9nOKhdZQH8
	 Duo/01C/WEVd6k9JLL38/z/bUavSftRxQpVEBA/sr2UKgmCXd9urbAUrM8j2c60Hs47XW
	 nLcWqTjd4VtiVBOvfMylTTk9XubzQBethivVeWbx9jRIQXoNa0qw9F+vE5BryPvNrlM10
	 1xhZAw/i8OSR6xdZ+W5YZKjaG9yfWLF1Ne5z+LE5vMvbHPtjC81n0tDdUBjtNmTEKTPza
	 0xhm7Ok/ixInBhfJuPCbroRJrZAA2Axm5zC/fgY43QYL8qRvCa2FTudvSb1sA9Hv1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VeR4HbzbdYaH+rFNxodG89E4HyPC2VBmg5ZxQGl3v3A=;
	b=wRxrlDTbUyV57vYcYmUIVmMCuCwWnwoTkEiS6hKpKkF52bJcYIP3q/6rexKI1GuYHACI
	 yBXJUym1PK+N+1NBuef1aYsPlaHsdC3r4Znv19oWnEUPotes3CPQuqxd1x2LvSbPTdDo+
	 1+/l3N06WCtB3qGP0s/QwGUUWPPCDHtac5mT8Ln/AI+KSdNiiIMnBuA9HuMpTToq+K7/A
	 69EWxX38m9XLZePwGeUdEkZ9snyOrX72M1g2QCNHdr6MFAPVv6YTNOmiVwthdNqgVSPYU
	 AQCz4v5cBGTEvSkHS9ph93CKntzYqkUjKrQaWYpkW1HW+XBq99dK2fWlygFu1FoE79A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2ywM4P1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EB1606A31A;
	Fri, 11 Dec 2026 11:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2ywM4P1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77C981F0092B;
	Fri, 11 Dec 2026 11:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986944;
	bh=VeR4HbzbdYaH+rFNxodG89E4HyPC2VBmg5ZxQGl3v3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E2ywM4P1VlpXcehrp8iXKmCh9bH6/ovWg7JNfbiJZ7OGwJeMglJDxz5IQ/P2OUdNe
	 7fcy+4t/v95b/BvA0HChjNVjVDZFTD1zjtV1aOQjX9Jl3bVkuZNJwG12oHeCY/iESH
	 vj3X9bpOD9SA/0cvCMIO6EQEBYmryl4Rlc9hOS2trrV5nj5XgcVU9bQnCgzj9zezu7
	 Rqm1XpuuJVWU9nGqWiFvFFs/6oqdG7BSDNjaNMmEagNbFsfpvpQEU04BOEa1ZJ/MOh
	 gEt5dOAABvFXiBaD32c3LXGZGghzkMIOaksQOz1fc9kcVL0wU+SjyivYbe+1wZHRLE
	 kRX31f6fS+76w==
Message-ID: <sashiko-outbox-263200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 21/65] mm/khugepaged: restrict collapse to common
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
In-Reply-To: <20261211-private-numa-nodes-v7-21-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-21-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 11:02:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/khugepaged: PMD file folios bypass
  folio_is_common_memory() check
--

commit 0a08ff5c567f123e7baaa9939e35a6f8c40f861b
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/khugepaged: restrict collapse to common memory

This commit restricts khugepaged collapse to common memory by replacing
the zone device checks with page_is_common_memory() on anonymous paths
and adding folio_is_common_memory() checks in collapse_scan_file() and
collapse_file().

> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index cad9cb7b39ad9..f9cc855e46660 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c

[ ... ]

> @@ -2397,6 +2397,12 @@ static enum scan_result collapse_file(struct mm_st=
ruct *mm, unsigned long addr,
>  			goto out_unlock;
>  		}
> =20
> +		/* A folio may have been added or migrated since the scan. */
> +		if (unlikely(!folio_is_common_memory(folio))) {
> +			result =3D SCAN_PAGE_NULL;
> +			goto out_unlock;
> +		}
> +
>  		if (!is_shmem && (folio_test_dirty(folio) ||
>  				  folio_test_writeback(folio))) {
>  			/*

[Severity: Medium]
Can a PMD-order file or shmem folio on a non-common memory node still
bypass this check?

Earlier in collapse_file(), is_pmd_order(folio_order(folio)) returns
SCAN_PTE_MAPPED_HUGEPAGE before reaching this check.  collapse_pmd()
then calls try_collapse_pte_mapped_thp(), which never checks
folio_is_common_memory() after locking the folio.

If a PMD-order folio is inserted or migrated onto a non-common node
after collapse_scan_file() ran under RCU, or if uprobe_write_opcode()
calls collapse_pte_mapped_thp() directly, the PTE table can still be
retracted and a huge PMD installed.

Moving the folio_is_common_memory() check before is_pmd_order() in
collapse_file() and checking it after filemap_lock_folio() in
try_collapse_pte_mapped_thp() would close these paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D21
