Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144072;
	b=TR84Y2+liwxy6SLA75fjGgZQfNcnWpZDFRn8AjdoFmFgZodPBSMgBNLC9Q6U4Pxl6wA3
	 FWAT6qeX2hYQXoJgW8VsXYPwUBQy3UK3Pj6l7ouJ5YM5WR9amu4KTvls7aILt7yvCEbFy
	 sEME4uMpcdBBDstbKIL2TZDtJxA6E3EmoSsl7MSgJtl0c7TP/EMpPLIYuIF/NUt+jM62T
	 yRkj6pvzTqcEEmUbZIvE2Iqdcy+aKnGAmXXowQ4dHB32uVCP0HonfE3rjEZjmkzZL9Hih
	 /t2eMIJPeS4AU0UNYHOIGcwaB1OIkmO07RVTOFCb6d8lva2y5bAENIZ0bhOQsvClMRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144072;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=AUTURPD2fngHTVplUxFQd+48QDzrFr5cV5ddrwtwv9Y=;
	b=GxDthLk8VT/GMY3E5JICOSvCI1yMIP4LQeBETd6kOLEGj+xrEq2pNS2V1OeT98DrPRaU
	 fFt85RE71VPJXl8VTINTqydmZyAiQ6n2ZP+g5Pxvfqn+jQtuqSFIvt74y37ATOIBOloCj
	 VuLa37mvpMKCwXtDpISGNMLdZAdALf8qenwhWLdmuCwX6CMHzyTjk0rW6UL8Un7WDq26l
	 A7yDZl+z1rWyag8+VSwHu09l80tdAjQjjSEPuJ9eTmTBHfExtY0OblvHCAAqMZgY5AKrS
	 X2NG9S7+Xbr/FnaI0NpRLjr/8eSUpk7LSVtuzy61icNURWN6LHSRNwzllGJ3qxRb+oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=akXSfPOp;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D77C606A320
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 16:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D77C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=akXSfPOp
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261201165422epoutp03568591471fe5f48d158512da975f5be2~tL4JHlj_L2231322313epoutp037;
	Tue,  1 Dec 2026 16:54:22 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261201165422epoutp03568591471fe5f48d158512da975f5be2~tL4JHlj_L2231322313epoutp037
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144063;
	bh=AUTURPD2fngHTVplUxFQd+48QDzrFr5cV5ddrwtwv9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=akXSfPOp7gr0s5/jTbicKbVaE2FWZQ7OyUbFVehyT8pfcF+8kJd3ZiH2WgKy7QPnR
	 I0RSDMwZA64H0fyEpbCXV62VyaUdiz61ia1TwqH0wpJLkxdEWTG/l275AIxMKmePjT
	 FKpFtxEJoKOzAhvZV/3MKmvxWD0RsxQXBQ3Zgjkw=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261201165421epcas5p13cb343b5c0a94dd6cfb18ba9d400ba18~tL4IF9QFw0679406794epcas5p1C;
	Tue,  1 Dec 2026 16:54:21 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.90]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jf6Rw5mL9z3hhT3; Tue,  1 Dec
	2026 16:54:20 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261201160202epcas5p337be2064a1e26de5d3f4696605dd1f23~tLKcq0yxb0473404734epcas5p3w;
	Tue,  1 Dec 2026 16:02:02 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160158epsmtip1bff938c09e8f579e9dbe61c6b4f87ca8~tLKYlOnPM0876608766epsmtip1T;
	Tue,  1 Dec 2026 16:01:58 +0000 (GMT)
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
Cc: gost.dev@samsung.com, nitheshshetty@gmail.com, Nitesh Shetty
	<nj.shetty@samsung.com>, Anuj Gupta <anuj20.g@samsung.com>,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org, linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
	nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 03/13] block: set dma-buf-io tag for block files
Date: Tue,  1 Dec 2026 21:29:23 +0530
Message-Id: <20261201155938.3028275-4-nj.shetty@samsung.com>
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
X-CMS-MailID: 20261201160202epcas5p337be2064a1e26de5d3f4696605dd1f23
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160202epcas5p337be2064a1e26de5d3f4696605dd1f23
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
	<CGME20261201160202epcas5p337be2064a1e26de5d3f4696605dd1f23@epcas5p3.samsung.com>

Use the disk sequence number as the tag of block device files.
It is never reused, so a new disk can't match an old registration.

Based on a patch by Pavel Begunkov:
https://lore.kernel.org/all/7165ab453cc680276b88f47f9ae89bc4967543cd.1793751001.git.asml.silence@gmail.com/

Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 block/bdev.c           |  6 +++++-
 block/fops.c           |  6 ++++++
 include/linux/blkdev.h | 15 +++++++++++++++
 3 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/block/bdev.c b/block/bdev.c
index a949b3d0d97e..d5ea32a6217c 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -75,12 +75,16 @@ int bdev_init_dma_buf_io_ctx(struct block_device *bdev,
 			     struct dma_buf_io_ctx *ctx)
 {
 	struct gendisk *disk = bdev->bd_disk;
+	int ret;
 
 	if (ctx->dmabuf->size > UINT_MAX)
 		return -EINVAL;
 	if (!disk->fops->init_dma_buf_io_ctx)
 		return -EOPNOTSUPP;
-	return disk->fops->init_dma_buf_io_ctx(bdev, ctx);
+	ret = disk->fops->init_dma_buf_io_ctx(bdev, ctx);
+	if (!ret)
+		ctx->importer_tag = bdev_dma_buf_io_tag(bdev);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(bdev_init_dma_buf_io_ctx);
 
diff --git a/block/fops.c b/block/fops.c
index f017bd1e01b2..f723220194a4 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -1009,6 +1009,11 @@ static int blkdev_init_dma_buf_io_ctx(struct file *file,
 	return bdev_init_dma_buf_io_ctx(file_bdev(file), ctx);
 }
 
+static u64 blkdev_dma_buf_io_tag(struct file *file)
+{
+	return bdev_dma_buf_io_tag(file_bdev(file));
+}
+
 const struct file_operations def_blk_fops = {
 	.open		= blkdev_open,
 	.release	= blkdev_release,
@@ -1028,6 +1033,7 @@ const struct file_operations def_blk_fops = {
 	.uring_cmd	= blkdev_uring_cmd,
 	.fop_flags	= FOP_BUFFER_RASYNC | FOP_DONTCACHE,
 	.init_dma_buf_io_ctx = blkdev_init_dma_buf_io_ctx,
+	.dma_buf_io_tag	= blkdev_dma_buf_io_tag,
 };
 
 static __init int blkdev_init(void)
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 8b69a66b67df..a9a3bc618266 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1677,6 +1677,21 @@ struct block_device_operations {
 int bdev_init_dma_buf_io_ctx(struct block_device *bdev,
 			     struct dma_buf_io_ctx *ctx);
 
+/**
+ * bdev_dma_buf_io_tag - get the dma-buf I/O tag of a block device
+ * @bdev: block device to query
+ *
+ * The tag is the disk sequence number, which is never reused.
+ *
+ * Return: the tag, or 0 if the disk doesn't support dma-buf I/O.
+ */
+static inline u64 bdev_dma_buf_io_tag(struct block_device *bdev)
+{
+	if (!bdev->bd_disk->fops->init_dma_buf_io_ctx)
+		return 0;
+	return bdev->bd_disk->diskseq;
+}
+
 #ifdef CONFIG_COMPAT
 extern int blkdev_compat_ptr_ioctl(struct block_device *, blk_mode_t,
 				      unsigned int, unsigned long);
-- 
2.47.3

