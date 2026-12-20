Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808635;
	b=4qJ2vaQJCfX+dIcWMtucZn0MdECtq5uvDmeXW7JtXPM/vokHY4ZLYLg6pbwnUeZR67eo
	 werHKV3PRPdqAtOoTMx8zAgmCYF3/f2T81SQBYNuWGiRa09IlniBnu5umR78R6fixzAAp
	 /XwLkVej00LS0FE4WH2Shn2KotT0YsvjTKL/IgvelFcy64GAi8zhmJxhEE2c4x7Z2Q0Qg
	 SHwn2CiyYZUqUAOUjK8ysv6QCaBNLQOC4fe7Y2iX41jnm8Mp/9NBrpl0C3Hf4LURQ2sMG
	 CbK4+i4MBZFRbAZgEeyWtqrGjgq+qDaqU07pIYw7dkm/znsR946a4FQDPurjhdwtejA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CXhEKzeP9aorQMvv4wJvt+pPJx1sT1voJurEF5YqksU=;
	b=lzn8jiSiZkkJcr7pISC+Hxae++Sqa8qVvBdswHzqCVHUm+JYTkv3TmxQrfD8edlal7EL
	 8D74UK3T4qIQO9KXZBN4W3Mb1aK1jAaF7MjyOnGRBG9HhHkFXTwDCU1zhI18SqnUHLwAa
	 wcGcP9otcwd86JKaOb3/gqWeXLlhvRomPg3Ohh+yF+TZzv4Sw2ey2hxOZzEys1GDsEQwh
	 ssQBIPoRNEMgdEy9oO34RqbtdUBKKSBgsoO1njeca1I8OUydO40K/9YdxzLV/p1/qehHD
	 K5+H1+nsE3E1qeXyqIA3OjJsSx9jmdM7duTtaM/3kbDUUJ2tCc3nvSb4mkAOcwJYazQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/Vo0EoP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DA8606A332;
	Sun, 20 Dec 2026 23:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/Vo0EoP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF3B1F000DC;
	Sun, 20 Dec 2026 23:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808635;
	bh=CXhEKzeP9aorQMvv4wJvt+pPJx1sT1voJurEF5YqksU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K/Vo0EoPa65i7F4WBWqbMhqdazuBAdGkepF5W0GcKgYfKTrm2sroxQiIY2sZFFhI3
	 rfarmf2yKqhOVR7C2vEwTXkCOFGg8ZpoXO99f3yymCFSi3gK2OqnB3KiBXotEocajQ
	 kRF/IzJ1N2Nq3BVIxOxEG/bBMIjk+Osc/akatN7S0tc5oQJYT9OpLrIjGeT8MlRLmb
	 IzNxJDK28xdkXXLbbpkMA1ALBZIy9u8bm0f4vjDtm3jsb2M2j2dpTgXOTU72fJHvyw
	 2LcWPDFpjKSOTi+weBjlbf31mG/sXox0KyJVJh98Hr6ySqvcp4p92o3qgqbmAeBBUT
	 Jqzmt/mV7f1Bg==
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
Subject: [PATCH 07/10] xen/pciback: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:51 +0100
Message-ID: <20261220231616.2142382-8-dakr@kernel.org>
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

Commit b057878b2aad ("xen/pciback: support driver_override") added
support for binding a PCI device to pciback via driver_override without
first writing its PCI address to new_slot.

Since pciback did not opt in, pci_match_device() now rejects the
override by default before pcistub_probe() can check it.

Set .support_driver_override to restore this binding path.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/xen/xen-pciback/pci_stub.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/xen/xen-pciback/pci_stub.c b/drivers/xen/xen-pciback/pci_stub.c
index d1a335233aab..177f018cf9c1 100644
--- a/drivers/xen/xen-pciback/pci_stub.c
+++ b/drivers/xen/xen-pciback/pci_stub.c
@@ -1047,6 +1047,7 @@ static struct pci_driver xen_pcibk_pci_driver = {
 	.probe = pcistub_probe,
 	.remove = pcistub_remove,
 	.err_handler = &xen_pcibk_error_handler,
+	.driver.support_driver_override = true,
 };
 
 static inline int str_to_slot(const char *buf, int *domain, int *bus,
-- 
2.56.1

