Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004643;
	b=h25IL9XYZyJMJEi5JNPH2Baq1OCY7DXTg1WXPvkXIrlmce0wO9YXMottCsbo2LoT1h6n
	 08ZP3kqWWaUM94kUPm5iL4ztpN2nl53YyKssQ8pEvogQ/ewd4GfX4MoI1qCM6ufBV7O80
	 vu4nWlWeJbDH/z2WoY//5jyyBK4MNkzJVYQ45zgv7mlGUzWhLgxOP+TPoRZe+T6jMP8St
	 /hGl77jKvZvtcN/yy9vXfEL+8fVSYEOj5yQ+8DR0rNNkOK+94JBqBWGqkn1UYxMaLU2IM
	 D/SkXZ8ri0zNsPVa4xQQebSXHeSQsoAjVN7QdE0GjAemn6T1YR7KFyWjXeVx7PTDZSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004643;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A/ql3BdGuGuOBoobu2EOMx/+nm1mJSt2qRIZPfHtTk4=;
	b=iXt2Oy/KZKp+8v9NYAD/1j1qayN2FHMjaW60Ry+tl7kmUnW19+NxkfEMIIwGKvT4IJgE
	 Bgx0srmDhs1obPJwxuuGsD+7zT7LMgLdlRjUDmfDokTg4ffgoFN99jN0ZVJQMwpa81DfG
	 rNMqM+zteabbeYlxA2unLyxBaH8fHvcP4426Z17ohY6/eXux37uJJWx6cB65+aZCUMUNc
	 K1cN5eqlEWC+dm7FG2ThFiRnq/Wo7HyMxgL19Bob5JK40xxTZUCC2rJxbsgR5Mfj8rIxH
	 RavV0yX5euQw4s1WDgP4IOReF3dXxdGtD0TwV5N/OL9lQD6snmWhSfpWdtHbdDMSZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qk+kF5Rv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B425606A31A;
	Wed, 23 Dec 2026 05:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qk+kF5Rv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D9D1F008B5;
	Wed, 23 Dec 2026 05:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004642;
	bh=A/ql3BdGuGuOBoobu2EOMx/+nm1mJSt2qRIZPfHtTk4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Qk+kF5RvZCi+w9pjus5kPk0ueyqb8DAmeWy7qr/p/hWqsewKS3XENLXbr/uo2aAJc
	 o+rzvb2lqHXY81kxW0PZw62T8XCL+NzfRZDU71qBLZoUZLdMCeTaJkjSkql4f8ug5r
	 n9L7G08DArJhbTJBHAnA9n8X9sTuIL7LWz5+lARN7B7OcAXW5gRnBJh9UM5EFifYf2
	 QQdaWmP0Yd5S+q9LPU/5ho7E1u1YaNB4d5VQyjpj3uuGxwy8CsQh8DAgCh1fZLeqlc
	 2rmjNJ1Rccvn0lF5Fp+m14Uur4IMshh8g/NwZJHxeChReI2j5JVWJtsyrft1jt6txn
	 0aoQkWIFmkz/g==
Message-ID: <sashiko-outbox-285591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dax: manage dev_dax cdev lifetime in the dax bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaobin Huang" <huanggaobin23@semi.ac.cn>, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261223052841.1032139-1-huanggaobin23@semi.ac.cn>
References: <20261223052841.1032139-1-huanggaobin23@semi.ac.cn>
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
Date: Wed, 23 Dec 2026 05:44:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dax: missing memory barrier between dax_alive() and
  dev->driver
--

commit 434f6848e14c9b97b57c0911d64e6384a0f5a6df
Author: Gaobin Huang <huanggaobin23@semi.ac.cn>

dax: manage dev_dax cdev lifetime in the dax bus

This commit moves dev_dax cdev initialization and registration into the
dax bus with a bus-level open() dispatcher, and adds a bound-driver
check in __check_vma() to block stale device_dax fds and VMAs after
rebinding to fsdev_dax.

> diff --git a/drivers/dax/device.c b/drivers/dax/device.c
> index e52f4886fbaa4..a6d959a0d2cf8 100644
> --- a/drivers/dax/device.c
> +++ b/drivers/dax/device.c

[ ... ]

> @@ -20,7 +21,8 @@ static int __check_vma(struct dev_dax *dev_dax, vma_fla=
gs_t flags,
>  	struct device *dev =3D &dev_dax->dev;
>  	unsigned long mask;
> =20
> -	if (!dax_alive(dev_dax->dax_dev))
> +	if (!dax_alive(dev_dax->dax_dev) ||
> +	    READ_ONCE(dev->driver) !=3D &device_dax_driver.drv)
>  		return -ENXIO;

[Severity: Medium]
Can weakly-ordered CPUs reorder the dax_alive() and dev->driver loads here
and let a stale device_dax VMA fault during a rebind to fsdev_dax?

dax_alive() uses unordered test_bit(), and READ_ONCE(dev->driver) has no
barrier before it.  On the writer side, run_dax() uses relaxed set_bit()
with no release barrier to order the prior device_set_driver() store before
DAXDEV_ALIVE becomes visible.

CPU0                                    CPU1
----                                    ----
device_unbind_cleanup()
  devres_release_all()
    kill_dev_dax() /* pgmap =3D NULL */
                                        __check_vma()
                                          /* speculatively loads old
                                             dev->driver =3D=3D device_dax =
*/
  device_set_driver(dev, NULL)
really_probe()
  device_set_driver(dev, fsdev_drv)
  fsdev_dax_probe()
    run_dax() /* set_bit() */
                                          dax_alive() =3D=3D true
                                        dax_set_mapping()
                                          dev_dax->pgmap  <-- NULL deref
    dev_dax->pgmap =3D pgmap

Because a control dependency does not order a subsequent load on ARM64,
PowerPC, or RISC-V, __check_vma() can pass and let dax_set_mapping() hit a
NULL pointer dereference on dev_dax->pgmap (or fault MEMORY_DEVICE_FS_DAX
pages as device_dax).

Pairing smp_mb__before_atomic() before set_bit() in run_dax() with
test_bit_acquire() in dax_alive() or an smp_rmb() before reading
dev->driver would order the driver store before DAXDEV_ALIVE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223052841.1032=
139-1-huanggaobin23@semi.ac.cn?part=3D1
