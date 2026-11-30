Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062122;
	b=PlRFm/kegn8bO1GqUR6KCIgq1Su48h8ffzntprgLynxJB12nfK06j/ek4X+3ZK6cDUJP
	 tgp+F/1b2Yb7NuhzjcuQCZX/6WPnkBsy4KZN36lYZoF8OTzh4GWjudhKnZcQZB5hTFyVK
	 /OuRHcFJQs36Rg9lsYGAL1E2UGXiSsM66xFMrHblS/STPgrVZf9A6n2XK2H+8lGLvfKZa
	 J9+KD6H1xxkmH803DKxmLSy7b+7Kw0ObacP0S2yKzF1ItMzGbugTO3rYCjP+VDA4AYEhH
	 QOylkEj7Sd9AP0qPrLHefw69da50gjhca1+Ti6b0dAVp1Ok06HnYXtPEwpMTER0MVOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
	b=HCbeYAFKcqnlz0qoURCTfg8XXp/RQNM33UgA81YRBTh5jPVnPzp0HBp4YdFFrLEoKJXp
	 W4acMpPGnkT/NOYveGQreTgwYgLRF+PGpuLqKIUmqjvPZQaC0mdW8oNgwQZ0FazNMvkyD
	 JZnS4+IiSDx9amSSI3+owtnc6sa8eWIjJlvVRJEQpyhkkjXukx8hLBdDv66VcqewzQ4x+
	 J7cWfmmU1MoNttNWq1ClbVBslJk/LnI9C+v6lHRMI/Q30pk+8jbCcfZurqU+MuMLSk8ku
	 lnbfUDdn0va0JvPjvSyHR8YQsyVh4QdjUBAfK/yfFgkHj5hsy+uMJmFazdLJEdnyUiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SMSTVqvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E882E606A325
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 18:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E882E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SMSTVqvF
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55df91cf1e0so237091cf.0
        for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 10:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062121; cv=none;
        d=google.com; s=arc-20260327;
        b=XQf/yo3/g6R9dC9nvCuakOaLEOKxlmUadfjZVxilbsyramMvx+Cj85f7EEXYuk5kTz
         ozSp3Scob+fLu3HKIEPLyVNga+uOf7LlcFLNREqcRRJKC0znwl0yJakaoLR1ExXqw+Kq
         bViq4ZiWGaqQf5qwlLdqO/F92/aDntNd2AAyyUvHv1R9yNCVwSRdFJ8IoajhBgMwPsUy
         TQh0kbLlEli/jaQgoxM1j7RL8WSIxkx/AlKFLCLWQlFT3v3jt5vrYYHNElF+qfBmKoC0
         3+ic3zNstdN8z+XE+f4UJNOSRY0GAw8iAvK1w3NOthYjbjQMp4GKB5IOYAvOE6t38+9n
         Pb7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        fh=kAjc11N4R0MM7namR+eQTR1Zt8JXskIQLKZ7DKcr5Dk=;
        b=UC8Th83Somx7iUeVCZ7y7CHN6fQ5568SGzzz44c+DsH4xIVlY19LveuayGOQYcAKiX
         nvEuorEPajnjIhkab0WONHDG42DRJWDxbZmENCc/bmnevfEt5Fv586hq8Zx73tjqchAi
         9f8XOJV4baeKaSOC5yPNReVHZkKiTN8IFVLieqQO2q2nAkgIjpazaS9ghr/ySFkpeHkI
         q0u/LLhHrOcTeuGiDkwIphtqtxbuf0dMR6pBiT3pivwejssO/D4+iXrWeuqhLDsA1uni
         xYRAyUxSVTljRb0un/C/r6t/0p6AS7g/oo/iIxRAXu7On+Crbu4ZyQgULgiiIxbA09bM
         /Dpg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796062121; x=1796666921; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=SMSTVqvFocOZn4JPBAMHUolmEPVhpA5B2gUyonZJX+w9Gj9nfIi28vAWe/qEiRYGVn
         wVgv0rhzRW5Bvg8ppMU33fxcYg4rNvLw9qpPhLNpLijfdcQLxpX+8LANANO7SA5+R2CW
         PLEvWoLOj7sA8eFBR5kKX8jEjSNeN0/ajNsURvBtJa+wjT1Kehu0DXtqGS1ziMefrg+/
         BKH+1TrRCrBob8PNxDAS8XVAHPcqsPnJY8uF3npbKm/xEWTFVCEDWAOzU9cj8dW7quE5
         sPSDZ5zSwRuUgHE4NgjmBJ4ow5ToVuA9+k6XiSCpHV+CrgjcXo/Xq3ocULKY/TPXOLZq
         Ha+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062121; x=1796666921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=aBH9CKYpO3JCxapP0lkUDPWoRJecAuHg+ZoV+m0FXukUNXZJV09lA5AnLsaWSP/Rej
         J9QiNIco18z2BnLUVk4YLR7oX7FqceuxJcP7GnZrZ3puO4UsU5RGEq3GChYvVSZicI04
         yuoTIWSbrF2brggQOrBicQelUum92rU4P/4T20qJURL95PPz6pXYlgyMJS6DdHNPgowu
         xpQeh0OyOH9Z5ZlYeagtDUtE2Wej6c4zG7D7GJWuBoWDPcuxAUV3NunsSJUrH+KYJJZs
         vaIeTKOVE+zmWOMNRP6Ktspvt9ylYJmmKRVYQ+ILQJCBOUiRzDzMaLqVOyWbpFV0IleL
         h2BA==
X-Forwarded-Encrypted: i=1; AL+hErHja9AMvrLmDgoPdSpCV5DHJrjew3PEf50+9Eosu7+rL3XL7jkbqLZWcCMWZXHqRdw4mCUslZM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+6LF9RaHQp16lr4cRzUKPbpQKDHm8EwXlib5aeOb9pNCdLEPyU
	khQQRt7CeqsPE+MJDLKR09sqUaHw5Uhi4S6tFqarUiBfAJb1M4QM3q6gCfiEErQBWTjArPjpRgw
	A/tpjamTexyeS5Rg795gtCYQj7Ptf0rM1qjyW2KdZ
X-Gm-Gg: AZFdTZevZ3DeAgShRScWcnnm4V8scjcL4eBp9CYNBO4E0UxoteAY9n9VbG5VPfdjsyL
	JYXSL3znyF8vWHK2XRo9VoMCY59EtJJWWLBiOtLpoI9cCw8wbDsdx+7GLz0E6jPUby8ayfZLGHD
	X1hEJTnUg9Urv5PGE48oMt4wIWQt2L4bzx7rYdSn8ABDcBcK1LnToZH39URezp4tm4pJwfwLACJ
	KRmWuv8pRh8+HNKqPeAFjHG0IUiW7L+njUL50fMnyeP+MNOKwfLXkeLgmG6UE2hjs9Stxx1XclW
	ahiu2gUXFIss0zmDhm0RvPU+nJGrFHlAUFqV2OsuCoXf/6OxbtweDsubrpyJXUkBAHev8yge/Tv
	PG4oW7/UyKGLoymFXlUoYrRVisTaOYCrAWDToFfzUloVgs7XMZOtyQ6z3EvsUvglTWletGFcLWG
	xE3/dM4yVYr41YQEAdUjyo9QONaw==
X-Received: by 2002:a05:622a:1b94:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-55d89075962mr145463541cf.14.1796062119844; Mon, 30 Nov 2026
 10:08:39 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
In-Reply-To: <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 30 Nov 2026 10:08:28 -0800
X-Gm-Features: Aa3M54rOjEDqUXZo4Ytyw0SRN3fTUyxnJOc-6E01gf3JAZXQ7EIf1tg5rnEUnBQ
Message-ID: <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Jan Kara <jack@suse.cz>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:55=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Mon 30-11-26 01:23:52, Sourav Panda wrote:
> > vfs_fallocate() returns -ENODEV for anything that is not a regular file
> > or a block device, before it looks at f_op->fallocate.  Let a character
> > device through when its driver implements ->fallocate().  All other
> > character devices keep returning -ENODEV, and since no character device
> > in the tree implements ->fallocate() today, nothing changes for existin=
g
> > drivers.
> >
> > The first user is device-dax, in a later patch, where punching a hole
> > releases device memory.  An ioctl could do that too, but
> > madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> > FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> > through ->fallocate() lets an allocator release part of a device-dax
> > mapping with the madvise() call it already uses for shmem.
> >
> > The permission and sanity checks in vfs_fallocate() are unchanged and
> > still run before the driver is called.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  fs/open.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..0f31caf9e7597 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, lof=
f_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     /*
> > +      * Character devices that implement ->fallocate() (device-dax use=
s it
> > +      * for discard, see drivers/dax/device.c) are allowed through; al=
l other
> > +      * character devices keep -ENODEV.
> > +      */
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
>
> I think you can just add S_ISCHR() check here. If ->fallocate isn't set,
> we'll return EOPNOTSUPP a few conditions below. Yes, the error would chan=
ge
> from ENODEV to EOPNOTSUPP but I don't think that really matters and if
> we're going to support fallocate() for char devices, then better keep it
> consistent with e.g. block devices.
>
>                                                                 Honza


Agreed, that is simpler!

I was trying to keep the errno unchanged for existing character
devices, but being consistent with block devices makes more sense.

I'll switch to a plain S_ISCHR() check.

Thanks for the review!
Sourav

>
> --
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
