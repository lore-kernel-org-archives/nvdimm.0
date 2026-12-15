Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366374;
	b=gVj6WKYdIpEvvNgJtqcxO75XOjrG6jQMZO2F/A7qbUYwS6h07ypLDeV6GbcM218nND1s
	 xp1kfSeasVWm2fvjFuzRBgNe0nEgXvCxNW2WwSo4Zj2IYYjDyVzmc2g4L63lcJHKTmwZv
	 29ad/8hOfEyljiaq+6/CjoGuFBl6ygUS6CX0ZuG2vRHZMzvzcn83Nh91Or8ZiPQxszuU1
	 kkEZ4B+K8FGJ4r5qow2a7Lf4NJ0imIXc3q7pEZ+558EN4Ilz5GGaN3DzlMkSI1n8r46jl
	 NSEUU/hcXXT0jQiCGqUuhVHQISEaQdA3Sri5K2mA3vcjcRQcFMbKdUw/+D8OY64Np2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=bM31NJOmnDob92bl9pNAZgqujykEsJ+IAOGkE0Smo+A=;
	b=XEOa0tZf9nXa/1icpcbQ7kD7a/92ERvllUQ4l47OLWx7XBLDe40Gd5r8RfGH6s4d3zpS
	 mI/nOoQdKFp+kGTUW5Vytt3PBkqbG4DEV+lGvse2WaVoDtlJgezVWVyhdPvTudixrw7Uj
	 si/WFfub7fwuvcb9cdYTiMUyfoxs9vPhzRHNcSzXgXZXZW/OByXnPT3jRcPebrUneCfO7
	 pZyFlmV8sPvh/Af0sAfdWj2cmPqg8wSCdycAIuRgCvVPrUNrMaqg9VsrWTeMAKOflil6u
	 zD6oXcMT0viUl1QAHQ8Lkk2ktwakDX9UUnibV6NeKl95eBiO+sECRIKcvF7aeaLBiJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rWSlLPn0;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A72606A32D
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 20:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A72606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rWSlLPn0
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c649bfeb0so106582685a.3
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 12:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366373; x=1797971173; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bM31NJOmnDob92bl9pNAZgqujykEsJ+IAOGkE0Smo+A=;
        b=rWSlLPn09GnN8BSDVnC5Vd40LtT7UjgaQq0NkVvG6c492nNATfOLwaJCIR5LfwvkSo
         lAroiYk6ZIs1Bwvh9uzkxQ/8ha4DbFPbiffqcG5i9i6m8qJx5V4PLoM9KNGVpAqonB79
         x7Rfi0sI2+VujMr0pASs1Xhwrsy1rLmFLbgvf9BTdZ+hM5Rv+mgOOEv4gxEYXeJnwD4T
         yQGw6zu+bjHUQ3zqVQa3LbwbilZ12qnBnOMoWpFjNFS9ZIr6nf3Hd6FlhnpIPknooOsI
         AGkecVAbDzu9eCY5qsfO6pBtl3W494ZKGofKIPaWuSsR42tTfH9FsAYX5Jx4HbMAfH3W
         RAIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366373; x=1797971173;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bM31NJOmnDob92bl9pNAZgqujykEsJ+IAOGkE0Smo+A=;
        b=uca1g+8g4XR6qrlP9e2moOHjz48aBQv5pK/+Glecq1IqBPiOD1Nrnm7uHEgSbdKbMF
         SXeTPnryZJgUwBhzRiKPm/1zLau7xc3231t/gGlV6rBEDO3qx+WHrNtwlRFbzWocUZAd
         57VAldYI+aKKGcNYGAXrIPIuQIz2IeE8451+0xNxETJxH6meMMSmkglZRe1NKmmLUCfo
         GLjK+CJ4S8J1TKbvKK4bRd18ucFQkVycJjBHJMlJDj6nAulWGa6DLa9rIDMJgoGGQwaj
         oT6WzVVl+ARNItslN2nSAHhwMydDi7G5bD8qr5s0f2F9/v6O74IWywnySUQh/ZGc71nJ
         GQtQ==
X-Gm-Message-State: AB4q+uGmVrc4mDlXF4oM2SVXNIz56YjJL3AD76VR1jtlyX8QppNvPA1H
	SxQGVbYrgrqOJzyg0pEU9xi/2LqG6HF8ZRwV43wBx1sPGid9/E1QZFnwlm+SHFNX66U=
X-Gm-Gg: AZFdTZfkge0QFGTRhiYzhGPJN4vYT8qRWLLt8+oijKTtOvv1DYxs2s9h8tcK23S5+47
	fA0OW8HdS/ntp700Ir56BCI3qqlrHfDnVSoxWcpREhDgb6uLpzNbby8lBI1hG56/lch6qFTVKhY
	WMgTRf2gtnwlr7P8O/t+b5xI57E5N0lvpmVbim59ai5wC7Jq++6nrTKO2KJqcfXDOfZat9EMHOb
	ZpvIKZRgyCCb9SuYW8apTAC/4BvNH4bxy93m5Gbtc99U68rhHjs9LDUYygJxWfvX4NSpMZsg/LS
	zuyVVDExQwsujq2LyFXTwaJaxc16r32byp7t9hhJ6yMosC5oe3tXUT9efV66meRlAP1T3zc6H5d
	IescgYnhodBscU0lEjFrvOJXbM40BX7Yv0wyrNLZS49IKK4o0mz9aO2psmHw2+yuzHcXeAnHK7Y
	JrAceJqgXgrZ7iVJjSCADs70QF+4t+wiD25pA4kKUS3T1zcdoIpDsOgquW+2CKiyajYXqAr2eD4
	6AIrqvLtWeJSg+QveUxlnVoYM/CsqFJpOlNy6OHjsyGDvSvVhSBtK4V9J3i/J0c9d+fxsdtURY8
	Gt/ax20at62Ux6lTHx5frZ5hPOov8TocV7qwTajEdxwxhING9b6FCmdJZDVbpiXi2pTBNj3MGwp
	Uj+4hGg==
X-Received: by 2002:a05:620a:a20d:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-94d4791c02bmr48634985a.78.1797366373033;
        Tue, 15 Dec 2026 12:26:13 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:12 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:48 -0500
Subject: [ndctl PATCH v2 2/7] daxctl: online whole-device memory atomically
 when available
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
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-2-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

When the kernel provides daxX.Y/state, online a fully offline device
by writing the online policy to it rather than onlining each block.
This avoids racing other agents (udev, auto-online) that online blocks
as they appear. The kernel only onlines from 'unplugged', so a device
in 'offline' is unplugged first; if that fails (e.g. no memory
hotremove support), the device is unchanged and is onlined per-block.
If the re-add after that unplug fails, the device is left unplugged
and daxctl says so; running online-memory again retries the re-add.

--no-movable writes 'online_kernel' rather than 'online': with
memory_hotplug.online_policy=auto-movable, 'online' lets the kernel
place the memory in ZONE_MOVABLE, which the per-block path would have
rejected.

Memory onlined by another agent is left alone: the 'offline' case
re-checks that no block is online before unplugging, and losing a
racing online falls back to the per-block path. A small window remains
between that check and the unplug.

The per-block path now fails when the device has no memory blocks,
rather than reporting zero sections already online.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/device.c | 106 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)

diff --git a/daxctl/device.c b/daxctl/device.c
index 47942f1..ade71ba 100644
--- a/daxctl/device.c
+++ b/daxctl/device.c
@@ -510,10 +510,100 @@ static const char *parse_device_options(int argc, const char **argv,
 	return device;
 }
 
+static int dev_online_memory_atomic(struct daxctl_dev *dev,
+		struct daxctl_memory *mem, enum daxctl_kmem_state state)
+{
+	const char *devname = daxctl_dev_get_devname(dev);
+	enum daxctl_kmem_state target;
+	int num_sections, num_on, rc;
+
+	/* 'online' would let the kernel's online_policy pick the zone */
+	if (param.no_movable)
+		target = DAXCTL_KMEM_ONLINE_KERNEL;
+	else
+		target = DAXCTL_KMEM_ONLINE_MOVABLE;
+
+	if (state == DAXCTL_KMEM_OFFLINE) {
+		/*
+		 * Onlining requires 'unplugged'. Don't unplug memory another
+		 * agent onlined meanwhile (a small window remains).
+		 */
+		num_on = daxctl_memory_is_online(mem);
+		if (num_on < 0) {
+			fprintf(stderr, "%s: failed to determine online state: %s\n",
+				devname, strerror(-num_on));
+			return num_on;
+		}
+		if (num_on > 0)
+			return -EAGAIN;
+		rc = daxctl_dev_set_kmem_state(dev, DAXCTL_KMEM_UNPLUGGED);
+		if (rc < 0) {
+			/* unchanged (e.g. no hotremove support); go per-block */
+			if (param.verbose)
+				fprintf(stderr, "%s: unplug failed: %s\n",
+					devname, strerror(-rc));
+			return -EAGAIN;
+		}
+	}
+
+	rc = daxctl_dev_set_kmem_state(dev, target);
+	if (rc == -EBUSY) {
+		/* back off only if another writer onlined it */
+		switch (daxctl_dev_get_kmem_state(dev)) {
+		case DAXCTL_KMEM_ONLINE:
+		case DAXCTL_KMEM_ONLINE_KERNEL:
+		case DAXCTL_KMEM_ONLINE_MOVABLE:
+			return -EAGAIN;
+		default:
+			break;
+		}
+	}
+	if (rc < 0) {
+		fprintf(stderr, "%s: failed to online memory: %s\n",
+			devname, strerror(-rc));
+		if (state == DAXCTL_KMEM_OFFLINE)
+			fprintf(stderr,
+				"%s: device left unplugged; retry to recover\n",
+				devname);
+		return rc;
+	}
+
+	/* all sections should now be online */
+	num_sections = daxctl_memory_num_sections(mem);
+	if (num_sections < 0) {
+		fprintf(stderr, "%s: failed to get number of memory sections\n",
+			devname);
+		return num_sections;
+	}
+	if (num_sections == 0) {
+		fprintf(stderr, "%s: no memory sections present after online\n",
+			devname);
+		return -ENXIO;
+	}
+
+	num_on = daxctl_memory_is_online(mem);
+	if (num_on < 0) {
+		fprintf(stderr, "%s: failed to determine online state: %s\n",
+			devname, strerror(-num_on));
+		return num_on;
+	}
+	if (num_on < num_sections) {
+		fprintf(stderr, "%s: failed to online %d memory sections\n",
+			devname, num_sections - num_on);
+		return -ENXIO;
+	}
+	if (param.verbose)
+		fprintf(stderr, "%s: %d memory section%s onlined\n", devname,
+			num_on, num_on == 1 ? "" : "s");
+
+	return 0;
+}
+
 static int dev_online_memory(struct daxctl_dev *dev)
 {
 	struct daxctl_memory *mem = daxctl_dev_get_memory(dev);
 	const char *devname = daxctl_dev_get_devname(dev);
+	enum daxctl_kmem_state state;
 	int num_sections, num_on, rc;
 
 	if (!mem) {
@@ -522,6 +612,18 @@ static int dev_online_memory(struct daxctl_dev *dev)
 		return -ENXIO;
 	}
 
+	/*
+	 * Online a fully offline device atomically where supported.
+	 * -EAGAIN means another agent onlined memory, or the device
+	 * could not be unplugged first; go per-block.
+	 */
+	state = daxctl_dev_get_kmem_state(dev);
+	if (state == DAXCTL_KMEM_UNPLUGGED || state == DAXCTL_KMEM_OFFLINE) {
+		rc = dev_online_memory_atomic(dev, mem, state);
+		if (rc != -EAGAIN)
+			return rc;
+	}
+
 	/* get total number of sections and sections already online */
 	num_sections = daxctl_memory_num_sections(mem);
 	if (num_sections < 0) {
@@ -529,6 +631,10 @@ static int dev_online_memory(struct daxctl_dev *dev)
 			devname);
 		return num_sections;
 	}
+	if (num_sections == 0) {
+		fprintf(stderr, "%s: no memory sections present\n", devname);
+		return -ENXIO;
+	}
 
 	num_on = daxctl_memory_is_online(mem);
 	if (num_on < 0) {

-- 
2.56.1

