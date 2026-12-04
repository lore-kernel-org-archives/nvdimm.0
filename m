Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415584;
	b=q+HamK2rXkAdQTCnSsxnTdYvg7QdKDYBzQGJW6v5iVjHU7CxavHPfEYve6Gj5rOFrqj2
	 MCOvXGWX568OszTixkGnM8Udqd3IvKo0sxQmv9XrDDeBisUHpUiAuptb/ajklLDIP4wM1
	 7gmCT/JKILcdqBEVhC1gBcbG0welynJhYt950cUjzjAED3P2yM1EIKBllmVNHIZYzg83U
	 GgIQVMsSub1FiucEXKx3L9Zra4lUfbWmMsWnk8m5zKFYD67xpy2X/CI8rhCfPVaWw0CvP
	 YI35u0lkZp9eGjX0+mkR7eHQPxYZGz+DD4hctrvsHMpahXEYr4XbqlCJsnPbvYoC41w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=w7ZUG4Zjdh7CYhPlx+AD79yJp4e0pZFEl3ZERG4+rOU=;
	b=MXGAp8lk0/+ERLLJnIP5OE1vfnZ0jPEx6a5zNFTo4f8ZrvVppqnyp2VUKIb18v0U5f0R
	 Od72NulhVZbDqIBgcHP+bPbl4yfJkfOmnRy/aUKYx19wIaZYcnSVL62Vv0g4LiZkmMjUL
	 pEXJop21RqZdIG5c3iwtYCz729lLN+TxwG3kE97KcfjIyKbCYSl5mutA0D13NHeLSVKXu
	 Hjd8KgQFMpH19ah3FHgwGk2t2QbQVSYQqsZEh0191JTbcuOSd/lr3GCMK36T9PI71UinZ
	 ftrMVfLkIFEkzqWkngkFJbTBODc8T9RG8G2QKeOTHk6Scpx1j8jNnbSdw4fgW4bftQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=flSKxMnr;
	arc=none smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0D3606A32F
	for <nvdimm@lists.linux.dev>; Fri,  4 Dec 2026 20:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C0D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=flSKxMnr
Received: by mail-yx2-f8.google.com with SMTP id 00721157ae682-8b35e6f613dso3697487b3.1
        for <nvdimm@lists.linux.dev>; Fri, 04 Dec 2026 12:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796415583; x=1797020383; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w7ZUG4Zjdh7CYhPlx+AD79yJp4e0pZFEl3ZERG4+rOU=;
        b=flSKxMnrcg+49n9SrC+uBSdliRdCjsNPwkKnNuiQD1YM22usPpVbUVGcPAqNRP9lwD
         UZPaEdRCRBrZhZoVd1gHgegu0tw5B9aNPgNaWMQLIEMxoktyJcyYVUlu5lU52wFJXaup
         UnC8XJhh6VzC3jQyS3QhNkseLncQHd72XybRY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415583; x=1797020383;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w7ZUG4Zjdh7CYhPlx+AD79yJp4e0pZFEl3ZERG4+rOU=;
        b=tfK09vZmjORflU0GTlNGUq6DvDECfTA2ywtaFZ5K5UH2DT+jU78pf0sdqSLOCQqdd8
         gjcACD/EuvAtJ2mmS4aJkkY7jV95bK7nLpAboTDYS7STi0vwo9lozVFo+InDHrKNYQi6
         EByy+2GY3hRKshLMbjKW2TRw8mWs/kURjkP3aM4nOJToYK13drVsKsGxrz5T/Nkx5Rts
         oW+8SCfIN4vH2v/Lf9rAfGhYe7omo2rOX45qlMLzeexLZNeje/e4brEiNq26/WF2S2Qy
         /9c/s1Lejsp5MTlv91phTLiJXhQl3STqb6Ua3WTIN/0EK1TICAwsjcDtYTewvgeo8WWE
         12BQ==
X-Forwarded-Encrypted: i=1; AL+hErFpv5b/Ey0Z7dEdU5hM7iwmd9BQm0aEAteMUHluRhuRYpsWIGPAEKhtCYtuO8P31bHlwR9Rtmw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGbPdSA0l/x+U0RJ/5C0ANnHUT8459TmPE0KBmGGirM+IfcorQZ
	+aPiVdOcUihuXI3pjFg3F+bjB9B5lA3y5Sv2h+ICkro0tegbYfwn6NzkiCAL0zc1P9E=
X-Gm-Gg: AZFdTZf2F3Ci6fTedGV4a3PuaMFmR2uLW/EQOVQmamD3E9qop/Zu1y3/1KRmzu3lrnB
	Lo1qIE0edUVD55YN4fbffc0aWS9/o/gFf4CHrbB2FD8UiqJ144oQXE+7eUGIbxvWnHjAb3B5hI8
	MIRJQVLrAb7fc5vTUlia/hnCI3qFYPYr2Oqk3M/zRcHqA0DR/rP9WyzTNSISETR0bgVkuTazQEU
	CkOpkh7iHplT+i61X1arMDCmZSUzgRtVV7/vd2Gz2skJ8Jsnxlo+ollAfvCA2KkYsA9Itle3VP4
	ap6b7lfwFZa71d/v18TTcGp7Lza4rRmo8QVkwDnw0tJNC1xu4Q+zM5Ytn331p7RokcySw2NwN8A
	zaUKkOp2Jy+crZpbLjGKL9XhenBUZDp83Y35qlzVtDVaFPDxLk/79IptGDn26j983dqs2F+x+8X
	p9dDvZi1jYy7zh/0EtRxgk9TASKNqIblLkU7CVgIvWeYa1dIzXA0o2G3RO+6X22Xv7/CQuZfqpz
	jKfqKDcbf96qQfCTwtAWwD0LGYNmi/XeEN4i899GVi1F4utbv1K+iuzSll15Ntg5g9+rijn179+
	YT/SsPo5D3uZbUMfpSfTag26faVxnrAGEcHFLmw2SU8hNvE88A6HTSWPfwfBA4v/5nbA039hmWO
	l7g66alZMKxMoFWhuAVCyvWqQloDQ8AzMo+pxCMxBfNFzQiVhKItDDezRNJn7rN0WQZ+Am7RjcX
	sq1gBH9K/S4eBCMUUnftkkjF2Jmha8+jmrPb4Pr6bx9qggAYJGgQ/U/SXrTy+iCHz8yFUMuax96
	PjkpBCrtts+kgilp+OfIeQ=
X-Received: by 2002:a05:690c:698c:b0:8b4:c1ef:7a62 with SMTP id 00721157ae682-8b660d910eamr14381187b3.49.1796415583109;
        Fri, 04 Dec 2026 12:19:43 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e12321sm13869297b3.44.2026.12.04.12.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:19:42 -0800 (PST)
Date: Fri, 04 Dec 2026 12:19:40 -0800
From: Chris Down <chris@chrisdown.name>
To: Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Dan Williams <djbw@kernel.org>,
	David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Changyuan Lyu <changyuanl@google.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>,
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>,
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>,
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Peter Zijlstra <peterz@infradead.org>, Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
	linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, nvdimm@lists.linux.dev,
	x86@kernel.org
Subject: Re: [RFC PATCH 01/11] mm/cma: clamp multi-range search to 4G and
	honor memblock flags
In-Reply-To: <20261202001946.1226273-2-suseendranb@google.com>
References: <20261202001946.1226273-1-suseendranb@google.com>
	<20261202001946.1226273-2-suseendranb@google.com>
Message-ID: <axMgXKkaFfD7OKoG@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Suseendran,

Suseendran Bhaskaran writes:
>It also passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
>choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
>mm_core_init_early() while kho_noprsrv_only is active and before
>kho_memory_init() reserves preserved pages in memblock.reserved, so
>ignoring choose_memblock_flags() can place multi-range CMA areas directly
>over KHO preserved memory.

This looks great, and I tested and the behaviour is much better,
thanks. As an aside, I'm about to post an RFC series which allocates
the hugetlb_cma area the same way as boot-time HugeTLB pages, so that
KHO doesn't count it when sizing bootmem. A side effect is that if
the next kernel can't fit the area in a single range outside bootmem,
it goes to the multi-range fallback instead of taking a range inside
bootmem. So that series makes this walk easier to hit after a KHO kexec,
and it can't go in without this fixed.

>Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
>Fixes: d59f43b57480 ("memblock: add support for scratch memory")

The 4 GiB part of this has since been fixed by Mike's "mm/cma: fix
handling of free ranges that cross 4G for multi-range areas" [0], which
is in mm-new now, so this patch no longer applies there. That also did
the #ifdef CONFIG_PHYS_ADDR_T_64BIT change, so what's left is the
memblock flags and the wraparound check below. With the 4 GiB part gone,
c009da4258f9 is no longer what's being fixed. The flags part goes back
to d59f43b57480, since the multi-range walk already used MEMBLOCK_NONE
before free memory in memblock could hold preserved pages.

>+		orig_start = max_t(phys_addr_t, start, SZ_4G);
>+		start = ALIGN(orig_start, align);
>+		if (start < orig_start || start >= end)

I don't think the wraparound can happen. For ALIGN() to wrap, a free
range would have to start within align of the top of phys_addr_t, and
memblock memory is nowhere near there. __memblock_find_range_bottom_up()
does the same round_up() without such a check, so I'd just drop it.

Perhaps you could send the flags fix by itself as a separate patch as
you offered in the cover letter? That would selfishly make my life a
lot easier, since then I can base my series on that.

Thanks!

Chris

[0]: https://lore.kernel.org/r/20261202113910.1412130-1-rppt@kernel.org
