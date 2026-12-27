Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410393;
	b=WYqFh69DC0G5NNAA5B2lVuP2JaWKIggZ9zRe/xwBBs7foM4yHRo67llS37aZw42UZ0qc
	 T+LW6pFiByQIAf44ZWT+UGmZh9BhNZB16Re/A67o7dQEjvNqKc/eQ4N9raSFNmHgcYzNb
	 496O1/DHRjgQvQBWHX9ueiB5ESbmIGt5vBu0gy0bFwOybyZRXPPafF8KcwjROWwwRzdL4
	 RuWRVEBPy2pO2Nb8L0PMzlpn6vQYgaUOEBcOkm5cljsF6Jj/nZP9odB3exxfrfPffSbvh
	 C/7F4K8vV3gdXQYWWYzeFLi2TYi7I8B5vRsOoLGX98whEzo9a/AT0fuIXKUgtiy3/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410393;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:References:
	 In-Reply-To;
	bh=PuT30I2fIccr/k3XS7DXsZiuEHvCEL6WKrKP1CoEVcI=;
	b=5IYQuGn65Z6es30cg0cAa0qc2mbuao4nT0Z8YCz+9p6DJ5KyFqC6MbYGUYnNmRN0MA3b
	 MwbkWHvY4KV88o8GxX5I3TLijAR2E4zaxSE8KpA9EFh7x0dLD+8V92Ky5DIZX34p++PiV
	 xU72H6OS0t4oKUV1P2Z5sp6T7eB2aQt5ZrwghK5IylNgJtQiIN1u1aWK/HQjFq9Ll35hQ
	 FdCNxNcb8y2PolPVyPU0+1m6VcGRXhVXkpOSFsK7inlA5iPkZbXKWnLNUKwQiVXg/Bqmu
	 CFFERQVFdcztI6zOWVqAYl65Iwo2mZ7xxzaXwnCq52/cMV0LAJO9Qvj6biKA92g8UJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNGp0bav;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F48F606A31F;
	Sun, 27 Dec 2026 22:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNGp0bav
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 263501F000D9;
	Sun, 27 Dec 2026 22:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798410393;
	bh=PuT30I2fIccr/k3XS7DXsZiuEHvCEL6WKrKP1CoEVcI=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=YNGp0bavQAMMSTqD/q4C340VHMvCid20jmDTYJBBrFrI+RiJiTYJx3sl0iLC0u6jj
	 2M1IVMhvGUjUty3rP/N4ErrEXjwg8Si3m+0M99Gzl8FTT7HwqDc6JoWeltP0TjFWOO
	 8tthO2tcjqoIINPU2bNjClckPRlz/AM9wd4rWhcnLZEjJNhvjguagsFV27nraVZQ3X
	 eSrOiJ5AkiUL21hjyW7QNTFaof6Lb3fK12SPIramBkJv1iT+SFu4lfD2CxgEGMo6Q/
	 NuoGXOmJFXpbHE5K6Tw2Ihkcao/oXBt53WrFeCllFDwC1deu0/FcgOcnwaJkdOvmni
	 WxRcyry5khICA==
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
Date: Sun, 27 Dec 2026 23:26:24 +0100
Message-Id: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
Cc: <driver-core@lists.linux.dev>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-spi@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>, <nvdimm@lists.linux.dev>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <netdev@vger.kernel.org>, <xen-devel@lists.xenproject.org>,
 <iommu@lists.linux.dev>
To: <gregkh@linuxfoundation.org>, <rafael@kernel.org>, <johan@kernel.org>,
 <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
 <broonie@kernel.org>, <geert+renesas@glider.be>, <linusw@kernel.org>,
 <brgl@kernel.org>, <vishal.l.verma@intel.com>, <dave.jiang@intel.com>,
 <alison.schofield@intel.com>, <iweiny@kernel.org>, <mst@redhat.com>,
 <jasowangio@gmail.com>, <eperezma@redhat.com>,
 <xuanzhuo@linux.alibaba.com>, <jgross@suse.com>, <sstabellini@kernel.org>,
 <oleksandr_tyshchenko@epam.com>, <baohua@kernel.org>,
 <xiaqinxin@huawei.com>, <m.szyprowski@samsung.com>, <robin.murphy@arm.com>,
 <u.kleine-koenig@baylibre.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
References: <20261220231616.2142382-1-dakr@kernel.org>
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>

On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
>   driver core: fix allow_driver_override in the workaround comment
>   docs: driver-model: document driver_override restrictions
>   nvdimm: ramdax: Allow untainted use of driver_override
>   gpio: aggregator: Allow untainted use of driver_override
>   bus: simple-pm-bus: Allow untainted use of driver_override
>   vdpa: Allow untainted use of driver_override
>   xen/pciback: Allow untainted use of driver_override
>   dma-mapping: benchmark: Allow untainted use of driver_override
>   driver core: Add device_driver_override_excludes()
>   spi: Fix driver matching for devices created via new_device

I'd like to include this in a -fixes PR to Linus before -rc1, please let me=
 know
if there are any concerns.

Thanks,
Danilo
