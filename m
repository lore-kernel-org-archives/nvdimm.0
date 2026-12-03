Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267869;
	b=SRlouB46GZc9p+b57KlX1elAokRWmZ04pXm5eBTy3MGtAMLWvgYViLVOVNXXT26OVhSU
	 lRJ7X6BshKyjbsrjVGo1yq4Raq1AC7haoFStJSOoWUT6twiwx2v5rv9Se5n7JlJ/u27lJ
	 74ZL8OjpDOVQpl8tIMxKofSJxODeMmkiiUWH/bc4VqtvMaWDVSV9XWAJ7KU7BuStS2efg
	 70X3MN2EzAH9aQZDBeAMB+vxfDCV6QxmS8BqprzjohW6msgj/Y2/ItoV06yFYkZ5z4V0B
	 R1soo+t/Q7dmAiICAmw6NJLzco/bDSyxilUAg31hxX7aO7cINg7Kp9bti9imMQMmxwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Cj6XgEzg57rzKaCYJvbVy/Rp3GxBx5JVg3UBrbny9qA=;
	b=F3kCMgiq9F27jACVSewbeDaOu8MwD92b/6srOhMr/7g0B/bT4qsGvPg3QW9BboHKjhfc
	 /nGF5EsAz/aUagJBtKDejPPd4ZkNeZPe5O8Gix55LX1155TIs31A1Lmn0gOB/EopDKQyL
	 kmyQKx72HHo4VQSglcIvhrkoAnrLNxArLJWBiNCz8mAr57JjJIkFZ+BNQlJbmIilUFnc8
	 Xz9zfMbjrHhVFxBuaB2J8CEl2aO00LzWlxnHVp9Wq4d804RFgL2UAk2xwJ3jsw0baEzvn
	 8WY4GJAWQbN6bwQ970r4dsgJQL4e9yH3dXfYWxhHgkxUuWOWS0QRJuFNzg9yBv9bGFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQ073pbi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97777606A322
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 03:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQ073pbi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D43AA1F00896;
	Thu,  3 Dec 2026 03:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267869;
	bh=Cj6XgEzg57rzKaCYJvbVy/Rp3GxBx5JVg3UBrbny9qA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EQ073pbizt0+F9DndALFXZYCUcZRB5JOA51ixEOuPmby+z9CReHOwSq01wd/ly2Pf
	 wGJEEe6kjJoFiM5j5mSl3U7GYCaexkgST8DdzcjscYoyqjd5NWTBKGY3p5iu5ra/qF
	 Bkd9AvnwExbeYapovutQ1WnXlVFr5wvI6DOhATpTlTcHdEXRY0L52CvqX2LLF34o65
	 PuhEYa189LknCrla+zwA9J3FFcACbzc8ZRP8YCQ838NPWIipbXfGySAjLHvI1Tt4wC
	 t9lOsfdlmUHo2X/m4rBIvyS/Jp12z4/QgSrgq7N7jCo0cIT0l3bIlQso4dwOWi9P7S
	 dtOX2G0egeiig==
Message-ID: <sashiko-outbox-247085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 13/13] mm: Use PAGE_SIZE_MIN/MAX where a
 compile-time constant is required
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: "Ryan Roberts" <ryan.roberts@arm.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Dan
 Williams" <djbw@kernel.org>, "Vishal Verma" <vishal.l.verma@intel.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>, "Ira
 Weiny" <iweiny@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Chris
 Li" <chrisl@kernel.org>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat
 Pham" <nphamcs@gmail.com>, "Youngjun Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Muchun Song" <muchun.song@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Uladzislau Rezki" <urezki@gmail.com>, linux-mtd@lists.infradead.org, nvdimm@lists.linux.dev, linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261202031647.1690622-14-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
 <20261202031647.1690622-14-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:17:46 +0000
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mm: build failure due to undefined PAGE_SIZE_MIN/MAX and global
  var macros
- [Medium] nvdimm: ND_MIN_NAMESPACE_SIZE remains an enum constant in
  include/linux/ndctl.h
- [Medium] mm: unconverted PAGE_SIZE preprocessor checks in struct
  page_frag_cache
- [Medium] mm: shmem: unconverted file-scope str_dup[PAGE_SIZE] in
  setup_thp_shmem()
--

commit 1cac4650f751e6c541c62da4b800a07041aadd02
Author: Ryan Roberts <ryan.roberts@arm.com>

mm: Use PAGE_SIZE_MIN/MAX where a compile-time constant is required

This commit replaces compile-time uses of PAGE_SIZE and PAGE_SHIFT in the
mm subsystem with PAGE_SIZE_MIN/MAX, PAGE_SHIFT_MIN/MAX, and runtime
page-size global variable helpers to support boot-time page size
selection.

> diff --git a/drivers/nvdimm/namespace_devs.c b/drivers/nvdimm/namespace_d=
evs.c
> index 3aa0a9026efa8..10d5ce31eb4f1 100644
> --- a/drivers/nvdimm/namespace_devs.c
> +++ b/drivers/nvdimm/namespace_devs.c
> @@ -1478,8 +1478,8 @@ struct nd_namespace_common *nvdimm_namespace_common=
_probe(struct device *dev)
> =20
>  	size =3D nvdimm_namespace_capacity(ndns);
>  	if (size < ND_MIN_NAMESPACE_SIZE) {
> -		dev_dbg(&ndns->dev, "%pa, too small must be at least %#x\n",
> -				&size, ND_MIN_NAMESPACE_SIZE);
> +		dev_dbg(&ndns->dev, "%pa, too small must be at least %#lx\n",
> +				&size, (unsigned long)ND_MIN_NAMESPACE_SIZE);
>  		return ERR_PTR(-ENODEV);
>  	}

[Severity: Medium]
Should ND_MIN_NAMESPACE_SIZE in include/linux/ndctl.h also be converted
from an enum constant to a macro?

include/linux/ndctl.h still defines:

  enum {
          ND_MIN_NAMESPACE_SIZE =3D PAGE_SIZE,
  };

Because C requires enumerator values to be integer constant expressions,
compiling include/linux/ndctl.h will fail when PAGE_SIZE is not a
compile-time constant.

[ ... ]

> diff --git a/include/linux/mm_types_task.h b/include/linux/mm_types_task.h
> index 11bf319d78ecb..37fa179e8ae18 100644
> --- a/include/linux/mm_types_task.h
> +++ b/include/linux/mm_types_task.h
> @@ -35,7 +35,7 @@ struct page;
> =20
>  struct page_frag {
>  	struct page *page;
> -#if (BITS_PER_LONG > 32) || (PAGE_SIZE >=3D 65536)
> +#if (BITS_PER_LONG > 32) || (PAGE_SIZE_MAX >=3D 65536)
>  	__u32 offset;
>  	__u32 size;
>  #else

[Severity: Medium]
Does struct page_frag_cache just below this in include/linux/mm_types_task.h
(along with include/linux/page_frag_cache.h and mm/page_frag_cache.c)
also need conversion to PAGE_SIZE_MAX?

include/linux/mm_types_task.h defines:

  #define PAGE_FRAG_CACHE_MAX_SIZE	__ALIGN_MASK(32768, ~PAGE_MASK)
  #define PAGE_FRAG_CACHE_MAX_ORDER	get_order(PAGE_FRAG_CACHE_MAX_SIZE)
  struct page_frag_cache {
  ...
  #if (PAGE_SIZE < PAGE_FRAG_CACHE_MAX_SIZE) && (BITS_PER_LONG <=3D 32)

Because (PAGE_SIZE < PAGE_FRAG_CACHE_MAX_SIZE) is evaluated first by the
preprocessor on all architectures, non-constant PAGE_SIZE and PAGE_MASK
will break preprocessing of include/linux/mm_types_task.h,
include/linux/page_frag_cache.h, and the BUILD_BUG_ON() checks in
mm/page_frag_cache.c:encoded_page_create().

[ ... ]

> diff --git a/include/linux/slab.h b/include/linux/slab.h
> index cda126def67af..8078eb3eb0f5d 100644
> --- a/include/linux/slab.h
> +++ b/include/linux/slab.h
> @@ -653,7 +653,7 @@ static inline unsigned int arch_slab_minalign(void)
>   */
>  #define __assume_kmalloc_alignment __assume_aligned(ARCH_KMALLOC_MINALIG=
N)
>  #define __assume_slab_alignment __assume_aligned(ARCH_SLAB_MINALIGN)
> -#define __assume_page_alignment __assume_aligned(PAGE_SIZE)
> +#define __assume_page_alignment __assume_aligned(PAGE_SIZE_MIN)
> =20
>  /*
>   * Kmalloc array related definitions
> @@ -664,6 +664,8 @@ static inline unsigned int arch_slab_minalign(void)
>   * (PAGE_SIZE*2).  Larger requests are passed to the page allocator.
>   */
>  #define KMALLOC_SHIFT_HIGH	(PAGE_SHIFT + 1)
> +#define KMALLOC_SHIFT_HIGH_MIN	(PAGE_SHIFT_MIN + 1)
> +#define KMALLOC_SHIFT_HIGH_MAX	(PAGE_SHIFT_MAX + 1)

[Severity: High]
Are the prerequisite definitions for PAGE_SIZE_MIN, PAGE_SIZE_MAX,
PAGE_SHIFT_MIN, PAGE_SHIFT_MAX, and DEFINE_GLOBAL_PAGE_SIZE_VAR*() missing
from this tree?

None of those macros are defined in the repository, so the build fails
across include/linux/slab.h, include/linux/mm.h, include/linux/mmzone.h,
include/linux/swapops.h, include/linux/leafops.h, mm/memcontrol.c,
mm/memory.c, mm/mmap.c, mm/page-writeback.c, mm/slub.c, and mm/sparse.h.
In preprocessor conditionals such as include/linux/mm_types_task.h and
mm/memcontrol.c, undefined PAGE_SIZE_MAX and PAGE_SHIFT_MAX also evaluate
to 0 (or fail under -Werror=3Dundef).

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index d065b26a94dfa..5d60c15af51f4 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -1169,7 +1169,7 @@ static int __init setup_transparent_hugepage(char *=
str)
>  }
>  __setup("transparent_hugepage=3D", setup_transparent_hugepage);
> =20
> -static char str_dup[PAGE_SIZE] __initdata;
> +static char str_dup[SZ_4K] __initdata;
>  static int __init setup_thp_anon(char *str)
>  {
>  	char *token, *range, *policy, *subtoken;
> @@ -1178,7 +1178,7 @@ static int __init setup_thp_anon(char *str)
>  	int start, end, nr;
>  	char *p;
> =20
> -	if (!str || strlen(str) + 1 > PAGE_SIZE)
> +	if (!str || strlen(str) + 1 > SZ_4K)
>  		goto err;
>  	strscpy(str_dup, str);

[Severity: Medium]
Should the identical file-scope str_dup[PAGE_SIZE] buffer in
mm/shmem.c:setup_thp_shmem() also be converted to SZ_4K so mm/shmem.c does
not fail to compile with a variable-length array at file scope when
PAGE_SIZE is non-constant?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202031647.1690=
622-1-ericcurtin17@gmail.com?part=3D13
