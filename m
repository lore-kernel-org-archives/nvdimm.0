Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995245;
	b=AoQ5MKyJVWS+Le0lu1lLK64d1oekZv0vD7E1JS2vC9IW3Qeo6wxZ1QNYiO9Y20It40M5
	 hznqeDWZqhm+qZWjpdH7QoLk8c2eKbWrDX4K9hvzNIgX9+ypLZp4K8JKhdNhX0NdysAdJ
	 eL8Jvavw7v9CuexnJt2d1V28pWPF5cUJ4X/d25JqsdYfkPcTCaU95Yq5mi5wYzS6T+xDZ
	 qyDX1nKGRLwpUfr3PNd//TTDDJhZ1xr5eBhaX2OiEu0LUOFLFJX6GN5eFJTg52mJKYl9j
	 JCyBK3h1WdcxODY4xWqCij+hu6PEKo2IBG3C6SpJXOOfWnxl5XnY0GdBG9QLXz84rgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995245;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=b3K7JNYXxHdsEYkyBNh6Ez+1oqpGSnZ53jyIt9xSgdg=;
	b=qOWeqi3i7bKThN3gCE0YSdIKfBS2QUG+UpLRyztP5YgzWeAah4ux3ZLl0NNXk324T5UL
	 6GEHRqcvN6LEP8t0kNAqO3PNyMrtmirOeMpw7nxafxZcsBfHid2TBVHsgj/D4iaI5F94l
	 A86fZM9VSxTxz3EnAr6k1FTV+ATrPpNOsiReMxDZO61kulTuwr14ZV8rUu4C/iFI7x4SL
	 1F3gNALT7DlthyT3edi5RQqf5RG/s6dBG0YeyYAw+Q0x72JofqN6P8J2FdJZ0exlsbjOo
	 G/Ge3D2NimgRqPujfwmx7Vd6fR59WA7bsAX6UGnHTn6HLCKwEuQxrs6hXLIZDmTOMNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZPlEgGp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0045606A325;
	Sun, 29 Nov 2026 23:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZPlEgGp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E693E1F0089A;
	Sun, 29 Nov 2026 23:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795995245;
	bh=b3K7JNYXxHdsEYkyBNh6Ez+1oqpGSnZ53jyIt9xSgdg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iZPlEgGpg0CO7R7bXo5ibrRlpTagLY7as69r6QkLB+xTH0Tbhk676VCOy99NcTPuo
	 NqdXLzBybeAGp/2G2RbnbrLxIUMDX1cleIB77a5VnpZJ+q0gRL1z5MvhMJPNbTyjxJ
	 U9TkZWafdPP4Dd+KYM3pyp5Fp/29bDgNzEhRWB2VGl1qUHFRlIk8W+vOOqX6HryBHC
	 vQSxksuiV6ZaiXfjYI0JM8I8nwf7U7QDOtSHfy55b8LwWDNV9R7n2p//jMRFjDrnhx
	 9GoaKKhCh2+DNwt6MM1CBIam4/sToLTTgl3wmnTuiv7h2+H2PZ1PPAvoq1N4p+PdB9
	 +d2s8keHxDt0Q==
Message-ID: <sashiko-outbox-240095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dax/bus: Fix size_store() error path locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bart Van Assche" <bvanassche@acm.org>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
In-Reply-To: <1c8cdb292623bfb846b1b8c7256a1002f7eedd6b.1795994997.git.bvanassche@acm.org>
References: <1c8cdb292623bfb846b1b8c7256a1002f7eedd6b.1795994997.git.bvanassche@acm.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 23:34:04 +0000
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] dax/bus: self-deadlock in __devm_create_dev_dax() [1]
--

commit 7b62e0aebcb009f3fd5163ad1f5b0fe4c39c45b9
Author: Bart Van Assche <bvanassche@acm.org>

dax/bus: Fix size_store() error path locking

This commit fixes the error path in size_store() when acquiring
dax_dev_rwsem fails so that it does not unlock dax_dev_rwsem without
holding it.

> diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
> index e40c25401cf06..fc83be5d6663c 100644
> --- a/drivers/dax/bus.c
> +++ b/drivers/dax/bus.c
> @@ -1129,11 +1129,10 @@ static ssize_t size_store(struct device *dev, str=
uct device_attribute *attr,
>  	}
>  	rc =3D down_write_killable(&dax_dev_rwsem);
>  	if (rc)
> -		goto err_dev;
> +		goto err_region;
> =20
>  	rc =3D dev_dax_resize(dax_region, dev_dax, val);
> =20
> -err_dev:
>  	up_write(&dax_dev_rwsem);
>  err_region:
>  	up_write(&dax_region_rwsem);

[Severity: High]
This problem wasn't introduced by this patch, but can
__devm_create_dev_dax() self-deadlock on dax_region_rwsem [1] when
devm_add_action_or_reset() fails?

Both devm_create_dev_dax() and create_store() hold dax_region_rwsem for
write while calling __devm_create_dev_dax():

drivers/dax/bus.c:__devm_create_dev_dax() {
    ...
	rc =3D devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, dev);
	if (rc)
		return ERR_PTR(rc);
    ...
}

If the devres allocation fails, devm_add_action_or_reset() synchronously
calls unregister_dev_dax(), which calls down_write(&dax_region_rwsem) and
deadlocks against the caller.

[1] https://sashiko.dev/#/bug/linux-be038c5a-8c27-4fcf-8ee1-010658394459

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1c8cdb292623bfb846b=
1b8c7256a1002f7eedd6b.1795994997.git.bvanassche@acm.org?part=3D1
