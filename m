Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926405;
	b=cGHsN5LylAnvkjfBj4qajqIniFDpAML07Hot4tu2szp/oYE03FRBkVn8e18goEYrsxGS
	 J4sVKfgNaAqSwLJ2iM9Js3srT4COw/wUPqQIqqxuIrHn3dK7Uf/5ggb3DoJ/uERzBueJt
	 Iqpg3mlMI7ClnhhB0SBe5S0+7+rXRQG9NmCDXC3pW5QkMqsYOWa5xhNyvic9ruMQxoZHt
	 rnof19DafPlzdwsQxFiPFRHuuSHDVfa1QQylDh+/A3vX7HdvwmwMkFP7aLVQh2mCQMozv
	 bwSx2URhQIGVtU+mAkg78njC8EnsjBLUkD/uylYBTR+bjznwMDeDjGkq24vB3gWZoTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sSITGhS4cASYzcJ0cEZ8CK66/CBvYWMAPMI4wsyJ4oo=;
	b=izBLVTX2jEPh401sn9lwqTkm9TXXO+s/2PxcEIOHwxbPIhc5ioxNdGckYLJvAFP/Co2V
	 hKsmLriYJNDXw2HDZLfYueRWtrfqTJyIxGBEg/J6PjPTWGArj5eXxGUL9/y+j6yD7xMFb
	 NHxR3v3XsZfgCJ6nRkVE1Xp/Ecb1j1UhXD0+mqGPiulGV6WIfTsA3AjcjX4dCCrIqLvL0
	 duMCtacC/MH+JrkopgLLz4rXnxqQmc/vXynEnf7IKZoVcAd8f1x3v0UxZS43Ye8sCVIlD
	 /ToY33cQ45Al4pil67fJZ+wNORvMAZbBrIb+sQmUR7lNulxL0kuvu0VwNOAWt+YXIRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rx7hGxVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3531D606A33A
	for <nvdimm@lists.linux.dev>; Tue, 22 Dec 2026 08:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rx7hGxVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECEB71F000D9;
	Tue, 22 Dec 2026 08:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926405;
	bh=sSITGhS4cASYzcJ0cEZ8CK66/CBvYWMAPMI4wsyJ4oo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rx7hGxVb+IjY1v9YvS6RXP9aZ0CZy/zLVuT0mTEwbDczAhThesU1JRUefXEIVWild
	 1XNgr8QC9LG2rth3jxLphsOo1QR5iKJBl31M6LXCz66yP2E7rCSF/P/gbMaD2V7Mo2
	 kpRpWwglPVML6f1nK7jTz8a9xucq+kuVHZkSwwgvH3VF8WX+KctWAlfZh6B13YNFBJ
	 XnUeyfKcwJ252PGLQTS9cxFYPr2ADWaDpLa89+QfU6AXvJ8TGnRTgGGSDnB8WCM4dB
	 Dan5IMCz1o+nOOI76qaWnCpPAEphXjbu3A2qKlUk85n3BeGEwFCeDlQWDjZ8bKNHBo
	 GeXPDc/mYcneA==
Message-ID: <sashiko-outbox-283947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] acpi/nfit: register shutdown_dimm_notify before taking
 init_mutex
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: nvdimm@lists.linux.dev
In-Reply-To: <179792580793.243262.7865154376873012493@whu.edu.cn>
References: <179792580793.243262.7865154376873012493@whu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 08:00:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] acpi/nfit: use-after-free of nfit_mem in shutdown_dimm_notify()
- [Medium] acpi/nfit: skipped shutdown_dimm_notify() registration after
  _FIT OOM
--

commit 024f08a1e254547ce6a65d09f2964951e907989e
Author: Keqin Zhang <2024302183046@whu.edu.cn>

acpi/nfit: register shutdown_dimm_notify before taking init_mutex

This commit moves the devm_add_action_or_reset() registration of
shutdown_dimm_notify() from acpi_nfit_register_dimms() into the initial
nvdimm_bus setup block in acpi_nfit_init(), before init_mutex is acquired.

> diff --git a/drivers/acpi/nfit/core.c b/drivers/acpi/nfit/core.c
> index 591d2608374f7..c1adf9ff35e0a 100644
> --- a/drivers/acpi/nfit/core.c
> +++ b/drivers/acpi/nfit/core.c

[ ... ]

> @@ -3097,6 +3096,11 @@ int acpi_nfit_init(struct acpi_nfit_desc *acpi_des=
c, void *data, acpi_size sz)
>  		if (rc)
>  			return rc;
> =20
> +		rc =3D devm_add_action_or_reset(dev, shutdown_dimm_notify,
> +				acpi_desc);

[Severity: High]
Does registering shutdown_dimm_notify() here cause a use-after-free of
nfit_mem on teardown?

nfit_mem_init() -> __nfit_mem_init() runs later and allocates each
struct nfit_mem with devm_kzalloc_obj() on acpi_desc->dev, linking it
onto acpi_desc->dimms.  Because devres unwinds in LIFO order, those
nfit_mem objects are freed before shutdown_dimm_notify() runs.

On driver unbind, module unload, or probe failure after nfit_mem_init(),
shutdown_dimm_notify() then walks acpi_desc->dimms and reads and writes
the already-freed nfit_mem entries.

> +		if (rc)
> +			return rc;

[Severity: Medium]
Can an allocation failure here leave shutdown_dimm_notify() permanently
unregistered across subsequent _FIT updates?

When no boot-time NFIT table is present, acpi_nfit_update_notify() calls
acpi_nfit_init() on the first _FIT notification.  If this
devm_add_action_or_reset() returns -ENOMEM, acpi_desc->nvdimm_bus remains
non-NULL and acpi_nfit_update_notify() only logs the error.

A later _FIT notification then skips the !acpi_desc->nvdimm_bus block and
still runs acpi_nfit_register_dimms(), installing acpi_nvdimm_notify and
taking nfit_mem->flags_attr references that are never cleaned up on
remove or module unload, leaving a dangling notify handler in ACPICA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179792580793.243262=
.7865154376873012493@whu.edu.cn?part=3D1
