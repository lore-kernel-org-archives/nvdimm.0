Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273317;
	b=K6/p9T+3IzATyIKEXM1TW05Xb9d7iGc0XWfNSH81FZd83vyHeCIuCd5VzPViwovK+f25
	 OVIaK1QoMk3CVqmaEosoyEGurtY5j9iSuh4qXvQx7XXEyfmNDumHE+Kq5+lTzrDBS35Em
	 DscFwEihsJ8mLLZX2fKmQnZgXT3HfcVvLyZkJqpWjFsxSPT/vHHstg3wBGhzTgulHRWA+
	 6knVvMelaNVkGzBvPiM6IBnzA/z3NzL9MwV8teIDJ6vSbyYqooED2H7X4ci68IrnVHgfN
	 lS5eZFnJ+AbjTLYZJiuB33LkiBBzhC0KWWRAZTrGtVDPAW6sXwyvMON2FRAxZTUdpfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
	b=dSzkt5DGoqaD8TWyvb7tZsvNlHo/+WprMQ4HWUv2MBiwxpZ+mNT7V+nNBzxI6O/Kp4a2
	 RMnicFu8Ah4A2WAglt9GFnEIrl8TzY+dTp0vSsha+Eu74+o1vjrkNgdGBTyrDzfyma0V7
	 31Uzf8DNjsgDoMdI5Q4GPzpPXcPFpv8G4x85oXDnSjWYlaZ5vUGrKDZo+9DvD4sIr+2qb
	 YmND0pb1ZIG1XRInpFEDoTa8iH5bEh3K0pbgE/qJkXt9Pq2bGYnZ9P8H22sNOPOEq5vGt
	 0unrecDG5qr1icKPcunwZOoj4heDfBy7zQBCMbs0m7+UPnPGmY0hffqfLiqw0yVjh3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RvwyuRnQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12C8606A33D
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12C8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RvwyuRnQ
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56020306a65so16801cf.1
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273315; cv=none;
        d=google.com; s=arc-20260327;
        b=LYU+J48UJI9u8iHLw9K0GR8XO5xKne0tKkK3gkIhzz3GWq9O+kWqrrWK7q9NWVT0Ss
         JSvfmCHJvVaaRhSfwI5ysAI2mOZwN7USVWQVKoLGaiqm23fN1IGfNTN+F9hohhLnkEx5
         IB77wlTEvlsURiKZUWqeSDcvixRJOhW7u/bIdAKud0/9lRh8nb+L/Z0eIHi/uZe2yD+O
         e11ddek+2MdnyWvokZr6LeokmdsLFhjmJjaIEJ4GrI8/Y/HSlghKH8HufzyLPYnh3vvw
         7IszXLL9bkRWh8S/4sTLG6djxYyIMRblNtlV/tyjjqgPhul5XLRaFVT+6wYHSnV3Reyy
         2uHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        fh=akw5pBavPJS7uVA/kr9VzW0jMOG0+bGNnsI+bg7bbTQ=;
        b=Z53wcQc8iU706pyCFmMGyyaSxjqLLY0TcARWb66EYZxUrfoE7pZ0whdvUBMpCU8pI0
         xCDF77B/Du6WtFAv/SIuin8c+oAp/7DroTheEo7qJ7fUrjU7VSnVt3tqMAgRlar299DF
         xeCCHJnKN+aznRIIX8WS/3fOgvvWYTewFlGfuR7kTZrLQaW4jmacLg8D42RUd0DGyxXT
         cciZNKY8icAeMgCI3euajNVFAemErufVxxHm7WoM9lBzpFmTHkGJzcGFHb5tX9EI6vr/
         hTYgfV2dNAzRnZmfLa0C4olR2L98GghFqcoycl8X8PoihmPATotQ21MFeC9KU5cGSVOO
         mPag==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273315; x=1797878115; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=RvwyuRnQf+a2cqGO0g+5LOqsBP2kMIpEw5R8QdQciswJhtjKZ/S6mNkuN4Eqgd1DO4
         N8yqlNuTVBFpA8lAyENPM6DKAjILorBgGjpkoQuVOoaVEgEiYdC+G/NpuK9nZmhLuytY
         ji8vNWkkp3IpQDFK6pPDh82DvKFQab1JUqLpQLS/8Y2buyaAR2lBfyvQDLoBaCZ7EDkN
         1YVIhpyPRXZjgjRZ5ppA3fHc+SewoHI6s2Af2455/NNvF/i72Be++JgOWMEMulEPOz6I
         0OF8qzgq+Z3JaOn0T1JsSLtd2P+E407uweD5wCtjxu9ofJDqVbEh6Adj/jH+qGKNnqux
         8zYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273315; x=1797878115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=FihPZRX1RuuBswUn7CEl5wkqbWTNvAUtpXHYAqv3m52Pyh5OBLcYbTlIQ5KYl7w8Bk
         snZRBNNXHtDRQ7uVc1dQnJv8PDYmiGuq1GDsFXRlq4ri67GaF/gkOL6Dutrbkj053dxF
         ZC6GanH5DYG8s9IyWkGontwDpUkzMdFJWqrXDghOR4T8ZkaCzARl93zU7bbMa033ysto
         JfEUXXy+n9px1vPiuYy9NprF54Y4cmFBZuVm07gCZuaUIbAbbBavqfgmgHzsyCW7VnEE
         /D6ju2D9syV6RoTzjYvaWIx6WF11tIjp0BQeZ/NVDMawh7/Lb6Wwjg0YZzpDEXcsG2r9
         RqCg==
X-Forwarded-Encrypted: i=1; AL+hErH3/Ku63LJYbWYR/UKWUaKLC/rm/swAtwNndXV9WSitRzGpvuQ+tLi5w6zNwaqM3Os0j7VFf+g=@lists.linux.dev
X-Gm-Message-State: APuU4Z81A68JXpCzLeMyi3Ev8mtK6rDndmooJ/0/taPYSK2Rc5mlaSP4
	6dGjOMsHy4JEqTpL8zBD3Z5mIx1wJ50yct+skoTqYKLU9eSIgzNSV3t1h5kcr0uBKvCyZTeIZ9u
	xlN+vYBjR0fdUEiyQARCrbbKGfVwsLcKtYYUCBLTV
X-Gm-Gg: AZFdTZcs4dY4EUmnorvK2fx2jJsglI/CRL99BgpWspvS4EkfPSGxpkMFOuH3FvnJv5j
	IVCH7k1g3NumMoePrQZmkR/7ulI2wzNi1QYH2/aGgPrrM03bybg+xWAl8R4rA1JeymrQioK99TI
	mlBzGTBb9gvNo7vj0vWUV5EyV/XtjK1pQmtTSRbqMTQOqw49q54a0Xvas+f2DVze3KzrSFT02HW
	N+ecpGed5VtfbMkBv1yF2KqQfXe0RAVi8Ot35mRemOstwKJrTrwZPFueh1tD7ipAhIVVstXkYyk
	0i0Hzuc1uK4TRd6fkSJVF3eaHlsoI/KaW/B6dwGNiBMO8rxb6sMtdj8Gdg6MdGAXyjU6rY2ecij
	j1DnRNOGWWjFVPccI5tkZXTzoW961fWPdlMhnthamK3YUI6A5gei4/48GlAoDlXfNbpzps/lNkq
	lgZJB6swFcQfA+EqqbNrT+31ZuL0V0nP3TgChXQYvXujbRl50=
X-Received: by 2002:ac8:5c94:0:b0:55e:36fd:9305 with SMTP id
 d75a77b69052e-5602f3d369emr252671cf.26.1797273314162; Mon, 14 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <20261214030448.2826328-6-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-6-souravpanda@google.com>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:35:02 -0800
X-Gm-Features: Aa3M54qyHQvuSjQBMeDvZzZDLuzjd6ZJ38l7hSxTrekGQe9c91rvkW2wCGRWEh8
Message-ID: <CANruzcS6y71eY6T9KMXNCe0yEdMzprt+bEb5PxEjoPrD6q43Rg@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:04=E2=80=AFPM Sourav Panda <souravpanda@google.co=
m> wrote:
>
> vfs_fallocate() returns -ENODEV for anything that is not a regular file
> or a block device, before it looks at f_op->fallocate.  Let character
> devices through as well, so that a driver can implement ->fallocate().
>
> No character device in the tree implements ->fallocate() today.  For
> those the only change is the error.  Instead of -ENODEV they now get
> what the checks further down return, which for an otherwise valid
> request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
> file on a filesystem without ->fallocate().
>
> The first user is device-dax, in a later patch, where punching a hole
> releases device memory.  An ioctl could do that too, but
> madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> through ->fallocate() lets an allocator release part of a device-dax
> mapping with the madvise() call it already uses for shmem.
>
> The permission and sanity checks in vfs_fallocate() are unchanged and
> still run before the driver is called.
>
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  fs/open.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..95ae2d2c1f075 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t=
 offset, loff_t len)
>         if (S_ISDIR(inode->i_mode))
>                 return -EISDIR;
>
> -       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +           !S_ISCHR(inode->i_mode))
>                 return -ENODEV;
>
>         /* Check for wraparound */
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

Got feedback from Christian Brauner <brauner@kernel.org> to revert to
the RFC implementation wherein we do

+ if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/
