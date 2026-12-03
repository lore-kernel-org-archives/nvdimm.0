Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274474;
	b=hBtdtLKmnnJkHdZFe/CPAKaIz4zMFclQfTAaeDfW93Jv+ZTgzHEunyrwdsUEIbZYn/bE
	 O+t8D1z5hAwyiXg3aTa4OMtcflZpCRyrNBIhQNLuHI4GM8EB/egcYPX5EQA9FjYYurpkC
	 EN6uVWoHTUuPk3Ql6dJ9SrSdNq4MCrt5PoJuuomp9G2MD4DHtT7wyA2EoRcf0u76ZIJzp
	 e5LY+S29Qweu4Fv0TsBQD8E6pSwzhJWTIs5b4tXpWuFF8CpnAvWZC9NyRmnwKyA5hIAeS
	 /9nJu/3eqrMqE+KsYy+QQJBFyjZrCYysbnx6P9C9ycmg/nP2MDMBse9WWv5JvYxsRgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5vQt1ISS3ZKzlf9OLYONVsKOVBR3McT4QT/i3zTiq44=;
	b=3LNPsCbkLJjOb5eRyv9zxkl8YoaqsciT+3Awri7QcjfHRmc1EZ28c8oVANO9txPyzE93
	 /stV3ybnVOgCdgJiGZkmbRAnYqCzMgUKnXXDPVeAhpxO2FNteqcAefFCg8C2h8gTbOza/
	 vAYrfd7JObp5rZKdPO4WnWGAdC8AwccYjLuiXIVDgHGiXaPH4vgQtwoLHAfJbeRw83TL3
	 jycI2Asm4bAmnjs0vncKikesLXfR9DuZb+ltBg/KSJe6Gg7kf3ngnRUC2To/49XVHwDMT
	 NNjUwMdi/neCIiFvJ7vxL9TQC0AE/itnoFGAqjW/vXUi7+u+iVakl/dr3xF+YfeTSgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j938mh2/";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61838606A322
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 05:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61838606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j938mh2/
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-85a5455bd3cso7548647a34.3
        for <nvdimm@lists.linux.dev>; Wed, 02 Dec 2026 21:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796274473; x=1796879273; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5vQt1ISS3ZKzlf9OLYONVsKOVBR3McT4QT/i3zTiq44=;
        b=j938mh2/T4+ZM2/jWdiwwfW94pfFnja2U4r2Xw7VZIeBX3jANETTzoHWjscMcyfX+1
         vwZXiv9mSSWz2IRfhK5SKNhnoCz1jQqHymhB5bOhBFa6yAh/zgICcD4d6q8UPZVD6BWu
         gaFelydLOA3UBndsXaKXRq3ccbpteux9AZ1skLviP0i4+nKofijPN4JvlSMQ4zZcvqGW
         N+7Rk1KQQxgVB7cbPtGjds6ypnn0sSwfRijjKn2JkIwmi9AyyIDLlOtiovjIZDyfAVPk
         fhtMXu3Z1WAyynfyZ8dR0ErkYvqtB22dn1d9CSnWCmJ5MGQB7rG2mRK6PM7BwiwSFGnn
         4FCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274473; x=1796879273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5vQt1ISS3ZKzlf9OLYONVsKOVBR3McT4QT/i3zTiq44=;
        b=j1hggboZ8GRv8/e0nTl0qd9laoOMih+Je1/DLxpQlpoEKFYatVu0BtjK4p2sqIb7Tg
         RKzEmmm4h7x8qqrZzljVhDgqXDCbhJIUmd2PtUxnWC0GS8c7gtiHy8US4d4tj3JwXHBR
         co2KtJr38CsA2B966ONlRTcKP0YOVDv1UQ2x9Hkzig521Gp218Fr+7rnsX++LcKLX/IY
         csGtKvIoOgLyQYejQXvlF/2wIrOev9auOxatD/YRrMoUFphKWyfDxWdEBO53792Dyj5z
         dEpTakUd8ZiS8dFVir5XZP0UWWyXGoCXZ0WafdhZ4NnOeFW29EwK/WgO42TUMbnQTZqG
         GoHw==
X-Forwarded-Encrypted: i=1; AL+hErE+AcVXZxPY8fO3/VsTAcQsZXO6xFhUMjDHnCG9LqBXQK1B7vcPi1fWIrexSBWUJgX/bkJsq1Y=@lists.linux.dev
X-Gm-Message-State: APuU4Z/9hoIhvEtSrAUImzcJPG6rFexll+AAs9SLZ7pcMKUw2n3t9Xdj
	pOUMdzl4k+h9Rjb718Q4qMlTy6+v9YSV9MsQroydn9FM0CS3uUh6aXnl
X-Gm-Gg: AZFdTZeJw3Jh6v4YpgnMzAcdA4jVs3EfrzxFDkDBa3taLMC6SzlyazwYiUNkhvlSP32
	9zElYNueU8IabWgXs7KbSDUDKmYq11DN5j9oUOZOSsH8aLLwKfbgSWgB33rWelWmwX6RulBkNjD
	npJP+UanfLOz0mxnz100WsIxCvZhkXtzYOFXgk7p7lTyks1A0t1rnY2BST5gix5swoA6Ux5kU59
	Qg8ClovJ8e66ppJ7ZtdgvD+qKM2pu+pPDMM6DznAkXk/v+NAvpggaCbK/wBulyLAC2vwKxNTB6Y
	MeL4egFXS+cApriu7yzTTQEbuhQ0AagYzeknI3b3hYZ366vjHdifHnJw2/bTug3noYZPNCPqkmo
	TGBNKjgbZSA+9mjA98RaZAGi7+9GJBl321IywddDwb9RkAmmuDhIO0y8yrUN4u3YrJPpMnGHLI8
	jRG1z/cliSk5MpHFoLS78fbfSX7SQYYqEne4weP1Z8yA9RQCdIy6/S+iDCQRsHdarKBln159vFe
	mPjYHyStR+iow5mYUJjLVMxvk63vF4VTDEGZ7cH9taG0r7scnpFJ2gf5cw6nnefbpIRvcw+HfCo
	6ujmfi4d4zUqV0Xb4huyopW38iFtZZGlIJBAAcEMTECbkoCus6OUd7qS4Gne8uocRFjBSuox8K2
	Tz1q3WwWjSCWF5Dkr4QC/j2sLtPPZJEQPUOj67CQEqmPGGlqHjZxSoQNlf40yIWqJ8A8=
X-Received: by 2002:a05:6830:a8b:b0:862:a391:3257 with SMTP id 46e09a7af769-86315a2d8c7mr39519301a34.28.1796274473302;
        Wed, 02 Dec 2026 21:07:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863607d0f48sm20847348a34.7.2026.12.02.21.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:07:51 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	nvdimm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails
Date: Thu,  3 Dec 2026 05:07:44 +0000
Message-ID: <20261203050747.1683432-2-oss.patchbox@gmail.com>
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

init_vq() enables the request queue on the device. If
nvdimm_bus_register() then fails, probe deletes the queue without
resetting the device, so the queue stays enabled and the next probe of
the device fails in setup_vq() with -ENOENT. Reset the device before
deleting the queue, as the later error path and remove() do.

Fixes: 6e84200c0a29 ("virtio-pmem: Add virtio pmem driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to write and run the test below.

Tested on d06ce6f1eb5e in a QEMU/KVM guest with a virtio-pmem-pci device
and KASAN. A test-only module parameter made nvdimm_bus_register() fail
in the first probe; after clearing it, binding the driver again gave
(3 of 3 runs each):

  without this patch:
    virtio_pmem virtio0: failed to initialize virtio pmem vq's
    virtio_pmem virtio0: probe with driver virtio_pmem failed with error -2
  with this patch:
    the bind succeeds and nd_pmem namespace0.0 is created

No KASAN reports in any run.

 drivers/nvdimm/virtio_pmem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.c
index 3e06ff34c4af..e2b7fe50d181 100644
--- a/drivers/nvdimm/virtio_pmem.c
+++ b/drivers/nvdimm/virtio_pmem.c
@@ -117,6 +117,7 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	if (!vpmem->nvdimm_bus) {
 		dev_err(&vdev->dev, "failed to register device with nvdimm_bus\n");
 		err = -ENXIO;
+		virtio_reset_device(vdev);
 		goto out_vq;
 	}
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

