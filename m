Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808592;
	b=v/yLY+qbazqhLpoZ4Q1SpB7WaL92ggrIsMjBlh2eiahsEh4tQOJaGWZLQWDAygOPLZf+
	 oXujsRsAvbJTMGdKsZVwkrq5PqUrkNUu4+nQehUbIwdorqcZddo0lfUFV2JOEtYsRt1BV
	 WWuhyMrpiRC0DOY8nGzPZaddBKEjGeixp+yJ0EtBr43n6IfgPBoeX/qJPGQrk2AOg+8sV
	 WT/7JEZx/iBiuSor14lD2mCgAFEqvBQwy/ijdYPo5ZUwdFNBdx/z1LzsNgyyBsfm00ltH
	 uyu8k8KjpNo6K8ZUXaL3B8FYR5a1kq+6j9Le4ucq5aoalWhQHu0hrle62TDMVmJVfuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=St5kc+yEDoBpfw8gEFIo1QQQVSsgiHf98sYq/Fqp2fg=;
	b=FkIlyA1s32phZN5oG4A2j8zDATXiD6GmUnBPBRCg+KSk8JFMicWw4Wl1kfOCLRMx/sVz
	 MHrS/u6L1kzFxwHvs1juc6qSs4w5nRDPyY4XMzCiabdPF6qVt+OL4w9U0mI64hq2qlbiu
	 +NkHW4p/U5WWsiVQFUqsMZ+edm/ZmsRTQdyk01gA8Gd1XI0WyH3o+hxRQm2cGy6d9fY+e
	 iowSdiAFHHifuJsx3G+3lfbkCm+TazhQ9UTf+ex3515vZXg0yxT8CLGrrYorVJfIsS4Cv
	 VmcUfpmQBhwu1iB01oaE3KLMbDEGAbJ0KxLbnK2bsgXWkm1kY4kH0XaHhZdCRV81bzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgDkj+Ub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E74606A686;
	Sun, 20 Dec 2026 23:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgDkj+Ub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ACB51F000DA;
	Sun, 20 Dec 2026 23:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808592;
	bh=St5kc+yEDoBpfw8gEFIo1QQQVSsgiHf98sYq/Fqp2fg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HgDkj+UboKaQYa33NYyLIAuMHUEs9LUtj0b2FI9s3oN2PgckBLrGY48a/hRPR6mvj
	 aS53dl8h2jEw5SQL8YJQrW+zJDThjw2tqJwcQMQLJinI7BQd+vh5/aYE7Ry9iliDy3
	 0WSLKjl1V+u1PxGWhkFKVnGqERgr6eySbfdlOak34ej35LJ1V0z3ary7yNXs4ADW3p
	 ht3UQnloC0mAK9sCT1KG6wQXefq0pfIu/f30gDI3cuUo7+NwoX+X5Sg6FkCdLYZ8P6
	 ybbCV9tjbrvJH4HfFGRhrM2jfK+s0FFXjDDF9+letDmRo/gJ0QdOVC32J+ShhT1I+0
	 3dWyxxYPtiyGQ==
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
Subject: [PATCH 01/10] driver core: fix allow_driver_override in the workaround comment
Date: Mon, 21 Dec 2026 00:15:45 +0100
Message-ID: <20261220231616.2142382-2-dakr@kernel.org>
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

allow_driver_override_setup() rejects any argument, including "=1".

	[    0.049435] Unknown kernel command line parameters "allow_driver_override=1", will be passed to user space.

Use the bare parameter in the comment in device_match_driver_override()
to match Documentation/admin-guide/kernel-parameters.txt.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/base/bus.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/base/bus.c b/drivers/base/bus.c
index 9f1732cad2df..39de680f729c 100644
--- a/drivers/base/bus.c
+++ b/drivers/base/bus.c
@@ -639,7 +639,7 @@ int device_match_driver_override(struct device *dev,
 				/*
 				 * If you hit this warning and you need to
 				 * quickly workaround this check, boot with
-				 * allow_driver_override=1 on the kernel
+				 * allow_driver_override on the kernel
 				 * commandline. The right fix is to set the
 				 * driver's .support_driver_override property.
 				 */
-- 
2.56.1

