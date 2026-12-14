Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260870;
	b=EnhzU9BTa6cErvJEeHx+9j6cu+e5hn/EGAhYGQ3hXdR9zRRbPWdaDDlO6+GvNeosd5rg
	 gTRuEXl0m8IPkG8shWdD5DAjNa2IrzllXcKZwyb5/oKrg5guD0k+SQ+6/h4NHuiqFJ2II
	 ywB7phSVTybLU3f8lPjLI0imNgg1GCO6COgwXPLo0bEVy9O/ya5kpIN37Li92FXB02fD2
	 skIWOn2mRGVdGOXPgRsDvlAy6AW/kZl2D8Xz69A/iJjNYFQu24LMHiuYpHc5ZBE6JF4y0
	 L6Kru8bEoJRNb49zR6acE2Nq9P67zLEd266Nl7N0vkdGw6IwcSZoMymqUC1T9bIajww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TtHU+qH6BwsjeE0b6ARLY8dygL7GautoM+otju5CwkA=;
	b=pa/LyBRmVYxbJlkycjplIeI/KuZacMD1nbQblPwNtEg5ZaeSU7qlJTKxLZ9i3tcHQDLw
	 Qlnq9ZnEekB3WP0sdbnB/ol81u/4NelBRGODZxNnygqkxpggTucJDoZ5Cavd+wWN+Nobz
	 QPoib6A+nWmT7JbhTaWDvk7SN/s+FnIlEeCv/EgCXIVy6hl7c7469Pb+fpYmxkYmpLQS7
	 mOyG9+9SXp0YrIcL89BszVWl7Z3tU7H7sK22Kqb3RdBcUpCxMfUgtkvVXMCLfDHeWjEfs
	 CbVlsEL/sO1Kty7h4qZf4RcmkKsBDQy1X3lgnfyFafydMoBxd7T+tZrOa8NPtan+rZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aePTWf+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9690606A329;
	Mon, 14 Dec 2026 15:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aePTWf+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117E31F00936;
	Mon, 14 Dec 2026 15:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260870;
	bh=TtHU+qH6BwsjeE0b6ARLY8dygL7GautoM+otju5CwkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aePTWf+4k6lrnb6NTcOkrLv/NJrdHMUkZQIky4SiCAHmxX0OEI2uqxgPHIg67drvM
	 leMV2emUZ7hW1k9dgiHKpz2t0Z+xO5NMH0h+8AP2mtVSkwXqaRBwB9YPO8gMINEmCp
	 urfli8f/iaZ+tHyQkF0HYrXTQX7iHGXEPziKC1G2ac1ljiFNWhkH9fJ0fh11pnP7IJ
	 d9DIX+U+Hl4iNtXyCZ4mBTp5juLbg8O9nbC/vkUT2fVu6F0oxlY8vFAne3DaqIYVe0
	 aQwVJg785gM0MLKWwB3X2W/c7HTS7uVO1nUGH6f8BC1ixPsQz0LdPhAJfn8lT900J4
	 Z83GvmmRg9Qsg==
Message-ID: <sashiko-outbox-268810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] dax/bus: fix self-deadlock when
 devm_add_action_or_reset() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Pavithra Prakash" <pavrampu@linux.ibm.com>, linux-mm@kvack.org
In-Reply-To: <2eb7b4c2051bce0d1e97903eee938e013cbdd4b3.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <2eb7b4c2051bce0d1e97903eee938e013cbdd4b3.1797170921.git.ritesh.list@gmail.com>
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
Date: Mon, 14 Dec 2026 15:07:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dax/bus: AB-BA deadlock between dax_region_rwsem and kernfs
  via device_del()
- [Medium] dax/bus: unlocked kill_dev_dax() before device_del() races
  dev_dax_probe()
--

commit 640edb3076a7e2a2787f677fe332191bfe246dbe
Author: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

dax/bus: fix self-deadlock when devm_add_action_or_reset() fails

This patch replaces devm_add_action_or_reset() with devm_add_action() in
__devm_create_dev_dax() and tears down the device directly on failure so
unregister_dev_dax() does not re-acquire dax_region_rwsem.

> diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
> index c37f6b946f97f..d37720117ab12 100644
> --- a/drivers/dax/bus.c
> +++ b/drivers/dax/bus.c
> @@ -1543,9 +1543,12 @@ static struct dev_dax *__devm_create_dev_dax(struc=
t dev_dax_data *data)
>  		goto err_put;
>  	}
> =20
> -	rc =3D devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, de=
v);
> -	if (rc)
> -		return ERR_PTR(rc);
> +	rc =3D devm_add_action(dax_region->dev, unregister_dev_dax, dev);
> +	if (rc) {
> +		kill_dev_dax(dev_dax);

[Severity: Medium]
Can calling kill_dev_dax() before device_del() clear dev_dax->pgmap
under an in-flight dev_dax_probe()?

Once device_add() publishes a dynamic dev_dax device, dax_bus_probe()
can bind it concurrently under device_lock(dev) without taking
dax_region_rwsem.  Because kill_dev_dax() runs unlocked here, it can
clear dev_dax->pgmap to NULL before dev_dax_probe() calls run_dax():

CPU0                              CPU1
__devm_create_dev_dax()
  device_add(dev)
                                  dev_dax_probe()
                                    dev_dax->pgmap =3D pgmap
  devm_add_action() fails
  kill_dev_dax(dev_dax)
    dev_dax->pgmap =3D NULL
                                    run_dax(dax_dev)
                                  /* userspace faults /dev/daxX.Y */
                                  dax_set_mapping()
                                    dev_dax->pgmap->vmemmap_shift
                                      <-- NULL pointer dereference

Calling device_del(dev) before kill_dev_dax(dev_dax) would avoid this
by synchronously unbinding any active probe before clearing pgmap.

> +		device_del(dev);

[Severity: Medium]
Can calling device_del() while holding dax_region_rwsem cause an ABBA
deadlock with sysfs writers?

Both callers of __devm_create_dev_dax() hold dax_region_rwsem for write.
Once device_add() exposes the writable attributes for a dynamic dev_dax
device, a concurrent write to size enters size_store() under kernfs
kn->active and blocks on dax_region_rwsem, while device_del() drains
kn->active uninterruptibly in kernfs_drain():

CPU0                              CPU1
----                              ----
lock(dax_region_rwsem)
                                  lock(kn->active)
lock(kn->active)
                                  lock(dax_region_rwsem)

 *** DEADLOCK ***

CPU0: __devm_create_dev_dax() -> device_del() -> kernfs_drain()
CPU1: size_store() -> down_write_killable(&dax_region_rwsem)

This stalls device_del() and all dax_region_rwsem waiters until the
sysfs writer is killed, and triggers a lockdep circular locking splat.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797170921.gi=
t.ritesh.list@gmail.com?part=3D3
