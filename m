Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235378;
	b=q/VzCsFH6KAWL2Z8bh4cYZ0ebZBplSNltfIifHCdNEMgUzjobhcBLCy/v2jRv1LUuPu/
	 SnCbtX7zlRhzOZLEZiEAaKQf4XoSWA+FQQ5o/e9vD6aSoqxz4zbuDHkxsvx65Rk+8N3Ss
	 81kWz1LWw+SFVxTcE7QIJ7TVdiqQynANm7blUO5WBELTbAYpyJ+iDI3sjMWpq5Koop3g1
	 sTmCIM5mGynfJBmAANdfMtLssI9W4R718DkuCWlXKRhxmy3VcCKvKS6ujcKHAqqnLT6Yl
	 VlPpwyuRGtlxDof6i7BthO3glYoMORxMsOYf7OBUC2IPOiGgpiofaNeg3G4+KBpoMkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EzDyoKnAmRaezGQVVpVwaORUvakx5Aqluy8OAiUcuBg=;
	b=TOjfL6iAm7OhQs0u7y6f51SdpNSGT3s6wWezC+KwpcYDPgvyhWSkF8g44zc83nqYQIRK
	 8UCSEKUep0Sgh3ZxSzCHoKZeZQzeNc7cBJ+1hQudBcQllhWO6eLrZGAZfxEDyy8QdHCSs
	 ENSBRcFwNvblscByTd0Pit4Uj5AjHXYyznjIEaQcjf3CkLh6U3Y2AIivqIKzYYXNi+GhP
	 VsIHBU4VB8oEGJZUYQbgQYmfO+/0qFAqkaRcxXWcVeP63bvMEKgHMZ3MTFyBaEDGt8xNj
	 TRnfEnNAY91WERNUf7ql0xypzoS9nyNBqyqgCzJNKltRkSrXShu2CVlyP7hKG5tpWDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=LR3oI8Bj;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61586606A31F
	for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 21:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61586606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=LR3oI8Bj
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-91f0274f88cso46605766d6.0
        for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 13:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798235376; x=1798840176; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EzDyoKnAmRaezGQVVpVwaORUvakx5Aqluy8OAiUcuBg=;
        b=LR3oI8BjcMli3fBtzM5N063wS6Zy2ISMcBgjarsjn+92BzQefwky3Sag9b0EajGmqq
         kRIMsV0dYffgQ0VhqKbb7xOPuChdofwGFl3WrGO/TFWarK+sQFZY4hYYbHHM4soqFVnk
         GyLl+D+vmX7qyDn0t173g6YdaW/mVXqVoiaqhMj/ZljHUwsTIuQH5JyVyQRQv8SUw1kV
         lFNWtU+oTgFE+hIIRkAp/2+TQaAKUhA9Bmw4YklF7aJCBn++UzWrnxmgUAf0A+lJyeGj
         lq+d7MPtBVC4Lbtp92c/YtjBeDD6emkeYO2p38qNvpJW4PSRAhIYopikH1i1BhQqyHRA
         wK1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235376; x=1798840176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EzDyoKnAmRaezGQVVpVwaORUvakx5Aqluy8OAiUcuBg=;
        b=ZXgDC7/ZWC8kClTuThwnHeEN9Cx2xAvlncy+ytEGAcxHya5Se7vEQlqbxlrkVWwSr2
         JasFzUFJs91frsLbHlDpbhO9jsU8rIlKKjAXvlWpyo1+mNVtnmrAMxnwP6YlBue9zQ3O
         EGS9eQINRH21NNu015FR26YcI1Jt7ndcn7WmXKPli3bXGIiSaxygm2hYyjpL2k01gTB/
         ZUdaoiRuRKPe6moKxoacwwI6+MFKCkHLjpb8aif89qHbZKYa6l7RCLxfhcYuF3qyR58D
         r3+jS7WeM3dZ3t8qLzDkteRbUceI9uvr2wwH3HYX/3CPd1OaB2UgKuiAQuz7n0N9ycBs
         zacw==
X-Forwarded-Encrypted: i=1; AL+hErHfUBKsjVWFJs7RksKrjsIdh/aDI4HnGzmOawkurtJqUPgTxDcrFj1UJEtQQzgIyZdZNSEiPNM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFkV6OmRX6EgaYrbMxH+SJkZUvXV274n/GoFCg44SYjyjZf3Wxl
	kfgweCGEumEQWZW94CcVR0pZPH8Ihxy3SKzCqrYgyA1RWPsr82BT/l2aKIT4lr+YHQw=
X-Gm-Gg: AZFdTZfgxuUuZpLwREBzxBseE0fmsyN64j29ATJiIX1aEjEz6ZyEPUcsQp+befHHigr
	KW4xtjGfD+ymWJqS9uZECw+NBUmqAjLy3MvqzGjbXwktlprlY4u2mRmk1fyTme0rPNOAYZxrYTZ
	QiuVClGaRDn8WAZioPpU3OsWZ4PeMjllPgqQNp4o/yK+unwKsFH+nsds/ZVG8O9eDHqKX7GDm4G
	IgBfOT3TWtDS1LY9t4EKxhmW93e2ElpHlMVMSMgIFU+HIm6fWuxeNirHvC4WSqNU/BrpnJvSmwj
	rzOb0dpJnDWbYweXACwRl7jw84hF1+bWhAo7IWcc1R+SayJ4uzd576J3dmh7IOLGguR5AlCMxiR
	ALjjWnxm3IJw4Sy7ptgafgUI0tyUs/N7DRQYlwHL0hQ+EakJcpep/982wVgdTFYYfl0DDdBmWjT
	3BuXb3SKFncsuupVSUu1YU+FAMpLqPeS+KocYfKlll7IFWyLjcjLk5lABDDmTRn54j/lm6iV5tt
	qPIFd4EYOMjz47QKC9nL2vNtg9cQHGIe9kR+2n4UXXyUr84CABGSl8NHs089UdfLMJCd1/XCUsy
	8iz8RNqQV6ZYFCfbrskKS6QCsUbBpMralkTtfmTyn7BDW2tRzs3HH6wbZt3xRFBOMrUmmjqV2+j
	LhsqiFBlK1OdXw3c1rOJ9vT8UeWftr82tr1DMIOg=
X-Received: by 2002:a05:6214:418a:b0:924:97d7:693e with SMTP id 6a1803df08f44-9249fdb3e82mr222717636d6.50.1798235376133;
        Fri, 25 Dec 2026 13:49:36 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264d17a024sm92901536d6.34.2026.12.25.13.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:49:35 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: apopple@nvidia.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>
Subject: [PATCH v3 0/2] fsdax: handle short dax_direct_access() ranges
Date: Fri, 25 Dec 2026 21:49:04 +0000
Message-ID: <20261225214906.860966-1-amit@modal.com>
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

dax_direct_access() can map fewer pages than asked for. Earlier changes
caused fsdax's copy-on-write, unshare, and dedupe paths to skip a check
of the returned length, which can result in reads and writes outside
the mapped range.

For example, dm-stripe ends each range at a chunk boundary, so
dax_direct_access() returns a shorter length than requested. On a
filesystem with both DAX and reflinks (e.g. XFS) mounted on the striped
device, fsdax doesn't respect the size of the mapped range, and can
read/write outside of it.

The first patch minimally fixes this and explicitly returns an error.
A copy-on-write PMD fault whose copy fails now falls back to PTEs.
The second patch makes the above scenario work properly across such
short device boundaries.

Tested against v7.4-rc5 in a VM with two pmem devices, beneath a
dm-stripe target with 64 KiB chunks, XFS with reflink=1 and dax=always:

- unpatched: funshare of a reflinked file corrupts it, and a dedupe of
  two identical files reports them as different. Additionally, PMD
  write faults across a dm-linear device boundary copy the wrong data.
- patch 1: funshare fails with EINVAL without corrupting the file, and
  PMD write faults fall back to PTEs with correct data.
- patches 1-2: funshare succeeds and dedupe returns a valid result.

Reproducer (needs a 1 GiB pmem device, e.g. memmap=1G!4G):

  dmsetup create stripe \
    --table "0 2097152 striped 2 128 /dev/pmem0 0 /dev/pmem0 1048576"
  mkfs.xfs -f -m reflink=1 /dev/mapper/stripe
  mount -o dax=always /dev/mapper/stripe /mnt
  head -c 1M /dev/urandom > /mnt/a
  cp --reflink=always /mnt/a /mnt/b
  xfs_io -c "funshare 0 1m" /mnt/b
  cmp /mnt/a /mnt/b

Creates a dm-stripe across two chunks of a pmem device. Unpatched, cmp
reports differences. With patch 1, funshare fails with EINVAL, and
with both patches cmp shows the files are identical.

The bug was reproduced and fixed with the help of an AI coding
assistant (Claude Opus 5.5).

Changes since v2:
- Patch 1: incorporate Alistair's suggestion to copy before inserting
  the entry in dax_fault_iter() and fall back to PTEs if a PMD copy
  fails. Also unmap the range before the copy.

v2: https://lore.kernel.org/nvdimm/20261203022139.1022927-1-amit@modal.com/

Amit Prasad (2):
  fsdax: check the mapped length for all dax_iomap_direct_access()
    callers
  fsdax: iterate over short dax_direct_access() ranges

 fs/dax.c | 127 +++++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 91 insertions(+), 36 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

