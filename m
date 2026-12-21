Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811675;
	b=DwU37dwjca5YW6CjSnv7I82Kee0VSRwULQaRnbrEo1LQen8BOtIUCN8Dm/9AQeNzsqKk
	 vkFHb1SwT1oJ67umbl1VsU35gcF5Q9tdOJ/S2G8HNYdbHJl6yHyn1tgrFbimrpYwjf/mD
	 EEi8O6N7Q/NMOFC3tYG8apwHlrNLlg1ytB0ZVLZvmEm0dbe0Piksd0I0vCFi90tbYWVFN
	 xrVswAdLiBtzGXKBSvihLEzXdKuEwTSRn1l+vzXCOHl6kJmPzvM/O0WB0NAv35Q62GwiX
	 3EWNK82KAl0/psmCsFLVrLWT9sGCExgsEZopUZSbT6LYNynn/1pqB4GCPT9XFS6WnvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811675;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=DOVoricW346na0eV/7D7cwdGMOTqgoPhpal2yZaQABDNLUOcbo3FsuVl78zGLopot5BE
	 A9TMl1OgmrZj7j0vcM+dSnWeIkg1uYHLvq413tgMJrLfdJFH/0beI1nQHYDiA4ALtcb0y
	 aAxZ8q1Wbh4qeiIrE4YdRgfB76IDntLFmIQVNY3/l1N4Jf1LM3g7jG9k+iqeuJy9eoyrG
	 EEPCHghu6iL44onnn/+q7s3W0DZzqrP0d/WTENzTyE7mESWgRXACbrkrOosZd7R54d5Zh
	 ZLeWM/o4SL3sC4NpbkiospodeC90tFBMUv4kMLXSDNgS1F0TcKXxhSXjsemEXiHsZww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CB6606A68D
	for <nvdimm@lists.linux.dev>; Mon, 21 Dec 2026 00:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CB6606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797811673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=izlofZeu+zj/QQtAFlIK3KSxdaDynUbc9n1QrAyamUrHqlMl+jDu6fR2hyLqvGUO6fa7Cc
	3Tg9qim2EOP1EkTgAU0ePavbUux5lPiwml+N5fQ06INsW+3MUUDQarvQmDkIq5H7qUgdx8
	pKHyUphf6TE4x72LXMVAgtlKJmglngA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-348-bG1FmMgAMsiblhjmp_6xbg-1; Mon, 21 Dec 2026 00:07:51 +0000
X-MC-Unique: bG1FmMgAMsiblhjmp_6xbg-1
X-Mimecast-MFC-AGG-ID: bG1FmMgAMsiblhjmp_6xbg_1797811670
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdbc44a234so4877995e9.3
        for <nvdimm@lists.linux.dev>; Sun, 20 Dec 2026 16:07:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811670; x=1798416470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=09qkgRNKbS2c1RTxJ+VmjzqfnATAtTHG2VJO2/idDwk5M+ZoGLSkAyvxxHzwnNpZgf
         xnw98HLCI/D8kH8MQhhXKQnUYuHtl7x5yitbuqrtVT1iEb0zOFnZprVkYA6zIkqY78Ov
         uPXZuZxX64X/2FEdaJm1Z6SRFl/Pwbq3NNsprpX0c+5gB+J+lQTONuv0RXI0od7EiX44
         yxuz2EbonmzgPyrcwhgux1Cu4M5t/iDMlHRvCpZ7Fv8IxQnNQCtotbN6FLvpjia2KhX2
         PgMnuaKXBL8oxU8TKYz1WkODmzqsowuXkkTSgFsJOTeyUiqiP2YlFYa5/abwG2LFOMLJ
         FcHA==
X-Forwarded-Encrypted: i=1; AL+hErFsfdSVZFagpVPMzWNMhs0wS7ZbGQJE8nj+1VZ2qmGBMi1+5cQzBA/bdxdoUmzlwTykAjj9sMk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHcaSBcznhiX5eqYijzQT25wX2bxB5lko+32i8a5A6yi3XMBNdE
	WZLRNz+pXczIUnk2Cq9IsuA4azpYrxTZLU7fiH+fmvlD4YZZIWnhariiWnhH/U8jOuRnDLq9M2U
	MUZ3r5AR5h+NnmX1PCRqjNJOv8HueZ9khw89CMpQse4vlo5/s32pHf2pV0w==
X-Gm-Gg: AZFdTZc2JTS5Xs6HKXHPpZ7qjPnc4a/e+ZM2pL/RSgnaffu4f7GvJ1odxn+stxGKZF1
	2WFqv/ted++5ENQ8i6PkV4/axwH8+6PiR01sXZQgkZKmpEKDKbP9rDy7Q8bnmOcRVFdnlj9blS6
	d8Ji5mMaJzu1+KIYFWoqCEIBTcQsa5h++DLwyOLx8wA3L3YsJk5NAD8DFXg/D7E2c3UZMLOLWyw
	s0fFpsjddYC6kYdxznqI4jJBsXny+NtHVEZrdP4FzrW1GkPR6Lzkp+oQfYKt1w4CXWelpvNShhv
	liPW46ChaHxm8oDzJdnVKhofjYO4qbvIE0sKwabd81eF1vLbPbq1RgreoOyPQEYx3IiKNyfG0Aw
	qUfqDSSs8JatxEEN7uejd711QTD3b7AkWFKsUnVCsxE0oVTAYxis2ug==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661955e9.6.1797811670179;
        Sun, 20 Dec 2026 16:07:50 -0800 (PST)
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661815e9.6.1797811669748;
        Sun, 20 Dec 2026 16:07:49 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm13427788f8f.33.2026.12.20.16.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:07:47 -0800 (PST)
Date: Sun, 20 Dec 2026 19:07:42 -0500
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
Message-ID: <20261220190653-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
 <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 4764K8TCfmXGEitrNW6JiWoVASbQJfrXbHdIJPWfsdo_1797811670
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 01:02:39AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> > On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> >> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> >> driver_override so userspace can choose which vDPA driver binds to a
> >> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> >> and the first one to probe successfully binds.
> >> 
> >> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> >> rejects matches via driver_override for both drivers by default.
> >> 
> >> Set .support_driver_override for both drivers to restore explicit driver
> >> selection.
> >> 
> >> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> >> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> >
> > But can actually limit what is the override?
> 
> Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which already
> match all vDPA devices unconditionally in the absence of an override.
> 
> > Because the reason we have these is just so people
> > can bind virtio-vdpa as an option.
> 
> Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDPA
> treats driver_override as a regular uAPI rather than a pure debug mechanism, is
> that correct?

Yes.

> If so, without this patch setting driver_override would either fail, or with
> allow_driver_override in the kernel command line taint the kernel.
> 
> If that is fine, that'd be even better, as I'd like to reduce the use of
> driver_override, and I'm happy to drop the patch. :)

It's not fine.

> > It is not an arbitrary driver.
> 
> The comment in vdpa_dev_match() says
> 
>         /* Currently devices must be supported by all vDPA bus drivers */
> 
> and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
> override.
> 
> Hence, driver_override only restricts which of the otherwise matching drivers
> can bind to a vDPA device.


OK.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

