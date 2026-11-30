Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001837;
	b=DgddYLZzjpX2fytOhgv2ztXpqySv70daw3Po4UcBrGjk2HVvx3PnM6uAEt5qRTRVsh2T
	 E0NEE8BiFX46hT9yid2N4SqkOGPRE2r74PP+FHz+rYix/0pqwq6YBAd979g/JoNpTcWx4
	 s0cU0s/P+XlCxIDxEIFJzphS0jBRmlWAeQH+teFzND5vfKbVb7VyKF00aasxrmimcQqGF
	 QA7TVo5W4xsP2hVqoD7HG8QBYlshHrU8DBsBY/JMLTEn4MGmVPbdDVuHuzxoYiYWTQSRg
	 5SonT2XpN0pFFWRXUQ2IBXznFd4734zyjXhb4AuPYJ3u6DQ1fOsUazr4/Nx4htt1NvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AI7OA3R/b+0ihzuydEAYO/16ywaFcZfLh4xvpwCrpVY=;
	b=K8JIfa++3B1Z3zWl+ljfL0jPO/S3gLGriDyz0JCsvaTgGtZPANiuzsXQBC7wfeeybRi+
	 PAHiNtMhbdy68TAXDJexKPFnPzxzpghktiLImnOYIpZPxN8SJQsLHoaG95zQkCBjSoOkO
	 zvttTbm9DQAhNsO8vNqeeZ9oG1/juIKawgZbgCPTva1m+PLuYiFuVHQkybQ5kPl5GNOQt
	 44UcVcZBsCh6AYm+To/BKgPyRtvgNFZD8X/cuwJJLRK9GFQQmfwkim9erXGEE8ixLW2am
	 9IDJhLHSjMJa4ut9OMlye/lMnZ/tOzkMmzs6cKxJrHw78iBAda4nMWWnh1c+eBdAuew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OSuDPFiS;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6608A606A327
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 01:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6608A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OSuDPFiS
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd66551e02cso9052167a12.2
        for <nvdimm@lists.linux.dev>; Sun, 29 Nov 2026 17:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001837; x=1796606637; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AI7OA3R/b+0ihzuydEAYO/16ywaFcZfLh4xvpwCrpVY=;
        b=OSuDPFiSK6cnvExWUWsE6HC1EWlmmE1HbWytduD+/fmsl8qX3Cb5Lqr7vUSY4jxS/O
         6UdPWXjZFVqQ7hjyEX3nE8tQVogpYhDZTsPJ7ZRbi1NXQ9nEFEEdTdOtyO1hAKG3lp1T
         m5PExDxTZ96c9ntWWL8xmEC/uQjJDxS3JArZw3o7CNGPdNVmSS7+1GGgKmy9iSo7bO1j
         ap5azTAdwHZYPXm1CEbmMfBs9oLfyvwFZ/d+8zMMHVzVfd8Mgj4c9jB7yy4Q3v5zA8X9
         f5DuP4FIbXb7mh6yok11zkGrUBFrbXPn8pSkssS3M6ifYdFUotqMRe2FQSJGwox+IQYt
         +ajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001837; x=1796606637;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AI7OA3R/b+0ihzuydEAYO/16ywaFcZfLh4xvpwCrpVY=;
        b=SguIHHIbUt8F380hv8DHcAFwYBgSJOIMUOoVuImKFhWmMx0ON0HAuYTbGGCenJngNF
         Dkxo4+VmUQIPfHBtnI7IGp/kiBD3hfJS6a1eZ69niApvvW+yJ8vvnXszFo8jIY/AsMUs
         n9hriU782uIALOog9PSpVBexvKEZ0PfSceBr265AbKvf0epOGqlbue483r0b3uvIlkn1
         PLNJOPHN2CWePqqhGj/WlrFCbQNs6ls19zCc3+kB2UzgMHjmBN2jA/5VZMUdusmWimlQ
         xDIeMTmBxHxe1BcDcvI8LoY9yQX2tSo8BW5qs8xw59Y3Z5ytYHyeweyPJP968gYQ1vr8
         AhyQ==
X-Forwarded-Encrypted: i=1; AL+hErEGEtlyQTnmjbSPSacz3q+5NDNnM/wadY2Oau0hykeCZixPiHqmCUsH+M1QVXu7uNp8NzluSlU=@lists.linux.dev
X-Gm-Message-State: APuU4Z/ObiHkH5BYzJUIo8tmCLQbsFYC7kq6eCsKLtOXrMQzzHDwWehm
	BHKSHWmhijvVk55a5B9o6slYVZo4MAW6PDIerz2MRrhsA/vtpHtbTCLzpYsNhjF9vhTp6Os0Lyu
	S/4+TurR154YD8N9X3kU5/Ndw1g==
X-Received: from pjbkb13.prod.google.com ([2002:a17:90a:e7cd:b0:3b4:1351:6103])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3d90:b0:3ab:b39f:41b9 with SMTP id 98e67ed59e1d1-3b41cb42c13mr27929606a91.61.1796001836478;
 Sun, 29 Nov 2026 17:23:56 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:49 +0000
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-1-souravpanda@google.com>
Subject: [RFC PATCH 0/5] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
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
  vfs           vfs_fallocate()                              [patch 3]
       |
       v
  device-dax    dax_fallocate()                              [patch 4]
       |          1. block page faults on the device
       |          2. zap the align-sized mappings covering the range
       |          3. -EBUSY if any page is still referenced
       v
  libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
       |
       v
  virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 2]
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

Patch 1 fixes an existing bug in the mmap() offset check.  Patch 2 adds
the virtio-pmem request and a ->discard() hook on the nd_region, patch 3
lets a character device implement ->fallocate(), patch 4 is the
device-dax side and patch 5 a selftest.

Things I would like opinions on:

 - The virtio side needs a spec change, which I will send separately.
   The request guarantees zeroes on the next read, which virtio-blk
   DISCARD does not, so "discard" may be the wrong name for it.

 - virtio-mem solves a related problem, but it resizes kernel-managed
   RAM at the host's request.  Here the application owns the region and
   decides which ranges to release, without hot(un)plug and without
   giving up the 1G mappings.

 - On devices that can discard, page faults take a per-device percpu
   rwsem for read.  Patch 4 has the numbers behind that choice.

 - Nothing wipes a device when its last user exits.  A supervisor that
   hands a device to a new user is expected to punch out the whole range
   first.

Sourav Panda (5):
  dax/device: validate mmap offset alignment against dev_dax->align
  virtio_pmem: add VIRTIO_PMEM_F_DISCARD and region discard hook
  vfs: allow fallocate() on character devices implementing ->fallocate()
  dax/device: add fallocate() discard support
  selftests/dax: add devdax_discard tests

 Documentation/ABI/testing/sysfs-bus-dax      |  11 +
 drivers/dax/bus.c                            |  40 +++
 drivers/dax/bus.h                            |   5 +
 drivers/dax/dax-private.h                    |  39 +++
 drivers/dax/device.c                         | 211 +++++++++++++++-
 drivers/dax/pmem.c                           |  16 ++
 drivers/nvdimm/nd.h                          |   3 +
 drivers/nvdimm/nd_virtio.c                   | 170 +++++++++++--
 drivers/nvdimm/region_devs.c                 |  61 +++++
 drivers/nvdimm/virtio_pmem.c                 |  44 ++++
 drivers/nvdimm/virtio_pmem.h                 |  10 +-
 fs/open.c                                    |   8 +-
 include/linux/libnvdimm.h                    |  20 ++
 include/uapi/linux/virtio_pmem.h             |  49 +++-
 tools/testing/selftests/dax/.gitignore       |   2 +
 tools/testing/selftests/dax/Makefile         |   3 +-
 tools/testing/selftests/dax/devdax_discard.c | 250 +++++++++++++++++++
 17 files changed, 905 insertions(+), 37 deletions(-)
 create mode 100644 tools/testing/selftests/dax/.gitignore
 create mode 100644 tools/testing/selftests/dax/devdax_discard.c


base-commit: ebb7a8dc1e74c705daffe11c2faf38ec2628f838
-- 
2.56.1.839.g22a8290db9-goog

