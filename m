Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356654;
	b=1tkQKEfpDPCSusd3NFTuCWWXXS/M0TF6xWwF0B+Reoii/0JkSZkhr7iCkEAADAH1Els0
	 h7ddDl5kKgzbaIFww+2mC84xE2gHOOgS7J2cfR8eYY1oGM5RNCMTd7tDn2vgO65GHlVTe
	 GObb8YUV63+fL5T/3JXnfZ6m6zroQep3YPr2Gjw2FASEwqv1ycNfh4UwNsqtoxZAynD9T
	 VcmJFP0wSLnhjyIk+V3wSUVJGyksndcWIjGVkxgfMLTGDrud3AHGjgGu9M6xtOg7erdFg
	 7d4b1VWwQcOBrvlJBrNju6lKTwiS+8tC/kI+W2TryoDGe+AZgQPvJoTykG9lwARIm7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mwN2UTWRYbtjPClCgVBhgzMyKTUQLeiYIMB0+s+ob2U=;
	b=IzcZV0ZH9GMpUceDYTV0GKFZo+le+m5q+/Yj5pvrXuCVpSlGAGPpee7/cUak9gQpymCX
	 CeDw9Zo0Zu/2UWEIbDiNzNkEkUhxPDpOAczTe2/eBh4oFd87fow4fbD3cYAu2OqIkXL2R
	 dbepwPEfxYNzrwG/hE1WpFqKmHaLzn+0UNORdZMxfWXMm6iNLbVSDGT+ShZCIBgbkwGKV
	 BRd4KD8Uwm7F3zmdoTvMsTOUM6mNzzurk97GX6pTJRe4ZMhRXE81IlY9/ruZv4DYMsisO
	 Q3nynu4BGHQbz6bOe+G3jMXK6uWSMV2XFVlBy/ir6qhOCEOdI8ryUzNC5CHZY2zf0MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FjAKkdlw;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEAF606A685
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 17:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFEAF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FjAKkdlw
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55f5dd35dd8so10170661cf.2
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 09:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797356649; x=1797961449; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mwN2UTWRYbtjPClCgVBhgzMyKTUQLeiYIMB0+s+ob2U=;
        b=FjAKkdlw6JD/lQHme4QOVej4qtBOg/1AW5FXzZUad6ekp6axXi1w2cMkun70UMsgcJ
         r653P+D11E2cyz88+DBUP0ABwEzUkVNJJCnMVA1TH5382DexuUUKKAd+JVCNOSRnwEfD
         VAoM1i42yGWV5qEx5bp0IMqwu7IQpCgjZcn9xlWRzwgkOllXnR4F4cQh+SU9aJXpJjzF
         JFcsw9+l7pUgBmnnV+jnzRljVBtzcjvBieZqCaSpTqOmWMzzeH2USTEzMa7Ot7LMN8eP
         wqES8pWEti1xi2btruTbja430j1fPtK2YvTyP7buXqm7ZWNaM7MPJK/EyAFEVIpRVBv7
         XsMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356649; x=1797961449;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwN2UTWRYbtjPClCgVBhgzMyKTUQLeiYIMB0+s+ob2U=;
        b=DjTBDy13Wmiai+yioM50bLAxIZlp08d8U63FlewaZ7RhVRyG/muow5BAo+Q5MDO74c
         rq9qBYMZUxCGwx3MotbX9uTOeNOCZlfCRR0jmSLM5GF2MMhjJJUKHq/8jqlgFGQUNFog
         vuNfhpASFAItlAYj1L65Bp1F3RkiEJo7LccaOq3ibpr8qQLf94eL9mKwKyIPaYyr5zC8
         qcavkoWphFWcpcnQxD9ZSfFGWSZOafSrp1dFOvvYy1LmaO4cXO/dbPcm30JSdWO6tff9
         j9W3OsF+3PBHudYjnByB8rRQtAAQCUsItO2R7xPQb5IoYhoYaZIha7kj5bQhyYq0u99n
         y4UQ==
X-Gm-Message-State: AB4q+uEmsLZP3HbZg44kTEQ/Ljd2qhDymswqMit48CyqLEZFd0bybGEf
	mUzKkD61vepe5dv8K59Rml0p7d+Gsx+S0p/SjEjU5uKsV0JREP0ur3IWjPPutx68xbXddZLpXvz
	tCdeo
X-Gm-Gg: AZFdTZeLMfe42tZFmPWJ9cI3/91a3JL8oUqf9f+zdC1UHRLsibT5YWXmAyfT1lSOEpz
	rFUgXYLDjAUWGEm2pJowip4EJuVILzS0DhjumlJmYXTVhR4FVtMp5O6IG90D2Ths08EE4AdQjud
	rn/i1k6V3r06ZXtxnDI9klhUL3gdIy6QEJCuSAMFE0MaLFVE98WB5lzovxP965/1S2gQ+V6Ti2+
	mjykyVWYFawvBR8QneswRVJuzO5hQKFmmHuyRnWisDeFVtowevu1pt+9zNDKT2AW5FZdglJy0lf
	z6/q68BvGqxXkpKcCZF+gzfvt5f52N9Zl9Ps7l9kDV98bfMU5oar65LI6sQcORn79lUo7COb2qW
	KHbTRfvm5BoqbLA4je0E+E92V5dKG4WcgCESFQoqhbAsJwxpSmS8kISfy/pGyTBz8ALsvfjJTXc
	uk7cE5SGCpznw0B0oBkn+Eo3HJwaoQ+wsZLXYDMvsYs9jdR0GAEbke6YeAwiWg/ozCVuzHEWarR
	1Kw8SvBVMpNG36EX23VkAUGxdVHEgoHB6ueFfqsRiq0MLrqxg6rN5SGChUDfEtJ4eE2RKokdxCQ
	eT9Y1rKWpiygG5VsgMD8F+xiA7PcjwZozh0tm1VhXwHWPCVndou48clXQaaMrna/tojFZLjWdSb
	vbIVcj+OI7nigEFPCZz1VjofM6MQ=
X-Received: by 2002:a05:622a:2b49:b0:55e:b49a:a6b0 with SMTP id d75a77b69052e-5603dcec61emr1758581cf.14.1797356648699;
        Tue, 15 Dec 2026 09:44:08 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56033122d27sm16263081cf.4.2026.12.15.09.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:44:08 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Tue, 15 Dec 2026 12:43:57 -0500
Subject: [ndctl PATCH v2 3/3] libdaxctl: check the zone of onlined memory
 blocks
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
Message-Id: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-3-c7d888523365@gourry.net>
References: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
In-Reply-To: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

daxctl_memory_online_with_zone() returns early whenever it onlined any
blocks, so the zone scan that catches other agents racing to online
blocks only runs when daxctl onlined none.  A block a udev rule onlined
into the wrong zone goes unreported.

Return early only on errors, and fix the comment above the scan, which
says it checks for ZONE_MOVABLE rather than the requested zone.

daxctl_memory_online() and daxctl_memory_online_no_movable() now return
the number of blocks they onlined.  When they onlined none, they used to
return the number of blocks found by the scan.

Fixes: 0542201b5902 ("daxctl: detect races when onlining memory blocks")
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
---
 daxctl/lib/libdaxctl.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/daxctl/lib/libdaxctl.c b/daxctl/lib/libdaxctl.c
index 9b4cc4b..e56772d 100644
--- a/daxctl/lib/libdaxctl.c
+++ b/daxctl/lib/libdaxctl.c
@@ -1780,7 +1780,7 @@ static int daxctl_memory_online_with_zone(struct daxctl_memory *mem,
 	struct daxctl_dev *dev = daxctl_memory_get_dev(mem);
 	const char *devname = daxctl_dev_get_devname(dev);
 	struct daxctl_ctx *ctx = daxctl_dev_get_ctx(dev);
-	int rc;
+	int rc, count;
 
 	switch (zone) {
 	case MEM_ZONE_MOVABLE:
@@ -1793,13 +1793,14 @@ static int daxctl_memory_online_with_zone(struct daxctl_memory *mem,
 		err(ctx, "%s: BUG: invalid zone for onlining\n", devname);
 		rc = -EINVAL;
 	}
-	if (rc)
+	if (rc < 0)
 		return rc;
+	count = rc;
 
 	/*
 	 * Detect any potential races when blocks were being brought online by
 	 * checking the zone in which the memory blocks are at this point. If
-	 * any of the blocks are not in ZONE_MOVABLE, emit a warning.
+	 * any of the blocks are not in the requested zone, fail with -EBUSY.
 	 */
 	mem->zone = 0;
 	rc = daxctl_memory_op(mem, MEM_GET_ZONE);
@@ -1813,7 +1814,7 @@ static int daxctl_memory_online_with_zone(struct daxctl_memory *mem,
 		return -EBUSY;
 	}
 
-	return rc;
+	return count;
 }
 
 DAXCTL_EXPORT int daxctl_memory_online(struct daxctl_memory *mem)

-- 
2.56.1

