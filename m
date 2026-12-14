Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217495;
	b=xEXXpcdDkcyNMIRYyM0vSce5g2CulDgkL0KBcDynVFVbdmz/FSU3/lVoTRQj8Qp5fBa1
	 kBPZvN0AFfBr0cZjP3PmgS+LsjkRcqBqSsla2ttE6s73D5Sl9PcfJ7LexnJUUK2HteBUy
	 ZSg7/MmaWNufYWwiaR8I2NJODN+hNGvgmDEx0UT74IAWbqKBXW6ErQYtiuhUSBQ0myoKF
	 u3StGw9dht23yfuLyFO5Hx6p9xT03yXUoq/D/5NpBOeWEQtn2XDfdT7DOh/zwGwEWseCe
	 mRllrhJdGxX5sJq0bTiPnNgE9wo/lMTooAyKBi4C72wP9LMKe0UdcuD/tQcmK72y/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
	b=BkFbz7Ceh9Ixo7Nq0JjXYnlcGtobmvw65TyKgFkDKGOAnmN/W9WsTvDRfFti3CKTpWd9
	 tpgmZ+bL7GsOPbD33shZ4x26FxW7cgKvlSwLL/QVWOpdP3w23Et1JasPBucUqWDtLlDXg
	 0rxT8+LFJQNiJEvOZ2fkCnoWZaDvpmfeX33PZDmAKHq78Xtu62BU00x7JfQYtuBMVJQ76
	 SZImHX3894lfaKmVhfmSdAKze5KHnFXb92N4mdHiHk1VmEQ+17Vbiikp8Sl4KSi/ce+eU
	 9pOQJgp13DGYmH/qYmM7MBpspBxkychWr2c39OCIGFt10jesmq4FZ9Lk6F7ejukSKRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g3DoFHZC;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362E9606A680
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 03:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362E9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g3DoFHZC
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-7044b48537dso2575384eaf.2
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 19:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217493; x=1797822293; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
        b=g3DoFHZCWntBVykLRrGfMHy7zN5AhbU0q9eh+gKklC0AQ9v4f0tYQYR/ylbyRhu9c2
         SneeXGOkECdUaxTtpVsjpnxbIIk+rmnXt4NuvWmJAppv9fgTt7vnVhSuAosJq3C32Q4W
         4uL4P/rBKTuXkiHwm8P66JnbbahhMoPDRnlDN2yCg9SPd5grVjrVpRYNVApW98BAnHFd
         m9OxnwyU82adCXlXIA7E7oKDh/iDIX+31HLpOhEbY4g44C99l4ohXzo8JiKuPMKUUgJ2
         us740KSz+2U7TMS8Y39Fn9yYaLnR5ZbNueBDBjqmAUcjqlmPR4B49Y3GtbxV+CNv7uS8
         0gCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217493; x=1797822293;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
        b=iNLFArsMOtiFpjy0/BVeqgGLcPVMt1nIQMG30xa4ZI5FpKZQNl9jFTTl4SrIZknrIv
         MDs0aBGZ09BPDB1H53QhjF2XVZUfQ6/objfOI6CXyYnKeWcVzYL5aqHjiX9gv4GhKiQn
         gVEty2G+00iAzvGpVQP8hj0R1KlaXUjNqY2LzyqsgD/9oGI8BDc46xB1FRGLujV3/+Wd
         7wHGCz8KxWQkkbinebs602V//xFSP4t9AxO6lKowtZYC0mlJehnLOI7v8MCLs7mlNplw
         YPlll8rD1IKofdYjtRXUOLYLw3P2qmSK/TI/b3WoVk4Eqts7Ec/CjL3b6DGVW3G6gDGi
         9DjA==
X-Forwarded-Encrypted: i=1; AL+hErFUl/xGM1wwpPgT8Uw7fX29fqZUDd5ScMzsWkIQFxOiL9QvhCQRlF4Q1NoksUYYhlWqfmiblLY=@lists.linux.dev
X-Gm-Message-State: APuU4Z9PqC2xFTc0YBACRsyfU18iVz8zCCXZYGz+k7Tip0kEn2lp2vaW
	EIsk+bBJtvCMHYNkIuS20+mt+MOHYSueAHhl//6McSsja3b4h9H/jVa4apkq596VbOvL2SwzVPa
	CfBq1MYst2w4dyI4ORCrfivbpVQ==
X-Received: from iosq1.prod.google.com ([2002:a5d:87c1:0:b0:9ea:8efb:92f7])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c91:b0:71b:800d:8201 with SMTP id 006d021491bc7-71c5fc500damr4871975eaf.77.1797217492931;
 Sun, 13 Dec 2026 19:04:52 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:43 +0000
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
Message-ID: <20261214030448.2826328-3-souravpanda@google.com>
Subject: [PATCH 2/7] libnvdimm: add a discard operation to nd_region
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

A pmem region has a flush callback that its provider fills in.  Add a
discard callback next to it, for providers that can give the backing of
part of the region back, together with the alignment that the provider
requires of a discarded range.

Callers use nvdimm_discard().  It returns -EOPNOTSUPP for a region
without the callback, and checks that every range lies inside the region
and is aligned to the granularity before it calls the provider.  A
discarded range reads back as zeroes.

virtio-pmem implements the callback in a later patch, and device-dax
calls nvdimm_discard() after that.  pmem.c could use the same hook for
REQ_OP_DISCARD.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/nvdimm/nd.h          |  3 +++
 drivers/nvdimm/region_devs.c | 45 ++++++++++++++++++++++++++++++++++++
 include/linux/libnvdimm.h    | 19 +++++++++++++++
 3 files changed, 67 insertions(+)

diff --git a/drivers/nvdimm/nd.h b/drivers/nvdimm/nd.h
index ed69dea5b75fd..8547b27f3f8d4 100644
--- a/drivers/nvdimm/nd.h
+++ b/drivers/nvdimm/nd.h
@@ -421,6 +421,9 @@ struct nd_region {
 	struct nd_interleave_set *nd_set;
 	struct nd_lane *lane;
 	int (*flush)(struct nd_region *nd_region, struct bio *bio);
+	int (*discard)(struct nd_region *nd_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 	struct nd_mapping mapping[] __counted_by(ndr_mappings);
 };
 
diff --git a/drivers/nvdimm/region_devs.c b/drivers/nvdimm/region_devs.c
index 09842ca681107..f248f1f61010a 100644
--- a/drivers/nvdimm/region_devs.c
+++ b/drivers/nvdimm/region_devs.c
@@ -1045,6 +1045,11 @@ static struct nd_region *nd_region_create(struct nvdimm_bus *nvdimm_bus,
 		nd_region->flush = ndr_desc->flush;
 	else
 		nd_region->flush = NULL;
+	if (ndr_desc->discard &&
+	    nvdimm_discard_granularity_valid(ndr_desc->discard_granularity)) {
+		nd_region->discard = ndr_desc->discard;
+		nd_region->discard_granularity = ndr_desc->discard_granularity;
+	}
 
 	device_initialize(dev);
 	lockdep_set_class(&dev->mutex, &nvdimm_region_key);
@@ -1173,6 +1178,46 @@ int nvdimm_has_flush(struct nd_region *nd_region)
 }
 EXPORT_SYMBOL_GPL(nvdimm_has_flush);
 
+/**
+ * nvdimm_discard - return the backing store of physical ranges to the provider
+ * @nd_region: pmem region
+ * @ranges: physical address ranges (inclusive end), each inside the region
+ * @nr: number of ranges, 1..ND_DISCARD_MAX_RANGES
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the provider cannot discard,
+ * -EPERM if the region is read-only, -EINVAL for a range that is outside
+ * the region or not aligned to nd_region->discard_granularity, or the
+ * provider's error.
+ */
+int nvdimm_discard(struct nd_region *nd_region, const struct range *ranges,
+		   unsigned int nr)
+{
+	struct range region = {
+		.start = nd_region->ndr_start,
+		.end = nd_region->ndr_start + nd_region->ndr_size - 1,
+	};
+	u64 gran = nd_region->discard_granularity;
+	unsigned int i;
+
+	if (!nd_region->discard)
+		return -EOPNOTSUPP;
+	if (nd_region->ro)
+		return -EPERM;
+	if (!nr || nr > ND_DISCARD_MAX_RANGES || !nd_region->ndr_size)
+		return -EINVAL;
+	for (i = 0; i < nr; i++) {
+		const struct range *r = &ranges[i];
+
+		if (r->start > r->end || !range_contains(&region, r) ||
+		    !IS_ALIGNED(r->start - region.start, gran) ||
+		    !IS_ALIGNED(range_len(r), gran))
+			return -EINVAL;
+	}
+
+	return nd_region->discard(nd_region, ranges, nr);
+}
+EXPORT_SYMBOL_GPL(nvdimm_discard);
+
 int nvdimm_has_cache(struct nd_region *nd_region)
 {
 	return is_nd_pmem(&nd_region->dev) &&
diff --git a/include/linux/libnvdimm.h b/include/linux/libnvdimm.h
index d929d83abf3be..9b54349d164b6 100644
--- a/include/linux/libnvdimm.h
+++ b/include/linux/libnvdimm.h
@@ -124,6 +124,7 @@ struct nd_mapping_desc {
 };
 
 struct bio;
+struct range;
 struct resource;
 struct nd_region;
 
@@ -149,6 +150,15 @@ struct nd_region_desc {
 	int memregion;
 	struct device_node *of_node;
 	int (*flush)(struct nd_region *nd_region, struct bio *bio);
+	/*
+	 * Optional: return the backing store of @nr physical ranges to the
+	 * provider (e.g. a virtio-pmem host punches holes in the backing
+	 * file).  Subsequent reads of the ranges return zeroes.
+	 * @discard_granularity must be a power-of-2 byte alignment >= PAGE_SIZE.
+	 */
+	int (*discard)(struct nd_region *nd_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 };
 
 struct device;
@@ -310,6 +320,15 @@ u64 nd_fletcher64(void *addr, size_t len, bool le);
 int nvdimm_flush(struct nd_region *nd_region, struct bio *bio);
 int generic_nvdimm_flush(struct nd_region *nd_region);
 int nvdimm_has_flush(struct nd_region *nd_region);
+/* Maximum number of ranges accepted by one nvdimm_discard() call */
+#define ND_DISCARD_MAX_RANGES 64
+static inline bool nvdimm_discard_granularity_valid(u64 gran)
+{
+	return gran >= PAGE_SIZE && gran <= S64_MAX && !(gran & (gran - 1));
+}
+
+int nvdimm_discard(struct nd_region *nd_region, const struct range *ranges,
+		   unsigned int nr);
 int nvdimm_has_cache(struct nd_region *nd_region);
 int nvdimm_in_overwrite(struct nvdimm *nvdimm);
 bool is_nvdimm_sync(struct nd_region *nd_region);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

