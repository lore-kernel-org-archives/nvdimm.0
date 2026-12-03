Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264558;
	b=IhggF1eExolJvYex3D2LqwinbJkyJcStu81AcFQ0EIbXfwXxtITX+oynC4te6UrC1hs9
	 R/RDvyxK3i31FrcI4bkfTra+p5IxsBovgmapanPkt9R8f8cwph5hLswpbQHOy3JJOGwG/
	 6E+KN9N6EU+I874B8mEapAIe2wit048+48YUSs7d+a4QOD8QaZUelgK8tL9ERPsqz3hY9
	 sf/J/V6b1Ff8UhQb8tD1qQ9nnacSprmzgaK7eNU18CvkrHO1HMRGT6rKz+NZFHDcKuZMO
	 W61TBAT0W+eIK5kn46y6s/9TKD2V+MJE2Z0oWVeAT+FU9fG+sMtzuFIknUW1Z5p+esQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zlxLGmmgfjnBrB8qiBuHH19JevLlYNfXOuRGomVc6M8=;
	b=beOX7fUuRJ9KrSOBo57PJibH5XSH/951Pmgm3O8hiByYRjsb6T1qsIvUco9BVQ5TXpEB
	 xHEgH+SGlGkEfNlKYNr+fanmhkicR6QC+nusbZ6MOmPHYjZsljp57kFA0Xggacpv4Ex4W
	 Yy/EufCZULY7lLdlX+3PX6csPxEPM5LRYqVS9UFeGfaMxxAbcFfUKg3ygus0vFZeik3kb
	 Fqam3ft3fU/6zeHnYu1OW3MIppxF0nrAcbQXy2FJLiBO4BFXBs1sszaKCAmMkxmyu8dXA
	 8mRm8RDmKHVkdhHfHRZk1HFCTuFELq2wE6N2bxLfKXjsyclDPM2CoZ6QE2x4tRuVAPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=MkrfQ1D0;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4747C606A330
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 02:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4747C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=MkrfQ1D0
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9213e130a16so81199606d6.1
        for <nvdimm@lists.linux.dev>; Wed, 02 Dec 2026 18:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796264557; x=1796869357; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zlxLGmmgfjnBrB8qiBuHH19JevLlYNfXOuRGomVc6M8=;
        b=MkrfQ1D0r8X0yCQxQrEB5FI9RINibYL9jHIpZuU/MASb5ZhsqQCNOvZX/RxIpwk2hj
         CvBmPpO+5Orrcfh2+ahA4b3nXPxZg+0esD2RjgHntDJDt5w8M3WmG7dPj+CXSX87WB9c
         nqz/5B0/ati1coLCRr8pLl0qqDjX9gXK6WLRr72j8ez4a0AiOSzVnw3acMEtVGjZB0Pc
         jDZ8R9NqG16x410UTYPw/okYK11ljdEoGnLYUd+DxVyKSdBJEaLoRLUTgl1NDYq8V9RB
         sqg8rP5zeRjH7kqZXxX5IQucQMgwJQVND4rPmKsI1AcZ0k/Xv5nwFxTMTY6SA5iXsAcq
         z+wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264557; x=1796869357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zlxLGmmgfjnBrB8qiBuHH19JevLlYNfXOuRGomVc6M8=;
        b=LrAVlw1c+SyF3wD/Olarom/7qivn+Ajv2IYiGqEB3BqE3AEOo1K4vAqIAt00HyWqbR
         aK1yePpKHEsKqWVzJ5OhQeVcmCz6rS4DV4PtDTHiLLvJwof8+Ayl2LpIKEduCB8xv6Qr
         JR8OrluGsYu+3X53/8E3/1CV2vOcsRjJJ8TYG62UufJT2z6C9gBDOHP0Z5seATCV0fRJ
         D7jBZYmaifpdwaOjf3NhGPmmi8sbeLfLSDhD7Ull7I3SyWAwjev/BXSSQVI8En4+PECh
         mI1Da5UkBKsxKdOP5QxiPiduzLb4L5mVhzbgMejRra2L/RdO37QTMF96YbYz0gLUrHV6
         eRVA==
X-Forwarded-Encrypted: i=1; AL+hErGGSFUiMg9a0BS9XfilIo2A+VtriuiFNoJchgWC0Val09YsuGm2fPBfcjj45jdYoJyn0bdfRJU=@lists.linux.dev
X-Gm-Message-State: APuU4Z8Km5Z/eflJzoxg50H2M/Dep1b7EI/OQxVPer+N+kMhDyZkECRz
	DVIkKs9vJUvSYko/LkrpYJq6nJvKunm8kCwtA2ZlMLGQ/Uody9XwAbYyGGmEMwgfIpY=
X-Gm-Gg: AZFdTZflD78Z3/q8i6kdN5FiRHgGFe5qUlbAXbShHSmdfq5fRiHk76/S3aOsHo0QT2q
	bKxOe+sun4YiTsBQ2JDRzr4IPFJASZ7DXLkeGd8vA8RlVXqtsgjcteQnUcOj3mDYPgByuvZKwEY
	+HA20fGc4eTacHQx71ucp7uGGft4bPEceCXp/vuWB1gWBefEjzv9+b3hVGIhFPzg/s1MBPdJ3ZC
	OdoteLcd/SQb6+I48ZG4vdfnMNJwIpLc1hUwQPEkLGpGcwuGRBtCGABVDklhByGNpnkcVK1Axii
	ZihH91PkfmHI8uc07wXDRdVkrOyUMEeIcgPs93Smr0aItaAnHjMoCDUjm/1serm85tZa9/KLiiW
	qiJSeMg5/A1jm+pFUjNnfDfbk/uv+R6pEQNK2QlK9lIqs+JecZt5WHiwS2BN79XwY8dPiAR3okM
	mIzQq5uVoercf1/ZtnEUjLCcR9yPVpC+nXAeDdRK+H+zRnigBZU1nkh5yi7FBdU3KSNxNo2TdIH
	hdCh9L/LeYbrBVKfJSBbwm8yWC2oCreEVA0veadG69v6WxJCb/fjsN3+UuudMOrdZeD/b/Pjua5
	FqgSoUjP8/bvXq0RLUkNc+ymxb9iU2pkCBQzIbZx2kH9tvsDgfKpT6ltM/6buKv79YumXSAppBQ
	ZdBhlVVFyivXycb4xRQ==
X-Received: by 2002:a05:6214:3f93:b0:921:7e67:bab8 with SMTP id 6a1803df08f44-9217e67dd01mr492182846d6.37.1796264557121;
        Wed, 02 Dec 2026 18:22:37 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fd18b2asm211195766d6.21.2026.12.02.18.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:22:36 -0800 (PST)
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
Subject: [PATCH v2 2/2] fsdax: iterate over short dax_direct_access() ranges
Date: Thu,  3 Dec 2026 02:21:39 +0000
Message-ID: <20261203022139.1022927-3-amit@modal.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203022139.1022927-1-amit@modal.com>
References: <20261203022139.1022927-1-amit@modal.com>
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
index 0bb029e6a1eb..6da37f952e6a 100644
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
 
@@ -2194,7 +2244,7 @@ static int dax_range_compare_iter(struct iomap_iter *it_src,
 	const struct iomap *dmap = &it_dest->iomap;
 	loff_t pos1 = it_src->pos, pos2 = it_dest->pos;
 	void *saddr, *daddr;
-	size_t size1, size2;
+	long n;
 	int id, ret;
 
 	len = min(len, min(smap->length, dmap->length));
@@ -2210,18 +2260,17 @@ static int dax_range_compare_iter(struct iomap_iter *it_src,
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

