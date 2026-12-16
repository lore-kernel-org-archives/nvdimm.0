Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385435;
	b=Mk4bavJ/CqgTIffVmqAjh2sYtb6biv3jXhj9XcUGuE3AZgaGwcEAYgrKmsUoU8X3+KUo
	 wkzs9gglLliSR40DVEdCVmisa8CGOJXi5UuRynvpcjJw+rVi8Ody/ly4M77XUI+O//rBH
	 kqGfBoMGHrWYzZBj5MgLl6Fe1Lq5FDPN48DjJFjcgJUi01+jAtHS9mZ3o5OBaX3i0NByO
	 IVxRClbdeXanLVs3cO9MIKv2vKCUnwwX2A6+tTxe1udEkq0i7vgX1vFS1zWM+FRlgn8uV
	 3Iwx+S22Wpm/iucj7mVXuyZKxSlXSF4T6TO/4bW8SCNqLH1xJFCFDYktNZFPOpxPi7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lk16Zg1LvyGlNdLpYniOKMjbRCYoWXtX43utHkQblRk=;
	b=1pcpwWCp6+tOI0qaPGayxvFWW7C1NWvJwA83FyTyvbxEEVqc7IFp3ERB0SuAZROWpoWW
	 FCp3/as7UIJH7+UdBrdKpzvBuQOrtSvnIBUSNnwUBgpDygP3C68FqAZdRe0/BelLWkE8/
	 1L+oBD7fJ0ky52CTfLbRM11hv41kMGMXrqhOyiKCk2p5kGyGvGA2WATX6YEGSuCqWunWk
	 xpR0b4p0FNjwoD3dkzKIXHhLaU8UR2zmUlLbqvssGuIVSzKV1MPonergkyVaUvTj6bptn
	 dYL+O6Bw6d/s1TkeUhNFiDwqM4/MnwfInZF38Bv/bARAa4wR6LlViel+sr3wQ0XVaxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvxZrH9R;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE08A606A33E
	for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 01:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE08A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvxZrH9R
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so1769916c88.0
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 17:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385433; x=1797990233; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lk16Zg1LvyGlNdLpYniOKMjbRCYoWXtX43utHkQblRk=;
        b=yvxZrH9R0HF+RjbMQWKt1422jwg2/Xvdk4qI6NFA93MFLzBxNluQ+R/XPOdN8t39Ra
         ZvigTlYjARxwAWNN9qcDC8SvgtZAHilhYk4doW/x5LRWiClBgtwRvdqBpvKLCqruwRhJ
         xP/F9r7dgSRRyaNYC9LArWV2L/Q341B88/Wgq++W22bznDdRZyBf1HkhoWIN4T80blB9
         U5VkVwb/3br7HIavTeDql5vuRofH50NE1y0BPTtsJpz6cuKQ+AtB+jYIf6KAqIx5EGfD
         7sUrLK/fbwpw33BFSP8xcYljm/Izn0rLcQ5Od1O2wjoYOPU5tL+pAM+zBXgd6U0ppaDH
         y26g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385433; x=1797990233;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lk16Zg1LvyGlNdLpYniOKMjbRCYoWXtX43utHkQblRk=;
        b=1lT+LqsaL5nsXuG7Hoh7bX9heJplwwRStqOFu1V00qttLxt4NIp7RSq+p/LmqlEqAr
         kKHVtWt6ZxY/iRJaC4tSBhJ+WlqfyJuNJdeYG4MI9KUB4Ub/z4Ye9NA8oQkzU3jU65mt
         QrGq0IuVF5uy0T5dKtzr1zbZmgkWRjl90wwSbKgo3w0d1/pZfUNflDi+0kNh+3brSbFw
         EZu0JJvT1zoGKZdCq5xSZQBiAeqCTdlk0gl6r8zmAhFURZ4dzJhzG8vXa1HPvrisGlTq
         EMNJyht89+bslJ3TnM4/lqyhqa0kbJ8qvQg+h36QYyGClhXDoSaOBp1LCLQRg3TaRS+2
         27Gw==
X-Gm-Message-State: AB4q+uHljJD1zWZ1ALZttThUJkRsLfHLP/qcxpsCMYYK334+nw1Ckazl
	g27SnedmT92Q22sw8zeiR3hzM+Y42/J/NrhI1ikoz46opA59mpOmGD0UbIY53FUV
X-Gm-Gg: AZFdTZekTeolBne0bDnwpTwIzXD871/iGTN9QgRHjXibv/pRPwC08OhzmC/EovR/ZOX
	YHPnSNURB8EOnKMB4cUQpzRrUk58YzCryLiVj5nCIHFN2NHNuAZYADjrFWI4oMa0MKXHTOj6Fay
	Jne04+EagDwdodbh+wpSYs8p9apZEbIlc0IE5NGBMGy5TPUWVswpMFvNe5tRxUuHSobKY6uel0d
	A7cEjzxWOcr06qEtcVdqR3xWj29cBrrWzrKYD9nC7YlGIjldiSBFOXCoyffdF7p7vXfWj/APLrG
	wQh+3rb+bBd2/3ek31CwBB2gdQvp+MTnjACKkyYCLkB+N9YYCTH75yv/fkhhkjsWLx4g/EuKWsz
	gK/9/OzQFoWW7yRO9u50Ao9JN6EDSUTie1NOnr4UQJCRDg2gMRDurlS7KWevA6Sq43nVPsbHXyO
	Hg84rckwPrwgzVfaSfQrbjHFImv1hSuw4VOMD3FgRjRiChDlr2//Kkdtgx1ADYTFxpGghu/HJmw
	lnyBLaI1O6Q/2tth/I8aqcnFIzQoSeMc+kETjKsIPVfZR/teEYZDqkco7lHJ/0AZvbs9AQ9uzQH
	hOOtfECvBVZMt6rhkEq1C6by5486RPWfR+x6fc+6m+zz+2wQic1N5ZiGODfIXA+ItiChj53q4w8
	tzJCKfdd5R4n+3pRKsbHRhJAUQB58
X-Received: by 2002:a05:7301:fa06:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38a5734c272mr702379eec.1.1797385432299;
        Tue, 15 Dec 2026 17:43:52 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm9357882eec.9.2026.12.15.17.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:43:51 -0800 (PST)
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
	Ira Weiny <iweiny@kernel.org>,
	Anisa Su <anisa.su@samsung.com>
Subject: [ndctl PATCH 4/4] cxl/test: Add Dynamic Capacity extent tests
Date: Wed, 16 Dec 2026 10:46:08 +0900
Message-ID: <20261216014633.18364-5-anisa.su@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216014633.18364-1-anisa.su@samsung.com>
References: <20261216014633.18364-1-anisa.su@samsung.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Ira Weiny <iweiny@kernel.org>

cxl_test provides a good way to ensure quick smoke and regression
testing.  The complexity of DCD and the DC regions required to use it
benefits greatly from a series of smoke tests.

The only part of the kernel stack which must be bypassed is the actual
irq of DCD events.  However, the event processing itself can be tested
via cxl_test calling directly into the event processing.

In this way the rest of the stack, the management of DC regions and the
extent device lifetimes, can be tested: regions created on a DC
partition, extents added and released alone and as More-chained tag
groups, the groups the host refuses (overlapping or re-offered
capacity, a misaligned extent, a group spanning two regions, a tag
reused, a shareable group with a sequence gap), and the extents
returned when the dax driver unbinds or the region is destroyed.  The
tests of the DAX devices built over the extents come with the DAX half
of the kernel series.

Add Dynamic Capacity Device tests for kernels which have DCD support.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
---
 test/cxl-dcd.sh  | 944 +++++++++++++++++++++++++++++++++++++++++++++++
 test/meson.build |   2 +
 2 files changed, 946 insertions(+)
 create mode 100755 test/cxl-dcd.sh

diff --git a/test/cxl-dcd.sh b/test/cxl-dcd.sh
new file mode 100755
index 0000000..addf393
--- /dev/null
+++ b/test/cxl-dcd.sh
@@ -0,0 +1,944 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (C) 2024 Intel Corporation. All rights reserved.
+
+. "$(dirname "$0")/common"
+
+rc=77
+set -ex
+
+trap 'err $LINENO' ERR
+
+check_prereq "jq"
+
+rc=1
+
+dev_path="/sys/bus/platform/devices"
+cxl_path="/sys/bus/cxl/devices"
+
+# test extent tags (UUIDs).  pre_ext_tag matches the second pre-injected
+# extent tag in the kernel mock (tools/testing/cxl/test/mem.c).
+pre_ext_tag="deadbeef-cafe-baad-f00d-fedcba987654"
+test_tag_a="11111111-1111-1111-1111-111111111111"
+test_tag_b="22222222-2222-2222-2222-222222222222"
+
+#
+# The test devices have 2G of non DC capacity.  A single DC reagion of 1G is
+# added beyond that.
+#
+# The testing centers around 3 extents.  Two are "pre-existing" on test load
+# called pre-ext and pre2-ext.  The other is created within this script alone
+# called base.
+
+#
+# | 2G non- |      DC region (1G)                                   |
+# |  DC cap |                                                       |
+# |  ...    |-------------------------------------------------------|
+# |         |--------|       |----------|      |----------|         |
+# |         | (base) |       |(pre-ext) |      |(pre2-ext)|         |
+
+dra_size=""
+
+base_dpa=0x80000000
+
+# base extent at dpa 2G - 64M long
+base_ext_offset=0x0
+base_ext_dpa=$(($base_dpa + $base_ext_offset))
+base_ext_length=0x4000000
+
+# pre existing extent base + 128M, 64M length
+# 0x00000088000000-0x0000008bffffff
+pre_ext_offset=0x8000000
+pre_ext_dpa=$(($base_dpa + $pre_ext_offset))
+pre_ext_length=0x4000000
+
+# pre2 existing extent base + 256M, 64M length
+# 0x00000090000000-0x00000093ffffff
+pre2_ext_offset=0x10000000
+pre2_ext_dpa=$(($base_dpa + $pre2_ext_offset))
+pre2_ext_length=0x4000000
+
+mem=""
+bus=""
+device=""
+decoder=""
+
+# ========================================================================
+# Support functions
+# ========================================================================
+
+create_dcd_region()
+{
+	local mem="$1"
+	local decoder="$2"
+	local reg_size_string=""
+	local region
+	if [ "$3" != "" ]; then
+		reg_size_string="-s $3"
+	fi
+
+	# create region
+	region=$($CXL create-region -t dynamic_ram -d "$decoder" -m "$mem" ${reg_size_string} | jq -r ".region")
+
+	if [[ ! $region ]]; then
+		echo "create-region failed for $decoder / $mem"
+		err "$LINENO"
+	fi
+
+	echo ${region}
+}
+
+check_region()
+{
+	local search=$1
+	local region_size=$2
+	local result
+
+	result=$($CXL list -r "$search" | jq -r ".[].region")
+	if [ "$result" != "$search" ]; then
+		echo "check region failed to find $search"
+		err "$LINENO"
+	fi
+
+	result=$($CXL list -r "$search" | jq -r ".[].size")
+	if [ "$result" != "$region_size" ]; then
+		echo "check region failed invalid size $result != $region_size"
+		err "$LINENO"
+	fi
+}
+
+check_not_region()
+{
+	local search=$1
+	local result
+
+	result=$($CXL list -r "$search" | jq -r ".[].region")
+	if [ "$result" == "$search" ]; then
+		echo "check not region failed; $search found"
+		err "$LINENO"
+	fi
+}
+
+destroy_region()
+{
+	local region=$1
+	$CXL disable-region $region
+	$CXL destroy-region $region
+}
+
+inject_extent()
+{
+	local device="$1"
+	local dpa="$2"
+	local length="$3"
+	local tag="$4"
+	local seq="$6"
+	local more="0"
+	local cmd
+
+	if [ "$5" != "" ]; then
+		more="1"
+	fi
+
+	cmd="${dpa}:${length}:${tag}:${more}"
+	if [ -n "$seq" ]; then
+		cmd="${cmd}:${seq}"
+	fi
+	echo ${cmd} > "${dev_path}/${device}/dc_inject_extent"
+}
+
+# Shared-extent inject targets a *shareable* DC partition.  The mock
+# stamps the sentinel serial onto a single cxl_mem instance, and the
+# script routes shared-extent tests to that memdev via $shareable_device.
+inject_shared_extent()
+{
+	local device="$1"
+	local dpa="$2"
+	local length="$3"
+	local tag="$4"
+	local seq="$6"
+	local more="0"
+	local cmd
+
+	if [ "$5" != "" ]; then
+		more="1"
+	fi
+
+	cmd="${dpa}:${length}:${tag}:${more}"
+	if [ -n "$seq" ]; then
+		cmd="${cmd}:${seq}"
+	fi
+	echo ${cmd} > "${dev_path}/${device}/dc_inject_shared_extent"
+}
+
+# remove_extent <device> <dpa> <length> <tag> [more] [seq]
+#
+# A tag group is released as a whole, so releasing a multi-extent group
+# takes a More-chain: every record but the last with "more" set.  On the
+# shareable memdev the release record must also carry the extent's seq.
+remove_extent()
+{
+	local device="$1"
+	local dpa="$2"
+	local length="$3"
+	local tag="$4"
+	local more="0"
+	local cmd
+
+	if [ "$5" != "" ]; then
+		more="1"
+	fi
+	cmd="${dpa}:${length}:${tag}:${more}"
+	if [ "$6" != "" ]; then
+		cmd="${cmd}:$6"
+	fi
+
+	echo ${cmd} > "${dev_path}/${device}/dc_del_extent"
+}
+
+
+# wait for dax_cxl to bind the region's dax_region device
+wait_dax_region_probe()
+{
+	local drv="/sys/bus/cxl/devices/dax_region${1#region}/driver"
+	local i
+
+	for i in $(seq 100); do
+		[ -e "$drv" ] && return 0
+		sleep 0.1
+	done
+	echo "FAIL dax_region${1#region} did not probe"
+	err "$LINENO"
+}
+
+check_extent()
+{
+	local region=$1
+	local offset=$(($2))
+	local length=$(($3))
+	local result
+
+	result=$($CXL list -r "$region" -N | jq -r ".[].extents[] | select(.offset == ${offset}) | .length")
+	if [[ $result != $length ]]; then
+		echo "FAIL region $1 could not find extent @ $offset ($length)"
+		err "$LINENO"
+	fi
+}
+
+
+check_extent_cnt()
+{
+	local region=$1
+	local count=$(($2))
+	local result
+
+	result=$($CXL list -r $region -N | jq -r '.[].extents[].offset' | wc -l)
+	if [[ $result != $count ]]; then
+		echo "FAIL region $1: found wrong number of extents $result; expect $count"
+		err "$LINENO"
+	fi
+}
+
+
+# dmesg_count <pattern>: occurrences of <pattern> in the kernel log, taken
+# before an action so check_dmesg_logged can tell that the action logged it.
+dmesg_count()
+{
+	dmesg | grep -c -- "$1" || true
+}
+
+# check_dmesg_logged <pattern> <count before the action>
+check_dmesg_logged()
+{
+	local pattern="$1"
+	local before=$2
+	local now
+
+	now=$(dmesg_count "$pattern")
+	if [ "$now" -le "$before" ]; then
+		echo "FAIL kernel did not log '$pattern'"
+		err "$LINENO"
+	fi
+}
+
+
+# ========================================================================
+# Tests
+# ========================================================================
+
+# testing pre existing extents must be called first as the extents were created
+# by cxl-test being loaded.  The mock fixture is one untagged extent at
+# pre_ext_dpa and one tagged (pre_ext_tag) extent at pre2_ext_dpa.
+test_pre_existing_extents()
+{
+	echo ""
+	echo "Test: pre-existing extents (untagged + tagged)"
+	echo ""
+	region=$(create_dcd_region ${mem} ${decoder})
+
+	# | 2G non- |      DC region                                        |
+	# |  DC cap |                                                       |
+	# |  ...    |-------------------------------------------------------|
+	# |         |                   |----------|         |----------|   |
+	# |         |                   |(pre-ext) |         |(pre2-ext)|   |
+	# |         |                   | untagged |         | tagged   |   |
+	check_region ${region} ${dra_size}
+	check_extent ${region} ${pre_ext_offset} ${pre_ext_length}
+	check_extent ${region} ${pre2_ext_offset} ${pre2_ext_length}
+
+
+	# Release events must carry the tag identity so cxl_rm_extent's
+	# uuid_equal lookup matches the right region_extent.
+	remove_extent ${device} $pre_ext_dpa $pre_ext_length ""
+	remove_extent ${device} $pre2_ext_dpa $pre2_ext_length "$pre_ext_tag"
+	check_extent_cnt ${region} 0
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+
+test_untagged_extents_not_grouped()
+{
+	echo ""
+	echo "Test: untagged extents in one More-chain are independent, not one group"
+	echo ""
+
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+
+	# Two untagged extents delivered in a single More-chain.  A null tag
+	# carries no allocation identity, so each is an independent extent and
+	# must NOT be coalesced into one tag group.  (Regression guard:
+	# extract_tag_group used to uuid_equal-match every untagged extent into
+	# one group.)
+	inject_extent ${device} $base_ext_dpa $base_ext_length "" 1
+	check_extent_cnt ${region} 0   # held until More=0 closes the chain
+	inject_extent ${device} $pre_ext_dpa $pre_ext_length ""
+	check_extent_cnt ${region} 2
+
+	# Release ONLY the base extent.  With per-extent groups the pre extent
+	# survives (count 1).  If the two were wrongly grouped, the release
+	# would tear down the whole containing tag group atomically (count 0) --
+	# this is the observable bit that distinguishes the fix.
+	remove_extent ${device} $base_ext_dpa $base_ext_length ""
+	check_extent_cnt ${region} 1
+
+	# The surviving untagged extent is independently removable.
+	remove_extent ${device} $pre_ext_dpa $pre_ext_length ""
+	check_extent_cnt ${region} 0
+
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+
+test_destroy_region_without_extent_removal ()
+{
+	echo ""
+	echo "Test: Destroy region without extent removal"
+	echo ""
+
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+	inject_extent ${device} $pre_ext_dpa $pre_ext_length ""
+	inject_extent ${device} $base_ext_dpa $base_ext_length ""
+	check_extent_cnt ${region} 2
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+
+test_reject_overlapping ()
+{
+	echo ""
+	echo "Test: Rejecting overlapping extents"
+	echo ""
+
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+	inject_extent ${device} $pre_ext_dpa $pre_ext_length ""
+
+	# | 2G non- |      DC region                                        |
+	# |  DC cap |                                                       |
+	# |  ...    |-------------------------------------------------------|
+	# |         |                   |-------------------|               |
+	# |         |                   | (pre)-existing    |               |
+
+	check_extent_cnt ${region} 1
+
+	# Attempt overlapping extent: start halfway through pre_ext, same
+	# length so it straddles the end of pre_ext.
+	#
+	# |         |                   |---------|---------|               |
+	# |         |                   |(pre-ext)| overlap |               |
+
+	partial_ext_dpa="$(($pre_ext_dpa + ($pre_ext_length / 2)))"
+	partial_ext_length=$pre_ext_length
+	inject_extent ${device} $partial_ext_dpa $partial_ext_length ""
+
+	# Should only see the original ext
+	check_extent_cnt ${region} 1
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+# A tag group is one allocation: an extent that fails a per-extent gate
+# (here, overlap with accepted capacity) drops its whole group, not just
+# itself.  CXL r4.0 8.2.10.9.9.3 requires all-or-none for shareable
+# capacity; the host applies the same rule to every tagged group.
+# A chain that re-offers capacity the host already accepted is dropped
+# whole: CXL r4.0 8.2.10.9.9.3 makes an Add response naming a DPA range
+# already added Invalid Physical Address, and a tag group is one
+# allocation.
+test_reject_duplicate()
+{
+	echo ""
+	echo "Test: re-offered accepted capacity drops the group"
+	echo ""
+
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+	inject_extent ${device} $pre_ext_dpa $pre_ext_length ""
+	check_extent_cnt ${region} 1
+
+	# A range inside pre-ext.  The mock refuses a repeated start DPA, so
+	# re-offer its second quarter.
+	#
+	# |         |                   |----|----|---------|               |
+	# |         |                   |(pre-ext)| dup     |               |
+	dup_dpa=$(($pre_ext_dpa + ($pre_ext_length / 4)))
+	dup_length=$(($pre_ext_length / 4))
+
+	# Untagged: its single-extent group is dropped.
+	inject_extent ${device} $dup_dpa $dup_length ""
+	check_extent_cnt ${region} 1
+
+	# A tagged More-chain mixing a new extent with the re-offer: nothing
+	# from the chain is accepted and the tag is never committed.
+	inject_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a" 1
+	inject_extent ${device} $dup_dpa $dup_length "$test_tag_a"
+	check_extent_cnt ${region} 1
+
+	# The good extent alone is still accepted under the tag.
+	inject_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a"
+	check_extent_cnt ${region} 2
+	check_extent ${region} ${base_ext_offset} ${base_ext_length}
+
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+# Two extents of one More-chain that repeat or overlap each other.  The
+# device refuses an Add response naming both (CXL r4.0 8.2.10.9.9.3), so the
+# host must catch the repeat against the chain's own groups, not only
+# against capacity already online.
+test_reject_chain_duplicate()
+{
+	echo ""
+	echo "Test: duplicate extents inside one More-chain drop their group"
+	echo ""
+
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+
+	# The mock refuses a repeated start DPA, so the repeat is the second
+	# quarter of base, offered in the same chain as base itself.
+	#
+	# |         |----|----|----|----|                                   |
+	# |         |        (base)     |                                   |
+	# |         |    |dup |                                             |
+	dup_dpa=$(($base_ext_dpa + ($base_ext_length / 4)))
+	dup_length=$(($base_ext_length / 4))
+
+	# Same tag: the repeat is caught against the group under
+	# construction and the whole group is dropped by the host, before
+	# the Add response.  (The mock, like a real device, refuses a
+	# response naming the range twice; the host must not rely on that.)
+	dup_msgs=$(dmesg_count "already accepted; dropping group")
+	inject_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a" 1
+	inject_extent ${device} $dup_dpa $dup_length "$test_tag_a"
+	check_extent_cnt ${region} 0
+	check_dmesg_logged "already accepted; dropping group" $dup_msgs
+
+	# Two tags in one chain, the second only overlapping the first:
+	#
+	# |         |----|----|----|----|                                   |
+	# |         |        (base)     |                                   |
+	# |         |         |     overlap       |                         |
+	#
+	# The first group is accepted, the second dropped (silently: only
+	# a re-offer of accepted capacity is logged).  Were both reported,
+	# the device would refuse the response and the host would lose the
+	# first group too.
+	ovl_dpa=$(($base_ext_dpa + ($base_ext_length / 2)))
+	ovl_length=$base_ext_length
+	inject_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a" 1
+	inject_extent ${device} $ovl_dpa $ovl_length "$test_tag_b"
+	check_extent_cnt ${region} 1
+	check_extent ${region} ${base_ext_offset} ${base_ext_length}
+
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+# A release record of length 0 names no capacity.  It must be refused and
+# held for the device to retry, neither releasing the extent at its start
+# nor being acknowledged back to the device as capacity the host does not
+# own.
+test_zero_length_release()
+{
+	echo ""
+	echo "Test: zero-length release record is refused"
+	echo ""
+
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+	inject_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a"
+	check_extent_cnt ${region} 1
+
+	# A zero-length record at the extent's own start overlaps nothing and
+	# is acknowledged as untracked; one strictly inside the extent is the
+	# dangerous shape: [start, start - 1] lies within the extent's range.
+	zero_dpa=$(($base_ext_dpa + ($base_ext_length / 2)))
+	held_msgs=$(dmesg_count "names no owned extent; holding for retry")
+	remove_extent ${device} $zero_dpa 0 "$test_tag_a"
+	check_extent_cnt ${region} 1
+	check_extent ${region} ${base_ext_offset} ${base_ext_length}
+	check_dmesg_logged "names no owned extent; holding for retry" $held_msgs
+
+	# The group is still whole, and a proper release of it still works.
+	remove_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a"
+	check_extent_cnt ${region} 0
+
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+test_group_all_or_nothing()
+{
+	echo ""
+	echo "Test: per-extent failure drops the whole tag group"
+	echo ""
+
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+
+	inject_extent ${device} $pre_ext_dpa $pre_ext_length ""
+	check_extent_cnt ${region} 1
+
+	# | 2G non- |      DC region                                        |
+	# |  DC cap |                                                       |
+	# |  ...    |-------------------------------------------------------|
+	# |         |--------|          |---------|---------|               |
+	# |         | (base) |          |(pre-ext)| overlap |    tag_a      |
+	#
+	# One tagged More-chain: base is fine on its own, the closing record
+	# overlaps pre-ext.  The group is refused whole, so base must not
+	# surface either.
+	partial_ext_dpa="$(($pre_ext_dpa + ($pre_ext_length / 2)))"
+	inject_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a" 1
+	check_extent_cnt ${region} 1
+	inject_extent ${device} $partial_ext_dpa $pre_ext_length "$test_tag_a"
+	check_extent_cnt ${region} 1
+	check_extent ${region} ${pre_ext_offset} ${pre_ext_length}
+
+	# A refused group was never committed, so the tag is still free:
+	# the same extent offered on its own is accepted.
+	inject_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a"
+	check_extent_cnt ${region} 2
+	check_extent ${region} ${base_ext_offset} ${base_ext_length}
+
+	remove_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a"
+	remove_extent ${device} $pre_ext_dpa $pre_ext_length ""
+	check_extent_cnt ${region} 0
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+# Same on the shareable memdev, where the spec mandates it: a shareable
+# group acknowledged with a subset is an Invalid Extent List.
+test_shared_group_all_or_nothing()
+{
+	echo ""
+	echo "Test: shareable group with one bad extent is refused whole"
+	echo ""
+
+	region=$(create_dcd_region ${shareable_mem} ${shareable_decoder})
+	check_region ${region} ${shareable_dra_size}
+
+	inject_shared_extent ${shareable_device} $pre_ext_dpa $pre_ext_length \
+		"$test_tag_b" "" 0
+	check_extent_cnt ${region} 1
+
+	# seq 0 is fine, seq 1 overlaps the accepted tag_b extent: the
+	# whole tag_a group is refused.
+	partial_ext_dpa="$(($pre_ext_dpa + ($pre_ext_length / 2)))"
+	inject_shared_extent ${shareable_device} $base_ext_dpa $base_ext_length \
+		"$test_tag_a" 1 0
+	check_extent_cnt ${region} 1
+	inject_shared_extent ${shareable_device} $partial_ext_dpa $pre_ext_length \
+		"$test_tag_a" "" 1
+	check_extent_cnt ${region} 1
+
+	# tag_a was never committed: the good extent alone is accepted.
+	inject_shared_extent ${shareable_device} $base_ext_dpa $base_ext_length \
+		"$test_tag_a" "" 0
+	check_extent_cnt ${region} 2
+
+	remove_extent ${shareable_device} $base_ext_dpa $base_ext_length "$test_tag_a" "" 0
+	remove_extent ${shareable_device} $pre_ext_dpa $pre_ext_length "$test_tag_b" "" 0
+	check_extent_cnt ${region} 0
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+test_two_regions()
+{
+	echo ""
+	echo "Test: create 2 regions in the same DC partition"
+	echo ""
+	region_size=$(($dra_size / 2))
+	region=$(create_dcd_region ${mem} ${decoder} ${region_size})
+	check_region ${region} ${region_size}
+
+	region_two=$(create_dcd_region ${mem} ${decoder} ${region_size})
+	check_region ${region_two} ${region_size}
+
+	destroy_region ${region_two}
+	check_not_region ${region_two}
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+test_group_spanning_regions()
+{
+	echo ""
+	echo "Test: tag group with an extent in each of two regions is dropped"
+	echo ""
+	region_size=$(($dra_size / 2))
+	region=$(create_dcd_region ${mem} ${decoder} ${region_size})
+	check_region ${region} ${region_size}
+	region_two=$(create_dcd_region ${mem} ${decoder} ${region_size})
+	check_region ${region_two} ${region_size}
+
+	# One More-chain, one tag, first extent in the first region's DPA
+	# half, second in the other region's: a tag group is confined to a
+	# region, so the whole group is dropped and neither region surfaces
+	# an extent.
+	span_dpa=$(($base_dpa + $region_size + $pre_ext_offset))
+	inject_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a" 1
+	check_extent_cnt ${region} 0
+	check_extent_cnt ${region_two} 0
+	inject_extent ${device} $span_dpa $pre_ext_length "$test_tag_a"
+	check_extent_cnt ${region} 0
+	check_extent_cnt ${region_two} 0
+
+	# The same two extents offered as separate single-extent groups,
+	# one tag each, are fine: the rule is about the group, not the DPA.
+	inject_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a"
+	check_extent_cnt ${region} 1
+	inject_extent ${device} $span_dpa $pre_ext_length "$test_tag_b"
+	check_extent_cnt ${region_two} 1
+	remove_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a"
+	remove_extent ${device} $span_dpa $pre_ext_length "$test_tag_b"
+	check_extent_cnt ${region} 0
+	check_extent_cnt ${region_two} 0
+
+	destroy_region ${region_two}
+	check_not_region ${region_two}
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+test_more_bit()
+{
+	echo ""
+	echo "Test: More bit"
+	echo ""
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+	inject_extent ${device} $pre_ext_dpa $pre_ext_length "" 1
+	# More bit should hold off surfacing extent until the more bit is 0
+	check_extent_cnt ${region} 0
+	inject_extent ${device} $base_ext_dpa $base_ext_length ""
+	check_extent_cnt ${region} 2
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+test_driver_tear_down()
+{
+	echo ""
+	echo "Test: driver remove tear down"
+	echo ""
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+	inject_extent ${device} $pre_ext_dpa $pre_ext_length ""
+	check_extent ${region} ${pre_ext_offset} ${pre_ext_length}
+	# remove driver releases extents; the add before it is refused
+	modprobe -r dax_cxl
+	check_extent_cnt ${region} 0
+}
+
+test_driver_bring_up()
+{
+	# leave region up, driver removed.
+	echo ""
+	echo "Test: no driver inject refused"
+	echo ""
+	check_region ${region} ${dra_size}
+	# No dax driver bound: the add is refused, not held for a later probe
+	inject_extent ${device} $pre_ext_dpa $pre_ext_length ""
+	check_extent_cnt ${region} 0
+
+	# The driver registers from a workqueue and probes asynchronously;
+	# wait for the probe before offering the extent again.
+	modprobe dax_cxl
+	wait_dax_region_probe ${region}
+	inject_extent ${device} $pre_ext_dpa $pre_ext_length ""
+	check_extent_cnt ${region} 1
+
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+test_driver_reload()
+{
+	test_driver_tear_down
+	test_driver_bring_up
+}
+
+
+# A second tagged Add-event reusing a previously committed tag must be
+# dropped by the cross-More uniqueness gate (firmware-bug path).  Skipped
+# for the null UUID.
+test_cross_more_uniqueness()
+{
+	echo ""
+	echo "Test: cross-More uniqueness drops second event with same tag"
+	echo ""
+
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+
+	# First Add-event (single extent) commits tag_a at base_ext_dpa.
+	inject_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a"
+	check_extent_cnt ${region} 1
+
+	# Second Add-event reuses tag_a at a different DPA: must be dropped.
+	inject_extent ${device} $pre_ext_dpa $pre_ext_length "$test_tag_a"
+	check_extent_cnt ${region} 1
+
+	# The original tag_a allocation is still there and releasable.
+
+	remove_extent ${device} $base_ext_dpa $base_ext_length "$test_tag_a"
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+# Shareable-partition test: two extents in one tagged More-chain with
+# device-stamped seq 0..1.  Per CXL r4.0 Table 8-230 a shareable n-extent
+# allocation is numbered 0..n-1.  Uses the shareable memdev (serial 0xDCDC).
+test_shared_extent_inject()
+{
+	echo ""
+	echo "Test: shared extent inject on shareable partition"
+	echo ""
+
+	region=$(create_dcd_region ${shareable_mem} ${shareable_decoder})
+	check_region ${region} ${shareable_dra_size}
+
+	inject_shared_extent ${shareable_device} $base_ext_dpa $base_ext_length \
+		"$test_tag_b" 1 0
+	check_extent_cnt ${region} 0
+	inject_shared_extent ${shareable_device} $pre_ext_dpa $pre_ext_length \
+		"$test_tag_b" "" 1
+	check_extent_cnt ${region} 2
+
+
+	remove_extent ${shareable_device} $base_ext_dpa $base_ext_length "$test_tag_b" 1 0
+	remove_extent ${shareable_device} $pre_ext_dpa $pre_ext_length "$test_tag_b" "" 1
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+# Shareable extents must arrive with a dense 0..n-1 shared_extn_seq (CXL
+# r4.0 Table 8-230).  A gap (0, 2) is refused by the cxl-side density
+# check so the group never materializes.  Uses the shareable memdev.
+test_seq_integrity_gap()
+{
+	echo ""
+	echo "Test: shareable extents with seq gap (0,2) are refused"
+	echo ""
+
+	region=$(create_dcd_region ${shareable_mem} ${shareable_decoder})
+	check_region ${region} ${shareable_dra_size}
+
+	# A shareable group's sequence numbers are 0..n-1 (Table 8-230): a
+	# gap drops the whole group before the Add response.
+	gap_msgs=$(dmesg_count "must be dense 0..n-1")
+	inject_shared_extent ${shareable_device} $base_ext_dpa $base_ext_length \
+		"$test_tag_b" 1 0
+	check_extent_cnt ${region} 0
+	inject_shared_extent ${shareable_device} $pre_ext_dpa $pre_ext_length \
+		"$test_tag_b" "" 2
+	check_extent_cnt ${region} 0
+	check_dmesg_logged "must be dense 0..n-1" $gap_msgs
+
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+# CXL_DCD_EXTENT_ALIGN is 2M; an extent that is not 2M-aligned must drop
+# the whole group.  Inject a 64M extent at a 1M-offset DPA.
+test_alignment_rejection()
+{
+	echo ""
+	echo "Test: misaligned extent drops the group"
+	echo ""
+
+	region=$(create_dcd_region ${mem} ${decoder})
+	check_region ${region} ${dra_size}
+
+	# 1M past base — not 2M aligned
+	mis_dpa=$(($base_ext_dpa + 0x100000))
+	inject_extent ${device} $mis_dpa $base_ext_length ""
+	check_extent_cnt ${region} 0
+
+	destroy_region ${region}
+	check_not_region ${region}
+}
+
+
+test_event_reporting()
+{
+	# Test event reporting
+	# results expected
+	num_dcd_events_expected=2
+
+	echo "Test: Prep event trace"
+	echo "" > /sys/kernel/tracing/trace
+	echo 1 > /sys/kernel/tracing/events/cxl/enable
+	echo 1 > /sys/kernel/tracing/tracing_on
+
+	inject_extent ${device} $base_ext_dpa $base_ext_length ""
+	remove_extent ${device} $base_ext_dpa $base_ext_length ""
+
+	echo 0 > /sys/kernel/tracing/tracing_on
+
+	echo "Test: Events seen"
+	trace_out=$(cat /sys/kernel/tracing/trace)
+
+	# Look for DCD events
+	num_dcd_events=$(grep -c "cxl_dynamic_capacity" <<< "${trace_out}")
+	echo "     LOG     (Expected) : (Found)"
+	echo "     DCD events    ($num_dcd_events_expected) : $num_dcd_events"
+
+	if [ "$num_dcd_events" -ne $num_dcd_events_expected ]; then
+		err "$LINENO"
+	fi
+}
+
+
+# ========================================================================
+# main()
+# ========================================================================
+
+modprobe -r cxl_test
+modprobe cxl_test
+
+# The mock stamps a single cxl_mem instance with this serial (0xDCDC).
+# That memdev's DC partition is advertised as shareable in CDAT and is
+# the only one that can host the shared-extent tests.  All other DCD
+# memdevs stay non-shareable and host the rest of the suite.
+MOCK_DC_SHAREABLE_SERIAL=56540
+
+readarray -t memdevs < <("$CXL" list -b cxl_test -Mi | jq -r '.[].memdev')
+
+shareable_mem=""
+shareable_decoder=""
+shareable_bus=""
+shareable_device=""
+shareable_dra_size=""
+
+for cand in ${memdevs[@]}; do
+	cand_dra=$($CXL list -m $cand | jq -r '.[].dynamic_ram_1_size')
+	if [ "$cand_dra" == "null" ]; then
+		continue
+	fi
+	cand_decoder=$($CXL list -b cxl_test -D -d root -m "$cand" |
+		  jq -r ".[] |
+		  select(.volatile_capable == true) |
+		  select(.nr_targets == 1) |
+		  select(.max_available_extent >= ${cand_dra}) |
+		  .decoder")
+	if [[ -z "$cand_decoder" ]]; then
+		continue
+	fi
+	cand_serial=$($CXL list -m $cand | jq -r '.[].serial')
+	cand_bus=`"$CXL" list -b cxl_test -m ${cand} | jq -r '.[].bus'`
+	cand_device=$($CXL list -m $cand | jq -r '.[].host')
+
+	if [ "$cand_serial" == "$MOCK_DC_SHAREABLE_SERIAL" ]; then
+		if [ -z "$shareable_mem" ]; then
+			shareable_mem="$cand"
+			shareable_decoder="$cand_decoder"
+			shareable_bus="$cand_bus"
+			shareable_device="$cand_device"
+			shareable_dra_size="$cand_dra"
+		fi
+	else
+		if [ -z "$mem" ]; then
+			mem="$cand"
+			decoder="$cand_decoder"
+			bus="$cand_bus"
+			device="$cand_device"
+			dra_size="$cand_dra"
+		fi
+	fi
+
+	if [ -n "$mem" ] && [ -n "$shareable_mem" ]; then
+		break
+	fi
+done
+
+echo "TEST: non-shareable bus:${bus} decoder:${decoder} mem:${mem} device:${device} size:${dra_size}"
+echo "TEST: shareable     bus:${shareable_bus} decoder:${shareable_decoder} mem:${shareable_mem} device:${shareable_device} size:${shareable_dra_size}"
+
+if [ "$decoder" == "" ] || [ "$device" == "" ] || [ "$dra_size" == "" ]; then
+	echo "No non-shareable mem device/decoder found with DCD support"
+	exit 77
+fi
+
+if [ "$shareable_mem" == "" ]; then
+	echo "No shareable mem device found (mock did not stamp MOCK_DC_SHAREABLE_SERIAL)"
+	exit 77
+fi
+
+# testing pre existing extents must be called first as the extents were created
+# by cxl-test being loaded
+test_pre_existing_extents
+test_untagged_extents_not_grouped
+# These two run on the shareable memdev (serial $MOCK_DC_SHAREABLE_SERIAL).
+test_shared_extent_inject
+test_seq_integrity_gap
+test_cross_more_uniqueness
+test_alignment_rejection
+test_destroy_region_without_extent_removal
+test_reject_overlapping
+test_reject_duplicate
+test_reject_chain_duplicate
+test_zero_length_release
+test_group_all_or_nothing
+test_shared_group_all_or_nothing
+test_two_regions
+test_group_spanning_regions
+test_more_bit
+test_driver_reload
+test_event_reporting
+
+modprobe -r cxl_test
+
+check_dmesg "$LINENO"
+
+exit 0
diff --git a/test/meson.build b/test/meson.build
index 0af19db..dd749e4 100644
--- a/test/meson.build
+++ b/test/meson.build
@@ -181,6 +181,7 @@ cxl_mbox_sh = find_program('cxl-mbox.sh')
 cxl_kunit = find_program('cxl-kunit.sh')
 cxl_region_finer_gran = find_program('cxl-region-finer-gran.sh')
 cxl_back_invalidate = find_program('cxl-back-invalidate.sh')
+cxl_dcd = find_program('cxl-dcd.sh')
 
 tests = [
   [ 'libndctl',               libndctl,		  'ndctl' ],
@@ -222,6 +223,7 @@ tests = [
   [ 'cxl-kunit.sh',           cxl_kunit,          'cxl'   ],
   [ 'cxl-region-finer-gran.sh', cxl_region_finer_gran, 'cxl' ],
   [ 'cxl-back-invalidate.sh', cxl_back_invalidate, 'cxl'   ],
+  [ 'cxl-dcd.sh',             cxl_dcd,            'cxl'   ],
 ]
 
 if get_option('destructive').enabled()
-- 
2.43.0

