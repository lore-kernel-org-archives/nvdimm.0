Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150064;
	b=pU8Z8FtHbTVG82FEhbMPj0OublntgZkwvWTLbWhzFspKlp6346BbG/FmY5xg3aSsK5Ve
	 T+USe7yfwRJ8nnOz0xUZbGw4Je5j95lYSC5XViqGsCF7XNioqvChp7ANkVgovSq3IAs+2
	 naFOw8G3qAq+ldy/Hi2WUUlll+Ozn41Lr+PpYgZ3H7rmhkRJZwirlz/7D7vZipAIC/7lE
	 /GRdGRxMTaImh7js0G2JVozKHvSRCVURBKSYuOeXWfKgyl79/5iDYirF7GZTZq/LRQE4T
	 4od6+Xz5IDIqiAfpPP773l0UfZvevkwQxHE3ka7XAHSwhHDFk1/FBZDZZOTLSIvl+kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
	b=P7NPM4VKqsRh7QoTUHITOg4L8HQiifs6+NFvGuYyjm6ODNLFvzPFIQ2+HdsJS81HveFU
	 8JCE1Lx29A3vVKCAE/q0kx2NPtP36EwBOqsINA3k0k3/Z9HsqdLYlw1pchxpN/aend63M
	 WRgRMxQ2wb7j+yodP3tIwaovR4Mmu7LQjMjUQnNfog1u+su80N+XE+xoaWOwse++PXJNv
	 EgmaXkG7gaaLbtT4U3xXxHcgjbDm4LyOjqAvnQbUhbCru/uynoAj0M1IveTiEPTLZvXON
	 9Sr+3oKrCs2tPa7AOf1DafZntDnFv5y36Bu6c4IyZTn+dOYugz+lqWRG7l57YLbZl/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSX8k5pI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815E7606A329
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 18:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSX8k5pI
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-54492d8a988so7971cf.0
        for <nvdimm@lists.linux.dev>; Tue, 01 Dec 2026 10:34:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150063; cv=none;
        d=google.com; s=arc-20260327;
        b=eFNF5gd4SQQ1xB/rOQuBfrxO/yDLHla/tddqyuKOW/ZOOUo967POn+A1EPmcvIzhfE
         6eED9k2UuM2QOWQrPPx/HWz7KGtJwZVk/96XNZK7J30vJb9spIlfI2kQ/Vz4ZDliEGuY
         mMqSFP79lgL13bk8AJ6nAROGhB0i1rBFDABAMwVZxeAbHBLQ5w3a1dIjWMZtwb+yc81k
         I04Qu6EHOwJa0UsMSr3OXjF5xZiFtpPAbLl44CzIEwi/sXnDZReObWKPhFFDxlmgVbaZ
         MRN83bvfm3Liez5IAlBoMUDS5HZaFC0gioYMh6J0roFYEoymksp9WjykxC7AM3lKYFOy
         e79Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        fh=HEfgkod6S0WC5uxrSm5TlCBCwByIMZp2jjlLkJiGmRE=;
        b=ohWuereKMZ96rWABcNFxRBnx1t7YUZ12zOmxX4R/bardSlltEhpcNSur0Zm7oci3fr
         NdUwZkYmf4B1lFlphXJPF9ipZIShnV0MEJs2tHWMoAxN7zwZVvAWEYtXO3zn/YpmJpj+
         JAVLT2RS8oDkq4OmqMF5e6w3jpf4atU3tkFEt/zdGijvYE+B5ChiceH9mmvf1hYEj5SG
         LHE1XsOM14RCW0AX1LyxPTXEhaEcTD0DQKg0ZrQ9cP2mop81g/9cH64nGxuAZgi+LbDt
         UXdmWu3sA3fRBmtL/3bB7idQCz5PxHwFnlESdCMYCNHmr9YQTehX5rqTqDhrTJY5R4W1
         kzIw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796150063; x=1796754863; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        b=hSX8k5pIA8RtkT21HMQiq7sW2+vOD+au5T5Fu5aLTs2hIbKwKWGIvWU63yWtsEA2G7
         HfQcyrHedjlU7EU/g/7Lla5HfgoiHm+4NabarxjYvQvlReGTTv+mPdRLY43Wz1yzsByJ
         lzcB9Nl/7SCzC24kmq+Cy0H5j9097GZ8sw5S6ZmbCcRX0ld4G7eB3TUpGA6cwFRAZFN9
         lxLw0J2xsydQrtauECE2bgOx7XzaPnk46z0nWc9t2tB2ZJH7jm3aIptNzUH10CiZTuYF
         KOC2mWeTUriz4Cf5ajXoNQHcW6LV4xssEfzi0gco/pji9bGtk4TncSbgAOXl0Oa7/qhn
         ArKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150063; x=1796754863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        b=CBnclCcGlikPObOruKw2NGW1c9U9I8gHXxLXh41nipjKe79XXBRnno/0gpt+Eq2+U4
         oOYITEdnrT1cT5Pizy+An8uvsdaFI8Z08qbDmeHUJq+3iAxel4m5Hd3Xo1CCL/+kpvxO
         kYgQe4csGpoxdEdcBAMrNBHZDyj72L0i+BIvpYn4BrLBBK11cPJfMzwFCztxUBFabams
         Ihe/eMdwKUq4+xOXvisSOr2LxIOjqns2HPDwhOSeh42v00oqRU9Mzp7bh4IzDcXyBlyL
         wpfkuqpywiBL5KsFcL/NmGUpmxRNmTWD7BuCtwnqHbTlAAscsSgyulCt3jE+iEhunLs2
         DJ8g==
X-Forwarded-Encrypted: i=1; AL+hErHdBcu3DMZw1Heh2s+cZnNC6HmMMnsZcDm0te1dNxoDnSAatc7bT6hzfwJ+GCI7hMyA76/KEZ0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+ixBco8hONyYOMb9C5ubuNoIK1fZoog8p9zdVYOHW+WVd9KURF
	gmV2G+Md4k7HLOVa8N4rhEVHGcd6nG4pwEU04Jv0z9ObHQm51UAaDE4zyCpjQ2Kxp2wFYkPD3Ew
	z1OOjiS0+mAlYKdXCyJ8YqGCqtT3NlGuqr4U4p/9t
X-Gm-Gg: AZFdTZcyGAWXmhUBk1q/rfHR+huU6kgOtI5xHnHQtuwnM80miWYWYrqqAP8xKPWDHEE
	e03bJ7NUEz/qqObl5muNkbOLcHZq0QT5GREd1haavx7lSNMX2Iego/gGKmcYCcyFgy/aQKxGX9t
	Xq1rqVAXgt3+F253HLczkW0p8sHPYKLYo3DvE7y1AY43YH738Cs+wDiwi8/GwA59J9/oQTsGLv+
	WH18yWfuyj81fTxIHKuty2IL3224A3Kl80wXpLB9Qk937G+oErn1mbGUBHhS+SR87m2afDGVzM+
	RBk9jU8ZzD80c0vxqeDzxiotKNk6TjVLS5O/j50ayRuNZfCceKTI1X6I2faGpndthcpzXNmjgPz
	hAsJQE8AgcvZK3wXSlInUKLrXRZg8I/Mmxr/0iumgd9ltjbq+ZrK/taQ5InGJIwEx8FN3LtPcFJ
	wp4mAJ0jOYJzY7c2TeQXLkeE0oOQ==
X-Received: by 2002:a05:622a:2303:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-55d88ff9f2emr104377501cf.7.1796150062069; Tue, 01 Dec 2026
 10:34:22 -0800 (PST)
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
 <20261130012354.1894611-6-souravpanda@google.com> <sashiko-outbox-242330@kernel.org>
In-Reply-To: <sashiko-outbox-242330@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Tue, 1 Dec 2026 10:34:10 -0800
X-Gm-Features: Aa3M54qO2AtIw6rEKcvMoNp24_6HcLpRR_li3LNeB9vV3iDi8fiq7D62MFs8naY
Message-ID: <CANruzcQyDhNbeKoWigY9yTJWFzDJhSHmwbb_hffQu-Azhw3Dhg@mail.gmail.com>
Subject: Re: [RFC PATCH 5/5] selftests/dax: add devdax_discard tests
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

On Mon, Nov 30, 2026 at 5:24=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/dax: daxdev() defaults to /dev/dax0.0 without
>   operator opt-in
> --
>
> commit 1e1297c97ec7f971120dea46ce76c41dea821f58
> Author: Sourav Panda <souravpanda@google.com>
>
> selftests/dax: add devdax_discard tests
>
> This commit adds a kselftest for fallocate() hole punching and
> madvise(MADV_REMOVE) discard on device-dax instances.
>
> > diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testi=
ng/selftests/dax/devdax_discard.c
> > new file mode 100644
> > index 0000000000000..4fae31b186d8d
> > --- /dev/null
> > +++ b/tools/testing/selftests/dax/devdax_discard.c
> > @@ -0,0 +1,250 @@
>
> [ ... ]
>
> > +#define DEFAULT_DAXDEV       "/dev/dax0.0"
> > +#define DISCARD              (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SI=
ZE)
> > +
> > +static const char *daxdev(void)
> > +{
> > +     const char *p =3D getenv("DAXDEV");
> > +
> > +     return p && *p ? p : DEFAULT_DAXDEV;
> > +}
>
> [Severity: Medium]
> Should daxdev() skip when DAXDEV is unset instead of defaulting to
> /dev/dax0.0?
>
> Because devdax_discard is registered in TEST_GEN_PROGS, a default kselfte=
st
> run executes it automatically, and discard_reads_zero and
> close_preserves_data overwrite and punch holes at offset 0 of /dev/dax0.0
> without saving or restoring existing persistent memory contents.  The sib=
ling
> test tools/testing/selftests/dax/dax-kmem-hotplug.sh skips unless the ope=
rator
> explicitly opts in via DAX_KMEM_TEST_DEV for this reason.
>

v1 will have this fixed

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130012354.18=
94611-1-souravpanda@google.com?part=3D5
