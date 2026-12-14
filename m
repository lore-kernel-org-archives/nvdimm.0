Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217498;
	b=X2pOKf4HXKqBGFUvRZXH3jZPLLe8oItCZ6Sf6/BnhhKEJhwD3LuSiW0iV5A1Qa1dUrgp
	 OqpSpMaGzYhilomBgk+uCQ4Jm6thgLG6CPJqPqb6cQkEofJzAZYx4WNq02b1mK3eSXFnJ
	 dLmqXbp0aiUBL/Jk9KTvqe/0eAiQ3o5YsmZQ0WGlOzYVg/IwaQLAqLxWT7MB22Pk2xLBd
	 auNRFa6UQZuQwkkF9vA3Dxgj+v5/nfBY90/sifECDZsrtmutqZpgUHTe5KaeUpYjXj+Kt
	 zEdWz/0n+BJpLDbx2x9Bg1OGL3Btr08UmuP1rS4GZbhBytOsB2VgzDuPvWewLiiE9YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
	b=zM9RzkAtpmREGe9/B8YN88aaQE3RojqxwyadDA4ChXKE1CESm08jFOfYYacyu9itEuZy
	 +r1j4AHl+8PD/C+kpv+cjFB4XYQpt5Lx76rG0QiX6Xn8ghNzblJVZDToXj5trEVV95tzC
	 xJHeaLtC7f2me5rjURossgn53EMTxtqJ2axcuntXIJSf1bhxPxyI8VA0N3XnGvpddVH1o
	 Z2QftO3OH4O2d4p3YB7aPOa4/EKtGExqvAGJZfshK9DMz7jKUtaPHDhuXEHWKUXFVW+D1
	 UtgBwJsL0g13uqJGfZWXwDeRecHks9VOPC9PBfoZhSYdMB8FuTqAHBA3tpTAsuXO7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RLsaDOU6;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B1D606A6A0
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 03:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B1D606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RLsaDOU6
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4ab90cdf747so2816825fac.1
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 19:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217497; x=1797822297; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=RLsaDOU6hiJ10H+mqOh58huX06Xl/RVgRv1fWpqhGgWz0RlQXoX26vFNjSj9y4rc7/
         yREQ6UAeKNdmp0Uw3aEYY5ov00wgrJWQxsvg0v6vmqYGAAN8J7PMSr2/oMdGm1FaMzQw
         z2zeMGbpaVy1B3HK3EIy9jJoPjRASTvTcjuvyI0it+zSMWzBa8XS8FiJhXQoNBarmiKM
         njr/HMBxgfAXYIL/2wn+qlSodQeMQTJs4gjddClTbYiAZSkfPfo1OtDrjTfcw4yZ7Sqo
         1iAQUoDttIVtEVrWRi+5RDoD66iyQ3eEJ4GlR6c35s+mTwpoR3IcGzuZKO9ZMJSKv8Jf
         QwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217497; x=1797822297;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=TzQVAqbe3gbsMo2a3uZo7P+6AUj+dHhI3xooAXjaWC5m/W6eK9gctmCdJs1Bq4fRkD
         HAqZXsiZzal6J7/o5g+sUdz5kvpiVr7r+o8Ch96fm/j79wz7RjWszUWi3OHhIAYI5X7p
         lmwLAZb/H4ffuCMQexY7APVuGS6dZ1d9Hgktm1H1THTFjA5PGJXs8ya5uYo+n9W73u9z
         PErpWUgtxVUJQOkaOOokdIjkOBjLnA971W4YIimYkbfD23qYrkb4veYUoCbhCeYUOhwe
         2nHdGGMJlYrN6RQJOehpj6ysA4XnNJK3IIoKFJV82DYquNOLlNOvfEs87tjevtTkXHb9
         265Q==
X-Forwarded-Encrypted: i=1; AL+hErG4uCgFZR3qzFsXnYvMRyMomynb0CoD5aAfKi/m0EmjZawYjmFYv23aI2hWHh/Q7KoAgkVzQS8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8c0LSak2RA/f0miAehRklAw116y0Qa8bmP6euaY+sXXU4bFZnr
	W9c5/YbACZNIT3NdvG/eELPKemkI0fDkFYU7y0iPGX0CV/cTrIEkzfmaouofoYVLh/SopV9/BFO
	FYwspL5pMJ8IyMIsygp2R/CI9FQ==
X-Received: from iohf2-n1.prod.google.com ([2002:a05:6602:a5c2:10b0:9ea:d3e5:958d])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dcd:b0:71a:eb80:7546 with SMTP id 006d021491bc7-71c5b4a38c7mr5284173eaf.35.1797217496566;
 Sun, 13 Dec 2026 19:04:56 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:46 +0000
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
Message-ID: <20261214030448.2826328-6-souravpanda@google.com>
Subject: [PATCH 5/7] vfs: allow fallocate() on character devices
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

vfs_fallocate() returns -ENODEV for anything that is not a regular file
or a block device, before it looks at f_op->fallocate.  Let character
devices through as well, so that a driver can implement ->fallocate().

No character device in the tree implements ->fallocate() today.  For
those the only change is the error.  Instead of -ENODEV they now get
what the checks further down return, which for an otherwise valid
request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
file on a filesystem without ->fallocate().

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
 fs/open.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index bb484b07390ac..95ae2d2c1f075 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (S_ISDIR(inode->i_mode))
 		return -EISDIR;
 
-	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+	    !S_ISCHR(inode->i_mode))
 		return -ENODEV;
 
 	/* Check for wraparound */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

