Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808607;
	b=JMQEbKGsakcWqMY0siS7jCS3B0VGpxSRjIqfe9BXfMwtkUa2MZzyyraEiaqU96S7t6fQ
	 56W5aYtZ2s8YAGcrTKv4ikObUE45JJSifdO73VOhpbrat9dLqUXD8Wojc0BTXsCp76UXw
	 5Neuuo9moNq7rLJEDC/a7riO/tsI2EQW6Sqh52hsQvvZpruSbpghW5HAqOxZU6PhHejWY
	 daxSzx6MuLFZnmq7vUT2QX+pPAHcNcGyGDsQJ1U6+xzHT6rhNt1Zb/36+NHBoyHoFFaqH
	 Yt/28fXt47NOKj6hzThn9apVHdRiy3QXbGx32l/m7uPN1YDZKrAGFqFJkBUKAqHj5mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ih0cj1IZyHt42C5R6+mfK5a/QdZpfxOfPmju5S6RBVY=;
	b=YQwD2HluNatVP+w5oLuxONEjn18TGutr2Hl9+puqHDkY3xqxl3fA+uKucPFNFCscbJh3
	 WQP6J6k9rl5L1tyiwP0yR7FgGYcCJ89wCCc/P/WKTa2Zc9TLwYCRi3qcZeilUmLkfnlMa
	 0o6xs8kcRgV1ZX/WqrCK+RIyewQJD5UdKQQbRpBXcZVzEKIya2a10VAA7UDJkCibWJM8S
	 ZTOx5CH1BLbEaWvRUwn6/3K3y7CDJM6S6bFcqsMDIxKU1WKuQ8NyPenL3RQe7hN/rOHKr
	 LfzmnloTmMYAvdd+axb/ZEEME/6ruBzrkQB7zIy+X7ZydNGhxqKyyvoVcHh1vnCFGNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kulXKTk2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E157E606A337;
	Sun, 20 Dec 2026 23:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kulXKTk2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F140A1F000DA;
	Sun, 20 Dec 2026 23:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808606;
	bh=Ih0cj1IZyHt42C5R6+mfK5a/QdZpfxOfPmju5S6RBVY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kulXKTk27dmQyBmaUJ2wuX3pjGJ+1FWgP394CuWJaZ24YllzGmOlvoT9kdTab8LET
	 rcsRMc0wzKf9hvvfvQzJfxF1YlZX6ea7ioilvzJgsCwwH3rvPlgHQN8lU7PHwFRgf4
	 3I0+J9qyNSxYK6sDqfuqGUBx67alHw+tyqAoZnCOWtF7CC23ZAfagM3tw5p/NAQwlt
	 tahamUhDx+HIGovZEg+iRzYzqyiCZ9Za4Si0SEd+QOkIUJA7bIu2mQsVI6BFQ/5tlI
	 QcLXr5dSN2djcBpoRdeRkSjcOBNlA7x6oC9dpj1WZelLoZXnRcOq4egzOdZoAbo7iG
	 WMmCUKZgHcyyg==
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
Subject: [PATCH 03/10] nvdimm: ramdax: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:47 +0100
Message-ID: <20261220231616.2142382-4-dakr@kernel.org>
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

RAMDAX relies on driver_override to bind to e820_pmem and pmem-region
devices, as documented in the CONFIG_RAMDAX help text.

Neither device matches the driver by name. RAMDAX has no platform ID
table and only uses ramdax_of_matches in ramdax_probe_of(), after the
platform bus has already matched the device.

Set .support_driver_override to restore both binding paths without
requiring the allow_driver_override boot parameter.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/nvdimm/ramdax.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index e76fca736d76..4965bff9b6b4 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -272,6 +272,7 @@ static struct platform_driver ramdax_driver = {
 	.remove = ramdax_remove,
 	.driver = {
 		.name = "ramdax",
+		.support_driver_override = true,
 	},
 };
 
-- 
2.56.1

