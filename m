Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235379;
	b=4CyLuL0d+bplcuuPTPpdO5TBy/qaTuF/pR3mFTfGhMfJApAMNqMGbTEgZnNy1fSU3Iwp
	 U95JVw0URjMRr9Dx4OBe5yTONM4GeFGaGzts7xfvwTIHse08Z7UCaim0dTRvEfgYDsIWV
	 OPeWzdZaCqTI7K5INLip4/hVFh1jyR0+8URVzJ187/Lho2jmV+Ob/qrYXZydUbVsqCEdL
	 jD93Hivsg1wjYJwOMTuC9MT162STaUsm0BOb2aaUHA2M90Pf7Nw9rm2+O4BH3HvWA9NTH
	 0xC2yrZr+gV2MD9CStKTHvvNkOLNRjFl2s0HAub5yYbL2bcC9NWPYiQUJ3MjQqPZdmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ADXCB8bJMj7OprhpcTtyhMpP6fdydVlQNlDUu8J9/7w=;
	b=HJ7UxiHG2mMXUBysS0Cew+YqUEiPmXNCyBK0MF3KhxzncAArOlqOcNByWASIobWqL6l1
	 YVjaomxeVdm37OcfMHPul90PEnPb9vOxQ4CNeoZQd6N2cL86cBhAa7R//02PX2YjoQAxh
	 /PDrSr07nmjVqLMZ+3wxsZ65KhuIPx5W/yo9cjkWzv2ea3VNQ40Fr/U/F/CwGQG6fFVSE
	 le22IwFsHvSxQrhvWlnBwcFheVKHW4kGBtzIQSXhtsm4q+sUib9bdmvGSNYcbQNBEyxwr
	 EQab1pt8isQFtMfD8hfLD9pWSyV8QYKb46LeAwwmQDkZvwPQH/9kyPz8HsUpxVFDwHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=Hg9iyIDC;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF42606A327
	for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 21:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF42606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=Hg9iyIDC
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5603d476bc8so41563711cf.1
        for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 13:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798235378; x=1798840178; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ADXCB8bJMj7OprhpcTtyhMpP6fdydVlQNlDUu8J9/7w=;
        b=Hg9iyIDC/FOtGwlxs/aHs3n7c49VnCgfbIAmkxGkPieeZkBCrCcJszUtOBokG9iO3e
         /DhDA/jDKIhJBa/qIr20xiz+m8jnNuYUHn6frx0+Q2Q3VAsDlHq2PF5cty4VBUXYko1c
         VKVwdxUfiknWe08hxx2an1Y7jVtkeOJH24loN78hDQcMWSob9wCjQx/3cIvK9YvsQrzT
         MZjRUDnTnifavu8cADhAe7FhayrC6nl3fxOsqD0Ctp5/Zv8y0MgsAgDhPSpRmsulqUnf
         q6Mr42x4yNbMHrA976ZYoUAEjtLRyYfhtgoyF38TBtqHWfdyreYsEGmDtqfzWxRd3ACk
         +IIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235378; x=1798840178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ADXCB8bJMj7OprhpcTtyhMpP6fdydVlQNlDUu8J9/7w=;
        b=FJ7p2gZ7te5oD2XPQ+YtpiCWjM/CJKl1HgI+Jvkd5Gdfi9b7+dxkG1y0M5QF8+mDGT
         MhnTOjjpGQfAN0TWq5zGGdFVhAugYqX3S2pyBxZ9BWUAj76k8UzO7e78m8tZ+Oq27ZIX
         C8ssN+QDFi0hKyNCuohjpQPsmujpfH6wDjuxP/dbBtKuA2uLntQ+T/hYT7Jkrpca9emM
         21Syosbzt0gL4wWpZMzkh3C1357UOkMHcrGQJml00PZaQd3twsidYvHeHboLqKuRarms
         MHBr5gp77IUk419KjgEp2IHjaEwS0P8f6ozfM9HLAWf+516NEwgqvJcjaAQWi7tulEoS
         3MCQ==
X-Forwarded-Encrypted: i=1; AL+hErGjWB7OmofLdwoMuPb9MhuiNEz4W0YGBJgdmVf1RoJkJfNHhdSUMP0EkUaeNFwkpmjvTtxcTKM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGQZcIBCK8jpDBVwkVCAx5xdpf26vIMKxzNzjj/CgYyfp5V92pT
	uy9K98Bc7cpZ+9do7LirDtl3Yk+cuLQGdbcKokFN0wZ3eVnd7p6+o1DqmNjZRVb5Ln8=
X-Gm-Gg: AZFdTZcQOg2sCFAfcAq10oUnzEZ+PQDuylciYbjon49YKlixgeZco5BVCrOWmjbVTEI
	zTmQsBD/TNFYPMP/RHkiY5F8tM4CjGHu3bltpyHwv/7w8gq4UvsvbepIVVwx/tBWw8oZbDjRJdW
	UrZ82dtPtMqRGKsoWwyV2ifyBj5ePeIypG88TBfEL+x2nOQOsNiXhlMaYjoE/q/OI1KI50ioYd/
	7qR0IsAmn6F1nmI1FI5TslynTFJpMbjwm0FP5/q+yN5CUHdP6RWyzltODLVvVhmhiGTJaAuoy2L
	0zJm8Qp55JS6iVGZLPNEAJ7t+SzBmIgPMD8YL69wPjvWNLTGfaBdSR9Fa5ltTdmvuP2l8BCkUZI
	kiyC04bvpA+FSYWJUVR0vxgN6GOKLM4WVHLnHK+D45GGiyIsdV7Snj5zAjsYxQses7pr/tVAO2N
	SEGXwux6Oy9sRXq3Vy+GLLl+JFkvJiVen32Akvw4OHVvs5ABBu5IAwZZAmZLVfYzuh4MAFiV8OO
	1BT6Fa4POPULQcOg4tuMbMMfx3E57OVCWHceasWZgwNfEAyUPswvpM0FATc1yLppyxX5uklmcAO
	gw7l5jpo0LzjhY6Bz+wVlwgjjUUvCn066YPd7McO+GSVrTyXK0sqEaUij6gGXef3sN/SOP5rzJq
	IfG3akULbSOJrEpIiprDRTe6PXkUfxrJU4ywRFL4=
X-Received: by 2002:a05:6214:590f:b0:923:c864:7dce with SMTP id 6a1803df08f44-9249fc6840cmr231649526d6.17.1798235377750;
        Fri, 25 Dec 2026 13:49:37 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264d17a024sm92901536d6.34.2026.12.25.13.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:49:37 -0800 (PST)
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
	Amit Prasad <amit@modal.com>
Subject: [PATCH v3 2/2] fsdax: iterate over short dax_direct_access() ranges
Date: Fri, 25 Dec 2026 21:49:06 +0000
Message-ID: <20261225214906.860966-3-amit@modal.com>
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

After the previous patch, unshare, copy-on-write writes and dedupe fail
with an error when their range crosses a point where the device ends a
mapped range. Handle such ranges iteratively in pieces instead.

Add dax_iomap_kaddr(), which maps a byte range of an iomap and returns
the number of bytes mapped. Use it in a new helper,
dax_iomap_copy_from(), which copies the copy-on-write source for
dax_iomap_copy_around() one mapped range at a time. In each step,
unshare and compare now handle only as many bytes as both the source and
the destination map; the iomap iterator continues with the rest.

Acked-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Amit Prasad <amit@modal.com>
---
 fs/dax.c | 101 +++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 75 insertions(+), 26 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index cd8c2969d9db..aaa7caa581d7 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1303,6 +1303,57 @@ static int dax_iomap_direct_access(const struct iomap *iomap, loff_t pos,
 	return rc;
 }
 
+/*
+ * Map @size bytes at @pos of @iomap at *@kaddr, under dax_read_lock().  Return
+ * how many of those bytes are mapped, which may be fewer than @size.
+ */
+static long dax_iomap_kaddr(const struct iomap *iomap, loff_t pos, size_t size,
+		void **kaddr)
+{
+	size_t off = offset_in_page(pos);
+	long nr = dax_direct_access(iomap->dax_dev, dax_iomap_pgoff(iomap, pos),
+			PHYS_PFN(ALIGN(off + size, PAGE_SIZE)), DAX_ACCESS,
+			kaddr, NULL);
+
+	if (nr < 0)
+		return nr;
+	*kaddr += off;
+	return min_t(size_t, PFN_PHYS(nr) - off, size);
+}
+
+/*
+ * Copy @len bytes at @pos of @srcmap to @dst.
+ *
+ * One dax_direct_access() call can map fewer bytes than asked for, because
+ * the device may end the range early.  So copy in as many steps as it takes to
+ * cover @len.
+ */
+static int dax_iomap_copy_from(const struct iomap *srcmap, loff_t pos,
+		void *dst, size_t len)
+{
+	int id = dax_read_lock();
+	int ret = 0;
+
+	while (len) {
+		void *saddr;
+		long n = dax_iomap_kaddr(srcmap, pos, len, &saddr);
+
+		if (n < 0) {
+			ret = dax_mem2blk_err(n);
+			break;
+		}
+		if (copy_mc_to_kernel(dst, saddr, n)) {
+			ret = -EIO;
+			break;
+		}
+		pos += n;
+		dst += n;
+		len -= n;
+	}
+	dax_read_unlock(id);
+	return ret;
+}
+
 /**
  * dax_iomap_copy_around - Prepare for an unaligned write to a shared/cow page
  * by copying the data before and after the range to be written.
@@ -1332,20 +1383,13 @@ static int dax_iomap_copy_around(loff_t pos, uint64_t length, size_t align_size,
 	/* zero the edges if srcmap is a HOLE or IOMAP_UNWRITTEN */
 	bool zero_edge = srcmap->flags & IOMAP_F_SHARED ||
 			 srcmap->type == IOMAP_UNWRITTEN;
-	void *saddr = NULL;
 	int ret = 0;
 
-	if (!zero_edge) {
-		ret = dax_iomap_direct_access(srcmap, pos, size, &saddr, NULL);
-		if (ret)
-			return dax_mem2blk_err(ret);
-	}
-
 	if (copy_all) {
 		if (zero_edge)
 			memset(daddr, 0, size);
 		else
-			ret = copy_mc_to_kernel(daddr, saddr, length);
+			ret = dax_iomap_copy_from(srcmap, pos, daddr, length);
 		goto out;
 	}
 
@@ -1354,9 +1398,10 @@ static int dax_iomap_copy_around(loff_t pos, uint64_t length, size_t align_size,
 		if (zero_edge)
 			memset(daddr, 0, head_off);
 		else {
-			ret = copy_mc_to_kernel(daddr, saddr, head_off);
+			ret = dax_iomap_copy_from(srcmap, pos - head_off, daddr,
+						  head_off);
 			if (ret)
-				return -EIO;
+				return ret;
 		}
 	}
 
@@ -1368,16 +1413,16 @@ static int dax_iomap_copy_around(loff_t pos, uint64_t length, size_t align_size,
 		if (zero_edge)
 			memset(daddr + tail_off, 0, tail_len);
 		else {
-			ret = copy_mc_to_kernel(daddr + tail_off,
-						saddr + tail_off, tail_len);
+			ret = dax_iomap_copy_from(srcmap, end, daddr + tail_off,
+						  tail_len);
 			if (ret)
-				return -EIO;
+				return ret;
 		}
 	}
 out:
 	if (zero_edge)
 		dax_flush(srcmap->dax_dev, daddr, size);
-	return ret ? -EIO : 0;
+	return ret;
 }
 
 /*
@@ -1443,6 +1488,7 @@ static int dax_unshare_iter(struct iomap_iter *iter)
 	u32 mod;
 	int id = 0;
 	s64 ret;
+	u64 len;
 	void *daddr = NULL, *saddr = NULL;
 
 	if (!iomap_want_unshare_iter(iter))
@@ -1468,21 +1514,25 @@ static int dax_unshare_iter(struct iomap_iter *iter)
 				      (copy_pos + copy_len - 1) >> PAGE_SHIFT);
 
 	id = dax_read_lock();
-	ret = dax_iomap_direct_access(iomap, copy_pos, copy_len, &daddr, NULL);
+	ret = dax_iomap_kaddr(iomap, copy_pos, copy_len, &daddr);
 	if (ret < 0)
 		goto out_unlock;
 
-	ret = dax_iomap_direct_access(srcmap, copy_pos, copy_len, &saddr, NULL);
+	/* Copy what both devices map; the iterator maps the rest. */
+	ret = dax_iomap_kaddr(srcmap, copy_pos, ret, &saddr);
 	if (ret < 0)
 		goto out_unlock;
 
-	if (copy_mc_to_kernel(daddr, saddr, copy_len) != 0)
+	len = ret;
+	if (copy_mc_to_kernel(daddr, saddr, len) != 0)
 		ret = -EIO;
 
 out_unlock:
 	dax_read_unlock(id);
 	if (ret < 0)
 		return dax_mem2blk_err(ret);
+	if (len < copy_len)
+		return iomap_iter_advance(iter, copy_pos + len - iter->pos);
 	return iomap_iter_advance_full(iter);
 }
 
@@ -2197,7 +2247,7 @@ static int dax_range_compare_iter(struct iomap_iter *it_src,
 	const struct iomap *dmap = &it_dest->iomap;
 	loff_t pos1 = it_src->pos, pos2 = it_dest->pos;
 	void *saddr, *daddr;
-	size_t size1, size2;
+	long n;
 	int id, ret;
 
 	len = min(len, min(smap->length, dmap->length));
@@ -2213,18 +2263,17 @@ static int dax_range_compare_iter(struct iomap_iter *it_src,
 	}
 
 	id = dax_read_lock();
-	size1 = ALIGN(len + offset_in_page(pos1), PAGE_SIZE);
-	ret = dax_iomap_direct_access(smap, pos1, size1, &saddr, NULL);
-	if (ret < 0)
+	n = dax_iomap_kaddr(smap, pos1, len, &saddr);
+	if (n < 0)
 		goto out_unlock;
 
-	size2 = ALIGN(len + offset_in_page(pos2), PAGE_SIZE);
-	ret = dax_iomap_direct_access(dmap, pos2, size2, &daddr, NULL);
-	if (ret < 0)
+	/* Compare what both devices map; the iterators map the rest. */
+	n = dax_iomap_kaddr(dmap, pos2, n, &daddr);
+	if (n < 0)
 		goto out_unlock;
 
-	*same = !memcmp(saddr + offset_in_page(pos1),
-			daddr + offset_in_page(pos2), len);
+	len = n;
+	*same = !memcmp(saddr, daddr, len);
 	if (!*same)
 		len = 0;
 	dax_read_unlock(id);
-- 
2.54.0

