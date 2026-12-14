Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217496;
	b=ex6+KfpMWwVIs2MrqlnEMP+zfAblWYMxDneI0tAx7CbQ0cCUymd24ta3NuPxAxh44Gsb
	 FVaCarfwlH0trzXxPiD2wX6cGosG7z2dHPaSwnV0KnEWXPOptDY0BKyI1IU5yhV6XGCMK
	 i5Gg7Hyo0kPGZcdKL389tw0QzoOHbJ6bZYua6K4TupL3DSwy7cZoaAEvXQ33oJSG/sS10
	 oJk63AasyVZnukSyD5t+fTiskEApxw//i6FePkPapTuHbjh5zxuKXW2chHKiGtR4TmMQP
	 r3OBb7N79ywgurjpjIg7jSepBFEvEiBzKHfNdINuO5+JIiglTaudVRgQuvli9VI9SAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6YNU7mOS54XaN+vsYtKqh23K6LTisd72iW1ACTWoB+I=;
	b=pkIkVnnrKSMESWBGx4S98U4AmpD6E2b20gW//FfWnoY51m71kvAdTgp8fSOeqNGye9VD
	 LFAH1poljlNE/i4dnAXX0jtTNXrl07zkfsfXMIrcs8guZZ/+OLCTWkDYnYCUshjg09ygs
	 Ebi+jLcWQMeC4whhnfwyvE8fqE5i/g7J5ItKmAhNXlfZDaBBp+D78fBTNfCBATbc8X6lB
	 7EseTm5qPZ4LczsHyRIXJ/xLri9DxDdvbYOQdgOnrWMfJaLFdsH0BZNGN0an7L39E0tfn
	 Al17TrQxOS0Mvch9qLI8Juvyo7bfveTqssOkQh8Wrt2pq7Vso3perAaEiOgZ2kqsWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="jk9/qdsP";
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507B5606A6B8
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 03:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507B5606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jk9/qdsP
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-46a5954cdfcso2485164fac.3
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 19:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217494; x=1797822294; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6YNU7mOS54XaN+vsYtKqh23K6LTisd72iW1ACTWoB+I=;
        b=jk9/qdsPDp4a3p3nUl1QCuMklmb2dlPRUf5UR7pxWdMsG295+L8uyeVEtDc1LS0c/I
         fERCBDZzj4UtzKH8iLkZg8Gqvf9xtpmV+frazp2oF47Ycf2yXXe3dAXQZovJ1X1KDqQe
         TavnOiwgmw3gXtaWbwkNZrzisFMOgQzug7gsN+PyIIZaWzeqzDZaYAwD5pl9pDfxUQqJ
         4TbmlWj1Cpk37lMQFzoF+E11ZdqrzrOSMG0ZjbLgqfoPb75E4CZ1fGcGuQurkTjOo7h4
         czBGuM4CGKjtmXeYtK/wJteWZ4w8go8vqBzGb8DYs+9zsJ/up5N/mlTWvuZwqlrhWJuN
         5H/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217494; x=1797822294;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6YNU7mOS54XaN+vsYtKqh23K6LTisd72iW1ACTWoB+I=;
        b=E5wrsjhzZokj9i6FcEuEfNBmqI6Ehk8F2FATP7FQPYkFW6/u976JPNVmEZDHEkUrDZ
         h5mtG+zCHBE0Jnz6kWoMDqRyeDtPmBn5pFZhOnbBWIkf2REjdcdYgi9N7AJdQv1XMyPY
         JYNO5sUxxT6Zv5qm6WB+n9X1+oXDwk0S4YOjub81VaQVAvn8EnbTHAYCWDgwoW0VEFi2
         8EEOmzl3RZz1CoML7XLZ7+wNE8tn9UFq4gF0N7mXa8uy9fLND6uKzpfv5YXQZvafY0Ug
         taj2PfF4TbjvkHfYIcysUuGlm5Nzx0RAgoX3WadMMY/J6w67PEHWwHkgx2Pfkg0mIOTz
         S26g==
X-Forwarded-Encrypted: i=1; AL+hErF4Bcn8RcgcICCH5q3qxgXu0+uatmK1nmvqe1Lq5qE6EuHmEc1Tl7+9uVetbo/WyUZxL/WjOt0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+dloIXOWdyahxo7B+fc7c8RQujheSWrhDsPAIIbPvztzcjQpx3
	TYp8IQGwW5eTBYegZnAF1BU4RGef1a8FPfKMI68qGVmzJJ6ZC7sg2dDyWvBfL2EySNYrHbuHBJZ
	buZ/ztkI9djO+WlAskJZSTmeVWA==
X-Received: from jafm23-n2.prod.google.com ([2002:a05:6638:8c57:20b0:620:1989:fc1c])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1690:b0:71c:2198:c586 with SMTP id 006d021491bc7-71c5fb50e44mr5530372eaf.27.1797217494063;
 Sun, 13 Dec 2026 19:04:54 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:44 +0000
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
Message-ID: <20261214030448.2826328-4-souravpanda@google.com>
Subject: [PATCH 3/7] virtio_pmem: factor request submission out of virtio_pmem_flush()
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

virtio_pmem_flush() allocates a flush request, queues it, waits for the
host and returns the status.  Everything after the allocation is the
same for any request, so move it to virtio_pmem_submit(), which takes
the request buffer and its length from the caller.

No functional change intended.  A second request type is added in the
next patch.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/nvdimm/nd_virtio.c   | 74 +++++++++++++++++++++++-------------
 drivers/nvdimm/virtio_pmem.h |  2 +-
 2 files changed, 48 insertions(+), 28 deletions(-)

diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
index 3b8be79a20a0f..b99679611f5c8 100644
--- a/drivers/nvdimm/nd_virtio.c
+++ b/drivers/nvdimm/nd_virtio.c
@@ -138,16 +138,22 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
 }
 EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
 
- /* The request submission function */
-static int virtio_pmem_flush(struct nd_region *nd_region)
+/*
+ * Submit one request buffer to the device and wait for the host to complete
+ * it.  Takes ownership of @req_data and drops the caller's kref before
+ * returning.  On a 0 return, @status holds the host wire status.
+ */
+static int virtio_pmem_submit(struct virtio_pmem *vpmem,
+			      struct virtio_pmem_request *req_data,
+			      void *req, size_t req_len, u32 *status)
 {
-	struct virtio_device *vdev = nd_region->provider_data;
-	struct virtio_pmem *vpmem  = vdev->priv;
-	struct virtio_pmem_request *req_data;
+	struct virtio_device *vdev = vpmem->vdev;
 	struct scatterlist *sgs[2], sg, ret;
 	unsigned long flags;
 	int err, err1;
 
+	kref_init(&req_data->kref);
+
 	guard(mutex)(&vpmem->flush_lock);
 
 	/*
@@ -156,23 +162,20 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
 	 */
 	if (vdev->config->get_status(vdev) & VIRTIO_CONFIG_S_NEEDS_RESET) {
 		dev_info(&vdev->dev, "virtio pmem device needs a reset\n");
-		return -EIO;
+		err = -EIO;
+		goto out_put;
 	}
 
-	if (READ_ONCE(vpmem->broken))
-		return -EIO;
-
-	req_data = kmalloc_obj(*req_data, GFP_NOIO);
-	if (!req_data)
-		return -ENOMEM;
+	if (READ_ONCE(vpmem->broken)) {
+		err = -EIO;
+		goto out_put;
+	}
 
-	kref_init(&req_data->kref);
 	WRITE_ONCE(req_data->done, false);
 	init_waitqueue_head(&req_data->host_acked);
 	init_waitqueue_head(&req_data->wq_buf);
 	INIT_LIST_HEAD(&req_data->list);
-	req_data->req.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_FLUSH);
-	sg_init_one(&sg, &req_data->req, sizeof(req_data->req));
+	sg_init_one(&sg, req, req_len);
 	sgs[0] = &sg;
 	sg_init_one(&ret, &req_data->resp.ret, sizeof(req_data->resp));
 	sgs[1] = &ret;
@@ -245,15 +248,39 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
 		wait_event(req_data->host_acked,
 			   virtio_pmem_req_done(req_data) ||
 			   READ_ONCE(vpmem->broken));
-		if (virtio_pmem_req_done(req_data))
-			err = le32_to_cpu(req_data->resp.ret);
-		else
+		if (virtio_pmem_req_done(req_data)) {
+			*status = le32_to_cpu(req_data->resp.ret);
+			err = 0;
+		} else {
 			err = -EIO;
+		}
 	}
 
+out_put:
 	kref_put(&req_data->kref, virtio_pmem_req_release);
 	return err;
-};
+}
+
+/* The flush request submission function */
+static int virtio_pmem_flush(struct nd_region *nd_region)
+{
+	struct virtio_device *vdev = nd_region->provider_data;
+	struct virtio_pmem *vpmem  = vdev->priv;
+	struct virtio_pmem_request *req_data;
+	u32 status;
+	int err;
+
+	req_data = kmalloc_obj(*req_data, GFP_NOIO);
+	if (!req_data)
+		return -ENOMEM;
+
+	req_data->req.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_FLUSH);
+	err = virtio_pmem_submit(vpmem, req_data, &req_data->req,
+				 sizeof(req_data->req), &status);
+	if (err)
+		return err;
+	return status ? -EIO : 0;
+}
 
 static void virtio_pmem_flush_work(struct work_struct *work)
 {
@@ -262,8 +289,6 @@ static void virtio_pmem_flush_work(struct work_struct *work)
 
 	flush = container_of(work, struct virtio_pmem_flush_work, work);
 	err = virtio_pmem_flush(flush->nd_region);
-	if (err > 0)
-		err = -EIO;
 	if (err)
 		flush->bio->bi_status = errno_to_blk_status(err);
 	bio_endio(flush->bio);
@@ -277,7 +302,6 @@ int async_pmem_flush(struct nd_region *nd_region, struct bio *bio)
 	struct virtio_pmem *vpmem = vdev->priv;
 	struct virtio_pmem_flush_work *flush;
 	unsigned long flags;
-	int err;
 
 	if (bio && bio->bi_iter.bi_sector != -1) {
 		flush = kmalloc_obj(*flush, GFP_NOIO);
@@ -299,11 +323,7 @@ int async_pmem_flush(struct nd_region *nd_region, struct bio *bio)
 		return NVDIMM_FLUSH_ASYNC;
 	}
 
-	err = virtio_pmem_flush(nd_region);
-	if (err > 0)
-		return -EIO;
-
-	return err;
+	return virtio_pmem_flush(nd_region);
 };
 EXPORT_SYMBOL_GPL(async_pmem_flush);
 MODULE_DESCRIPTION("Virtio Persistent Memory Driver");
diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.h
index 0b90777d7658b..81082a4a215b3 100644
--- a/drivers/nvdimm/virtio_pmem.h
+++ b/drivers/nvdimm/virtio_pmem.h
@@ -43,7 +43,7 @@ struct virtio_pmem {
 	/* Virtio pmem request queue */
 	struct virtqueue *req_vq;
 
-	/* Serialize flush requests to the device. */
+	/* Serialize requests to the device. */
 	struct mutex flush_lock;
 
 	/* Complete asynchronous FUA flushes outside the submit path. */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

