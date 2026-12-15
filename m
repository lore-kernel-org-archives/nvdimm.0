Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366374;
	b=M+todE73kBV7QgmPWHNGMLJ4cG3MYF7qwcXE9LMd6LQ8YNQ8r3mFfcRSadDpY9ej0G5P
	 jzYWBrua6iS+qxJjIxct9dJ1+oH9Zw57WN7T4Y5362r5tkib4JssQpn198BIlqw5bXyYX
	 WsXlWLKkhSby/VdvqBdNAUYiFe4FJIKIGf3D9Fy5klK16G839FaDk6+q2ExTJVgwAA3u+
	 drHgs0QYUMK+EwakH2aQBhowoHOrMo6fc6+FMRvo4i4Vekuudui2yrtRF3iocQ0HsC8rO
	 vbp5fkeEelIvYC8Zp7soycXzdB9o0lvV5SxuRsMMWM8MeqlKfHNyNeazvGUpl+0UOAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=gPyYXrekkkPqgDwBBbDk+a27xBJXgBoBfS9Ksrk1yrM=;
	b=vGAdz/XW5a6xlIzMxM5zgRx7rNGA5iBPaT2LSVhVQPMYAbAqlQQ3PAnEeGCWt/5LLlYv
	 0ZkjGBI8g9rIr1F2JHrJSfIQDJ5i4EpqbvoCGe7Koy/BAQ46GCPJ1KatEYAEGiZfGWzAA
	 Yw9F6+8NHjaByXavCG5tcaPgqZ2ackIJOBZouBwUro1yJiQNfSkyWEUssrJ3d99VC+EmC
	 p18A3foAiGRsMN9oKaRT4vImO5MoZ+1oSavtoPu5fi40i0ZauHpI8Mu6baC2pMI7JBspJ
	 PWLOQ8IlbMX2QlTJRyhDmmU4saeZ9Pf0V+39QDnFipo6tLh2zou9Fp6q08scf7XS8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jN1h0aDd;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66037606A321
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 20:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66037606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jN1h0aDd
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921df7e7f36so13775376d6.3
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 12:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366372; x=1797971172; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gPyYXrekkkPqgDwBBbDk+a27xBJXgBoBfS9Ksrk1yrM=;
        b=jN1h0aDdiYciH/aTGTbqVw0WSeC+Z+xt3QpZB3hihrd60ZLNSru4+re2UOFBAY1ZVq
         Xu7eVN24Gs+kbEOx1Z0nS8XdII7XSNBl9DQs8J/yr3a7pXme6R6m6QH3BP7CDeOd7yoA
         vnwP4058ak2gEqVH13A63+wrviSX+f/U6kAUUA7jG+NOx5bJDuE6IM07eH650+QWTRA/
         Dv2928CRtsvgc+iO2A18J464O7wm8P0sKJqUwAQEVSfkbrevgjbYpf6eCUoM1Zzsq5Ug
         Ka1yQSk6i7eSEmdDan/GR4y6UFWL7EKZHuNe0Mv6MxxJIKroXAofPlsPucEuIX+2PJL6
         07pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366372; x=1797971172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gPyYXrekkkPqgDwBBbDk+a27xBJXgBoBfS9Ksrk1yrM=;
        b=lXWONsyGbjfkE94eErnyFbpm69qz/fwnTCj+DueCkZHYdaqRAZ4QRT+tkpWWTR13sc
         Sk8xJQZBYLf7X23qxwU08KwzKbCfG5t9Ny+gzJsRa9r39GfWH+G4ARQoFtlucEivDkz/
         eMLDVdAORG0RtplAbyBKxiJaQoxLU9I3z/RSmr/2cQRMdORMeRzNO6yd70d+Urdnmakr
         P1WuEhtE5laLeM5TVNb5yNVOQtcdoqTvnxM+5HZwXseLo+UtXFN4eOUw28KMHrjUGHuV
         JPGuPBxgZIZdWuUPk9RfkTAdHaR2XHVUhPY1TkF3kNrSk+krYqrrYedtQShNsWW0kJZn
         LC8A==
X-Gm-Message-State: AB4q+uEjWHZSyPwN7BE0+JXtf1I2Jnj1Hv4cwnnhcGUMLhCrw/ZHFfUU
	ed0ILVF2bPpc9Spmt4VBnmpOHr6oP0aZO0aAYTesCa517RvnMIWbQ6cUZJT2jwT8EAhhTGCXD8E
	hvp8i
X-Gm-Gg: AZFdTZehIWyJFJxgZo5wNo3ILTNmK6hZQBkwpvlNVjJlsylXjGJVjSbRmO4sD2UzHJs
	u8qChsFHuOR+s66Bfqk2pif+JXoh2QKvBwZtSYP+n8xtCY0WMN7kd89b1T+brRVmsbobth0Ya/j
	Fu0ITcMSK2SijmWRvIwX9ND3OwHEKPWmHXE6Ri/3UDEBqpxrE5p/ADD+tijg5rxRZs66QgA6VvK
	JkquVePC3dZoDlh7eYiOVoEjNauDLe3GAO1PJk38hhwQLratlq8J5BB+n99ZJlAJXSlIf7enT8Q
	+rGCwnJIesuQs49eUEZlp3P+xFpbrpLO4QdUyeQjKdcFWUzq1cO6/865H1O24jEZt/dY/YX6n6G
	bwEI7VdpR7RFdRslMEqATyexSPplj2pi0+n6Rdc+K55J4Sm0+7u0347OHXz0SvenqSxiftcdl1t
	DsOvTx17KOvetmiAn7V3zO4T8GOEPPugNETF/O3wuo8flJBOW7pv111lcLOXHADCUdK53A9cWqQ
	4JKg55JgMJpeRZmx2SJ3O8A9VKNb/M5frkZbnFb/VbP04rMWuocWLwwW0EqfqBRhnRxYIcNH663
	Mz1b3UHmRzQOtNBCW03ZwJzjtz9VRuBHgP0DikqbNT2ayeTl7GUsHn2mnfbUTG68OeEtY0zoNhV
	M2fV1oA==
X-Received: by 2002:ad4:5744:0:b0:921:dca4:f91c with SMTP id 6a1803df08f44-92435870b20mr8081466d6.31.1797366372488;
        Tue, 15 Dec 2026 12:26:12 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:12 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:47 -0500
Subject: [ndctl PATCH v2 1/7] libdaxctl: add dax kmem atomic hotplug state
 accessors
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
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-1-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Recent kernels add /sys/bus/dax/devices/daxX.Y/state to dax_kmem
devices for atomic whole-device hotplug. It reads 'unplugged',
'offline', 'online', 'online_kernel' or 'online_movable', and accepts
all but 'offline'.

Add an enum and get/set accessors for it. The getter returns
DAXCTL_KMEM_UNKNOWN when the attribute is absent, so callers can fall
back to per-block operations.

Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/lib/libdaxctl-private.h |  9 +++++++
 daxctl/lib/libdaxctl.c         | 59 ++++++++++++++++++++++++++++++++++++++++++
 daxctl/lib/libdaxctl.sym       |  6 +++++
 daxctl/libdaxctl.h             | 18 +++++++++++++
 4 files changed, 92 insertions(+)

diff --git a/daxctl/lib/libdaxctl-private.h b/daxctl/lib/libdaxctl-private.h
index 5827476..04f6873 100644
--- a/daxctl/lib/libdaxctl-private.h
+++ b/daxctl/lib/libdaxctl-private.h
@@ -58,6 +58,15 @@ static const char *state_strings[] = {
 	[MEM_ZONE_MOVABLE] = "online_movable",
 };
 
+/* dax_kmem daxX.Y/state strings */
+static const char *kmem_state_strings[] = {
+	[DAXCTL_KMEM_UNPLUGGED] = "unplugged",
+	[DAXCTL_KMEM_OFFLINE] = "offline",
+	[DAXCTL_KMEM_ONLINE] = "online",
+	[DAXCTL_KMEM_ONLINE_KERNEL] = "online_kernel",
+	[DAXCTL_KMEM_ONLINE_MOVABLE] = "online_movable",
+};
+
 /**
  * struct daxctl_region - container for dax_devices
  */
diff --git a/daxctl/lib/libdaxctl.c b/daxctl/lib/libdaxctl.c
index e56772d..df19c45 100644
--- a/daxctl/lib/libdaxctl.c
+++ b/daxctl/lib/libdaxctl.c
@@ -1884,3 +1884,62 @@ DAXCTL_EXPORT int daxctl_dev_has_online_memory(struct daxctl_dev *dev)
 	else
 		return 0;
 }
+
+DAXCTL_EXPORT enum daxctl_kmem_state daxctl_dev_get_kmem_state(
+		struct daxctl_dev *dev)
+{
+	struct daxctl_ctx *ctx = daxctl_dev_get_ctx(dev);
+	char *path = dev->dev_buf;
+	int len = dev->buf_len;
+	char buf[SYSFS_ATTR_SIZE];
+	int i;
+
+	if (snprintf(path, len, "%s/state", dev->dev_path) >= len) {
+		err(ctx, "%s: buffer too small!\n",
+				daxctl_dev_get_devname(dev));
+		return DAXCTL_KMEM_UNKNOWN;
+	}
+
+	/* absent on older kernels */
+	if (sysfs_read_attr(ctx, path, buf) < 0)
+		return DAXCTL_KMEM_UNKNOWN;
+
+	for (i = DAXCTL_KMEM_UNPLUGGED; i <= DAXCTL_KMEM_ONLINE_MOVABLE; i++)
+		if (strcmp(buf, kmem_state_strings[i]) == 0)
+			return i;
+
+	dbg(ctx, "%s: unrecognized kmem state '%s'\n",
+			daxctl_dev_get_devname(dev), buf);
+	return DAXCTL_KMEM_UNKNOWN;
+}
+
+DAXCTL_EXPORT int daxctl_dev_set_kmem_state(struct daxctl_dev *dev,
+		enum daxctl_kmem_state state)
+{
+	struct daxctl_ctx *ctx = daxctl_dev_get_ctx(dev);
+	char *path = dev->dev_buf;
+	int len = dev->buf_len;
+
+	switch (state) {
+	case DAXCTL_KMEM_UNPLUGGED:
+	case DAXCTL_KMEM_ONLINE:
+	case DAXCTL_KMEM_ONLINE_KERNEL:
+	case DAXCTL_KMEM_ONLINE_MOVABLE:
+		break;
+	/* 'offline' is read-only */
+	case DAXCTL_KMEM_OFFLINE:
+	case DAXCTL_KMEM_UNKNOWN:
+	default:
+		dbg(ctx, "%s: invalid kmem state %d\n",
+				daxctl_dev_get_devname(dev), state);
+		return -EINVAL;
+	}
+
+	if (snprintf(path, len, "%s/state", dev->dev_path) >= len) {
+		err(ctx, "%s: buffer too small!\n",
+				daxctl_dev_get_devname(dev));
+		return -ENXIO;
+	}
+
+	return sysfs_write_attr(ctx, path, kmem_state_strings[state]);
+}
diff --git a/daxctl/lib/libdaxctl.sym b/daxctl/lib/libdaxctl.sym
index 43dd60b..d247542 100644
--- a/daxctl/lib/libdaxctl.sym
+++ b/daxctl/lib/libdaxctl.sym
@@ -113,3 +113,9 @@ global:
 	daxctl_dev_get_mode;
 	daxctl_dev_is_system_ram_mode;
 } LIBDAXCTL_10;
+
+LIBDAXCTL_12 {
+global:
+	daxctl_dev_get_kmem_state;
+	daxctl_dev_set_kmem_state;
+} LIBDAXCTL_11;
diff --git a/daxctl/libdaxctl.h b/daxctl/libdaxctl.h
index 7ec159e..e2812cc 100644
--- a/daxctl/libdaxctl.h
+++ b/daxctl/libdaxctl.h
@@ -77,6 +77,24 @@ int daxctl_dev_get_target_node(struct daxctl_dev *dev);
 int daxctl_dev_will_auto_online_memory(struct daxctl_dev *dev);
 int daxctl_dev_has_online_memory(struct daxctl_dev *dev);
 
+/*
+ * dax_kmem whole-device hotplug state (daxX.Y/state). UNKNOWN means the
+ * attribute is absent (older kernel, or device not bound to kmem) or
+ * reports a state this library does not recognize.
+ */
+enum daxctl_kmem_state {
+	DAXCTL_KMEM_UNKNOWN = -1,
+	DAXCTL_KMEM_UNPLUGGED = 0,
+	DAXCTL_KMEM_OFFLINE,
+	DAXCTL_KMEM_ONLINE,
+	DAXCTL_KMEM_ONLINE_KERNEL,
+	DAXCTL_KMEM_ONLINE_MOVABLE,
+};
+
+enum daxctl_kmem_state daxctl_dev_get_kmem_state(struct daxctl_dev *dev);
+int daxctl_dev_set_kmem_state(struct daxctl_dev *dev,
+		enum daxctl_kmem_state state);
+
 struct daxctl_memory;
 
 enum daxctl_dev_mode {

-- 
2.56.1

