Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020075;
	b=iIY/ZmdXCyMs+uYHa4fKPYeagpVXQ2nfdlzAXlTdgX5+prhS9N18p9gmzJI+nYNiSKs3
	 LSKbSuw/INU2Jj47RAVQ/+HmmZYUPUOdNgqh7aPvHQ2D61rD354+opVC81ARnsTb1K75p
	 OKM/jf3nky0/hUU5dcfnInrjlmNsqIYtiQ4ANkgNH7dLYu8GZE3bN45celDBmG99hlV5Q
	 uX1wbiu4N5POzWNupZ+MqBMixF814ZsdjVEAQb/rbvftTPXtMp195RDgaZa2kYhw33JWA
	 Az/6n+SrfxUB3WxyRwEzVI5DdGeN7MgGWrkoAAFHs7HX8rdq0l19n9V1nCqjTIzRXPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kiU/8ycvM1OhF5A5DmJ721JZ2kcxHJcQ1I0eKPcEBlU=;
	b=bB8FB9K6rZnEbQhRhhH1mvvH4H4TimdsdKpOrbw2Cce+Be+ndsEtK1zqKuaFC9c2LnU7
	 Y2YX09kihVOLCLvmdzwUY8kwemHxeqlf1P+z/DmUKJrJsA/sovK/NgDdVqO4Ne8deYthD
	 gapA+gvEAcMNL5tMYfkBDM/fNfF4rnPaBEqE0EbYBPmKT4olDBDt7e/2aYGMYCNIClAel
	 tOgZ55tqQ+MUvJRYhl/nGNDY8L/RpVi3ulVl1x2fob9hPypSKMTHchB3USq9DJIsBSzn2
	 mkqZrsnKjvTkGnLoQ9mvdyFSurtL0ocCmYXaJ/sSStyDOQK3yMqt2nxgo8gLnUeWaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYAwAOCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26015606A31A;
	Fri, 11 Dec 2026 20:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYAwAOCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7B21F01562;
	Fri, 11 Dec 2026 20:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020074;
	bh=kiU/8ycvM1OhF5A5DmJ721JZ2kcxHJcQ1I0eKPcEBlU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DYAwAOCj3ZQ8Fs/QGCXYSn01kLBsywj2WeAW4paVvKjhtlud7kwBumdoaTqPgGROe
	 p7ahRG9Jgj4Z6aHiCwt59dR51AUzHYKdGzHZE5hrStnHWZfy0iTmiS+A55VY9jy9VX
	 +mo37cPBXI4tmZ7KNAid8euxMZC5jHE/35d95xonP55WSVZRm1WK1Vqb6iWdMO85pI
	 Wo38zxh4D/0O0mGfNT0skfVaKw3EtcKKV87Shx+HfiZ4aR43mggYNMTMADwyXHXoF4
	 un3j4RN3lvTZITEXWlVnJqmOksMGx/chVAD2ubYcsXStdPRvZ6Ohec4mOijW1EkawE
	 M1tOsV4Jxr7qw==
Message-ID: <sashiko-outbox-264507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 65/65] Documentation/mm: describe private memory
 nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-65-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-65-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 20:14:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Documentation/mm: /proc/vmstat misclassified as per-node
  statistic
--

commit 3ac8510bd66bf210eb22b0d5fa06f846dd1927c6
Author: Gregory Price (Meta) <gourry@gourry.net>

Documentation/mm: describe private memory nodes

This commit adds Documentation/mm/numa_private_nodes.rst describing how
to create, use, and manage private memory nodes, and updates the cgroup
v1 and v2 cpuset guides to document private node behavior.

> diff --git a/Documentation/mm/numa_private_nodes.rst b/Documentation/mm/n=
uma_private_nodes.rst
> new file mode 100644
> index 0000000000000..20718fcbfd417
> --- /dev/null
> +++ b/Documentation/mm/numa_private_nodes.rst

[ ... ]

> +Other ``/proc/meminfo`` fields, such as ``AnonPages`` and the LRU sizes,=
 count
> +pages on every node, private memory included. So do per-node statistics,
> +including ``nodeN/meminfo``, ``/proc/vmstat`` and ``memory.numa_stat``.

[Severity: Low]
Should /proc/vmstat be listed as nodeN/vmstat here?  /proc/vmstat
reports system-wide global counters (vmstat_start() in mm/vmstat.c),
while the per-node sysfs counterpart is nodeN/vmstat
(node_read_vmstat() in drivers/base/node.c).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D65
