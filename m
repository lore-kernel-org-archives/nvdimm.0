Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500520;
	b=1XgBrIY4iWIA/pq837okY8EfHlPZX0b7vzy77eBxnjHtajJvG/OfLO7n4Ks0fgFoLlKq
	 fgXQbwxKRakyjcAcAH7bjtnhvmNs5JMXFBl433Mdbo0W4Zohemlfx3BIE0QFSX+jiI2CN
	 vI/Jsq51u+UZMx4GAhl4ba+SzNjjwQTkHdHnC3o1R449Rvuuh6b65G8Iuka2MKSOPAIt6
	 GnOCF+JaVq4v4sYQTHGwNuDptvNFOravvOt6QvwJQH6n5qTnPbY2NqmzGMYpSJ4v0K9dv
	 M9Vs3cfaKoakY6kXLL13vb6VTKUuBgzC79asNUAZrTAKHHVeSWLF4wPJjhXUgcj/B5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Bf6p9zkzq6Rsbk8xxMaHl5BKNeeTOuRXANUAKB1ViI=;
	b=j8JqUR5N9TKoFznZ/OVuvBFpYH3iSlkFdKD0hkDFuQV1DM16hHAUdlbac7xnCkQx2Zys
	 eujlmrXaYN7pXJ/MbZaPmMiE3eE1+63THzeRQtHF1PA4iONBkyQGbcL2liGQtlHX0eS9x
	 8xFIQ3bbwG8Zf9zHNczKSw/r/hYyMq+kzRkGR3ZSgBzQoBLygiWPgM+iw0BQ9Ru0sDCmg
	 PB2bwSrp5l12YK6YnhyjQS+/ej7o+cRQyWgC6Mx4VRRZdjPAkJGGUW5I0ve7o5r+BRIi0
	 llJ1+CQ5pL0afA7CeT2PqEF1cfS+uftlL9euHLCyqdZv7wxInjECnv2MysWsS15fMnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ef7F1dXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8196606A329;
	Thu, 17 Dec 2026 09:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ef7F1dXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55B4A1F01564;
	Thu, 17 Dec 2026 09:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500520;
	bh=7Bf6p9zkzq6Rsbk8xxMaHl5BKNeeTOuRXANUAKB1ViI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ef7F1dXQsj/DSTu5+gQ3bVtuGCU4J7EElP4EANNoB2CkXjAf1BxMNqHdaO7uHah99
	 xR5gEngf/Fc3H6a6b/dmdVddFghbnyxHW3dJJy5IaLjXGWSSgRumrSXuiFPMEgmSmt
	 MgbQaCL6UsoJvfDTROjRlHA39VNIbJXUNVyeOMrdXLcrfLxfDk0iRNfShdQaWp0vYq
	 L5jbPiTdUzmTSIOMvej+bjaZTTHKIihCxfnVAJ76RcqYmBIBKdlGsjWImsYwHDlJZl
	 kgHjB4zSXZe4LeGbdyLTi6ZjKSkNTP21zMqDkj6yk6fYkT8bCdTFIC8gUn+zcpmNR/
	 xfejadUkfsFYg==
Message-ID: <sashiko-outbox-274910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] dax: allocate a fresh cdev per device_dax probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaobin Huang" <huanggaobin23@semi.ac.cn>, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <20261217092550.1333360-1-huanggaobin23@semi.ac.cn>
References: <20261217092550.1333360-1-huanggaobin23@semi.ac.cn>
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
Date: Thu, 17 Dec 2026 09:41:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dax: per-probe cdev_alloc() leaves stale i_cdev and misroutes
  fsdev_dax opens
--

commit 8bc52496482497efe448073f1780fd5fa75fe1a4
Author: Gaobin Huang <huanggaobin23@semi.ac.cn>

dax: allocate a fresh cdev per device_dax probe

This commit allocates a dynamic struct cdev via cdev_alloc() in
dev_dax_probe() instead of reusing the embedded cdev in struct dax_device.
In dax_open(), it resolves dev_dax from the cdev's parent kobject and
returns -ENXIO if dax_get_private() is NULL.

> diff --git a/drivers/dax/device.c b/drivers/dax/device.c
> index e52f4886fbaa4..d269f3b487d45 100644
> --- a/drivers/dax/device.c
> +++ b/drivers/dax/device.c
> @@ -332,9 +332,13 @@ static const struct address_space_operations dev_dax=
_aops =3D {
> =20
>  static int dax_open(struct inode *inode, struct file *filp)
>  {
> -	struct dax_device *dax_dev =3D inode_dax(inode);
> +	struct dev_dax *dev_dax =3D
> +		to_dev_dax(kobj_to_dev(inode->i_cdev->kobj.parent));
> +	struct dax_device *dax_dev =3D dev_dax->dax_dev;
>  	struct inode *__dax_inode =3D dax_inode(dax_dev);
> -	struct dev_dax *dev_dax =3D dax_get_private(dax_dev);
> +
> +	if (!dax_get_private(dax_dev))
> +		return -ENXIO;
> =20
>  	dev_dbg(&dev_dax->dev, "trace\n");
>  	inode->i_mapping =3D __dax_inode->i_mapping;

[ ... ]

> @@ -435,14 +438,19 @@ static int dev_dax_probe(struct dev_dax *dev_dax)
>  	if (IS_ERR(addr))
>  		return PTR_ERR(addr);
> =20
> -	inode =3D dax_inode(dax_dev);
> -	cdev =3D inode->i_cdev;
> -	cdev_init(cdev, &dax_fops);
> +	cdev =3D cdev_alloc();
> +	if (!cdev)
> +		return -ENOMEM;
> +
> +	cdev->ops =3D &dax_fops;
>  	cdev->owner =3D dev->driver->owner;
>  	cdev_set_parent(cdev, &dev->kobj);
>  	rc =3D cdev_add(cdev, dev->devt, 1);
> -	if (rc)
> +	if (rc) {
> +		cdev->kobj.parent =3D NULL;
> +		kobject_put(&cdev->kobj);
>  		return rc;
> +	}
> =20
>  	rc =3D devm_add_action_or_reset(dev, dev_dax_cdev_del, cdev);
>  	if (rc)

[Severity: High]
Can allocating a new cdev per probe leave a stale inode->i_cdev cached acro=
ss
driver rebinds and misroute opens meant for fsdev_dax?

If userspace holds an open fd on /dev/daxX.Y when device_dax is unbound,
cdev_del() leaves the cdev kref at 1 so cdev_purge() does not run.  Later
open() calls hit that cached inode->i_cdev in chrdev_open() without looking
up cdev_map, even after fsdev_dax is bound to the same dev_dax.

Because fsdev_dax_probe() calls run_dax(dax_dev), dax_open() passes
dax_get_private() and returns a dax_fops file instead of fsdev_fops.  This
breaks fsdev_dax consumers with -EINVAL in fsdev_dax_from_file() and lets
device_dax page faults run against MEMORY_DEVICE_FS_DAX pages.

In that state, dax_set_mapping() can dereference a NULL dev_dax->pgmap befo=
re
fsdev_dax_probe() assigns it, and afterwards clobbers folio->mapping and
folio->index on order-0 FS-DAX folios (or triggers WARN_ON_ONCE in
vmf_insert_folio_pmd() and vmf_insert_folio_pud()).

Checking the bound driver in dax_open() alone would still leave new opens
failing with -ENXIO while inode->i_cdev stays pinned on the old cdev.  A
single bus-owned cdev registered once per dev_dax lifetime with a driver-aw=
are
open dispatcher would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217092550.1333=
360-1-huanggaobin23@semi.ac.cn?part=3D1
