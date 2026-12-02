Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170821;
	b=PSXJMoI5zxJA5DcFcxiNuU3Ey3IpuzFp5Izdv/B274tEAY6XrWeg1UZuQlstU9Qp6O2p
	 G5EUtkorBRep0urVxD3kUjuCG1A8//snfxOaVrjrW0OKT61L6BtE/PEfcg+E0E3K6XT0f
	 O75p658cdiy+dylI6cf9G+f20le6JFtT0zsAlJAiilc0yAjJLePlr7IJGQUBOicdur9D/
	 NiwX712kCqUSz/0RNcdyzvt4TtfbXJgUMjtB4FmrNxiDlhxZU3x9E6lI+fwY4lK2Aekw5
	 NiXm51jqswsxmrN8X7BMqfvv6jGEW6dQpvkto3P3QZFEqdnfjYVn3trPOftoff/Paqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=p64afgbZutNjZh9pHqxrzChtE0+hd5MB94z/UWj6xBU=;
	b=GMyoCmOa7X+DUSWEXgWrw0GYqWEDUqTWX9aCwA9UboGVVc+eLW3OcjHC6XxAzHLCWpWm
	 RTfOx4FXa6s1eKsrLKggZXIoBwaTkMTN52coEZGyQ1MhJBFT/5LdDB+fv9IBJy5HzAIQA
	 BoackU1pljiEtsZ7sJq+dqDTzRGpegmmdU8vZhM3TvI89GIsSZzc84VAvWbQkYSSCMrS2
	 CT3wo+bFZ4ItsU2r47b7KdB89mGqNs2LNA+0xjcDv2TUNsxy/FeOt7gSviroel03oZk7I
	 eVN/MhmQuJdXoTxId+3unBLtDtg6MXUAM9EiwT2Z3V/GY8lurqVACHy5vMIsF/gSm4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JYNmYY1A;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C33606A692
	for <nvdimm@lists.linux.dev>; Wed,  2 Dec 2026 00:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C33606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JYNmYY1A
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so7137897a12.3
        for <nvdimm@lists.linux.dev>; Tue, 01 Dec 2026 16:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170820; x=1796775620; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p64afgbZutNjZh9pHqxrzChtE0+hd5MB94z/UWj6xBU=;
        b=JYNmYY1AI6XP3QpQlC25fPTWoulbO1+4rR9LbH0HvuCOTu/ekO087vbfddu6z9i6i5
         fZ//MpVtatWe1wlh4lOTI4wDHk45BcQhfIxlavkowhqOmGlTZPFn6Qbt8YOnQANy0zMa
         pHkGaCbNahLBxniq+7QMRqZnABc0GuRL29T5aiElEXCQHFPzfF6FqMxn4Bj0QpT0Pzh4
         1XS40CRK/CUArIddSqM6WRGSjOCWPP57eTU4YuVkNF2SELgbmorvNXR9/I3tbB0eG8si
         QIa2Cxj5D1nubAkOVA75w6AlSRhvOeZFeSsAnsqLw2JgE4ezWNSqNAl8uqj3evhVZGYa
         yR2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170820; x=1796775620;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p64afgbZutNjZh9pHqxrzChtE0+hd5MB94z/UWj6xBU=;
        b=AqotJ3EVZVyZBO2eNXJ8JBgsfDxRZaN9HpnngHIn+4dzJ9vL7zvIo7j+W9MeBMOYBR
         UKNnpF3MVTkLOeBJlUcHPXFbg/WuQfnbQP21xDLlJy7WivUjvXiZFQILXchp9Jkigni/
         OYpWJ0Zrkom62flt/fFsIieJBOf1LPtawnKqLh8utDj4YiiKTgxm4uwUKzavEdXFBhk4
         /2Kvg3p8CrNP+PD3BjRzGUfQSl29QROcxaQAdV+2GfNPpRa+IZ5ImrRrn9YBhbUmNVOP
         +2UySi8UetPqTv+mY7hqLS2LnmwQpOkpjdeD2maV7SEE/uf2OhKUQ0bqAZixX59CQnbb
         qTtQ==
X-Forwarded-Encrypted: i=1; AL+hErFPT4Y35zip4MrTaSJob3Lb6GJ3TQUq1/AOnN8sP/6/GBHT4a/zxhKvOz+CwURJ9D7kHpn1pmQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8XMKaZSIzFAYtDTArNVuUzhyKxWXCO2MEM4MP5TAyY1+W3sjDQ
	8By03PQwzVH311dEPAk0o6Oav1sVxrJSy/II5xR7oo9V+7y6cLtwL6GV+n9NSOW4s64IFVCaoho
	V+vqmIwHbw4LPWV47CSu/+jk2Ig==
X-Received: from pjbft5.prod.google.com ([2002:a17:90b:f85:b0:3b5:125e:8331])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3d4d:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b41c95b149mr38583146a91.40.1796170819987;
 Tue, 01 Dec 2026 16:20:19 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:42 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-8-suseendranb@google.com>
Subject: [RFC PATCH 07/11] nvdimm/ramdax: manage bus and DIMM allocations with devres
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"

ramdax_probe() inherited a static nvdimm_bus_descriptor from e820_pmem,
sharing a single descriptor across all probed pmem-region platform
devices (and omitting nd_desc->of_node). In addition,
ramdax_register_dimm() allocates dimm, nd_set, and the memremap()'d
label area without freeing or unmapping them in ramdax_remove() or when
a multi-resource probe fails partway through.

Allocate nd_desc, dimm, and nd_set with devm_kzalloc_obj() and map
dimm->label_area with devm_memremap() so each device owns its bus
descriptor and devres releases DIMM and region state after
nvdimm_bus_unregister() on unbind or failed probe.

Fixes: 43bc0aa19a21 ("nvdimm: allow exposing RAM carveouts as NVDIMM DIMM devices")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 drivers/nvdimm/ramdax.c | 123 ++++++++++++++--------------------------
 1 file changed, 44 insertions(+), 79 deletions(-)

diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index e76fca736d76..cca470d071eb 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -11,7 +11,7 @@
 #include <linux/libnvdimm.h>
 #include <linux/module.h>
 #include <linux/numa.h>
-#include <linux/slab.h>
+#include <linux/err.h>
 #include <linux/io.h>
 #include <linux/of.h>
 
@@ -31,16 +31,16 @@ static void ramdax_remove(struct platform_device *pdev)
 	nvdimm_bus_unregister(nvdimm_bus);
 }
 
-static int ramdax_register_region(struct resource *res,
-		struct nvdimm *nvdimm,
-		struct nvdimm_bus *nvdimm_bus)
+static int ramdax_register_region(struct device *dev, struct resource *res,
+				  struct nvdimm *nvdimm,
+				  struct nvdimm_bus *nvdimm_bus)
 {
 	struct nd_mapping_desc mapping;
 	struct nd_region_desc ndr_desc;
 	struct nd_interleave_set *nd_set;
 	int nid = phys_to_target_node(res->start);
 
-	nd_set = kzalloc_obj(*nd_set);
+	nd_set = devm_kzalloc_obj(dev, *nd_set);
 	if (!nd_set)
 		return -ENOMEM;
 
@@ -62,34 +62,28 @@ static int ramdax_register_region(struct resource *res,
 	ndr_desc.nd_set = nd_set;
 
 	if (!nvdimm_pmem_region_create(nvdimm_bus, &ndr_desc))
-		goto err_free_nd_set;
+		return -ENXIO;
 
 	return 0;
-
-err_free_nd_set:
-	kfree(nd_set);
-	return -ENXIO;
 }
 
 static int ramdax_register_dimm(struct resource *res, void *data)
 {
+	struct device *dev = data;
+	struct nvdimm_bus *nvdimm_bus = dev_get_drvdata(dev);
 	resource_size_t start = res->start;
 	resource_size_t size = resource_size(res);
 	unsigned long flags = 0, cmd_mask = 0;
-	struct nvdimm_bus *nvdimm_bus = data;
 	struct ramdax_dimm *dimm;
-	int err;
 
-	dimm = kzalloc_obj(*dimm);
+	dimm = devm_kzalloc_obj(dev, *dimm);
 	if (!dimm)
 		return -ENOMEM;
 
-	dimm->label_area = memremap(start + size - LABEL_AREA_SIZE,
-				    LABEL_AREA_SIZE, MEMREMAP_WB);
-	if (!dimm->label_area) {
-		err = -ENOMEM;
-		goto err_free_dimm;
-	}
+	dimm->label_area = devm_memremap(dev, start + size - LABEL_AREA_SIZE,
+					 LABEL_AREA_SIZE, MEMREMAP_WB);
+	if (IS_ERR(dimm->label_area))
+		return PTR_ERR(dimm->label_area);
 
 	set_bit(NDD_LABELING, &flags);
 	set_bit(NDD_REGISTER_SYNC, &flags);
@@ -99,24 +93,10 @@ static int ramdax_register_dimm(struct resource *res, void *data)
 	dimm->nvdimm = nvdimm_create(nvdimm_bus, dimm,
 				     /* dimm_attribute_groups */ NULL,
 				     flags, cmd_mask, 0, NULL);
-	if (!dimm->nvdimm) {
-		err = -ENOMEM;
-		goto err_unmap_label;
-	}
-
-	err = ramdax_register_region(res, dimm->nvdimm, nvdimm_bus);
-	if (err)
-		goto err_remove_nvdimm;
-
-	return 0;
+	if (!dimm->nvdimm)
+		return -ENOMEM;
 
-err_remove_nvdimm:
-	nvdimm_delete(dimm->nvdimm);
-err_unmap_label:
-	memunmap(dimm->label_area);
-err_free_dimm:
-	kfree(dimm);
-	return err;
+	return ramdax_register_region(dev, res, dimm->nvdimm, nvdimm_bus);
 }
 
 static int ramdax_get_config_size(struct nvdimm *nvdimm, int buf_len,
@@ -210,60 +190,45 @@ static const struct of_device_id ramdax_of_matches[] = {
 };
 #endif
 
-static int ramdax_probe_of(struct platform_device *pdev,
-		struct nvdimm_bus *bus, struct device_node *np)
-{
-	int err;
-
-	if (!of_match_node(ramdax_of_matches, np))
-		return -ENODEV;
-
-	for (int i = 0; i < pdev->num_resources; i++) {
-		err = ramdax_register_dimm(&pdev->resource[i], bus);
-		if (err)
-			goto err_unregister;
-	}
-
-	return 0;
-
-err_unregister:
-	/*
-	 * FIXME: should we unregister the dimms that were registered
-	 * successfully
-	 */
-	return err;
-}
-
 static int ramdax_probe(struct platform_device *pdev)
 {
-	static struct nvdimm_bus_descriptor nd_desc;
 	struct device *dev = &pdev->dev;
+	struct device_node *np = dev_of_node(dev);
+	struct nvdimm_bus_descriptor *nd_desc;
 	struct nvdimm_bus *nvdimm_bus;
-	struct device_node *np;
-	int rc = -ENXIO;
+	int rc = -ENODEV;
+
+	if (np && !of_match_node(ramdax_of_matches, np))
+		return -ENODEV;
+
+	nd_desc = devm_kzalloc_obj(dev, *nd_desc);
+	if (!nd_desc)
+		return -ENOMEM;
 
-	nd_desc.provider_name = "ramdax";
-	nd_desc.module = THIS_MODULE;
-	nd_desc.ndctl = ramdax_ctl;
-	nvdimm_bus = nvdimm_bus_register(dev, &nd_desc);
+	nd_desc->provider_name = "ramdax";
+	nd_desc->module = THIS_MODULE;
+	nd_desc->of_node = np;
+	nd_desc->ndctl = ramdax_ctl;
+	nvdimm_bus = nvdimm_bus_register(dev, nd_desc);
 	if (!nvdimm_bus)
-		goto err;
+		return -ENXIO;
 
-	np = dev_of_node(&pdev->dev);
-	if (np)
-		rc = ramdax_probe_of(pdev, nvdimm_bus, np);
-	else
+	platform_set_drvdata(pdev, nvdimm_bus);
+
+	if (np) {
+		for (unsigned int i = 0; i < pdev->num_resources; i++) {
+			rc = ramdax_register_dimm(&pdev->resource[i], dev);
+			if (rc)
+				break;
+		}
+	} else {
 		rc = walk_iomem_res_desc(IORES_DESC_PERSISTENT_MEMORY_LEGACY,
-					 IORESOURCE_MEM, 0, -1, nvdimm_bus,
+					 IORESOURCE_MEM, 0, -1, dev,
 					 ramdax_register_dimm);
+	}
 	if (rc)
-		goto err;
+		nvdimm_bus_unregister(nvdimm_bus);
 
-	platform_set_drvdata(pdev, nvdimm_bus);
-
-	return 0;
-err:
-	nvdimm_bus_unregister(nvdimm_bus);
 	return rc;
 }
 
