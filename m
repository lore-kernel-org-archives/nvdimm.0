Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217493;
	b=IXG0xSEgNLYT4vuckEU29cGJnEdtmq9nzpxla85nB50//sEZGB/O3IkqN37TynxE0voN
	 ZgXXnIe4gT7F55UFmvQgx+CFgR8QkrnqC/l/t/eTBGzhslgdvgow6xRwqhBa5Uys31up0
	 7B7gko8UC0gLKolgecRIM6KhiylpfzncOgV8TZKaOQfAoBMZq0b9NTdat0AoSUsM6Uki5
	 XWdxXTITBF4FGuZ1xW+VVz3ge2pGYUk07CgBJpS6g1/iDa7CU0zP85RHPyS2OQvfg42gy
	 jRDAwKxqmssnFM4DfnV8/gIV4Nl02rONnXmpXF2IEtHG73vIeE5bGNuHSmsRUUrsslw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
	b=Klmi2MggzWEZJGfslaKGqlGCkOCbldDX0wsCYeymFYRniEDpA4xuhVe14RU7DAYMbrn9
	 qcCqU6CMGIFOevYpReCNgEDFJWNC2c3RAehtjgAUbFEMOmYvqhSbRRnswM+P13zaZqKQu
	 rBFssAq6VnfGHDNZTn9hnxQI6H9xZZ27jeThnpfXkNH8g5XjMC9gIWZhSf84C6P+YYIQe
	 a74uGq3h3PaLNhkXfp6mwbh6ln1ZRQrvKGYwkxdpyoNXbnDcu/hT1CqSjwNLUGvh7W1kR
	 lbZA04NFZhmWUALBGSKDfwKpgMHXgCUhnTEUWWxs4c6oNJnbQT+xCDy7IeR0Niw+u5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PpPBCfH+;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14093606A681
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 03:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14093606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PpPBCfH+
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-6dd94f8fa25so2385366eaf.2
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 19:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217492; x=1797822292; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
        b=PpPBCfH+8k9zMAUBXacnytg8/EsGE+sYV5b7gxDCnVP4kWcgjoOJGSAwTVoXCz1Pka
         PvETKSWXUKqTrzec1V1oyVZQ75tnfhg9HqKGUQBjYNq8+a/NijSf0Xi7p/oMVGtSt6zJ
         tq4Uy8RSMlo8vBZCWxjBOV1dGHX3vvO9R8hZ0jTWDwhM0ttukXpLEUbTkYr4oX9gsQyG
         0Am2UN1RSSHYjQsbu9Bs7NNzkhlj2iCLdCGaHQUc7b5+MplCKh+B5aisROzZY9f5YM0a
         47CQFtWmELH9UR0j8f99ErmeIAI2BD1w5zFJs5JiIIPC7dGUw+cJhS/pGkuNa0FdhkJR
         k2pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217492; x=1797822292;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
        b=bKxGkoqWHveU26Uu0gYFUofgNCRGHCk8JKU3eKhOTEsM9cLCdIE1nBQMRNdS/JNWhS
         z/x8XDe8BhhNRGF8pX3JJh2GVKZu3XftnBsmtPnNFFTz6DM3sq1Hd5E4YHo3yvB+FLUH
         heeMQDJZ5XCBwqSjRTjNW9qFoUdr9Uy4vj7qwJEmO0jhB9DCq2vVPp+U5DOqQ1mCkCga
         rrzsoEEBw1wgm3WOKcJ25EZiA7h4hHx/QVFf4eIA7TrhxcjAZrVvlBhoTwOVwbF26mJR
         ij1ni/uGbdF/Cp6cJ2KLgDbMX9PhD+mkowJIKGGPRYlA0a4s1Pm6s6ogLtbrdAiX0c8b
         G+yA==
X-Forwarded-Encrypted: i=1; AL+hErGJyC+qlCJ+VskvdailNnuwWzWfZKvQDSVScAgRzS+cXkENy+tyMX6ZmP7tefgpBwm/+Hny1Uo=@lists.linux.dev
X-Gm-Message-State: APuU4Z+n8KZfRSAHwHe8PbNSlTdNf9POYadbqAisFTEOjy76sdZLoYX0
	4elKLlxZeyVMPOr9QZpZ5uhZ9oGvcN3x6v8uXpFI4uTZacKKXf4DZKU7yHfe9TofEJpVPdXp1D6
	6wsVwjN8GCuqC7JQdapfB8rGdDQ==
X-Received: from jabgn16.prod.google.com ([2002:a05:6638:2c10:b0:620:1b60:b872])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c84:b0:70b:af3d:2b4d with SMTP id 006d021491bc7-71c5fc15ff8mr5665179eaf.22.1797217491846;
 Sun, 13 Dec 2026 19:04:51 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:42 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-2-souravpanda@google.com>
Subject: [PATCH 1/7] dax/device: validate mmap offset alignment against dev_dax->align
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__check_vma() requires the start and end of a device-dax mapping to be
aligned to dev_dax->align, but it never looks at the file offset.  A
caller that supplies an aligned address, either as a hint that happens
to be honoured or with MAP_FIXED, together with an offset that is only
page aligned gets a mapping.  Its PMD and PUD faults then resolve to a
physical address that is not aligned to the fault size.

Reject offsets that are not a multiple of dev_dax->align at mmap() time.
Also make the PMD and PUD fault handlers refuse to install an entry for
an unaligned physical address, as a backstop in case an aligned offset
still translates to one.

Fixes: dee410792419 ("/dev/dax, core: file operations and dax-mmap")
Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/dax/device.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f4886fbaa4..9c956085d9122 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -14,8 +14,8 @@
 #include "bus.h"
 
 static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
-		       unsigned long start, unsigned long end, struct file *file,
-		       const char *func)
+		       unsigned long start, unsigned long end, pgoff_t pgoff,
+		       struct file *file, const char *func)
 {
 	struct device *dev = &dev_dax->dev;
 	unsigned long mask;
@@ -39,6 +39,12 @@ static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
 				mask);
 		return -EINVAL;
 	}
+	if (pgoff & (mask >> PAGE_SHIFT)) {
+		dev_info_ratelimited(dev,
+				     "%s: %s: fail, unaligned offset (%#lx, %#lx)\n",
+				     current->comm, func, pgoff, mask >> PAGE_SHIFT);
+		return -EINVAL;
+	}
 
 	if (!file_is_dax(file)) {
 		dev_info_ratelimited(dev,
@@ -54,7 +60,7 @@ static int check_vma(struct dev_dax *dev_dax, struct vm_area_struct *vma,
 		     const char *func)
 {
 	return __check_vma(dev_dax, vma->flags, vma->vm_start, vma->vm_end,
-			   vma->vm_file, func);
+			   vma->vm_pgoff, vma->vm_file, func);
 }
 
 static void dax_set_mapping(struct vm_fault *vmf, unsigned long pfn,
@@ -148,7 +154,7 @@ static vm_fault_t __dev_dax_pmd_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pmd_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PMD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -194,7 +200,7 @@ static vm_fault_t __dev_dax_pud_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pud_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PUD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -283,8 +289,8 @@ static int dax_mmap_prepare(struct vm_area_desc *desc)
 	 * fault time.
 	 */
 	id = dax_read_lock();
-	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end, filp,
-			 __func__);
+	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end,
+			 desc->pgoff, filp, __func__);
 	dax_read_unlock(id);
 	if (rc)
 		return rc;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

