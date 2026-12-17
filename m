Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526377;
	b=Xefqm8GQ2QwtdaC/S+YxJ1RiUev+GK4xVBafTUuUvcsdrnxkAftsSGceoNZO+3kETu+P
	 OwbObKECUc3q+knkd2r7QOT8cCN6WUcIniWpeL5uAaIpGTyAEUAy9jYt+YtPtHqyrrf5p
	 yg6xIdoY2rZgu8hfNdSUCoaiy3EdBG+lVmwEHHN243pfwIEwrvk9MbewAcEFQp6uxqmgr
	 BNUdntK+sp5DtjY+Z5a9TJGemNOYPZeowZHyek7XwJaa+v8b9ppVmqfeeIinGK6A9i/j3
	 qTuoA+YnMnQaZH6KzAYW5h/fQ9caozQVevjg2qJOQb16QEZVsTFLemkEBKlF2SLe0zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526377;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AhvbrQMxSVa9nqNnlbxsxDeN3Nr7djZZx2X2k2Y9oc0=;
	b=Ft8gMdiBghdR/box481hmx8bhfJZQujQ7/d72cjSrFTcxMpMsQNXW6RDZT75QKklSSbO
	 X4+E6wJ8NYWM1lZesCwVGKQ94MhHEKsbDD4GEtHdTatCOQEpf26E1G6ZfZXmfcSroYFE3
	 VcFwy2AwoVtPAGas7zaSo8dlji5NBxFJhTLd0SHVTuQLPtP+ydMg7Ph8RUP1X1w/5/VP1
	 H9xX+QcV/ovYgK49gp0DhJJ8wZjBk8iyU2th5pGn2W9MHGP+JANJ3y390EteglMh6u+q6
	 3BfZQriQDoO0L21TZ/C+UvcDD8ZdGY0J3lavajnA4GEDHijbz0MkQKhyHC7iwREk4Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="efP41d/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FB7606A33C;
	Thu, 17 Dec 2026 16:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efP41d/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E032C1F00AF8;
	Thu, 17 Dec 2026 16:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526377;
	bh=AhvbrQMxSVa9nqNnlbxsxDeN3Nr7djZZx2X2k2Y9oc0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=efP41d/g1hEmJRUvtuh3kyrokUoEHxrfTBYrpHJUGwwaRY/RY/q1q8Fa8QmbQL3TU
	 6TE98tegh/CUPXUCua5Hu9d3huv05VHCVuvXV6Ph6zQ6tiiEBEwmQxRCAJCmF4Cu1U
	 D+YIT7HikrbFD+uGuodDs0cgJHr7Ucrns77m8jyWEv1nGQS6WNJPJC5BcCryA6+4Vd
	 qAu+8XTX7e5XRdFooKtZ9RRUYV1/CFVZPDpHkfeCVNWSAD8nbyKwD4XlKI72Q7mfbm
	 YjNkSMdMlo5qz6c2lxd26RhQhGrzlNG/3kmijHTi/sw9/uqyBfwPfMcKhJ9DjXNuJ5
	 iqr8g77dcyn7A==
Message-ID: <sashiko-outbox-275703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/14] virtio_pci: support VIRTIO_F_DMB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Wise" <jaspwise@amazon.co.uk>
Cc: virtualization@lists.linux.dev, dri-devel@lists.freedesktop.org, nvdimm@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217161924.1174113-14-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <20261217161924.1174113-14-jaspwise@amazon.co.uk>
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
Date: Thu, 17 Dec 2026 16:52:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] virtio_pci: vp_get_shm_region() does not verify IORESOURCE_MEM
  BAR
--

commit a269ce07ed894048ac211888d6fc7b5bac10666c
Author: Alexander Graf <graf@amazon.com>

virtio_pci: support VIRTIO_F_DMB

This commit enables VIRTIO_F_DMB negotiation for modern virtio-pci devices
with a coherent Device Memory Buffer and implements the get_dmb_shm_id
config operation.

Link: https://lore.kernel.org/virtio-comment/20261109143451.60558-1-jaspwis=
e@amazon.co.uk/

> diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_p=
ci_modern.c
> index b9a19f504feb3..fdfea71b8a012 100644
> --- a/drivers/virtio/virtio_pci_modern.c
> +++ b/drivers/virtio/virtio_pci_modern.c

[ ... ]

> @@ -384,6 +407,31 @@ static void vp_transport_features(struct virtio_devi=
ce *vdev, u64 features)

[ ... ]

> +	if (IS_ENABLED(CONFIG_VIRTIO_DMB) &&
> +	    (features & BIT_ULL(VIRTIO_F_DMB)) &&
> +	    (features & BIT_ULL(VIRTIO_F_VERSION_1)) &&
> +	    vp_dmb_mem_type_supported(vp_dev))
> +		__virtio_set_bit(vdev, VIRTIO_F_DMB);
>  }

[Severity: High]
Can accepting VIRTIO_F_DMB here allow a malicious or non-conforming device =
to
corrupt host memory by pointing its shared memory capability at an I/O port
BAR?

Neither virtio_pci_find_shm_cap() nor vp_get_shm_region() checks that the B=
AR
has IORESOURCE_MEM set.  If a device exposes an assigned IORESOURCE_IO BAR =
in
VIRTIO_PCI_CAP_SHARED_MEMORY_CFG, vp_get_shm_region() returns its I/O port
base address as region->addr.

Unlike other virtio_get_shm_region() callers, virtio_dmb_init() treats a
request_mem_region() failure as advisory and passes region.addr to memremap=
().
On x86, an I/O port base such as 0x8000 overlaps low System RAM, so memrema=
p()
returns a direct-map pointer that virtio_dmb_op_alloc() zeroes with memset(=
).

Checking (pci_resource_flags(pci_dev, bar) & IORESOURCE_MEM) in
virtio_pci_find_shm_cap() or vp_get_shm_region() would reject I/O BARs befo=
re
they reach virtio_dmb_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217161924.1174=
113-1-jaspwise@amazon.co.uk?part=3D13
