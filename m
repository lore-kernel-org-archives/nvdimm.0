Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303945;
	b=W5SOhQDnbCPAOLpNkuZRdlcSPP7a98eYn9PEfocs5F3JfGo4ZmZcyvtuFGHfO1IDYtwx
	 aQSWGY/EJZQ7N/mupu/IHBxPczT6ysRnoxBjLwNuDylEW4UWRkCB+JjzL/aaMqBNPkYnj
	 e2B/Jid0JsGS+R2bw9k7cCuZXg/2vHR1yjs3eV4T5zYbH8VSvH5ZREm4wAuHu7JnlhOea
	 h43bZcgisE4zku41X1s6GuT3xkDbF22lUV6OoD842NIKhQR5+Bl0CasMpcgrG7o9eIT93
	 4yT5/vvniK6MtWfH58o+gPjh01CjW6akv9VeJxYVXokEiVF62aM7PJTnbgoK3EY3k4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J9a10XXhOiEm4rl3WkhyEBb5kcF/k7OCpdPVZg3yOK4=;
	b=Sh2+77cVSzSfuWVUxBrRO376lG4qDx6uAcdelg7OYC/wZvvEvxXUAzxxFlIq2go49heN
	 h1/I68Zj6PCvm0G8I5eaW50IzFofBbqAXCcjyoAL95ZDrGjwPlcxZiEKZj/DgNPX5TBsG
	 7/0qk5xT/Qmg6GU6TG9HLNZ2DJWzXgsloWDaFgArAJ72RvDldwGOItfz1tpe9pgYbgXOA
	 jhwQ0Ge4VpPONoNYn1A+FmkgK7ZwZ76VTRmPSpYhKmELG43ntsVmvXFvcGXDb8Zc3tKch
	 q8ZSlYn4jC29wef/iGepmKfrJ1XHWBzgfE7LaDC5y6ys5pD0mdDxZ5L3pqjwHoIHeFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvGrNiaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2895606A337;
	Tue, 15 Dec 2026 03:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvGrNiaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD37D1F0156A;
	Tue, 15 Dec 2026 03:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303945;
	bh=J9a10XXhOiEm4rl3WkhyEBb5kcF/k7OCpdPVZg3yOK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gvGrNiaTIbE1WrDs/Qc5amhY+JzDFtvvNIA4/+x9taSvUK6bZIKSUU06z5WKn3KGI
	 qn93bZ7hyy9Oc9kZwtOv3K3T/JW+aRAIaFxgIRSZVg+2ORhQVpv4m3pl4JoEnA0Mog
	 GEfElJjwaMV0DKDoYx5HBth+vhRuwK/nYE1snjWim5+4iYiBr1+wNU/Q5f7Rtc+GYZ
	 +SZbrYGdNpXTaZIrAvAHtsqCbNgE3PdcbQwPDGZ5//yoiVQyr0q3X/jnzhsXFRlbuE
	 pQkgUWS54po3qYQIqnUDjj6S7B6R6Ppi7NYOkpDU81o0M27ud0BF+81nPa+uztSrML
	 lTlHcpLes5ZPA==
Message-ID: <sashiko-outbox-269890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] dax/device: add fallocate() discard support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>, djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261214030448.2826328-7-souravpanda@google.com>
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-7-souravpanda@google.com>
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
Date: Tue, 15 Dec 2026 03:05:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dax/device: dax_fallocate() holds global dax_srcu across host
  discard RPC
- [Medium] dax/device: dax_fallocate() takes discard_rwsem before
  bounds/alignment checks
--

commit 1559388a1e5bb59ffccf244f90123242e9f432dd
Author: Sourav Panda <souravpanda@google.com>

dax/device: add fallocate() discard support

This commit adds FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE support to
device-dax via ->fallocate(), exposing discard_granularity in sysfs and
forwarding discards to the region provider.

> diff --git a/drivers/dax/device.c b/drivers/dax/device.c
> index 9c956085d9122..9bc96b842c0d6 100644
> --- a/drivers/dax/device.c
> +++ b/drivers/dax/device.c

[ ... ]

> +static long dax_fallocate(struct file *filp, int mode, loff_t offset,
> +			  loff_t len)
> +{
> +	struct dev_dax *dev_dax =3D filp->private_data;
> +	u64 gran =3D dev_dax->discard_granularity;
> +	u64 start =3D offset, end =3D start + len;
> +	u64 unmap_start, unmap_end;
> +	int rc, id;
> +
> +	if (mode !=3D (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) || !gran)
> +		return -EOPNOTSUPP;
> +	/*
> +	 * vfs_fallocate() has rejected negative and overflowing ranges.  Check
> +	 * the alignment before taking discard_rwsem for write, which stalls
> +	 * page faults and can wait for an RCU grace period: a page-sized
> +	 * MADV_REMOVE should not cost that.
> +	 */
> +	if (!IS_ALIGNED(start | end, gran))
> +		return -EINVAL;
> +
> +	percpu_down_write(&dev_dax->discard_rwsem);
> +	id =3D dax_read_lock();
> +	if (!dev_dax_discard_allowed(dev_dax)) {
> +		rc =3D -ENODEV;
> +	} else if (end > dev_dax_bytes(dev_dax)) {
> +		rc =3D -EINVAL;
> +	} else {
> +		/* Zap whole entries; they fault back in at dev_dax->align */
> +		unmap_start =3D round_down(start, dev_dax->align);
> +		unmap_end =3D round_up(end, dev_dax->align);
> +		unmap_mapping_range(filp->f_mapping, unmap_start,
> +				    unmap_end - unmap_start, 1);

[Severity: Medium]
Does dax_fallocate() need to take discard_rwsem for write before checking
device liveness and bounds?  An aligned out-of-bounds or post-unbind call
still runs synchronize_rcu() and stalls concurrent faults before returning
-EINVAL or -ENODEV; pre-checking under dax_read_lock() would avoid this.

Similarly, unmap_mapping_range() runs before dax_discard_range() checks
physical sub-range alignment and coverage, causing unnecessary page table
zaps and TLB shootdowns on invalid requests.

Holding the device-wide discard_rwsem for write across dax_range_busy()
and blocking discard RPCs also freezes dev_dax_huge_fault() on unrelated
offsets, while periodic discards keep rcu_sync_is_idle() false and demote
concurrent faults off the per-CPU fast path.

> +		rc =3D dax_discard_range(dev_dax, start, end, gran);
> +	}
> +	dax_read_unlock(id);
> +	percpu_up_write(&dev_dax->discard_rwsem);

[Severity: Medium]
Can holding the global dax_srcu read lock across dax_discard_range() stall
unrelated DAX devices system-wide?  For virtio-pmem, dax_pmem_discard() ->
nvdimm_discard() -> virtio_pmem_discard() -> virtio_pmem_submit() sleeps
uninterruptibly waiting for host discard completion under vpmem->flush_lock.

While dax_srcu is held, any kill_dax() anywhere in the kernel blocks in
synchronize_srcu(&dax_srcu), stalling unrelated lifecycle operations such as
__devm_create_dev_dax() and unregister_dev_dax() (which also hold
dax_region_rwsem for write).

In addition, dax_range_busy() scans every folio in the user-supplied range
without checking fatal_signal_pending(current), leaving callers unkillable
during large scans as well as during blocking host RPCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.2826=
328-1-souravpanda@google.com?part=3D6
