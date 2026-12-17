Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488843;
	b=UgTCBZRKH2+oidXgI6pCYMKj+vJ1Xbrhfd7/YCH2FO1Edwy9FxJla1gAv/YjBsCs65Tx
	 8Yaq4Lct/eLjNLfvI0iOMAdn/45OzVVvl1sJS5XC0FeRsIdO6yh1DcXdkj7g5V5d9c/ih
	 h+ERxamWBMsrdq39Ae22C1Fvb4sV90cWoLk2jfLZGMl9SedXlPF4TjYv5+v6TSwifGco+
	 ZLYO+ntZ6x4rcoyX3JKVO62uPGgkYgPcXAXwT9gI06qpG0dKwLa1Qjj05Sovm6xd5PUza
	 yY8RAGosZVIsiXNxWb8boL/VUO+rYfFpk6ry+c+5HhN7Zc1y3BADIHp1orNOJOvCrQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
	b=hoZiMGrWx+xkmO6tUPulVsPKkrwwD/C+XpmYlt2GpYwil84oWrQ1KHmALg2Yv0LRoqSZ
	 lllzKRHckImrU0iwgyfxfw9Z5N6tODV+4VON2PSsNDQG2jg3Zb52uuBfZhS8Xtb7LKqDE
	 JRiusgBkSwmS5TVosJHWp2PnBXlqi/LS7dMQ/AhzZg2uTYe4BOX0Ix63/Sc4mSyHzbkGe
	 hun8p6kC2J28bRd1YzbzUziIF6xFkStBxuSIb2V9OhIOu6Yvu7imvv/Qgv4JsjzdKeskR
	 ydBTYf9TXPlAlA8hFnRwTLSbHoAaK2GHz23oXHesfcS/s+caBRw+iuuRaECedxxat2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNgxmr2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9E9606A31D
	for <nvdimm@lists.linux.dev>; Thu, 17 Dec 2026 06:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNgxmr2m
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56020306a65so169331cf.1
        for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 22:27:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488842; cv=none;
        d=google.com; s=arc-20260327;
        b=D6c5bnacV8od0wYImMNgyQ2D/G8RbjaXhuU4rtlmFLA1a8QiBS1LI6AX9G1+iqe42Z
         /KVKeLkOnL0zGby7lmLQ+fo+4QyqPTY/aTDbq/Q1XDnvLYe7f/kxq/6u9m4HYfUNF/l8
         J8ObWsZk69z8TmNcxinBfCYs5hTtxhpHqVfZ72YitH6mwyRSVgjUxVWoV7LONcYhhYw5
         wNHwVsfW4Hb96YM5Ptij1p/a2jQyzhQJTGGx2rgj5q5TIgX4vY8JWKHxwd4JS8T9RpM1
         T1t6ZO8wDfDpS0Q26KElhE1QBbaAc9yVfueQWiUq6Rods/HhggnNdxmE9FznUKyssilr
         24gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        fh=HyzjcZ5hF+4Fjw8p+J9vJClm//kGiYkkb0pDWDW4ZKA=;
        b=DhH2/06B1lMUxasa6F3EQiMoAYf3Fxc8HHkFRC7Kpz0gow1yJ9U/WoBKN8YL2/jszr
         Jb7N4rABiW2hgzZS1Idiz7CIcZx71g43e9TNYEOXD5y2ENqimH3mkj2BAbRxI8qXq0Pk
         YNhSCRpcUp7rAsSDlNJghHgYAVKtypqS7Bk6Nv5B+Q5+dwIJElaQB6ZYMrnhC3utXece
         mgh+zR6j7IpTbgNz4cOk+YQM+IJG+rLqlagmkU+25WJmQ9FHroRtp1REmfrnW+Pg6QTx
         O4kHsky32gmoXW9O+CroNjJPSZg4T+3wSNN/aIy5tkVVKaXzwQ7IRWso7JuT36YoISgk
         n5QQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488842; x=1798093642; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        b=KNgxmr2mQa0mlRXtOLgEbdfvYKW37Kqykctb/FIss0gWrnL2MlEGq4Zr6uVaZ8TvOy
         v/kaxXNImuNZXmu2c3BspbBsnipS2vMaLbZxAANX8AyN4iLE9V9Q3DiZBBA077v8THuJ
         CHsUPktmAdi6vfZtIPuaf5Xbk651lMOq6xDNiB7+D2VdvYh2Lut2s+igehCiM/3z6ILq
         +SpLD9cdRwNzHT/p/NFZHuowIPLotOJp38Z4K0yEo+I3eZUl2Bq3/7IMLSoogYX1J3pD
         s2Ex1NGL/vTPesM3QMi3S9sosF2jMsHpbgwy8vd7sAbGeHnUYXFmA9nVU/DmuVFoo3gZ
         4Tyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488842; x=1798093642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        b=J1dyGwRfS59JsErqRHKNWXJptcH4O48/WwzFEeBhFhYuRBVaNjUiUKyF5Dpb94P+As
         cRIYhsWviQvdmBCuZv+JtMf3HJ0PX8TwvnKm0ABKuLztdYs79IvOyQ2FIQv12+AGlGRJ
         oP/Ca9P6guZNq9EHnJr2TOjOhU8VJVOiBYezNtkGXUbAjOYbU9DtSwuUlKo4Yb6XD0NL
         wJqm7wxMqlPFbsvEulWt2WB42SqLYSfYQG10xBjoMnzK8nbRear+sVNQ/VCLiglT12ij
         toghrma35VWM2VqDd+fnqzyuXNEqkrk5obFb855sjo7Cpt0NgHkUK0Kw0MxQYD1xezaV
         d8EA==
X-Forwarded-Encrypted: i=1; AL+hErFH1XlM+ZmrFT5hm++r/OzuKWA4eko7TiL8ioYPWioEQGtaND9mpNt16slAKfTt9tNIBsuOafk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFZHaqbvJiUVHCZxg6oglGTyiILirxSNZBe93SwE9yNrCgmp1aH
	CIN2II2VahtuKAGsjCl43NUKhDww4Qbd9QEKyUCW+YLaR6dgO0wgXkOMA3vTOuyttRokVn4Qis4
	iyYkEotmoNKc5IbkUKMeJOjAXZaEuuIbEC4DhqTo5
X-Gm-Gg: AZFdTZeBtBVuPqHTqaE5SYbxTi+1Ed9Z6JZh9Ukk4P8zA4tuJiFS1Zqa9rXv5wXlW3m
	4AG1QaSyntbTFOOI7Ow7ndJQk9KwglEgwrZvqiLzX8mqMCJINgzcHWy38rTtxlGNRRnWMLAwwth
	LCd0PNfi+qzl+WrevY0OXq1bKxk8JlFbbWqlefJaz7WcNZxzCNX+WmqHMQMOoQ8pLfg0lGdQo4P
	xgPqHpKG/c+suyH1DSFmOhoOwO6kbadKF+rYgf7qBwOnksZDm//DDjKRO+HyGV4CGFmz5unEemI
	mkCWEVQB5MvyNPsS7Kp9CjsU0/DK1fdcQjD97R+Ft34+62LqSZoj2OliCMVvuz6OrFsZAj3tqwA
	0DI6XRt19/3gQ7aIxbFTLfGfsiz2YwTA1OHP0ur0B8hD1Jeu7+y6pzh+lkz7fNcE22rM8gwEmH4
	8kDpfeuQLVS2FG5ciC7dr2jPAppzbetijwj1MQ+XSSK6m3JZ1CKZoiSM4jvjs8ASGCVcbP
X-Received: by 2002:a05:622a:5592:b0:560:2907:1a80 with SMTP id
 d75a77b69052e-5604a1c03d2mr7489861cf.8.1797488841892; Wed, 16 Dec 2026
 22:27:21 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-6-souravpanda@google.com> <sashiko-outbox-269889@kernel.org>
In-Reply-To: <sashiko-outbox-269889@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:27:10 -0800
X-Gm-Features: Aa3M54orp5QOt8cXYMSLfbyz80qV50ZkBHz-7r9iUZnkxdxb27Geko1w64Ont68
Message-ID: <CANruzcQFt3U5emrAM5fDN840sO7Jdp6iR5A4uJrJO7TysKSnYQ@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: sashiko-reviews@lists.linux.dev
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] vfs: vfs_fallocate() enforces hosting fs s_maxbytes on
>   character devices
> --
>
> commit 6d13bf4529f92542a200a3e47ccb0d1a3df67cb7
> Author: Sourav Panda <souravpanda@google.com>
>
> vfs: allow fallocate() on character devices
>
> This commit allows character devices to pass the file type check in
> vfs_fallocate() so drivers such as device-dax can implement ->fallocate()=
.
>
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..95ae2d2c1f075 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff=
_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !S_ISCHR(inode->i_mode))
> >               return -ENODEV;
> >
> >       /* Check for wraparound */
>
> [Severity: Medium]
> Should vfs_fallocate() enforce inode->i_sb->s_maxbytes on character
> devices?
>
> Right after this check, vfs_fallocate() rejects requests where offset + l=
en
> exceeds inode->i_sb->s_maxbytes with -EFBIG.  For a character device node=
,
> file_inode(file)->i_sb is the hosting filesystem's superblock rather than
> the device itself, even in drivers like dax_open() that redirect f_mappin=
g.
>
> If a device-dax node lives on a filesystem with a smaller s_maxbytes (suc=
h
> as 1 KiB-block ext2), mmap() still allows mapping above that limit via
> file_mmap_size_max(), but madvise(MADV_REMOVE) or fallocate() on those
> ranges will fail with -EFBIG before reaching the driver.
>
> Character devices without ->fallocate() will also return -EFBIG instead o=
f
> -EOPNOTSUPP for offsets past the hosting filesystem's s_maxbytes.
>
> Restricting the s_maxbytes check to regular files would leave device
> capacity checks to the driver.

That no longer applies in upcoming v2.  Following Christian's review
it goes back to letting through only character devices that implement
fallocate(), so the others get -ENODEV before this check. See:

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.28=
26328-1-souravpanda@google.com?part=3D5
