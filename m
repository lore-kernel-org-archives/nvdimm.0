Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235378;
	b=G+/NsHgMmFANLILsK8ilfjXRWOsErcnKYqT1ybSpbgZYv5ktNCcYYBfhiNbmS4gsdSHk
	 2aXXACW4bOHWoVWf3+TMjTOgRDxWp8+USV0vJ0HPu1DGJ664Y0i0hvNCvTEOI71EpMKku
	 gOchNWIQK0A025zyRl9bwQR393uVhdT2gGEBvb4L1DyUdBkNBLWWZhw7c/M7b8ugUtaye
	 dnMjYGFtRoHTyy1A8ZpC/dLZ6MWQFkblZDHheA3t6ohSUIcAGqjI6+vHu1m5BAkfudbtQ
	 IyARxicI9wv1Lk8q7wDp0W+YvIl6Q3SckRUYBr4Lv/1pGSEJmoqmvy84zNHdrlsaEIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qMeQDqfLN1FyWwIPokMTZC1op8178GaWgJJRh2Vf8Yw=;
	b=zTg0Jz7M+53TWwpi/TRSwhMl///TEbQdUVeUHxwN7aH+MF0oD12wFwjP3I+U1JZTFQQW
	 CnAzlamnLZppeITuosu2ok3fgaGOrzkTkt6iYZ9NEqf/9YD7XO+OOdMlYjb2klDbhP84X
	 pvXAeL8sskzQQY/VQcERxujhM2mB0f3MUjfqHtsXQrF811LxmbiqioCykVVqhuuhZmJYx
	 TaBsiMaLuX1lhpup/6JCdS1F/Ud4/SkGDPS3hg4mcjQTSP1aZoXdhlTSxXQMPn8l3S2+p
	 4oPgKP8++vq4FiaZkHqhq1SPCrbaCP3waWRi8DRzuZP8NeaM82CsnadfDqaqM9iyL1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=JPgdCx6j;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09ED7606A323
	for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 21:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09ED7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=JPgdCx6j
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5606ff21b94so50365901cf.0
        for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 13:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798235377; x=1798840177; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qMeQDqfLN1FyWwIPokMTZC1op8178GaWgJJRh2Vf8Yw=;
        b=JPgdCx6jPD3qCDlMc4IjJwtqNmurLgq81UHpDiLUZIMSQisKgGA0/evx0rg7tYLRJm
         t6MSSTP4CgAEpWXSBJi4ZOmtorcILebCziY0ItoGjBBs1sOjhxXqXTNNypioF98gNTyT
         eMFvlx4QkAWR8wGZ99vXBbCd7YmfmW4c1Lxlpy7MQGO5kSic5rU6GyczD0kocXo0aEQl
         XW4dFdbrArrOVeRKjvQ2Q+zSJ+HuOApALGQ/MQEjOONQeUUHZgj1BAIOoHvKgE5c1kd1
         WruaR++nkMc6bcWkZuBulhnzWUtZ5XR5qi5ykNfpOAaxygFtXawzbFO0ONzwE5Dv9uYg
         uWMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235377; x=1798840177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qMeQDqfLN1FyWwIPokMTZC1op8178GaWgJJRh2Vf8Yw=;
        b=BXFfoeqmdCfA+X4f5+PAHtZJqysokt7qyBP28PdvWK5trMrrJ4mGREHJ44e4HAEcrI
         RIPQV+1LV/vjZLyzlEf+/+LN/uUKVHKKnELTcsL9iIAsRGq2FtDPiCiE0AzZ/6ckTSw6
         CfRknWjutTJp1tw/TLeP2kPbX/5WDSk9lWRIPUnwkYJkLI4nC9uIA0xJmpPbZoMcJ2JD
         Izvl9pWM8qWeiZ76zNvddYaBxnKjBZJ7Ex8+ZgFDSYpEH8cIIgKFBdNrt2y68WcHOAjJ
         JoZmm+/ZCajv/2U0bWJHSEVleY7lnwSMXFxcciMroiLI4yxLsITUaE5uM+DKTt6bmXzA
         AvsQ==
X-Forwarded-Encrypted: i=1; AL+hErG81CoBdkkQF7Ti9LIfDNnmuKlsGMkrm7IhYUGuiaJL0oP9agcbLGfP1jUKyyR8sHqds3sIGPU=@lists.linux.dev
X-Gm-Message-State: AB4q+uESrDFp8UwPc+oidC6uHpVs5x7Wm3DlTGakNqePtllwmGreWC6r
	q0kNd1iayDXE+3wWP0LWe0jJlvnO1vPhe/+Rs1u1B4QaocpJV0q1bBdYLiWd7+2tKSw=
X-Gm-Gg: AZFdTZcfpqyGrD0dgz55BtGGzG4zJxl7DDFxTmmW0pabNy/MBaPrlfXugfFdiS6mueF
	AE3yfihQVu7kPePJYKky9VRezs8Kkr8fgBzaRukqPRkjzDlnEe3eafd08JOQpojJBYMExaFeqy3
	Mu2rhq4wxTryruWo+qO0cLK4N1it6Afzm23P8zvxjT3d5mGzp0v7OdyOLKg0tg06I6BpshQlqE3
	iC50GPekGlfoahwcWk2LlsS4tfuy541giwdV0dnEswAjbLayCA54iabsnxe9mYequGP3+W3M/pq
	lY39AwBS6XlnIf82EcgOjlI3FnsDhVeQ6A2f/wq6OP5uzfEl7gj1k9FlZ27/AiSOyWj8JuyxloZ
	GyWNiQ+svlejXnI9WHrxu+OkcLjNKrBJ5+6HdC94ShIJHZz7tTegJ67YwP8pzvUq9NWe9ycOFf3
	doI/+aQ/qmLueG2mP9fvr7wFv4cF5BDAzCyiCvzHtJ+9nR+bTi4fFPbW6cbWCyc5DEnlVr8/DT9
	ZcyXeCIUYdt81GSAloPQj5xj5gzoTiNb5JrtiIzgs27U5e4tcE9xyZLtCj2bgrkbL4C1noi1foZ
	wf8IQQbcBp1m/CBTOaMekbeF8OaZZClcYdua297iF9wpooXVVOY0Mlt3TWgWxF7TKBojqgGlfFI
	DDUPpHGB/Ao6koE7GoqkbWKKnOfBsUUL7QAc6Ess=
X-Received: by 2002:ac8:5987:0:b0:560:3be7:b4ff with SMTP id d75a77b69052e-5608f4a0c16mr192818211cf.61.1798235376993;
        Fri, 25 Dec 2026 13:49:36 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264d17a024sm92901536d6.34.2026.12.25.13.49.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:49:36 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: apopple@nvidia.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] fsdax: check the mapped length for all dax_iomap_direct_access() callers
Date: Fri, 25 Dec 2026 21:49:05 +0000
Message-ID: <20261225214906.860966-2-amit@modal.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225214906.860966-1-amit@modal.com>
References: <20261225214906.860966-1-amit@modal.com>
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

dax_direct_access() may map fewer pages than asked for, e.g. when a
device-mapper target ends the range early. dax_iomap_direct_access()
checks the length only for callers that also ask for a pfn, so the
dax_iomap_copy_around(), dax_unshare_iter(), and
dax_range_compare_iter() methods may use memory outside the device's
returned range. Additionally, dax_iomap_iter() passes
dax_iomap_copy_around() the remaining length of the write instead of the
length the device mapped.

Thus, unshare, dedupe, and copy-on-write writes which cross these
boundaries can read/write to out-of-range data and corrupt it.

Check the length in dax_iomap_direct_access() for every caller, and
limit the length that dax_iomap_iter() passes to dax_iomap_copy_around()
to the mapped range, so that these out-of-range operations fail with an
error instead.

Also, if dax_iomap_copy_around() fails in a CoW fault,
dax_fault_iter() has already inserted the new entry, and a PMD fault
still reports the range as written. This results in XFS remapping file
ranges to unfilled blocks.

Copy before inserting the entry, and fall back to PTEs if a PMD copy
fails. Unmap the range before the copy, as dax_insert_entry() did, so
that stores through other mappings are not lost.

Fixes: e28cd3e50f30 ("fsdax: output address in dax_iomap_pfn() and rename it")
Fixes: ff17b8df224b ("fsdax: introduce dax_iomap_cow_copy()")
Cc: stable@vger.kernel.org
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Amit Prasad <amit@modal.com>
---
 fs/dax.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..cd8c2969d9db 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1281,11 +1281,13 @@ static int dax_iomap_direct_access(const struct iomap *iomap, loff_t pos,
 		rc = length;
 		goto out;
 	}
-	if (!pfnp)
-		goto out_check_addr;
 	rc = -EINVAL;
 	if (PFN_PHYS(length) < size)
 		goto out;
+	if (!pfnp) {
+		rc = 0;
+		goto out_check_addr;
+	}
 	if (*pfnp & (PHYS_PFN(size)-1))
 		goto out;
 
@@ -1688,18 +1690,19 @@ static int dax_iomap_iter(struct iomap_iter *iomi, struct iov_iter *iter)
 			break;
 		}
 
+		map_len = PFN_PHYS(map_len);
+		map_len -= offset;
+		if (map_len > end - pos)
+			map_len = end - pos;
+
 		if (cow) {
-			ret = dax_iomap_copy_around(pos, length, PAGE_SIZE,
+			ret = dax_iomap_copy_around(pos, map_len, PAGE_SIZE,
 						    srcmap, kaddr);
 			if (ret)
 				break;
 		}
 
-		map_len = PFN_PHYS(map_len);
 		kaddr += offset;
-		map_len -= offset;
-		if (map_len > end - pos)
-			map_len = end - pos;
 
 		if (recovery)
 			xfer = dax_recovery_write(dax_dev, pgoff, kaddr,
@@ -1868,14 +1871,17 @@ static vm_fault_t dax_fault_iter(struct vm_fault *vmf,
 	if (err)
 		return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);
 
-	*entry = dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
-
 	if (write && iomap->flags & IOMAP_F_SHARED) {
+		/* Stop stores to the source through other mappings. */
+		unmap_mapping_pages(vmf->vma->vm_file->f_mapping, xas->xa_index,
+				    size >> PAGE_SHIFT, false);
 		err = dax_iomap_copy_around(pos, size, size, srcmap, kaddr);
 		if (err)
-			return dax_fault_return(err);
+			return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);
 	}
 
+	*entry = dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
+
 	folio = dax_to_folio(*entry);
 	if (dax_fault_is_synchronous(iter, vmf->vma))
 		return dax_fault_synchronous_pfnp(pfnp, pfn);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

