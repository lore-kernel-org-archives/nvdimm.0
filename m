Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811368;
	b=Wi8fUtvkdalKuxWTH5pWpvyXbrHZkD50WpWakgfRvzsD8jUuNs8Ak/8WN+GZTKgDqp11
	 ua7fW5rWZh2Wkd7iwpaJTMKtpu+k3wnlYYtxgroZeCFIZF/YE7R2qm3G00ZZDAlPh/oQ0
	 wgHnB3j1QLdYGqKYvSpu/3vYZUWNspQX0+uXSDplSpWuk5q2fG/ALgphvpjcYHHBGhA83
	 sspOQo6Ab8qtWq8y+CHMyiIRsofUI/3vsyFiGSQvUIzH6TdTadEIswq8VQJYKmXDgqaIt
	 /rqJmdLib6zduFePxoPPiLivvogOMq6tulyRblbBzp+L5SmL8LqyuvaHTzVb6p5Se3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811368;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=6xcCD1TwWpId8Xc9mFDm6Fw3kSXlo3bJ2ezosIg5oEo=;
	b=UjUt9MdekGs7M0XAMYNuNxYGy5kyxEv9flhWkhcQjL3atXPyxVi4+2ZEo+e4yzWJzLJS
	 ZxxczZKdE1i6S5frs7CpJ6v2/01F09YQXAKrBSaO38XVoxS+r3oXiFY0PWg0KvCJIjaF4
	 2vpHtpYbWRUDKHFtPyBV9u7LBcEl0naLosj/GRJLV0cxkZgZbjZYWxsiQ81+C+WVtYCib
	 VXHAbyoSpBsAWN3M7aCOQZZw98EN9JYVilmx/h6lDaVH5wJID/dC1HVphrJetO8W12N/9
	 XBH5Uw1PVfC66Gi8TgqiY0a6BW1nsKLVfw4KfuPg9n48Q/s7NSRTVhY0X2MXwjamXig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpE1uNtY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3217E606A31A;
	Mon, 21 Dec 2026 00:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpE1uNtY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D3751F000D9;
	Mon, 21 Dec 2026 00:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811367;
	bh=6xcCD1TwWpId8Xc9mFDm6Fw3kSXlo3bJ2ezosIg5oEo=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=WpE1uNtY1F4eJJj4KCiz6UItKBSoQPeRR4aYwkAHT6TZY9VCZQknlIbaAPE61GiYJ
	 Lq4S0llDVwW4gDfwKsvORFJonrnA8W4H9uMsBOmVwo3IlEjEVq//KzD+IwR4G+G1mK
	 Al6K87Nt1zmTHayqfyZk3G6RfKpebLJZugAV4hyC7MCyrrhhCycqUqBRDaRa3Ee4+J
	 UK5weKeDAE43XPF/nskhVu/cQwrxf9j0dsF9VDcECtBibIHVCK+6ZEc1XVGE8HDcbn
	 nn2gd50Qu6ivvC2aNflX/CvZOgxfsGgVRNsZk51WShMefIzEmQTTShZAkLpkW3HboT
	 bSxhWG7b2+ytw==
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 01:02:39 +0100
Message-Id: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Cc: <gregkh@linuxfoundation.org>, <rafael@kernel.org>, <johan@kernel.org>,
 <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
 <broonie@kernel.org>, <geert+renesas@glider.be>, <linusw@kernel.org>,
 <brgl@kernel.org>, <vishal.l.verma@intel.com>, <dave.jiang@intel.com>,
 <alison.schofield@intel.com>, <iweiny@kernel.org>, <jasowangio@gmail.com>,
 <eperezma@redhat.com>, <xuanzhuo@linux.alibaba.com>, <jgross@suse.com>,
 <sstabellini@kernel.org>, <oleksandr_tyshchenko@epam.com>,
 <baohua@kernel.org>, <xiaqinxin@huawei.com>, <m.szyprowski@samsung.com>,
 <robin.murphy@arm.com>, <u.kleine-koenig@baylibre.com>,
 <driver-core@lists.linux.dev>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-spi@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>, <nvdimm@lists.linux.dev>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <netdev@vger.kernel.org>, <xen-devel@lists.xenproject.org>,
 <iommu@lists.linux.dev>
To: "Michael S. Tsirkin" <mst@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261220182928-mutt-send-email-mst@kernel.org>

On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
>> Commit 539fec78edb4 ("vdpa: add driver_override support") added
>> driver_override so userspace can choose which vDPA driver binds to a
>> device. Without an override, vdpa_dev_match() matches all vDPA drivers
>> and the first one to probe successfully binds.
>>=20
>> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
>> rejects matches via driver_override for both drivers by default.
>>=20
>> Set .support_driver_override for both drivers to restore explicit driver
>> selection.
>>=20
>> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default"=
)
>> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
>
> But can actually limit what is the override?

Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which al=
ready
match all vDPA devices unconditionally in the absence of an override.

> Because the reason we have these is just so people
> can bind virtio-vdpa as an option.

Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDP=
A
treats driver_override as a regular uAPI rather than a pure debug mechanism=
, is
that correct?

If so, without this patch setting driver_override would either fail, or wit=
h
allow_driver_override in the kernel command line taint the kernel.

If that is fine, that'd be even better, as I'd like to reduce the use of
driver_override, and I'm happy to drop the patch. :)

> It is not an arbitrary driver.

The comment in vdpa_dev_match() says

        /* Currently devices must be supported by all vDPA bus drivers */

and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
override.

Hence, driver_override only restricts which of the otherwise matching drive=
rs
can bind to a vDPA device.
