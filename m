Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895074;
	b=vi0eBlYAGeP/blRICo/Bge43yKTeOA+GAaLRLOUd2VFT7Xl+I5kRKibyM7kLXxvhw/XJ
	 BAogqCxtRsScEgqNbmH5g2jDSt7D1N/zWvFJd3LaN68IyFE4CK8E5OVP46JHcBIKn1qSt
	 tR0QG3LTvWei+69/MpZ9GLvgzTDW+aGUYxGXJRcBv5C0RguKCLEv67CQqEsBeG7dfNgkv
	 27XHP6cmgZiWYKXoSAbvA8iA4/VyqvRLwsUb6IjTyNIknNO/U+B1ZXuNrtjmjOU5VTPre
	 6iyHZao3J4YBw23LfINxlLWjVzGSGeYIOequmDsNByJ11Ip/1rMhJECOR2sT1f0A64w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PNZzrGlv7NitGZsCaxdxlK2dnuJvmBSibRYOYIoaS5M=;
	b=g2+jUx1g2X6pSOWSCwdeaXEaatRX0a/PTWC2WgnN2lkk+mzGVRhIkxEZgIKk/BG2sJ3q
	 i5apESUQm1NGU6GG8HLtARzvd4xTcv5ELIjbZuWix2p8Gu7ylvH0m/Xsi7NWIL9Ub1L39
	 DGZVD7Uq1cHB1S0jV4yC5KGVm+MO/hgeZoJYP2a7b+E/QVo9bHLVN0qH0Wv3S/7LdZTU2
	 DgqvnIZJXaKEAYmgw2OrbGN4T5fRGFO51Wgei0sYUZnAckCNxePsUxZxWgFB5sdpBkEEE
	 H05m9A8cksLYNdrtnIAUXaw/tfWw4GKts7D4wmG8w97XsSFOvvnfr7l9jQGsaSfOelA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHpW7A3J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE027606A31A;
	Mon, 21 Dec 2026 23:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHpW7A3J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67B251F000D9;
	Mon, 21 Dec 2026 23:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895073;
	bh=PNZzrGlv7NitGZsCaxdxlK2dnuJvmBSibRYOYIoaS5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FHpW7A3J+ye8EcpiPxLXyMuA5aNZW52yoNhP8h2W+2XSKOZfYNx7dfY94O9zC5f2Y
	 S4NE9Xstw2R8lUQHKxzKh+laLDTGv8X49osCq2/f6C4tBwRLBxiRxwwlmstf2Qo5MP
	 xt0tAplhwUdBUJ8eqzNrD6vmpxjcdxok5L3Iy3NNiiM6Zbkug0kWtE5BCb4hTWD2vq
	 f4fIDAxND1KD27jilatX99TAvKKndzAwPrt+UV6TrnDy8x2qypkm2gqkQGfjoONjkP
	 6g30NBfzreDUgdWCkYMJ9YcaAwE9YW1JARPCvPdS4TsiiZisKNFsgsBYbR0FaH6H0c
	 7bADJKveibAkw==
Message-ID: <sashiko-outbox-283468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/10] nvdimm: ramdax: Allow untainted use of
 driver_override
Reply-To: sashiko-reviews@lists.linux.dev
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261220231616.2142382-4-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-4-dakr@kernel.org>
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
Date: Mon, 21 Dec 2026 23:17:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvdimm: ramdax: missing non-OF device validation in
  ramdax_probe()
--

commit 74fceae4075b488269ebbe41ab0783866995e4dc
Author: Danilo Krummrich <dakr@kernel.org>

nvdimm: ramdax: Allow untainted use of driver_override

This commit sets .support_driver_override on ramdax_driver so ramdax can
bind via driver_override without the allow_driver_override boot parameter.

> diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
> index e76fca736d767..4965bff9b6b4e 100644
> --- a/drivers/nvdimm/ramdax.c
> +++ b/drivers/nvdimm/ramdax.c
> @@ -272,6 +272,7 @@ static struct platform_driver ramdax_driver =3D {
>  	.remove =3D ramdax_remove,
>  	.driver =3D {
>  		.name =3D "ramdax",
> +		.support_driver_override =3D true,
>  	},
>  };

[Severity: Medium]
Should ramdax_probe() validate non-OF platform devices before opting into
untainted driver_override?

When dev_of_node(&pdev->dev) is NULL, ramdax_probe() does not check
pdev->name (for example against "e820_pmem") before walking global legacy
PMEM resources:

drivers/nvdimm/ramdax.c:ramdax_probe() {
	...
	nvdimm_bus =3D nvdimm_bus_register(dev, &nd_desc);
	if (!nvdimm_bus)
		goto err;

	np =3D dev_of_node(&pdev->dev);
	if (np)
		rc =3D ramdax_probe_of(pdev, nvdimm_bus, np);
	else
		rc =3D walk_iomem_res_desc(IORES_DESC_PERSISTENT_MEMORY_LEGACY,
					 IORESOURCE_MEM, 0, -1, nvdimm_bus,
					 ramdax_register_dimm);
	...
}

Because walk_iomem_res_desc() walks the global iomem_resource tree
regardless of pdev and ramdax_register_dimm() calls memremap() without
reserving the region, binding ramdax to an unrelated non-OF platform device
succeeds and aliases the same physical memory.

Concurrent ramdax_get_config_data() and ramdax_set_config_data() calls on
two ramdax buses then race on the aliased 128 KiB label_area under separate
nvdimm_bus->reconfig_mutex locks, or corrupt live e820_pmem data.

ramdax_probe() also calls nvdimm_bus_register() before checking device
compatibility on either path, transiently creating and tearing down an
ndbus whenever an incompatible device is bound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220231616.2142=
382-1-dakr@kernel.org?part=3D3
