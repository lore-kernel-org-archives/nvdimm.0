Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488352;
	b=GeJ55KTEDxrQX+GfAbACDdIiyNkfeIq/e/8sDLlemR+M7z4Evo8y09f3GFc58bDS/Vfx
	 2bPF5HOp/j4sHKN2XRjXFYyMS2pzBOgNEhcQxwMAsMiNSAKERcq+F6Jf/4S8eFResMJfQ
	 qeH1+gkl9MnG6+3NSEG/v3MAquTQ8zA/tX4FJz+6/EN9DPyBN8wLlqUGhx+9rSYGvK2Ir
	 prGhhb1VjVBsF30OTsqB28ELVXpDOeuyJG395FwpKEeZheOtC3AluYo6NZCJ7TsdXBaoe
	 7BHuH1/eK2WKAbOxBEhv8zcNKPqBs1SYj48VOdQKjEkBzj4JSO5MHRvnR+UgcqkOLlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
	b=aT9m2rVMx3XoE1x4rKJScxNzC3G5tBH+A6anFzkdbElcyXXES/gW43VgBLK9J0jqhFY3
	 zpJK0TseFQ9mcPeob8vA3YML8rNOZpM28RjBCqpSMKPevZ1FmF+N1K06Rain56cOpRDcm
	 AWf/GZChyhVTJ9d5MUIWOae7D6YsV6M7I8gIjU0cpqfvzGG6d8taApUMLJXkTODk200br
	 qTUq/2d4qzy7L5HPZJE0gms1yYOLT/sSjzgO5gg+xBEV15PJ8H42TNZogEKPInRji8vr2
	 o6u8r7/EJ6oalDSUzoPDpuAqfbvhsGwL0gdcB1yPdSra/vtN4QyQeEGKOXFVAm8d39Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lz9hGWhi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8897F606A326
	for <nvdimm@lists.linux.dev>; Thu, 17 Dec 2026 06:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8897F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lz9hGWhi
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56020306a65so167491cf.1
        for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 22:19:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488351; cv=none;
        d=google.com; s=arc-20260327;
        b=pAXcDn4xMfT4WXUjI1uZ3Mr3LWTBQGXdMFqEzIgbgoXt8E/eLStJCJ5GdN4aIKAXDc
         UsO4l4LogokL6NHtFXpxNwCUrqkcPIb9L0ILK6ZllPUAEWvnsgF8OinSiDdpMyEhCRNt
         oEor28gCmdvewLqY459692r44li7aMk5alVIWF5SRzdMiY972NfaCJOp+wZ6Ryws+kvz
         YyFOpPHwYGKd79Cj5tmFVqkTOzPwU5gQ5GcmUi3xYnS1imHErDtU4COgSVEYR1P8Sb4V
         ksndMyhdpHlG/9mUyPFNEpczTfGZUXnUPybDPVrrsvPbtFNNqZ+dsrm6HL5s78LkoTZN
         p5Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        fh=jle7v/yM+UqJkqGVdx6Z+JMobVHHlUqCxk0DrZ2ZinY=;
        b=oYyU8QearbHQPQF6VWVLbSk3p2F70QwSwJbwiFVhe5rwN6OyBkAS+9ltrjphBZbqvh
         T4V82WHrQ5Fy+8pUTGYdWlTMxavkHZs6px+7LnruV9YldHocjofFVMJaz2Q7CSB/CcQU
         Z8JP7x+JwXg69gq+r3a1jUTC8mjkGahySPUS6/Au8WuERwrwyHyFFe6c0voJUhtbcUBN
         t9tQu6+xve2ffeyuOudl8xRnTFlihJG/FAQ+ccnhnc0L0uPLfx7KPjo5Ny9B/cIcmZgx
         P1ZubEl/XLuuTlfPLvYmeLKreCY3X50ifAxD4oAxJx6ZnIqk8egYrtiNgMlafU+tZP/2
         +5hw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488351; x=1798093151; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        b=Lz9hGWhibqKHjJnuxZ91hYo/nQbkNNr6lriwYYoNGFu630bEeJBYX+AVW44oZqFB9g
         9RnzSU2hUDFK45St72f/1F5KqeBYDSBH/xivrqEEoD6xyiztiYueAZlfBSc9xy65EiQC
         nBn78/d8a26e8HIWiV5p1afdawo2RwEkQyYbzeygCgth5H7iHgwRROu642zHYBwBmcAP
         pa9GCdbKL4jabkZQldodup0Z424YG+cRM8leRBeJzWNdCUMH8AnfhjmZaiz1VhJCu4uc
         msA+fZqmUyuBOy3KrEhOno4sUshc3YWxZf6/S/FvfccVTv+dPB3lK7Gsy2uL+2XPUUfr
         nVjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488351; x=1798093151;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        b=ZbaRw23chWupZ24BjUIlZfOxcJt/EQIqXC9g+9Drmhf+57ClaR5i0CaGzxFurI5DLU
         vZiE/LWCSElHdYHsUp7uSPUld2qI6sUUfBlv1MVW/swjqrRup7G42mmrlZ67/5SSQf8H
         kNCUxKFDvQMblxD7ErDmn6MJNAMK0VViLvrNDzcoOaNJS7+Lb70eSkf6ARyGSx1sjNO9
         0o5IKdo+qce01whK2cOLK3hl/se5AED/JFOMKh459BabnAeioejmuV3WV6RTdWEQB+u4
         O/LPDqt2nuWLk1EEkWUfcwp3WIKzuF1Xmad1ZOfsanBcFWrgty/QTdk+xaOjI9ir7cSY
         m2+w==
X-Forwarded-Encrypted: i=1; AL+hErFDuqw92n13cCRf9DkULj6Nlj8VG8gMrPEEOl2vGgyDZ391it8Hn7Pu+mAFpqiUHOI4XrJ9WjU=@lists.linux.dev
X-Gm-Message-State: AB4q+uG0jhLkSrA0T1M7A8xdcnhBjBC1i6FzQPhrMTeWSbBwFfdZJjn+
	FC4OIn3Jjklv8sh7ObBJbEwIEYr5iN1XRzmpmkk2alT0busnaAgbvgLjDLuyJqf0jRbMO71G0X7
	WEePRrjpGgRlB+M6FuqK3nLWrh6TDdlu8j5qjDsnY
X-Gm-Gg: AZFdTZdnTVFh9XO5xDCoyrunBlzmuwJzHfashSCZWzXO1dOOQl9E/4CYoM4MLbKsuIR
	BXVGkTffH5WgXlGZH0cVjlLVsGCvycxRnCCKu9giyBuWQ1BrirkIbSg1auRGp8zv9ffIGfCaN/b
	rf6BxY6JF2c20dE0qnc0RFZiB3E1gqV4QeTxZqps+YNZ+0OS7N9sawwxMciFMkE51Zlfd0Tkrda
	Vtq/H8SImrK0aug7IE//r1lBQkEYwAc9UBMB8fTaD5PAjKqN90W/Wm/RPXb+UiFobMj3EoAflhp
	kgFvlhsdbtYX4pF90ksDGnDSPrcGfG0cdNNSz+wUX3qv8BJFD0vszGw2Qe8XeiHv7nCKsV9I1Qa
	Vil7hLkDEdSsrae36WVQLt67vJLhRCzrJW36XSvwdvqO/vPYQ8Sn4cP2Ko3ZDtAvlgsK2KWztn2
	8DNsfQGbAVcr9QmiS3gxtGSTUGC0aEa0/2KKj/S8S7TJkXppE=
X-Received: by 2002:a05:622a:408e:b0:55e:3713:54d6 with SMTP id
 d75a77b69052e-5604aef3253mr6924801cf.28.1797488350769; Wed, 16 Dec 2026
 22:19:10 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
In-Reply-To: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:18:59 -0800
X-Gm-Features: Aa3M54qFqSjVAO2twF4q2IOeoN1dC94a0cH6xdqMxgNTVCPePf8D-h4nEaaOjNU
Message-ID: <CANruzcSRf7KGq7fJEJs70EOL3mSwztW4oj6TfDEdZE0K+wVCEw@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:54=E2=80=AFAM Pankaj Gupta
<pankaj.gupta.linux@gmail.com> wrote:
>
> > Device-dax on top of virtio-pmem is a cheap way to give an application
> > in a guest a large heap.  With 1G alignment the guest spends about 4K
> > of struct page per GiB instead of 16M, the mappings are PUD entries, an=
d
>
> This is interesting use case.

Thanks for reviewing Pankaj.

>
> Is there host side code (QEMU or another VMM) to try this with?
>

Yep I had it locally, now posted it as a QEMU RFC:

https://lore.kernel.org/qemu-devel/20261217042552.1929711-1-souravpanda@goo=
gle.com/

Other than that, I have been testing with CHV.

> The RFC said the virtio side needs a spec change that would be sent
> separately. Has that been posted somewhere?
>
> Thanks,
> Pankaj
>

Here you go:
https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com=
/

Thanks a lot for your review.

> > the guest physical layout never changes.  What it cannot do is give
> > memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> > application has touched a page the host backs it until the device goes
> > away.
> >
> > This series lets userspace punch holes in a device-dax instance, with
> > fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> > madvise(MADV_REMOVE), and passes them to the host through a new
> > virtio-pmem discard request.  The host frees the backing, for example b=
y
> > punching a hole in the backing file, and the range reads back as zeroes=
.
> >
> >   Guest
> >   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
> >        |
> >        v
> >   vfs           vfs_fallocate()                              [patch 5]
> >        |
> >        v
> >   device-dax    dax_fallocate()                              [patch 6]
> >        |          1. block page faults on the device
> >        |          2. zap the align-sized mappings covering the range
> >        |          3. -EBUSY if any page is still referenced
> >        v
> >   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
> >        |
> >        v
> >   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
> >   =3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >        v
> >   Host VMM      punch a hole in the backing file
> >
> > The granularity of a discard is whatever the host can free, 2M for a
> > hugetlbfs-backed region say, and has nothing to do with the size of the
> > guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> > discard zaps the entries that cover it and lets them fault back in at
> > full size.  Guest mappings are never split:
> >
> >   guest mapping   |<------------------ 1 GiB ----------------->|
> >   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
> >                                         ^^
> >                     released to the host; zero-filled on next touch
> >
> > Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> > to 4 add a ->discard() hook to the nd_region and the virtio-pmem reques=
t
> > behind it, patch 5 lets a character device implement ->fallocate(),
> > patch 6 is the device-dax side and patch 7 a selftest.
> >
> > Changes since the RFC:
> >
> >  - Patch 5: let every character device through instead of only those
> >    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
> >    instead of -ENODEV.  (Jan Kara)
> >
> >  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
> >    overwrites device data, so it now skips unless DAXDEV names the
> >    device.  (Sashiko)
> >
> >  - Patches 2 to 4 were one patch.  It is now split into the nd_region
> >    hook, a refactor of the request path and the new feature.  The
> >    ranges are checked in one place, nvdimm_discard(), which also
> >    refuses a read-only region.
> >
> >  - Patch 6: reject misaligned requests before taking the per-device
> >    lock for write, clear the device_dax binding flag before waiting
> >    for readers on unbind, and fail a request that the ranges of the
> >    device do not cover contiguously.
> >
> >  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
> >    device that is too small.
> >
> >  - Rebased on current mainline.
> >
> > RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpa=
nda@google.com/
> >
> > Sourav Panda (7):
> >   dax/device: validate mmap offset alignment against dev_dax->align
> >   libnvdimm: add a discard operation to nd_region
> >   virtio_pmem: factor request submission out of virtio_pmem_flush()
> >   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
> >   vfs: allow fallocate() on character devices
> >   dax/device: add fallocate() discard support
> >   selftests/dax: add devdax_discard tests
> >
> >  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
> >  drivers/dax/bus.c                            |  42 +++
> >  drivers/dax/bus.h                            |   5 +
> >  drivers/dax/dax-private.h                    |  17 ++
> >  drivers/dax/device.c                         | 195 +++++++++++++-
> >  drivers/dax/pmem.c                           |  15 ++
> >  drivers/nvdimm/nd.h                          |   3 +
> >  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
> >  drivers/nvdimm/region_devs.c                 |  45 ++++
> >  drivers/nvdimm/virtio_pmem.c                 |  31 +++
> >  drivers/nvdimm/virtio_pmem.h                 |   7 +-
> >  fs/open.c                                    |   3 +-
> >  include/linux/libnvdimm.h                    |  19 ++
> >  include/uapi/linux/virtio_pmem.h             |  49 +++-
> >  tools/testing/selftests/dax/.gitignore       |   2 +
> >  tools/testing/selftests/dax/Makefile         |   3 +-
> >  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
> >  17 files changed, 818 insertions(+), 40 deletions(-)
> >  create mode 100644 tools/testing/selftests/dax/.gitignore
> >  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
> >
> >
> > base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
