Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174457;
	b=Eur+4UTfMdiSrJwzKx8jdwPyNAoFUREzuQE3EsZZWgJmsya0rSTwxEJK0XswzGEXCYr6
	 yCy2AqyzZXJ0zAaUmmO0m/diQ3nxq30Isd693WD71NK9CAVQWrQ2CDyu9WcPG0+r2kf0a
	 j/9GLL6SGwMGQ2WGiU84DlROdm1NrUr1UfYzKMUiOvJW+tvJ76YmL/D2FyJnyQQR/9dRW
	 tUhDR1qQ1PR/Z6eerhiGKdZiJbjQKlSlOqrC4Xx43J29LUQX/1/zjxGIUvdoMUoi5uECJ
	 FLmCrVN5WRHo1C1NlNi4Y0faKIwdaBFPx6yzZju7ZZVVqcEOSLmpxl7Uql8Ggm33m6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
	b=N7BQEtksyeotJcLgprNG9fUoFQ6xYDBOGJnMAyK02ahJ7drrpVv15pn5fhQqrENtfE6M
	 /ARccbAxNvhvN5fYb4N4zW/T1jO2vp80NJ2DtFdg9+ezO39+NLqE4fmQnkRBeH0l7P0z/
	 rvcRA5KnTC7VFFjBnEBD05EML822ERnF8j51IS7Tq+DVo96hN0yDfrgavtQ6OKpTjRfcA
	 59glYzmPVnc1H1Yewh67pkJoEfTE4HGe7Q8toOZwjR9SXYQCwpSgaHWNpJwIdVWti3fVz
	 +QFw4Ndd8YzDe2syppNaBb8RFy8EqegtoKi3KgQbnxbGF8zHPmt8R1CFasucWXQAPfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j01C2VeZ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3665C606A329
	for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 15:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3665C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j01C2VeZ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386d1859e1cso2017999eec.0
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 07:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174456; x=1797779256; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
        b=j01C2VeZ9zpSEklwJnk+r74gIynLHhy1pavu0JKx/SyQ0PVyMIdVXguiyF94uYav+6
         DHQlXFJcMfQlNIW5TQ/2qek1qyF+wZE8unoXdBL6Sgg1cq7jE3wmHSnzMXq9gz8q1r85
         Fvd0Xc/dfMekL5NjSmo6EALfPoqxMDt0ffPISbwULazIJsAYz8vJfeOXam2N2Nq8xAqK
         aHO78j9yX51aU0jdzDqlAKKX0ZBJPxN3uGyX0l934u9UrJQKf7J2ihYiWLTq9XY0QiHR
         aljY2pQT0kq2DauaMKmLR1FySExBtwhLS4DVgsDeXt3leJCHdNltm74lsXFF/nNsXbY3
         I86w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174456; x=1797779256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
        b=2yo9uCHVFTOlCUivAaFx7QHuWXtWa8uqTS4VUxbyU32IW9ZKlioyulUGxPjZb5MOCF
         Ir6+qvibx2WWacc4anB4cUEFzZMOTREDuWsMTYivswmDqsqVk5QeuXme/EAJc4YUaMwb
         C/7Jr7g2YYY2y7RQYPMMINVXI2yVsRsY2a40/+hfh6yxhUDbTZO14k2CywseVP6lHXIq
         9/5ypDCEx4PJyr4QdVNBy1Y5UpmsjInVp9KKUrWNQtWWQhJoxdt8wRnH3ll6ewSepbEu
         mn37LRTHOjbB6hlimfBbkNPUVP4wfChQndMXbuG7SAkPBZ2niALJtC3mfju361OzkBkm
         02MA==
X-Gm-Message-State: APuU4Z80qfRpdKkLUKrlvvwmafV3WzKpObBiHYQF9Kwa5jLbZkAnnU6F
	Y/cI+8o1CsU47QTPbQkaWNF70wsI+/yUEz5dBpphS9tzqYZHUDGcbeomcMjQJA==
X-Gm-Gg: AZFdTZc7kVYbN2eSTq5BOPq7SkUvfb/F+J0jfz2aLGDD/2OXMnK2Q0Aek/DN0nnJSMt
	SxJoZJ4HCqZr90cpW0oxkMCBW73NkcJ19Xyz+fF4VYGHDwp3obqCg/vdz2xbF/m5GHF74kXHViN
	cAfjbuJVyf9Ke8Mi86IcQknzV45pe35y6fADuVBdgs6ahZ5IPIBqKo6cGg4h6Hcz3VCZhaw/rFA
	XJT/+NyWT+QjAhqhfXwp8GxXSzOZjptBDHrz7zLnnmUsTwyi4ToYdzuO9dgezIJYeVBeBoJAwZa
	+DbBaqxakkHpbRnSSwU6Fu4lEk99dkOKQ/TtWfXiV96evDqxfV0KY71sjdNmISYYiugfxRULetN
	aouoCjZAf57QmS696n/urXKYUrfy11IVOJ6lzeeaG8/Cp64481xKKT8Pe2zdd5BXd71THyi1zqO
	1r1qJiJaen2ukjhynVd4fv9k8pbj+SgHhBoVG3W+ctVll34ovcE1+n3LE/B9ZrYcFEm34ER/Jy9
	xFBLorpLpWl6+hAvESFqrMbeuPGhL2PMR0PbaOfmNNkBggv+3zzSh2wxSKYMlKnsswHAiMLX45d
	nWCkG3D08VEKFTD8W/vVgEsYTLKEkPnef0kC3GAFnCOPEKA4uPxPyCE=
X-Received: by 2002:a05:7300:26a0:b0:386:a10b:f709 with SMTP id 5a478bee46e88-389f492b499mr4879314eec.21.1797174456180;
        Sun, 13 Dec 2026 07:07:36 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:35 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 2/3] dax/bus: fix device name leak in __devm_create_dev_dax() error paths
Date: Sun, 13 Dec 2026 20:37:16 +0530
Message-Id: <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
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

__devm_create_dev_dax() calls device_initialize() and dev_set_name()
before it allocates the initial range, the pgmap copy and the dax_device.
When one of those three steps fails, the err_range, err_pgmap and
err_alloc_dax exits free the dev_dax with kfree(). The name that
dev_set_name() allocated belongs to the embedded kobject and is only
freed when the last reference is dropped with put_device(), so it is
leaked.

While at it, let's improve the error handling and route every failure to
err_put, after the device_initialize() is called.

Fixes: c2f3011ee697 ("device-dax: add an allocation interface for device-dax instances")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index 83442430dc01..7c750665ae74 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1486,11 +1486,12 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 
 	dev = &dev_dax->dev;
 	device_initialize(dev);
+	dev->type = &dev_dax_type;
 	dev_set_name(dev, "dax%d.%d", dax_region->id, dev_dax->id);
 
 	rc = alloc_dev_dax_range(dev_dax, dax_region->res.start, data->size);
 	if (rc)
-		goto err_range;
+		goto err_put;
 
 	if (data->pgmap) {
 		dev_WARN_ONCE(parent, !is_static(dax_region),
@@ -1500,7 +1501,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 				sizeof(struct dev_pagemap), GFP_KERNEL);
 		if (!dev_dax->pgmap) {
 			rc = -ENOMEM;
-			goto err_pgmap;
+			goto err_put;
 		}
 	}
 
@@ -1511,7 +1512,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	dax_dev = alloc_dax(dev_dax, NULL);
 	if (IS_ERR(dax_dev)) {
 		rc = PTR_ERR(dax_dev);
-		goto err_alloc_dax;
+		goto err_put;
 	}
 	set_dax_synchronous(dax_dev);
 	set_dax_nocache(dax_dev);
@@ -1531,14 +1532,11 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	dev->devt = inode->i_rdev;
 	dev->bus = &dax_bus_type;
 	dev->parent = parent;
-	dev->type = &dev_dax_type;
 
 	rc = device_add(dev);
 	if (rc) {
 		kill_dev_dax(dev_dax);
-		free_dev_dax_ranges(dev_dax);
-		put_device(dev);
-		return ERR_PTR(rc);
+		goto err_put;
 	}
 
 	rc = devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, dev);
@@ -1554,12 +1552,11 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 
 	return dev_dax;
 
-err_alloc_dax:
-	kfree(dev_dax->pgmap);
-err_pgmap:
+err_put:
+	/* dev_dax_release() frees the name, the id, the pgmap and dev_dax */
 	free_dev_dax_ranges(dev_dax);
-err_range:
-	free_dev_dax_id(dev_dax);
+	put_device(dev);
+	return ERR_PTR(rc);
 err_id:
 	kfree(dev_dax);
 
-- 
2.39.5

