Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808585;
	b=3EKqYGbWj1mxcbXjzxj/8bIGKWGTGBNVoxo9xCmguqS2J8jjfzDCL2dJBexjFK9I+MMv
	 2MtetA+fX/fDUSny0cVHmWJbtujUYGsrGxGzMhvAW0E35IhuwKRFi1Vy8MilIpFgvSECz
	 4By2g7PX+ehuXuOHOAs1K2JwAWCrEDAhlLKYAaNsU4opuXofuX/6p1yLmapGTP+or2bei
	 RaSEQ+4OXhs9tOQGy7+ZQcIb3MlSqnM5RN8GD0yvM5r4EOJYnP/J0WhbWymw2MAdNSrFB
	 sINZM1yjyjmrqrjPt+u1tuFAbRiNvIonGBqJMldTQ3oJ4cyMSags42eq43w518a9ysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=86RO/MwQqr/HNpZrSMqFoMDpjGz6NoKDcS9tt8o5LAA=;
	b=q/6KdWaHKZsxxZLoQnglX+gZPKsjYcEhjr4iqpCTbo4S1KkpF4OkauabmLZ2jUqwQMZp
	 8w6dfbrUIqi1sPPgR+dgC1Cq6vko4h3iXa+MMyw6T5S4t0rQVyOkF0O/9nZncbtY0Teq2
	 JOFCYhyi2L1VU7H+0svKGjyT6yE5XdUMaZg46uK8Yn6zzR5tQtz1tdgl6aFqpcj6bwJkZ
	 YDTp3X3qUyGksaP8r4OPw6OxJk+4/7l9BlHKLAvHS/WI6b0K1yJV26vSivobkW09nhar4
	 c55pJV3vHycjGOU1NZxj1tpCYaJhpK1XcebxDoc8B8XZGMXEax7rQs6OfgPQLeshQOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzQD1sE1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D263606A31A;
	Sun, 20 Dec 2026 23:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzQD1sE1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ADB61F000D9;
	Sun, 20 Dec 2026 23:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808585;
	bh=86RO/MwQqr/HNpZrSMqFoMDpjGz6NoKDcS9tt8o5LAA=;
	h=From:To:Cc:Subject:Date;
	b=dzQD1sE1sofOeJZ6kl2LWTD+y17lnwStXCjc7dytLzlXvLHsIejazeTcqGiXGDz3V
	 5cDH4qcShJXP4SumI3KhtxIFEBpYyrOHUY6r7VW/VGTlGuQYggny8VR650kkfifXtR
	 yKfiNAhyy5VcRbn9JPa9x/ofZ6Jlp0at9p0bswLkFcvnFh3RvdfFDcDmlsawl98+uH
	 kmxZEuYJkwvoJBUJrjuP9nlorADIWXLHaG6qz0AEbXXCkL2mpztFrekUOp1d/sfuAR
	 NjvPUS0GAko1U4KySZlkVj+mhEjgQu2m74AmhGxZsk30NerSm40a+qsCKHJ73kHIL6
	 UhYTRRWOEJdBg==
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
Subject: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Date: Mon, 21 Dec 2026 00:15:44 +0100
Message-ID: <20261220231616.2142382-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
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

This series follows up on commit 9472d33e3998 ("driver core: Disable driver
overriding by default") by opting in a few more drivers for which binding via
driver_override is an expected use case.

It also addresses a regression in SPI's new_device interface, which sets
driver_override even when the named driver already matches the device.

The intent here is solely to avoid regressions. Whether driver_override is the
right mechanism for each of these use cases is a separate question.

Danilo Krummrich (10):
  driver core: fix allow_driver_override in the workaround comment
  docs: driver-model: document driver_override restrictions
  nvdimm: ramdax: Allow untainted use of driver_override
  gpio: aggregator: Allow untainted use of driver_override
  bus: simple-pm-bus: Allow untainted use of driver_override
  vdpa: Allow untainted use of driver_override
  xen/pciback: Allow untainted use of driver_override
  dma-mapping: benchmark: Allow untainted use of driver_override
  driver core: Add device_driver_override_excludes()
  spi: Fix driver matching for devices created via new_device

 .../driver-api/driver-model/binding.rst       | 10 ++-
 Documentation/spi/instantiating-devices.rst   |  5 +-
 drivers/base/bus.c                            | 72 +++++++++++++------
 drivers/bus/simple-pm-bus.c                   |  1 +
 drivers/gpio/gpio-aggregator.c                |  1 +
 drivers/nvdimm/ramdax.c                       |  1 +
 drivers/spi/spi.c                             | 18 +++--
 drivers/vhost/vdpa.c                          |  1 +
 drivers/virtio/virtio_vdpa.c                  |  1 +
 drivers/xen/xen-pciback/pci_stub.c            |  1 +
 include/linux/device.h                        |  2 +
 kernel/dma/map_benchmark.c                    |  2 +
 12 files changed, 82 insertions(+), 33 deletions(-)


base-commit: 35eaa53af173f9a52366eecf53205906e6e7415c
-- 
2.56.1

