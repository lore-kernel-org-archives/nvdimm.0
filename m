Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808628;
	b=4SfhSPk7/zM4On1hXwlgh3Z12ehZI8+VqZh8pH24QX816fQgpk6cP+ZSdg7Mv7eS6pWj
	 zYZY3ShoRlRgbKtVWm2VFUANXQ3t8eHAd8KpHGfVF+/o8CvQvYlkdV9GclzBp7WYN9yMf
	 h/pVXhwbAP5C0ndBCNilcojlde5kVHdLYTPTx6uT7fezF/jkdSqOqIszKWMnxARuDiMUE
	 gqKBK9fuwjcJFK+28Mtuc2XLnlg59Tpz/Mv9DbzNkytirmZOFR0vG3peo6EnjarKG5RMZ
	 t34MiBdjU2YtEq+9xz8osZvJe/X09+M5C1Im5MsK9YIxtVa9EMaGQWVQL+Q4DIis44Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zknUmw1lf4YoXko5/xrP+/k5m14XmhbL4pdRkF+OA+g=;
	b=dT+QuTDqkWVXlkrXU3qcLq2wJ+RAvy5V0auq9kzTvmXp0Ky4P1Gos0zDrdUfREbq3XZ5
	 6o70tIPKjHV5g2v92MOz/dGSZ7RzmM4DuOV11hXdGdzsaPlYWPMYNt5YjtrJeVd2waqf/
	 8+kDO07kLyc0qpDkfXUaSf1Su2m9Vmw07PGxuq63TXh8nC93IlXx3qljP+fqKls+Np7gQ
	 H+P3BFvmIvGGL1nZeknTPGu+U2fj2+jyZGVMzeaveDvUGcsNvUXZH89m2FQu70EhKfXeI
	 EdO4vcKwSRG7ZMRJmg08aXiJbsgG+xBNPfKZmfoB2GHvFZ31YVjdn3CNWEza4hoFNcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFcigPTs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F36606A33B;
	Sun, 20 Dec 2026 23:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFcigPTs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8019B1F000D9;
	Sun, 20 Dec 2026 23:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808628;
	bh=zknUmw1lf4YoXko5/xrP+/k5m14XmhbL4pdRkF+OA+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GFcigPTs1rTc0oeqqaGPC1jud7oiVsHFub3LeSxLlOXduCihvJSxiV6FFhvMO2432
	 G6wtspDrbr6koKkqc79vcGcBYrN7mFvDsuqUK9/oVASWAw1tPGZz0VPy3mmUHWlniH
	 z64xg37Vx+3LqR0mRTkZnC744Rny1yxuGqdE8PcylflzqCl7s31V/sYP81DfAux2IN
	 o8tTC6YXjl6TyhJxiAA/vyfwffg7kuiTo/BDGZiVPpkkYbYXXMV/OIC3thEwTx5A4B
	 /TRD7Ll/FCJ5l2+8M3DMyikYwL5C5nOpIbamNlIQNw04xfazEk13ccUD9qQqgZWrFJ
	 1TKHJOOQAHdcw==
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
Subject: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:50 +0100
Message-ID: <20261220231616.2142382-7-dakr@kernel.org>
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

Commit 539fec78edb4 ("vdpa: add driver_override support") added
driver_override so userspace can choose which vDPA driver binds to a
device. Without an override, vdpa_dev_match() matches all vDPA drivers
and the first one to probe successfully binds.

Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
rejects matches via driver_override for both drivers by default.

Set .support_driver_override for both drivers to restore explicit driver
selection.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/vhost/vdpa.c         | 1 +
 drivers/virtio/virtio_vdpa.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index c912ac40ca37..44efe17b297e 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
 static struct vdpa_driver vhost_vdpa_driver = {
 	.driver = {
 		.name	= "vhost_vdpa",
+		.support_driver_override = true,
 	},
 	.probe	= vhost_vdpa_probe,
 	.remove	= vhost_vdpa_remove,
diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
index f9559b6b2e0b..47b745ff2a49 100644
--- a/drivers/virtio/virtio_vdpa.c
+++ b/drivers/virtio/virtio_vdpa.c
@@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
 static struct vdpa_driver virtio_vdpa_driver = {
 	.driver = {
 		.name	= "virtio_vdpa",
+		.support_driver_override = true,
 	},
 	.probe	= virtio_vdpa_probe,
 	.remove = virtio_vdpa_remove,
-- 
2.56.1

