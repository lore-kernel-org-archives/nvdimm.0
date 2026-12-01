Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147040;
	b=iicBwfOGz7/eFdDYk197IHq/WhGOGCTne1tZd02w2SFgIiCT4vJGu9fRlysngMFuhRqT
	 03nnXiDZ470m4v3xtH+GXJARUpoufljAtgNbvVoUewBzNAGAn/G5jZsFjVFdRlxM8gs0f
	 6N2vzDHxEs5epuadgEa0hgsfrJoCMzxOOkxGwxoDbiKvyPZpY3aIOfR2yd02ry0uhIjBb
	 HYRWcfVNpP4qOMeE/079wKpkMLVNUWQisEfzuz1o2zjpexXsYb+XgDUfEoQ0fQDan0DJ/
	 yfJXrFczEmWKszMW0Pn2lKrBFjVHmcYAc3UBwLgir2AV4kLualJbN7rhC+rr5iFmDdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uaa2NMQ2eDzs9xulL0hf7B9YwznHuo7jD6SC8e63kKc=;
	b=Vdz1/ki+XYt9OQwHfyujs6cDAhFhtnkinIHFh55Os+vFbyhghwkgaU7oMjxSQaqu7w+f
	 xcul72vGHl3P2VcL5fzCtYny4rCfXOthEC8PCL4sUYtOARQ3mCP3JACGorG929I2ru29E
	 P1IRdlleQ0EIGMs23DkV/PVb64tz8rzdOyPuDS8lL589UH6cIIfkTyleXVxDbEwLA87o2
	 orOcGUWgCASY4vkBLBSsIlekPBvJtv0N/+p5ec5OObUsZNyk0J7QzanOYY9ueMPwsHYNv
	 w2Lrl6uCOoGhaliBr+CQdakcXlwgYcWH2YH826IgU80GpytFt0BhNcXwHWmqPCgb8ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=iBT8C1L4;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3D2606A334
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 17:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3D2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=iBT8C1L4
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94961b68685so971370885a.3
        for <nvdimm@lists.linux.dev>; Tue, 01 Dec 2026 09:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796147039; x=1796751839; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uaa2NMQ2eDzs9xulL0hf7B9YwznHuo7jD6SC8e63kKc=;
        b=iBT8C1L4o9zJKRJTPDwENef05ML7O4JNcXiv4Rh4MfF0rjI81Jeu8YWW+Mke74Nhha
         OGJ/2izx1h3oeMtXzmMKT+sp1FFJk3poQhR7v1KuGvEsKW5V2/Xgx1pOUeYnGIhCcINZ
         +p1cL8ZiAz8HwAH0LDDkR09wNhVdQke0s9g217G8L/eOAhkHB0UUkY63Rem9bpfC/3Rt
         58oOQDtVdpeCf4gijdiJ66fi8FDx/S3xWpr/+Eyl3Tsq2MmbcFZovBDnjv4H6pNAqF8I
         2G0KYFrCj6fbD2ECVI+1dYXAOcTNlN+Rg5FHfgh4Rct6ZkDZmQtwVSrb/GVKW+jIMGJI
         Ufyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147039; x=1796751839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uaa2NMQ2eDzs9xulL0hf7B9YwznHuo7jD6SC8e63kKc=;
        b=d6rw9qExtmBvJjcKjtFJRHYfQR0ETqzljhUrixYArVq3jJSqtf+s9w8R23uzCRcjf/
         e+4S0yDMlidQGChc9w7RupqWXBLLhSOHmeUE+BZ/iz4DLh2rPkUQkdMAeKj/1r12qBUR
         TgVq9HSPAPRPbtQv8EcsZP+PxZi8IN49zV7ZHfsCaq9x1Fo2TsQMP8ylFYb/3BgNFXRk
         rNFy/poQ/NakFAyU72sVSqHT+9Hujy+CfXq+wjmm0mqbXwzK9XhP9k3ovoUa5R5KuTY6
         r512o0ellTM+LrS6VzZy4P7MBhS5UP1BD9674R/07Ok0wAt49HBiD1BpAc6jHqYKQzX5
         1m1w==
X-Forwarded-Encrypted: i=1; AL+hErG8z5cqb/YS/rpzjeqN0JiIWJm9pDjT46qsAH3GKngcPwWZmua/zACZutkQehz+VdtsUt/TA4g=@lists.linux.dev
X-Gm-Message-State: APuU4Z+SSBB15uRopJ995DXGfA7S6TE3WnXN+xqFKEdA/JRte3X7X6Qr
	fyTf2A/8mQV3o2H/V89MhC0mmBFSSD0DwpD998XtIae3nd+YrJx9NaDbnZqKFgwveYY=
X-Gm-Gg: AZFdTZeWU8dryGLGC/RGpOk0XJFsV/1e99cA7voLMxSd2GcIFrPXKtdYVVrHEH4gcI2
	riandSt4m97VLtrr4IGH07C3pTcFK7m2rkrUTP9w48+449Y9xfJn1572E3CLSK7iOP8OzCm16FF
	lh0NtNA3Xmyvn/aT8BEE3X2ZqPQwd0YLC2LvodTBZnOTp4xXa5IpcziYi5oAAt3FI7WMdAs/JOk
	39BHkJe9QWdhJRu9wFG17SwOj5GgZBfy4VIiHyoKGX6tDoazRk6M9aIwHelu6llhqfEI1107W6x
	AYjSqH3aypJNa35N1L3F1kofaVYM8cY8pa1H34UcRuv89jI4C2V5tyXcrWnTVy+5M6hubCMQjwx
	dX9xHmKcxtGMSKMhRCCfvgR4YW9lETDkmQSKmheYYB9h0P6TTS6l4aKvWEUZ0vKgjIQZUJ0LJOJ
	Hv539VXf12SQT3nB5S1ugY/Thl74W/q719WDuOavcdu444v9ZDqRvWm5rixAYnxptakFglfIUm/
	oWDRruz+S7+bXwsDjuaQfexp2ySuFv30hSRP7NPIrhJfSpbfS+WkJ3E4Bzbzg/fuc+A8tGD1xqr
	ESQVMxKrMf4+gzQw/Ei70fM9XfgYCPm9j2/Ml74CpfGf6WncZZsPcNogx6iqMgoqXEsInByNNV6
	5YopDL5yPGTbML/CnEQ==
X-Received: by 2002:a05:620a:371d:b0:93f:3e39:efa1 with SMTP id af79cd13be357-949ba9c6d0fmr7332731385a.23.1796147039085;
        Tue, 01 Dec 2026 09:43:59 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a017cfb46sm1840863585a.28.2026.12.01.09.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:43:58 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: djbw@kernel.org,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>
Subject: [PATCH 2/2] fsdax: iterate over short dax_direct_access() ranges
Date: Tue,  1 Dec 2026 17:43:24 +0000
Message-ID: <20261201174324.5991-3-amit@modal.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201174324.5991-1-amit@modal.com>
References: <20261201174324.5991-1-amit@modal.com>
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

Authored with the use of an AI coding assistant (Claude Opus 5.5).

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

