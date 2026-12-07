Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665788;
	b=DRfrknuHa+zS1RrZmv/Omziuf1rS7AXCqGFYHSxHlqUYBMca6jrjaAuKLJ6f2RNJ1QVn
	 BOu5/9EDq2WDSB4/Uu7gJmW3ssH+pnyTGVOZVvuaqqHA8I2t3z5y+5I72qpFeESQ72Fdi
	 2MyLekMLsSV5pKAB9dxKNbu96wzVv+0qQSZuH4xS+5QQC2CN4s6OK1LZ31aeVuHFtyLHK
	 pW3A9g6FCfASwQ+Otw52a1x7FWO9AhkXLId4wdEeI3aw48zr/zVKPIZE+OY/QXy2P8nJL
	 5ZtmuXzlpSYiTztmDw3Pietm2A4s9StT08lKprbcjztuHtkeCdvKDi5EC2GwJfCPWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665788;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=eOqVEYqKENP1XfOFlVc57HH3SDj9PMYfwDGCMstvbQo=;
	b=XdVIrJn+5l9Kw93yARy4JUHEeIpLrSczqWe2PyH6Jbr3kxxdaDF06XF+rO3zHDDc18Ej
	 p5lkkq7ntySA1tE7KnKR1F4k9vLw8eEfm0Hc5thoRGu1XSLVyht6UEK6Q6nPhuMV57tAd
	 Piaa54hZvxnOu4X6tggFHKEb4dMbs0xO1ekOR5QVqEdHbZmVmZmSlgLUmV8/BKc6OtgUJ
	 yKmi6gC+uXNZv8j3MD3Dpkt0MyPEROYB8q7GxjeOCprPTpc0c1B65BJyy9N5VNnmHIWB5
	 ho5OKRLYSahGqmTbzSUtlgsCyismPJVZtxDoOv0BaXdxit1nuCwxyW55D/JqwDm9iQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPdSZ9m6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9FA606A692;
	Mon,  7 Dec 2026 17:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPdSZ9m6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6ACE1F00A1B;
	Mon,  7 Dec 2026 17:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665787;
	bh=eOqVEYqKENP1XfOFlVc57HH3SDj9PMYfwDGCMstvbQo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NPdSZ9m6JfY1W7kZeiWdc/PjJV0vPg81v9wS0O2ac4w1ncfJesZZDKgoXU8za/hD8
	 RMl6sAgndFAn/v7m7rx2ydatKWy+ardss/4FkQJ+OCH/hxIpg7Q1gBPiNEizd/IxNp
	 t8qK9fKcVxQAfT36Gcp7dOK6BrQMZYOMMRoYJY7Fbb9vyNlbw6ykaq2bsqSpb3/YPV
	 uP+APbqdE7R0We6wS2hIigF/oB6k8y4ctMpOIRUmK50Qfu9+ybQjaN9VsZHE5b/iaz
	 rReNNlBVUHs53lqEbsxAWh6DM/nmMoZ/YI1TGMdpCd17OwugHQjsbXe2XPumlk9xtT
	 xmcQRqTBgOhmg==
Message-ID: <e2fce073-d972-45bb-8377-3552b07a6dce@kernel.org>
Date: Mon, 7 Dec 2026 18:49:33 +0100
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
Subject: Re: [RFC PATCH 00/11] mm: NUMA-aware boot memory carving (extmem)
To: Suseendran Bhaskaran <suseendranb@google.com>,
 Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Dan Williams
 <djbw@kernel.org>, Alexander Graf <graf@amazon.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Changyuan Lyu <changyuanl@google.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang
 <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>,
 Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>,
 Mark Rutland <mark.rutland@arm.com>, Michal Hocko <mhocko@suse.com>,
 Oscar Salvador <osalvador@suse.de>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Peter Zijlstra <peterz@infradead.org>, Pratyush Yadav <pratyush@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan
 <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka
 <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
 kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, nvdimm@lists.linux.dev,
 x86@kernel.org
References: <20261202001946.1226273-1-suseendranb@google.com>
 <axAvBGwomUIAwRLo@kernel.org>
 <38f6a880-b2ff-491a-910a-f003a01ca0e5@kernel.org>
 <20261203002447.1164611-1-suseendranb@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261203002447.1164611-1-suseendranb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 01:24, Suseendran Bhaskaran wrote:
> Hi Mike, David,
> 
> Thanks for taking a look and sharing your feedback.
> 
> On Wed, Dec 02, 2026 at 04:45:24PM +0200, Mike Rapoport wrote:
>> I agree that we need a generic way to define memory carve-outs, but I
>> doubt that a command line parameter is the way to go.
> 
> The primary requirements I am trying to address are:
>  1. An arch-agnostic way to carve out memory across ACPI x86_64,
>     ACPI arm64, and DT arm64 without per-host firmware changes.
>  2. NUMA-aware carving without hardcoding machine-specific physical
>     addresses or firmware holes.
>  3. Preserving the exact carved ranges across KHO kexec.
> 
> Specifying the carveout via the kernel command line was the most
> straightforward way I could see to satisfy those across both ACPI and
> DT platforms. If you have a different mechanism in mind, I would be
> glad to hear it and explore that direction.
> 
>> That sounds backwards to me. These ranges should not be mapped from
>> the start.
> 
> Agree that not mapping them in the first place would be much cleaner.
> Because init_mem_mapping() (x86_64) and paging_init() (arm64) currently
> run before NUMA discovery (ACPI SRAT / DT), carving per-node in the
> kernel meant RAM was already mapped and had to be unmapped pre-SMP.
> 
> Please let me know if there is a cleaner way to avoid mapping them from
> the start (for example, parsing NUMA topology before setting up the
> direct map, if that's an option).
> 
> On Wed, Dec 02, 2026 at 04:10:37PM +0100, David Hildenbrand (Arm) wrote:
>> And I am also not convinced that we want more of special+weird core-mm
>> infrastructure KHO for ("mm/extmem: preserve carved regions across KHO
>> kexec").
> 
> The motivation here is live-updating hosts where carved regions back
> running VMs and the exact same physical ranges and contents must survive
> KHO kexec.
> 
> Existing KHO preservation mechanisms (reserve_mem= and
> kho_preserve_pages()) operate on System RAM tracked in memblock.memory
> with boot struct page arrays, whereas carved external regions are
> removed from memblock.memory before struct page allocation. Because cold
> boot specifies sizes rather than fixed physical addresses, Patch 11
> saves the resolved region descriptors in a KHO subtree so the next
> kernel revives the exact same ranges.

Maybe you'd want a way to represent them in memblock. mm/extmem.c sounds like
the wrong approach.

I don't want any further KHO special-infrastructure in core-mm.

-- 
Cheers,

David
