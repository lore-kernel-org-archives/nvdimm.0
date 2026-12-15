Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356650;
	b=loDBbaYWu4gILA05Y4lMfepwwgNI7hTTPBTXY13WRLz50Z0QaarPtcznXICWcPh13liN
	 xsa8tasTRzutUn4Hy2H7tz2STbFha+trfp8JI9qslv/NrJ3CDFtaE05aFlKfQhk03jKhX
	 KS5LwIRUdBeBGfabcyupGERgKd+n9HOz7feFCIKAXiveZQGUXrbq1dxMYIHjCtPMEIbF8
	 IGVQSOD1W3M9ccSbekpLNaRCAJ1GbdHOyjQ/5amHvO+mK6Gx0COCFW2upfV7tVlIWee8W
	 KoHpFvrsqTJMwQl/VdM/ikiHSUc56O+gQ0GkPA4Snj6gdsQOiFbnJhfnh2yS//k4l/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=X5b3dGLvSd/6uzx0KhfXS6QTIRDveqMEuKEzfJfn9W0=;
	b=UpV3qoALc/NxsgjHItGf7u0tS9DajCYld8Shdd8nCipeehgKV8zA1bB/B4kIZcQjhEjS
	 yQLZ/ux23k5icj+rDYyuCEK5BObUCgnoAopfX1dOceoCXYEvZNvKSPDbxYP6+msi7jCDy
	 g6+ny55A+65LpW0cbtD4fgmm5Az1RE5EysO3YMBzWKGMkbJLdt2vjDA7mX3/zRl+QraH+
	 bct2KWBf5XvphaZDIGJFpyOWyTau/dDMhfvsdsZiUwZ3exV1Wnjsq1m9Ztu2WecyXjgfw
	 NraTWcVSLJqCYbDxxdK5sNKbwja5J5aFirkP2EI7LvFEznWXNJ55KFIfWOUd6RqJ3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Fy43sWNm;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319B7606A683
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 17:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319B7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Fy43sWNm
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55e31e33b00so9773741cf.1
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 09:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797356648; x=1797961448; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5b3dGLvSd/6uzx0KhfXS6QTIRDveqMEuKEzfJfn9W0=;
        b=Fy43sWNmb0cScjHCdn0ORprhkQfR32XkdP2Xkf24irCJ79EERy4IKBVvcMVXI4+qpF
         Iej2xx+O7CfN2P5LiJcYX3We7hwrwzb3BxD/KjV3W7eGSgr5Rn1OiNFXN7AmCmFRX1fX
         3XHzBb9FOV42qvP8jLdGy6SaZyOfeGLjnYUT0VHFCh3POMJAQaUgzNXD5b38E3X+Gkxo
         cvBn1zThNR05kvSba2hT8tuMFlwcyV1SIaSvL1yxpJenoXoLlwa5DP1lEzS3fRvqPgQZ
         glzkQPIcg30bUh+XRYFY8sHIt8/8UtNKtrdSvCNAxgay7/XVO5wBpZWnvUJcQCOzq5Jp
         TEUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356648; x=1797961448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5b3dGLvSd/6uzx0KhfXS6QTIRDveqMEuKEzfJfn9W0=;
        b=j7p0RNeams1IeGYZr9DzPRsFTyDJPiMYF16BFxwPOYDvy+XpMF7E3SR48XJqlEwZ6o
         4zTNDvFO10Bvr3u32AdXYTpFwAD7JYGQeVpYQRkKbFyHWwiCqfPw9PUqCfnzHgo9adkE
         RRuLiZDVB+9i6ByDfAQCNceiBGYOegRhADAElIVQThzf/vuH+VuL0InnsZFukRzywLDb
         wP6N0+59whZIfQPqjCwaE2CWN1RF3/0IbO6x3UsQ2Rz52VdcVcn5JNpXEVc4AE3Wwc98
         kG1cvcS0KfB/PRdu/fFxvaM3hiYaI5HAFbvvZQJEw4S6RTCd3t6TQtYe6M9/Vgy6aOef
         GUAA==
X-Gm-Message-State: AB4q+uFQWwAgPJ1Zz2U1OHks9mg4RJYiS0GRSQQ+fl2diPsEMUET9SWM
	7ZItImMVrBT6a5bk26Q/2RLLQxYPDxspg7HGoM98S9mdDTdikaftLlSAF2NnKCPFA+U=
X-Gm-Gg: AZFdTZduNkMpZKFWhTBA4xv9wVlK+iwhN1oh80E/ByolcODFx4MExB+Cpht8EZN3AoA
	gOBTolpqrIPZtHGZEKlcOnt5EvGaG6DZvfXcPB07b6Q04cfSvRM7Y/0vDeE6YZF5K4q0oeU9Zpj
	m0Hj5/LP0V4N66zsrWWfxbN/DhsgRdltw7oRy4LakNm7f0HkkI40sUzUVM57A6bp4BWwxVQYyLv
	E1s1R/UFvWvaoXfQiaIuduOfbjNExU9j8FSo9HR83zyhrVqOsx2YNOTcVDrtHgpuPgRXQ+9rI/H
	UuV+O7FbE16u0U6ogDWo3x9qXAsE1YabFUpDA8RfO6RIOga8pPpxfSkjSowC4Prb0g2zEfY/xH7
	6ZdQCHITNo2Zn2UojvOx99CpDYH9F6f9zeRt8dImEL6dv3EOhg+wFUNrZccOa58sbIUl5gb9zAj
	UsbAi2dwAtyplWkc//4TPWm/NyaU5bbNY/Wa65UTJUKl85A+VF6UZ1VtdVm9EGrn2oZS9vH8Qxy
	yAs7GJo0ulptxRLIFUTaWtbA1iov1AC63mzygycQADojjfBigSTVkGk5QOt3fz6iyqQGE3B5T7G
	j4QElomWQA5Nf6HE9DnBERGHLRfiHs8kIFemYqN7v/RWxKvS0uJnx0mcg9njY0xtp2kYrI8HCJb
	SBDqU4VWVjK2LsDVlodUYaKP2+DMA
X-Received: by 2002:a05:622a:250d:b0:535:a5fb:6446 with SMTP id d75a77b69052e-5603dd5af75mr1283311cf.64.1797356648203;
        Tue, 15 Dec 2026 09:44:08 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56033122d27sm16263081cf.4.2026.12.15.09.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:44:07 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Tue, 15 Dec 2026 12:43:56 -0500
Subject: [ndctl PATCH v2 2/3] libdaxctl: online with "online_kernel" for
 --no-movable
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
Message-Id: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-2-c7d888523365@gourry.net>
References: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
In-Reply-To: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Writing "online" lets the kernel pick the zone, which can be
ZONE_MOVABLE, e.g. with memory_hotplug.online_policy=auto-movable.
Write "online_kernel" so --no-movable always gets a kernel zone.

Fixes: f3f0d1f7ed0f ("libdaxctl: add an API to online memory in a non-movable state")
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/lib/libdaxctl-private.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/daxctl/lib/libdaxctl-private.h b/daxctl/lib/libdaxctl-private.h
index b902e3d..5827476 100644
--- a/daxctl/lib/libdaxctl-private.h
+++ b/daxctl/lib/libdaxctl-private.h
@@ -54,7 +54,7 @@ static const char *zone_strings[] = {
 };
 
 static const char *state_strings[] = {
-	[MEM_ZONE_NORMAL] = "online",
+	[MEM_ZONE_NORMAL] = "online_kernel",
 	[MEM_ZONE_MOVABLE] = "online_movable",
 };
 

-- 
2.56.1

