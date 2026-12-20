Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808643;
	b=MQ2Z/3OXe0JpshDPjYbhKi4qFISCv4Et/rKx0+vSlST0mJN+s+nQSM680NlRBszPMnt3
	 aqFk3cGB8016CDTj+8ckO8HQjsHfLCsjAzJ0U9KeKxTnoQO5MM0VG67eG44lru8Fq0RwP
	 Y3cUNKY+pAFU0kDEKB1ExcuPre/zy6Xx3etUxlBFL3BKPPlgnpWL8tIAvcTJrVFXyGbEw
	 s3JvsFwc9Iw4palLPPE2hJSPNhkSPI7PfwbBe1cvs3Z2wzT3mHmxNOxcz5vEBApMbK/HE
	 o0KP9WjDaQ+x2wYi/euy8yERhU8YZJK2MSm5bF4gfLnJP4r+kr+6OiAFZN1qhfsAWXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6BfWXmzomeunkKATtT9+bla9PQJW+ZOTNaAPr6sjL74=;
	b=1YUsRGB2kwz/bSAJGPiRKoUzTWYecWPK7XhnAkOEHsUUjNGkRLwhYC/EGHFnIRQBUsYV
	 SmHONEudsVo42sC9Zhaglkat9xgFlXm/g4BveFtqoImUme4MLANHrK3xRElGGs70KY1ZV
	 CMj4HMK98viPUWa6DOF/XwDWUHeoQg1wfzeXsF5JgrY2TPrbGJeVI3yrg7S55jw4UmSJ8
	 Si//NZ7fisC4yVmarqDm6M9MKZfN1jNsU5V7cS3CxQ+XzHEpcGFLAhle08FVaABRwEFau
	 /OFW3cDVAwOKNhdAE94EyX+b6KI2QcJN27fSNNTOJ9++5TBw8CmjmKbMCG1Tf7wiuVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/hPeUcv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11665606A31A;
	Sun, 20 Dec 2026 23:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/hPeUcv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D84751F000D9;
	Sun, 20 Dec 2026 23:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808642;
	bh=6BfWXmzomeunkKATtT9+bla9PQJW+ZOTNaAPr6sjL74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X/hPeUcv1urpg0zHm5CvsbnpaBjv36cYi4u0Zgv38Yr1jFjRljmewUSvDKelhcLD5
	 2n7sTMzNMu03/myDb9UpmxgLl8AQbZxa5fcfapv9Dn+XxxOOhd1u5b3EeHwWaf2tw0
	 a0g7C9exS6eSFsAgmDZE21borsgzSbdKbmDYRrytiW6kzyoTtz29Obpv/5w0RJ35CI
	 /M/bNua/bHZ68nmCDPfHEzyvtlkCvIZN9DScRdgc+1OD4fa6FolpdX8gi+gxiU6tOT
	 EYJNqu4U4kz/BXKt4PJ9EiGCm8B9RLTKeAmwofT4d+hcy49CHY/3g6UP6PNhEtU2oc
	 w+o8n6LUeF9/g==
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
Subject: [PATCH 08/10] dma-mapping: benchmark: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:52 +0100
Message-ID: <20261220231616.2142382-9-dakr@kernel.org>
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

Commit 65789daa8087 ("dma-mapping: add benchmark support for streaming
DMA APIs") documents how to use driver_override to bind
dma_map_benchmark to a specific platform or PCI device. This lets
userspace benchmark the DMA mapping implementation used by that device.

Neither benchmark driver opted in, so the driver core now rejects
matches via driver_override for both drivers by default.

Set .support_driver_override for both drivers to restore this binding
path.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 kernel/dma/map_benchmark.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/dma/map_benchmark.c b/kernel/dma/map_benchmark.c
index 04ec87c27de8..f2aa9bfa66c9 100644
--- a/kernel/dma/map_benchmark.c
+++ b/kernel/dma/map_benchmark.c
@@ -532,6 +532,7 @@ static int map_benchmark_platform_probe(struct platform_device *pdev)
 static struct platform_driver map_benchmark_platform_driver = {
 	.driver		= {
 		.name	= "dma_map_benchmark",
+		.support_driver_override = true,
 	},
 	.probe = map_benchmark_platform_probe,
 };
@@ -545,6 +546,7 @@ map_benchmark_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 static struct pci_driver map_benchmark_pci_driver = {
 	.name	= "dma_map_benchmark",
 	.probe	= map_benchmark_pci_probe,
+	.driver.support_driver_override = true,
 };
 
 static int __init map_benchmark_init(void)
-- 
2.56.1

