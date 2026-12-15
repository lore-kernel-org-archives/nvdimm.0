Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356653;
	b=uaV7imcMvqyHsjk6molit6YWjGg8mIcXlg7D1eldAyWsY841N1JT2cXBN4rhfoKTGdWx
	 +S2ZSNJwBSF566I4+Idpg4+AVULyBVaTzNplI3WiZfj1nkUYW3GaXqOMvBEMqWPm0v0/i
	 /8lmaX2CEypGs1lsz+YK6JDNo8GZixtJz6wtTz/dtxrCi85mfZw8I7bCltTA4VRyVwl2N
	 DBXzxXFQDlxMa3Z8J8PyEeriGcCEl0CqoyXhmUns4QSgoDck9+EWZRfxG5Co+cLG02gG3
	 BpTSSJJkjubB8sLI4d+KXbDBAguanFUuNTHx38gDxe/VLRzBqZNm1XHBAgac+5Tp1tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=VadgTKH/5w2rKSSiNq0L/r8s2jzvb+kBUPBWlqYCA3I=;
	b=uSPNH+OeNU1cdY6PJtIzAREtEU/XDVixUHJkHgGEUKKyC0YAxvGKn0wK2XnGrG0O3+sn
	 TVbbL+soQkECIu+Yxa13gJsZRM4HPEZUXyERXgt4bE81AvJh1zT5OpEiFx8rmKnrb4Ykv
	 pIq7NWHtwlqr7QIEjDffKsKJ/olsFezlr6IAZSG2NJHiC1rzAgrlc5Zynk06QoPM/816E
	 bQlAQyavt/wNJQTp/qdSo8BEuYY/glAZsvj5Yqc9J55QeXU9uFEBrxbR8AacutYla7x4P
	 pMcBIujOCJEuPpwyvAsrEVnRCyX/+Lxs9LJ0mB0zxlFk8LKVUBti7RHZ9+Mauo6l8Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HPHcLEpp;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05C6606A33E
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 17:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05C6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HPHcLEpp
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53644b28706so11041401cf.3
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 09:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797356648; x=1797961448; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VadgTKH/5w2rKSSiNq0L/r8s2jzvb+kBUPBWlqYCA3I=;
        b=HPHcLEppnDJHRzojRuhR4VfwvnQQOpynPua6+5tsBbIUm5ZNUSQTLV5CsrfGBIATvF
         OOytncNtw/2WWkMSM8MTF1V+KRy38Kio6Klrn3FVvIcgrNMrErNd6qB9PzsnYcKn2IjK
         3AVMakqb1b8dq/sN5DDkNg1E6Wb7oBee/1uCiY9nuHqYXFgIytAJbk0dvnw1VsW4gvV8
         f/UUGSrKjJbx7RzJqf/jXccNaukyVuuBNglsqfLrYCaqhBO8KiQ8shmsIArYmH3/zn5V
         mU6kTVzfPInfZSZd4tBADwvsUpGS9CDMNhV2CgZXGfswyUblQpW8Nc5xVZe7PeN9KS9a
         scvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356648; x=1797961448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VadgTKH/5w2rKSSiNq0L/r8s2jzvb+kBUPBWlqYCA3I=;
        b=Ot0jcZZH2d1UHBaevNQripR7U90VvGm3H3zAy7OAFDPhCR5+B76xE4rTYpXyix8tQ+
         nZlCHjWm2NnhwzYqkMTHg2tgBImNKk9qiZfa/wPtO/Pn5aRpkPWwZwZQ9KAQjreay6yF
         JHvD/5WWU8wPggnAcQgp7fon7nt0g4djbBRph6Q5Gp+VovxHR1OZhFA6Msy4xziHbUdC
         3IdfHCtIWsH+k/XFF0ymTrZnfWeNn9JSS//eByLqWzMzoeUqfsXsWgaLez4Q9qyRYR03
         qkA8g5e7Un4S3K7y4r5Qx/q3Om8PZCdQWbSGZBVaG01LDQEq6nM+lfKnwofXxCtRUfkq
         Yekg==
X-Gm-Message-State: AB4q+uHETC2in4QKztQAQ1IKjC96buKEwwBcHJBgPRQ9tn5u4J3+cnqC
	j5CH+Gjokgx2IFpeqncv5/kJWLK87lpoU8BK0n362J57L8bKs1pYiyHaORiuNFyJVnY=
X-Gm-Gg: AZFdTZfWYmm0fvHD2zcXCGPIM1KMyL2bCxuqCf3SW4O/azLbzQPOFtSjDBiKPMDDUrt
	imoNv3ITBKs5MUjRXJyumy8GWkoH0qeYViSKhrEkgAfZduFoTy8VLVbi/E4qzLtvhoSr8xo6b8j
	fpu+imXUPxX9+8BPBdhZv/94B0eDzZI3cbPQB2CIJf2eq/VrE0Ll/x0cvlMgHWV/Zu/AfOyj61e
	mBzn2NLqEbTZOAqk7wt2lj742lFghf/bT2ng8vAS/ELbdmF7sSS0S5lxqvvU9E+eZh8AmlIiDdw
	XNwWQTRicS97Ndgwif9xzJvexotKNt1OohhKHOdEskyOswGVD86HbSMK21cVQYvgqZ6bvE86Fyt
	u5kuwroFfWfproVcbLWd6aIQIR3eCpIF1Tr6xO9crh3J3ApnzwFE7LYPhMjc+JZBcvxkogr8P+/
	/PkEPIKXHLp2NMYfZHwoA0LauaxOk3toCvTf7LzCvNEScKXTpbSVuu0SM3SUYXYbbCQV+prMC1H
	CoKiKi7qANNfRIxzv2o3KgHTyHqSll7mCc4Km5VdTzNbe3yqcG8trXEcouXuNPvlbx9pVUO1N/1
	yC14KTgZUOrzldBh+mxd1KAfr1Zn6/XWPxOk5SP+javvOTgiHHwu9B7RUR8CEI82exkKL/kFngl
	j9bRimQ==
X-Received: by 2002:a05:622a:230c:b0:535:a5f7:d586 with SMTP id d75a77b69052e-5603de1728dmr749631cf.64.1797356647726;
        Tue, 15 Dec 2026 09:44:07 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56033122d27sm16263081cf.4.2026.12.15.09.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:44:07 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Tue, 15 Dec 2026 12:43:55 -0500
Subject: [ndctl PATCH v2 1/3] libdaxctl: count DMA and DMA32 as kernel
 zones in the zone scan
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-1-c7d888523365@gourry.net>
References: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
In-Reply-To: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

The kernel onlines a block that intersects ZONE_DMA or ZONE_DMA32 into
that zone, so --no-movable blocks below 4 GiB reads "DMA32" in
valid_zones.  The zone scan only accepts "Normal" and reports a false
race.  Accept all three kernel zones.

Fixes: f3f0d1f7ed0f ("libdaxctl: add an API to online memory in a non-movable state")
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/lib/libdaxctl.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/daxctl/lib/libdaxctl.c b/daxctl/lib/libdaxctl.c
index 1327a2d..9b4cc4b 100644
--- a/daxctl/lib/libdaxctl.c
+++ b/daxctl/lib/libdaxctl.c
@@ -1555,6 +1555,21 @@ static int offline_one_memblock(struct daxctl_memory *mem, char *memblock)
 	return rc;
 }
 
+static enum memory_zones zone_from_name(const char *name)
+{
+	if (strcmp(name, zone_strings[MEM_ZONE_MOVABLE]) == 0)
+		return MEM_ZONE_MOVABLE;
+	/*
+	 * The kernel onlines a block that intersects ZONE_DMA or ZONE_DMA32
+	 * into that zone instead of ZONE_NORMAL. All three are kernel zones,
+	 * which is what onlining with MEM_ZONE_NORMAL asks for.
+	 */
+	if (strcmp(name, zone_strings[MEM_ZONE_NORMAL]) == 0 ||
+	    strcmp(name, "DMA32") == 0 || strcmp(name, "DMA") == 0)
+		return MEM_ZONE_NORMAL;
+	return MEM_ZONE_UNKNOWN;
+}
+
 static int memblock_find_zone(struct daxctl_memory *mem, char *memblock,
 		int *status)
 {
@@ -1588,12 +1603,7 @@ static int memblock_find_zone(struct daxctl_memory *mem, char *memblock,
 		return rc;
 	}
 
-	if (strcmp(buf, zone_strings[MEM_ZONE_MOVABLE]) == 0)
-		cur_zone = MEM_ZONE_MOVABLE;
-	else if (strcmp(buf, zone_strings[MEM_ZONE_NORMAL]) == 0)
-		cur_zone = MEM_ZONE_NORMAL;
-	else
-		cur_zone = MEM_ZONE_UNKNOWN;
+	cur_zone = zone_from_name(buf);
 
 	if (mem->zone) {
 		if (mem->zone == cur_zone)

-- 
2.56.1

