Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181411;
	b=hTWbuxAzdcSkqUi7N8opSH8faIJvCN3wbwpL5fFueA4rU3PdnpNWsSyGimKnaFQQlGZJ
	 fBmMiN9vDci9Hocq+TveNFNx8jV68iL62PJS2Ljxmu/M3OicavzX1rj+0oVH2Y60hyv4I
	 nNcrvOGOXtR3aVY43eyo1jBbXz6w1ei5N0dY/MNOBkA2SjxEUS9h4SepxU+Gx8Z6h8Bao
	 j/3Vxmo3VLg8ocbiac4isO+GY56fAzgj641oZ6mL+LIdy0qBywrOZg/i602mu7MgvYZ1v
	 d19U/upnhhqIeSMsr3M6ZbWiGIzVFyIHTdcm/lntLfz6zSgFvEQJ04K8LAYI489WzAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
	b=eNgL55lUvGuEg1T+YBT4J8OKYzQnZmE+kPhyxRtepbjyWD4rztEIY9llYivOG+7t9wzc
	 7aoGMUbHh2hyLaK/437cOnu5vethDr+AK2mvnjdkLE+H1Mg8kXNRF29LbpIIOzGysua/E
	 BLI2t5RX7B6iu5/yIMowu84KiXwg2CByqPD6RE/KsSU/wS3b8qoR39ujV7iyB/NzIkZfc
	 mVeOZfNeYWpkpVOtn4Tm3j8G+wyYsy1sYQfU9zGjiRsVw1gNeXnMM9c6HANCrzhVMkf5i
	 wxI09nIg7/snoA5i6rLqmo4j6f4U00meEq4HPYfDHEvmrNypyuU0CecR8aG4SQuYLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKy6hzPR;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E445606A32A
	for <nvdimm@lists.linux.dev>; Wed,  2 Dec 2026 03:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E445606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKy6hzPR
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso153532345e9.1
        for <nvdimm@lists.linux.dev>; Tue, 01 Dec 2026 19:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181410; x=1796786210; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
        b=kKy6hzPR/XHR08R8RkSQedxH1ZYrpeKvl2UhZpWbbINC/LscBwgLMmfxvsM4WWiCIV
         e107DkQ2SzFw/6x8spDUiq7LIb0YhE/5Fjf66C5FbylMfO5ErOqNZn4FO97rIHj82AuB
         iU0yZTT4MURIhjhJwwfYsEqqQR3+x5gIY4uqnsrdffltr4b+OD8ym8+ylrAsguZeQ8+g
         iyAMxFPamm1WNk2KI5u8VnFxxFE/NR1NyGv4EjNMGmldssz/NzFjAaSUJtYmJ+mkCgbu
         kHj8CO0RhHOkEMcnEh5Y8lcrSduflRVYGeQecsDg2YVItyJeilIQOX7LRd8lV3J8gT+V
         Bsdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181410; x=1796786210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
        b=sGWrnjuKH6xnIDYBh+7FqRnYsmEkJOFHXSY+ka2b/Q4pKxkkPH+yyq2zj/IlBv+bft
         KdHrRaX2ku31iqkVxaYUSKaDFwBJqlgJAVhi0vDMJH7LqSR24kwINrz+Q2FJZw4BnL/0
         FWfTXrmd3PAWdC0f0pJtTBpgAc6gXvCDiz4rAem4LUKNRQfeUMd0AElQADgyeoWKKMPO
         wDlz5fQHTcW9v1dsSpGx/qbpkfcXHBi+C+VkafDkd4c1fSp/2KiLGBpuFDTBSeF3N7YN
         7K0stfPbOEU9LMnVJaqzELGJjXUG/JrGM4GN/wnlTr4cbKaM0x85K0fCLQrHHQZK0ZUv
         c+PQ==
X-Forwarded-Encrypted: i=1; AL+hErGzDcOAXqMsCnMs+OUzZcWzuXSxMzP4MAD/3K2F0CdjKkQVEUr7S2JuBdmiKOMUaCtoIX6E/L4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/UUp9FyIulYbkjts2RbB38L3jlFz9enc23VowwBnyX8euf3vIu
	sLl90xkRgpTQs7QQYU9rpiA1+QIwOQhdk7THQoQWZq1gsWdDmo9wTYI/
X-Gm-Gg: AZFdTZebFbG6BbWU4uVbNY04H+eNEdus1wWVLehoALIxF+Adc20HJBMddlohf9zM13S
	BESv1TD12dFPc6PfRBjA3IWcS9H2F64n4vBXEnz05647aEhproX7UWO8uH9cl44ClmOOlioLLk9
	4fy5VolR2Qwtv7BvpOscOqaPheNnVInAR7iKwX4S/gkp0xNImY9prYWDPVCNJ92ducbYsYMc5pM
	bt6ebxVYEUB7udGWmBAPCmt47csWO4x44iLC8zsIIpZo6S+rE+4lW1rz/7S3Gww8PX7fbBr3NB2
	ESGl3n0bzI/MZtNJgP8WX62yfYBRh7MZJORGwbOAs3/zPxiZXpPeecYYBCXpTYk01/MDacbEhr8
	JW/xQnlhi9UfptrJy5ZE6L4onpj/bImLtw2ecbAtFFb88LSXcpKdgDBW3hY5Gpeeh5a8ghUUTpm
	BZezDwf3QE7fpr3YyBOZ8aiMlyJ5gT7k+VzCEeH3nVHQN0bFFbVANvH9KTbnuJGD/CmpLQsRiT0
	76mO4PEGUpGBYItzfXT/GLbrMysUjlsfdPc7NROdktuEymt1nVtO5vKUuUaGjH3GiZkvURYigik
	TyncO91L/BNUoZmrab3UwfO/In1/XEZ5kii6aw==
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr629318895e9.14.1796181409549;
        Tue, 01 Dec 2026 19:16:49 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:49 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	cgroups@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-block@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	linux-mm@kvack.org,
	linux-mtd@lists.infradead.org,
	nvdimm@lists.linux.dev,
	v9fs@lists.linux.dev,
	virtualization@lists.linux.dev
Subject: [RFC PATCH v2 00/13] block/storage: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:16:21 +0000
Message-ID: <20261202031647.1690622-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Eric Curtin <eric.curtin@docker.com>

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert block, MD, NVMe, SCSI, ATA, MTD and MMC code. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (8):
  scsi: core: Add dma_boundary_page for page-size DMA boundaries
  mtd: mtdswap: Initialise mtdswap_ops with a page size variable
  mmc: mmc_test: Allocate the scratch buffer with the test buffer
  md: Remove compile-time PAGE_SIZE use in md, dm and bcache
  zram: Remove PAGE_SIZE use in preprocessor conditionals
  xen/blkback: Size indirect_pages for the largest page size
  null_blk: Size the nullb_page bitmap for PAGE_SIZE_MAX
  drbd: Use PAGE_SHIFT_MIN in preprocessor checks

Ryan Roberts (5):
  nvme: Check the DSM range buffer against PAGE_SIZE_MIN
  dm: Initialise swap_bios from the runtime PAGE_SIZE
  virtio: Handle boot-time PAGE_SIZE in balloon, blk and 9p transport
  ata: sata_sil24: Use flexible arrays for the command block SGEs
  mm: Use PAGE_SIZE_MIN/MAX where a compile-time constant is required

