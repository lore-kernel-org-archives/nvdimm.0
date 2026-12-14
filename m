Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217492;
	b=Xpsr4c0Ddc5EZf5oka5K5jt37TrLQ6xamNHzf6fis5FSolvaBCrc49V6hNMlP0Dn6rgT
	 cDGXmAc1uJ+LqIzj/FZAUaDszVU9BVA/YF+eVKCi9elCI5m+MK4UZ1Y+g96fOxcVRARIC
	 zIJ4fSjc2xHLVdHsYqwjiQrqhMPtvF76GwAp2OvzNTCmdfBsg8xrrcQW/o/T5a0ctigGw
	 3pZbAt8P4nGtb+ksT2sFAP4dUoVLv6U+TFnoY11Hb0VQ53TCzwGmfQab+nOTNizUBnutX
	 V497ICxcIKPoPMcdM5vs4E8BbuAk/Ssg90arcQLKX3dLhdGWo4LzO5KXMq/OIRmx7Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XR87ZLjiiG4F93InmqoMWbdd2K8jDlV7Hz9riHTCHWA=;
	b=Ov94BI6D+Ofy1Xo+SGbnMvVcLedna5nnVC8o4oO4Z+bvhnDvqhGT055vOtaKqe4Q1qHv
	 +nWV3k+ijh6KHFCwSdddrpGmqmfZL7/wsrGsZH67gBIyDgQNrufjNhuIiJqntjfNpRRkr
	 TZDDmbaLZgvTRtH8EWcbxHyf02PpwW4FRoEYn7B5pyJEkwAKwgsSy8Wey7b5HI0pzOe+f
	 DbWFuzOV1A7nEZDXCXwoDE/Xww5dwdCBPQccfu0744T5fvRShiLjNmx+OwVMtjFGdk+Ip
	 5gzLBIOlORtGc0cJPnrKjiZZS7KB+TcUqmw9JBnZWyR6SuBte89xkimJs5QIO+duZww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TsDLIt9t;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB0D606A32D
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 03:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB0D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TsDLIt9t
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862ad1e3959so2123908a34.2
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 19:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217491; x=1797822291; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XR87ZLjiiG4F93InmqoMWbdd2K8jDlV7Hz9riHTCHWA=;
        b=TsDLIt9thbV0JxyFhOCVr1H92MrngFnSm/BKHk1I8MTdPo5Bi1f1CKbX52KVvPbn9d
         Y/TZVZFPTcIvttNXbLReeYr3ya1ueP57L0nG/oME+7ymq+htUqYhXwqc8QJawbywl2lf
         m0IXMmBaSHiRxbtIkJZ5ykT2/LpG9Y1uGPXX5tPPwRn1u1AlnPFo9sjCo5N1npmrzOGv
         P7iWEcE3IvNUD0LBdCkLx/TREzTgMVl9PpPhrPBeTEVI+qsNQ5F35Q81mLdfhBPmyHhy
         B68u66IP9O9+YjrGxvuXFzJzxM3t/S8mEO9FRwiZU86fN1WluLQAh2DBCmYDBqSGFugX
         RaPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217491; x=1797822291;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XR87ZLjiiG4F93InmqoMWbdd2K8jDlV7Hz9riHTCHWA=;
        b=izmLw7v60lNfmG7k+/VLlf2eE7GFrXCEAvo79jBo2d4KLSXpB2456sxBOTfl/mDilO
         MHx3NZWb9onrHe+55qaf6s2SdDevgerq1zmN/227r/8PoB1kUFtQHTjjMLR/SLqHomlW
         LqKyDUELxBsk4tljzLPYVm8T5lUb6OFukZnMidrhuZWez0a5ScC0MFPV4Qh7YURR1ERu
         lAYA2UF8H5TuaS/p0tIMdtSGcSbG5TouD1EqWs9Ov49hGjH1gs2/UhiqQcsW1EO1agna
         yVVAuHZgpozLpbjnYxicGzdGULFRk750d2r7EoCXYiAgb6j+wEYtWTBIVb4SYy4b02vP
         yR2Q==
X-Forwarded-Encrypted: i=1; AL+hErFMGrmMfsYsbXyeUOOGmzglVwgQvb7dKZvVvjg9a8UHgX/rm8W7LaPqEA4xLk+97Sm+CEEZgSw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+KxV7/CcJyyHE3ancpToVTiUbwwmo3FAq6HEytNU102xOKD7I6
	XDZd33spWPbabMHInsi8dZhjQ24jX5w+zUkDXinBUMxKSwZs7fLy17LoYFDWXw55vxb7qpMwLgF
	Disb29LWNLa8v9FJ9CXPwFfCAVA==
X-Received: from japo26.prod.google.com ([2002:a02:cc3a:0:b0:624:4683:b9])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:821:b0:71b:7f8a:be6a with SMTP id 006d021491bc7-71c5fbc1f13mr6104488eaf.19.1797217490373;
 Sun, 13 Dec 2026 19:04:50 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:41 +0000
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-1-souravpanda@google.com>
Subject: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard via
 fallocate() / MADV_REMOVE
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Device-dax on top of virtio-pmem is a cheap way to give an application
in a guest a large heap.  With 1G alignment the guest spends about 4K
of struct page per GiB instead of 16M, the mappings are PUD entries, and
the guest physical layout never changes.  What it cannot do is give
memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
application has touched a page the host backs it until the device goes
away.

This series lets userspace punch holes in a device-dax instance, with
fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
madvise(MADV_REMOVE), and passes them to the host through a new
virtio-pmem discard request.  The host frees the backing, for example by
punching a hole in the backing file, and the range reads back as zeroes.

  Guest
  userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
       |
       v
  vfs           vfs_fallocate()                              [patch 5]
       |
       v
  device-dax    dax_fallocate()                              [patch 6]
       |          1. block page faults on the device
       |          2. zap the align-sized mappings covering the range
       |          3. -EBUSY if any page is still referenced
       v
  libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
       |
       v
  virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
  =====|==============================================================
       v
  Host VMM      punch a hole in the backing file

The granularity of a discard is whatever the host can free, 2M for a
hugetlbfs-backed region say, and has nothing to do with the size of the
guest mappings.  Device-dax only has mappings of dev_dax->align, so a
discard zaps the entries that cover it and lets them fault back in at
full size.  Guest mappings are never split:

  guest mapping   |<------------------ 1 GiB ----------------->|
  host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
                                        ^^
                    released to the host; zero-filled on next touch

Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
to 4 add a ->discard() hook to the nd_region and the virtio-pmem request
behind it, patch 5 lets a character device implement ->fallocate(),
patch 6 is the device-dax side and patch 7 a selftest.

Changes since the RFC:

 - Patch 5: let every character device through instead of only those
   that implement ->fallocate().  One without it now gets -EOPNOTSUPP
   instead of -ENODEV.  (Jan Kara)

 - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
   overwrites device data, so it now skips unless DAXDEV names the
   device.  (Sashiko)

 - Patches 2 to 4 were one patch.  It is now split into the nd_region
   hook, a refactor of the request path and the new feature.  The
   ranges are checked in one place, nvdimm_discard(), which also
   refuses a read-only region.

 - Patch 6: reject misaligned requests before taking the per-device
   lock for write, clear the device_dax binding flag before waiting
   for readers on unbind, and fail a request that the ranges of the
   device do not cover contiguously.

 - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
   device that is too small.

 - Rebased on current mainline.

RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpanda@google.com/

Sourav Panda (7):
  dax/device: validate mmap offset alignment against dev_dax->align
  libnvdimm: add a discard operation to nd_region
  virtio_pmem: factor request submission out of virtio_pmem_flush()
  virtio_pmem: add VIRTIO_PMEM_F_DISCARD
  vfs: allow fallocate() on character devices
  dax/device: add fallocate() discard support
  selftests/dax: add devdax_discard tests

 Documentation/ABI/testing/sysfs-bus-dax      |  10 +
 drivers/dax/bus.c                            |  42 +++
 drivers/dax/bus.h                            |   5 +
 drivers/dax/dax-private.h                    |  17 ++
 drivers/dax/device.c                         | 195 +++++++++++++-
 drivers/dax/pmem.c                           |  15 ++
 drivers/nvdimm/nd.h                          |   3 +
 drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
 drivers/nvdimm/region_devs.c                 |  45 ++++
 drivers/nvdimm/virtio_pmem.c                 |  31 +++
 drivers/nvdimm/virtio_pmem.h                 |   7 +-
 fs/open.c                                    |   3 +-
 include/linux/libnvdimm.h                    |  19 ++
 include/uapi/linux/virtio_pmem.h             |  49 +++-
 tools/testing/selftests/dax/.gitignore       |   2 +
 tools/testing/selftests/dax/Makefile         |   3 +-
 tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
 17 files changed, 818 insertions(+), 40 deletions(-)
 create mode 100644 tools/testing/selftests/dax/.gitignore
 create mode 100644 tools/testing/selftests/dax/devdax_discard.c


base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

