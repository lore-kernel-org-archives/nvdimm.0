Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278061;
	b=kDvWY4xTe3paTHi+/TLLTh5cgo9eJB144/i9v7/J7owfFmK6HX2EvpmVFZpzVZsY07mP
	 d8FKf4cvUC92zqmlohgHRMCQBHa2kfRLxqnAnn8KiWAH27lAVMbZM13NAWVsr0Mrh9vcf
	 3ihkEkZOA33/uLhhQ7Och96eJRwibeliySu6TQ/UT4qL/vr4NrFBv7pJEXT5oPzZEbekt
	 3k+QON9duhJ6vPJw8LIqZsCJMGOB36vF0HjrpOvSeWlejyucb/hUCfqTyqeX+eLfN1ynX
	 p5QB0pJf/Sfzoxrpfcz/U1p8D9Gmyo9H8lphXKCfFmyyzckAtNbvPE2W7LtC9HZa6IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
	b=iRIG2Y5PEGGQE6gulb2mkft9S8wesbJtUSQ4hNSP6DVVGdX5ZIOe5d0SXiwgmv4IQpMW
	 zLSZSmz2jWhDf/kFUuLg8Loz9baLb/km3i9/gj5vEPBRA7wmzoqoZC6B6zNMD2jK+h9+2
	 TQt/UF12UNyva7fvju/q3T22fJ1EvwZa0D3LTKniAFm/tC6Y7DnU73bR5E8FfqdqxdKpC
	 5zr/OILxVnsjhCa6YvijLJcBdFPCQ2tsbOcQeoozjN4Aog23uFptX5JJ0uq6ErApUBdvq
	 Ym+iCZyQM/AqQJ4vfrBa69CFxLIwJLmJ2SzE+2pZtK91dMki/2RkcR64TYt8ZVCZgNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvHcQkkV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B1A606A326
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 19:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B1A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvHcQkkV
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4d113bb814eso387567fac.0
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 11:54:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278060; cv=none;
        d=google.com; s=arc-20260327;
        b=et5bmMCG39fP0/616q/KVZZ69cfkARI5iPJT4GOFLv7gNhBvLboqslTxEvZzl3bpdY
         BpYck4sduI/bE0DN2PaTMOVv6E15tcjpOeuNH49D/5fgH36NHk4UhnVIF0xdHtjS/DJ5
         dhrtyBL+8kmhyg4oOiUWANWM3nHdJ7PiIV2ct7czqlqoUUxPXiGSSJbWRMe6z1sBDKRj
         aYlWYfiCeg/04mvJ3fmh1FAGXaTUynFGRM4fnj4CrJQzCwnvMehb0/dhK2kAwVpMQCEz
         RK5F4WBGht7UgPDooxEyD2WEDajKsjOpRQ/42SmZLIaZAq4AAMu8Is9xB8zJhIosAKZJ
         QmUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        fh=76TmjXeDHJODUuFU7GG9QpUyURvqhUGiTDbPql/rg9c=;
        b=XoyoNxCDTEXOSaXlsGx9vtd9uUkLjz7Gmpvj3ysk/seMXaxXHXbct6qPyv+Un4yaeB
         56WjHtGCKEf91v1gLz/4fAkc6uhoTCEQChjfODc5uxJmpQRaUPGaOjVu3RZjIC9fAsjk
         hXrGjAi1V/ODO0g7lk4belZviGZAd6eplOlEGFALIABX4Ej+V/GsEA1GJpFkrh0DcGs1
         KnHXExI+ajkDGA1rNQ89bZnz8Sscveze6gwhe1mgpuMPBOlBKgmHCAjQo60IhI9hBz7w
         r+3j7H+iArFivIoE80aYoYcxLZB84rOruqonIEHw4sJ/KiV0ksQTBvnuxot1u6/9cLCK
         6rPw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278060; x=1797882860; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=rvHcQkkVYOqpj/dUS5CCqfLeP5q2/7KkzF9SJdXrFNvMEjVJEBGfGq9a6ezJpGWDHF
         io+wrpb31+98ZnKeE7IGUTssHNA/afOAYHMnuyYthodRNT/obgP/mSgCBp1+YFj9YgEg
         8uexSIIH7yj/xtugQ+fYEyssWBD/V4QQEJ9ea+Qzm8svANEwC3x7D8dD2K59RgBCPZ//
         t14FUAeOqqJD/Gj0GPSJVG8zRHswwRy6OdRORAIbauCdm9UxOeAqXsnr/z/DHfHQK5jy
         5U8ZU9r/CjKGAlwWQcFqMzCKKJABWH586xrEMpZ4xVWb8GMPs3+Fd1sDuR2k+GxMNvCy
         n/5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278060; x=1797882860;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=SQknlHnyGaeLXnPlWQQm+l7BvOn0eqgqBA03dC7C9tYQYa+LeVxl9w7DwyTXI5Z/Ff
         rK7LApv6SFnjIJNlwt/nfedtxvOak2sNGRWklO9bj4E42e81hcQ0G6WfGuRCt9l4Ub1r
         lTKXBJ+377Mh7ZMPGXv7ifor5zK8LDD8OPFH7eAJtQRI/9FI/Erwh/xnoM1031B9QtQ7
         FLW7Ewm45fI4TRDPqteHNRVDC+2v2X0Aowl3ka36Sd0re0XPiUEonFPefer4axKeA2ov
         xV1wtlByJUcNKUHykiLEKOwtkUQ1SgwuHWNuMLYyLmywjD6aNViZvFHNfM6F8zkrPfui
         XcPQ==
X-Forwarded-Encrypted: i=1; AL+hErGcIT0HqUICqJEBtve8B1yCNKg+ky1HLFTACsJSGjHnWvj6BjPQVhokeV16LURbhVGOzKfVlss=@lists.linux.dev
X-Gm-Message-State: AB4q+uGnjlt6OPD/8o+bzujgCidcNHlLUwckqL3vRbh4id6gksPeCTT1
	WIHmqHQD8mmtZQzwJVqz7zYWR0e2ZgHsxcQG3rP6qxHh5GxSDxhYwoV/KkXaX2fqVqgbWcV5rsr
	5ldkB1E2PT8K69GAe0W8a+9SDCrvyefU=
X-Gm-Gg: AZFdTZfpfqJCILqXjmnOPa/flt0sEe2RzPtizQH7jLtdul5NsBsBX7KRLNiB/alhy8s
	JARBhCt4Kil4YR1gvs5lmJlRlqn3umOv1/K7zdS9cvYkVi9tFOnIxAqgDO7ClbxyK4FUh5vBVXU
	ZVTIgXFAJBg2bz8qtohhcl5iYDU0AOufQ6t8fTul4gSG6dU/kbuA9wZtUhpzQiFmP/gt4f24bzr
	bZ7G2oj+dyU2r34Yrl3/E1CTk8mkaP9vJnRuO+yGvH3fhJFIe4etU4scro5RGDv54a9M6dqWFhB
	+L4tA4OwCWM7GAKkpLeGKt6kWstTStzdLP4+taCqsiKIPb/Pqynubg3Z44/gCiyqdAasarWgXOy
	/CJj8kv2vsZT20OIlPy7lXIdzPSuP0HeUk1Zc13l/
X-Received: by 2002:a05:6870:610a:b0:4a7:1eed:e440 with SMTP id
 586e51a60fabf-5064d71934bmr13216fac.42.1797278060406; Mon, 14 Dec 2026
 11:54:20 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
From: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Date: Mon, 14 Dec 2026 20:54:08 +0100
X-Gm-Features: Aa3M54q96tM2bYagFaWSFPwtIA8JkImyBarIzKcm17Wo_qKB19kEuUnbEOx4u6E
Message-ID: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Sourav Panda <souravpanda@google.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Device-dax on top of virtio-pmem is a cheap way to give an application
> in a guest a large heap.  With 1G alignment the guest spends about 4K
> of struct page per GiB instead of 16M, the mappings are PUD entries, and

This is interesting use case.

Is there host side code (QEMU or another VMM) to try this with?

The RFC said the virtio side needs a spec change that would be sent
separately. Has that been posted somewhere?

Thanks,
Pankaj

> the guest physical layout never changes.  What it cannot do is give
> memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> application has touched a page the host backs it until the device goes
> away.
>
> This series lets userspace punch holes in a device-dax instance, with
> fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> madvise(MADV_REMOVE), and passes them to the host through a new
> virtio-pmem discard request.  The host frees the backing, for example by
> punching a hole in the backing file, and the range reads back as zeroes.
>
>   Guest
>   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
>        |
>        v
>   vfs           vfs_fallocate()                              [patch 5]
>        |
>        v
>   device-dax    dax_fallocate()                              [patch 6]
>        |          1. block page faults on the device
>        |          2. zap the align-sized mappings covering the range
>        |          3. -EBUSY if any page is still referenced
>        v
>   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
>        |
>        v
>   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
>   =====|==============================================================
>        v
>   Host VMM      punch a hole in the backing file
>
> The granularity of a discard is whatever the host can free, 2M for a
> hugetlbfs-backed region say, and has nothing to do with the size of the
> guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> discard zaps the entries that cover it and lets them fault back in at
> full size.  Guest mappings are never split:
>
>   guest mapping   |<------------------ 1 GiB ----------------->|
>   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
>                                         ^^
>                     released to the host; zero-filled on next touch
>
> Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> to 4 add a ->discard() hook to the nd_region and the virtio-pmem request
> behind it, patch 5 lets a character device implement ->fallocate(),
> patch 6 is the device-dax side and patch 7 a selftest.
>
> Changes since the RFC:
>
>  - Patch 5: let every character device through instead of only those
>    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
>    instead of -ENODEV.  (Jan Kara)
>
>  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
>    overwrites device data, so it now skips unless DAXDEV names the
>    device.  (Sashiko)
>
>  - Patches 2 to 4 were one patch.  It is now split into the nd_region
>    hook, a refactor of the request path and the new feature.  The
>    ranges are checked in one place, nvdimm_discard(), which also
>    refuses a read-only region.
>
>  - Patch 6: reject misaligned requests before taking the per-device
>    lock for write, clear the device_dax binding flag before waiting
>    for readers on unbind, and fail a request that the ranges of the
>    device do not cover contiguously.
>
>  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
>    device that is too small.
>
>  - Rebased on current mainline.
>
> RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpanda@google.com/
>
> Sourav Panda (7):
>   dax/device: validate mmap offset alignment against dev_dax->align
>   libnvdimm: add a discard operation to nd_region
>   virtio_pmem: factor request submission out of virtio_pmem_flush()
>   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
>   vfs: allow fallocate() on character devices
>   dax/device: add fallocate() discard support
>   selftests/dax: add devdax_discard tests
>
>  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
>  drivers/dax/bus.c                            |  42 +++
>  drivers/dax/bus.h                            |   5 +
>  drivers/dax/dax-private.h                    |  17 ++
>  drivers/dax/device.c                         | 195 +++++++++++++-
>  drivers/dax/pmem.c                           |  15 ++
>  drivers/nvdimm/nd.h                          |   3 +
>  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
>  drivers/nvdimm/region_devs.c                 |  45 ++++
>  drivers/nvdimm/virtio_pmem.c                 |  31 +++
>  drivers/nvdimm/virtio_pmem.h                 |   7 +-
>  fs/open.c                                    |   3 +-
>  include/linux/libnvdimm.h                    |  19 ++
>  include/uapi/linux/virtio_pmem.h             |  49 +++-
>  tools/testing/selftests/dax/.gitignore       |   2 +
>  tools/testing/selftests/dax/Makefile         |   3 +-
>  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
>  17 files changed, 818 insertions(+), 40 deletions(-)
>  create mode 100644 tools/testing/selftests/dax/.gitignore
>  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
>
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
