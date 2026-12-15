Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356652;
	b=224A5JPaqngNisb+Wb+PzpsoLQEgbDwPuwJwhTiHKwQfCKAEwgl6M+yM5j98Y1b8Cm7v
	 45R1kq4KAxICt7s2S8T6qBe4/8bsKxJYCdhjzvdV+ZSdgJnZBBkS3+FL/1HDq/z3mAN/K
	 ZFfR0hUs/a/QoJoBEoXF2JzOj7oteN/Zkip0sRbIIbdEUl7kVvlBVYr1RIQPWAqb4TOLc
	 0pDHO25LdFBqLKW7s3U/vgw5wKo61PVkB1BEQopO/JGS/ox0rRUbu4su7ePoZCNFJSDGl
	 BVgu5edphnTrdwQH+4RdmFNGFCbcer2SdLh6jB1gLV9H8QvDmK9FhVMGFbcx42LxxHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=J/gU7Z0ZztW4wlE3aAwjOqHTiQa3OfT3hYVe+qxzRxU=;
	b=B1noMP9ZnZR2f8En6Dh2liGBoYv3brJG6ImX0ZzeP2nMOgBRGKCed+X5arEbk3u7P/Wg
	 JqBExlN5aRqBXW0K2ACPam8twyssbL59Ew4lgS+ZQ7SP2+dAgkXIWJySai6qlYjxyAlP/
	 fbnTcI+FudeyraSFuBdOhByDtMSePzdrWT8N5U2tOfuE7HtJyl3Lo3suU3CpxXbkBM1st
	 ucKZdCrX9A6XNtLhpgyUwhRMpSeBYfcMzZytKmA9yxNeX7meBOYJuYaHiCnsO3wbVfkBW
	 TXA2lViWqZXZ0k4rXRl/KUa1nS3pFzU0lf4VIINYuk9A67unXf51T+mhxQUfmN4CNzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=u1R5xX7S;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C73606A33B
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 17:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C73606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=u1R5xX7S
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55e31e33b00so9773521cf.1
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 09:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797356647; x=1797961447; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J/gU7Z0ZztW4wlE3aAwjOqHTiQa3OfT3hYVe+qxzRxU=;
        b=u1R5xX7SeVMULcFlD5alHYwaahBnetKYaRtNvqg24rHzUvy8k4uorhmq7O8qc1ebXe
         ccxxy+aHzZqISuedOQ+6YdUNjk4Fotpkvtq6WZk1aAD4gSc29wG6v+6wdURtR5vf9/WR
         8grYUMeTsYyBNbl9A/9bcNSIR99ouPUWk38zabGQ6ppIOzn6cKdTBVtb+iE/kska8N0K
         3mI/LojGk8MvJARVuheigN6tc4ZLqvIApfvjcg663s5r9Xruvj2Awl+cNiQlR8dT0TYJ
         KkAEf4k90P15ID8syjTXfEDrJYC0CpbV1cGD1IMqddsPjAKNxV3ZyKpCiJbc8Dksh4K8
         Hk+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356647; x=1797961447;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J/gU7Z0ZztW4wlE3aAwjOqHTiQa3OfT3hYVe+qxzRxU=;
        b=a8xpuJaX5JyiO7pKCBwlqELBmJhPyJl9VvVRABqfsieA+Pb1VakdolXNiPd0ix/Epa
         B9q3s8o70UY6f6H2gtJhJLyu4sCT/Amav2VMMsUnGwWS7NSHT3jVHpx687mb/9nKdJnT
         rs2SoL33rMWyh3DIkijBMRnYVcVVvrSwbZsvLPKgU6fLJvQCAh2d1LLSH/MdIvNo/RFB
         AWPZv94TSNgSuFz5q3qjNhStNLWUz749vcZnifgB5poxJ4CAPNO/X9K5FMsaI/V+VI2L
         b6M+lfS/yvzb3dYb21RrUiJGj8uep406n3ZGyW62TMg790MU2b5BPl9YTYdZJTC/tkIF
         62dA==
X-Gm-Message-State: AB4q+uGH2B7IJlOh93hpNrskw5bLb1Gp+DC3aF/ukwjmZB/cn7aA9e9F
	jbQJ/N2Pp8j/TogmB81pxtYPp124a1aRjFyKgKvg9DOYAaj9Go6W/QehNQz6ch/lGBs=
X-Gm-Gg: AZFdTZcHlI1NdcFJ95WmQcz17MRAD8y5r6wPMpKxtcMtB60UHyGfdXosQSTGjpbjrwY
	Tz6t8q8x4LXk/LeVxnjYTl8ykQ5TaMY7hNAUMTmoaWDxMTI4ocZBqLr24TAITR0Xblr8Xlr12Fm
	R5f/zFqKEV2I7s5Hr6t4KCRiNQ+kxqT6gdBbuAOmjv9EmKnlH5nWFE3LAYZrREuSYkLP3kV02eL
	M+BIKimkezsmP00cyRQMxIiTm4Fc9XNSSavZF/iAZI97q52M3lvKTJTVDMyxDAN3ff+8MlQ1eq9
	q07ZrgN+VRULxoXqsaP7EJMQLpEGTLFFDL6YpTPN+wJ574LSPxdimTXnt4V3lqNQxwZ2Lw5AmTi
	pqwUJ81i/SMLfzBMFt8JvrPLXMPtPhHRSx5him0u0Hmn6EZRYqOb1GkdOjtwbUzjral8Tm6jXd7
	Ob6yLxM69SshIbazm5RKsDKigSv1GpduvWFPNHbsIlkIT0nkGGVGZx1nZHULd/49sU+HY6CZxGi
	OIcHgfc5lSR39h2mQ94mNeBsDxVbumDdh4GIFa80NUuwD1a++7tqmdeB9wAfUcwFEVoYl4/NZdU
	pR740HqgAhg8IqNsQCikOVj21coO9gqcvEA91LRpalwDwo6uJwHiq4gHRokGs7Li2lejBHc7OXM
	W3x6tFQ==
X-Received: by 2002:a05:622a:1a86:b0:533:1038:ad50 with SMTP id d75a77b69052e-5603dd2bc65mr1746231cf.45.1797356647228;
        Tue, 15 Dec 2026 09:44:07 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56033122d27sm16263081cf.4.2026.12.15.09.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:44:06 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: [ndctl PATCH v2 0/3] libdaxctl: check the zone of onlined memory
 blocks
Date: Tue, 15 Dec 2026 12:43:54 -0500
Message-Id: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWOsW7DIBRFfwW9Oc8yD2qwp1ZdOmbIVnWw4Tkmt
 aHCJEoa5d8rp8NdzhnOvcPKOfAKnbhD5ktYQ4rQCdoJcFMfj4zBQyeAamokyRecw+D7qyszuon
 dN5aJ8TdFxjRiinOI7HHhJWHrjbat14NyDewE/GQew/WZ+oToXZk3un87vH/A179fz8OJXdl6m
 xtzWrBMmfvnBWlaRUTaKmkrpVprtamk0qS1VGqboUbXtXk9pnPOtypygcfjD6FeOaHjAAAA
X-Change-ID: 20261215-libdaxctl-check-the-zone-of-onlined-memo-9d7489d4b3c6
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

The zone scan after onlining is skipped whenever daxctl onlines a block
itself, so blocks another agent onlined into the wrong zone go
unreported (patch 3).  Patches 1 and 2 fix two --no-movable issues that
would turn into false -EBUSY failures once the scan runs: blocks in
ZONE_DMA32, and "online" letting the kernel choose ZONE_MOVABLE.

Changes in v2:
- Count DMA and DMA32 as kernel zones (Alison)
- Use "online_kernel" for --no-movable (Alison)
- Patch 3: shorten the changelog and note the return value change
  (daxctl_memory_online() now returns the number of blocks it onlined);
  fix the stale "not in ZONE_MOVABLE" comment above the zone scan.
  No other code change, Reviewed-by kept

---
Gregory Price (Meta) (3):
      libdaxctl: count DMA and DMA32 as kernel zones in the zone scan
      libdaxctl: online with "online_kernel" for --no-movable
      libdaxctl: check the zone of onlined memory blocks

 daxctl/lib/libdaxctl-private.h |  2 +-
 daxctl/lib/libdaxctl.c         | 31 +++++++++++++++++++++----------
 2 files changed, 22 insertions(+), 11 deletions(-)
---
base-commit: 1a23dd595ab1398b227b9fa359a51a6a8f927984
change-id: 20261215-libdaxctl-check-the-zone-of-onlined-memo-9d7489d4b3c6

Best regards,
--  
Gregory Price (Meta) <gourry@gourry.net>

