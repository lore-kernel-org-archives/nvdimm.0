Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287861;
	b=lxzw+o4xYnaTH2HOvhGRhCKggVZglgGPidKU5ST7PXafiekk7VApNSlNi3O0geDcLQjv
	 Rx20vx72tKnjbpu0V9NWuKjs9GEzGq3uqfOggBwf1x8f+mn6Na1Jq6rVt+9D34JsJVgsc
	 rrEvR2ChfbNeQa/TqIjdbtLv46NDcXlvKg5rBZ51dRslenncZMQqOGuHMz2U5j6lIm4SZ
	 l4Seb1N1LNG7AXkvarpV3DyGYAuemovGENYizsZL7SzWqrz6eyXMHD+I4U5BNpSUnIWrV
	 0/QoDD+nQVFnMsHmxZFeuu7/p029cYitmy/xjJYurn/RgFYe274aAviVxfWhVLBf5UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
	b=QruqFfHeKnGYOwVToSLnAqpOg+p4/o1urCuY3oz3HTxp0T6AFmYBH5ndJIO0aYiCilct
	 LSgQAnawBf1HMg3bX4CwjwPcz6zKslbWMrWdVKQ/G7h4rbLqTGpD8Dr4UkjhNVPbQWSaW
	 bTLEdvADdu8tAXsYS8/DinS55pTGBC0TGItLk01QoRIuWjnG06RYPFvyIDtyYNkCxralq
	 S+KA0GVAiCbGKvzIKoDlej0to4YMTZfhwOCQIPRQe8H57hLfrSRL9C572Pzns11d9uHTh
	 tHYVD9DhFE/rbItYRuLnOrKmxhdn16PDqyJ8ybC8rF1pc/P7uHZk4v6pYbWS5pDkUlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JHG7Qpin;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4E8606A322
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 08:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JHG7Qpin
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so95779555e9.2
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 00:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796287859; x=1796892659; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
        b=JHG7QpinL9jvSH4nzKiwjW1biIugP47KLh15rJsOU309c1K9ntyRQdfK+AS0LWs3hA
         rI+k+ji2sOoBYhMY7lPIr5VqN+lxMVRIZPeYFOQv7QnVgKjtLWn4/hIwrUxzqyfIvLaq
         MC8r8ixum0ki9bS30ZERnTzSAloemkd4YjZgpqjU+xxrXuH7KNEHNcqmYIJm4nBBYq3G
         yrBZJRHyUD9WcRV7ne4WM3wwTRxrZnUgvHLlefZZ/Vo/cyyvhD9JjI0Qe+HLBpz6P8qa
         hJg9U74Ml8idane3uSZr2EMQFdbSYK1X0zoiXbgTRNLRBpHTD+JpN42Nx+M3xul9gu4n
         gcOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287859; x=1796892659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
        b=KWSKKSwEuJnHVdfQGJSzXmHQdunxyAIr44xIKW9k/UV6nEbwCfHpW66axfvV/6vGpv
         F6OPgxfQ1JzCjI/ElK73r5WkF7NSdiP6KYTVRXrEjFTbmhGbqEoe5ov6ihNbM/DFcENh
         n/ocNCmZXGzwgzcLWp1GMBBk/SPOnGA2+UwpdFz+YssfYKnxQ2pYlU+lAcZ2WtgfqkQB
         BsAiMHgnKXR0p5hQSvjNl1Mrh/yTXkiMQYFx4Oq6ewftUaP88E22ObzFgQBkgQwUDCK3
         /3evoZcp/0ZP2L4DK2rhvvqlcH4o/rJoUxSfj+lXeKLtRARPNZkH2vG6EomdwPUU4oar
         F0fA==
X-Forwarded-Encrypted: i=1; AL+hErHI+uhF8pjT3+iHFhMkSbh9QpnNj+XaTVAOxZBvH2duSXBNemkLyyR0GwtDq1FXN4LZC7BomO4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/NKJd2wX9hAlQ4LJKSbzsxtpDuXs19c6xko/u+qFu8DwlerYKg
	5NpkvIoJqyroYAIUmbqnjW8eO37n5b9rhoUIMxTk7AMgrVNnT3mYfW08xp/6CtpOZgY=
X-Gm-Gg: AZFdTZexvn2uFaflIkFtf+Nf24yAdCCHC7WC9BmwAZL7dR7NnHYCGAzuG/VK8KK9nn5
	Z8hxfpKS1HwWxn+whCuHL0NOmMB/h0yuzq25Gkm8f0duUauw33Zncp0BHDeBFmS6OUIMbDDV+Bq
	rJZfzDtsLXFGfGcLYHBrLUvq/3oRVSzKZM9mYLdSytZIZQ6HPHW7jKs03S3lJSXq1NfQ8rA4ypt
	TYbZcrPN5uH0bwbbb2qdBwJyelPyr2K24U8anHYO2Uxn0xrILhRWKJPshyTJUi70/gJGYkZkNXf
	mBYW1OEjN5ufjXFN7fc8vHIEzwxxgkOOulcg3ktFeuUfAjUFdyntQU/Aq76jgIMlM7YGhlJV4H/
	xBaGox7bIQJ2GGQghvbWN2TNPQlalH1/QR5BnTlRhsUKMu8xuMOS3TWRjfZYlmODmppgXQdf7+8
	97Vyk5xX+y0Pjwm6Dll6Rfb3K25ZP75G5uLC/IB0r4MqHWyExUB0DVnrnII7GYnHqmHbJdkN/uG
	lMNRasEzaucXwO9PkFyWDPRM4jMoRJYVv1OsvbJYKP+yvfTdXkhke/hGGm1Lgz3Tq1QN4fkCYB8
	GrerIeSlU6Q3UF7y+g4irQK/gWULvoXq17HOPcxlpWEwtNoLxwWmgg4+Zb/p0nWZGKHRG9T5Xns
	pCsXYSH0TvQvTgLcavXwrAccqwgTRDdQe3M8=
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr1014372845e9.5.1796287858654;
        Thu, 03 Dec 2026 00:50:58 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00792dasm58876095e9.5.2026.12.03.00.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:50:57 -0800 (PST)
Date: Thu, 3 Dec 2026 09:50:56 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Dan Williams <djbw@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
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
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, nvdimm@lists.linux.dev, x86@kernel.org
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
Message-ID: <axErzFs_riTWoR9a@monoceros>
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="h4uphukzctstqz4h"
Content-Disposition: inline
In-Reply-To: <20261202001946.1226273-7-suseendranb@google.com>


--h4uphukzctstqz4h
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
MIME-Version: 1.0

Hello,

On Wed, Dec 02, 2026 at 12:19:41AM +0000, Suseendran Bhaskaran wrote:
> diff --git a/drivers/dax/Kconfig b/drivers/dax/Kconfig
> index 602f9a0839a9..834208398f4f 100644
> --- a/drivers/dax/Kconfig
> +++ b/drivers/dax/Kconfig
> @@ -29,7 +29,7 @@ config DEV_DAX_PMEM
> =20
>  config DEV_DAX_HMEM
>  	tristate "HMEM DAX: direct access to 'specific purpose' memory"
> -	depends on EFI_SOFT_RESERVE
> +	depends on EFI_SOFT_RESERVE || EXTMEM
>  	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
>  	default DEV_DAX
>  	depends on CXL_ACPI || !CXL_ACPI
> diff --git a/drivers/dax/hmem/hmem.c b/drivers/dax/hmem/hmem.c
> index af21f66bf872..e82ffbadfe20 100644
> --- a/drivers/dax/hmem/hmem.c
> +++ b/drivers/dax/hmem/hmem.c
> @@ -1,7 +1,9 @@
>  // SPDX-License-Identifier: GPL-2.0
>  #include <linux/platform_device.h>
> +#include <linux/mod_devicetable.h>

Please don't add that header. I work on removing it and
<linux/platform_device.h> already gives you struct platform_device_id.

>  #include <linux/memregion.h>
>  #include <linux/module.h>
> +#include <linux/string.h>
>  #include <linux/dax.h>
>  #include "../../cxl/cxl.h"
>  #include "../bus.h"
> @@ -11,24 +13,25 @@ module_param_named(region_idle, region_idle, bool, 06=
44);
> =20
>  static int dax_hmem_probe(struct platform_device *pdev)
>  {
> -	unsigned long flags =3D IORESOURCE_DAX_KMEM;
>  	struct device *dev =3D &pdev->dev;
> +	struct memregion_info *mri =3D dev->platform_data;

IMHO this should be const, I think that needs another const for
alloc_dax_region() so that should probably go to a separate patch.

> +	bool is_hmem =3D strcmp(pdev->name, "hmem") =3D=3D 0;
>  	struct dax_region *dax_region;
> -	struct memregion_info *mri;
>  	struct dev_dax_data data;
> =20
> +	if ((!is_hmem && strcmp(pdev->name, "extmem") !=3D 0) || !mri)
> +		return -EINVAL;
> +
>  	/*
>  	 * @region_idle =3D=3D true indicates that an administrative agent
>  	 * wants to manipulate the range partitioning before the devices
>  	 * are created, so do not send them to the dax_kmem driver by
>  	 * default.
>  	 */
> -	if (region_idle)
> -		flags =3D 0;
> -
> -	mri =3D dev->platform_data;
>  	dax_region =3D alloc_dax_region(dev, pdev->id, &mri->range,
> -				      mri->target_node, PMD_SIZE, flags);
> +				      mri->target_node, mri->align ?: PMD_SIZE,
> +				      is_hmem && !region_idle ?
> +				      IORESOURCE_DAX_KMEM : 0);
>  	if (!dax_region)
>  		return -ENOMEM;
> =20
> @@ -42,8 +45,16 @@ static int dax_hmem_probe(struct platform_device *pdev)
>  	return PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
>  }
> =20
> +static const struct platform_device_id dax_hmem_ids[] =3D {
> +	{ "hmem" },
> +	{ "extmem" },

Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, dax_hmem_ids);
> +

Best regards
Uwe

--h4uphukzctstqz4h
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRLW0ACgkQj4D7WH0S
/k66MwgAmH9uEwNJU6DB/+qFYCKOXR8/MjdClsWmq2yAkw9xyWML9a+dxyxkyuUu
32jzceMDw9qOKu7gfosMx/8MyJEjak2Tiqa99G5DllAJwJuRQ/IUkKC4FiGj/doa
A/fIHcYI26Ycl/1WLYRltbEb70hliibFD/iwaD9DXmsbnO9ZjAC7uQOL2tRR2e0x
+daX9+740Bq+VRn8ArBo4NfZ8qcClBUO/BqGKRChCD/mchAi9JVEoM+xTkDMpNGJ
7elxGRtaMi58K3cgQ+PhHMv86p3KNiQrDV0ieTrHE5fYPgRCKJ3R3EYyksgCRgqW
xg5Yl7jyK3vqj59vqtNg6l6afZCZ1g==
=ZpX0
-----END PGP SIGNATURE-----

--h4uphukzctstqz4h--
