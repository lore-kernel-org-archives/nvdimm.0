Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019055;
	b=YA6Aqb43/CRe+0p99omPkaG81WjjH4T+bLVNrd9ZuVCLLIXgm++SG5GvclVKAUplvd8R
	 XCyxkJsZ/6eW3wvpYlshuIF1hD7Fs65Vc1AU6QyFkG+nJwrDEk3dmXUp25VJps+pXM7Y9
	 EiZbXrv+zI14MY9c0NrJ/2csWqGyc079LPfETaR74v4Z/XJ1UH5mYqRd/OT2NOU8BEgjz
	 tYfpbvDwhB8aRt0AI92FDMVmzcnL7djquJS4Ic+91YDl3EY8uSRxnHFsfDVU4n/NSMPd6
	 sTdzlnIAZymBJm808g1sE1RENndCQQBDkqw83gFRZoxXZk+Ic9ahDehov0y6yJ9ltYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=36xFnavMQOGmZyTYn5C++xxWBoUI9e9W9G4qZwhsvZU=;
	b=AmftTLv7Ct3kCxL/X0szkHeI/SIThLGNoex+iU1LaIzILw1gVaBuBA10Z16588TQoCvf
	 YUVEav+hPNaBhm9bXLoGBRghHuDGpHCLmkhCxJSSoXcuIGJ9EwB3gFMW0ORSCW1i0dq1n
	 Z7snV+vtl865iFJE5wV2+kqQCw5IRRwzsl9PZe9Qd6sBphmUVQ7df16Ho5UgH4bpYn+RM
	 zzl+UafLT5PCUMr4z+kjgTD65iBqvlqpj30dLmxdSgT8I4cWoAO+IWfem+JFv4MfNRyVH
	 UPG9e+l+xSrvh0IZJ5jU1zIfw0QLQc5QaqMDAZOAdgT6uz3UcfIyHRjVAsTuPYnqy/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVLSxGjX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82093606A327;
	Fri, 11 Dec 2026 19:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVLSxGjX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4A611F01565;
	Fri, 11 Dec 2026 19:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019055;
	bh=36xFnavMQOGmZyTYn5C++xxWBoUI9e9W9G4qZwhsvZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UVLSxGjXpm3ziImnY3NZ630uqvaikzike8TFJlMaBxkF70r6u8A5dAqHEom3hhClo
	 pWjk8ke8T4Rt1dfL87vjphf5vAgsRpmdMUQSTQaelPRmuD+tmOoenERjaI+TAJvyAp
	 dt6d93Cq9eQ2FK4JaO5kBjpgM904XIwBmb14onX0+UBWcwKMo113FFNBwv7JSukEgT
	 /hk0ilvTPOcGVYHJDxTLcIIoWn1AO/S2UPquQo7WmFlBOXX4KiRqdQfjo3xRRmWolA
	 FNuWQF3rXMGzEV6YVPeYk1PqPwl9fGbdts9TM73zLnND3bwPtEWSgEAINA0Qa4E2BJ
	 RzUzQ8PTgLEnQ==
Message-ID: <sashiko-outbox-264475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 63/65] selftests/dax: test memory policy on private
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
In-Reply-To: <20261211-private-numa-nodes-v7-63-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-63-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 19:57:31 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests/dax: noreserve_binding() and start_faulter() fail
  without THP
- [Medium] selftests/dax: thp_split_reclaimed() masks bind_private()
  failure as SKIP
- [Low] selftests/dax: kmem_private_policy.sh skips cleanup on SIGTERM
  or SIGINT
- [Low] selftests/dax: kmem_private_policy_tool.c emits silent SKIPs
  without reasons
- [Low] selftests/dax: start_faulter() getppid() =3D=3D 1 check misses
  subreaper exit
- [Low] selftests/dax: MADV_NOHUGEPAGE forces 4K faults on node-sized
  test buffers
--

commit 732610ea7af0b4b3499d676048b8e664d334a6f7
Author: Gregory Price (Meta) <gourry@gourry.net>

selftests/dax: test memory policy on private nodes

This commit adds kmem_private_policy.sh and kmem_private_policy_tool to
test memory policy, migration, reclaim, overcommit, and exhaustion on
private kmem nodes, and raises the dax selftest timeout to 300 seconds.

> diff --git a/tools/testing/selftests/dax/kmem_private_policy.sh b/tools/t=
esting/selftests/dax/kmem_private_policy.sh
> new file mode 100755
> index 0000000000000..43e603e4236d3
> --- /dev/null
> +++ b/tools/testing/selftests/dax/kmem_private_policy.sh

[ ... ]

> +cleanup()
> +{
> +	local i
> +
> +	if [ -d "$CG" ]; then
> +		echo 1 > "$CG/cgroup.kill" 2>/dev/null
> +		for ((i =3D 0; i < 100; i++)); do
> +			[ -z "$(cat "$CG/cgroup.procs" 2>/dev/null)" ] && break
> +			sleep 0.1
> +		done
> +		rmdir "$CG" 2>/dev/null || ktap_print_msg "cannot remove $CG"
> +	fi
> +	pn_cleanup
> +}
> +trap cleanup EXIT

[Severity: Low]
Will cleanup() run if kmem_private_policy.sh is terminated by SIGTERM or
SIGINT?  In bash, trapping only EXIT does not run on signal termination,
so a kselftest runner timeout leaks the test cgroup and skips pn_cleanup(),
leaving the DAX device reconfigured and auto_online_blocks offline.

Trapping INT and TERM to exit would ensure cleanup() runs.

> diff --git a/tools/testing/selftests/dax/kmem_private_policy_tool.c b/too=
ls/testing/selftests/dax/kmem_private_policy_tool.c
> new file mode 100644
> index 0000000000000..460f80bc32e1a
> --- /dev/null
> +++ b/tools/testing/selftests/dax/kmem_private_policy_tool.c

[ ... ]

> +static void report(int result, const char *name)
> +{
> +	if (result =3D=3D SKIP)
> +		ksft_test_result_skip("%s\n", name);
> +	else
> +		ksft_test_result(result =3D=3D PASS, "%s\n", name);
> +}

[Severity: Low]
Should skipped tests report what prerequisite was missing?  report()
passes only the test name to ksft_test_result_skip(), so most SKIP paths
(including missing swap, HugeTLB, memoryless node, memcg reclaim, and
non-default overcommit_memory) emit silent skips.

[ ... ]

> +	buf =3D (char *)(((unsigned long)map + huge_len - 1) & ~(huge_len - 1));
> +	if (madvise(buf, len, MADV_HUGEPAGE) || bind_private(buf, len, nid)) {
> +		munmap(map, len + huge_len);
> +		return SKIP;
> +	}

[Severity: Medium]
Does thp_split_reclaimed() mask bind_private() failures as SKIP?

Combining madvise(MADV_HUGEPAGE) and bind_private() converts any failure
of MPOL_BIND | MPOL_F_PRIVATE_NODES on the THP mapping into SKIP instead
of FAIL, hiding regressions in both reclaim tests.  Checking
bind_private() separately to return FAIL would match the other callers.

[ ... ]

> +	addr =3D mmap(NULL, len, PROT_READ | PROT_WRITE,
> +		    MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
> +	if (addr =3D=3D MAP_FAILED || bind_private(addr, len, nid) ||
> +	    madvise(addr, touch, MADV_NOHUGEPAGE))
> +		return FAIL;

[Severity: Medium]
Will noreserve_binding() and start_faulter() fail on kernels built with
CONFIG_TRANSPARENT_HUGEPAGE=3Dn?

In mm/madvise.c:madvise_behavior_valid(), MADV_NOHUGEPAGE is only accepted
when CONFIG_TRANSPARENT_HUGEPAGE is enabled and otherwise returns -EINVAL.
Unlike main(), which ignores EINVAL from MADV_NOHUGEPAGE, both
noreserve_binding() and start_faulter() treat it as a fatal error.

[ ... ]

> +	pid =3D fork();
> +	if (pid)
> +		return pid;
> +	/* Die with the tool, and without dumping the node-sized mapping. */
> +	if (prctl(PR_SET_PDEATHSIG, SIGKILL) || prctl(PR_SET_DUMPABLE, 0) ||
> +	    getppid() =3D=3D 1)
> +		_exit(2);

[Severity: Low]
Can the getppid() =3D=3D 1 check in start_faulter() miss parent exit when
running under a PR_SET_CHILD_SUBREAPER ancestor?

If the parent exits between fork() and prctl(PR_SET_PDEATHSIG, SIGKILL),
the child is reparented to the subreaper rather than PID 1, so it stays
alive and pins the private node in pause().  Saving getpid() before fork()
and checking getppid() !=3D ppid handles both PID 1 and subreapers.

> +	addr =3D mmap(NULL, len, PROT_READ | PROT_WRITE,
> +		    MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
> +	if (addr =3D=3D MAP_FAILED || bind_private(addr, len, nid) ||
> +	    madvise(addr, len, MADV_NOHUGEPAGE) ||
> +	    syscall(SYS_mlock2, addr, len, MLOCK_ONFAULT))
> +		_exit(2);
> +	for (off =3D 0; off < len; off +=3D page_size)
> +		addr[off] =3D 1;

[Severity: Low]
Is MADV_NOHUGEPAGE needed here or in noreserve_binding()?  Forcing 4 KiB
faults and mlock_new_folio() calls across node-sized buffers in a single
thread can exceed the 60-second child timeouts in private_exhaustion() on
large CXL/DAX private nodes.

Both move_pages() status queries in do_pages_stat_array() and
MLOCK_ONFAULT handle THP folios directly, and private-node exhaustion
still falls back to order-0 before setting private_alloc_failed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D63
