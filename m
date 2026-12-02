Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222739;
	b=m3+ecJxN6R/DsWAgE1Oqk2CfWKfIUi2fGOBJTFvkdPWnCmUd6fb89BeQi1lWy0PMZFBC
	 x5xSTD5A3jFb/fy1m5Pc/8AvdDodL823dYCmcQTd4t+hbAIXzRBTCTxaZ9tgqjkMXUiMa
	 ukrEGdw+IV4Jloi5FCC/s57ysonKvO1TCpIF9m2P5tFc/GvwosXlaComUBonZ2qBp+92X
	 uEOZgIeW2ygOJy+Qkim3KwEWiGazWfxOYbIPcshzMMLQUnOxQbaJtkhnczB6bBl9KAgnE
	 AwTDts1oJ8hCrdQmQFYZ4sddKJvoxHGlHq0FIc2fYWk0Ve0AXN5U5Tz4/lOp7rpuP0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f5oinfxm7IHXMkGzuPmHAcoQ3eKhTvIvUxXwHx9KPyE=;
	b=mAXEHlyrPQ9rcw3agWEP6qGR4j9gnUMny9/mzd8TVca3h96bOV2CRVtGAhJESKjYUZV7
	 tYb43hyd93wwK4B4hDAHHaD0PIwDqcc+olqxzh3QkGVSxbMzHfh3uKzSwk5MjZ0ZDIcrY
	 zkR4X+JxVnmk1gMgwNbnA2GK1ZttezNfatYYnnuol26Bw8QVfKdxSUbZTMmj1sdsDWOVC
	 nIgKbkZyGrDZL3kzWCFi2r/IjUKCH4D0p2DRdqqTnh/FZOubtdfnQVPkAgsjf1qgPI8cf
	 p0VPWHKn1evCEC6MfuAkkHkQeOPkaPs86kBsHoT/gUMJn2NsQAHWyBiJLBrIVO1a25g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPW3QjIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A43606A322;
	Wed,  2 Dec 2026 14:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPW3QjIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10F081F008A0;
	Wed,  2 Dec 2026 14:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222739;
	bh=f5oinfxm7IHXMkGzuPmHAcoQ3eKhTvIvUxXwHx9KPyE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OPW3QjIxu5eZF0rnDT/Z3y34Gc10SbE3amPZipUBOGOTywolzl+O/wYUp8suvAbUf
	 6mCs7iXf8BhgljIThphX3u7wr5SfKlFvo3K4HrQuNlItNBG3BnX4x/dQGXbAfXpdDe
	 uwL2mVV45tsnDGJOJHKioDocXl4i1mvZKxvb2MAY5XuRWk9vUGqbXKyryH57j48M3X
	 a8Vs54r25M6iuJ+zyzwNdlyRFgNrtAe6dHyEaab7jd4+0tsVaH6qE945VVjs6U9c4Z
	 Q7YbHubSRUNAyg/qezC26jRUUdWU5mwBEMqB45bu31lhhSgaJqCVfC2G8O4GSvod4r
	 LFcv17MpKCPKw==
Date: Wed, 2 Dec 2026 16:45:24 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Dan Williams <djbw@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Changyuan Lyu <changyuanl@google.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	David Rientjes <rientjes@google.com>,
	Frank van der Linden <fvdl@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>,
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>, Michal Hocko <mhocko@suse.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
	linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	nvdimm@lists.linux.dev, x86@kernel.org
Subject: Re: [RFC PATCH 00/11] mm: NUMA-aware boot memory carving (extmem)
Message-ID: <axAvBGwomUIAwRLo@kernel.org>
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>

Hi Suseendran,

On Wed, Dec 02, 2026 at 12:19:35AM +0000, Suseendran Bhaskaran wrote:
> Many server workloads need a portable, NUMA-aware way to carve out large
> aligned regions of DRAM at boot -- keeping only a modest pool of System
> RAM per NUMA node for the host kernel while handing the rest off to
> external memory consumers outside the buddy allocator and boot vmemmap.
> Common use cases include character DAX (/dev/daxX.Y) backing guest VMs
> across KHO live updates, /dev/pmemX block devices backing fsdax
> filesystems, and other driver-managed memory pools.
> 
> Today there is no portable way to establish that split at boot across
> x86_64 and arm64:
> 
>  - EFI_MEMORY_SP ("Soft Reserved") requires per-host firmware setup, is
>    absent on arm64 DeviceTree, and defaults in dax_hmem to routing via
>    dax_kmem (where onlining overwrites backed VM memory across KHO kexec).
>  - memmap=nn!ss is x86-only and ignores NUMA topology and firmware holes.
>    For example, booting a 2-node x86_64 host (512 GiB total, 256 GiB per
>    node) with memmap=448G!64G leaves NUMA node 1 with 0 kB of System RAM.
>  - cma=, hugetlb_cma=, and reserve_mem= keep pages in System RAM, paying
>    ~16 MiB/GiB of boot struct page arrays upfront and preventing
>    ZONE_DEVICE or driver-managed attachment.
>  - Runtime memory offlining cannot guarantee 1 GiB physical contiguity
>    after early allocations (and boot RAM cannot be offlined on arm64).
> 
> Design
> ------
> This series adds CONFIG_EXTMEM and a single boot parameter:
>   extmem=[<nid>|all:]<size|max>[:<align>][:keep=<size>][,...]
> 
>   <nid>|all    target node, every node with RAM, or any node if omitted
>   <size|max>   bytes to carve (multiple of <align>), or "max" for all
>                available aligned RAM above 4 GiB and keep=<size>
>   <align>      power-of-two alignment >= section size (default: 128M on
>                4K/16K pages, 512M on 64K pages)
>   keep=<size>  minimum System RAM to leave uncarved on the target node(s)

I agree that we need a generic way to define memory carve-outs, but I doubt
that a command line parameter is the way to go.
 
> The idea of extmem= is a software-defined, NUMA-aware counterpart to EFI
> Soft Reserved memory that feeds existing DAX and libnvdimm drivers rather
> than introducing a workload-specific allocator:
> 
>  1. Early boot switches pre-NUMA allocations bottom-up (and prefers
>     cold-boot x86_64 physical KASLR slots below 4 GiB), then carves
>     aligned ranges per NUMA node right after SRAT/DT parsing -- before
>     NODE_DATA, vmemmap, or KASAN shadow allocation -- leaving at least
>     keep=<size> of System RAM on each node.
>  2. Before SMP bringup, carved ranges are unmapped from the direct/linear
>     map so runtime ZONE_DEVICE mapping and hotplug work unchanged.

That sounds backwards to me. These ranges should not be mapped from the
start.

>  3. Each carved range is split out of System RAM in /proc/iomem and
>     published as a neutral "extmem" platform device:
>     - dax_hmem binds it by default as device_dax (honoring 1 GiB PUD or
>       2 MiB PMD alignment without zeroing memory; dax_hmem.region_idle=1
>       leaves the DAX region unallocated for daxctl reconfiguration).
>     - Alternatively, unbinding hmem and binding ramdax via driver_override
>       exposes /dev/pmemX block devices for fsdax filesystems.
>  4. Across KHO kexec, extmem preserves its region table in a small KHO
>     subtree and revives the exact same physical ranges before
>     kho_memory_init_early() marks unpreserved RAM allocatable.
> 
> Series layout (11 patches)
> --------------------------
>  - Patches 1-2: Fix 4 GiB clamping and memblock flag handling in
>    multi-range CMA search, then factor that range picker into memblock
>    so CMA and extmem share one implementation (plus memblock tests).
>  - Patches 3-4: Pre-SMP direct/linear-map unmap helpers on x86_64 and
>    arm64.
>  - Patch 5: Core extmem= parser, per-node carving, /proc/iomem split,
>    and "extmem" platform device registration.
>  - Patch 6: dax_hmem binding for "extmem" devices with per-region
>    alignment.
>  - Patches 7-9: Fix ramdax devres teardown and probe validation, then
>    support binding "extmem" devices via driver_override.
>  - Patch 10: Keep cold-boot x86_64 physical KASLR below 4 GiB when
>    extmem= is set.
>  - Patch 11: KHO kexec preservation and revival for carved regions.
> 
> Note on staging: patches 1, 7, and 8 are self-contained prerequisite
> bugfixes included here so the RFC applies and runs cleanly as one series;
> happy to send them separately for review if that is preferred.
> 
> Validation
> ----------
> Tested on akpm/mm-new (872ceec1e3ca) + this series with zero kernel
> warnings on bare-metal x86_64 (2-socket, 240-CPU Xeon Platinum 8581C,
> 768 GiB total, 2 NUMA nodes) and arm64 (64-CPU Ampere Altra, 256 GiB):
> 
>  - Carving and vmemmap savings (extmem=all:max:1G:keep=32G):
>    * x86_64: carved 701 GiB (350 + 351 GiB), retaining 33.1 / 32.3 GiB
>      System RAM per node; boot reserved memory dropped 12.20 -> 1.25 GiB.
>    * arm64: carved 223 GiB; boot reserved memory dropped 4.84 -> 1.03 GiB.
>  - Direct/linear-map unmap and alignment:
>    * On x86_64, unbinding hmem (or booting with dax_hmem.region_idle=1)
>      dropped DirectMap1G by exactly 701 GiB; a 32 GiB, 128 MiB-aligned
>      carveout straddling 1 GiB boundaries dropped 31 GiB DirectMap1G +
>      1 GiB DirectMap2M with zero 4 KiB fragmentation.
>    * dax_hmem enforced 1 GiB PUD alignment on x86_64 and capped to 2 MiB
>      PMD on arm64; hugetlb_cma=2G coexisted cleanly on both.
>  - Driver handoff and KHO kexec:
>    * Verified hmem <-> ramdax switching (ext4 -o dax=always on /dev/pmemX)
>      and bare-metal KHO kexec byte-for-byte preservation on both
>      architectures.
> 
> Example output on the 2-node x86_64 host with extmem=all:max:1G:keep=32G:
> 
>   dmesg:
>     extmem: carved [0x00000008c0000000-0x000000603fffffff] (358400 MiB) on node 0
>     extmem: carved [0x0000006880000000-0x000000c03fffffff] (359424 MiB) on node 1
> 
>   /proc/iomem (above 4 GiB):
>     100000000-8bfffffff : System RAM
>     8c0000000-603fffffff : External Memory
>       8c0000000-603fffffff : dax0.0
>     6040000000-6075ffffff : System RAM
>     6080000000-687fffffff : System RAM
>     6880000000-c03fffffff : External Memory
>       6880000000-c03fffffff : dax1.0
>     c040000000-c077ffffff : System RAM
> 
> Things I would like feedback on:
> --------------------------------
> 
>  1. Driver binding: extmem registers neutral "extmem" platform devices
>     matched by dax_hmem by default and claimable by ramdax via
>     driver_override (like e820_pmem and pmem-region). Does this match
>     DAX/nvdimm expectations?
>  2. Direct map lifecycle: patches 3-4 unmap carved ranges pre-SMP so
>     runtime arch_add_memory() / arch_remove_memory() stay untouched. Do
>     x86 and arm64 maintainers prefer this over teaching runtime hotplug
>     to split/overwrite boot mappings?
>  3. Syntax and alignment: any concerns with the extmem= syntax or with
>     requiring at least sparsemem section alignment (128 MiB on 4K/16K
>     pages, 512 MiB on 64K pages)?
>  4. x86_64 physical KASLR: patch 10 prefers cold-boot physical KASLR
>     slots below 4 GiB (keeping virtual KASLR unchanged) to avoid
>     splitting a node's carved region around a random high kernel
>     placement. Would x86 maintainers prefer this, or accepting split
>     extmem regions around high KASLR slots?
> 
> Based on akpm/mm-new (872ceec1e3ca).
> 
> Suseendran Bhaskaran (11):
>   mm/cma: clamp multi-range search to 4G and honor memblock flags
>   mm/memblock: factor out multi-range contiguous reservation helper from
>     CMA
>   x86/mm: add early direct-map unmap helpers for boot carveouts
>   arm64/mm: support unmapping boot carveouts from the linear map
>   mm/extmem: add architecture-neutral external memory subsystem
>   dax/hmem: bind extmem platform devices with per-region alignment
>   nvdimm/ramdax: manage bus and DIMM allocations with devres
>   nvdimm/ramdax: harden probe checks and select NUMA_KEEP_MEMINFO
>   nvdimm/ramdax: support binding extmem platform devices
>   x86/kaslr: avoid placing kernel in carvable high memory when extmem=
>     is set
>   mm/extmem: preserve carved regions across KHO kexec
> 
>  .../admin-guide/kernel-parameters.txt         |  23 +
>  Documentation/core-api/kho/abi.rst            |   5 +
>  MAINTAINERS                                   |   8 +
>  arch/arm64/mm/init.c                          |   3 +
>  arch/arm64/mm/mmu.c                           |  56 ++-
>  arch/x86/boot/compressed/kaslr.c              |  30 +-
>  arch/x86/mm/init_64.c                         |  87 ++++
>  arch/x86/mm/numa.c                            |   3 +
>  drivers/dax/Kconfig                           |   2 +-
>  drivers/dax/hmem/hmem.c                       |  27 +-
>  drivers/nvdimm/Kconfig                        |  15 +-
>  drivers/nvdimm/ramdax.c                       | 135 +++---
>  include/linux/extmem.h                        |  21 +
>  include/linux/kexec_handover.h                |   6 +
>  include/linux/kho/abi/extmem.h                |  55 +++
>  include/linux/memory_hotplug.h                |   4 +
>  include/linux/memregion.h                     |   1 +
>  kernel/liveupdate/kexec_handover.c            |  31 ++
>  mm/Kconfig                                    |  12 +
>  mm/Makefile                                   |   4 +
>  mm/arch_numa.c                                |   3 +
>  mm/cma.c                                      | 102 ++---
>  mm/extmem.c                                   | 424 ++++++++++++++++++
>  mm/extmem.h                                   |  29 ++
>  mm/extmem_kho.c                               | 188 ++++++++
>  mm/memblock.c                                 | 120 +++++
>  mm/mm_init.c                                  |   2 +
>  mm/mm_init.h                                  |  17 +
>  tools/testing/memblock/Makefile               |   2 +-
>  tools/testing/memblock/main.c                 |   2 +
>  tools/testing/memblock/mm_init.h              |  23 +-
>  .../testing/memblock/tests/alloc_multi_api.c  | 103 +++++
>  .../testing/memblock/tests/alloc_multi_api.h  |   9 +
>  33 files changed, 1373 insertions(+), 179 deletions(-)
>  create mode 100644 include/linux/extmem.h
>  create mode 100644 include/linux/kho/abi/extmem.h
>  create mode 100644 mm/extmem.c
>  create mode 100644 mm/extmem.h
>  create mode 100644 mm/extmem_kho.c
>  create mode 100644 tools/testing/memblock/tests/alloc_multi_api.c
>  create mode 100644 tools/testing/memblock/tests/alloc_multi_api.h
> 
> 
> base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f

-- 
Sincerely yours,
Mike.
