Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808621;
	b=WywJg+Xthw7h67WchQf5bHArQfD7cRECerq8cEzqpVnQqW9j8lzhMzztkt5b5X4UnpLS
	 UAgzxPfA7iB1XEDkBkuDwOIe89CPEHfUmH4I3o+MQr5gy1j+Kkp72AgVVLI8Nib7AL3e5
	 BlPoDiNXyIXeDGyQcSGIwEHFJ+a7W82EkBqCFgHZ77XXYJTTJk+zgXdepQGPJ1DPLIxFH
	 ABt2S81I/N9RMvk6v/hEstEK6ywspM2+Qbj/YCNBef3o3BCvIntX/7VSPmoAw+Or0GqS/
	 z/BtoEg2pv5Ab53Q5F1no2o/RZGW5m/wnHzw7epRT/oa0tvCDUbnNeHI0/fJ0TZs06A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kFn42XhqgeK/vB9pHKD+Eysbb/Sd2ZP2vMLe1WR3bjU=;
	b=tErn0J+ALlNcXU00SrYbMOsIMuxgcak6WUL2HlttjUnk24ZcZN9zuavtlx2p3BrlNa2/
	 XTYuFTZXtKh/oMbr5ObxULdGrnK1hF0e9H9aFdJjO5UFMXlaLejr/839Cqj4jfTLJhBI8
	 Yhr4LOqgijY2kVyHQr/lA7HSVnD0MRmo6HDXYz/CVtPPiSrulJatqBaqNv541aSSNeIcC
	 YwI05x6zlfLywncRfHfFvbHy5UqJh3RuvZTEAGuCVwrcXUNxYyxhhOwhPGqW/6QQmp72E
	 qETP6AJp+JQDgX1IjuJI90+LLJlJ08eMcpbXJHV5s+ryMOCL4aV1C0Vz+u4djPeuiFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC7ahzHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77461606A336;
	Sun, 20 Dec 2026 23:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC7ahzHz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54EA91F000DA;
	Sun, 20 Dec 2026 23:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808621;
	bh=kFn42XhqgeK/vB9pHKD+Eysbb/Sd2ZP2vMLe1WR3bjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CC7ahzHzx1PBo4yOjnrg/vxKjmV6jeUXgI7EAqxcNctUhE3HTKfCQ/CY3OzPZA6Pt
	 lupVcWKjZ142LyNgrnZIQgie/ijYfr547GhYfmJq+bkycMg+YwyJSwSffy/JKf6BiB
	 7pHISSrhgoVZFWA8pKTd5ULSLKeW5yHqz562ojSs/876aqegUK9EunzRO3j9OR75+T
	 WHkgTNtK5UgSS/L0eh42WFMenMoU/GaPko9f5j8oir6tdk5s1TmKTsb4GdJqSHguoB
	 F9hpRb+5hmmOw3/xtCeRnJfjreh0IdsgI/o3gIjVh4DhG8PBjwLybDT/rG/IGjNCi3
	 eeh615h+1DAcA==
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
Subject: [PATCH 05/10] bus: simple-pm-bus: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:49 +0100
Message-ID: <20261220231616.2142382-6-dakr@kernel.org>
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

Commit 98e96cf80045 ("drivers: bus: simple-pm-bus: Add support for
probing simple bus only devices") added an early return to
simple_pm_bus_probe() for devices matched via driver_override.

As the comment explains, this lets userspace bind simple-pm-bus to
transparent buses whose compatible strings are not listed in
simple_pm_bus_of_match.

Set .support_driver_override to restore this binding path.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/bus/simple-pm-bus.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bus/simple-pm-bus.c b/drivers/bus/simple-pm-bus.c
index 535658ba5e4b..e2bbe0110952 100644
--- a/drivers/bus/simple-pm-bus.c
+++ b/drivers/bus/simple-pm-bus.c
@@ -159,6 +159,7 @@ static struct platform_driver simple_pm_bus_driver = {
 		.name = "simple-pm-bus",
 		.of_match_table = simple_pm_bus_of_match,
 		.pm = pm_ptr(&simple_pm_bus_pm_ops),
+		.support_driver_override = true,
 	},
 };
 
-- 
2.56.1

