Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019743;
	b=xwAnep1ALWB1E4dnpBx9MK40iSazFdI/vDzK1MJepWka1jzbgBB40Mbaia1embNoNyam
	 6FUIus8FSMt4EQgnpqojaJDvjhwXDLwWGgUjPr8lkj5SQhCtC2++QBbnDXOJH4V/kC4Cj
	 yEMDAVjUI75Y8vX7DWZGCr1cHPQW2cO4NcsSlIbGPYW7CLKxdirhuvT0KjpZ+8UtQuxGr
	 DH3NjbhhboHMzwskvlIIUYCW/+Pginczrrph0gAQQb1yVmq/Wo3SM0xgY3tlRAAlluX1l
	 4vIZDwXfwiQ05CsuUkjFIPG5jRKxlMsxecP0u/17oVShMGBa2VGgxXwBchiKfGZJoKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lV6lWqrsJlFnvxiW8Xtbb9bYh7t542J9fgBptwKN1OA=;
	b=4WdoG1ZjFEDo9ryfqSeIwbo/Hp+y4lPu2F6SfroQKz/Sn49Eg/Qn0mYjQ7WHNkpgkPZf
	 gcdEi1JeFNBgE1JcBkF3sEKU3BWjdp3fUwOy7KSCAUF6qgcb3zr36GbP2nh1cwej5Xei3
	 km/CwAa2SSAOeAnJmiNNsAJP1l7HuU3QElLbCy0Dq+9bEMvJzesaGbIVg0ZWFbb3iR3K+
	 KL3NYmdvr6zOO+hCV99Kmh7+hDnSSWqLAN4LTJpitpaGRBI0NvfWORTBH6kSXno7YalbS
	 m9MugBd/y1FNyNuAjWiri7LtGhVrbKA5USLDJoInB5BdLRlJGP69K1QaCNGzTCLslHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGVzYy8+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90F2606A31A;
	Fri, 11 Dec 2026 20:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGVzYy8+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF95C1F01563;
	Fri, 11 Dec 2026 20:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019743;
	bh=lV6lWqrsJlFnvxiW8Xtbb9bYh7t542J9fgBptwKN1OA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OGVzYy8+q+c+h/KXM2Rw+d6w0XU4gMEngPRRr+di7MjJ4vRW8zUivmyEUwnt+yM8m
	 eMN412GHAF+GKcexro/MyEOih5VDLxRfrQT9iJ48bfGAwov5A4fgVeRHIFgX/RgzJm
	 sYn5UUPBJcJC5rD/61i3XJGE37KcqR1w3OuDCjorOHU6cwQn5YO6MGK7TklFfu1u3i
	 ZIpkufDfvwry413iUoaQHYJP5dQS2/SWX93qvOYHRE5AgG/0mwqIm5yZ6xiZGjE6qd
	 fL2vt1y3wAhqQ9ROGoWPLNUJxVBYLVy/MxuYNTL/su1M04qGDr9VxvLdYT+VcdMu/V
	 c6FqmTEfZNrgQ==
Message-ID: <sashiko-outbox-264504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 64/65] selftests/dax: test cpuset interaction with
 private nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-64-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-64-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 20:08:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/dax: wait_output() TOCTOU race misses final stage
  output
- [Low] selftests/dax: run_common_retype() hides diagnostics on check
  failure
- [Low] selftests/dax: private_rebind() lacks getppid() check after
  PR_SET_PDEATHSIG
--

commit 19aee57d5c635d14061a722919a5a2027343b38b
Author: Gregory Price (Meta) <gourry@gourry.net>

selftests/dax: test cpuset interaction with private nodes

This commit adds cgroup-v2 cpuset and policy rebind selftests for private
kmem nodes along with the kmem_private_rebind_tool helper.

> diff --git a/tools/testing/selftests/dax/kmem_private_rebind.sh b/tools/t=
esting/selftests/dax/kmem_private_rebind.sh
> new file mode 100755
> index 0000000000000..5282ca0f8228e
> --- /dev/null
> +++ b/tools/testing/selftests/dax/kmem_private_rebind.sh

[ ... ]

> +wait_output()
> +{
> +	local pattern=3D$1 i
> +
> +	for ((i =3D 0; i < 100; i++)); do
> +		grep -q "$pattern" "$OUT" && return 0
> +		kill -0 "$CHILD" 2>/dev/null || break
> +		sleep 0.1
> +	done
> +	return 1
> +}

[Severity: Medium]
Can wait_output() miss the final stage line and return 1 even when the tool
succeeded?

On the last stage of private_rebind() and private_retype(),
kmem_private_rebind_tool flushes its stage line and exits right away:

shell                             tool
report_stage()
  kill -USR1 "$TARGET"
  wait_output()
    grep -q "$pattern" "$OUT"
                                  printf("stage=3D...\n")
                                  fflush(stdout)
                                  exit(0)  (CHILD exits and is reaped)
    kill -0 "$CHILD" || break
    return 1  <-- misses final output

Because wait_output() returns 1 without re-checking $OUT after breaking out
of the loop (or after the final sleep), report_stage() reports "no answer
from the tool" and fails the test.  Ending wait_output() with
grep -q "$pattern" "$OUT" instead of return 1 closes the race.

[ ... ]

> +	kill -USR1 "$TARGET"
> +	if wait "$CHILD"; then
> +		line=3D$(tail -1 "$OUT")
> +		ktap_print_msg "$line"
> +		if grep -q 'ok=3D1$' <<<"$line"; then
> +			ktap_test_pass "$name"
> +		else
> +			ktap_test_fail "$name"
> +		fi
> +	else
> +		ktap_print_msg "tool failed or timed out"
> +		ktap_test_fail "$name"
> +	fi

[Severity: Low]
Will run_common_retype() hide the diagnostic line whenever a check fails?

common_retype() prints its private/common/policy/ok counts and returns !ok,
so an ok=3D0 failure exits with status 1.  Because wait "$CHILD" takes the
else branch on any non-zero status, $OUT is never printed and the failure is
reported as "tool failed or timed out", leaving the inner else unreachable.

[ ... ]

> diff --git a/tools/testing/selftests/dax/kmem_private_rebind_tool.c b/too=
ls/testing/selftests/dax/kmem_private_rebind_tool.c
> new file mode 100644
> index 0000000000000..176720e2f732e
> --- /dev/null
> +++ b/tools/testing/selftests/dax/kmem_private_rebind_tool.c

[ ... ]

> +	if (shared) {
> +		if (pipe(requests) || pipe(replies))
> +			return 2;
> +		child =3D fork();
> +		if (child < 0)
> +			return 2;
> +		if (!child && prctl(PR_SET_PDEATHSIG, SIGKILL))
> +			return 2;

[Severity: Low]
Can the forked child in private_rebind() be orphaned and hang if the parent
exits between fork() and prctl(PR_SET_PDEATHSIG, SIGKILL)?

PR_SET_PDEATHSIG only fires if the parent exits after prctl().  If the
parent dies in that window, the reparented child proceeds to sigwait() and
blocks indefinitely while holding the shared private-node mapping, which can
prevent device hot-unplug during cleanup if TARGET was not yet captured.

Recording the parent PID before fork() and checking getppid() after prctl()
closes the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D64
