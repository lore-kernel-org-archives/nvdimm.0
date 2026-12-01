Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147036;
	b=dNHpmfSC0MCX6A+X6zmV+WhJKuaHSLN7nvL+ZZdKF3fcxFSH/A4xhEkg3GHH/wxoYRqT
	 lEjQiEURxRHy8Ji5lUYsTr18yXXiW2Bb4i01NqdKfos43G1lLLP3h+sR+6qB2i7R+Qlg+
	 P+SoufzCs4HRWmwibJXgTanVl0LX6w3p1AW+njDtl0+Gb057NXkdW6ZJNjpuyDx5ohkKA
	 G+VvAQFCcb4J7RA4gBWsHnlBck+A0Hpw9Pcp2r8Ut13XrIoQYUPMKXD4pNVcTZZ+9KHrB
	 iy81Sn4v6GWdb8EZvobfDLZqKfhg4pN5iHcbMA9Az3rbX1BVoZwSh9bJb7Rp5LnNuQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fzoPtncN3Ixv6+DozfDioXIL+XPsvquXbVre0hBFnCI=;
	b=WdJcVEjU+4/4w6CcMgvTTc7HPLGLHYXFeOVfS1R9fZ9jaFuAr+kibRWdAm9Df6xPBoZz
	 LVHJ2/paK7q+b8VqRn9tsNJbAVKym3GlY8Ds4qseBoust8zHV020ql+DMU6CgdYVnRf1O
	 iYcz3U3Eu/b0RGs8BPK5Y2+qEAA0sm0mJo5dfxjU+1ZthFXYFfeAf2C1mMFZcljrrGPXF
	 QPFd6t8oAT7bVYCHO7D7/F8FELS0JWJraHHxDwRl2auoud/g1xNv01OMOFoS0jeQYHa1R
	 TRc8u2ajqs7XNqzfAPxzk3k7R053SPyHoLaGKYlKAQ0jMYBGsR9TbxNxVlgilznQM/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=SX3RIxkk;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DB4606A33B
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 17:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DB4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=SX3RIxkk
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-536717a4d83so100538961cf.2
        for <nvdimm@lists.linux.dev>; Tue, 01 Dec 2026 09:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796147035; x=1796751835; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fzoPtncN3Ixv6+DozfDioXIL+XPsvquXbVre0hBFnCI=;
        b=SX3RIxkkHq1lMe647tK9gWHiUU8uPK0ltdepain3vwGLootHlhgYGL0sH+k3DRjyCu
         GwGV28K8AOrCZnjPjVuq3ShUe2e0APmHh4mUdHHKxJUiAgOuY1D/R4yIlNkdEjbyJqKW
         erVXZgmzEiMwjpdk0Vc9Ao8HXAR4w74fszBZ5DGdMybgP3JWtkwDBRJUHOw3JRfJ5SgC
         stTUGA+etpsaXDUTtW9x7pz6X6grVNkWfBKiu0AMrf4sozYYjJOBj1sM9e+FGiNFunKz
         7wJjndQyNs/JWDsgqHXRMDhdhmcCQs1m697aAgi5HBBbXlaZdjotGSF1QAT8zmZFmIpI
         xSNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147035; x=1796751835;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzoPtncN3Ixv6+DozfDioXIL+XPsvquXbVre0hBFnCI=;
        b=S4Hzpp54FVOVuYdIVUcak7G8qXCCBRJ6dBmXW5rkCnZTArh6E91EbcN30Wju/RlBPV
         dlRoDl+UNS+zVoAHuDFOae4BpPCjNuKEdNpMpvxBs+iWUA/+03TCDZktg1Kj7kWkmaY2
         +cSmFSB53ctSvwMm7aYWxGYWhlXpbfiOdX5N9K+VGDS3TpSu9tA5TVWOzBpnWa93KhO3
         zisHXo0rNVEF//mcHXdswcPvTbEpw0c4MUWtxY8NIwNLFkkUKLSC9iN6itH6fTiMVGrm
         Y/DlybXQcu1TEwUccixhUhYfudFfVF40YFbQlpT/8Y8+3F+niZM+BoO/QVc5zd034mTR
         oruA==
X-Forwarded-Encrypted: i=1; AL+hErGINbY9KpxJNd3QyLRYQdtXv/qipW0iI15qZQhh0jX1SkVEifpRyuFngFMMnwgXjfPCo7XQWvg=@lists.linux.dev
X-Gm-Message-State: APuU4Z/MWvBt9Y6/vaZPvAhslLoHkHHAhD7LpaVQIWaOAH9qwrQHlfM8
	OgTwSOD5F2oDvlG4kwLtHQABWvb5F723ttDzli0K7ef1PJrdTQ0LLiIKalGxRoYbe80=
X-Gm-Gg: AZFdTZfSFCdqqYQdNRnNRtiShHxxfrQ3t9o0Cy11moC20Q+nXE+UrLDTLLSncpPo7MD
	Vrj4gDKDziEbZeRMruPZ+RvChHQ3SnhQL3SuypV5IlvIVIhMTrUDCELdoV8MwZmpjHkUDSaheRW
	SfJc0fQY7fVNiYjwHWTLIdmzAMEw7/FLtlL5Q3h9xKdQvCAt9boLgkg1tudNpszT9l0WasQgbN5
	3vgxZqJshFEsQwixxi94VtUQ3z/5II3NKCJPPixqQVefXLAePGQEOQ4AJCYuaL1tZDs2LSVlSIj
	NXhJrGtSajCSzIT8VKTsGlYXpkt7eyqBYijHDv/WINxztazf3ZsTJKyYF0mZQBRDmvXkJKMYjyo
	uF2XvJUQLFV1fRiDDGZZSKSuLgn3tTuRBQWnqP1Ggnad54LecZCd1MCebr5a+WNiqm/XTXue3J+
	P7HSOctCM2WmFVfvNlaSxebTRLCJzNvYLVh63GqVf9ip2SGUUEdsQ50AFGrD6tJ5LGjNkMhiisA
	KtIg28K10vWA7TyTl7hcF3ZhDl4RMYzED+2yWjE5/rih/GFAxjDPDMJ7FRKCtkVvQCDvDPE5pCz
	XhfKgLN13pbDUyEXxKg/gJxFz8R1zjniGMTxHY46MLqKuoIlImERLXR2tu2ZXeQvGdnEnwVWiDk
	7v8ZSq2//8TEm4QOHuA==
X-Received: by 2002:a05:620a:6011:b0:93c:c1e8:6504 with SMTP id af79cd13be357-949ba9555e2mr6314037685a.23.1796147034634;
        Tue, 01 Dec 2026 09:43:54 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a017cfb46sm1840863585a.28.2026.12.01.09.43.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:43:54 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: djbw@kernel.org,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>
Subject: [PATCH 0/2] fsdax: handle short dax_direct_access() ranges
Date: Tue,  1 Dec 2026 17:43:22 +0000
Message-ID: <20261201174324.5991-1-amit@modal.com>
X-Mailer: git-send-email 2.56.0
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
The second patch makes the above scenario work properly across such
short device boundaries.

Tested against v7.4-rc5 in a VM with two pmem devices, beneath a
dm-stripe target with 64 KiB chunks, XFS with reflink=1 and dax=always:

- unpatched: funshare of a reflinked file corrupts it, and a dedupe of
  two identical files reports them as different.
- patch 1: funshare fails with EINVAL without corrupting the file.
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

The patch was reproduced and fixed with the help of an AI coding
assistant (Claude Opus 5.5).

Amit Prasad (2):
  fsdax: check the mapped length for all dax_iomap_direct_access()
    callers
  fsdax: iterate over short dax_direct_access() ranges

 fs/dax.c | 118 +++++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 85 insertions(+), 33 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

