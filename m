Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170828;
	b=GfPt4tK4aOcmEnr/f7HzGupMR7COaovVCWXUVi/X5tBskRNpi2lnlOEsdSwW+ULEEX7E
	 i1wH4vRI6fi4NDnwPjhGcWz5BBz/Ywk1wHCgciCPKXmD4LGxC2hq6X9wwte76/xjpPU3c
	 WQVvV2GeASRpUkcqHSvsNdm1WN+pu/cQQSxBNwnGLStlOeZhZiSUo7MXVGu6IrXZ5sY6q
	 ftzlkZWO+6nVPhMyEPlWFVDEGl35rtpB2HLvkMSlgKWNx8mjePcZIDeLIAr9S9OJ0Er3t
	 bTF8JqC+rgxODVBRkTmEnKSvX9jkanwIVKnHOUzvLjRZM3g+7m7KNH48WFouIjhrH5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
	b=iJs0BLldnmsjutnMME+og71tXURZxWzq0G/VuzeRvuUHOXOM7dRKO7jKKhaIcrqptn6f
	 f0gI3i049Qn1nbEeM++qPFpHfg1r5N2mepzYCwUo0TktE5+X+WBdDXNgnQlrQ+r2cGNR+
	 3J03O1z29pf47XkRW3dsJdAg5qWdFsG3Oo/e9ONiOdRMhTjc693/DcbwKcyJwoiUieC/F
	 z1rn2v/W+7Z+YFCH6DporpAOhAVopF3RVTt3PI9KS7IGktU7KJyIuQXvF/oeuT9GSlonO
	 zTpn9u3YGZvmvicST4/z2haLQT9FXtnANbgjcHb7CsDIyxA938GvsoKFjgNrkymVfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YBnplhHx;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5B260A260B
	for <nvdimm@lists.linux.dev>; Wed,  2 Dec 2026 00:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F5B260A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YBnplhHx
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a08903566dso8819550b3a.0
        for <nvdimm@lists.linux.dev>; Tue, 01 Dec 2026 16:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170827; x=1796775627; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
        b=YBnplhHxsrW7w4BDXvszaXIhuoA8kW8Cky0zVJZDVQt5Y59rvHh24JDhhl7TXC4MfU
         W9tM8Dr8jqHDQZ9YXgj/IQqB2EEI4WuQf8BoMX3KvVr3ALDDZRW8BWgu4guZ7qW1SsLZ
         66VSSOCAHnS5lQMrC9Jee4z8vG87n5ghoGNnh9CU3ioK2FfecBiOhLG+hqWnj1+YNDHy
         fAabbH18NUmy1NgJvRKbdwG+RqB8VdUXL9ADGA7vN5enVnn1Xmj64nm7D6n7A/hnQNjY
         NMp6ofzdUFME2TcfM/8XavVPzww954VCI+xXkKdr38jD74W3Rvi1KJVNhzzb2OtLFRYI
         1ypg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170827; x=1796775627;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
        b=xAmWrI3EM4FJ6yeJU9o4RaZvWKBlf7Wt79a6j+8oMRU6xU59QMIw+PBIq+wA/M5DW/
         etFJ7oX8Cl8JyuoKOYYzZfldUTnIcgQxBRT9F0ZvJhN8IjDYP4GR/ZMoN2dJkA81iPNS
         LBN7KMBtFfN+RN780l51O3MmWQrfqnY1AR8xl4RdIlsZO9vgCWXj57NTMqGKlQN+ZEGx
         TTq3b+YXs1rn/+WSdUcZ3K+k8ruNmGWe6IQ6D368U4r28GXCRFdlXv6a7cqYlFIeiHe8
         5g7qcGzsry2iM4h/lZLPHE2LQ0mSt+4n2/5EYg+aP/UmmjQ7Z5aS3fBbtiwdlOKKSuWb
         3Kcw==
X-Forwarded-Encrypted: i=1; AL+hErE6Ayfpe8+9vTibVVtSp6WF24Umrz/bxARjitVvx60S8GIqqtwc0P+xUHyQegonvm4g3TgkRYk=@lists.linux.dev
X-Gm-Message-State: APuU4Z/WWTMQjcKw0CCMX5Rl7af46Ue1qqhI5SU4LsCuM7xkvm80mvgk
	ZY0VgVbb8TRquVmcvcwXe2ZtieJyb/z1ix/KpCjdE8IRGthUEOTmdyKLyg+T67+k+dO1G2buL2I
	p6CPU/f+7nRLSBl6ls11S2zFeUg==
X-Received: from pfbld1.prod.google.com ([2002:a05:6a00:4f81:b0:88f:f68e:660b])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:a4a:b0:3fa:c74c:756c with SMTP id adf61e73a8af0-4014e45e611mr30249926637.35.1796170827061;
 Tue, 01 Dec 2026 16:20:27 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:45 +0000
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
Message-ID: <20261202001946.1226273-11-suseendranb@google.com>
Subject: [RFC PATCH 10/11] x86/kaslr: avoid placing kernel in carvable high
 memory when extmem= is set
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

Cold-boot extmem= switches early memblock allocations bottom-up, placing
direct-map page tables right above the uncompressed kernel image.
Physical KASLR scans all RAM without checking extmem=, so placing the
kernel above 4 GiB lands the image and page tables inside carvable high
RAM -- breaking 1 GiB contiguity, preventing a clean max carve on
secondary nodes, or causing fixed-size carving to fail with -ENOMEM.

Prefer physical KASLR slots below SZ_4G on cold boot when CONFIG_EXTMEM
is enabled and extmem= is set, falling back to mem_limit if no slot
exists below 4 GiB. KHO bootmem placement and virtual KASLR are
unchanged.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/x86/boot/compressed/kaslr.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..73c672d6f2ae 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -33,6 +33,7 @@
 #undef _SETUP
 
 #include <asm/kexec_handover.h>
+#include <linux/sizes.h>
 
 extern unsigned long get_cmd_line_ptr(void);
 
@@ -74,6 +75,7 @@ static unsigned long get_boot_seed(void)
 #define MAX_MEMMAP_REGIONS	4
 
 static bool memmap_too_large;
+static bool extmem_cmdline;
 
 
 /*
@@ -271,6 +273,9 @@ static void handle_mem_options(void)
 
 			if (mem_size < mem_limit)
 				mem_limit = mem_size;
+		} else if (IS_ENABLED(CONFIG_EXTMEM) &&
+			   !strcmp(param, "extmem") && val && *val) {
+			extmem_cmdline = true;
 		}
 	}
 
@@ -823,11 +828,28 @@ static unsigned long find_random_phys_addr(unsigned long minimum,
 
 	/*
 	 * During kexec handover only process KHO bootmem areas that are known
-	 * not to contain any data that must be preserved.
+	 * not to contain any data that must be preserved. On cold boot with
+	 * extmem=, prefer slots below 4 GiB so neither the kernel image nor
+	 * bottom-up direct-map page tables land in carvable high RAM, falling
+	 * back to mem_limit if no usable slot exists below 4 GiB.
 	 */
-	if (!process_kho_entries(minimum, image_size) &&
-	    !process_efi_entries(minimum, image_size))
-		process_e820_entries(minimum, image_size);
+	if (!process_kho_entries(minimum, image_size)) {
+		unsigned long orig_gb_huge_pages = max_gb_huge_pages;
+		u64 orig_mem_limit = mem_limit;
+
+		if (extmem_cmdline && (u64)minimum + image_size <= SZ_4G)
+			mem_limit = min_t(u64, mem_limit, SZ_4G);
+
+		if (!process_efi_entries(minimum, image_size))
+			process_e820_entries(minimum, image_size);
+
+		if (!slot_max && mem_limit != orig_mem_limit) {
+			mem_limit = orig_mem_limit;
+			max_gb_huge_pages = orig_gb_huge_pages;
+			if (!process_efi_entries(minimum, image_size))
+				process_e820_entries(minimum, image_size);
+		}
+	}
 
 	phys_addr = slots_fetch_random();
 
