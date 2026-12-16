Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385416;
	b=brRX81kt6uK/NZrxUB36EZ2QUvjhNzOnWti8USr95zYNH5Q6Qzw5FJnVuIi//0xEMp7h
	 a27p3U2+uj8NIbYPbObCOCh/tnPvcszeCFqCBhZL4PJBXi+9ArjV7kXyt091EC2c0XrrA
	 d8eMNjWpQfQZLaVr6I2gwRabqW+BLdWLFvY7vLuwECz6YsAi1GmEGp83oLX1EtOQnEAyB
	 +qKH5LFp2nvZIlKQ/0KH+eBkM6GsBYfMixS5yduK2mBWIvp3yJND7Uw6BRfGiwYwznEPb
	 url/m63gCFJtpRqC9TcpKkzW0Rd57vDkdAOhvijQyqozLCRiUcezkPRFFddtOrHt3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VdSoUcKxYpY65+xE7uJ0epcA+DUvG8CQqVEGURUBIcY=;
	b=RJVUGGFHZTjOBJcbuuNsHclcLiLUdKiwnMxJzNnqcDDkUJK8yWrjDJV/bQYL0ShvvAja
	 7wtkdpq7P/6eEet+oJe6BoAuJYgMCAmEkfrYam2qrQTq/Hwqus6nt8QQ04A472xuMEgpu
	 izJ+hiId5yPXaNhvtwP9mumvujLqjjY/6c7cXMsyOlerp21BDXYRQy9Y9d/TDPJgL5dA4
	 LwVuvPsp9bx2bYBQ04chrmbcnR2EDeMUucsGY+grktFn3Gi01GVYUxVBTBHRpnL0ep8pw
	 Vxv4E2j9qpRdbIIqvaMDA9aIpiY24cTZknfSo95F80LZ7S9cbo/6kHWUz1IODowVeOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0OJSJpL;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A40606A33F
	for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 01:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A40606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0OJSJpL
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1810530c88.1
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 17:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385414; x=1797990214; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdSoUcKxYpY65+xE7uJ0epcA+DUvG8CQqVEGURUBIcY=;
        b=t0OJSJpLdRw5nPyfymjdcoacvkspYFoOxQlFwlFiRbXSmiGl0/WtJAsRFz98cFAgJC
         d0fxW0tYGzxOoBw7FMQ3H9HTPybAi9qvVOnUaemYJT7KF+ylyjwxTReitpXD/qXlaXv1
         o+sqQ6JzpnfoPtsjlt42cE5G+MPN0aPjzOhIR8ZqYZd7ezdVCkHwISXTL9aFjg6HW/kt
         TNm+O1slo2ihcnp/hn64uN0wYYuwH044cGV0C31y4Ihm3w9fThJaegZeAaopl3YEplBG
         KJtzXoq6djqFRxP84UM2RO3K5yOYvIJGtRejQt8XOEozL0yipcO7fXxqTBZkdrudBi7y
         esDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385414; x=1797990214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VdSoUcKxYpY65+xE7uJ0epcA+DUvG8CQqVEGURUBIcY=;
        b=2vSODmEkD2Jp7lqga6wuJ03wRhD40MpRDh/kfBT0UPZRMtQxRfWG092NUpaOq0GSFx
         HZjP6MC6jMFchvWGiFVvbfqTxkYGPhCQZcemQRkSYXZ3aqZ5z5ixEC3zaFz5Kx+57iaV
         DXe4eyMPDlUSZVufMtK38gDQrhSGnnqGaJLf25x6eLsuYFSPiID2ntPlLFClGZNORUvY
         HlqyhQH7C1CWeh7QhDMz0VmEQ9hp0Cl/WjdhaHP0dwoKJzi32HL6ewirHm+OD51Z/tf1
         TWP/1mTVjEv+z0o+pkXL3uCQqcAzzzuKhxfM474zNUIENUiRoPrw5AAvm+Nuh5THJ4JC
         cHfQ==
X-Gm-Message-State: AB4q+uFMr9rSIBK/+BDRPTcCirevVxGSVGej5Cia+0gCGXg57AjP7o6W
	OKAmx7MF31n+vXU1yeyF0zX2CNxoDB1qYJpqzzj0oKiw/MBWhbK4dASMxsPPOy7y
X-Gm-Gg: AZFdTZdMDIunIA/FBDTyqi9+c7EwRrU4G6cmG0qrNR+bk5FmUeThB+DIyJOw6pS6iUO
	OysmwN7OC6hNz6PbH5ovQlY758dcVwkIQGYdspwHzBk8iN0etxyIa6P+F2bgb0TcrBvLzlUITJU
	pdgtA1uAKoq8wU8t2qt5NxpM1EHK/2zpc0drdYIWAfVpB/vr3KeId9t9lJkfqdJIHVLItmHJnZ2
	GX9bVJVn0Tokmv1ZxSxfT4SVDitKNydr2ZQfcKXQb3FDNEMd4Ea0KGgiZnxwFlJthXCYLjPGuCN
	gRCMlFVE1wOejeJCUjMOWZNoBBebU650k5xqG3xdtf/VZUhcggwlW9icN9HMqDfURvOH8sKmn2+
	mhSoCSWpSjrJhMO/C/EW8GNbHAbtkpy55WySTjqFtXB2AivS3R9mcOT0BCiznubvafW5UWBA8QB
	GSsTyqmPE+hmqm3ngnspd1cXpABo3sPLiKkqB9ecRlfjuhKsMw8tQ85xIoyChwjhVmGVBUjO+Pk
	ylnThwW/OtmGleH7r43s9LyLwbltSwC70h5Poob8Z4BksL648pCXZJCgWKkFEBw2skQOAciNAtX
	lx5Ghca5nWx4wKjEEbQ9BIM8bt0qCPWiPBkBrtJMzBhE/HMqrV7c/HY275bvOpQEQ8m57jRbBQO
	Q0MxngFqovRc8asAQNh2fB/ri3onw
X-Received: by 2002:a05:7300:e42e:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38a53e6cbadmr1889577eec.3.1797385413781;
        Tue, 15 Dec 2026 17:43:33 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm9357882eec.9.2026.12.15.17.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:43:33 -0800 (PST)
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
Subject: [ndctl PATCH 1/4] libcxl, cxl/region: Add dynamic_ram partition mode support
Date: Wed, 16 Dec 2026 10:46:05 +0900
Message-ID: <20261216014633.18364-2-anisa.su@samsung.com>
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
Content-Transfer-Encoding: 8bit

From: Ira Weiny <iweiny@kernel.org>

Dynamic capacity partitions are exposed as a singular dynamic ram
partition, memX/dynamic_ram_1, with 'shareable' and 'read_only'
properties.  The kernel names the partition's kind with one selector,
'dynamic_ram' plus '_shareable' and/or '_ro', both in decoderX.Y/mode
and in the root decoder's create_dynamic_ram*_region files; decoders
and regions pointed at the partition carry that mode, and a decoder
can only join a region created through the file matching its
partition's kind.

Add CXL library support to read the partition's size, qos_class and
the two properties, compose the selector from them when setting a
decoder's mode, accept any 'dynamic_ram*' selector when reading one,
and let cxl create-region pick the matching create file from its
targets, which must all be the same kind.  Report the partition in
cxl list -M as dynamic_ram_1_size, dynamic_ram_1_qos_class,
dynamic_ram_1_shareable and dynamic_ram_1_read_only.

A DC region needs a volatile window, so a root decoder is
dynamic_ram_capable when it is cap_ram and offers the
create_dynamic_ram_region file; a kernel without DCD support has no
such file and reports no DC-capable decoder.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
---
 Documentation/cxl/cxl-create-region.txt |   6 +-
 Documentation/cxl/lib/libcxl.txt        |  10 ++-
 cxl/json.c                              |  30 +++++++
 cxl/lib/libcxl.c                        | 101 +++++++++++++++++++++++-
 cxl/lib/libcxl.sym                      |  10 +++
 cxl/lib/private.h                       |   5 ++
 cxl/libcxl.h                            |  15 +++-
 cxl/memdev.c                            |   4 +-
 cxl/region.c                            |  52 +++++++++++-
 9 files changed, 222 insertions(+), 11 deletions(-)

diff --git a/Documentation/cxl/cxl-create-region.txt b/Documentation/cxl/cxl-create-region.txt
index bd1e58b..07d98b3 100644
--- a/Documentation/cxl/cxl-create-region.txt
+++ b/Documentation/cxl/cxl-create-region.txt
@@ -75,8 +75,10 @@ include::bus-option.txt[]
 
 -t::
 --type=::
-	Specify the region type - 'pmem' or 'ram'. Default to root decoder
-	capability, and if that is ambiguous, default to 'pmem'.
+	Specify the region type - 'pmem', 'ram' or 'dynamic_ram'. Default to
+	root decoder capability, and if that is ambiguous, default to 'pmem'.
+	A 'dynamic_ram' region takes the shareable and read-only properties
+	of its targets' dynamic_ram_1 partition, which must all agree.
 
 -U::
 --uuid=::
diff --git a/Documentation/cxl/lib/libcxl.txt b/Documentation/cxl/lib/libcxl.txt
index 5fabb99..735fced 100644
--- a/Documentation/cxl/lib/libcxl.txt
+++ b/Documentation/cxl/lib/libcxl.txt
@@ -74,6 +74,9 @@ int cxl_memdev_get_major(struct cxl_memdev *memdev);
 int cxl_memdev_get_minor(struct cxl_memdev *memdev);
 unsigned long long cxl_memdev_get_pmem_size(struct cxl_memdev *memdev);
 unsigned long long cxl_memdev_get_ram_size(struct cxl_memdev *memdev);
+unsigned long long cxl_memdev_get_dynamic_ram_1_size(struct cxl_memdev *memdev);
+bool cxl_memdev_is_dynamic_ram_1_shareable(struct cxl_memdev *memdev);
+bool cxl_memdev_is_dynamic_ram_1_read_only(struct cxl_memdev *memdev);
 const char *cxl_memdev_get_firmware_version(struct cxl_memdev *memdev);
 size_t cxl_memdev_get_label_size(struct cxl_memdev *memdev);
 int cxl_memdev_nvdimm_bridge_active(struct cxl_memdev *memdev);
@@ -95,7 +98,11 @@ cxl_memdev_get_{major,minor}().
 
 The 'pmem_size' and 'ram_size' attributes return the current
 provisioning of DPA (Device Physical Address / local capacity) in the
-device.
+device.  cxl_memdev_get_dynamic_ram_1_size() returns the size of the
+Dynamic Capacity partition, read from the memdev's 'dynamic_ram_1/size'
+attribute.  cxl_memdev_is_dynamic_ram_1_{shareable,read_only}() report
+the properties of the Dynamic Capacity partition, which select the kind
+of DC region its decoders can join.
 
 cxl_memdev_get_numa_node() returns the affinitized CPU node number if
 available or -1 otherwise.
@@ -453,6 +460,7 @@ enum cxl_decoder_mode {
 	CXL_DECODER_MODE_MIXED,
 	CXL_DECODER_MODE_PMEM,
 	CXL_DECODER_MODE_RAM,
+	CXL_DECODER_MODE_DYNAMIC_RAM,
 };
 enum cxl_decoder_mode cxl_decoder_get_mode(struct cxl_decoder *decoder);
 int cxl_decoder_set_mode(struct cxl_decoder *decoder, enum cxl_decoder_mode mode);
diff --git a/cxl/json.c b/cxl/json.c
index aa13374..44d51b8 100644
--- a/cxl/json.c
+++ b/cxl/json.c
@@ -620,6 +620,30 @@ struct json_object *util_cxl_memdev_to_json(struct cxl_memdev *memdev,
 		}
 	}
 
+	size = cxl_memdev_get_dynamic_ram_1_size(memdev);
+	if (size) {
+		jobj = util_json_object_size(size, flags);
+		if (jobj)
+			json_object_object_add(jdev, "dynamic_ram_1_size", jobj);
+
+		qos_class = cxl_memdev_get_dynamic_ram_1_qos_class(memdev);
+		if (qos_class != CXL_QOS_CLASS_NONE) {
+			jobj = json_object_new_int(qos_class);
+			if (jobj)
+				json_object_object_add(jdev, "dynamic_ram_1_qos_class", jobj);
+		}
+
+		jobj = json_object_new_boolean(
+			cxl_memdev_is_dynamic_ram_1_shareable(memdev));
+		if (jobj)
+			json_object_object_add(jdev, "dynamic_ram_1_shareable", jobj);
+
+		jobj = json_object_new_boolean(
+			cxl_memdev_is_dynamic_ram_1_read_only(memdev));
+		if (jobj)
+			json_object_object_add(jdev, "dynamic_ram_1_read_only", jobj);
+	}
+
 	if (flags & UTIL_JSON_HEALTH) {
 		jobj = util_cxl_memdev_health_to_json(memdev, flags);
 		if (jobj)
@@ -926,6 +950,12 @@ struct json_object *util_cxl_decoder_to_json(struct cxl_decoder *decoder,
 				json_object_object_add(
 					jdecoder, "volatile_capable", jobj);
 		}
+		if (cxl_decoder_is_dynamic_ram_capable(decoder)) {
+			jobj = json_object_new_boolean(true);
+			if (jobj)
+				json_object_object_add(
+					jdecoder, "dynamic_ram_capable", jobj);
+		}
 	}
 
 	if (cxl_port_is_root(port) &&
diff --git a/cxl/lib/libcxl.c b/cxl/lib/libcxl.c
index 23de94f..81ce038 100644
--- a/cxl/lib/libcxl.c
+++ b/cxl/lib/libcxl.c
@@ -501,6 +501,9 @@ CXL_EXPORT bool cxl_region_qos_class_mismatch(struct cxl_region *region)
 		} else if (region->mode == CXL_DECODER_MODE_PMEM) {
 			if (root_decoder->qos_class != memdev->pmem_qos_class)
 				return true;
+		} else if (region->mode == CXL_DECODER_MODE_DYNAMIC_RAM) {
+			if (root_decoder->qos_class != memdev->dynamic_ram_1_qos_class)
+				return true;
 		}
 	}
 
@@ -1426,6 +1429,18 @@ static void *add_cxl_memdev(void *parent, int id, const char *cxlmem_base)
 	if (sysfs_read_attr(ctx, path, buf) == 0)
 		memdev->ram_size = strtoull(buf, NULL, 0);
 
+	sprintf(path, "%s/dynamic_ram_1/size", cxlmem_base);
+	if (sysfs_read_attr(ctx, path, buf) == 0)
+		memdev->dynamic_ram_1_size = strtoull(buf, NULL, 0);
+
+	sprintf(path, "%s/dynamic_ram_1/shareable", cxlmem_base);
+	if (sysfs_read_attr(ctx, path, buf) == 0)
+		memdev->dynamic_ram_1_shareable = !!strtoul(buf, NULL, 0);
+
+	sprintf(path, "%s/dynamic_ram_1/read_only", cxlmem_base);
+	if (sysfs_read_attr(ctx, path, buf) == 0)
+		memdev->dynamic_ram_1_read_only = !!strtoul(buf, NULL, 0);
+
 	sprintf(path, "%s/pmem/qos_class", cxlmem_base);
 	if (sysfs_read_attr(ctx, path, buf) < 0)
 		memdev->pmem_qos_class = CXL_QOS_CLASS_NONE;
@@ -1438,6 +1453,12 @@ static void *add_cxl_memdev(void *parent, int id, const char *cxlmem_base)
 	else
 		memdev->ram_qos_class = atoi(buf);
 
+	sprintf(path, "%s/dynamic_ram_1/qos_class", cxlmem_base);
+	if (sysfs_read_attr(ctx, path, buf) < 0)
+		memdev->dynamic_ram_1_qos_class = CXL_QOS_CLASS_NONE;
+	else
+		memdev->dynamic_ram_1_qos_class = atoi(buf);
+
 	sprintf(path, "%s/payload_max", cxlmem_base);
 	if (sysfs_read_attr(ctx, path, buf) == 0) {
 		memdev->payload_max = strtoull(buf, NULL, 0);
@@ -1685,6 +1706,11 @@ CXL_EXPORT unsigned long long cxl_memdev_get_ram_size(struct cxl_memdev *memdev)
 	return memdev->ram_size;
 }
 
+CXL_EXPORT unsigned long long cxl_memdev_get_dynamic_ram_1_size(struct cxl_memdev *memdev)
+{
+	return memdev->dynamic_ram_1_size;
+}
+
 CXL_EXPORT int cxl_memdev_get_pmem_qos_class(struct cxl_memdev *memdev)
 {
 	return memdev->pmem_qos_class;
@@ -1695,6 +1721,36 @@ CXL_EXPORT int cxl_memdev_get_ram_qos_class(struct cxl_memdev *memdev)
 	return memdev->ram_qos_class;
 }
 
+CXL_EXPORT int cxl_memdev_get_dynamic_ram_1_qos_class(struct cxl_memdev *memdev)
+{
+	return memdev->dynamic_ram_1_qos_class;
+}
+
+CXL_EXPORT bool cxl_memdev_is_dynamic_ram_1_shareable(struct cxl_memdev *memdev)
+{
+	return memdev->dynamic_ram_1_shareable;
+}
+
+CXL_EXPORT bool cxl_memdev_is_dynamic_ram_1_read_only(struct cxl_memdev *memdev)
+{
+	return memdev->dynamic_ram_1_read_only;
+}
+
+/*
+ * The kernel names one kind of DC partition per selector: 'dynamic_ram'
+ * plus '_shareable' and/or '_ro' for the partition's CDAT properties.
+ */
+static const char *cxl_dc_selector(bool shareable, bool read_only)
+{
+	if (shareable && read_only)
+		return "dynamic_ram_shareable_ro";
+	if (shareable)
+		return "dynamic_ram_shareable";
+	if (read_only)
+		return "dynamic_ram_ro";
+	return "dynamic_ram";
+}
+
 CXL_EXPORT const char *cxl_memdev_get_firmware_verison(struct cxl_memdev *memdev)
 {
 	return memdev->firmware_version;
@@ -2465,6 +2521,8 @@ static void *add_cxl_decoder(void *parent, int id, const char *cxldecoder_base)
 			decoder->mode = CXL_DECODER_MODE_MIXED;
 		else if (strcmp(buf, "none") == 0)
 			decoder->mode = CXL_DECODER_MODE_NONE;
+		else if (strncmp(buf, "dynamic_ram", strlen("dynamic_ram")) == 0)
+			decoder->mode = CXL_DECODER_MODE_DYNAMIC_RAM;
 		else
 			decoder->mode = CXL_DECODER_MODE_MIXED;
 	} else
@@ -2507,6 +2565,7 @@ static void *add_cxl_decoder(void *parent, int id, const char *cxldecoder_base)
 	case CXL_PORT_SWITCH:
 		decoder->pmem_capable = true;
 		decoder->volatile_capable = true;
+		decoder->dynamic_ram_capable = true;
 		decoder->mem_capable = true;
 		decoder->accelmem_capable = true;
 		sprintf(path, "%s/locked", cxldecoder_base);
@@ -2543,6 +2602,13 @@ static void *add_cxl_decoder(void *parent, int id, const char *cxldecoder_base)
 			if (sysfs_read_attr(ctx, path, buf) == 0)
 				*(flag->flag) = !!strtoul(buf, NULL, 0);
 		}
+		/*
+		 * A DC region needs a volatile window and a kernel with DCD
+		 * support, which is what the dynamic_ram create file shows.
+		 */
+		sprintf(path, "%s/create_dynamic_ram_region", cxldecoder_base);
+		decoder->dynamic_ram_capable = decoder->volatile_capable &&
+						 access(path, F_OK) == 0;
 		decoder->max_available_extent =
 			cxl_decoder_calc_max_available_extent(decoder);
 		break;
@@ -2783,6 +2849,16 @@ CXL_EXPORT int cxl_decoder_set_mode(struct cxl_decoder *decoder,
 	case CXL_DECODER_MODE_RAM:
 		sprintf(buf, "ram");
 		break;
+	case CXL_DECODER_MODE_DYNAMIC_RAM: {
+		struct cxl_endpoint *ep = cxl_port_to_endpoint(port);
+		struct cxl_memdev *memdev = ep ? cxl_endpoint_get_memdev(ep) : NULL;
+		bool shareable = memdev && memdev->dynamic_ram_1_shareable;
+		bool read_only = memdev && memdev->dynamic_ram_1_read_only;
+
+		/* Point the decoder at the memdev's kind of DC partition */
+		sprintf(buf, "%s", cxl_dc_selector(shareable, read_only));
+		break;
+	}
 	default:
 		err(ctx, "%s: unsupported mode: %d\n",
 		    cxl_decoder_get_devname(decoder), mode);
@@ -2834,6 +2910,11 @@ CXL_EXPORT bool cxl_decoder_is_volatile_capable(struct cxl_decoder *decoder)
 	return decoder->volatile_capable;
 }
 
+CXL_EXPORT bool cxl_decoder_is_dynamic_ram_capable(struct cxl_decoder *decoder)
+{
+	return decoder->dynamic_ram_capable;
+}
+
 CXL_EXPORT bool cxl_decoder_is_mem_capable(struct cxl_decoder *decoder)
 {
 	return decoder->mem_capable;
@@ -2906,7 +2987,8 @@ cxl_decoder_get_region(struct cxl_decoder *decoder)
 }
 
 static struct cxl_region *cxl_decoder_create_region(struct cxl_decoder *decoder,
-						    enum cxl_decoder_mode mode)
+						    enum cxl_decoder_mode mode,
+						    bool shareable, bool read_only)
 {
 	struct cxl_ctx *ctx = cxl_decoder_get_ctx(decoder);
 	char *path = decoder->dev_buf;
@@ -2918,6 +3000,9 @@ static struct cxl_region *cxl_decoder_create_region(struct cxl_decoder *decoder,
 		sprintf(path, "%s/create_pmem_region", decoder->dev_path);
 	else if (mode == CXL_DECODER_MODE_RAM)
 		sprintf(path, "%s/create_ram_region", decoder->dev_path);
+	else if (mode == CXL_DECODER_MODE_DYNAMIC_RAM)
+		sprintf(path, "%s/create_%s_region", decoder->dev_path,
+			cxl_dc_selector(shareable, read_only));
 
 	rc = sysfs_read_attr(ctx, path, buf);
 	if (rc < 0) {
@@ -2960,13 +3045,23 @@ static struct cxl_region *cxl_decoder_create_region(struct cxl_decoder *decoder,
 CXL_EXPORT struct cxl_region *
 cxl_decoder_create_pmem_region(struct cxl_decoder *decoder)
 {
-	return cxl_decoder_create_region(decoder, CXL_DECODER_MODE_PMEM);
+	return cxl_decoder_create_region(decoder, CXL_DECODER_MODE_PMEM, false,
+					 false);
 }
 
 CXL_EXPORT struct cxl_region *
 cxl_decoder_create_ram_region(struct cxl_decoder *decoder)
 {
-	return cxl_decoder_create_region(decoder, CXL_DECODER_MODE_RAM);
+	return cxl_decoder_create_region(decoder, CXL_DECODER_MODE_RAM, false,
+					 false);
+}
+
+CXL_EXPORT struct cxl_region *
+cxl_decoder_create_dynamic_ram_region(struct cxl_decoder *decoder,
+				      bool shareable, bool read_only)
+{
+	return cxl_decoder_create_region(decoder, CXL_DECODER_MODE_DYNAMIC_RAM,
+					 shareable, read_only);
 }
 
 CXL_EXPORT int cxl_decoder_get_nr_targets(struct cxl_decoder *decoder)
diff --git a/cxl/lib/libcxl.sym b/cxl/lib/libcxl.sym
index 599d45e..eea4d7e 100644
--- a/cxl/lib/libcxl.sym
+++ b/cxl/lib/libcxl.sym
@@ -326,3 +326,13 @@ global:
 	cxl_decoder_is_back_invalidate_capable;
 	cxl_decoder_is_back_invalidate;
 } LIBCXL_12;
+
+LIBCXL_14 {
+global:
+	cxl_memdev_get_dynamic_ram_1_size;
+	cxl_memdev_get_dynamic_ram_1_qos_class;
+	cxl_decoder_is_dynamic_ram_capable;
+	cxl_memdev_is_dynamic_ram_1_shareable;
+	cxl_memdev_is_dynamic_ram_1_read_only;
+	cxl_decoder_create_dynamic_ram_region;
+} LIBCXL_13;
diff --git a/cxl/lib/private.h b/cxl/lib/private.h
index e5e532c..c2a7454 100644
--- a/cxl/lib/private.h
+++ b/cxl/lib/private.h
@@ -52,8 +52,12 @@ struct cxl_memdev {
 	struct list_node list;
 	unsigned long long pmem_size;
 	unsigned long long ram_size;
+	unsigned long long dynamic_ram_1_size;
 	int ram_qos_class;
 	int pmem_qos_class;
+	int dynamic_ram_1_qos_class;
+	bool dynamic_ram_1_shareable;
+	bool dynamic_ram_1_read_only;
 	int payload_max;
 	size_t lsa_size;
 	struct kmod_module *module;
@@ -159,6 +163,7 @@ struct cxl_decoder {
 	unsigned int interleave_granularity;
 	bool pmem_capable;
 	bool volatile_capable;
+	bool dynamic_ram_capable;
 	bool mem_capable;
 	bool accelmem_capable;
 	bool back_invalidate_capable;
diff --git a/cxl/libcxl.h b/cxl/libcxl.h
index fcc1340..63694cc 100644
--- a/cxl/libcxl.h
+++ b/cxl/libcxl.h
@@ -75,8 +75,12 @@ struct cxl_fwctl *cxl_memdev_get_fwctl(struct cxl_memdev *memdev);
 struct cxl_ctx *cxl_memdev_get_ctx(struct cxl_memdev *memdev);
 unsigned long long cxl_memdev_get_pmem_size(struct cxl_memdev *memdev);
 unsigned long long cxl_memdev_get_ram_size(struct cxl_memdev *memdev);
+unsigned long long cxl_memdev_get_dynamic_ram_1_size(struct cxl_memdev *memdev);
 int cxl_memdev_get_pmem_qos_class(struct cxl_memdev *memdev);
 int cxl_memdev_get_ram_qos_class(struct cxl_memdev *memdev);
+int cxl_memdev_get_dynamic_ram_1_qos_class(struct cxl_memdev *memdev);
+bool cxl_memdev_is_dynamic_ram_1_shareable(struct cxl_memdev *memdev);
+bool cxl_memdev_is_dynamic_ram_1_read_only(struct cxl_memdev *memdev);
 const char *cxl_memdev_get_firmware_verison(struct cxl_memdev *memdev);
 bool cxl_memdev_fw_update_in_progress(struct cxl_memdev *memdev);
 size_t cxl_memdev_fw_update_get_remaining(struct cxl_memdev *memdev);
@@ -210,6 +214,7 @@ enum cxl_decoder_mode {
 	CXL_DECODER_MODE_MIXED,
 	CXL_DECODER_MODE_PMEM,
 	CXL_DECODER_MODE_RAM,
+	CXL_DECODER_MODE_DYNAMIC_RAM,
 };
 
 static inline const char *cxl_decoder_mode_name(enum cxl_decoder_mode mode)
@@ -219,9 +224,10 @@ static inline const char *cxl_decoder_mode_name(enum cxl_decoder_mode mode)
 		[CXL_DECODER_MODE_MIXED] = "mixed",
 		[CXL_DECODER_MODE_PMEM] = "pmem",
 		[CXL_DECODER_MODE_RAM] = "ram",
+		[CXL_DECODER_MODE_DYNAMIC_RAM] = "dynamic_ram",
 	};
 
-	if (mode < CXL_DECODER_MODE_NONE || mode > CXL_DECODER_MODE_RAM)
+	if (mode < CXL_DECODER_MODE_NONE || mode > CXL_DECODER_MODE_DYNAMIC_RAM)
 		mode = CXL_DECODER_MODE_NONE;
 	return names[mode];
 }
@@ -235,6 +241,9 @@ cxl_decoder_mode_from_ident(const char *ident)
 		return CXL_DECODER_MODE_RAM;
 	else if (strcmp(ident, "pmem") == 0)
 		return CXL_DECODER_MODE_PMEM;
+	/* region mode: "dynamic_ram" plus optional _shareable / _ro suffixes */
+	else if (strncmp(ident, "dynamic_ram", strlen("dynamic_ram")) == 0)
+		return CXL_DECODER_MODE_DYNAMIC_RAM;
 	return CXL_DECODER_MODE_NONE;
 }
 
@@ -264,6 +273,7 @@ cxl_decoder_get_target_type(struct cxl_decoder *decoder);
 bool cxl_decoder_is_pmem_capable(struct cxl_decoder *decoder);
 bool cxl_decoder_is_volatile_capable(struct cxl_decoder *decoder);
 bool cxl_decoder_is_mem_capable(struct cxl_decoder *decoder);
+bool cxl_decoder_is_dynamic_ram_capable(struct cxl_decoder *decoder);
 bool cxl_decoder_is_accelmem_capable(struct cxl_decoder *decoder);
 bool cxl_decoder_is_back_invalidate_capable(struct cxl_decoder *decoder);
 bool cxl_decoder_is_back_invalidate(struct cxl_decoder *decoder);
@@ -274,6 +284,9 @@ unsigned int cxl_decoder_get_interleave_ways(struct cxl_decoder *decoder);
 struct cxl_region *cxl_decoder_get_region(struct cxl_decoder *decoder);
 struct cxl_region *cxl_decoder_create_pmem_region(struct cxl_decoder *decoder);
 struct cxl_region *cxl_decoder_create_ram_region(struct cxl_decoder *decoder);
+struct cxl_region *cxl_decoder_create_dynamic_ram_region(struct cxl_decoder *decoder,
+							 bool shareable,
+							 bool read_only);
 struct cxl_decoder *cxl_decoder_get_by_name(struct cxl_ctx *ctx,
 					    const char *ident);
 struct cxl_memdev *cxl_decoder_get_memdev(struct cxl_decoder *decoder);
diff --git a/cxl/memdev.c b/cxl/memdev.c
index 7f0d021..405b256 100644
--- a/cxl/memdev.c
+++ b/cxl/memdev.c
@@ -269,8 +269,10 @@ static int __reserve_dpa(struct cxl_memdev *memdev,
 
 	if (mode == CXL_DECODER_MODE_RAM)
 		avail_dpa = cxl_memdev_get_ram_size(memdev);
-	else
+	else if (mode == CXL_DECODER_MODE_PMEM)
 		avail_dpa = cxl_memdev_get_pmem_size(memdev);
+	else
+		avail_dpa = cxl_memdev_get_dynamic_ram_1_size(memdev);
 
 	cxl_decoder_foreach(port, decoder) {
 		size = cxl_decoder_get_dpa_size(decoder);
diff --git a/cxl/region.c b/cxl/region.c
index 28f2654..b03148a 100644
--- a/cxl/region.c
+++ b/cxl/region.c
@@ -368,7 +368,8 @@ static int parse_create_options(struct cxl_ctx *ctx, int count,
 
 	if (param.type) {
 		p->mode = cxl_decoder_mode_from_ident(param.type);
-		if (p->mode == CXL_DECODER_MODE_RAM && param.uuid) {
+		if ((p->mode == CXL_DECODER_MODE_RAM ||
+		     p->mode == CXL_DECODER_MODE_DYNAMIC_RAM) && param.uuid) {
 			log_err(&rl,
 				"can't set UUID for ram / volatile regions");
 			goto err;
@@ -485,6 +486,9 @@ static void collect_minsize(struct cxl_ctx *ctx, struct parsed_params *p)
 		case CXL_DECODER_MODE_PMEM:
 			size = cxl_memdev_get_pmem_size(memdev);
 			break;
+		case CXL_DECODER_MODE_DYNAMIC_RAM:
+			size = cxl_memdev_get_dynamic_ram_1_size(memdev);
+			break;
 		default:
 			/* Shouldn't ever get here */ ;
 		}
@@ -516,8 +520,10 @@ static int create_region_validate_qos_class(struct parsed_params *p)
 
 		if (p->mode == CXL_DECODER_MODE_RAM)
 			qos_class = cxl_memdev_get_ram_qos_class(memdev);
-		else
+		else if (p->mode == CXL_DECODER_MODE_PMEM)
 			qos_class = cxl_memdev_get_pmem_qos_class(memdev);
+		else
+			qos_class = cxl_memdev_get_dynamic_ram_1_qos_class(memdev);
 
 		/* No qos_class entries. Possibly no kernel support */
 		if (qos_class == CXL_QOS_CLASS_NONE)
@@ -556,6 +562,12 @@ static int validate_decoder(struct cxl_decoder *decoder,
 			return -EINVAL;
 		}
 		break;
+	case CXL_DECODER_MODE_DYNAMIC_RAM:
+		if (!cxl_decoder_is_dynamic_ram_capable(decoder)) {
+			log_err(&rl, "%s is not dynamic_ram capable\n", devname);
+			return -EINVAL;
+		}
+		break;
 	default:
 		log_err(&rl, "unknown type: %s\n", param.type);
 		return -EINVAL;
@@ -577,9 +589,11 @@ static void set_type_from_decoder(struct cxl_ctx *ctx, struct parsed_params *p)
 		return;
 
 	/*
-	 * default to pmem if both types are set, otherwise the single
+	 * default to pmem if all types are set, otherwise the single
 	 * capability dominates.
 	 */
+	if (cxl_decoder_is_dynamic_ram_capable(p->root_decoder))
+		p->mode = CXL_DECODER_MODE_DYNAMIC_RAM;
 	if (cxl_decoder_is_volatile_capable(p->root_decoder))
 		p->mode = CXL_DECODER_MODE_RAM;
 	if (cxl_decoder_is_pmem_capable(p->root_decoder))
@@ -798,6 +812,38 @@ static int create_region(struct cxl_ctx *ctx, int *count,
 				param.root_decoder);
 			return -ENXIO;
 		}
+	} else if (p->mode == CXL_DECODER_MODE_DYNAMIC_RAM) {
+		bool shareable = false, read_only = false;
+
+		/*
+		 * A DC region is created for one kind of partition (shared
+		 * and/or read-only); every target must carry that kind.
+		 */
+		for (i = 0; i < p->ways; i++) {
+			struct json_object *jobj =
+				json_object_array_get_idx(p->memdevs, i);
+			struct cxl_memdev *memdev = json_object_get_userdata(jobj);
+			bool s = cxl_memdev_is_dynamic_ram_1_shareable(memdev);
+			bool r = cxl_memdev_is_dynamic_ram_1_read_only(memdev);
+
+			if (i == 0) {
+				shareable = s;
+				read_only = r;
+			} else if (s != shareable || r != read_only) {
+				log_err(&rl, "%s: dynamic_ram_1 partition kind differs from the first target\n",
+					cxl_memdev_get_devname(memdev));
+				return -EINVAL;
+			}
+		}
+
+		region = cxl_decoder_create_dynamic_ram_region(p->root_decoder,
+							       shareable,
+							       read_only);
+		if (!region) {
+			log_err(&rl, "failed to create region under %s\n",
+				param.root_decoder);
+			return -ENXIO;
+		}
 	} else {
 		log_err(&rl, "region type '%s' is not supported\n",
 			param.type);
-- 
2.43.0

