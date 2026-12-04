Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399293;
	b=aZ6Xgdv8eFmGOxnJrtsO/5wTfK8Gnc72jl5zqxaDElukkUJhGBHYgLQOJX88omdMZtS7
	 tu+OOnum/4kMzcQMji/kSKwe+C4HrOj3GRJzS46yASE/gGKgpE1iyi+ig9h7UUycaDZZE
	 7QGMBqONzvO3NJANFN/Ue7Iz13EN3zg6aqdjSww64M3RqmDb0pvRm5DbBC+ThTaLi5h4v
	 PYuzQQQWe/y+HhTWhOLYpDIE58IrvvNiQ/iFNKpu4+98RnYbW0nIlM6R2cO7HMsTDZ2Jd
	 G6DhQNjutOGyJ0npvWfiqMiZBsFTwFQYdvCjhLojj6uXkhKCg36M6TSHtN5Xw3zN7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
	b=TDSzruwHs+WKbHc4Ez6JyVqoqIP2YAzD+x+RyL2/H1O0qnNYvRjAujoXirqMqlC1LJeV
	 y0HnkQbMqWM1FAAUWuH5oA9sTPWtqefBNpVrPeOc2mAsl8AuwjYHL1D/iPTzsGU9hrQ1w
	 8IgfyPdkdkpA9cHhbOVns8//+PL40CciGIcxZJ272ZsAz4CX47KGJ4kFiw8ewEOTiPP6Z
	 15IZsm8wdilE76p1qFeOs+4UvJgQ6hom9+JC8d62wWw7YDvO2d+KTuZ7IeI89jQuEgsup
	 dkZ/SANpUaT3heWPWintlcDd3OD+6fxrG1U4bQt5zV0x6IaBFCVXsvXnDZbc1NcwIwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fe2XOvV+;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A14E606A32C
	for <nvdimm@lists.linux.dev>; Fri,  4 Dec 2026 15:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A14E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fe2XOvV+
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1596211eec.1
        for <nvdimm@lists.linux.dev>; Fri, 04 Dec 2026 07:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796399292; x=1797004092; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=Fe2XOvV+6XWUtCTbDNdfPMTWgYjYCd9rXIzi6BMkRac3xvDW3tLtq2OOWmI7jxhqqL
         aWmEqsMejEn1P+d+UK1eKMprT1tceViTUL3tdLVhvRnQUlEKLDhjwFN9J05WjWAzZCt1
         o2Mz1j03+lWFj5g2nIZFmCCQ7gMnna0UpdsBF1FFFUtkmSDImStp8BPZ7m808cssqDuA
         9CmPvTnBa5OYwPTuI3fxgUyJQdZ/vdVXlrHqI9GeXirgINi2JMLIYpPtZzkaQG/vfbC7
         NCjaYqrgz6kk3xD41UI+TCmsXxHAGZA5/xhnosqphzpHoVMU6z1XUm9yetibM9wJKL3T
         2qKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399292; x=1797004092;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=GCKKHHZ/6TNkR9wD/HYD9I9iZvjsmei/DXiZ1lVm4nvG1wB/g/q/rv1iaGJsSJxbxW
         z04BpX3+Iqi9b2trCpsd7J/cf+1hdyT9WhP4HLFovqQhv4FH4ox/JmL/aUzw/kkUalS4
         GngRDZRZzWiWtOWm8ndQtR0dtBIW95qQCinUld5YSRe0wImARSotXPkmxEvOT8OKHW8/
         NNZaHEe7pE29p2CLMEYMff+HUktfK8yEs56H4QtYQhxuid2OjtQLKs7LjAVywEeDgNec
         7r4DAALeucF6gLGNl61Q/K0P2JQisCtVpGpyFZgndmvalYuNigTVaL5q3CSOyyH/wfgd
         gY3Q==
X-Forwarded-Encrypted: i=1; AL+hErHsJ+DE7kUikn+S5/GNCkxa4iwGO49xKYEsoMGJ0NaQPAz+f8sCsy7SJMDOYjLIms/NHuD6bEw=@lists.linux.dev
X-Gm-Message-State: AB4q+uF5W9vzyhmW60Lemo5Wq/8cztQieNg2xeRMUKIFTkzwXk418Dq7
	pI8RPWjECJv6zodSinSJz8fm87qUOj3avYXVwSyM5tNlimdFrVkKmStNNMf49bYIC7xnRdOC9U5
	RF05g1sbO4rusDGAWjlvA/hdYAQ==
X-Received: from dybnq7.prod.google.com ([2002:a05:7300:e507:b0:351:4a2a:1ece])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr2901220eec.30.1796399291578;
 Fri, 04 Dec 2026 07:48:11 -0800 (PST)
Date: Fri,  4 Dec 2026 15:47:50 +0000
In-Reply-To: <axErzFs_riTWoR9a@monoceros>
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
 <20261202001946.1226273-7-suseendranb@google.com> <axErzFs_riTWoR9a@monoceros>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204154752.3621702-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
From: Suseendran Bhaskaran <suseendranb@google.com>
To: "=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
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
Content-Transfer-Encoding: quoted-printable

Hi Uwe,

Thank you for the review. All three points make sense.

On Thu, Dec 03, 2026 at 09:50:56AM +0100, Uwe Kleine-K=C3=B6nig wrote:
>>  #include <linux/platform_device.h>
>> +#include <linux/mod_devicetable.h>
>
> Please don't add that header. I work on removing it and
> <linux/platform_device.h> already gives you struct platform_device_id.

Will drop it in v1.

>> +	struct memregion_info *mri =3D dev->platform_data;
>
> IMHO this should be const, I think that needs another const for
> alloc_dax_region() so that should probably go to a separate patch.

Agreed. I'll make alloc_dax_region()'s range parameter and mri const in
a separate patch in v1.

>> +static const struct platform_device_id dax_hmem_ids[] =3D {
>> +	{ "hmem" },
>> +	{ "extmem" },
>
> Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

Will switch both entries to `{ .name =3D ... }` in v1.

Thanks,
Suseendran
