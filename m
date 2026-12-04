Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351310;
	b=MoCQ/ovH1zeojWVmnwhe1Y7+pTzQdtxB18XgyVpWMu95ZY4EbmjFT0ifACwpeY4Kw/lJ
	 Chjon3g2VujUjdF6O6+EozoDJp+sYEffG4xlRkrmZVYTwRoojJtnBtSL682qU4SYpvlyX
	 stIDjlP/29Hagssg1aA0ENbDFGmlFXSgSSHcyFkQrI4bIAvMeWosb6f217ZrAdR+oUfRg
	 W+9TmBkX82Dvw2q+h7Dnp4AHCT9ND1+HebSHjBM/nI+jgS8q/M/yNleLINmL+OceuJaMF
	 Ht4VQO6PY1H8XvfadtgPWrUAETg6GbCLkj1NRwUXpCUIkODHjOv9IE89Zy2JHU7Ha4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WlGwHfmjPP/rOFe5OjKvZy7t4wbqFInkqVQd67VLbyw=;
	b=s8TOHepLwYim9A0EelOFnGdNbE3xw4lagKOJS8lIef6XB4phGzzPn4qKRt+ukKUMHpxk
	 l3rmyYA2xmi/nTimDQLZgTO2DmQ57kEKSs2DzZPHB8eH+WWT6aRLyGN/Nunv4rhzn2Mqo
	 E/H4HEnqWvGHjhtcEWFlEposdl+BnMJLpjqWvacW1YsVF8qq2I5U9Xs478iSHz0O4BNqu
	 Ady4wkbZCCru7Xd2IQ2HY7j+x6HqBYdQMtyx97wR0EYrx+q2YW98qd0N5gA+TZAscttvG
	 4qOJLk5yHvPLeSFgVQDLemkS+9qQ4Yg/GEC9vSR7cjvFX+wmAsRwD/oT3aIvKchP2dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh9xaSOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196F5606A330
	for <nvdimm@lists.linux.dev>; Fri,  4 Dec 2026 02:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh9xaSOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4811F000C2;
	Fri,  4 Dec 2026 02:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351309;
	bh=WlGwHfmjPP/rOFe5OjKvZy7t4wbqFInkqVQd67VLbyw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hh9xaSODImiaINoB+AD1j+rY24CKLrn2Y9jeGEvHNo2j0p8+znFQX1vIMpGQD30q5
	 UwKmCtCk27o3Oklrc7WUOB9Dygff8WaWMtrg6RoLpyAHcv+Wq8N2McXIyc0pzldRH1
	 3FaW0QLIk7rOsd4uGyLh6lHifE5/3sC2nPDvSPfdtZC95INGVNVaApf1N/92UoTwUu
	 0zgZVx4qvR7MNxXQTlQ0J4FTF1oc03dd0GCPIH5PQwPytuWRHGLnwkzj2ZRVobvmby
	 Lles/8PagjcbQE56Zc6KzTdpINnYUx6blLuUi9nnwBtAWJxhuf0e+E1pe2e6mt+miP
	 NK5w3/tR02Kvw==
Message-ID: <sashiko-outbox-248972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvdimm: add missing prompt for NVDIMM_KMSAN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: nvdimm@lists.linux.dev
In-Reply-To: <179635015160.74470.1493242467117928008@163.com>
References: <179635015160.74470.1493242467117928008@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:28:29 +0000
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvdimm: undersized altmap reservation in nd_pfn_init() with
  NVDIMM_KMSAN
- [Low] nvdimm: NVDIMM_KMSAN prompt lacks depends on NVDIMM_PFN
--

commit 56c04a3394507617001fb5a7be4447d1a5e74f98
Author: Pengpeng Hou <hppiscas@163.com>

nvdimm: add missing prompt for NVDIMM_KMSAN

This commit adds a Kconfig prompt string to NVDIMM_KMSAN so the option can
be selected when KMSAN is enabled.

> diff --git a/drivers/nvdimm/Kconfig b/drivers/nvdimm/Kconfig
> index 44ab929a1ad54..7db8fb321279c 100644
> --- a/drivers/nvdimm/Kconfig
> +++ b/drivers/nvdimm/Kconfig
> @@ -122,7 +122,7 @@ config NVDIMM_KEYS
>  	depends on (LIBNVDIMM=3DENCRYPTED_KEYS) || LIBNVDIMM=3Dm
> =20
>  config NVDIMM_KMSAN
> -	bool
> +	bool "Support KMSAN debug builds with oversized struct page"

[Severity: Medium]
Does making NVDIMM_KMSAN selectable expose an undersized altmap reservation
in nd_pfn_init() that fails namespace creation with -ENOMEM?

With KMSAN enabled on x86_64, sizeof(struct page) is 80 bytes, so a 128 MiB
section needs 2.5 MiB of vmemmap across two 2 MiB PMDs.  For a 128 MiB
namespace with 2 MiB alignment, nd_pfn_init() rounds offset to 4 MiB and
__nvdimm_setup_pfn() sets altmap->free to 1022 pages after the SZ_8K reserv=
e.

When devm_memremap_pages() calls vmemmap_populate_hugepages(), the first
2 MiB PMD in altmap_alloc_block_buf() consumes 510 pages for PMD alignment
plus 512 pages for the PMD itself.  That exhausts altmap->free before the
second PMD is allocated, returning -ENOMEM.

Because nd_pfn_init() persists pfn_sb via nvdimm_write_bytes() before
devm_memremap_pages() runs, the undersized dataoff remains on pmem and
subsequent probes keep failing until the superblock is cleared.

>  	depends on KMSAN

[Severity: Low]
Should NVDIMM_KMSAN also depend on NVDIMM_PFN, like NVDIMM_DAX does?  The
only consumer is page_struct_override in drivers/nvdimm/pfn_devs.c, which
drivers/nvdimm/Makefile only builds when CONFIG_NVDIMM_PFN is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179635015160.74470.=
1493242467117928008@163.com?part=3D1
