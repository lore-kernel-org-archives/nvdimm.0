Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831488;
	b=LfVL8zRCaeW6xaLFXyMUoWjOMAhNr+L+K38virwbnxMK3FMCuqXeDXVNY8zSZ9oKQ9+k
	 /1b8BxGtkuUOxFQtkvF4KFPkhsqF8iKiMj38MJtqoveQuhcCL3mzYgvlDJYC6NkKODP8k
	 8nZKJFuaxHcbuuzkUIgdGPvB4Nw72/KJH1WaOT0hUjZEpGKUDaUFW1P9a2DQn+F1HGJLZ
	 o+ZL9cve42lMltdwMzLPOybm5uzS0GYP62G73MA64gPEpXHNbrdrHzLgnZ956Mc17VxZ8
	 uOoLtFPJM3Soqh/XTQAm6b7eBJ6Yj2bFbjZ3JMphh85W3cH40eKRMUAiJhCwIeuhN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831488;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MAo+ZR0sNRBErs/vLvcPjQC2mLsVEopC81JicLdtrhs=;
	b=HZEHAj5YPFoj8VJlHoQUqSJtoZOXBqhWMV1Wj35qDYmWCJ6gaJvK0CaoRVosKEFvh2Ue
	 /2winTuw0QqDrPXHKP+qKTaqfn39tEsVdm5ylhl6GZLq6pBePZ5iITw2sn/wkeE7btKtu
	 iYp7k3hkeGh/KHdO8DJoCUw4+PVBuiW89YXDUZWHsXYkHnYlShKSSgVJHG6XvSCl3krCM
	 azb5/HL1XmRjzyMu0QopVAktsRWwyKAug6ucjZrYRfewk0T4JCnA4d3xMC7Mvs8u/ylrV
	 S5TdSPTcJwMsQkRRdZb0RmMLzfAdnmB9EVKLXS64RaTQebYPdT+1GK1fO4NRQcrn+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FeeAaU/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D2A606A333
	for <nvdimm@lists.linux.dev>; Mon, 21 Dec 2026 05:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeeAaU/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3701F000DB;
	Mon, 21 Dec 2026 05:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831488;
	bh=MAo+ZR0sNRBErs/vLvcPjQC2mLsVEopC81JicLdtrhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FeeAaU/nuSWiKyGCr9mrv+sKUJUkbIvPz+/mMA5y/0E4xR1Ez1zdNCK5TDBYrx7xl
	 x0usIgqF21PCfS8WxEI/i3lZT3/lgjblQFZy2ffyZao1rKwSwtRfmW/yzvt2f0HNqp
	 s29Wujv3XfRGnnSbTTMuA4aOIsAL8G34JwVOS5xpXUn77w39RH1Ut6EjpCXmdqQUnp
	 9/3YdiguE2iESz0GHNoqzC3wyuBo8o11Frt4VppMaE4PWWOLfH49G18GgGeslVXJZv
	 NTBHWuJWGSBhXW3eFTYQ+C9zZuWJQ9TYmPrYSHbakHV9fx6KdD+w/m1Ed4rD/aZs4B
	 B9iKK8bx6rurQ==
Message-ID: <sashiko-outbox-280983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvdimm/bus: never run nd_async_device_unregister()
 inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: nvdimm@lists.linux.dev
In-Reply-To: <179782980660.186134.17638367655845171366@whu.edu.cn>
References: <179782980660.186134.17638367655845171366@whu.edu.cn>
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
Date: Mon, 21 Dec 2026 05:38:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvdimm/bus: nvdimm_bus_exit() destroys nd_async_wq after
  bus_unregister()
- [Low] nvdimm: unnecessary WQ_MEM_RECLAIM on nd_async_wq in
  nvdimm_bus_init()
--

commit 2068f9971ed7a4f85693b3f202aa3ddcc92de306
Author: Keqin Zhang <2024302183046@whu.edu.cn>

nvdimm/bus: never run nd_async_device_unregister() inline

This commit moves ND_ASYNC device unregistration from nd_async_domain onto
a dedicated WQ_UNBOUND | WQ_MEM_RECLAIM workqueue using
GFP_KERNEL | __GFP_NOFAIL so it never falls back to synchronous inline
execution, and flushes that workqueue in nd_synchronize().

> diff --git a/drivers/nvdimm/bus.c b/drivers/nvdimm/bus.c
> index 45b7d756e39a0..044af67e27eba 100644
> --- a/drivers/nvdimm/bus.c
> +++ b/drivers/nvdimm/bus.c

[ ... ]

> @@ -1286,9 +1302,14 @@ int __init nvdimm_bus_init(void)
>  {
>  	int rc;
> =20
> +	nd_async_wq =3D alloc_workqueue("nd_async", WQ_UNBOUND | WQ_MEM_RECLAIM,
> +				      0);
> +	if (!nd_async_wq)
> +		return -ENOMEM;

[Severity: Low]
Does nd_async_wq need WQ_MEM_RECLAIM?

WQ_MEM_RECLAIM permanently spawns a dedicated rescuer kthread and subjects
device_unregister() in nd_async_device_unregister() to reclaim
flush-dependency checks.

nd_async_wq cannot guarantee memory-reclaim forward progress anyway:
nd_device_unregister() allocates with GFP_KERNEL | __GFP_NOFAIL before
queue_work(), and nd_synchronize() flushes nd_async_domain first.

Allocating nd_async_wq with WQ_UNBOUND alone still prevents inline
execution without the unused rescuer kthread.

[ ... ]

> @@ -1329,5 +1352,6 @@ void nvdimm_bus_exit(void)
>  	unregister_chrdev(nvdimm_bus_major, "ndctl");
>  	unregister_chrdev(nvdimm_major, "dimmctl");
>  	bus_unregister(&nvdimm_bus_type);
> +	destroy_workqueue(nd_async_wq);
>  	ida_destroy(&nd_ida);
>  }

[Severity: Medium]
Can destroy_workqueue(nd_async_wq) running after
bus_unregister(&nvdimm_bus_type) leak devices and subsys_private on module
unload?

During bus teardown, a concurrent size_store() on an unbound child can win
kill_device() and queue nd_async_device_unregister().  nd_region_remove()
then sees kill_device() return false and skips nd_synchronize(), letting
nvdimm_bus_unregister() finish with work still queued:

CPU0 (teardown / unload)          CPU1 (sysfs store)
nvdimm_bus_unregister()
  ...
  nd_region_remove()
                                  size_store()
                                    nd_device_unregister(child, ND_ASYNC)
                                      kill_device(child) -> true
                                      queue_work(nd_async_wq, ...)
    device_for_each_child()
      nd_device_unregister(..., ND_SYNC)
        kill_device(child) -> false
        return
nvdimm_bus_exit()
  bus_unregister(&nvdimm_bus_type)
  destroy_workqueue(nd_async_wq)
    /* drains nd_async_device_unregister() on kworker */
    device_unregister(child)
      bus_remove_device(child)
        bus_to_subsys() =3D=3D NULL  <-- skips klist_del() / subsys_put()

After bus_unregister(), bus_to_subsys() returns NULL and
bus_remove_device() returns early without calling klist_del() or
subsys_put().  That leaks the child, its parent region and bus, and
subsys_private with a dangling sp->bus pointer into unloaded module memory.

Destroying nd_async_wq after driver_unregister(&nd_bus_driver.drv) and
before class_unregister(&nd_class) and bus_unregister(&nvdimm_bus_type)
ensures pending work drains while the bus is still registered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782980660.186134=
.17638367655845171366@whu.edu.cn?part=3D1
