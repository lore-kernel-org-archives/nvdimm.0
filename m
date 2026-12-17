Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524407;
	b=kzE800Ep7B4pENwQiDsn5uaR5MKuZgc9dFQjV48sb9ExTNZpvfwYyww/4Z5u5CKNrcUr
	 0eqLdmxnc9162undTxReEDVFNbsync+zdqnx2+Hbix6K+q/TDpHCOM85C/+HVIaVQU/iI
	 xOEvnLEPfaLTp7i2vLBAbRCoUt0/YwnU4FyyN3qKbZuB+kIwbML8Mb4hmPwV+PFrhhCQM
	 vC90XMNgGAnHzJ1YgJafuFrXA1nX/ONe4Cn7Dshr2ULA4EIoy6u9XE76YnmhfYCOCQud6
	 R9pmbixiuKGxQQPsdc7dtJLKVw8gYxTVcErWn3xQIqi/Jcu9Vw0D5lqlCNlOfHn7Oxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524407;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=WkIRvXmcx/q9Y27kYz5HqkRImpWWv6sWNxCc9bBOjSE=;
	b=aWITCmI2LZ+A7tnm/4G8ir8Onalux/zV7igFBcfdfkzQq9Qi2Nh1OoN1uH+Dxa6p74N7
	 Uk4S4q0SY5GaZlZoJ9nZ1xtOqDyYE+30raBskplQi9gzeXEyeU7Oi5P+gmx8sxS9w1+dX
	 2v255au7KKpQzebeOx1WZesg412SsGnEJSErNfUTPWos4BpSXSy377olKci48cFN63uqa
	 yA/02+yE/pmy4YF/H/EUPQRqqRvpoczEKBI9j0152UB7lK3pwOQbv4dukuR6lxaK7RXqn
	 yigMDYDQcDj9FqQdi/59MI5cwaPEuOjlhS16g4zULSUmLR2F2dEW++SWkiKZ5keGjvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.co.uk;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=AFFOsBr2;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7AD606A323;
	Thu, 17 Dec 2026 16:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7AD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=AFFOsBr2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.co.uk; i=@amazon.co.uk; q=dns/txt;
  s=amazoncorp2; t=1797524406; x=1829060406;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=WkIRvXmcx/q9Y27kYz5HqkRImpWWv6sWNxCc9bBOjSE=;
  b=AFFOsBr2sQAtI/yChBjEIQfzvsD1LcpXvpg/CesXYxjCUKEksiR6VB87
   ogKNh0Ip1sg++xOwJzp5D/cbzMQrMUXssnnXgSFBp8JLbnl33ZqlhKAgQ
   UwhBvBK3qFxQGtmlv9e6B4ejZbjcRyJ/USv+BmO2nWrLMXOy8A2o+xN/9
   3VDK0DgkazUZLpoEKSJW5FudO6y2mB9dpPnCXL8wy7DDHaqyA0WRlr12Z
   /RqDBIztSD/XrmblPHX+fqPjoovFLzjMY0StBupJl5EGjbnPEo2ERmRnC
   bIUEwK3yT2+bDtR2S2ECFNoPC6YrJONZSWYZX6tCHze9w5Jibz+otQGx2
   A==;
X-CSE-ConnectionGUID: /f97mTaAQe++1xjHxgmyZw==
X-CSE-MsgGUID: HIxbR4qgSH2ShIn6IpLFNg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37275558"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:20:03 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:25558]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 9fd3e35c-9602-49ef-a32b-6a3f003edc72; Thu, 17 Dec 2026 16:20:03 +0000 (UTC)
X-Farcaster-Flow-ID: 9fd3e35c-9602-49ef-a32b-6a3f003edc72
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:20:02 +0000
Received: from ip-10-13-227-24.amazon.com (10.13.227.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:19:59 +0000
From: Jasper Wise <jaspwise@amazon.co.uk>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>
CC: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>, "Alexander
 Graf" <graf@amazon.com>, <nh-open-source@amazon.com>, Stefan Hajnoczi
	<stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, Parav Pandit
	<parav@nvidia.com>, Halil Pasic <pasic@linux.ibm.com>,
	<linux-kernel@vger.kernel.org>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, Dmitry Osipenko
	<dmitry.osipenko@collabora.com>, Gurchetan Singh
	<gurchetansingh@chromium.org>, Chia-I Wu <olvaffe@gmail.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter
	<simona@ffwll.ch>, <dri-devel@lists.freedesktop.org>, Jens Axboe
	<axboe@kernel.dk>, <linux-block@vger.kernel.org>, Pankaj Gupta
	<pankaj.gupta.linux@gmail.com>, <nvdimm@lists.linux.dev>, Rusty Russell
	<rusty@rustcorp.com.au>
Subject: [PATCH v3 00/14] virtio: support devices that own their virtqueue memory
Date: Thu, 17 Dec 2026 16:19:10 +0000
Message-ID: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Virtio drivers use guest memory to back virtqueues and their buffers.
That means a VMM needs to be able to map guest memory. That is ok in the
normal virt case. It gets icky with confidential computing (where we use
swiotlb as workaround) and it defeats the purpose of isolated vhost-user
backing devices, because they end up with full RAM access to the guest.

So instead, this series proposes an extension to virtio which allows it
to give each virtio device its own dedicated memory region to communicate
with the host, called DMB (Device Memory Buffer). A trusted hypervisor
can force DMB to be present, which then enables safer, more isolated and
resilient communication between guest and host.

With DMB, the device provides a shared memory region that both parties
agree is the full memory map both have access to. All memory offsets
that previously would have been into guest RAM, are then offsets into
this shared memory buffer region. One nice property of this is that it
is a generic mechanism in the virtio transport layer, so higher level
drivers work unmodified.

The one exception is virtio-gpu, which attaches guest pages to a resource
as its backing. v6 of the specification requires that memory to lie in
the region, so patch 11 has the driver decline the feature.

Swiotlb could be used instead to create individual pools. But that
approach has multiple downsides:

1. Swiotlb is an OS primitive which is not available in all Operating
Systems. DMB however lives in the virtio transport layer, which means we
can add support for it in any OS independent of generic layers. This
helps with Windows support.

2. We munge DMA space together. DMB provides a separate DMA space per
virtio device. This means we can for example implement a device in
vhost-user and give the implementing process only visibility to the DMB
region, not all of guest memory. That reduces the exposure the
vhost-user provider has, improving security.

3. Devices can opt-in. A hypervisor can choose to use standard virtio
semantics for self-implemented devices (e.g. NSM), while requiring DMB
for devices implemented by less trustworthy providers. The
non-trustworthy devices do not get any visibility into the trustworthy
ones, even with DMB in place for both.

Another option is virtio-iommu. To restrict DMA visibility, virtio-iommu
allows the guest to open specific windows into guest memory to the
device, but it comes with its own bag of problems, such as dynamic
allocations and complicated device <-> iommu connections that need to be
represented reliably.

== Limitations ==

  - Only PCI is wired up.
  - Feature bit 44 and the two registers at offsets 0x40 and 0x42 of the
    PCI common configuration are provisional: the OASIS technical
    committee has the specification and has allocated none of them.

  https://lore.kernel.org/virtio-comment/20261109143451.60558-1-jaspwise@amazon.co.uk/

== Testing ==

This was run against devices that offer DMB and not
VIRTIO_F_ACCESS_PLATFORM, with a 16 MiB region on each device. A kernel
without patch 12 finds the region and then hangs with nothing in the log;
with it, 1536 MiB of O_DIRECT block reads and 160 MiB of TCP traffic
between two virtio-net devices go through the regions with no allocation
failure.

With patch 11 reverted, virtio-gpu accepts the feature on such a device
and the device then fails every resource command; with it, the driver
declines the feature.

Patches 1 to 5 do not need the rest of the series. Patch 1 makes
virtio-pci report the capability length it actually mapped, and patches 2
to 5 remove an API no driver calls and a stale worked example in a vdpa
comment. Patch 1 and patch 5 carry Fixes:; patch 5's are older than this
series, a failed mapping arriving from a packed ring as -EIO, which fails
an I/O that on a split ring is only back-pressure.

This series was written with an AI coding assistant, which drafted the
code, the changelogs and this cover letter. All of it was reviewed and
reworked, and every commit carries an Assisted-by: trailer.

Jasper

v2: https://lore.kernel.org/all/20260818211425.91009-1-graf@amazon.com/
v1: https://lore.kernel.org/all/20260809182010.32931-1-graf@amazon.com/

v2 -> v3:

  - Add Acked-by on patches 2 to 5 (Eugenio)
  - Drop the Fixes: from the vdpa comment patch (Eugenio)
  - Report the capability length actually mapped (Sashiko)
  - Decline VIRTIO_F_DMB in virtio-gpu
  - Update comments and messages to v6 of the specification
  - Retitle the DMA quirk patch, v6 making the two features independent
  - Reset the high-water mark to zero, as swiotlb does (Sashiko)
  - Skip removing dmb/ once the device's debugfs directory is gone

v1 -> v2:

  - Remove the unused map sync API (Michael)
  - Drop the sync operations from virtio_map_ops (Michael)
  - Drop the stale mask expansion instead of correcting it (Michael)
  - Treat VIRTIO_F_DMB as implying VIRTIO_F_ACCESS_PLATFORM
  - Read the region's memory type and accept only a coherent one
  - Rewrite the region allocator over gen_pool
  - Return -ENOMEM instead of -EIO from a failed packed ring mapping
  - Drop the patch validating premapped addresses through the map
  - Drop the patch reporting a bounded pool's exhaustion as -ENOSPC
  - Drop the range withheld for a virtqueue's first descriptor chain
  - Drop the .rst and describe the region in the headers instead

Alexander Graf (12):
  virtio_ring: remove the unused map sync API
  virtio: drop the sync operations from virtio_map_ops
  vdpa: drop the VIRTIO_DEVICE_F_MASK example value
  virtio_ring: return -ENOMEM when a packed ring mapping fails
  virtio: add the VIRTIO_F_DMB feature bit
  virtio_pci: read the device memory buffer registers
  virtio_pci: create virtqueues with the device's mapping token
  virtio: add a device memory buffer region allocator
  virtio: locate the device memory buffer after feature negotiation
  virtio: do not apply the DMA quirk to a VIRTIO_F_DMB device
  virtio_pci: support VIRTIO_F_DMB
  virtio: expose device memory buffer occupancy over debugfs

Jasper Wise (2):
  virtio_pci: report the length actually mapped for a capability
  drm/virtio: decline VIRTIO_F_DMB

 drivers/gpu/drm/virtio/virtgpu_drv.c   |  15 +
 drivers/vdpa/vdpa.c                    |   7 +-
 drivers/vdpa/vdpa_user/iova_domain.c   |  20 -
 drivers/vdpa/vdpa_user/iova_domain.h   |   8 -
 drivers/vdpa/vdpa_user/vduse_dev.c     |  40 -
 drivers/virtio/Kconfig                 |  17 +
 drivers/virtio/Makefile                |   3 +-
 drivers/virtio/virtio.c                |  25 +-
 drivers/virtio/virtio_debug.c          |   1 +
 drivers/virtio/virtio_dmb.c            | 965 +++++++++++++++++++++++++
 drivers/virtio/virtio_dmb.h            |  28 +
 drivers/virtio/virtio_pci_modern.c     |  76 +-
 drivers/virtio/virtio_pci_modern_dev.c |  59 +-
 drivers/virtio/virtio_ring.c           |  93 +--
 include/linux/virtio.h                 |  11 +-
 include/linux/virtio_config.h          |  41 +-
 include/linux/virtio_pci_modern.h      |   2 +
 include/uapi/linux/virtio_config.h     |  27 +-
 include/uapi/linux/virtio_pci.h        |  20 +
 tools/virtio/linux/dma-mapping.h       |   7 -
 20 files changed, 1253 insertions(+), 212 deletions(-)
 create mode 100644 drivers/virtio/virtio_dmb.c
 create mode 100644 drivers/virtio/virtio_dmb.h


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.50.1

