Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385430;
	b=Zc1LJcUYfRXaLhx42g+6TMTRRPCNrbbt+m1mLfvbAM2teJMY/yWQOkXc2vSZBjbz5/06
	 qLmiEGZcwArBIoPi+wirtb2amqZNK5D3pepcQ9a7NYFrl2T5pLSPDoTv6RVcPFv2Z7Zep
	 CdR98Pb27p76XiT0Vy/57/PJSAvRQ7pjA2EqhgkNN7026tqm6n4RSVQmtHTWELn0Kv9yQ
	 pOo2/igZ7sgsfdN+DqSFVZq0G0ieTfmgRyQQeZuA8ZBvPTSN3I2AFWfYZI+jp0ZQSDn2r
	 LYpblgQO3cBag0h2kmoJ21ewhMGznfDhbix1LJW9LJzWbKpVREvjCsEyfssctNy+TsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XZIFC8Z2pbuxyrhqqVpTujpXR63qLWS6nhzbQmeJnSE=;
	b=fWobN4ajIKq3uYfehuFel/vuuNRYtD8SlErqaBm0/pmJ0/DL/bx9jAPHyt8eVWm723uu
	 612CR7cTdrwKEG2gd4aAw4Saum27hHiU0+qAfiC/rcI3clfyui7cKHnwBP8hpzZxm2G8h
	 ZtxVH0lFATRxgwl5f09fjmeKa2WkKzmstx0FKUxSWkpn/Zl+MIwwvCmZfirQGdJ4vE9FK
	 w9pxHfMpIhxhdiRw1g6leK6u2XcPyFotwJkBAu0A2/snUJAHIZ9OKErKHFR1ZwoQeEiB7
	 3esQWcbYcVw+IGtOU2VB1rUxIWTH6yK3+B1OaxLr/J5+OfOVVrC4HewO5Cy2zHouYWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxxLVDwP;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC8B606A33F
	for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 01:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC8B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxxLVDwP
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so2712581eec.0
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 17:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385427; x=1797990227; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZIFC8Z2pbuxyrhqqVpTujpXR63qLWS6nhzbQmeJnSE=;
        b=mxxLVDwP7tUFfPGl7k2gi9zoReMdCaCiLVrvW9Beh48XVmVJ9r5PzIiBFsqN0t+VyM
         QSaQuie7OIAg9+WtYoxxjjslfYNE7kvB48Lo0oaBW3S7TpErKUrGTTDJFzhZmGBUQInI
         aLAFTKBGtnOpYgeLUemLMj1ZVrjLi00eI31baLlKnG3EgLWvE2ibZP9iEBUn0kU1f7ar
         DIuX8RqpclnfaHr5Qlc+1af2q2/qH4ae3mVJ3YlPTRdPgyoRl7T6ZV1Gh2KnosUv+5sS
         xzctQgKEx/HuIxE7hfQ8vWhSDlLtex7/R1mz9MA0YqASmNsNc/mouHizWrdzVoAF27XN
         aTMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385427; x=1797990227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZIFC8Z2pbuxyrhqqVpTujpXR63qLWS6nhzbQmeJnSE=;
        b=fs4wjN7vDWPh8c7UWrQU55J9dkJU4OoD7gaVyCmCtT96o+DcedUXYY8qaUTLuRNBgQ
         shds/OuUGXNyox3grmNPMcsDzJn2SRCkLnfi8lVWNDQYiwkH4elbMa8nm4YOdscIZgh4
         dHOkC/MACUKF9MClixdkbmGu7nVNl1Iswv1baSwvhUPggqH6b7Kx/P19xqQpG59fOdeB
         0Cne41nq4LBKWAL/yfuOj5rWmgvUgv0blzgf2bwdWkDmk4EVLU8Z0D2968oJYFsrVLHH
         5XCXI2Lf9xkxlUo37Ghfm3QmfeD3jnppYVetkZfN8e5j3q7jBPwxTJiYLYTxrKdgFPHf
         Q11g==
X-Gm-Message-State: AB4q+uGbHToHCOsTvcoHFncXf4EN7WAvbNh/2QHnPvhBwcABQImdijzw
	939LuM2Zjjv/eEhWyd5XXdG7wWLX+UBRbZqh1svklk/F65nRNXKA9NLWvn3N+16M
X-Gm-Gg: AZFdTZeUAZcbjWDgbsRwCPiftKUEbfM5UQtIGeNz4W8Xcj0vLZotcDHKJbqes0BArAB
	2o1rtmqErKYZM93LcZv2aCEY026E8h6+DGoB1L4zTWydG7EtuUWssobWRkvHgr2YdMdsfC4Lyve
	27BpLiyR6v5Cp8YMFT1PGjUjHOSXceai3VbVO0bX8sqeRRKXu3MmWFjR+gIqkOOZclIcw3w9z8a
	NSLLAfu7OzZX1u44cM2USbDS4HpxRRw1FFn1r5PXOg1RDhDANqcWEWJoewjBi1LB+ppLCOLnU3z
	SGDm+wsGn6e3ouu2VcT6DCVMxuaoA38lkVNXuM8wbmGjcU7QeGOwFnEUuQeyfKVhevqiQofX0Bj
	zlN9ZAbpsEgyU72wHpU5Vllpstay/qrRBgIjpYGKdo5212bEM4dCH/9KmY1JeNkJ2q6KY97FzOP
	KBMYNapIoSF0KEXhgSnwui3oMre+HienocXLpi1aHqq2M9m0KX0RC4nBW2LsVo7Vnoa+OI3bt2i
	JU/bhRZyCEHFDP7h63/sYi8Ry19fVPKJVXyVvSeJN67pGl6OkWD0px2deOU4ggtn/av/sENx/nk
	/0DJR2PEHCKk6LlhXJHXhPDny5dq33s3ERO3DRC9UXLvk1f+OhLqddHJhEidOevACGTt1xirIhZ
	OfKWjloZPmbYsE7nBQ/OHsS/r/EF25g==
X-Received: by 2002:a05:7300:503:b0:386:c850:1f25 with SMTP id 5a478bee46e88-38a546813eemr1664244eec.21.1797385427255;
        Tue, 15 Dec 2026 17:43:47 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm9357882eec.9.2026.12.15.17.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:43:46 -0800 (PST)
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
Subject: [ndctl PATCH 3/4] cxl/region: Add extent output to region query
Date: Wed, 16 Dec 2026 10:46:07 +0900
Message-ID: <20261216014633.18364-4-anisa.su@samsung.com>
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

Add an option for extent output to region queries.  An example of this
is:

	$ ./build/cxl/cxl list -r 8 -Nu
	{
	  "region":"region8",
	  ...
	  "type":"dc",
	  ...
	  "extents":[
	    {
	      "offset":"0x10000000",
	      "length":"64.00 MiB (67.11 MB)",
	      "uuid":"00000000-0000-0000-0000-000000000000"
	    },
	    {
	      "offset":"0x8000000",
	      "length":"64.00 MiB (67.11 MB)",
	      "uuid":"00000000-0000-0000-0000-000000000000"
	    }
	  ]
	}

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
---
 Documentation/cxl/cxl-list.txt | 29 +++++++++++++++++
 cxl/filter.h                   |  3 ++
 cxl/json.c                     | 59 ++++++++++++++++++++++++++++++++++
 cxl/json.h                     |  3 ++
 cxl/list.c                     |  3 ++
 util/json.h                    |  1 +
 6 files changed, 98 insertions(+)

diff --git a/Documentation/cxl/cxl-list.txt b/Documentation/cxl/cxl-list.txt
index 193860b..7512687 100644
--- a/Documentation/cxl/cxl-list.txt
+++ b/Documentation/cxl/cxl-list.txt
@@ -426,6 +426,35 @@ OPTIONS
 }
 ----
 
+-N::
+--extents::
+	Append Dynamic Capacity extent information.
+----
+13:34:28 > ./build/cxl/cxl list -r 8 -Nu
+{
+  "region":"region8",
+  "resource":"0xf030000000",
+  "size":"512.00 MiB (536.87 MB)",
+  "type":"dc",
+  "interleave_ways":1,
+  "interleave_granularity":256,
+  "decode_state":"commit",
+  "extents":[
+    {
+      "offset":"0x10000000",
+      "length":"64.00 MiB (67.11 MB)",
+      "uuid":"00000000-0000-0000-0000-000000000000"
+    },
+    {
+      "offset":"0x8000000",
+      "length":"64.00 MiB (67.11 MB)",
+      "uuid":"00000000-0000-0000-0000-000000000000"
+    }
+  ]
+}
+----
+
+
 -r::
 --region::
 	Specify CXL region device name(s), or device id(s), to filter the listing.
diff --git a/cxl/filter.h b/cxl/filter.h
index 54cd6b6..0416f65 100644
--- a/cxl/filter.h
+++ b/cxl/filter.h
@@ -36,6 +36,7 @@ struct cxl_filter_params {
 	bool alert_config;
 	bool dax;
 	bool media_errors;
+	bool extents;
 	int verbose;
 	struct log_ctx ctx;
 };
@@ -98,6 +99,8 @@ static inline unsigned long cxl_filter_to_flags(struct cxl_filter_params *param)
 		flags |= UTIL_JSON_DAX | UTIL_JSON_DAX_DEVS;
 	if (param->media_errors)
 		flags |= UTIL_JSON_MEDIA_ERRORS;
+	if (param->extents)
+		flags |= UTIL_JSON_EXTENTS;
 	return flags;
 }
 
diff --git a/cxl/json.c b/cxl/json.c
index 44d51b8..60c8a5b 100644
--- a/cxl/json.c
+++ b/cxl/json.c
@@ -1057,6 +1057,62 @@ void util_cxl_mappings_append_json(struct json_object *jregion,
 	json_object_object_add(jregion, "mappings", jmappings);
 }
 
+void util_cxl_extents_append_json(struct json_object *jregion,
+				  struct cxl_region *region,
+				  unsigned long flags)
+{
+	struct json_object *jextents;
+	struct cxl_region_extent *extent;
+
+	if (!cxl_extent_get_first(region))
+		return;
+
+	jextents = json_object_new_array();
+	if (!jextents)
+		return;
+
+	cxl_extent_foreach(region, extent) {
+		struct json_object *jextent, *jobj;
+		unsigned long long val;
+		char uuid_str[40];
+		uuid_t uuid;
+		int seq;
+
+		jextent = json_object_new_object();
+		if (!jextent)
+			continue;
+
+		val = cxl_extent_get_offset(extent);
+		jobj = util_json_object_hex(val, flags);
+		if (jobj)
+			json_object_object_add(jextent, "offset", jobj);
+
+		val = cxl_extent_get_length(extent);
+		jobj = util_json_object_size(val, flags);
+		if (jobj)
+			json_object_object_add(jextent, "length", jobj);
+
+		cxl_extent_get_uuid(extent, uuid);
+		uuid_unparse(uuid, uuid_str);
+		jobj = json_object_new_string(uuid_str);
+		if (jobj)
+			json_object_object_add(jextent, "uuid", jobj);
+
+		seq = cxl_extent_get_shared_extent_seq(extent);
+		if (seq >= 0) {
+			jobj = json_object_new_int(seq);
+			if (jobj)
+				json_object_object_add(jextent,
+						       "shared_extent_seq", jobj);
+		}
+
+		json_object_array_add(jextents, jextent);
+		json_object_set_userdata(jextent, extent, NULL);
+	}
+
+	json_object_object_add(jregion, "extents", jextents);
+}
+
 struct json_object *util_cxl_region_to_json(struct cxl_region *region,
 					     unsigned long flags)
 {
@@ -1161,6 +1217,9 @@ struct json_object *util_cxl_region_to_json(struct cxl_region *region,
 		}
 	}
 
+	if (flags & UTIL_JSON_EXTENTS)
+		util_cxl_extents_append_json(jregion, region, flags);
+
 	if (cxl_region_qos_class_mismatch(region)) {
 		jobj = json_object_new_boolean(true);
 		if (jobj)
diff --git a/cxl/json.h b/cxl/json.h
index eb7572b..f9c07ab 100644
--- a/cxl/json.h
+++ b/cxl/json.h
@@ -20,6 +20,9 @@ struct json_object *util_cxl_region_to_json(struct cxl_region *region,
 void util_cxl_mappings_append_json(struct json_object *jregion,
 				  struct cxl_region *region,
 				  unsigned long flags);
+void util_cxl_extents_append_json(struct json_object *jregion,
+				  struct cxl_region *region,
+				  unsigned long flags);
 void util_cxl_targets_append_json(struct json_object *jdecoder,
 				  struct cxl_decoder *decoder,
 				  const char *ident, const char *serial,
diff --git a/cxl/list.c b/cxl/list.c
index 0b25d78..47d1351 100644
--- a/cxl/list.c
+++ b/cxl/list.c
@@ -59,6 +59,8 @@ static const struct option options[] = {
 		    "include alert configuration information"),
 	OPT_BOOLEAN('L', "media-errors", &param.media_errors,
 		    "include media-error information "),
+	OPT_BOOLEAN('N', "extents", &param.extents,
+		    "include extent information (Dynamic Capacity regions only)"),
 	OPT_INCR('v', "verbose", &param.verbose, "increase output detail"),
 #ifdef ENABLE_DEBUG
 	OPT_BOOLEAN(0, "debug", &debug, "debug list walk"),
@@ -135,6 +137,7 @@ int cmd_list(int argc, const char **argv, struct cxl_ctx *ctx)
 		param.decoders = true;
 		param.targets = true;
 		param.regions = true;
+		param.extents = true;
 		/*fallthrough*/
 	case 0:
 		break;
diff --git a/util/json.h b/util/json.h
index 560f845..79ae324 100644
--- a/util/json.h
+++ b/util/json.h
@@ -21,6 +21,7 @@ enum util_json_flags {
 	UTIL_JSON_TARGETS	= (1 << 11),
 	UTIL_JSON_PARTITION	= (1 << 12),
 	UTIL_JSON_ALERT_CONFIG	= (1 << 13),
+	UTIL_JSON_EXTENTS	= (1 << 14),
 };
 
 void util_display_json_array(FILE *f_out, struct json_object *jarray,
-- 
2.43.0

