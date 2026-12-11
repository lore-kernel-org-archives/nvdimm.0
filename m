Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018032;
	b=PgBjR8u0iP7LqG9uKRl4t9KWQZivZush1pC3JOFojglf0DSw9Q/uYRR6QFIwqsJGMWgd
	 2Gts0XDvqKJg+AojimDvOgplngOtHtA2d93xYdHzrS9oUGDVUekvZEUjGYj5hNh1gE5v4
	 eRflSVZ1+z8fUL5An08bQXvYFk8F2co2evk7AFVUxNUveoJMtkbNXbTzHLxEq7CthLmUR
	 EjYuoHDMrUAIQw3qo6a6AbNoQNC5Zov54/kDdDsahom0UknNyO/P+D4N2dd60f6AqxWK7
	 d/9sLBxeb55Rz+w8bPsWoKdzkqc72B8+K6Zpdv3cJUv7taukHb3WiPjUpHUIlQaw6Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jUKf45pjk4qrn3K1wasPmn4KOPpGywE5gJlnLM3mCns=;
	b=WrJpZcHhsIzbbUAGaB8fBleSML/atv/8xM+iMFm9utVw0OcAS3tXuf6Ak8XOdggs0kYs
	 9SbkkYL/ZMvZFyKxq4d1hoeEcFnBxILMM741ad68QN5zTF1tHd3uVieyFBFpwnda0+2Kc
	 Pr80X5y3okaeAwIeU0nCRlyMn5/5lMn09KyQdkOmI2bt3ehOA2JcY+U4ZPG8Y0yAE75kv
	 CbnCrECK+nar/dWtwBanNyWLgcUGt5NMghofImy2wdgzcNRzdMjJ5UA9iF52iRitbNU1F
	 ewpett/nGBmKCAlFRua64+OfZ6XHzCgtYP3YrfZ6MTlfUy6Ms1ib2dkHes2RtpE0CQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="baXWs/PM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7E9606A32E;
	Fri, 11 Dec 2026 19:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baXWs/PM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898621F01563;
	Fri, 11 Dec 2026 19:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018032;
	bh=jUKf45pjk4qrn3K1wasPmn4KOPpGywE5gJlnLM3mCns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=baXWs/PMJl7n3Dvx+wJpkHIuXUPuCzRb4hud4xMphaa7wNfWgbuYSpMtiMpYfKpVm
	 gVgwpnfL6+TwRI0h8wa8g5cfIHon3vwZPBC2S49cv+xfXgPu4AKVISYrsU320p5O0I
	 oqWIlEfk7us5/RS3VJdQxnTYDCHHQjuM/2cPGEHol5Xtpares8Ub3mOXLr8xNVMhW+
	 Ze6ys6HRHjhDIV/vHu7qusjj4mo2XVWP5hBjKqTEwIGTescSfXGSxKl6R4UPK9rvVh
	 lc2xPffQrajLrty40NtSkC3Ia/7C8Uw8KwEXLHnZKlEyBB4JbjELwd0G/7YK/L/z5c
	 hYVEC4FNHqQAA==
Message-ID: <sashiko-outbox-264446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 62/65] selftests/dax: test private kmem devices and
 services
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
In-Reply-To: <20261211-private-numa-nodes-v7-62-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-62-1be29f58c80f@gourry.net>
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
Date: Fri, 11 Dec 2026 19:40:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/dax: pn_cleanup() uses return in EXIT trap, hiding
  restore failures
- [Low] selftests/dax: pn_unbind_kmem_private() unplugs unchanged kmem
  devices
- [Low] selftests/dax: pn_kmem_bind() deletes pre-existing dax_id on
  probe failure
- [Low] selftests/dax: config omits CONFIG_HUGETLBFS=3Dy needed for
  HugeTLB tests
--

commit 610f4c1d3df198137962a5a5f4511df2ad3e19a7
Author: Gregory Price (Meta) <gourry@gourry.net>

selftests/dax: test private kmem devices and services

This commit adds kselftest scripts and shared helpers to test dax/kmem
private mode across memory hotplug and verify per-node MM services
(HugeTLB, kswapd, kcompactd, compaction, and reclaim) on a private node.

> diff --git a/tools/testing/selftests/dax/config b/tools/testing/selftests=
/dax/config
> index 4c9aaeb6ceb41..42853ed9e99f5 100644
> --- a/tools/testing/selftests/dax/config
> +++ b/tools/testing/selftests/dax/config
> @@ -2,3 +2,5 @@ CONFIG_DEV_DAX=3Dm
>  CONFIG_DEV_DAX_KMEM=3Dm
>  CONFIG_MEMORY_HOTPLUG=3Dy
>  CONFIG_MEMORY_HOTREMOVE=3Dy
> +CONFIG_NUMA=3Dy
> +CONFIG_COMPACTION=3Dy

[Severity: Low]
Should this also enable CONFIG_HUGETLBFS=3Dy?

Two of the five tests in kmem_private_services.sh exercise per-node and
global HugeTLB pool sysfs files, which require CONFIG_HUGETLBFS=3Dy.
Without it in tools/testing/selftests/dax/config, minimal kernels built
with make kselftest-merge leave HugeTLB disabled and skip both tests.

[ ... ]

> diff --git a/tools/testing/selftests/dax/private_node_common.sh b/tools/t=
esting/selftests/dax/private_node_common.sh
> new file mode 100644
> index 0000000000000..b30ad9684872c
> --- /dev/null
> +++ b/tools/testing/selftests/dax/private_node_common.sh

[ ... ]

> +# Bind device $1 to kmem, adding an ID only if kmem does not match it ye=
t.
> +# The probe adds the device's memory offline, as pn_setup() turned
> +# auto-onlining off: memory onlined as common may not unplug again to se=
lect
> +# private mode.
> +pn_kmem_bind()
> +{
> +	local name=3D$1
> +
> +	echo "$name" > /sys/bus/dax/drivers/kmem/bind 2>/dev/null && return 0
> +	echo "$name" > /sys/bus/dax/drivers/kmem/new_id || return 1
> +	PN_NEW_ID=3D1
> +}

[Severity: Low]
Can pn_kmem_bind() delete a pre-existing kmem dynamic ID when probe fails?

If a named device already has a dynamic dax_id on kmem and
dev_dax_kmem_probe() fails, writing to bind fails with the probe error
rather than -ENODEV.

The fallback write to new_id then finds the existing dax_id in
drivers/dax/bus.c:do_id_store() and still succeeds because
__driver_attach() drops probe errors and returns 0, so pn_kmem_bind()
sets PN_NEW_ID=3D1 and returns 0 without binding.

When pn_online_private() later fails on $dev/state,
pn_unbind_kmem_private() writes the device name to remove_id and deletes
the pre-existing dynamic ID.

[ ... ]

> +# Restore the device recorded by pn_bind_kmem_private(), if any. Every s=
tep
> +# must succeed before the record is dropped; otherwise keep it, so that a
> +# later call can retry, and fail.
> +pn_unbind_kmem_private()
> +{
> +	local dev=3D${PN_DEV:-} name driver
> +
> +	[ -n "$dev" ] || return 0
> +	name=3D$(basename "$dev")
> +	driver=3D$(basename "$(readlink "$dev/driver" 2>/dev/null)" 2>/dev/null)
> +	if [ "$driver" =3D kmem ]; then
> +		echo unplugged > "$dev/state" 2>/dev/null || return 1
> +		if [ -n "$PN_ORIG_PRIVATE" ] &&
> +		   [ "$(cat "$dev/private" 2>/dev/null)" !=3D "$PN_ORIG_PRIVATE" ]; th=
en
> +			echo "$PN_ORIG_PRIVATE" > "$dev/private" 2>/dev/null ||
> +				return 1
> +		fi
> +	fi

[Severity: Low]
Should pn_unbind_kmem_private() skip unplugging when the kmem device is
already in its original state?

When DAX_KMEM_TEST_DEV selects a kmem device whose memory cannot be
offlined, pn_online_private() fails on its first write of unplugged to
$dev/state without changing the device.

pn_bind_kmem_private() then calls pn_unbind_kmem_private(), which tries
the same unplug again, fails, and leaves PN_DEV set.  pn_setup() then
bails out with a spurious "cannot restore" error (or aborts auto
discovery instead of trying later devices).

Checking early whether driver, state, and private already match
PN_ORIG_DRIVER, PN_ORIG_STATE, and PN_ORIG_PRIVATE and clearing PN_DEV
would avoid unplugging unchanged devices.

[ ... ]

> +# Restore the device and memory auto-onlining, for the EXIT trap.
> +pn_cleanup()
> +{
> +	local rc=3D0
> +
> +	if ! pn_unbind_kmem_private; then
> +		ktap_print_msg "cannot restore ${PN_DEV:-the device}"
> +		rc=3D1
> +	fi
> +	pn_auto_online_restore || rc=3D1
> +	return "$rc"
> +}

[Severity: Medium]
Does returning rc from pn_cleanup() hide restore failures in the EXIT
trap?

Both kmem_private.sh and kmem_private_services.sh register cleanup on
EXIT and terminate via ktap_finished() or pn_skip(), which call exit
explicitly.

In bash, returning non-zero from a function inside an EXIT trap does not
override the status already passed to exit, so a failed restore still
exits with KSFT_PASS or KSFT_SKIP while leaving the device or
auto_online_blocks unrestored.

Calling exit "$KSFT_FAIL" when rc is non-zero would report the restore
failure without masking an earlier non-zero exit status when cleanup
succeeds.

Also, pn_auto_online_restore() failure emits no ktap_print_msg
diagnostic, and cleanup() in kmem_private_services.sh does not check the
sysfs writes restoring pool_before and global_before.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D62
