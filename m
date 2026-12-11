Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015239;
	b=doPZVknRN6njrux3AgJRK6grxSv7E2Vdaxl0qtCxcenF64lXoSnuRhCPy5HdR3wZSuxv
	 sc6ku9IrnhIfFf0N8f2rmZxdloFphj3bxD42E9HcdS46SxPHZpIH2s/OR4p8tSuG2F8ZL
	 mkhsxQwaIJB1DtYr/tzUAddN8UumObBer/SR6ezTLhbH/3nbCfVMh5fO/jO8UZyHg2Z+Q
	 SVulcKWbw16KKL07duM7yMCMv/0jTyZLGNXL/UCtzHR0JNBaUtg3AOhzKYCkn6xXFOlT+
	 EvpsiwpL8dXdaFoghg1zq3Ybtj21pTh8Ak8sU1unnRhrLU1Hg0MDANLqt5CdDFF0eIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BScPweAW3UuhT+5Lwx+LND/3+l7BCmKiRgRUI8rPE6w=;
	b=yxwp37e7ZO5KAjDb7FkAzfJ7jC5dVxORJL16HSqSthlX83gUnq+1Nxg3rx4qvx1ODBTw
	 2osHiDFsIRTo69Cj+9naFpYq0NK/6nY8b1kVt0O941qEGrAx9Cd2ReM91DZyELDlTATCi
	 viScUYQfeDAw/N8tlezzDeIPPLAQE4DZq2NuJPmqdVjVPAdh+Hq3E0kV+A6B2H6YYlVEO
	 /VGKm/cQZsy+ZxIFMcz7Od+YmuHQp4M+Byx7rWWuTztF6hqr89dit4k3VRC/xgURgjCII
	 zbIv/UeJYMkIre0ZpDlJo3CdE2frRyJ2Bj4hgV2IHIY9VutROBp8H8ZubMFAB+TtqIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgZy6fah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA55D606A31A;
	Fri, 11 Dec 2026 18:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgZy6fah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55A31F01563;
	Fri, 11 Dec 2026 18:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015239;
	bh=BScPweAW3UuhT+5Lwx+LND/3+l7BCmKiRgRUI8rPE6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TgZy6fahY3CgvQVdt3+vJt1VYLCVGz/DWtnDofgLI6eEi7/Fdf/Hgx/6Mci9/YKyC
	 ZXRvAi7TtD1einwnW/Ppb2w/WLnZnehMe1aYYNvjJ3e3VnTp2rEvMYhMFcGImkvr89
	 4fvuLieUMSfGnuXpGTrCHkB4uQqbDtX5IYsZNnLEVMEoVBQy6WOEImHG1doCbZKLpA
	 nmtELMzsIcU5LSygVGmS+65T3zQ2tWG4vfkrJUHppZ5XNFwCgQlq7r3m4e4vBXZqkI
	 gQGahIZSDvsDCGVPCKQqx9AEbumjMkLN0zYn7TdSNAzofB4wJDmmCqaRYLoKifhqcY
	 4iaMsDxnMkItw==
Message-ID: <sashiko-outbox-264340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 58/65] mm/mempolicy: add MPOL_F_PRIVATE_NODES for
 private node bindings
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
In-Reply-To: <20261211-private-numa-nodes-v7-58-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-58-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 18:53:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/mempolicy: set_mempolicy_home_node() fails to reject
  private nodes
--

commit ea62931a763d6830c5c99f2b64a5db873f1c5ca1
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/mempolicy: add MPOL_F_PRIVATE_NODES for private node bindings

This patch adds the MPOL_F_PRIVATE_NODES flag for mbind(MPOL_BIND) to bind
a VMA to a single private memory node and documents the new flag.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 42afffa0e7409..36a86404c3198 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c

[ ... ]

> @@ -1855,6 +1889,11 @@ SYSCALL_DEFINE4(set_mempolicy_home_node, unsigned =
long, start, unsigned long, le
>  			err =3D -EOPNOTSUPP;
>  			break;
>  		}
> +		if ((old->flags & MPOL_F_PRIVATE_NODES) &&
> +		    !node_isset(home_node, old->nodes)) {
> +			err =3D -EINVAL;
> +			break;
> +		}
>  		new =3D mpol_dup(old);
>  		if (IS_ERR(new)) {
>  			err =3D PTR_ERR(new);

[Severity: Medium]
Does set_mempolicy_home_node() still allow private nodes to be set as
home_node?

For an MPOL_F_PRIVATE_NODES VMA, old->nodes contains only the single bound
private node, so !node_isset(home_node, old->nodes) rejects every common
node and accepts only the bound private node itself.  This contradicts the
commit message, which states that home nodes cannot be private nodes.

In addition, the earlier check in set_mempolicy_home_node() only tests
node_online(home_node).  Because hotplugged private nodes are marked online,
an ordinary MPOL_BIND or MPOL_PREFERRED_MANY VMA can also be given a private
home_node.

When policy_nodemask() overrides *nid with that private home_node and
nodemask is NULL (for example when apply_policy_zone() returns false),
alloc_pages_mpol() passes __GFP_THISNODE with ALLOC_DEFAULT to the private
node.  Since build_zonelists() leaves ZONELIST_NOFALLBACK empty on private
nodes, non-reclaiming THP allocations fail immediately.

Checking node_state(home_node, N_MEMORY_PRIVATE) up front in
set_mempolicy_home_node() would prevent private home nodes for both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D58
