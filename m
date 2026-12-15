Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366376;
	b=wizRYVlWx34Ua9ygEFl4MrIZ7ClbXmuWXatuaY2YsHdzr6tOPxUzFSwBvhMXDGpHZ1d7
	 OzFTpX1ADCqplM3C6ZJLIT5nWA9Uh3JUIaUNyBXSog5nFnNtC/YAl/8RX5DBIsC3pr/m/
	 J3inUhA3h7HXlKjyy+zkIddeGZqugMzDl8jSaxNzFlqBgUdkx8trMzp3BFz2miZjSzi4F
	 B/Wuxc0yE3NvR3PjG+/SF6mYdy6fmh6GNV1XEFMAZzm1GmiWntaTtZ5CDlAPr5hlS6Eb4
	 dYzdi6za5Q0MP0bzTgdnv6UGDNc46vpOmun/JKhOIqEtFV4jVL/DxJNRgXDqy/WBehQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=HRT6ZWQZlYKAS76fHIO05YHXjbBHIVVCrSLBJm9lreY=;
	b=JnovmFzxWgIAarzlV1jgz/m/dC5zN2/FPmuPAR93uvbmgPP1zbwWSGV1IX8i6YArviCq
	 8kZctCrSjI+mPOkIz9BlMQbseUIq+qYXhqigCWGMMjcplHansxLvtFlXOdP8TB28Jy7og
	 lcD1Q13TW5MMw6e+RsiFTsFWponj7+JGTTBQWH0RM3qS8BO02DIXM660zmpfrACW8dMyN
	 4T4bPvB4iTradZT3sfY1QDmiCp5gzivAyqROsBFhrFvVEwQsM+IzZiRbghPBMuxvRwumN
	 qVghpgosVjt7eYM2WnGRvfmeIUt3GVDnVkaVVPQmE580VvpakfKF71ExULhI658pvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="d34QhrE/";
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1514606A321
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 20:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1514606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=d34QhrE/
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d556c05dso17990446d6.0
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 12:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366375; x=1797971175; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRT6ZWQZlYKAS76fHIO05YHXjbBHIVVCrSLBJm9lreY=;
        b=d34QhrE/4Uacx/vH+mLEoYBZR1FB2THGbeoxT9IfGg018iB0+ekHUExBMOGDHYhwHF
         XfNRFj6XemBMgecvNhqjHutBkduNBiulEhtepHTO4YED1/aOlKQxTkkS1izqKKSiDQIA
         9bvk8Z0ohOd7oLtwzfulLXHFxtYzFajvr8ABNf9cmdJhAhQw7/j5arQsXxBYs2ycUhHN
         5lBikEC/FhOm9/1kVaQ1V0F+gyzR3qzNQQwOBcpLIq2fz8hLPsRg5KepxSb2WAu4LdTt
         oKqZIRmueBwpKEgOmKRIjGnCZ/oHMi+EtjYKoHCLsGCyzPEwqox2IfXlZvIztVtU+Pwl
         mr7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366375; x=1797971175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HRT6ZWQZlYKAS76fHIO05YHXjbBHIVVCrSLBJm9lreY=;
        b=OpURSVj+4DmbBthlMV4xkKXEDcyIkvE10mFib4G5htYiwnjcBe+KNnRCAZ2RevnGSN
         BJDaWrwBRdgpP1VmDdVW4bxp+g5q4wmx3axfaESSwlcPLmpx/uZYLJtEiNUHnMvcwbs1
         9sqXub3EoN/3ooXZ7YawXXKE5+FAeIi2MvLGqdToybcBCWK+PHCvLtmKbX/BxH8M3CLH
         UxxtsfS4NPfji0SGHxRHYbOsWRBCfUwjAW7f/V0KL1JrGVUwHpXWCTJ5DAzCsWHdNv+r
         C5drPMUFk9mIF+kZHnrK/HrQCQDWeVug14c7GXgIwuNFQ7pyKl8+4D3bZIp85kJXJrGH
         JJng==
X-Gm-Message-State: AB4q+uFBJTJHy2/V/j1s6da9ugunTtRZFlXOtnijSxF/r8nJOhoyEKTt
	KA8XiYN2JNCAnhGL0b2NWT67HUVIJPmBeJED2/R8ADzJsBMvjnNyzVH2NQ4P88N0UOs=
X-Gm-Gg: AZFdTZdFSDeepFaHmvX8AcSbyKgy9i7zbx4bPdler+3SIH0+CgjJGmx8MPQh6uV5xsQ
	uPBQP7r4xoVMDz6Painpq1amb+aOiVFkm3/Io4YcyZKzaGcertXNnyt1a+swcWxcUyxm3aujrAG
	J9K5uvhl9K1NIcA0Io9pjdeKsrE2SZtxNNpNLfpMH+/q3i9oJZKHozL9UWbeI51DHfIvsedb68q
	GlIpEzDIfXSGHJ30I78rqgtYhV8WarEfO1q4qlZI0lDYG0U8f2XxXur/jq5Ia4mU11fHFnA6ZKq
	ER1PvLSpI1wz3zRjSoKcXIAIXYU101K6Ab7grFvJDTm6xRQyEiCNl329w+JS4dtf8ZqY3nwBTV0
	pwruCc8VZsOhB955QRjKvrlbDR8RCPObE3lQLiEhA8N7kkDAhVT+hxlZrmG8d3vOFGy4dQjfBBW
	8XC0UgQTwlvieTRsaw6NKIdxRbIs4GcUNZDYgFAHU/uW/LLzqUJEjQT/TnIYXmpSE7YhKLZmTr6
	4AvLwQk99XfRDp+1cC9FHcbYU+y9GXWwXENzyQ1S/jY0SIeOuUVxDIlVRUOOtZt+PycFSZkKuN9
	CXsggLyO5tHjlac8D94ihcv34KpgrNh1JGw0rJH65Dk0uPSnb76bMLq+ZDH6RKBm/RlkQ71rlNK
	Ey5VKUA==
X-Received: by 2002:a05:6214:4a89:b0:923:d391:e113 with SMTP id 6a1803df08f44-92436a3d258mr1318936d6.26.1797366374573;
        Tue, 15 Dec 2026 12:26:14 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:14 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:51 -0500
Subject: [ndctl PATCH v2 5/7] daxctl: report whole-device hotplug state in
 'daxctl list'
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
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-5-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Report daxX.Y/state as 'hotplug_state' in 'daxctl list'. The kernel
only updates it when written, so it goes stale if blocks are toggled
individually. Report 'inconsistent' when the blocks' online state or
zone disagrees with it; online_memblocks, total_memblocks and movable
show the actual state.

The attribute only appears when daxX.Y/state exists, so output on
older kernels is unchanged. ('state' already reports 'disabled'.)

Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/json.c | 47 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/daxctl/json.c b/daxctl/json.c
index cf81fe6..986b695 100644
--- a/daxctl/json.c
+++ b/daxctl/json.c
@@ -12,6 +12,42 @@
 #include "filter.h"
 #include "json.h"
 
+/*
+ * daxX.Y/state only changes when written, so it goes stale if blocks are
+ * toggled individually. Report "inconsistent" if the blocks disagree.
+ */
+static const char *hotplug_state(enum daxctl_kmem_state state, int online,
+		int total, int movable)
+{
+	int all_online = total > 0 && online == total;
+
+	switch (state) {
+	case DAXCTL_KMEM_UNPLUGGED:
+		if (total == 0)
+			return "unplugged";
+		break;
+	case DAXCTL_KMEM_OFFLINE:
+		if (total > 0 && online == 0)
+			return "offline";
+		break;
+	case DAXCTL_KMEM_ONLINE:
+		if (all_online)
+			return "online";
+		break;
+	case DAXCTL_KMEM_ONLINE_KERNEL:
+		if (all_online && movable == 0)
+			return "online_kernel";
+		break;
+	case DAXCTL_KMEM_ONLINE_MOVABLE:
+		if (all_online && movable == 1)
+			return "online_movable";
+		break;
+	default:
+		break;
+	}
+	return "inconsistent";
+}
+
 struct json_object *util_daxctl_dev_to_json(struct daxctl_dev *dev,
 		unsigned long flags)
 {
@@ -19,6 +55,7 @@ struct json_object *util_daxctl_dev_to_json(struct daxctl_dev *dev,
 	const char *devname = daxctl_dev_get_devname(dev);
 	struct json_object *jdev, *jobj, *jmappings = NULL;
 	struct daxctl_mapping *mapping = NULL;
+	enum daxctl_kmem_state state;
 	int node, movable, align;
 
 	jdev = json_object_new_object();
@@ -92,6 +129,16 @@ struct json_object *util_daxctl_dev_to_json(struct daxctl_dev *dev,
 			jobj = NULL;
 		if (jobj)
 			json_object_object_add(jdev, "movable", jobj);
+
+		state = daxctl_dev_get_kmem_state(dev);
+		if (state != DAXCTL_KMEM_UNKNOWN && num_online >= 0 &&
+		    num_sections >= 0) {
+			jobj = json_object_new_string(hotplug_state(state,
+					num_online, num_sections, movable));
+			if (jobj)
+				json_object_object_add(jdev, "hotplug_state",
+						       jobj);
+		}
 	}
 
 	if (!daxctl_dev_is_enabled(dev)) {

-- 
2.56.1

