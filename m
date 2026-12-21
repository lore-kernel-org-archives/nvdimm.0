Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895075;
	b=EZ+HJDm9QzhjbLrkSDdWeCsFo8DYbbWFTIeeNQcXynM+IJF1iwdiOdjnCg+2EoJmBYMr
	 vxNU97wTJ3eCBfIwRIyieME2zEB1RFdrGmyWVEsuozQDHHOqRzhwR8bkkJ938x0DG3Bir
	 dnSjAV5zhkKLC7kNLfTbD7tM/4J7pvMplvtXvwIRSRsiu+/sT3XrQr27y/+wBr/XCbsyG
	 pp2fhBzr/ipZ/S0RHc6PcLYT6xhx8ScmIPRVVVscVEcjkItf4K2UxoLBQ8OSm533FOfu/
	 yksir9rgr06iF3e/hrdOVzA7ktZI2foJJAKwY5A/2QjMiPBzXHBs0oqVxABf7PgZkfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hp6vWN+O5G6yn8GIBarOuRmfB9yYBQd+X+//0QFrpwY=;
	b=qsbF2NEZsPWXoz4qG52Ldi40rqTBz8gM7ou6fnB/QEBbF3PH/ajaRM+F9/mnvvXM+EgE
	 CaYm3/Hn17sZ/3f01N8glFqS+UqG1af8+srzPqLPApYwCZili3Q6b9qYFqg7kANJEv1oW
	 uYI6OyeATLPbNx9xkx4/pYGSCRKXJAi6S6t6tcZBENPsyxPOQ4K+2CESAqIfovpbl7emX
	 ZyNBpZqZCFepG+KJH8896OrmNnmNy8heBEHeR6o2DqQ6zTeP+FpxaWFiWIQREUkZt4JRW
	 ayRMOkoZS0JPHzI9/afXu5PNjyXOn44dslOLphXRJvopldy8tvKA68/o6xXmSwUV8ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT1HpPKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4252606A33E;
	Mon, 21 Dec 2026 23:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT1HpPKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321DC1F000D9;
	Mon, 21 Dec 2026 23:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895074;
	bh=hp6vWN+O5G6yn8GIBarOuRmfB9yYBQd+X+//0QFrpwY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CT1HpPKfQbBRaCMSVgKXFEHucGnEScT7hJsskcx45Jm1AtOa+v0gC5A2bfUFAjn55
	 9gF/EO+csoCFr3EQPXV8PUxbNZm/rSZjvEZJ81rIlNrosOw+C9+elT8PnlaYyxlzAY
	 62K40UEofdhyFbufK27gaMvgjig3Nqrp2lYB8nllXBbqFP53jV6wXF7Hj+RVwv0DTN
	 OBbOAv0HT0Dcp34QGnZ6vgoVDog0axthfPKadQ784+lqz8nGJqDux5c2lCQJfln4Fm
	 /895PU5JVesoeJmTDjdLFLi4iO7PZpBtwYKLga39F+JfMzb4ONIlw6Ujknm8qAL0WI
	 hy9l2muLNcU5w==
Message-ID: <sashiko-outbox-283469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/10] gpio: aggregator: Allow untainted use of
 driver_override
Reply-To: sashiko-reviews@lists.linux.dev
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261220231616.2142382-5-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-5-dakr@kernel.org>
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
Date: Mon, 21 Dec 2026 23:17:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gpio: aggregator: platform_data UAF/type confusion in
  gpio_aggregator_probe()
- [Medium] gpio: aggregator: wrong -ENODEV on non-DT override in
  gpio_aggregator_probe()
--

commit b0adbfab17a9872c78335ba75957151d3fbc45bc
Author: Danilo Krummrich <dakr@kernel.org>

gpio: aggregator: Allow untainted use of driver_override

This commit sets .support_driver_override =3D true on
gpio_aggregator_driver so userspace can bind platform devices to it via
driver_override without tainting the kernel or passing
allow_driver_override.

> diff --git a/drivers/gpio/gpio-aggregator.c b/drivers/gpio/gpio-aggregato=
r.c
> index dbf5115edceb0..39d85693ba0e3 100644
> --- a/drivers/gpio/gpio-aggregator.c
> +++ b/drivers/gpio/gpio-aggregator.c
> @@ -1660,6 +1660,7 @@ static struct platform_driver gpio_aggregator_drive=
r =3D {
>  		.name =3D DRV_NAME,
>  		.groups =3D gpio_aggregator_groups,
>  		.of_match_table =3D gpio_aggregator_dt_ids,
> +		.support_driver_override =3D true,
>  	},
>  };

[Severity: High]
Can binding an arbitrary platform_device via driver_override cause a
use-after-free or type confusion on dev->platform_data in
gpio_aggregator_probe()?

drivers/gpio/gpio-aggregator.c:gpio_aggregator_probe() {
    ...
	meta =3D dev_get_platdata(&pdev->dev);
	if (meta && meta->init_via_sysfs)
		init_via_sysfs =3D true;
    ...
}

Only devices created by gpio_aggregator_new_device_store() carry
struct gpio_aggregator_pdev_meta in dev->platform_data.  For example,
mdio_mux_gpio_probe() in drivers/net/mdio/mdio-mux-gpio.c stores a
devm-allocated struct in dev.platform_data without clearing it on remove.

Unbinding that device frees the allocation in device_unbind_cleanup()
while leaving dev->platform_data dangling, so rebinding it via
driver_override triggers a slab use-after-free read on
meta->init_via_sysfs.

On platform devices with foreign platform_data (such as leds-gpio), this
instead causes type confusion and an invalid _Bool load under
CONFIG_UBSAN_BOOL.

Should gpio_aggregator_probe() verify that the device was created by
gpio-aggregator before dereferencing dev_get_platdata()?

[Severity: Medium]
Does gpio_aggregator_probe() misclassify non-DT platform devices bound
via driver_override as configfs devices and break deferred probing?

drivers/gpio/gpio-aggregator.c:gpio_aggregator_probe() {
    ...
			if (!init_via_sysfs && !dev_of_node(dev) &&
			    descs[i] =3D=3D ERR_PTR(-EPROBE_DEFER)) {
				pr_warn("Deferred probe canceled for creation via configfs.\n");
				return -ENODEV;
			}
    ...
}

For an ACPI, software-node, or board-file platform device bound via
driver_override, both !init_via_sysfs and !dev_of_node(dev) hold.  When a
GPIO provider is not yet ready, -EPROBE_DEFER is converted into -ENODEV
with a spurious configfs warning instead of deferring probe.

Should configfs deferral cancellation check an explicit marker for
configfs-created devices instead of inferring it from !init_via_sysfs &&
!dev_of_node(dev)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220231616.2142=
382-1-dakr@kernel.org?part=3D4
