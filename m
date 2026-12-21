Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895076;
	b=0dXU77aPhDn51zbKIoRzcWp0eCiHwIbXbKvGioayXHfimeZDElMYxxz7xEYe49+hmn1d
	 +wExJsFcnZ31ZfIYeFofEU1zuiTxbwqRe150bu4IVzQC3TmPrD4ssRTX9MnrPG3U9Z0/F
	 +rXuFBElQsrNz4kCEEAY0qwpruWr4WmbHsyFEhdPSZe7H2ZD/nouvx879hj4wY35ExZhy
	 wCB2Y+WMuZbKrm+aHBL5iz1n/Kh4TnQjAF4D/Zxuep/A4Qy/hnZU5zB+9WOZcNGEEThyC
	 gtCc9or0GjcvXmitGbSuOQbWYu0vcGdEN5xEHDYVkCCFeVw3YTghO37GCCHwhrYToLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LiSP4sIV/mNa1B8gn7ZJG4mFhgG7D47KSufW7hgzotQ=;
	b=OPW29Rjj1ypSjvn0//l6i7ccVdnm56ZJrtLbFDRsgf+3BjxKUYgq9RWXRCnJfgm4H7EF
	 NbO0GHZ1JpPU74rDoYuQ8jWm3KOQ5MkNrCk2z1e5LfRFjJs/jFEJLHvwWyCGp+XIxVMT4
	 fhIUvCIQxKMyrGJi7hcnjTIOFEf+toKu5x8e6qZpvcrJcfOmLoV3C3WY1jzldF5DNGJXJ
	 eaKhfjRQMszFq2LvTgJgGfLjHJLE/AxOI+MNByD9mpYD+I/mewWrGwmhB4ph+Pq0HZVgh
	 csqduLNNV7jpHwm8AWKmf2CZG5y6GNyRWYqwC92uHM6690xXhBtiuTMfh6oqFr2D/qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkbnZrET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DFC606A699;
	Mon, 21 Dec 2026 23:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkbnZrET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5CC81F000D9;
	Mon, 21 Dec 2026 23:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895076;
	bh=LiSP4sIV/mNa1B8gn7ZJG4mFhgG7D47KSufW7hgzotQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bkbnZrETS7VzlPVOjC6hJraWj3yLPstiXIsB6v3rrcgAAK8lcnEtccq+Z93GEeb52
	 QWxNkExC+NovZldGRgumKILoHe503+lS3CG3oWtFljZqzs8R4PIGAzOYiS/xXl9Jnj
	 AQkpMFIgdEvZUf0ZrE+bJ3Wu7E8jAccl2Fz5EpekD5te1d5oNBkHHN+3iQ4tLifcta
	 sgZPyrRoss73i/BWjdx2O5aVJZ4GSTkYbuWRgc2W7Kwp7LDwLKu4kSrjOoUbFt4yTp
	 g59yYAGijCIakbaHJSqmwRpP1f6UcJb5ELO79ziFibZEjmPtdijEhbPs1TlWbluaCx
	 h2v/1Snk8SQ1g==
Message-ID: <sashiko-outbox-283475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/10] spi: Fix driver matching for devices created via
 new_device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261220231616.2142382-11-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-11-dakr@kernel.org>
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
Date: Mon, 21 Dec 2026 23:17:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] spi: partial match check in spi_match_device() leaves dead code
  and asymmetry
--

commit 4e97e9919b4ea9e75ae31267bf62bba72b01d42d
Author: Danilo Krummrich <dakr@kernel.org>

spi: Fix driver matching for devices created via new_device

This commit allows SPI drivers whose name matches the device modalias
(and SPI ID table, if present) to bind when driver_override is set,
without requiring .support_driver_override.

> diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
> index 8a06fb4e309a9..11fa7c919f6fd 100644
> --- a/drivers/spi/spi.c
> +++ b/drivers/spi/spi.c

[ ... ]

> @@ -561,7 +558,16 @@ static int spi_match_device(struct device *dev, cons=
t struct device_driver *drv)
>  	const struct spi_driver	*sdrv =3D to_spi_driver(drv);
>  	int ret;
> =20
> -	/* Check override first, and if set, only use the named driver */
> +	/*
> +	 * new_device sets both the modalias and the override to the driver
> +	 * name. If the driver already matches, the override only restricts
> +	 * driver selection; it does not force an otherwise invalid match.
> +	 */
> +	if (streq(spi->modalias, drv->name) &&
> +	    (!sdrv->id_table || spi_match_id(sdrv->id_table, spi->modalias)))
> +		return !device_driver_override_excludes(dev, drv);
> +
> +	/* Otherwise, check the override before normal bus matching. */
>  	ret =3D device_match_driver_override(dev, drv);
>  	if (ret >=3D 0)
>  		return ret;

[Severity: Low]
Should spi_match_device() run the full normal bus match before checking
driver_override, instead of hoisting only the drv->name =3D=3D spi->modalias
case?

Hoisting only the drv->name check leaves OF, ACPI, and other id_table
matches behind device_match_driver_override().  On a DT device matching
ti,dac124s085, setting driver_override to dac124s085 works, whereas
ti-dac082s085 is rejected despite matching via of_match_table and id_table.

This also duplicates spi_match_id() and makes the trailing
strcmp(spi->modalias, drv->name) =3D=3D 0 always return 0, since reaching it
implies !sdrv->id_table and the early check already handled matching names.

Factoring normal SPI matching (OF, ACPI, id_table, or drv->name) into a
helper, returning !device_driver_override_excludes(dev, drv) on a match,
and falling back to device_match_driver_override(dev, drv) > 0 otherwise
would treat all natively matching drivers uniformly and drop the dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220231616.2142=
382-1-dakr@kernel.org?part=3D10
