Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257513;
	b=rwTdOEfs5jBxOtqQKf+8KVEgFd4QY08H6KkMfSIfwHZnL4XtWjcausa+RuWTTNky6lPP
	 TBF//AhTGH5DGnQtsyLSQjy6A4aQfTTSRzazD3ceg7cTYzogMC+o/A+oYigBC/MmbtTy0
	 HQZkAU1nL/XgzgSQo/Y8XyuDbByF7ALp+uLgzpX5maEEtQe1kLd57MwRVoV0OT21NHOLx
	 YKbrC7lZfCkNE70+XybOgVCrmaO5iBgSLNEHyjQfDwF3Tg9l3Rwohfo0754tdMt3QO1+P
	 aYgH19Q9Tsy5bDAp8J151/sgTCerFNaEROX++kTjtg2ip218zHpZMiWXF4wWnei85AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=F+5Ngi9w7Q4q5SmQnzGzUb43dpEkQG/nRC1G7qCCX6M=;
	b=QtNsm5VUlz//LN/rCbxxQ60F8foNQYjn8hABIJ2BVMcdtG/ttTltwcjIB8CK9to6tI60
	 VFELwPttOsNVBuHjB4ENi//Iclo5mrMC8rOgwBiyauiWI7YPZN3R22+3XDP5KVDvRv+8d
	 levMmMF4EZcWdJskdmt4Yby0wsqpB+3bnIdlJ3JtHz/7zQqREn6Qk4zO4kX8bnHhkIi1O
	 5VADDkZP0jwqF1U4CXijOb7HdKFsyMgMQAjEhuixuIok6ODXoxFT/ia9KKogWMbU7eX7t
	 QY3MUsstMX1gooJXfXliEx1cZSenOHVJv5L6XHI7S6kv6CD4+a/dJm8we122dsDRzEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qNxrm0Af;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFA4606A32F
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 00:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFA4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qNxrm0Af
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a06750c74fso10294165b3a.0
        for <nvdimm@lists.linux.dev>; Wed, 02 Dec 2026 16:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796257512; x=1796862312; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+5Ngi9w7Q4q5SmQnzGzUb43dpEkQG/nRC1G7qCCX6M=;
        b=qNxrm0AfovggGnEQhmhpF+ioD0oxuyBMJjM1RHIxAZ+yIYI4WFwIYZUBRj6mi9YUWd
         haYJCArUMUYiJODUNVRjYc3ZKw6fZNjVU6QOeqVUoijuxLBAi3yBI5YLEIl9+JyLReKz
         Db6RVx7PEDB437SdunD/A4PmuTO5Kh918JVdhFEPeF+qkUdp5iofW57TcYRYTh8ehQAD
         atISFKUkFlVWs4F802igI1tfL79JiWYLy+Q/Da+I+e9Nh7+PwADnG45N8eZoyNnWCaTN
         BBvCN3kOPdlkt0KSP/BKkUrSaPIsEioycbWziOCpW7+ghzDb0xHx8jbfxAzpzZEdOAV+
         HgUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257512; x=1796862312;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+5Ngi9w7Q4q5SmQnzGzUb43dpEkQG/nRC1G7qCCX6M=;
        b=vdkD2wWDz1ZLSGgP61zf6/sZFg82dIRCijRjx7ZpWKAEwz6C3901ABgUe15kDcx7Nz
         gSuL8Hg3zsXH3AB+QB8zUScQRdZyvcYb9k8mgz8kgT3cTLv7wthTNS3b+qT/v54AMjDp
         6eu1ABayqR59qENC0hb96u+58hOTQAwrKlyVY9tjdehCcNNP9HfG7ZK4A9koABHdWzwo
         OUcZNSXLH8QBgdP3XJMc6rZJop3YESCW/U9ZN7GMOwVjuuvDOCdVT39lNftHzbVoV6vN
         mQuYeqSj8Y9sA68oJ1FQjGduyRTf/CbhR/BQ5sJ5SbBndgZybVzx0w0Q1Y9tUS/0ZiVQ
         piug==
X-Forwarded-Encrypted: i=1; AL+hErH6bFEE6XVyf89JOTYsIBQMdPacrVhrTR8vvZDPliG/7BXfOJHrr4Jhjc/nKtBzb+aULT1lh3s=@lists.linux.dev
X-Gm-Message-State: APuU4Z/dfnP2n2pqiCPS0JRus7oBxHGnpsybBN36v3Tkod6RSplFcYr6
	Bbr47w1qqeLkJNb3DboVAm7LrdZzvfIRv4ff8EMfmx8El+G6je+mApmd1lWmiJ0KCz9sANZXlYI
	EScvSxqsieesOkBv/5WpdKp+/0w==
X-Received: from pfoa6.prod.google.com ([2002:aa7:8646:0:b0:8a1:6f:7af2])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:2c94:b0:893:32df:ebdd with SMTP id d2e1a72fcca58-8c8792a48d8mr40145387b3a.4.1796257511490;
 Wed, 02 Dec 2026 16:25:11 -0800 (PST)
Date: Thu,  3 Dec 2026 00:24:37 +0000
In-Reply-To: <38f6a880-b2ff-491a-910a-f003a01ca0e5@kernel.org>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <axAvBGwomUIAwRLo@kernel.org> <38f6a880-b2ff-491a-910a-f003a01ca0e5@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203002447.1164611-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 00/11] mm: NUMA-aware boot memory carving (extmem)
From: Suseendran Bhaskaran <suseendranb@google.com>
To: David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Dan Williams <djbw@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mike, David,

Thanks for taking a look and sharing your feedback.

On Wed, Dec 02, 2026 at 04:45:24PM +0200, Mike Rapoport wrote:
> I agree that we need a generic way to define memory carve-outs, but I
> doubt that a command line parameter is the way to go.

The primary requirements I am trying to address are:
 1. An arch-agnostic way to carve out memory across ACPI x86_64,
    ACPI arm64, and DT arm64 without per-host firmware changes.
 2. NUMA-aware carving without hardcoding machine-specific physical
    addresses or firmware holes.
 3. Preserving the exact carved ranges across KHO kexec.

Specifying the carveout via the kernel command line was the most
straightforward way I could see to satisfy those across both ACPI and
DT platforms. If you have a different mechanism in mind, I would be
glad to hear it and explore that direction.

> That sounds backwards to me. These ranges should not be mapped from
> the start.

Agree that not mapping them in the first place would be much cleaner.
Because init_mem_mapping() (x86_64) and paging_init() (arm64) currently
run before NUMA discovery (ACPI SRAT / DT), carving per-node in the
kernel meant RAM was already mapped and had to be unmapped pre-SMP.

Please let me know if there is a cleaner way to avoid mapping them from
the start (for example, parsing NUMA topology before setting up the
direct map, if that's an option).

On Wed, Dec 02, 2026 at 04:10:37PM +0100, David Hildenbrand (Arm) wrote:
> And I am also not convinced that we want more of special+weird core-mm
> infrastructure KHO for ("mm/extmem: preserve carved regions across KHO
> kexec").

The motivation here is live-updating hosts where carved regions back
running VMs and the exact same physical ranges and contents must survive
KHO kexec.

Existing KHO preservation mechanisms (reserve_mem= and
kho_preserve_pages()) operate on System RAM tracked in memblock.memory
with boot struct page arrays, whereas carved external regions are
removed from memblock.memory before struct page allocation. Because cold
boot specifies sizes rather than fixed physical addresses, Patch 11
saves the resolved region descriptors in a KHO subtree so the next
kernel revives the exact same ranges.

If there is a cleaner way to preserve those resolved ranges across kexec
without adding KHO support to core mm, I would be happy to explore it.

Thanks,
Suseendran
