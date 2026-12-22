Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906843;
	b=ARlvUICaau8QIXZ0B/V5LY/EnCL7SVpHmER2ZF6fr9Xv5qqnQAardYqvV0Zm/EWWHlIK
	 CzklRJUxbEZ23xyb9HaS8QWpa36QuCgT41gKSOhI4O6CJOQUHz+ltdNV7XpP67O206Qvg
	 ssMmnrzqQnOowUdZUwKVRltm1+iOnT+o01qkqHTPLcZa4Ao6fczLzy9cSTCUWzVxpD9ub
	 uLmNaywQItNdTIuH7JJ0p0S8SsF5rBKXr8I2MdcZJ0B+3FO2c3L67b/CsYQlbxsyISbmE
	 L8G7Ul4GNlMHeTapnSa1oSL/bX7SbxuWtpin3KippxTfBSOx+Lco0tDc0bu0opScLUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u/pnHB4/O4vqWyyXR6AWM2xfeapsw5fbCFH+Y31Hvrk=;
	b=mQyJE2E6+VlG7soTLwGO/VL44k8rt+TylFTC7uFHUSU39s6FRkMfxjcTOyq6kc9M9BTL
	 +H9uuwgBZgFAjWxBKZAmmOeaKJJY+AjD0ox4AZ0n5WVKV+vllMPRu4m4jdR8JtuiRCzJu
	 cJeFqjXgZk9zw7gsLVS2Y7ohRQMCuJkjMgEa5eS8x2Auhlu9qIqBMxTcxzJkshha8LjvQ
	 4xu27wHf3sGDjZJI2FJhft8qsOwQPiMKgIgyTjhlo6lNGrqV35gkxgxZKIojMkNUPqRe+
	 i22I7a0VDx+yRMTi2UcCdgoGQO8ltwFeQsBgwPqg6TeduTc3lXxlP2nIWdWzpId/u8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX2mPyVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877F8606A31A;
	Tue, 22 Dec 2026 02:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX2mPyVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED4EE1F000DA;
	Tue, 22 Dec 2026 02:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797906843;
	bh=u/pnHB4/O4vqWyyXR6AWM2xfeapsw5fbCFH+Y31Hvrk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GX2mPyVq4SWhWUvmWWB/u4Y368TaB5R2UbjrXjg6IB1uBOwQ6mdOIsf1apTS++qLr
	 I5BNRyJ/VvgRl+JpeN9ODrltlHcd71iFokqFmwB0dfPoHQIaqA+46uVOC/RJrrfNCk
	 tT+v171pnUXSScmBwJomnVyLH5QSbi/b8Oskk6xK8UwNE941vYfOLM4lvvbqUOho6j
	 vO0fZFGpryzCkLg+7FvFvWLmwkmX8ysFSKXAzk60cibwHOCpRJ3LGG3OclbjKcPlDx
	 BtTTp8iP2QK0xE4T/j6TJOj7oTV/l7cHXeBnGVKyvLLdg7w15AEXSyzWfSWDO5ohUH
	 LmnI184vjTQGw==
Message-ID: <sashiko-outbox-283631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] libnvdimm/bus: flush async registration before
 kill_device() in ND_SYNC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaobin Huang" <huanggaobin23@semi.ac.cn>, nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261222022200.93385-1-huanggaobin23@semi.ac.cn>
References: <20261222022200.93385-1-huanggaobin23@semi.ac.cn>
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
Date: Tue, 22 Dec 2026 02:34:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] libnvdimm: doubled nd_synchronize() barriers and lost probe
  short-circuit
- [Low] libnvdimm: access to private dev->p instead of
  device_is_registered()
--

commit ec583ce13e314f74a102fa9e6031601b10625b10
Author: Gaobin Huang <huanggaobin23@semi.ac.cn>

libnvdimm/bus: flush async registration before kill_device() in ND_SYNC

This commit flushes pending async registrations with nd_synchronize()
before calling kill_device() in the ND_SYNC path of
nd_device_unregister(), guards kill_device() on dev->p, and drains
nd_async_domain unconditionally afterward while holding a device
reference.

> diff --git a/drivers/nvdimm/bus.c b/drivers/nvdimm/bus.c
> index 45b7d756e39a0..a27624f4a99a3 100644
> --- a/drivers/nvdimm/bus.c
> +++ b/drivers/nvdimm/bus.c
> @@ -571,21 +571,28 @@ void nd_device_unregister(struct device *dev, enum =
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
> +		 * initialized before kill_device() inspects it.  Hold a
> +		 * reference across nd_synchronize() in case a concurrent
> +		 * ND_ASYNC unregistration or failed async registration
> +		 * releases @dev.
>  		 */
> +		get_device(dev);
> +		nd_synchronize();
> +
>  		device_lock(dev);
> -		killed =3D kill_device(dev);
> +		killed =3D dev->p ? kill_device(dev) : false;

[Severity: Low]
Can this use device_is_registered(dev) instead of checking dev->p directly?

struct device_private is opaque driver-core internal data not accessed
outside drivers/base/.  After nd_synchronize() and under device_lock(dev),
device_is_registered(dev) guarantees dev->p is non-NULL and returns false
if device_add() failed or device_del() already completed.

>  		device_unlock(dev);
> =20
> -		if (!killed)
> -			return;
> -
> +		/*
> +		 * Drain any async child registrations queued before
> +		 * kill_device(), as well as any concurrent ND_ASYNC
> +		 * unregistration if another caller won kill_device().
> +		 */
>  		nd_synchronize();
> -		device_unregister(dev);
> +		if (killed)
> +			device_unregister(dev);
> +		put_device(dev);

[Severity: Medium]
Should the pre-kill nd_synchronize() be skipped when dev is already
registered?

Calling nd_synchronize() unconditionally twice per ND_SYNC unregister
doubles global nd_async_domain drains across child teardown loops in
nd_region_remove() and nd_bus_remove().  Children visited via
device_for_each_child() have already completed device_add(), so they do
not need the first barrier.

Flushing nd_async_domain before kill_device() also prevents
__device_attach() from short-circuiting probes on doomed devices.  On a
rapid CXL PMEM region bind/unbind via nvdimm_region_delete(), this forces
nd_region_probe() and all child namespace and BTT/PFN/DAX probes to run
to completion before device_unregister() tears the subtree down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222022200.9338=
5-1-huanggaobin23@semi.ac.cn?part=3D1
