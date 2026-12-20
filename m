Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809429;
	b=enR2HwfYrKIuWYXYK2sGBJjMZiPwTkQ433zqSdjwE8RjJWF0zhpx355CFd4anKYxtSx0
	 CXnXJ6zBDdWHv4TQs8Fp4+KPzfEDxiNRvTBnW6shhz3E2+zMDYQVuIrsqlu7xujlba6w1
	 vYT3ZtR5/wDhWQU00JswH29e6ViB6LphUqtTHiKgHTCkbtissgX8h/3ss1x9tIIk6A7HF
	 5mV/obOZ75GIcdJRmAebDJ3qVdf5uO24V5I1aIkH1qt5BB9i6seaG2HYILdFKsoT4TwDZ
	 B9Qwu6zcVbsjEOqzdj9XKkv0mtrpBvykOSKhcOF6W+XoGulnGQfLTo51unL7AVnCKOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809429;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=YON9vDzoCe1LvX+QPBE+jLtwOYbd5JNmWgHdKavhN5DWcgwMRPJnTZsAE4gvwBwbfNlA
	 bV0p2EHAyZSm8yf6HjiQYMhcwUbx/M6EQ1tqSyDuvXaspIsFwHHd88rUr7iItj9yX2Pgl
	 xMvVY1Ov0V9tjAx+ca+bZt59JmWSQLlZKQMrLM6Ky78fxHhddl6tL25NH8Kk8/It7ACcL
	 QcVVdgRVhMce+nYs5mRKm8KViy3nM9F9QIlpuVMKDYTCDA/wSvaEkCRgTzwDf/SJ2ywwO
	 2OseXnwo2eV49QP4km0Gay7cHcjJNYrMTQLHGDyADwAuaMIc4A7GYkYh4Q6VzNb65VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D63606A337
	for <nvdimm@lists.linux.dev>; Sun, 20 Dec 2026 23:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D63606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797809428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=Okbg6FGtMm9RR81MjxarWRXdQgl73tBKX3ZuuFsGAOM/tlOjmlyBrKt8AhjTOAzQ6d6Kfq
	EssQIARnr/uT20z8LPXvo9iy9vaNiXVt1eEj4ZwtvD8Nu1Z7H0XgaJjhj3Lk7ChoFfwiO7
	3jpC7JZcQTMo32XjMVCbp+puLGDYym0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-TiHi4oAqNU6C5t7hF6miHg-1; Sun, 20 Dec 2026 23:30:26 +0000
X-MC-Unique: TiHi4oAqNU6C5t7hF6miHg-1
X-Mimecast-MFC-AGG-ID: TiHi4oAqNU6C5t7hF6miHg_1797809425
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so30551755e9.0
        for <nvdimm@lists.linux.dev>; Sun, 20 Dec 2026 15:30:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=LMt8KLXu7htCAqT8HDNcxPXUCniKxFL9dUvNDubYw3aYexbRoCUE1xg/MYH9RFff8R
         guDdKy2KWhM69DdoxHvXjVY5eNqAS8IHPQvElMYVko09UDeoMYDy1iCLdfF2tKARkhVX
         dx9Ju/8Cs4I/s6GGn+MF4lbWpAfRNetW196jp+fOJibZg3j6yIfRCv5tztz9QsZ7J57g
         rqJwdwISJRIFWhUpw7Qej6UROMWswJ4iQcySelfkEbf4deiC7qKzfIj7L0HNIXcPW6o7
         tWa9L3Sdl4ntqLxGGDS6n2VposJ0gB3fpiVqFYIZXNMTt/l59qJGsYvzT9UdEawdHcRW
         bzAw==
X-Forwarded-Encrypted: i=1; AL+hErEDXUWtD2Eb5pd6eA9AN/uTXBQvKNKG0PsI1g4O0AsoY6pFGCtILczrsVsKg52a2GtVMh8BGnM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFoBFMqySwEIc7lulM9Jo8bd/750llXGrTc6/Y0CMiznNpXmMXQ
	LUXnZHk6ovYNdaAGsf9hsB7x5GUdptGMk0hWhktAQ5Hw5XU1ss8hOAMX4sBcPG7hvtF+aURKVOj
	knRUBpLw/pLi6ImJTXIA0pgUhon1ejDPDWiDahF6i5duSKoG11WK7dvQxJQ==
X-Gm-Gg: AZFdTZfZYet2Pwu5uevvr4tFJ13dspu8iVN8bbl+d9ndHr3DNaMcucLgUVKdITkTICx
	Tyk6bpdAcCTKD+49qSlKkZB3F6A5wR7wQ1DbXxhDvKS/NejX45A/SdRyan1z5rQWVuspjkikm7j
	VDQUstP7Nsbc7kEl6z1rpq1lRK+/ZM+hQOMwGKOFnxj0N0JR7NpdcY5gJuEIIvAaF4I5/NoJJTo
	0WMYlXZOZyAABVdg3sHzDrAGxiOT479RK3b0aji3VT7grrj8c71LOT4VKhsTTNQcc1F/V+n6aA/
	ppMs2RXOOJ83ef/GZp7K8TFuDdBSi4utnNmDQGr/Vjo7L8HfN7oeq21pbXyA4Om6U+sjIr+El2u
	em9xebsy15rL/MAMDhAdbKXQ4B/q9ZNUfxnorgEZ5Nil3tN8HkzL9Hw==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281875e9.10.1797809424812;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:30:23 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: V8pJJSkyIFAPpSluNbl5VYB6vZH40WDby05_NhhU99M_1797809425
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1
