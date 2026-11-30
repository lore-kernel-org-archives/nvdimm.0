Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001840;
	b=1IYAQ6UijrQodx+L+m4YNx86PBheXCYQqbuIPcIwSUU1F7ncWeVfg3nHofYzIgOJNawt
	 MPlnvYCQ5Ym7ItSx+5ZHOQqZdEKvnk1ndnBjSe1xGzI3UhIIivE4Hw2fSNn16UtShfQms
	 dmjGm0nJ03cg/WkKJ5QRkXKHQ31JvPHwEl6D9s9AQYeavvd09OMmWjKbsSZMfXJNZKgTB
	 3jAPNewzQxXeHQT2O8fjCQLQK2TATcPb6gvHXH3cfX1up/8W/oSvpMiK3Ac6L/5LNI8Dd
	 RDGV1zYrVGAuwzz0tVha6EkQ3IqymWfSM4IjunPaprK7d5V0wGpD6ogW6WopreR3NOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
	b=CW7ju8uh/PlrDDsprTdjtkW8XW2s/oHhg8MOWXkMSY712gygKyc7a4bRw3tLIRhX7k9e
	 4rK9BBN9Db7x3QFOjAkJqcNI+F9bQjRaKrlSKmhl9dcM/mUE6ABU3zaL1KLJ8lEAPWl0R
	 00HuxbiedzKSEcTDmxEifaxC/6QDsxvW4bMFzke7fjGWCp5xvd+RmOSwTquR+qwfRCbqU
	 4h6G4LUr+KMhzR87fbBB8IVqGlamrKjpRRahWk9H/sbXFLGgnFP/8RqV6S3v4HUctMdZl
	 etZ9jJAg5PNIwDHqiYmG7otJzh0hzoehs/uOBtShZIMr3Im+S4QYcALMDug4v1J3VgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Qv+1/g//";
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87292606A6B4
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 01:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87292606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qv+1/g//
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so7586355a12.3
        for <nvdimm@lists.linux.dev>; Sun, 29 Nov 2026 17:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001839; x=1796606639; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
        b=Qv+1/g//1OCnAKfWnpsf9+vfMpQimXTMEeBnI/M+XQJFP0QnhRcJ9yuDZh4fuWuh54
         O1iG8RG8S4V7AZVfdsm3gFE/8v8SLRYHNKMNT5EcMP4+lRposyNH9dmDSw8M7a39uXP9
         qjBsch3c9I+uiVAVWKwMmO9tGuCWYKTNbtZYohYwSqhIsTWhsSrCJjbtPqoaI/PE+KSJ
         zH6ALkekHGQ01bt05WM+OQG35AiK7gjdKQ/UKtbUEC1g5uuj8gSRJrAADprqPi1vQyOF
         bVRedX8Rq59YPlyIv9J0ESYTCkm9VqPbuGq0MYeuYw3fDveCltQOMK12le3/ci2cb16P
         7MFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001839; x=1796606639;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
        b=pvI7aO0bp1asaeTDzkgyNj8juZxA/oGlb04Xjcpj3OwRRe0coToqQipsNxyHJtA7TB
         dBllwW1/HdnT0CWHGTEvgwvL6Hd4a4Jqgtnn+j5CvISg56GXbVzslfTC2Gvcs1c2wXEE
         3bX4ErlGuPB0QzXiff+tvPHGl2rf/F0XZUzI3h6aC94szindhTPD5W4hr8Y7PHUjljgb
         cW67mxVOcLewe0pjqkKblOUNKvfs+2IgN9SOBYTKMZTYK2F2JBeQGlnyiTWz73aGaJmf
         6Xt1Kbz0FLiI4QCs1+cJfOU9wXhlpaOxNeDJlvzBlxn3mVW2Ntye1/D2Y9xA8Q9eJ8i3
         J8qg==
X-Forwarded-Encrypted: i=1; AL+hErHK6T744hAbQz/f5y0eN9R7nWtnZ3evemD1kOXT4PrQ56A9xESLDmD/rzoTnagPhxZ6Lj5D8ik=@lists.linux.dev
X-Gm-Message-State: APuU4Z/3fDjy0ulwUzfFUdUyY/BcI9V6SZKPJwrDftwstY03flHyuRuJ
	AqVWR+QaYDkCwk31jsLBnnoK6A6GzWp4r2cWFYet5V3hbRkPqQ5wX0Fp0iepk4c3aP3XWv4M1yB
	WaUmokZmWBHkzpyiKMJ/8ozBlhQ==
X-Received: from pgbm24-n1.prod.google.com ([2002:a05:6a02:6198:10b0:cd8:bbd8:6e89])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:8095:b0:3dd:a196:69e4 with SMTP id adf61e73a8af0-4014d14d2d3mr30286540637.63.1796001838843;
 Sun, 29 Nov 2026 17:23:58 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:52 +0000
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-4-souravpanda@google.com>
Subject: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vfs_fallocate() returns -ENODEV for anything that is not a regular file
or a block device, before it looks at f_op->fallocate.  Let a character
device through when its driver implements ->fallocate().  All other
character devices keep returning -ENODEV, and since no character device
in the tree implements ->fallocate() today, nothing changes for existing
drivers.

The first user is device-dax, in a later patch, where punching a hole
releases device memory.  An ioctl could do that too, but
madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
through ->fallocate() lets an allocator release part of a device-dax
mapping with the madvise() call it already uses for shmem.

The permission and sanity checks in vfs_fallocate() are unchanged and
still run before the driver is called.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 fs/open.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index bb484b07390ac..0f31caf9e7597 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (S_ISDIR(inode->i_mode))
 		return -EISDIR;
 
-	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
+	/*
+	 * Character devices that implement ->fallocate() (device-dax uses it
+	 * for discard, see drivers/dax/device.c) are allowed through; all other
+	 * character devices keep -ENODEV.
+	 */
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+	    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
 		return -ENODEV;
 
 	/* Check for wraparound */
-- 
2.56.1.839.g22a8290db9-goog

