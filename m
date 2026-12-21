Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895075;
	b=kfTzDGgxXkhCr+BWIDGT7KLB7LMInZiIy5dosMdDn37WRNCmMYtUz0Btf6UHMa68SyUs
	 pHH/u03j+o02XPmx/59Z3XiQ/ASrKr+wp85jX5OxObwWPVrANs3jGe86MMwEwxfcc5YmI
	 xp40WFvnDaY+Hr3LMERF9i16fDTRrcXqQmsZSSWi2+5RBIA2OYn+pTPWkeEb7Ay0XkkMb
	 hf//tirhOGo2bnt7DeaCNk55FihzC1j4f41frC75NBp+/deNkrXA6QNOH7s2USEIaGr0h
	 ZwmBx0ZZ1AJxxvkBEY8m7RyyDuW1r+CiBMnfz8M60y4MfOubkZ8Cioy9Ng1Q0wkTpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZcS9FWkjVyprMOySMwhqRnPWxpuop+UW4Q9/DA1J7o8=;
	b=lg3JT6qVc9tlA4ob2TcU/QEr6iTm5PJ7UA5VHnCjmfRYptPLnywHRhgO2yM/O+iTNjLP
	 bpm6nyIlYhxQMavAWssDqMINqEbi9GbEGiNWkhEQJSzjmvGRj6jGq4APlDbHrQKMX0jge
	 2pAVm+oeu96OuqTDwpl2p+GHxqMRzeIEC4gO0cjh+JIoDcV6BZO+cboGBiFhE00VBqJ31
	 BeIEfAWapv6ILWDZKwVvYx7GpWEnmaZjz1plWjJXC5BFK/mQe+/A6MIFq7ZZ3ApamanYw
	 IuLyev/hT7eNw9VSET+NbNNkA09qsFt6u5Hcy+A7ZHwfzpy8YPG0o/aD4hyOhYWjdZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Raw5duB4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0B6606A68B;
	Mon, 21 Dec 2026 23:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Raw5duB4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018731F000DC;
	Mon, 21 Dec 2026 23:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895075;
	bh=ZcS9FWkjVyprMOySMwhqRnPWxpuop+UW4Q9/DA1J7o8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Raw5duB4ZfZb/pquqPucXFurJfeBMTeZzNJBn3ZqDgd3ORsKqAmnM9+gCTdrzcXgn
	 vwOkeh51uhMsp1sLnFHriEYaDz7iG7Dhe5W9W9RB1mQl7D80nEHOS79P5XwlxS8+JU
	 rexo0+DLkK2Iz7c+OG2umiWl2ttuY6lD6yj3ubG9v4gp91U8Lt7k9IbNEZ0D0G8VRD
	 z1O5VWOUhXUjmYLXhQfhveeJXAihToO1g9JJoph7qlhN4WYi+4uXFXE7fJg1gvu8aO
	 MLfsSyd9BZ5HsLbFOiccxdEIYxwkulXRJcE31kYqv5LWXjfzodTSHWT2G6Jt9aA53u
	 IEC5/xRmTYIQg==
Message-ID: <sashiko-outbox-283470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/10] bus: simple-pm-bus: Allow untainted use of
 driver_override
Reply-To: sashiko-reviews@lists.linux.dev
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261220231616.2142382-6-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-6-dakr@kernel.org>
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
Date: Mon, 21 Dec 2026 23:17:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bus: simple-pm-bus: mutable driver_override check in
  simple_pm_bus_remove()
- [High] bus: simple-pm-bus: NULL drvdata deref in runtime PM callbacks
- [Medium] bus: simple-pm-bus: TOCTOU on driver_override in
  simple_pm_bus_probe()
--

commit 67dfdc36968d14eef032d4f611f120e831eb5015
Author: Danilo Krummrich <dakr@kernel.org>

bus: simple-pm-bus: Allow untainted use of driver_override

This commit sets .support_driver_override =3D true on simple_pm_bus_driver
so userspace can bind simple-pm-bus to devices via driver_override
without tainting the kernel or setting allow_driver_override.

> diff --git a/drivers/bus/simple-pm-bus.c b/drivers/bus/simple-pm-bus.c
> index 535658ba5e4bc..e2bbe01109522 100644
> --- a/drivers/bus/simple-pm-bus.c
> +++ b/drivers/bus/simple-pm-bus.c
> @@ -159,6 +159,7 @@ static struct platform_driver simple_pm_bus_driver =
=3D {
>  		.name =3D "simple-pm-bus",
>  		.of_match_table =3D simple_pm_bus_of_match,
>  		.pm =3D pm_ptr(&simple_pm_bus_pm_ops),
> +		.support_driver_override =3D true,
>  	},
>  };

[Severity: High]
Can opting into driver_override corrupt runtime PM state when
driver_override is changed between probe and remove?

simple_pm_bus_probe() skips dev_set_drvdata() and pm_runtime_enable()
when device_has_driver_override() is true, but simple_pm_bus_remove()
re-checks the mutable driver_override attribute instead of drvdata:

drivers/bus/simple-pm-bus.c:simple_pm_bus_remove() {
    ...
	if (device_has_driver_override(&pdev->dev) || data)
		return;

	dev_dbg(&pdev->dev, "%s\n", __func__);

	pm_runtime_disable(&pdev->dev);
}

If userspace binds a device via driver_override and clears
driver_override before unbinding, simple_pm_bus_remove() calls an
unbalanced pm_runtime_disable(), raising dev->power.disable_depth from
1 to 2.  Because pm_runtime_reinit() does not reset disable_depth,
runtime PM stays permanently disabled for later drivers on that device.

Conversely, setting driver_override on a normally bound simple-pm-bus
device before unbinding causes simple_pm_bus_remove() to skip
pm_runtime_disable().  Concurrent runtime PM work can then race with
device_unbind_cleanup() while pm_runtime_reinit() leaves disable_depth
at 0:

CPU0 (unbind)                     CPU1 (pm_runtime_work)
__device_release_driver()
  simple_pm_bus_remove()
    /* skips pm_runtime_disable */
  device_unbind_cleanup()
    devres_release_all(dev)
      /* frees bus, bus->clks */
                                  rpm_suspend()
                                    simple_pm_bus_runtime_suspend()
                                      bus->clks  <-- use-after-free

Checking !dev_get_drvdata(&pdev->dev) in simple_pm_bus_remove() or using
devm_pm_runtime_enable() would avoid both mismatches.

[Severity: High]
Will simple_pm_bus_runtime_suspend() and simple_pm_bus_runtime_resume()
dereference a NULL bus pointer when bound via driver_override?

When simple_pm_bus_probe() returns early for driver_override, drvdata
stays NULL.  Unlike simple_pm_bus_suspend() and simple_pm_bus_resume(),
the runtime PM callbacks do not guard against a NULL bus:

drivers/bus/simple-pm-bus.c:simple_pm_bus_runtime_resume() {
	struct simple_pm_bus *bus =3D dev_get_drvdata(dev);
	int ret;

	ret =3D clk_bulk_prepare_enable(bus->num_clks, bus->clks);
    ...
}

If simple-pm-bus is bound via driver_override to a platform device that
already has runtime PM enabled (or rebound after the skipped
pm_runtime_disable() sequence above), unbinding calls
__device_release_driver() -> pm_runtime_get_sync() and triggers a NULL
pointer dereference.

Adding an if (!bus) return 0 check to both runtime PM callbacks would
prevent this crash.

[Severity: Medium]
Is there a race between driver_override matching and
simple_pm_bus_probe() that can cause platform_data type confusion?

bind_store() calls driver_match_device() before device_driver_attach(),
and driver_override_store() only takes dev->driver_override.lock without
device_lock(dev):

CPU0 (bind_store)                 CPU1 (driver_override_store)
driver_match_device()
  device_match_driver_override()
    /* matches simple-pm-bus */
                                  __device_set_driver_override(dev, "")
                                    dev->driver_override.name =3D NULL
device_driver_attach()
  ...
    simple_pm_bus_probe()
      device_has_driver_override()
        /* false */
      match =3D of_match_device()
        /* NULL, falls through */
      of_platform_populate(..., dev_get_platdata(dev), ...)
        of_dev_lookup()  <-- type confusion on platform_data

Because simple_pm_bus_probe() only checks if (match && match->data), a
NULL match falls straight into full initialization and casts arbitrary
dev->platform_data to const struct of_dev_auxdata *.  On an OF platform
device with child nodes and unrelated platform_data (such as OMAP
ti,sysc devices), of_dev_lookup() reads out of bounds and dereferences
auxdata->compatible as a string pointer.

In the reverse direction, setting driver_override between match and
probe on a genuine simple-pm-bus device silently skips clock setup,
pm_runtime_enable(), and of_platform_populate().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220231616.2142=
382-1-dakr@kernel.org?part=3D5
