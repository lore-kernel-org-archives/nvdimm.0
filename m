Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385410;
	b=ox8Gk47tH/WPgtEiZz9Z/33XbRItvC3JbkJTlsnJxy8nRjeM3CX6Jj8PbCoFC6J2Xu0J
	 nM6mi8ryS9qEwSxbuAS/JesZXWnQ0w8+WjP4YfwX0X4UDx24asrCOzfLa+qRmpHu2tZEe
	 eE8MwdEuv91PP93KZjodqY9BpEO1WDOVh1wHwCalSM+r+DOy19BlrqTD7Hmm26p78iEFd
	 A5WGAHw2hzalhMAmx+exAHKpHJF4JAVCvIdfq0CHKUvrPRxil+LELcyi2K9pjWoYvxvLV
	 Ake92azK/c+jZILFngxhKFs00XFJedkO1iIcUp7v7euEo8r3xxYHhWy/XEi2QR94pJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cNiYeC9O5m9dSOQx8ej/H4mh8joQfS6ASeQrbz8QZbk=;
	b=h9OYjJWOrb8b4B4AYbvdWRb/ZqppFH6J2ohb7yzcEhVsVxlAAUV8/Q1BsNL9F7J8nxKD
	 Mu8DLTDkPuAlt3TIkqE3Bv7q60y92qTi4si5gGe9/I9WMx8t1UC8PnakLqiYRZs1jU0gG
	 QQ4XT85/loAOZBLKWx7TlBPDVjc93jc4tlNxdnPLt49tRIp/Uey/Xe6Rew5nwuebuF18G
	 2rdfgALi8F/Jr7Ssb7qyI8MuQuTrDQnr6ljOQAwGhjwcHcIm0pmt2furvgoTeUyKPKUZ9
	 2q0NJ0ZCrmrx2ePGXLv0q0NoHlU8FlNBAI9PsJaGYjjjHLi0YgbV9ZZUY1HYHZRSyhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNsQtmLq;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16D8606A329
	for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 01:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16D8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNsQtmLq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2193459eec.1
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 17:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385409; x=1797990209; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cNiYeC9O5m9dSOQx8ej/H4mh8joQfS6ASeQrbz8QZbk=;
        b=eNsQtmLqWVQ3HDwhX+AySg5s5kRMDKY+loKJo515LOZuCOe5hgL+k9I49B76ZdP2+w
         Wjvz6kGJ6S5Dqkr+8CW29muUGw2FpwwA9m+c9bOEmXSL35FwCAicunNc/B81+C4vBEZu
         Yfm/A/FsXTNKmXIJppORx9Pdh2qaCbd8Ue8ouOc7qNDm0OJG2ZS4lr9pBOw9+jKiI/F9
         QLVXKQ9ZOUh4U2Owb0yXbp4yZf0Wg7o8G7PdHHG/6wjWi9xdkiNFNkf0RPzS0OdCl6fE
         D8N5J8/Yi9wn4LXE8opUkH3jjayL5K5RXmIVrLnf3zFgtVCzjqByJOVnush67nZmTI2Z
         8HtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385409; x=1797990209;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNiYeC9O5m9dSOQx8ej/H4mh8joQfS6ASeQrbz8QZbk=;
        b=PXczfHxgrBm7tPvoRWBHr73RxmwEGo70URjJ5d351JpxKQDAv0D5J0l+xa9HwHLu1s
         12pwm40S+NLAScdpO//2EJitKGfiqa71Koya0wactstfvSWEw8hdXtTrn4hMrZ+fRXqH
         Mh3T0gKEqxv9HtffL0RXLfx28q1TNYhnjoZaNVLuujpkDy0bF+VeOF+RNc/VVj+Bcptx
         Wl5E5LIxjkmyPyu0NnthhN20Sh4DI9/J8qI2YJlHIFm6uE/UDGc5iaiE7c6Tmfcf3niw
         d3Tj1Ks/G8X9V2sMFnFdRmdQhBh0a/neADOoNkCAYk2XjtImhxMWOFxODq9QEDJqNm4q
         LXTQ==
X-Gm-Message-State: AB4q+uHFcZ/bO0yNwJR4yTLEPRtv5PEdwR9XHKzbtI5yIp0D04VMaCDs
	5V6e2/Az9IsFbnehWjE4anMAokT5k46kEy6xqXCVh/YzmgyNFA8URloD76MgDk2Y
X-Gm-Gg: AZFdTZcXrWZBfaXbOThji9YSkZ/wUN3dFbIR7lqNuM8/88P9nmDEzdhWtFWxEGAMR7b
	MWRDnvAt0vcjRGOCzEn+3gBg5bchxn1lRjhYVvpAVn6RaPwWGMSUBPVFPwtih3MQp9Fafbn8I9L
	eLhEqiP4545Ixh16O790b7C3ygKpZDJpBS+IHR/ZPBJikv1fxtNX3jio65L4lxU5ePOd8oiWutH
	rOm/25L+0bNbvwttQ9XEZ6265ZNiaYMb13ScBdq+4O5tKnAMTqUnmoRgTb53Z1Ezn1gXYOcq2CJ
	ISSj9FyYKQoZFtiKv7QBHZg0G+O14Yny152F4JrYx7tRDf4bbdna6yuiP79Y3bdPW68QBC+Zziz
	D88Mf/9llXphxVJGHYbPi95z7W3hErsMx0D6juIasK3MkT60Umb7RRdQzISzGUdwjk0AcR4Qbgc
	tm+p0FOunTpOuO/Vpt/pzRo022FtQGmfsIm3NfTOEVtXAO3srG8bbPuHtdviJkyw9jokrxH04/y
	4+UslaTEm0qmYtfpdEMifWYN35PgzluSFv2lflmtAai3E8SWQO7SE4BNX/NtBWg/Ws0mIoSQQac
	X1rcdmY9XKaMl6DBpo0ulo+fjurqav+eYjlnlkes9yW6T1+GPnZYhPEPrcFvpUy8PpwmZm7F/Z1
	z6k72edMfP+SPdtPFsT6vRmVZDS7jEA==
X-Received: by 2002:a05:7300:72cd:b0:389:ebb6:7d48 with SMTP id 5a478bee46e88-38a542fc9b3mr1910137eec.22.1797385408777;
        Tue, 15 Dec 2026 17:43:28 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm9357882eec.9.2026.12.15.17.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:43:28 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Li Ming <ming.li@zohomail.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	John Groves <John@Groves.net>,
	Anisa Su <anisa.su@samsung.com>
Subject: [ndctl PATCH 0/4] cxl: Dynamic Capacity partition, region and extent support and tests
Date: Wed, 16 Dec 2026 10:46:04 +0900
Message-ID: <20261216014633.18364-1-anisa.su@samsung.com>
X-Mailer: git-send-email 2.43.0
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

Dynamic Capacity (DCD, CXL r4.0 Section 9.13.3) lets a fabric manager
add and remove memory capacity on a CXL memory device at run time, as
extents of a dynamic capacity partition, without reprogramming the
device's decoders.  The kernel series "DCD CXL Series: Dynamic
Capacity extent handling" [1] is the CXL side of that support: it lets
a decoder and a region claim a DC partition, accepts the extents a
device offers, groups them by tag, and exposes the partition, the tag
groups and the extents in sysfs.

This series is the ndctl side of that kernel series: the libcxl and
cxl-cli support to read the partition, create a region on it and list
its extents, and the cxl_test suite that exercises the kernel's extent
handling.  It depends on the kernel series and on the cxl_test mock it
carries, which enables DCD for its own memdevs; a real device keeps
DCD off until the DAX half of the kernel work lands.  The DAX devices
built over the extents, and their daxctl support and tests, come with
that half as a second ndctl series that builds on this one.

What the series adds
====================

Partition (patch 1).  The kernel exposes a device's DC partition as
memX/dynamic_ram_1 with size, qos_class, shareable and read_only
attributes.  libcxl reads them and cxl list -M reports them as
dynamic_ram_1_size, dynamic_ram_1_qos_class, dynamic_ram_1_shareable
and dynamic_ram_1_read_only.  The partition's kind is one selector,
dynamic_ram with _shareable and/or _ro appended, and the kernel uses
it both for an endpoint decoder's mode and for the root decoder's
create_dynamic_ram*_region files.  cxl create-region -t dynamic_ram
composes the selector from the targets' partition properties, which
must all agree, writes it to the endpoint decoders and creates the
region through the matching file.  A root decoder is reported as
dynamic_ram_capable when it is volatile-capable and the kernel offers
the create_dynamic_ram_region file.

Extents (patches 2-3).  A DC region's accepted capacity sits under
its dax_region as tag_groupX.Y directories, one per tagged
allocation, each holding its extentX.Y members, with untagged extents
as extentX.Y children of the dax_region itself.  libcxl walks them and
cxl list -r <region> -N appends an "extents" array to the region
listing with each extent's offset, length, uuid and, on a shareable
partition, shared_extent_seq.

Tests (patch 4).  test/cxl-dcd.sh runs against the cxl_test mock and
drives the kernel's add and release paths through the mock's inject,
delete, force-delete and lose knobs.  Its 18 tests cover: the extents
the mock already holds being read when the region's dax driver binds;
untagged extents in one chain staying independent allocations; a
shared extent injected on the shareable partition; a shareable group
with a sequence gap refused; a tag reused across two Adds refused; a
misaligned extent dropping its group; a region destroyed with extents
still in it; an overlapping or re-offered extent, and a duplicate
inside one chain, dropping their group; a zero-length Release record
refused; a group accepted or refused whole, for plain and shareable
groups; two regions on one partition; a group spanning two regions
refused; a More-chained Add; the extents returned when the dax driver
unbinds and refused until it binds again; and the trace event.  The
test skips (exit 77) on a kernel whose cxl_test has no DCD support.

Library ABI
===========

Twelve symbols in a new LIBCXL_14 section:

  cxl_memdev_get_dynamic_ram_1_size
  cxl_memdev_get_dynamic_ram_1_qos_class
  cxl_memdev_is_dynamic_ram_1_shareable
  cxl_memdev_is_dynamic_ram_1_read_only
  cxl_decoder_is_dynamic_ram_capable
  cxl_decoder_create_dynamic_ram_region
  cxl_extent_get_first
  cxl_extent_get_next
  cxl_extent_get_offset
  cxl_extent_get_length
  cxl_extent_get_uuid
  cxl_extent_get_shared_extent_seq

Testing
=======

Each patch builds on its own on top of pending (v86)
test/cxl-dcd.sh passes against the kernel series
[1] applied on v7.4-rc7, with its cxl_test mock: 18 tests, exit 0.
The suite logs five expected refusals from the kernel (a re-offered
extent dropped, a release that names no owned extent held for retry,
an extent not in the accepted state) and nothing else.

Based on pmem/ndctl pending (v86).

GitHub branches:
  this series:
    https://github.com/anisa-su993/anisa-ndctl/tree/ndctl-part-1
  corresponding kernel series:
    https://github.com/anisa-su993/anisa-linux-kernel/tree/dcd-cxl-v2

[1] https://lore.kernel.org/linux-cxl/20261216014157.17959-1-anisa.su887@gmail.com/T/#t


Ira Weiny (4):
  libcxl, cxl/region: Add dynamic_ram partition mode support
  libcxl: Add extent functionality to DC regions
  cxl/region: Add extent output to region query
  cxl/test: Add Dynamic Capacity extent tests

 Documentation/cxl/cxl-create-region.txt |   6 +-
 Documentation/cxl/cxl-list.txt          |  29 +
 Documentation/cxl/lib/libcxl.txt        |  38 +-
 cxl/filter.h                            |   3 +
 cxl/json.c                              |  89 +++
 cxl/json.h                              |   3 +
 cxl/lib/libcxl.c                        | 321 +++++++-
 cxl/lib/libcxl.sym                      |  16 +
 cxl/lib/private.h                       |  16 +
 cxl/libcxl.h                            |  27 +-
 cxl/list.c                              |   3 +
 cxl/memdev.c                            |   4 +-
 cxl/region.c                            |  52 +-
 test/cxl-dcd.sh                         | 944 ++++++++++++++++++++++++
 test/meson.build                        |   2 +
 util/json.h                             |   1 +
 16 files changed, 1543 insertions(+), 11 deletions(-)
 create mode 100755 test/cxl-dcd.sh


base-commit: 1a23dd595ab1398b227b9fa359a51a6a8f927984
-- 
2.43.0

