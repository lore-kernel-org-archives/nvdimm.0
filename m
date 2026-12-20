Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808599;
	b=OsUSiTRtu3wGiSlRXetoExgLEdyKtAo7hkQE2nMqRC31LA11j12lcZkSmPh6PHP4JdCb
	 Lbnl5Qm2NapLsxT0tDsmAIx0D3YweIPDzy2FXZ49L3DERUR4AE5ri8ovIGa62WEGmZ7oN
	 4l0Lmmac7Wg9MsgpyDKfA/6+7j0MjQgX/tnv6PqGj6O2Ltfc1TWHWYusWwRiLAVNADiTV
	 Yd6S++yrJrAlAeh/mtCAMunGYMIhj48LqFoVbm9lCBxC/8IvLD9++/94u66NGoqgyPt3d
	 nYJX7gUQobUhVDb5wt8fT+jdneM84O71/ZpgunJ6wMsXWNMa8ReQGR2oBSktpv/3skw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lEKRRTi7WhJyU9vVxg4RzQRmiNrSfPiWuKBA5Ysbk+0=;
	b=oAXpXHRLlp9A+EhiBqdajSv24DkKyK4Co4JPAqAFUJHzgWCyHGRikTOw2GcXBIJoI7se
	 VylnvN1hCazoENFSUifGlv8Y7ykkFO7A69BAGz7b4L85Zc8uBX1WBYcF5K2Dlr2kq0aAn
	 PnAbRcfIBuFpRDAmTNP9EX1HjyD1xxp+cSIZ2RlZ466L/igoQQHkm8eH76/cHk0Dg6MyN
	 r6Yasd6oerxmYPHesGrqiVFfh/JvabaFqfze2WHd+Zuw9LM89CMI0IO8BYWEnK8bmhQH8
	 K+z/M6cgK+/u9PUHgTvl/AMq6l3zoyQnY75H81GD2HyTPSBMsi9ezZkpeqPc/XIW4Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Km5gnUN6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F83606A33F;
	Sun, 20 Dec 2026 23:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Km5gnUN6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C631A1F000DA;
	Sun, 20 Dec 2026 23:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808599;
	bh=lEKRRTi7WhJyU9vVxg4RzQRmiNrSfPiWuKBA5Ysbk+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Km5gnUN6w3yUawoCcSw4niUylw7MyJ+9l1rVjDZnEOMnqFim86Xh4N1/syA1Q9rGk
	 uO6DCjrLv/9F37taXQgiUUBf2/Q5Mkku7bxuc2E4UmdiGDAaXm4N9egrcnjaOfRVjZ
	 kb221bGPTJfC8f7KVAceHq4g9IMPzTS901epps7YaUxeKvnqvQBqaTf4GFD9qRcvuK
	 14RVa5T2HHze2khvkXVjsCHfuK2D+L0P13VCvbxRAYAW864zQ0p5EzvIfQVTE9vlJx
	 8podFw/ULJGGL2mCqHCDoyxpoYuQTchUygZHRc/yjmj2nwFRk2Dh7Lv6ETV5w2LAHm
	 6eOVGJ1bzNDkw==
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
Subject: [PATCH 02/10] docs: driver-model: document driver_override restrictions
Date: Mon, 21 Dec 2026 00:15:46 +0100
Message-ID: <20261220231616.2142382-3-dakr@kernel.org>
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

If a driver has not opted in, device_match_driver_override() now returns
0 by default even if the driver name matches.

Document how drivers opt in, the allow_driver_override boot parameter
and when an override taints the kernel and the driver module.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 Documentation/driver-api/driver-model/binding.rst | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/driver-model/binding.rst b/Documentation/driver-api/driver-model/binding.rst
index fa0888c2b3b9..168cd2b1ef30 100644
--- a/Documentation/driver-api/driver-model/binding.rst
+++ b/Documentation/driver-api/driver-model/binding.rst
@@ -109,6 +109,12 @@ a device's ``driver_override`` sysfs attribute.  When set, only a driver
 whose name matches the override will be considered during binding.  This
 bypasses all bus-specific matching (OF, ACPI, ID tables, etc.).
 
+By default, only drivers that set ``.support_driver_override = true``
+in their ``struct device_driver`` can match via an override.  Passing
+``allow_driver_override`` on the kernel command line permits overrides
+for drivers that have not opted in.  Such matches taint the kernel
+and the driver's module, if any, with ``TAINT_DRIVER_OVERRIDE`` (``Z``).
+
 The override may be cleared by writing an empty string, which returns
 the device to standard matching rules.  Writing to ``driver_override``
 does not automatically unbind the device from its current driver or
@@ -140,8 +146,8 @@ its own matching, using ``device_match_driver_override()``::
   }
 
 ``device_match_driver_override()`` returns > 0 if the override matches
-the given driver, 0 if the override is set but does not match, or < 0 if
-no override is set at all.
+the given driver and is allowed, 0 if the override is set but does not
+match or is denied, or < 0 if no override is set at all.
 
 Additional helpers are available:
 
-- 
2.56.1

