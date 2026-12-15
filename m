Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366376;
	b=3B8h6BejyAQzFykIqaS9zqUxOLnqrbtxhTnHXfoT0pjO1KuAV7WSyiflVMxYevfCZr4M
	 F80udaMkjemZVzBEP493oIyG4T94OUj5NWm92xRugU5rwEG7gCX3IMjh6aYAgpXPqMxM1
	 dR/4q694UxeWMTOna9Z4PRfWiGy6mPn7Z8PORdQCu7yaTjfySD11aBN8Wy7LZDFA8fNpz
	 Rr+dx5JiYmNWeJq2Iqs/usxmUhOxejqoltCECPzeApC02f5hFfvtPucbHMUIHY6alpcYw
	 x+MT1eCk0iYrmAsKiIo8PVXnxteXHBwgrTsi7y5tAAndlmdJS7byfsrsukc0p0xr2Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=TlNX3D2pNHiZo2/SRqRf7xlD+olfZJoS0eQHNKd2s9k=;
	b=UWs2D8z/MrIBXkIajo2eu0LnNUU/rRbngILaXg4RR+A1jRex6W2RX4AJukO6EWcAAWey
	 Qr0mPNeCRU2Nke+mHN4rsSxP1oU2u1R8MKANENYHqmmzM/NL5/DR7H2G4m8fwP524GogS
	 bWD2Y7oN+j4FH+q++R0mmCGdstTn0v7P+ggqfPrbUNBZD/VFaMDSVlpnwWuN2yodaAqI1
	 Ac9/j6QreqSCunw/7sP71TKCtNNYu+QwAc8wiFGByiA9DYxuF6mx8rqETEzkygZ2cATzf
	 pGAhc6rjqpT1FWMj0X3Mtz0YJK7YTWzUe9qSCH13MGO7g8211ZOOY+Wvz0pf7DGI3sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=EtUh1fr2;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0FC606A31F
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 20:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=EtUh1fr2
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9215934a14cso10585426d6.0
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 12:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366375; x=1797971175; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TlNX3D2pNHiZo2/SRqRf7xlD+olfZJoS0eQHNKd2s9k=;
        b=EtUh1fr21rOu/NGW3RHngHn/OpFDeWKxR76osQx78PBn1od6EkBnGU5vqSf/ikavY3
         xhLZxiIFbPKZpCOwJmgtxRKMdz20oPjJc9iMP2yp/iSJ2XclHc0ar1OyK3g/PakGGJAl
         A9oP8K4qO1XIQYxTon/6hWmQvFB3fN3LaA82DA1uHDJX1HZDYLukapYwFMFubaeGhvJI
         AnvAmrLmmVX5DxPvb5HeM3CqITeVJXZ5To6cNp/p78qMowIV27HrzEVZCwk37KamFgsW
         ukJOerY2HIwdrVai4Miq0vY0HssgKL6Vtv82YXlKL+xC1w3Q1WDwYXpPMUHeUwpRYha2
         JL/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366375; x=1797971175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TlNX3D2pNHiZo2/SRqRf7xlD+olfZJoS0eQHNKd2s9k=;
        b=nYuw9lM17kidA4F0CgzsXUvgIxp3/BY3ug+0clMuBlJNoFO3NSmwrqRSxEBiycEHII
         icTWJHOEWV8wTKw3muf1iuC07+ZKsLYaw0k2rV4vdRZNWaHdybtjESpad2CGG2ztkQ/Y
         mAW/cnp+2nYyS2yU0yigZk20oRBWS0aK14uwQdMlUDWDaPrFU21puvJSqtyUPeCunEEN
         yO6ggDLLvOXKS2TJI2huIXjfTWtaVRS4vEdmo3Ibci392GYMMyYPjKLTt+9F7NmwAmfy
         j2JHmFR/JEHX4wnI9qfrho6ctcMppr005m8gedWGv2jezrwCHNc71IJ8XDImFbKT5Ms9
         oDsw==
X-Gm-Message-State: AB4q+uGaOmvc1Lbxf3JVFz4yVLMklIOSbol+vFntqU08QNj/Q+hLOIgr
	9mIrood3ElMEaE5FVMKhvw3xDsA+m9Dg5cUp3ou+zEcZUgz+IWPgai3SRI4NYlpbrX8=
X-Gm-Gg: AZFdTZcT99g+sjOQrOIVzdL/wUx1PhbPYx/XYMfnwFmkVbiSmuPDNfcALF+ZkvVjRcm
	rjHrSHNCtelp8c0H90jrle0sSilrg9ji6ErJkY6Uhg7JGjaQVj6vHv74gUEnqXp5XGW1WqTwryF
	GV7nkjBAvzZySV+GYYLLqFEn8QMg+Y7ULmg3VZA1dtrf0s9H7akLBcCTj221uRaymF+SxPXUtL/
	BbVANE7tgZ2Kqx98pK2jb0hF/AyJXj8HTYv0Bnx6MuaUk+L7trP3ZjYY8IN/XwRNjw0T5i6yeRv
	opYhcvTe8JwceUUMeDTTecbRMUeP44rvGRkx4MxSgurzCcZsjnl6suuj7Z1PeHcTBUB+XM0Zdnm
	vw+MiVF4CeYQ6AfLy/oZNRQqdMqhwsNiBxaV+MQvjjCC2mlhrCYd/ADRlNXkEbpXL19+6GcJyoq
	oSEl1yd+mQrFUBMhwl/wsTUWjp2ug2jgi2ILw2DTt1WH4SEuG/iXvJcJx8Hh/x08d8LmmFH15bK
	30H7/SVtiqueXEteXZeRm5BzMTRxgk9647+TZOSua+zYKTKKBGMuQaleg7nMCrQy3HxBXMI4QPg
	IfsGA9KQzL7BTD/gnjRTG+M1Y5CFdTseCNg7Lv4WNswmFEtxnBRUd1rTfJtMG1e7Pe5ysU/nI3l
	oUMW2i2A=
X-Received: by 2002:ad4:5f4d:0:b0:923:cd59:f39 with SMTP id 6a1803df08f44-9243683af84mr2603166d6.51.1797366375076;
        Tue, 15 Dec 2026 12:26:15 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:14 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:52 -0500
Subject: [ndctl PATCH v2 6/7] Documentation: describe atomic whole-device
 hotplug in daxctl man pages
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
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-6-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Document how online-memory and reconfigure-device use daxX.Y/state
where available: a block that another agent onlines between daxctl's
check and its unplug is offlined by the unplug, and a device whose
memory cannot be added back is left unplugged. Point offline-memory at
unplug-memory, describe 'hotplug_state' in daxctl-list, and add it to
the sample output in daxctl-list and cxl-list.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/cxl/cxl-list.txt                     |  3 ++-
 Documentation/daxctl/daxctl-list.txt               | 24 ++++++++++++++++++++++
 Documentation/daxctl/daxctl-offline-memory.txt     |  7 ++++++-
 Documentation/daxctl/daxctl-online-memory.txt      | 12 ++++++++++-
 Documentation/daxctl/daxctl-reconfigure-device.txt | 10 +++++++++
 5 files changed, 53 insertions(+), 3 deletions(-)

diff --git a/Documentation/cxl/cxl-list.txt b/Documentation/cxl/cxl-list.txt
index 193860b..281a236 100644
--- a/Documentation/cxl/cxl-list.txt
+++ b/Documentation/cxl/cxl-list.txt
@@ -419,7 +419,8 @@ OPTIONS
         "align":2097152,
         "mode":"system-ram",
         "online_memblocks":0,
-        "total_memblocks":4
+        "total_memblocks":4,
+        "hotplug_state":"offline"
       }
     ]
   }
diff --git a/Documentation/daxctl/daxctl-list.txt b/Documentation/daxctl/daxctl-list.txt
index 5a6a98e..a7527e5 100644
--- a/Documentation/daxctl/daxctl-list.txt
+++ b/Documentation/daxctl/daxctl-list.txt
@@ -22,6 +22,12 @@ list' with no options is equivalent to:
 [verse]
 daxctl list --devices
 
+On kernels that support atomic whole-device hotplug, 'hotplug_state'
+reports /sys/bus/dax/devices/daxX.Y/state for system-ram devices
+('unplugged', 'offline', 'online', 'online_kernel' or 'online_movable'),
+or 'inconsistent' if the device's memory blocks disagree with it (e.g.
+after blocks were onlined or offlined individually).
+
 EXAMPLE
 -------
 ----
@@ -38,6 +44,24 @@ EXAMPLE
 }
 ----
 
+A system-ram device on a kernel with atomic whole-device hotplug:
+----
+# daxctl list --dev=dax0.0
+[
+  {
+    "chardev":"dax0.0",
+    "size":4225761280,
+    "target_node":1,
+    "align":2097152,
+    "mode":"system-ram",
+    "online_memblocks":31,
+    "total_memblocks":31,
+    "movable":true,
+    "hotplug_state":"online_movable"
+  }
+]
+----
+
 OPTIONS
 -------
 -r::
diff --git a/Documentation/daxctl/daxctl-offline-memory.txt b/Documentation/daxctl/daxctl-offline-memory.txt
index ba06287..caef0f2 100644
--- a/Documentation/daxctl/daxctl-offline-memory.txt
+++ b/Documentation/daxctl/daxctl-offline-memory.txt
@@ -41,6 +41,11 @@ to the system-ram mode. If one or more blocks are already offline, attempt to
 offline the remaining blocks. If all blocks were already offline, print a
 message and return success without actually doing anything.
 
+The offlined blocks remain present, and another agent (udev rules,
+/sys/devices/system/memory/auto_online_blocks) may online them again.
+To offline and remove the memory in one operation, see
+'daxctl-unplug-memory'.
+
 This is complementary to the 'daxctl-online-memory' command, and may be used
 when it is wished to offline the memory sections, but not convert the device
 back to 'devdax' mode.
@@ -69,4 +74,4 @@ include::../copyright.txt[]
 
 SEE ALSO
 --------
-linkdaxctl:daxctl-reconfigure-device[1],daxctl-online-memory[1]
+linkdaxctl:daxctl-reconfigure-device[1],daxctl-online-memory[1],daxctl-unplug-memory[1]
diff --git a/Documentation/daxctl/daxctl-online-memory.txt b/Documentation/daxctl/daxctl-online-memory.txt
index 08b45cc..d937941 100644
--- a/Documentation/daxctl/daxctl-online-memory.txt
+++ b/Documentation/daxctl/daxctl-online-memory.txt
@@ -48,6 +48,16 @@ Online the memory sections associated with a device that has been converted
 to the system-ram mode. If one or more blocks are already online, print a
 message about them, and attempt to online the remaining blocks.
 
+If the kernel supports atomic whole-device hotplug
+(/sys/bus/dax/devices/daxX.Y/state), a device with no memory online is
+onlined as a whole rather than block by block. An 'unplugged' device
+(see 'daxctl-unplug-memory') is added back and onlined in one operation.
+A device whose blocks are present but offline is unplugged first and
+then added back. If another agent onlines a block between daxctl's
+check and that unplug, the unplug offlines it again. If adding the
+memory back fails, the device is left unplugged; run
+'daxctl-online-memory' again to retry.
+
 This is complementary to the 'daxctl-reconfigure-device' command, when used with
 the '--no-online' option to skip onlining memory sections immediately after the
 reconfigure. In these scenarios, the memory can be onlined at a later time using
@@ -79,4 +89,4 @@ include::../copyright.txt[]
 
 SEE ALSO
 --------
-linkdaxctl:daxctl-reconfigure-device[1],daxctl-offline-memory[1]
+linkdaxctl:daxctl-reconfigure-device[1],daxctl-offline-memory[1],daxctl-unplug-memory[1]
diff --git a/Documentation/daxctl/daxctl-reconfigure-device.txt b/Documentation/daxctl/daxctl-reconfigure-device.txt
index 9c3922d..1820372 100644
--- a/Documentation/daxctl/daxctl-reconfigure-device.txt
+++ b/Documentation/daxctl/daxctl-reconfigure-device.txt
@@ -54,6 +54,16 @@ In case daxctl detects that there is a kernel policy to auto-online blocks
 (via /sys/devices/system/memory/auto_online_blocks), then reconfiguring to
 system-ram will result in a failure. This can be overridden with '--force'.
 
+On kernels with atomic whole-device hotplug
+(/sys/bus/dax/devices/daxX.Y/state), onlining follows
+'daxctl-online-memory': the memory that the kernel added offline is
+unplugged and added back online in one operation. Converting a
+system-ram device back to 'devdax' unplugs its memory (see
+'daxctl-unplug-memory') before the device is disabled, so no other
+agent can online a block in between. Without '--force' this is only
+done when no block is online; a block onlined by another agent after
+that check is offlined and removed with the rest.
+
 
 THEORY OF OPERATION
 -------------------

-- 
2.56.1

