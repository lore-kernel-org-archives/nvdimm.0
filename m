Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905069;
	b=lztvpc40AbHkQ4x37FOHbMWnHDLdAz6eBxSXGXkWJNAJV01irNb8lFm9v+oDg559iQmB
	 2pgslX4zPY3PLPOn9pfOGcap+i52HhC+c1N1SyVYJq3Y/u61ZUESIO5k65HMuzR6uI35h
	 HtKQC7J3RRdue8f29sOBH2/pdtQ8dGB/jLgOYq4ZCnzWjSoUJgPoWusg3QbYxp2xqSbXp
	 QK6praw0fzh4/9HDOOQ0wr2SWoLcjyeGOfBX7haTKuzyLPxPaHhEDf8/sTa7L7PeC5mot
	 nHYP3S0Guf9qehvYPJQnry9NRMCaSMIxefdF+RIJfq9tFP+tngmliGdMdCzeVhTz82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B2XN2fBQrU/Rme9Fq2b9IFsrv9k8C/H6BbC1aeHaJ8M=;
	b=ZTDXyivv+QeGNnT6mDvOYpoxw3qZxpU9FLjGPruzyl9zxX2h6bDc343CQBCywFT1qyzH
	 u5kUQYCiNKQ44MloqF4wmLC6i3ExPDfp07c7LSR8oen3az+542frV+97PuulpMqQHqggQ
	 so2jkgKHREQQP3zuztACqZSMDFygcuBphtFgD8GuEqLmhy38Yz9no9GjqT0ZRBJhW9GxF
	 g+b3uUWWQjOf/+hyj6ZI4yEnN7DHgkMY/gFU9jPNr5Ka8dn/YIr7A0IU6VZ0BPEmrEhxI
	 i3j5WAxFEC5QZcacOU/LkKboCMdjkc7HBDjIYkMFCzaatIILNA8g0yC2OrFF/Kjidyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDCHUtxJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C946D606A31A;
	Tue, 22 Dec 2026 02:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDCHUtxJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88EAB1F000D9;
	Tue, 22 Dec 2026 02:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905069;
	bh=B2XN2fBQrU/Rme9Fq2b9IFsrv9k8C/H6BbC1aeHaJ8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WDCHUtxJ8sxULF9gi5USC69MUG555p9wuld9oxBgVRHq/Bo+FASobDUaItWSnWUUD
	 nbL00NGjZGMBUBDHRnoi75WdPASX5SSx6NXtL44jtN8viWC9v5ABYe1NYSP9ddkP21
	 Lxb5A/fJO8HbCByoXi9/06o8aSP09BWbFZylRvEBpR1ysUrCa+Ok1c+yi4g3esHGwu
	 HRYgbLmWTmOSZElEGabxAQyMr10zG9PgKDdrRYOzj39RJck5LjTjMKy6Fpm4pbGEnO
	 gfcS/YxSdk8j0HTDSMONlEdAVcT07qTf7G2b7acTXBhu4XHO5C79eavSvA0aqw7umb
	 BtHccfH8LMGwA==
Message-ID: <sashiko-outbox-283609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] libnvdimm/bus: flush async registration before
 kill_device() in ND_SYNC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaobin Huang" <huanggaobin23@semi.ac.cn>, nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261222015143.80524-1-huanggaobin23@semi.ac.cn>
References: <20261222015143.80524-1-huanggaobin23@semi.ac.cn>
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
Date: Tue, 22 Dec 2026 02:04:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] libnvdimm/bus: missing nd_synchronize() after kill_device() in
  ND_SYNC
--

commit 217ca5a56a023ad77f616f8381ea3a02ec1d566b
Author: Gaobin Huang <huanggaobin23@semi.ac.cn>

libnvdimm/bus: flush async registration before kill_device() in ND_SYNC

This commit moves nd_synchronize() before kill_device() in the ND_SYNC
path of nd_device_unregister(), guards kill_device() on dev->p, and only
calls nd_synchronize() again when kill_device() returns false.

> diff --git a/drivers/nvdimm/bus.c b/drivers/nvdimm/bus.c
> index 45b7d756e39a0..3189c5826a8e4 100644
> --- a/drivers/nvdimm/bus.c
> +++ b/drivers/nvdimm/bus.c
> @@ -571,21 +571,23 @@ void nd_device_unregister(struct device *dev, enum =
nd_async_mode mode)
>  		break;
>  	case ND_SYNC:
>  		/*
> -		 * In the sync case the device is being unregistered due
> -		 * to a state change of the parent. Claim the kill state
> -		 * to synchronize against other unregistration requests,
> -		 * or otherwise let the async path handle it if the
> -		 * unregistration was already queued.
> +		 * Flush any pending async registration so dev->p is
> +		 * initialized before kill_device() inspects it. Hold a
> +		 * reference across nd_synchronize() in case a concurrent
> +		 * ND_ASYNC unregistration releases @dev.
>  		 */
> +		get_device(dev);
> +		nd_synchronize();
> +
>  		device_lock(dev);
> -		killed =3D kill_device(dev);
> +		killed =3D dev->p ? kill_device(dev) : false;
>  		device_unlock(dev);
> =20
> -		if (!killed)
> -			return;
> -
> -		nd_synchronize();
> -		device_unregister(dev);
> +		if (killed)
> +			device_unregister(dev);
> +		else
> +			nd_synchronize();
> +		put_device(dev);

[Severity: High]
Can omitting nd_synchronize() on the killed path let pending async child
registrations run after device_unregister(dev) tears down the parent?

Between nd_synchronize() and device_lock(dev), dev->p->dead is still false,
so a concurrent probe can queue new work onto nd_async_domain before
kill_device() blocks further probes:

CPU0                                 CPU1
nd_device_unregister(..., ND_SYNC)
  nd_synchronize()
                                     device_lock(dev)
                                     nd_region_probe()
                                       nd_region_register_namespaces()
                                         async_schedule_domain(...)
                                     device_unlock(dev)
  device_lock(dev)
  kill_device(dev) -> true
  device_unlock(dev)
  device_unregister(dev)
    nd_region_remove()
      device_for_each_child(...)     /* misses pending async child */
    device_del(dev)
                                     nd_async_device_register()
                                       device_add(child)  <-- parent gone

Because device_add() only links a child into parent->p->klist_children
after bus_probe_device(), device_for_each_child() in nd_region_remove()
misses any unflushed async child registrations.

Those children then register against a torn-down parent, leaving orphaned
devices, leaking the parent nd_region reference, and risking a NULL pointer
dereference or use-after-free when child probe accesses cleared drvdata or
freed provider resources.

Calling nd_synchronize() unconditionally after device_unlock(dev), before
checking killed, would preserve both the pre-kill flush for dev->p and the
post-kill drain before device_unregister(dev).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015143.8052=
4-1-huanggaobin23@semi.ac.cn?part=3D1
