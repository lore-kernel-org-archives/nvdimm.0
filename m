Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366377;
	b=GUZjGEe7sa3afXRbstOaBh7vwMRdIsfODS9/uUrlypvEjlOk7nGRat+9QD9x9JOsdtv6
	 f/PsqwJIb9u0sgyKtAonBZPelqSYTm8IFNJFqFfiWM6hh11JOV0FBd8G3qyETIBQaxDc0
	 NEFyR0l3Vji7k2IIvyPR/doX6xeLXJ+L9oGSnLpdQ6wUR43OGb0y71kle8vyTVKE17dgg
	 38qeWiGCtGSoSmKPPznWYWH2BgSmUgRtmfbKqgz+jXR5hyXnn+FqLE3uDyBkPeZcJ6/nY
	 MP8EDgl7imTsJEJaF183+65QbiAigdQgvY5zHP5432uX6KGtmJmLY+36gNkyoX6f8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=QQzLdbtD0fvo/OyEF69O6Unff9D8kFDIlY/iugGwmvA=;
	b=XDV0LgV1iVWZwhy3iEdCjNmLx0W+Ol1Fo8+zfzG/1TpOGR20+Q5+p9pP7twaLbuYz/i8
	 PU6Q+XNrOg+j557mGyDQUfkwXb1fRPzFtyiSRebEmugGOKdClbvuQrgxIvPSs8RKUvTVg
	 UH5wg3TuAQK5NrfdH353lZ7z5VDcuzKjAaMRti/T3X+CjXkW81TaSWwQM/RNYi2mH//ws
	 aKTnK6Rw2z8Evfom7pxuHyNAelI20Mb45tU4uqhLGH1qBdDnkFOvEeTc/jy2CxVyHC5ZN
	 sPGt1qszVTMDq8P9Mcnpd2zCAQqmyHiWhE56i6I/slmf2WrmgU4+59Sx2GUnmaRokJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=M6gDaRVP;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A4F606A322
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 20:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A4F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=M6gDaRVP
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9217fbf97fbso10371976d6.2
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 12:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366375; x=1797971175; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQzLdbtD0fvo/OyEF69O6Unff9D8kFDIlY/iugGwmvA=;
        b=M6gDaRVPpE/ZwSkZXXxHFChnlZ2HzAW3oad6aGZHl3VXj5zpK6URVozsUbRCZdv4Ie
         A7Reu2x225gGSkvbhCXUDcfPVK7hSh0NGBktZYHtjW3l999Rr1DFW9ZlsSv31gb6OXTR
         3yc6ESHgeVUFF4rCcf/xiBIGZAsB7av9bHFdBQCkNOuoUdvJMNaapgQOIH7INf3r6gJm
         +gTgs6QR/US+dnub2e246VPFlGTY15n2BuScoiJ9bcTTItu6HRdwECjTRr50WFfmahw9
         vPKCaWoVbcf+IakBm/2vmNvq/t4/of53JE4t3WW8v5v/O20PQiJcEXMBwuu+qBjVco+B
         XGCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366375; x=1797971175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQzLdbtD0fvo/OyEF69O6Unff9D8kFDIlY/iugGwmvA=;
        b=V684KEMJvQziXJB2Hjom4pYl9DnC4BDZNQKX/ESkZBPRrkuNG5CyIyIKfJG/+OfeG3
         uhLQQd6bMisnoZKMA4S26/3dsUINiIMmTN4mmYnmG/KGewS47kIUiT8GzF9RYiWG+yPH
         b9xRP48v+6tjFpeD0ZfLdrx54bCdNA+sI26MHBzi6zsa5Nmht1KINTqWSoKWoiVfqHcH
         BGVJzCw8f2tXshw/tb8YbttNn2H5xcE7Et4Wzv2FkLHX4Lqbn49rCWUt+vkwk4tQdMv4
         +sU1afxpTkVp4dxdzp3dTzg60OfeF6UOfzWtEn/LmmcUiTEhCljOAyivzo2i8aFwsLxm
         Mcvg==
X-Gm-Message-State: AB4q+uFoL4Q/k49ueHas0ep1BkTBi0mNuh7BKYfRO9W7kOgpxrs7d9E2
	2ltI9c5Z+YAKagsVOaT63U4sIF1wL6lsj0DJA7z87B+Smhz7cF8tYybl2UJOpYKWrg0=
X-Gm-Gg: AZFdTZeRrc1YoYKTeNYcYq9+CadJ9mYnySC8Wk3zguiSWBBs9Y5Ayoy8XSXUJQ6IxZC
	IhHSnel/g59ez0wuJHNGO5589j+7GDVw8JgN56IHVLpPbusC9mffglKf775TtvWden3/w2dEXtw
	RU2PO5zLl4a9XRyo7FfYRCnYhXz0f1DUgXaaCFVYlSdA8uVArp9sM2J40srcEvkW9drNM5NTOGe
	fPt6UEv824lFd74FiJ+S6IICyeMSgUCMv0o4i56rMMhue8WJbIbmcJS2BqGFpv2OyHbWI+aFr6s
	mujxPAcOE5rKWxfRoFQcmoOaMZvfo4KF5VhJmnikJL1XxfCD1DGHmHHUWx3i43H//beMLLUdFcV
	4+NO15740+TazXc3PDV015b7M3tTJ6jdqskPFwmyouPD42No4+xsqNf5O3dgdzRhkz6vmNv9PZj
	JcjVt/xEn/55cGTnpcGF7RI+JYVHxmgEf/L1/jjwZGekknfNiOkZ1awt+qK2NY7T2Rheyqb/dOm
	FjvXgYlKHfsodn+8+x6nuSx+WdBNYJPaw0P1VNacjBzexTJmZscjFOPCzpg0r921AgJR0qiMy7X
	FazksW7nDrTlWKIo+Aahk+TtrFHaTevh3mOaFsOEzfcmmW3TY5eZdtwzo2HehEKjazXFGVpcpQx
	ukfn1sg==
X-Received: by 2002:a05:6214:21e9:b0:921:dd0e:2ca4 with SMTP id 6a1803df08f44-924358f62e7mr7391256d6.36.1797366375597;
        Tue, 15 Dec 2026 12:26:15 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:15 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:53 -0500
Subject: [ndctl PATCH v2 7/7] test/daxctl-devices.sh: cover dax kmem
 whole-device hotplug state
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-7-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Add a case, run after the existing ones, that walks a system-ram
device through daxX.Y/state: online-memory from 'offline' and from
'unplugged', unplug-memory, and the stale states that per-block changes
leave behind:

- offline-memory leaves 'online_movable' in daxX.Y/state, 'daxctl list'
  reports 'inconsistent', and online-memory then onlines per-block
- a block offlined out-of-band is unplugged with the rest, and the
  unplugged device then converts to devdax
- with every block offlined out-of-band, 'reconfigure-device -m devdax'
  without --force succeeds and the blocks are removed

Memory block state and presence are read from /sys/devices/system/memory
for the blocks covering the device's resource and size, rather than
through libdaxctl. The case is skipped on kernels older than 7.3, which
added daxX.Y/state; on newer kernels a missing attribute fails the test.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 test/daxctl-devices.sh | 119 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/test/daxctl-devices.sh b/test/daxctl-devices.sh
index 659428d..e2043e1 100755
--- a/test/daxctl-devices.sh
+++ b/test/daxctl-devices.sh
@@ -67,6 +67,57 @@ daxctl_get_mode()
 	"$DAXCTL" list -d "$1" | jq -er '.[].mode'
 }
 
+daxctl_get_hotplug_state()
+{
+	"$DAXCTL" list -d "$1" | jq -er '.[].hotplug_state'
+}
+
+# print the first and last memory block index of a dax device's range
+dax_memblock_range()
+{
+	local dev="/sys/bus/dax/devices/$1"
+	local bs start size
+
+	bs=$((0x$(cat /sys/devices/system/memory/block_size_bytes)))
+	start=$(($(cat "$dev/resource")))
+	size=$(cat "$dev/size")
+	echo "$(((start + bs - 1) / bs)) $(((start + size) / bs - 1))"
+}
+
+# check the device's memory blocks in sysfs, independent of libdaxctl
+# $2: 'online', 'offline' or 'removed'
+check_memblocks()
+{
+	local first last i blk
+
+	read -r first last <<< "$(dax_memblock_range "$1")"
+	(( first <= last ))
+	for ((i = first; i <= last; i++)); do
+		blk="/sys/devices/system/memory/memory$i"
+		if [[ $2 == "removed" ]]; then
+			[[ ! -e $blk ]]
+		else
+			[[ $(cat "$blk/state") == "$2" ]]
+		fi
+	done
+}
+
+offline_memblocks()
+{
+	local first last i
+
+	read -r first last <<< "$(dax_memblock_range "$1")"
+	for ((i = first; i <= last; i++)); do
+		echo offline > "/sys/devices/system/memory/memory$i/state"
+	done
+}
+
+check_hotplug_state()
+{
+	[[ $(cat "/sys/bus/dax/devices/$1/state") == "$2" ]]
+	[[ $(daxctl_get_hotplug_state "$1") == "$2" ]]
+}
+
 set_online_policy()
 {
 	echo "online" > /sys/devices/system/memory/auto_online_blocks
@@ -138,9 +189,77 @@ daxctl_test()
 	restore_online_policy
 }
 
+daxctl_test_hotplug_state()
+{
+	local daxdev first last
+
+	daxdev=$(daxctl_get_dev "$testdev")
+	test -n "$daxdev"
+
+	save_online_policy
+	unset_online_policy
+	"$DAXCTL" reconfigure-device -N -m system-ram "$daxdev"
+	if [[ ! -f /sys/bus/dax/devices/$daxdev/state ]]; then
+		echo "$daxdev: missing state attribute, kmem lacks atomic hotplug"
+		return 1
+	fi
+	check_hotplug_state "$daxdev" "offline"
+
+	# offline -> unplugged -> online_movable
+	"$DAXCTL" online-memory "$daxdev"
+	check_memblocks "$daxdev" "online"
+	check_hotplug_state "$daxdev" "online_movable"
+
+	"$DAXCTL" unplug-memory "$daxdev"
+	check_memblocks "$daxdev" "removed"
+	check_hotplug_state "$daxdev" "unplugged"
+
+	"$DAXCTL" online-memory "$daxdev"
+	check_memblocks "$daxdev" "online"
+	check_hotplug_state "$daxdev" "online_movable"
+
+	# offline-memory leaves the blocks present, so state goes stale
+	"$DAXCTL" offline-memory "$daxdev"
+	check_memblocks "$daxdev" "offline"
+	[[ $(cat "/sys/bus/dax/devices/$daxdev/state") == "online_movable" ]]
+	[[ $(daxctl_get_hotplug_state "$daxdev") == "inconsistent" ]]
+
+	# stale 'online_movable' with all blocks offline: onlined per-block
+	"$DAXCTL" online-memory "$daxdev"
+	check_memblocks "$daxdev" "online"
+	check_hotplug_state "$daxdev" "online_movable"
+
+	# one block offlined out-of-band, then unplugged with the rest
+	read -r first last <<< "$(dax_memblock_range "$daxdev")"
+	echo offline > "/sys/devices/system/memory/memory$first/state"
+	[[ $(daxctl_get_hotplug_state "$daxdev") == "inconsistent" ]]
+	"$DAXCTL" unplug-memory "$daxdev"
+	check_memblocks "$daxdev" "removed"
+	check_hotplug_state "$daxdev" "unplugged"
+
+	# an unplugged device converts to devdax
+	"$DAXCTL" reconfigure-device -m devdax "$daxdev"
+	[[ $(daxctl_get_mode "$daxdev") == "devdax" ]]
+	check_memblocks "$daxdev" "removed"
+
+	# all blocks offlined out-of-band, then converted without --force
+	"$DAXCTL" reconfigure-device -N -m system-ram "$daxdev"
+	check_hotplug_state "$daxdev" "offline"
+	"$DAXCTL" online-memory "$daxdev"
+	check_memblocks "$daxdev" "online"
+	offline_memblocks "$daxdev"
+	"$DAXCTL" reconfigure-device -m devdax "$daxdev"
+	[[ $(daxctl_get_mode "$daxdev") == "devdax" ]]
+	check_memblocks "$daxdev" "removed"
+
+	restore_online_policy
+}
+
 find_testdev
 setup_dev
 rc=1
 daxctl_test
+check_min_kver "7.3" || { reset_dev; do_skip "may lack dax kmem hotplug state"; }
+daxctl_test_hotplug_state
 reset_dev
 exit 0

-- 
2.56.1

