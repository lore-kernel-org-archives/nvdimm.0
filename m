Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646283;
	b=4hOFP1OppuIs3P2rHEAR5S4mpVKi21hXM2a0M/QgvfVLll/Qx1LRfGKaLKLXLTfrzHi9
	 wMKgTTQJmAWeo0UTZCCP99EvdJKt76EGGHiQNLzBKDGdBJZN2/Bj8CPz+O/nGQUIzsXQb
	 Y0H6qrm7KBGLgf8uKzP1pq2kwfziPxKlYm0ca63JF0t9ZBYRWGdz3hDhCyDOaCs1xrkU4
	 V2v6/nxmzOpNtG+igluZK7w9txhg5829FHqVijS95DnRVwFwrJAaxM3rehnqd3ZYAAlnK
	 o+wBGLkkFOcARYXyQMYNcjndHR+5fpvuEIqOmChe2x9dvJCXv2erFS+NAabZ1fGX0Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646283;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cn0zpjb5QqwGYvg0hmrYpYDtQgxaYP/66Nld+cj8uF0=;
	b=oN3ET9IvyA0kvC/uZPPjgj+DLGUmdhn0TxgAqeQNxiNKM3ryi6Fm3L6Q7BSTPVeOQTQe
	 N0nKEqeIVW5rBOlKKPnPz4jwOeEUiU92QZkn/igh4IPPdx1+W5EreR9NCda9EmaAF7tGZ
	 Bl9yjCiRByAvxF04W6AI0lNW+z28T708wheAG1B5vfy4ibVDoZp/oUSeix3i9aFg/LVzI
	 iy9BzU4F2nlSZnTmBMHUS5GzzEqG9IhQ+BPpH9PDh5UzE67UxmudPoFqwUhFVT6wRPolP
	 cwZSJy/nqhk44WAbsT5JHXH4qMQvuSyIWw5rP4b8AJtVlxJ6y62+IKmX74moj+KwaEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ivv9earj;
	arc=none smtp.remote-ip=91.218.175.222
Received: from out-222.mta0.migadu.com (out-222.mta0.migadu.com [91.218.175.222])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1B0606A68A
	for <nvdimm@lists.linux.dev>; Wed, 30 Dec 2026 15:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1B0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ivv9earj
X-Envelope-To: nvdimm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=v06zwdos65lCYHwt7UwipJ4QIduH1fA0IjyVFvCGTyU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798646279; v=1; x=1799251079;
 b=Ivv9earjUaT9cSRBvuqJwIgdE4QKMpCefGEDtntkeLRFylqKd2TZjrotICVmj74TLbt822O0
 DFGX2tbAWQtq49L0RemoQisQFxvqeBv4HrPUaAtsglgOndQf7VP2/h5/WUyM+hUFg4BZQQ4Wd3V
 22+xYkvFzRRcTSnRtomq7WoE=
X-Envelope-To: nvdimm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 9ebfe93fe3062277;
	Wed, 30 Dec 2026 15:57:58 +0000
X-Mizu-Trace-ID: 9ebfe93fe3062277
X-Migadu-Flow: FLOW_OUT
Message-ID: <e8f852c8-217e-4f03-98d5-8edcd97ad502@linux.dev>
Date: Wed, 30 Dec 2026 15:57:53 +0000
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
To: Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261229180107.906818-1-usama.arif@linux.dev>
 <EE247620-6B5E-4419-A219-1EEB0A80AD0A@nvidia.com>
 <a2739dcb-4d32-4f48-b7f1-69d807807f8e@linux.dev>
 <88605889-85A1-4F66-B13B-5FBB54CD22F9@nvidia.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <88605889-85A1-4F66-B13B-5FBB54CD22F9@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 30/12/2026 07:20, Zi Yan wrote:
> On 30 Dec 2026, at 8:46, Usama Arif wrote:
> 
>> On 29/12/2026 10:19, Zi Yan wrote:
>>> On 29 Dec 2026, at 13:01, Usama Arif wrote:
>>>
>>>> On Wed, 16 Dec 2026 15:03:04 -0500 Zi Yan <ziy@nvidia.com> wrote:
>>>>
>>>>> PG_folio is used to mark every page of a rmappable folio, except hugetlb
>>>>> folios. hugetlb folios have their own rmap handling code, so PG_folio is
>>>>> not set to keep the code separate from normal rmap code.
>>>>>
>>>>> For PG_folio accessors, only PageFolio() and __SetPageFolio() are added,
>>>>> since PG_folio is only set at folio allocation/initialization time and
>>>>> cleared via ->flags.f directly when the folio is freed to buddy. For folio,
>>>>> folio_test_rmappable() is added instead of folio_test_folio() to avoid
>>>>> confusion.
>>>>>
>>>>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>>>>> To: David Hildenbrand <david@kernel.org>
>>>>> To: Zi Yan <ziy@nvidia.com>
>>>>> To: Andrew Morton <akpm@linux-foundation.org>
>>>>> Cc: "Liam R. Howlett" <liam@infradead.org>
>>>>> Cc: Vlastimil Babka <vbabka@kernel.org>
>>>>> Cc: Mike Rapoport <rppt@kernel.org>
>>>>> Cc: Suren Baghdasaryan <surenb@google.com>
>>>>> Cc: Michal Hocko <mhocko@suse.com>
>>>>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>>>>> Cc: Nico Pache <nico.pache@linux.dev>
>>>>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>>>>> Cc: Dev Jain <dev.jain@arm.com>
>>>>> Cc: Barry Song <baohua@kernel.org>
>>>>> Cc: Lance Yang <lance.yang@linux.dev>
>>>>> Cc: Usama Arif <usama.arif@linux.dev>
>>>>> Cc: Kiryl Shutsemau <kas@kernel.org>
>>>>> Cc: linux-mm@kvack.org
>>>>> Cc: linux-kernel@vger.kernel.org
>>>>> ---
>>>>>  include/linux/page-flags.h | 22 +++++++++++++++++++++-
>>>>>  mm/huge_memory.c           |  1 +
>>>>>  mm/internal.h              | 11 +++++++++--
>>>>>  3 files changed, 31 insertions(+), 3 deletions(-)
>>>>>
>>>>> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
>>>>> index 0da1f1ec2e230..0abc933fdb45b 100644
>>>>> --- a/include/linux/page-flags.h
>>>>> +++ b/include/linux/page-flags.h
>>>>> @@ -101,7 +101,7 @@ enum pageflags {
>>>>>  	PG_owner_2,		/* Owner use. If pagecache, fs may use */
>>>>>  	PG_arch_1,
>>>>>  	PG_reserved,
>>>>> -	PG_folio,		/* Do not use: reserved for folio identification */
>>>>> +	PG_folio,		/* Page belongs to an rmappable folio */
>>>>>  	PG_private_2,		/* If pagecache, has fs aux data */
>>>>>  	PG_reclaim,		/* To be reclaimed asap */
>>>>>  	PG_swapbacked,		/* Page is backed by RAM/swap */
>>>>> @@ -571,6 +571,26 @@ FOLIO_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>>  	__FOLIO_CLEAR_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>>  	__FOLIO_SET_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>>
>>>>> +/*
>>>>> + * PG_folio is set on every page of a non-hugetlb rmappable folio at folio
>>>>> + * allocation/initialization and cleared when freed to buddy allocator.
>>>>> + * hugetlb folios and zero folios (order-0 or huge) do not have it.
>>>>> + */
>>>>> +static __always_inline bool PageFolio(const struct page *page)
>>>>> +{
>>>>> +	return test_bit(PG_folio, &PF_ANY(page, 0)->flags.f);
>>>>> +}
>>>>> +
>>>>> +static __always_inline void __SetPageFolio(struct page *page)
>>>>> +{
>>>>> +	__set_bit(PG_folio, &PF_ANY(page, 1)->flags.f);
>>>>> +}
>>>>> +
>>>>> +static __always_inline bool folio_test_rmappable(const struct folio *folio)
>>>>> +{
>>>>> +	return test_bit(PG_folio, const_folio_flags(folio, FOLIO_HEAD_PAGE));
>>>>> +}
>>>>> +
>>>>>  /*
>>>>>   * Private page markings that may be used by the filesystem that owns the page
>>>>>   * for its own purposes.
>>>>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>>>>> index 9bb4b7bb37ef8..dfa0ad8f524be 100644
>>>>> --- a/mm/huge_memory.c
>>>>> +++ b/mm/huge_memory.c
>>>>> @@ -3861,6 +3861,7 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
>>>>>  		 */
>>>>>  		new_flags.f |= data_race(folio->flags.f) &
>>>>>  				((1L << PG_referenced) |
>>>>> +				 (1L << PG_folio) |
>>>>>  				 (1L << PG_swapbacked) |
>>>>>  				 (1L << PG_swapcache) |
>>>>>  				 (1L << PG_mlocked) |
>>>>> diff --git a/mm/internal.h b/mm/internal.h
>>>>> index 23c6b6d19b6af..eba5cff203763 100644
>>>>> --- a/mm/internal.h
>>>>> +++ b/mm/internal.h
>>>>> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(struct page *page)
>>>>>  {
>>>>>  	struct folio *folio = (struct folio *)page;
>>>>>
>>>>> -	if (folio && folio_test_large(folio))
>>>>> -		folio_set_large_rmappable(folio);
>>>>> +	if (folio) {
>>>>> +		int i;
>>>>> +
>>>>> +		for (i = 0; i < folio_nr_pages(folio); i++)
>>>>> +			__SetPageFolio(folio_page(folio, i));
>>>>
>>>> Hello Zi!
>>>>
>>>> Do we need this on tail pages already? As far as I can see, the functional
>>>
>>> Yes. This paves the road to memdesc where each page’s memdesc will have
>>> the page’s type. For folios, pages within a folio will have a folio page
>>> type (to be precise, willy’s memdesc has file folio and anon folio and
>>> hugetlb might be hugetlb folio).
>>>
>>> After this patchset, the plan is to make page_folio() to return NULL
>>> for non-rmappable pages, so a per-page flag is needed.
>>>
>>>> checks all use folio_test_rmappable(), which only looks at the head page.
>>>> Only the DEBUG_VM checks in patch 24 and dax_folio_init() itself test tail
>>>> pages. Could marking just the head avoid the +47% on unzeroed order-9
>>>> alloc+put, and the second set of vmemmap templates in patch 16?
>>>
>>> This is the performance cost of the folio page identification,
>>> but in reality, I am not sure when a folio will be allocated without zeroing.
>>> So the cost might not be visible.
>>>
>>
>> Page cache readahead, khugepaged and THP migration all do, although the I/O
>> or the copy probably hides most of it (I havent measured).
> 
> Got it.
> 
>>
>>> If you have a better idea on how to reduce the overhead and keep the per-page
>>> identification, I would love to incorporate it into the patchset.
>>
>>
>> The prep_compound_tail() idea from your cover letter works well. I tried it
>> with a new ALLOC_ flag passed from the folio allocators to prep_new_page(),
>> diff below. Allocating an order-9 folio without zeroing (batches of 128, in a
>> VM) takes 578 ns before PG_folio, 1128 ns with this series, and 683 ns with
>> the diff. Order-0 and order-4 don't change. Maybe this could be folded into
>> this series instead of doing it later? (I have added the diff I used at the
>> end to test, generated by claude)
> 
> Great! I will try to incorporate your idea. Instead of adding
> prep_rmappable_page(), I might change page_rmappable_folio() to call
> prep_compound_head() and prep_compound_tail() and move page_rmappable_folio()
> inside prep_new_page(). I can also drop page_rmappable_folio_unfreeze()
> since folio_ref_unfreeze() will be sufficient.
> 

Sounds good! Yeah it was just PoC to see if the regression can go away,
would need to be worked on properly.

> Thank you for your review and code. :)

No worries! I will try and review the rest of the patches next week,
The sashiko feedback on patches 20 and 22 is real, but apart from that most
of them patches looked good to me.

Happy holidays!
Usama

> 
>>
>>>
>>>> The DEBUG_VM checks would then have to test only the head instead of the
>>>> first and last mapped page, and fsdax could mark all pages at memmap init,
>>>> as you already plan.
>>>
>>>
>>>
>>>>> +
>>>>> +		if (folio_test_large(folio))
>>>>> +			folio_set_large_rmappable(folio);
>>>>> +	}
>>>>>  	return folio;
>>>>>  }
>>>>>
>>>>>
>>>>> -- 
>>>>> 2.53.0
>>>>>
>>>>>
>>>
>>>
>>> Best Regards,
>>> Yan, Zi
>>
>>
>> diff --git a/mm/compaction.c b/mm/compaction.c
>> index 571ab64177ba..b413dcac5559 100644
>> --- a/mm/compaction.c
>> +++ b/mm/compaction.c
>> @@ -1888,16 +1888,17 @@ static struct folio *compaction_alloc_noprof(struct folio *src, unsigned long da
>>  	dst = (struct folio *)freepage;
>>
>>  	post_alloc_hook(&dst->page, order, __GFP_MOVABLE, ALLOC_DEFAULT);
>> -	if (order)
>> -		prep_compound_page(&dst->page, order);
>>  	cc->nr_freepages -= 1 << order;
>>  	cc->nr_migratepages -= 1 << order;
>>
>>  	if (page_has_movable_ops(&src->page)) {
>> +		if (order)
>> +			prep_compound_page(&dst->page, order);
> 
> movable_ops has no high order pages, so this can be dropped.
> 
>>  		set_page_refcounted(&dst->page);
>>  		return page_folio(&dst->page);
>>  	}
>>
>> +	prep_rmappable_page(&dst->page, order);
>>  	return page_rmappable_folio_unfreeze(&dst->page);
>>  }
>>
>> diff --git a/mm/internal.h b/mm/internal.h
>> index ea70b01a1d1b..68874dd4fda0 100644
>> --- a/mm/internal.h
>> +++ b/mm/internal.h
>> @@ -840,17 +840,19 @@ static inline struct folio *page_rmappable_folio(struct page *page)
>>  }
>>
>>  /*
>> - * Turn a freshly allocated, fully prepared page that is still frozen
>> - * (refcount 0) into a rmappable folio with a refcount of 1. The folio is
>> - * set up before it is unfrozen: speculative references (e.g., GUP-fast)
>> + * Turn a freshly allocated page that is still frozen (refcount 0) and already
>> + * has PG_folio set into a rmappable folio with a refcount of 1. PG_folio must
>> + * be set before the folio is unfrozen: speculative references (e.g., GUP-fast)
>>   * can succeed as soon as the refcount is 1.
>>   */
>>  static inline struct folio *page_rmappable_folio_unfreeze(struct page *page)
>>  {
>> -	struct folio *folio = page_rmappable_folio(page);
>> +	struct folio *folio = (struct folio *)page;
>>
>> -	if (folio)
>> +	if (folio) {
>> +		VM_WARN_ON_FOLIO(!folio_test_rmappable(folio), folio);
>>  		folio_ref_unfreeze(folio, 1);
>> +	}
>>  	return folio;
>>  }
> 
> this is almost the same as folio_ref_unfreeze(), so can be dropped.
> 
>>
>> @@ -884,6 +886,15 @@ static inline void prep_compound_tail(struct page *tail,
>>  }
>>
>>  void __prep_compound_page(struct page *page, unsigned int order);
>> +void __prep_rmappable_page(struct page *page, unsigned int order);
>> +
>> +/* Prepare a page of any order as a rmappable folio, with PG_folio set. */
>> +static inline void prep_rmappable_page(struct page *page, unsigned int order)
>> +{
>> +	__SetPageFolio(page);
>> +	if (order)
>> +		__prep_rmappable_page(page, order);
>> +}
> 
> Basically, we clearly separate compound page preparation and rmappable folio
> preparation. I think it is an improvement.
> 
> <snip>
> 
>> diff --git a/mm/page_alloc.h b/mm/page_alloc.h
>> index 5a5a90907ec1..d4632e715074 100644
>> --- a/mm/page_alloc.h
>> +++ b/mm/page_alloc.h
>> @@ -57,6 +57,7 @@
>>   * alloc_tag_sub_check().
>>   */
>>  #define ALLOC_NO_CODETAG       0x1000
>> +#define ALLOC_RMAPPABLE	       0x2000 /* set PG_folio, needs __GFP_COMP */
> 
> I think this new ALLOC_ flag clarifies the allocation intention and is a good addition.
> 
>>
>>  /* Flags that allow allocations below the min watermark. */
>>  #define ALLOC_RESERVES (ALLOC_MIN_RESERVE|ALLOC_HIGHATOMIC|ALLOC_OOM)
> 
> 
> Best Regards,
> Yan, Zi

