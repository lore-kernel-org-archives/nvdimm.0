Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144074;
	b=ENQ/VRKhLLZ91PPJsDxonqXAC7YNwlrGzIwclhYWsXPR1ng58FJIsdhCykDO8kfVhYAr
	 nYLPD58S9TTBGxkdpVC9bxuXdhj6i6RPrq+Z5w351sBLOukayT7h8AV0fwYm276XyoTs/
	 eqsE4hZwh4/e3zDK011ZYy8EtvNE62D4nB/5ZVdeOJWrGwi+gVDoYsYhpbxP3cnPJOb8L
	 DNjUGVAHZS9ctnhCZNyH1X/cNUM3N5FHRysfOc2lsOmSBtTfiH18WymKPyTjyeyOSaZgy
	 LzPFusDMYktcyw95WjIgD/pMz8T9Nj+qAFGa+IuUlKLoQcjDpnzR/jNM66WN2hiHCFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144074;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=5trGEhN13R9u5x1UfsfuIkwe1rgJkT9CfYPY3PPhgHc=;
	b=wQaS5ixFn/o05QBNLcAaLondq/r+Gc86AZED7i8LaoxNJSN0/OpNeGsjCvdUPl5SctuZ
	 1GkqisvcIn+u573CtYRZUGL4tgLlevAouNRyZHC50Wna8PfNmt8+1EjY9KOpCKj8D1jsN
	 ufiAvh4i4DLDxP99MdnOsrBZo+mvLt1MZJcMSAizF9JC18/QZ7V4qtaAzt7AXjVtGMkNi
	 8/0vqu4z2TR4HsjY8nx01idQ3xfYa8aKgpbqCg+coKtb8Wq2GINah+f/mWD+bzW2sRRtZ
	 ZQq4o7aweapaREirTQSFTyrM2+ZUB0ckvpEZRTk/eaqA75u4Wqa0Iwb6Xkp8xCsIUGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="KOpn1/Ru";
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6E5606A320
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 16:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A6E5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=KOpn1/Ru
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261201165431epoutp01a494b29b3a04b6b364f32a5f1bd0d1eb~tL4RSkVYZ1656516565epoutp01Y;
	Tue,  1 Dec 2026 16:54:31 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261201165431epoutp01a494b29b3a04b6b364f32a5f1bd0d1eb~tL4RSkVYZ1656516565epoutp01Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144071;
	bh=5trGEhN13R9u5x1UfsfuIkwe1rgJkT9CfYPY3PPhgHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KOpn1/RuLSNLzE3UZxBTuFh+E/V/SDUyYewWAQJ4PoICIPyvqNFcy0kN/BYJ/UxzN
	 atrj71P1uXn1fcd085R/mk5IT4Bth1Gw14TmIDVX2Q8ZuFtLGCDU6KS2aRNHc4oD/V
	 bjIiWmfWvskFLjLaKBNrCDEV8FcfmFyTaKBS/s98=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261201165430epcas5p3f29df160f8feb1d9812c1f75e3832fab~tL4QYdBKV1151611516epcas5p3K;
	Tue,  1 Dec 2026 16:54:30 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.95]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jf6S60MT3z6B9m5; Tue,  1 Dec
	2026 16:54:30 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261201160212epcas5p44b3487afea44d65e9d7c4a7cf583cf69~tLKl-QJmC0790107901epcas5p4Q;
	Tue,  1 Dec 2026 16:02:12 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160208epsmtip1cc15648e4fbfef163ea688a049f20b6b~tLKh5a6f-1077810778epsmtip1S;
	Tue,  1 Dec 2026 16:02:08 +0000 (GMT)
From: Nitesh Shetty <nj.shetty@samsung.com>
To: Christian Brauner <brauner@kernel.org>, "Darrick J. Wong"
	<djwong@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Jens
	Axboe <axboe@kernel.dk>, Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Dan Williams
	<djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, Jan Kara
	<jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, "Theodore Ts'o"
	<tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li
	<libaokun@linux.alibaba.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh
 Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>,
	Carlos Maiolino <cem@kernel.org>, Pavel Begunkov <asml.silence@gmail.com>
Cc: gost.dev@samsung.com, nitheshshetty@gmail.com, Anuj Gupta
	<anuj20.g@samsung.com>, Nitesh Shetty <nj.shetty@samsung.com>,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org, linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
	nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 04/13] io_uring: add data to dma-buf conversion
 helpers
Date: Tue,  1 Dec 2026 21:29:24 +0530
Message-Id: <20261201155938.3028275-5-nj.shetty@samsung.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201155938.3028275-1-nj.shetty@samsung.com>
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
X-CMS-MailID: 20261201160212epcas5p44b3487afea44d65e9d7c4a7cf583cf69
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160212epcas5p44b3487afea44d65e9d7c4a7cf583cf69
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
	<CGME20261201160212epcas5p44b3487afea44d65e9d7c4a7cf583cf69@epcas5p4.samsung.com>

From: Pavel Begunkov <asml.silence@gmail.com>

struct io_buf_dma is stored as void * in registered buffers and cast in
several places.
Casts from void * aren't type checked, so wrap them in helpers.
No functional changes.

Fixes: 62e4bf5b25d44 ("io_uring/rsrc: add dmabuf backed registered buffers")
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 io_uring/dma-buf.c |  2 +-
 io_uring/dma-buf.h | 14 ++++++++++++--
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/io_uring/dma-buf.c b/io_uring/dma-buf.c
index 61825d59e384..fd9b8769818a 100644
--- a/io_uring/dma-buf.c
+++ b/io_uring/dma-buf.c
@@ -2,7 +2,7 @@
 
 static inline void io_release_dmabuf(void *priv)
 {
-	struct io_buf_dma *bd = priv;
+	struct io_buf_dma *bd = io_priv_to_dmabuf(priv);
 
 	fput(bd->target_file);
 	dma_buf_io_ctx_release(bd->ctx);
diff --git a/io_uring/dma-buf.h b/io_uring/dma-buf.h
index d8d9b4f224d8..051483991090 100644
--- a/io_uring/dma-buf.h
+++ b/io_uring/dma-buf.h
@@ -12,6 +12,16 @@ struct io_buf_dma {
 	struct file			*target_file;
 };
 
+static inline struct io_buf_dma *io_priv_to_dmabuf(void *data)
+{
+	return data;
+}
+
+static inline struct io_buf_dma *io_buf_to_dmabuf(struct io_mapped_ubuf *imu)
+{
+	return io_priv_to_dmabuf(imu->priv);
+}
+
 int __io_register_dmabuf(struct io_ring_ctx *ctx,
 			struct io_uring_regbuf_desc *desc,
 			struct io_mapped_ubuf *imu);
@@ -39,7 +49,7 @@ static inline int io_attach_dmabuf_map(struct io_kiocb *req,
 	if (!IS_ENABLED(CONFIG_DMA_SHARED_BUFFER))
 		return -EOPNOTSUPP;
 
-	bd = req->buf_node->buf->priv;
+	bd = io_buf_to_dmabuf(req->buf_node->buf);
 	map = dma_buf_io_get_map(bd->ctx, nowait);
 	if (unlikely(IS_ERR(map)))
 		return PTR_ERR(map);
@@ -53,7 +63,7 @@ static inline int io_import_dmabuf_map(struct io_kiocb *req,
 				struct io_mapped_ubuf *imu,
 				size_t len, size_t offset)
 {
-	struct io_buf_dma *bd = imu->priv;
+	struct io_buf_dma *bd = io_buf_to_dmabuf(imu);
 
 	if (!IS_ENABLED(CONFIG_DMA_SHARED_BUFFER))
 		return -EOPNOTSUPP;
-- 
2.47.3

