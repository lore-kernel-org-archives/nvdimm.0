Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385421;
	b=B7H0wctTOS4yjxWyE6nq1aJ/nXA7dCxZHSB1iBe9/MeNOIyEC1R6VPirjK7pDZz1Yzo/
	 jEIdCht06VMPT16W6FafGD998Mn8uyj07vObZSudNlKS26enwlaozlIhh3DWs6N/SXVu9
	 EN2RdEDgu+/orAKfXT7cNW3uZqnVc8M207bLobITcFZ+XMzoXK3JNLW6K7EFVeZptYKAt
	 K9NJI2eATUAfIroFH04Z8EAFTyHuMUcXW1kUvE2JEuidDLsd1uBD2VjXQrW8aWJbCuxkX
	 YBU9yntoC6YhDwA8ma7KVvgTBqC/L6k6XUoK3wMex0G90v83vmFO0sbH+49ENoJpbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Iua4bmiBCkQnHCyiW5N5TbMQCPxXfgv6XGElCQBqDp8=;
	b=KuvWtEgkOnLmJqzAoncB2w+sgsWKLJiUMoKLZ7t9Z3viWn3eB7y7tVcMh8egAvCL0NdP
	 j/RZk0gqwmoQPO09Ih2z4iUZw/Jqa0A1g0CaNnZcPCjS2/J3hb2VGyFzUoQVSZEYwzdxy
	 fEPxGHudYPk1dk4Bf0UhWJAZy+h60UC7QJBL56tt+7PK30KAIEk7lblmcp2hBwYI82MCd
	 y9LcyLGMzu8WDgQfMhS3NXQEUKRtdXoIheF+B759bdDeiLwGXxgiGchdJUGBUEhmKfgM8
	 0oyataYtHOzi9DSiVi9BQLotuB09V9cthqr5bXa8Sy4fa7pvpdoUzl2CPunbS/bf8Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pqkmsH7B;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C71606A33C
	for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 01:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C71606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pqkmsH7B
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a4e434818so770963eec.0
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 17:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385418; x=1797990218; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iua4bmiBCkQnHCyiW5N5TbMQCPxXfgv6XGElCQBqDp8=;
        b=pqkmsH7BJNc7Z9Rud5xICCoFKyVqgJDYiqvWVSgY5EV7jE9dNQtqfCUpbnqJbGRFDC
         WRjXxHeNfi9+SK95QLG3aW1MekuIsOqYFD5WWg6RspsucQ+QdXluvd3FrVvqN1KR+Q0K
         RLnhlFMEprdZ0GmRtRLVzw3VeZXY40O96TIB6nob+iVb13NHSmmxbD/UPUH8KoIXwTH0
         ZhDLz4rhN/5aUdcpjlaT03Is59NY/rSsYjsRlX8a++CMQqcnDpMcfR55301W/A23P6zJ
         n+qzzVy3erDEpDaY7qz0NJpS6IyVtGfoPJPImHKbC5WWMeIShaALhVCHy885nB5n826g
         VXkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385418; x=1797990218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iua4bmiBCkQnHCyiW5N5TbMQCPxXfgv6XGElCQBqDp8=;
        b=H+QE9Ny9IixG0EbluqoTFBigHRR1LAXJ0EQ5GJ+pP9YZ4us5PvmMY7cGMVaUnH9SoD
         X0PLSjuuG1CkKvo3nGcTEmhb28o8q5hGZf7bfX/2yY6dHBoMceKyAPIlUuF7l4QHAgjt
         nj0ps3SLc8vcjmRkh1FGPecqawv3Bn+Kwy1K2tj83Wp8QvTwjTomiOvsJGmxWJC/y59O
         k418WCE54aqHTgv6B3WYkSqYQMRGryjYXK1Bq6RkMs9I5xI5WYmnszkTY63Dxzyt28DZ
         LGZBLWeEsvVvWnl3L3FhpN7497uSrgE9v1g/tQdmzIdio1KE3ogHo6h50fNL7gH11G01
         sMIw==
X-Gm-Message-State: AB4q+uGudPZaMrMJjuvxSsl8FTLOKA2BOjqIDoOAeJiL81BSLEfoUImK
	xz+E9u7ItKxSWeuHpIzYrLCpwxiH6HfEEO3jhdZbtQBz3iIhSy3Mta3QI/k+oGmG
X-Gm-Gg: AZFdTZdRjYH169CVYPxgz2OUJiMp2Uw+rOm0xXbxg5JYgPTp1lD7pt83moQLoGgOJjI
	AC8yGoE3YvXPwCm+SDkk/tusEGlB6UzfNpGi9bTHQa3qgx4fN6N3E8LKvMkJslsMrAzQpjfxCrb
	vfqIWfOhuM6Odgps+dhVZ5hYn84Wxn5OgkhCwGoks27I1tfUAngwyDcYcjZpgsSZJl/nu1Ww120
	98GIaqnosktazAp0iM7c4dJ7EdvlmFTwOhbx9w2d9YcMt5bwlXcNkxFHk7QFU7CUiyZOBzTaP3i
	Gx3Y7XXdNWji8pA7BByZsIKtXTzZ0ZiDTwAd1SQSiJS21/g3IRsYdqMGRLJ42Phyf8Om9H2EXne
	YdO5p4wmG3YtFcSZ+uC/3ZWT+QZ+40KFR/0qy+Q/rFL82FvRRtJn0tFXWaxOWyUs29O6ZnGE8pE
	ZmFEHTl2AS1iKRNMmGOe4nbAolAH++YdLGxVCSrYbBQNBDKclUFOsJWcS8FFHhvj/uTBIyPKyww
	Xpl0ldk2ycK6LeOfZ0gJEZTH6MckVb7Pn8S5o+qLkR4Bi0qaWflx03Ahm7Psp+NEftTqDybxi6k
	sPmvW7YapKh7bnDhJVhPPHyFlY2l7p0IvcVcThxx0cFy3F1mHHcNxe0t7nqd47Z/BEUoj0TgjsQ
	bqqJintk=
X-Received: by 2002:a05:693c:a787:10b0:389:bbe0:312e with SMTP id 5a478bee46e88-38a578d36damr484132eec.10.1797385418133;
        Tue, 15 Dec 2026 17:43:38 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm9357882eec.9.2026.12.15.17.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:43:37 -0800 (PST)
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
Subject: [ndctl PATCH 2/4] libcxl: Add extent functionality to DC regions
Date: Wed, 16 Dec 2026 10:46:06 +0900
Message-ID: <20261216014633.18364-3-anisa.su@samsung.com>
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

DCD regions have 0 or more extents.  The ability to list those and their
properties is useful to end users.

Add extent scanning and reporting functionality to libcxl.  Extents
sit under their allocation's tag_groupX.Y directory in the region's
dax_region, the directory's uuid being the tag; an untagged extent is
an extentX.Y child of the dax_region itself and is read with the null
tag.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
---
 Documentation/cxl/lib/libcxl.txt |  28 ++++
 cxl/lib/libcxl.c                 | 220 +++++++++++++++++++++++++++++++
 cxl/lib/libcxl.sym               |   6 +
 cxl/lib/private.h                |  11 ++
 cxl/libcxl.h                     |  12 ++
 5 files changed, 277 insertions(+)

diff --git a/Documentation/cxl/lib/libcxl.txt b/Documentation/cxl/lib/libcxl.txt
index 735fced..3abbf8e 100644
--- a/Documentation/cxl/lib/libcxl.txt
+++ b/Documentation/cxl/lib/libcxl.txt
@@ -650,6 +650,34 @@ where its properties can be interrogated by daxctl. The helper
 cxl_region_get_daxctl_region() returns an 'struct daxctl_region *' that
 can be used with other libdaxctl APIs.
 
+EXTENTS
+-------
+
+=== EXTENT: Enumeration
+----
+struct cxl_region_extent;
+struct cxl_region_extent *cxl_extent_get_first(struct cxl_region *region);
+struct cxl_region_extent *cxl_extent_get_next(struct cxl_region_extent *extent);
+#define cxl_extent_foreach(region, extent) \
+        for (extent = cxl_extent_get_first(region); \
+             extent != NULL; \
+             extent = cxl_extent_get_next(extent))
+
+----
+
+=== EXTENT: Attributes
+----
+unsigned long long cxl_extent_get_offset(struct cxl_region_extent *extent);
+unsigned long long cxl_extent_get_length(struct cxl_region_extent *extent);
+void cxl_extent_get_uuid(struct cxl_region_extent *extent, uuid_t uuid);
+int cxl_extent_get_shared_extent_seq(struct cxl_region_extent *extent);
+----
+
+Extents represent available memory within a dynamic capacity region.  Extent
+objects are available for informational purposes to aid in allocation of
+memory.
+
+
 include::../../copyright.txt[]
 
 SEE ALSO
diff --git a/cxl/lib/libcxl.c b/cxl/lib/libcxl.c
index 81ce038..8a0b099 100644
--- a/cxl/lib/libcxl.c
+++ b/cxl/lib/libcxl.c
@@ -110,11 +110,16 @@ static void free_target(struct cxl_target *target, struct list_head *head)
 static void free_region(struct cxl_region *region, struct list_head *head)
 {
 	struct cxl_memdev_mapping *mapping, *_m;
+	struct cxl_region_extent *extent, *_e;
 
 	list_for_each_safe(&region->mappings, mapping, _m, list) {
 		list_del_from(&region->mappings, &mapping->list);
 		free(mapping);
 	}
+	list_for_each_safe(&region->extents, extent, _e, list) {
+		list_del_from(&region->extents, &extent->list);
+		free(extent);
+	}
 	if (head)
 		list_del_from(head, &region->list);
 	kmod_module_unref(region->module);
@@ -635,6 +640,7 @@ static void *add_cxl_region(void *parent, int id, const char *cxlregion_base)
 	region->ctx = ctx;
 	region->decoder = decoder;
 	list_head_init(&region->mappings);
+	list_head_init(&region->extents);
 
 	region->dev_path = strdup(cxlregion_base);
 	if (!region->dev_path)
@@ -1257,6 +1263,220 @@ cxl_mapping_get_next(struct cxl_memdev_mapping *mapping)
 	return list_next(&region->mappings, mapping, list);
 }
 
+/* Read one extentX.Y directory; @uuid is the tag of its allocation */
+static void cxl_extents_add_extent(struct cxl_region *region,
+				   const char *extent_path, const char *name,
+				   const uuid_t uuid)
+{
+	const char *devname = cxl_region_get_devname(region);
+	struct cxl_ctx *ctx = cxl_region_get_ctx(region);
+	char buf[SYSFS_ATTR_SIZE];
+	struct cxl_region_extent *extent;
+	u64 offset, length;
+	char *path;
+
+	path = calloc(1, strlen(extent_path) + 32);
+	if (!path) {
+		err(ctx, "%s: allocation failure\n", devname);
+		return;
+	}
+
+	sprintf(path, "%s/offset", extent_path);
+	if (sysfs_read_attr(ctx, path, buf) < 0) {
+		err(ctx, "%s: failed to read %s/offset\n", devname, name);
+		goto out;
+	}
+
+	offset = strtoull(buf, NULL, 0);
+	if (offset == ULLONG_MAX) {
+		err(ctx, "%s %s: failed to read offset\n", devname, name);
+		goto out;
+	}
+
+	sprintf(path, "%s/length", extent_path);
+	if (sysfs_read_attr(ctx, path, buf) < 0) {
+		err(ctx, "%s: failed to read %s/length\n", devname, name);
+		goto out;
+	}
+
+	length = strtoull(buf, NULL, 0);
+	if (length == ULLONG_MAX) {
+		err(ctx, "%s %s: failed to read length\n", devname, name);
+		goto out;
+	}
+
+	extent = calloc(1, sizeof(*extent));
+	if (!extent) {
+		err(ctx, "%s %s: allocation failure\n", devname, name);
+		goto out;
+	}
+	uuid_copy(extent->uuid, uuid);
+	extent->region = region;
+	extent->offset = offset;
+	extent->length = length;
+
+	/* Only extents of a shareable partition carry a sequence */
+	extent->shared_extent_seq = -1;
+	sprintf(path, "%s/shared_extn_seq", extent_path);
+	if (sysfs_read_attr(ctx, path, buf) == 0)
+		extent->shared_extent_seq = strtol(buf, NULL, 0);
+
+	list_node_init(&extent->list);
+	list_add(&region->extents, &extent->list);
+	dbg(ctx, "%s added %s\n", devname, name);
+out:
+	free(path);
+}
+
+/* Read the extentX.Y entries of one tag_groupX.Y directory */
+static void cxl_extents_add_group(struct cxl_region *region,
+				  const char *group_path)
+{
+	const char *devname = cxl_region_get_devname(region);
+	struct cxl_ctx *ctx = cxl_region_get_ctx(region);
+	char buf[SYSFS_ATTR_SIZE];
+	struct dirent *de;
+	char *extent_path;
+	uuid_t uuid;
+	DIR *dir;
+
+	extent_path = calloc(1, strlen(group_path) + 64);
+	if (!extent_path) {
+		err(ctx, "%s: allocation failure\n", devname);
+		return;
+	}
+
+	/* The group's uuid is the tag of every extent in it */
+	sprintf(extent_path, "%s/uuid", group_path);
+	if (sysfs_read_attr(ctx, extent_path, buf) < 0 ||
+	    uuid_parse(buf, uuid) < 0) {
+		err(ctx, "%s: failed to read %s\n", devname, extent_path);
+		free(extent_path);
+		return;
+	}
+
+	dir = opendir(group_path);
+	if (!dir) {
+		err(ctx, "%s: failed to open %s: %s\n", devname, group_path,
+		    strerror(errno));
+		free(extent_path);
+		return;
+	}
+
+	while ((de = readdir(dir)) != NULL) {
+		int id, region_id;
+
+		if (sscanf(de->d_name, "extent%d.%d", &region_id, &id) != 2)
+			continue;
+
+		sprintf(extent_path, "%s/%s", group_path, de->d_name);
+		cxl_extents_add_extent(region, extent_path, de->d_name, uuid);
+	}
+	free(extent_path);
+	closedir(dir);
+}
+
+static void cxl_extents_init(struct cxl_region *region)
+{
+	const char *devname = cxl_region_get_devname(region);
+	struct cxl_ctx *ctx = cxl_region_get_ctx(region);
+	char *child_path, *dax_region_path;
+	struct dirent *de;
+	DIR *dir;
+
+	if (region->extents_init)
+		return;
+	region->extents_init = 1;
+
+	dax_region_path = calloc(1, strlen(region->dev_path) + 64);
+	if (!dax_region_path) {
+		err(ctx, "%s: allocation failure\n", devname);
+		return;
+	}
+
+	child_path = calloc(1, strlen(region->dev_path) + 100);
+	if (!child_path) {
+		err(ctx, "%s: allocation failure\n", devname);
+		free(dax_region_path);
+		return;
+	}
+
+	sprintf(dax_region_path, "%s/dax_region%d",
+		region->dev_path, region->id);
+	dir = opendir(dax_region_path);
+	if (!dir) {
+		err(ctx, "no extents found (%s): %s\n",
+			strerror(errno), dax_region_path);
+		free(child_path);
+		free(dax_region_path);
+		return;
+	}
+
+	/*
+	 * Tagged extents sit under their tag_groupX.Y; untagged extents are
+	 * extentX.Y children of the dax_region itself.
+	 */
+	while ((de = readdir(dir)) != NULL) {
+		int id, region_id;
+
+		sprintf(child_path, "%s/%s", dax_region_path, de->d_name);
+		if (sscanf(de->d_name, "tag_group%d.%d", &region_id, &id) == 2) {
+			cxl_extents_add_group(region, child_path);
+		} else if (sscanf(de->d_name, "extent%d.%d",
+				  &region_id, &id) == 2) {
+			uuid_t null_uuid;
+
+			uuid_clear(null_uuid);
+			cxl_extents_add_extent(region, child_path, de->d_name,
+					       null_uuid);
+		}
+	}
+	free(child_path);
+	free(dax_region_path);
+	closedir(dir);
+}
+
+CXL_EXPORT struct cxl_region_extent *
+cxl_extent_get_first(struct cxl_region *region)
+{
+	cxl_extents_init(region);
+
+	return list_top(&region->extents, struct cxl_region_extent, list);
+}
+
+CXL_EXPORT struct cxl_region_extent *
+cxl_extent_get_next(struct cxl_region_extent *extent)
+{
+	struct cxl_region *region = extent->region;
+
+	return list_next(&region->extents, extent, list);
+}
+
+CXL_EXPORT unsigned long long
+cxl_extent_get_offset(struct cxl_region_extent *extent)
+{
+	return extent->offset;
+}
+
+CXL_EXPORT unsigned long long
+cxl_extent_get_length(struct cxl_region_extent *extent)
+{
+	return extent->length;
+}
+
+CXL_EXPORT void
+cxl_extent_get_uuid(struct cxl_region_extent *extent, uuid_t uuid)
+{
+	memcpy(uuid, extent->uuid, sizeof(uuid_t));
+}
+
+/* The device-assigned Shared Extent Sequence, or -1 off a shareable partition */
+CXL_EXPORT int
+cxl_extent_get_shared_extent_seq(struct cxl_region_extent *extent)
+{
+	return extent->shared_extent_seq;
+}
+
 CXL_EXPORT struct cxl_decoder *
 cxl_mapping_get_decoder(struct cxl_memdev_mapping *mapping)
 {
diff --git a/cxl/lib/libcxl.sym b/cxl/lib/libcxl.sym
index eea4d7e..a43cf61 100644
--- a/cxl/lib/libcxl.sym
+++ b/cxl/lib/libcxl.sym
@@ -335,4 +335,10 @@ global:
 	cxl_memdev_is_dynamic_ram_1_shareable;
 	cxl_memdev_is_dynamic_ram_1_read_only;
 	cxl_decoder_create_dynamic_ram_region;
+	cxl_extent_get_first;
+	cxl_extent_get_next;
+	cxl_extent_get_offset;
+	cxl_extent_get_length;
+	cxl_extent_get_uuid;
+	cxl_extent_get_shared_extent_seq;
 } LIBCXL_13;
diff --git a/cxl/lib/private.h b/cxl/lib/private.h
index c2a7454..c4c69d6 100644
--- a/cxl/lib/private.h
+++ b/cxl/lib/private.h
@@ -187,6 +187,7 @@ struct cxl_region {
 	struct cxl_decoder *decoder;
 	struct list_node list;
 	int mappings_init;
+	int extents_init;
 	struct cxl_ctx *ctx;
 	void *dev_buf;
 	size_t buf_len;
@@ -204,6 +205,7 @@ struct cxl_region {
 	struct daxctl_region *dax_region;
 	struct kmod_module *module;
 	struct list_head mappings;
+	struct list_head extents;
 };
 
 struct cxl_memdev_mapping {
@@ -213,6 +215,15 @@ struct cxl_memdev_mapping {
 	struct list_node list;
 };
 
+struct cxl_region_extent {
+	struct cxl_region *region;
+	u64 offset;
+	u64 length;
+	uuid_t uuid;
+	int shared_extent_seq;
+	struct list_node list;
+};
+
 enum cxl_cmd_query_status {
 	CXL_CMD_QUERY_NOT_RUN = 0,
 	CXL_CMD_QUERY_OK,
diff --git a/cxl/libcxl.h b/cxl/libcxl.h
index 63694cc..b63736c 100644
--- a/cxl/libcxl.h
+++ b/cxl/libcxl.h
@@ -401,6 +401,18 @@ unsigned int cxl_mapping_get_position(struct cxl_memdev_mapping *mapping);
              mapping != NULL; \
              mapping = cxl_mapping_get_next(mapping))
 
+struct cxl_region_extent;
+struct cxl_region_extent *cxl_extent_get_first(struct cxl_region *region);
+struct cxl_region_extent *cxl_extent_get_next(struct cxl_region_extent *extent);
+#define cxl_extent_foreach(region, extent) \
+        for (extent = cxl_extent_get_first(region); \
+             extent != NULL; \
+             extent = cxl_extent_get_next(extent))
+unsigned long long cxl_extent_get_offset(struct cxl_region_extent *extent);
+unsigned long long cxl_extent_get_length(struct cxl_region_extent *extent);
+void cxl_extent_get_uuid(struct cxl_region_extent *extent, uuid_t uuid);
+int cxl_extent_get_shared_extent_seq(struct cxl_region_extent *extent);
+
 struct cxl_cmd;
 const char *cxl_cmd_get_devname(struct cxl_cmd *cmd);
 struct cxl_cmd *cxl_cmd_new_raw(struct cxl_memdev *memdev, int opcode);
-- 
2.43.0

