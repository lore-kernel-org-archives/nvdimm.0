Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808614;
	b=lVwiiSaSdxNxg1xlWwBD+ZMNne9Rf9VxXlY+lKfH9d3qGHx6YtvNsfiwqSatTM2ciyTV
	 pGr7dOlpxFg9n8mEvKtHgVImEoNy+lEC63CpoTURDfvCgwij0YCzeC1/nbzOS+Ltzz/6I
	 YK6dxjTn6ASiZ7ZNl2K83QQ6so4H7FA7/Cu+HxZqtcpLEDyrMtk/23dpcOL2v+IfR5ofB
	 DyWxPOsOPIjNrqGBr+10kVaBie9+t0KGJnNrvjdKBmOfQaGFCVgtxABm3P8U9mMWAUn/Z
	 yAn6QTq/bUsw6g2Ve/Bus92mvvNh7F9ibSvI3rj/lunuexicOu8zV4eVltL3hva3SRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i/xj/2dPpilIRnKCzcKsSzEDOSqGGdgalV0LNuN0hoY=;
	b=vN31xo5pvjwRA18CtpoB5xZiQQLPc7awOngdlY4j9faHdwuIwndNrhHvIAR+5S7xDiUh
	 Apz0oGrHFzZYznjkH3yc9D98t33deVM3E8tf8e7C9Orf5F499WPOqLhaGUUKxRacH34od
	 uHEG9wO/dX92Zh1RL5wxq71qn5ECDuIzZSw693oSdc1CugDvDRPch2gtJtIH6Z5IcfBXz
	 36AYGxYNsiz461yN/jN3EWQymJAHaNc477wTbGPoQcVeAcolr9h2zfc/S5TnwTSd55kxz
	 odSwmBrooS77KWzr9Xu2qYjq19y2MDWEbWVnntAj3oqelpPrQVPxhlqZaTU8jXnX3fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6OxQIJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492C5606A31A;
	Sun, 20 Dec 2026 23:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6OxQIJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29BE41F000D9;
	Sun, 20 Dec 2026 23:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808613;
	bh=i/xj/2dPpilIRnKCzcKsSzEDOSqGGdgalV0LNuN0hoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H6OxQIJ5oJog0o9yFaUPb8m/vkZTsiSF18g6Nd0m7F0f4UIs7dCF9ZN8nWRO7Kuse
	 EbAM5UXpfi/ts6cRgxv/muMprmlCEnAVE4dVCP73tlaNZ2oavj5Iq5fiEcb66jAn0l
	 dLZVIFlWLHAYhWysQLuOYmMbTyXC+p27CaezFXGmZOQu6dCYMYOJkREbbXbWRU5wsZ
	 uMPVFMH/ZeI5EOoA4bzPJj9H7EIkCA/x8yMzoA1lYDj5fw6cAxkr90NybzLn5m4uRW
	 Ox3EUIAKxIt8b6Hk/yNMRObpRp2EPJrGwFpJDsjRfU7/nLlS+W5kdkjVZ3SHRTDTKa
	 Wx8pfYoCdbmWA==
From: Danilo Krummrich <dakr@kernel.org>
To: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	broonie@kernel.org,
	geert+renesas@glider.be,
	linusw@kernel.org,
	brgl@kernel.org,
	vishal.l.verma@intel.com,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	iweiny@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com,
	jgross@suse.com,
	sstabellini@kernel.org,
	oleksandr_tyshchenko@epam.com,
	baohua@kernel.org,
	xiaqinxin@huawei.com,
	m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	u.kleine-koenig@baylibre.com
Cc: driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	nvdimm@lists.linux.dev,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: [PATCH 04/10] gpio: aggregator: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:48 +0100
Message-ID: <20261220231616.2142382-5-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The GPIO Aggregator can serve as a generic driver for GPIO-operated
devices described in DT. Userspace can bind such a device to the driver
via driver_override without adding its compatible string to
gpio_aggregator_dt_ids[].

Set .support_driver_override to restore the manual binding procedure
documented in Documentation/admin-guide/gpio/gpio-aggregator.rst.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/gpio/gpio-aggregator.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-aggregator.c b/drivers/gpio/gpio-aggregator.c
index dbf5115edceb..39d85693ba0e 100644
--- a/drivers/gpio/gpio-aggregator.c
+++ b/drivers/gpio/gpio-aggregator.c
@@ -1660,6 +1660,7 @@ static struct platform_driver gpio_aggregator_driver = {
 		.name = DRV_NAME,
 		.groups = gpio_aggregator_groups,
 		.of_match_table = gpio_aggregator_dt_ids,
+		.support_driver_override = true,
 	},
 };
 
-- 
2.56.1

