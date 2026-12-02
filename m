Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170811;
	b=u06OWS3xzQOao1FawsbjDXOaLkt2bRgfi/mBO/tFzBLg8fbrAKkT32XFMb3ZqACjSxh0
	 qo9TxJkspRDYNQcA67paiLhcuMxNSafscgp3LyjsEYXQSDWY0q/fdj05/xzpAvhfi2xp6
	 /eQhKuf3GCJYU81DnNcTMo4MGgWs9akMYZdEzcRRXMynjC2C9msUy8R+0mGKbi/Ezd6Jm
	 /n/AhFv2hIck+YZv32bVmox4VdPzWwXjkvqxs9pKaVF+7ELhWxdEKbhQJxWOfkVPiBmFT
	 z3pyQn44lD91o4gK1C2qBrXMUFCSGneXmhio0PbzWLxFYFBbI8e20BZJQp8TwON5w0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
	b=NsUkvIQqvAvOdzciHOkHWpBKIqixcS7fS5x70W7Uy5TxGFTCffv5ny/0tUtNH9BC5ODm
	 6jyGFbXPQaVEmS5kDzUQXXleP9NICQ4ai2aJLHaLMPptPdCH6llqTYJoml+p5v9w4ZBVZ
	 tr1D48UAdlaXbc2e6nK1aFaSLj+TqG8WX8G6C3v437iweQ1wQ0QizOjGInBq2ybrGuI2b
	 7IgJt9HiPar4HUKw033mRbkgaWgkWVgfx4OMUG9SU8s7vHYJHe1fRUb76A5mSkwKZ9hig
	 vROgk5+lCPkYxxQ/bHL5mrGl6Jyp6LTMy0qmJZMo6qgq3f/DoG/LFSmJWIV+VdVIbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ISbBf90a;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2D2606A325
	for <nvdimm@lists.linux.dev>; Wed,  2 Dec 2026 00:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D2D2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ISbBf90a
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so17643859c88.0
        for <nvdimm@lists.linux.dev>; Tue, 01 Dec 2026 16:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170810; x=1796775610; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
        b=ISbBf90aov7B+IboYai8BiixLD2Pj97WnyZaCJh36ZN1wdoMrvr2vK3dOVYDlx2wA0
         32b2Sy8dvNZuk0dT+O6bxgbN5SkMueF1rtLv0raR7/n/Hdxb4JJxxf9J1e+Mu5OIVW1F
         HDE4ZNhZfzrTk+9x9WzMCFXjRPOK0uD6IVI4zSbsQveq4G9kjgjc3lrGPI/V9lNf+B8a
         IIzSy32iGC4oLD4+G6QkVj/N1RcoabviBTbAsOUYU3/1n4/xVmvg3Wv3xrI7vW5WFjgw
         NQVWjD9DGeHQzh2M3ggwcwhs5ayDnu5ZIBHyRTMJu/MHappZBwO14SBOVaX/JM1Px3GO
         IkqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170810; x=1796775610;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
        b=vwqDhMZjyLoLby6Q2vtJcKe2xqmzWtYayzgbXSt3sQ29jpXJ5MrCADFidgaES9/Xbu
         RICe6AEDFfwOlKyg5QioND5JGj86yzK71kdaWf5VgDoIWYMZK1pghWae5FAyoVzvxVZm
         Vi0wqpK1Fua7zRJg92pRU7AMmptKYduujRnmi1SzR+MP/M8LTqgPCJ6S5tJQsbYLHC/o
         mRNmJCilsp6T68TYTF3CZXwTzdonvV8zm8+HrLxX/zt89SYPFEDEIJo/6i9XMY0XOh4C
         vYzB0ZxKQtwPwYIJFQov1MRXvkfuIPhjK004uyX22YoFYC2Smfc6QBcEilu0sT7Dlk+l
         d6Nw==
X-Forwarded-Encrypted: i=1; AL+hErELzpmuA1zRgRkNt1ECCKqVqnQjmEXd8KjVNOHjvHU9HL1ZERKlg9HBh/4ZMYao8H2lfHAt/zA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9RARJs7+v+shPoCTB2pWtjkCMc5fHyoPagoEql/WJlIhRwhvCs
	4ZrOa8qBXRYEW/SANYViWyeU7SD4Kh+AtC4ng+Jw+IgX5PnL5YZa+W3CDiDOi4hP5UwTJsBem0d
	F7mJTrtzmocNZBPmDYH5teMPikA==
X-Received: from dlbtu5.prod.google.com ([2002:a05:7022:3c05:b0:1a7:44f:3bc7])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:ea46:20b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b556918196mr36130179c88.39.1796170809975;
 Tue, 01 Dec 2026 16:20:09 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:38 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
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
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-4-suseendranb@google.com>
Subject: [RFC PATCH 03/11] x86/mm: add early direct-map unmap helpers for boot carveouts
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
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
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"

init_mem_mapping() maps all memblock.memory ranges (populated from
E820_TYPE_RAM) into the direct map and records them in pfn_mapped[]
before NUMA discovery. Leaving memory carved out after SRAT setup in
pfn_mapped[] and the direct map causes three problems:

 - With CONFIG_KASAN=y, kasan_init() allocates writable shadow RAM (1/8
   of the carved size) from remaining System RAM and conflicts with
   kasan_add_zero_shadow() on ZONE_DEVICE or memmap_on_memory hotplug.
 - arch_add_memory() ignores non-PAGE_KERNEL attributes (such as
   pgprot_decrypted() or pgprot_noncached()) when direct-map entries are
   already present.
 - Unbound ranges stay mapped in the host direct map until a driver binds
   them.

Add arch_boot_carveout_early() to trim carved PFNs from pfn_mapped[]
before kasan_init(), arch_boot_carveout_unmap() to split straddling
1 GiB PUD leaves and unmap PMD-aligned carveouts before SMP bringup, and
an empty arch_boot_carveout_enable() stub for architecture parity.
Runtime arch_add_memory() and arch_remove_memory() remain unchanged.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/x86/mm/init_64.c          | 85 ++++++++++++++++++++++++++++++++++
 include/linux/memory_hotplug.h |  4 ++
 2 files changed, 89 insertions(+)

diff --git a/arch/x86/mm/init_64.c b/arch/x86/mm/init_64.c
index 2a635b7f78ea..d027438c6bc8 100644
--- a/arch/x86/mm/init_64.c
+++ b/arch/x86/mm/init_64.c
@@ -31,6 +31,8 @@
 #include <linux/memory_hotplug.h>
 #include <linux/memremap.h>
 #include <linux/nmi.h>
+#include <linux/overflow.h>
+#include <linux/range.h>
 #include <linux/gfp.h>
 #include <linux/kcore.h>
 
@@ -1281,6 +1283,89 @@ void __ref arch_remove_memory(u64 start, u64 size, struct vmem_altmap *altmap)
 	__remove_pages(start_pfn, nr_pages, altmap);
 	kernel_physical_mapping_remove(start, start + size);
 }
+
+static int __init split_direct_map_pud_boundary(unsigned long vaddr)
+{
+	unsigned long base_pfn;
+	unsigned int i, level;
+	pmd_t *pmd_table;
+	pgprot_t prot;
+	pud_t *pud;
+
+	if (IS_ALIGNED(vaddr, PUD_SIZE))
+		return 0;
+
+	pud = (pud_t *)lookup_address(vaddr, &level);
+	if (!pud || level != PG_LEVEL_1G || !pud_present(*pud))
+		return 0;
+
+	base_pfn = pud_pfn(*pud);
+	prot = pud_pgprot(*pud);
+	pmd_table = pmd_alloc_one(&init_mm, vaddr & PUD_MASK);
+	if (!pmd_table)
+		return -ENOMEM;
+
+	for (i = 0; i < PTRS_PER_PMD; i++)
+		set_pmd(&pmd_table[i],
+			pfn_pmd(base_pfn + i * PTRS_PER_PTE, prot));
+
+	spin_lock(&init_mm.page_table_lock);
+	paravirt_alloc_pmd(&init_mm, __pa(pmd_table) >> PAGE_SHIFT);
+	set_pud(pud, __pud(__pa(pmd_table) | _KERNPG_TABLE));
+	spin_unlock(&init_mm.page_table_lock);
+
+	update_page_count(PG_LEVEL_1G, -1);
+	update_page_count(PG_LEVEL_2M, PTRS_PER_PMD);
+	flush_tlb_all();
+
+	return 0;
+}
+
+void __init arch_boot_carveout_enable(void)
+{
+}
+
+void __init arch_boot_carveout_early(phys_addr_t start, phys_addr_t size)
+{
+	unsigned long start_pfn = PFN_DOWN(start);
+	unsigned long end_pfn = PFN_UP(start + size);
+	unsigned long low = 1UL << (32 - PAGE_SHIFT);
+	int i;
+
+	if (start_pfn >= end_pfn)
+		return;
+
+	subtract_range(pfn_mapped, E820_MAX_ENTRIES, start_pfn, end_pfn);
+	nr_pfn_mapped = clean_sort_range(pfn_mapped, E820_MAX_ENTRIES);
+	max_pfn_mapped = nr_pfn_mapped ? pfn_mapped[nr_pfn_mapped - 1].end : 0;
+
+	if (start_pfn < low) {
+		max_low_pfn_mapped = 0;
+		for (i = 0; i < nr_pfn_mapped && pfn_mapped[i].start < low; i++)
+			max_low_pfn_mapped = min_t(u64, pfn_mapped[i].end, low);
+	}
+}
+
+int __init arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size)
+{
+	phys_addr_t end;
+	int err;
+
+	if (!size || check_add_overflow(start, size, &end) ||
+	    !IS_ALIGNED(start | size, PMD_SIZE))
+		return -EINVAL;
+	if (WARN_ON_ONCE(!after_bootmem || num_online_cpus() > 1))
+		return -EBUSY;
+
+	err = split_direct_map_pud_boundary((unsigned long)__va(start));
+	if (!err)
+		err = split_direct_map_pud_boundary((unsigned long)__va(end));
+	if (err)
+		return err;
+
+	kernel_physical_mapping_remove(start, end);
+	return 0;
+}
 #endif /* CONFIG_MEMORY_HOTPLUG */
 
 static struct kcore_list kcore_vsyscall;
diff --git a/include/linux/memory_hotplug.h b/include/linux/memory_hotplug.h
index ec71debc0673..10527722057a 100644
--- a/include/linux/memory_hotplug.h
+++ b/include/linux/memory_hotplug.h
@@ -140,6 +140,10 @@ extern void arch_remove_memory(u64 start, u64 size, struct vmem_altmap *altmap);
 extern void __remove_pages(unsigned long start_pfn, unsigned long nr_pages,
 			   struct vmem_altmap *altmap);
 
+void arch_boot_carveout_enable(void);
+void arch_boot_carveout_early(phys_addr_t start, phys_addr_t size);
+int arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size);
+
 /* reasonably generic interface to expand the physical pages */
 extern int __add_pages(int nid, unsigned long start_pfn, unsigned long nr_pages,
 		       struct mhp_params *params);
