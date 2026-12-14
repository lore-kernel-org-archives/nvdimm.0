Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272308;
	b=HMW2n+rvIQqIBpsU4FQH9Oghh7im54mBMm+1Ujw0MV9FBTRN0K4Dglgw6M4XIBNsh2lV
	 1KW3hapUapwQdv3qOwhvuNlvtTPt3BfziFz/gXYvi5nq5jwr2u0cBLR28N9rSt5ndXpBx
	 aIHuRg3c5fg1ycz8LUDrX0Xhn7KeVjtGWA5tLGYFzpLGLVtvyRiNezytyssJmPFh/82Hu
	 BI0qphRkgKN65BwYE/ccGaEJvu9FRHWD02vxKm2LnvwALrLd1sULamNWAOFvwzyaeHSuP
	 wcc0j8XLbPyNZbeBXhiktYL8NOoThwpDXVDz6LwsE8xlwXEfSEn9LXtq3nNdlerXaXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
	b=HanKv+KVYQm+ei7b6SrD4+TDQck23eSNVgtgmtsMQI5OZ4XdOa+ZpntHWDNWfYPwDWdj
	 +xyvbwuTG5ZD97vliEcGWbxhaOzHcuL04NsawHS/st1+Wd4DJtdPjxkf/jInEXasAk98a
	 tht42d0V5HYKidGkZ0KyTVuIx86a2Ws45qGDlu240lhX5GMEcX12K5lqpBWamfu+40zs8
	 Pxwiyy8EgKh0sQ2z7nR5/7RgXVp67dUDdDEqV5f3CoO9265gmlX3T/6F2NGA4ctCY1ysG
	 pbLx3VxbQELMF+6joFr5uOuwHTC8+7z6z6poOIWjlx7ZRkzW7vN5iJ5LR9086KN0c+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a+83gan0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFDD606A322
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 18:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFDD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a+83gan0
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55c7445cf85so10511cf.1
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 10:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272307; cv=none;
        d=google.com; s=arc-20260327;
        b=C2X6edANqefmZcgPoFPShuuRsn9kPRRvbYPuBq7rw4vf4wTO5MlhhQa9i6eWcFPPKv
         ptmG81IBCMUK3xrqClfsB+u2D9IO7tQ8iRaZy0VOi418liGhQjmq0l3+x4q63wg8pvEQ
         ruqMqvao5MknYn3ioirFIGIkOx//n96HzVZWgvQwf/fQ6BrrNjH/t0nSb9fRTS0X360T
         1b5onTyubfAEyL+op9pBdywFJQ/zNuSzy8u3LXM0uUzr+tdYtJutf0VJgjb1s4E5w6pC
         wHFVmMJeRkaKNeOHOtzJhXd/IfK5cPlRCfAMp+8aL+GlfUyBeqH/kPaxZlHlnNgE+0PD
         Bq2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        fh=6hJuIlKcFtbO3rHtRV12dNSlOfBF1zpyfdyZgidSexs=;
        b=MGSeJk0oQMPoy6gH31PAuHS/SPRFrOv+nrlF+sKLHuae0Ui9mU4WXCyeaT5GqTJQw8
         v4FCKVsgMc2u+WdDGM1ZiQljZ+2KGhfdfgV0qsKf5b03HMse1j9CmuJwM/GsXlMdrx24
         TF2wP6fJz7eFk0lHIQ/3guHhBYst1Ph5rt0g7CrIpgFSMVKjoTySnHl1lX3nOPseOM1F
         3lP5CSoBb6+iLZwU0aYvY0iM0u0D6LwXCfBXmp8nsbkaWi6bdy/oGkV7L8fVDUuY64SI
         rbv8yEjX5nH3t5nmyA32LoVtJiQolBCb9KczZM/X09vzR1XwiUoEqWkkbeioYC+vs7AL
         hliA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272307; x=1797877107; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=a+83gan0xioeQZrRUnAhUmZjj1qY9Bjx3sn4gBp9ARN6kvWcqDc1AjKq/Itfm4khEz
         k8/v6V+NNHX9D/irWnr3j0ZFRmcIUeNwdmBF80zbX100SfpT0VqpQFHW9agvkIDpF17V
         ep1KHyNlybDRVXAdAEhV4PeMc0vweN/cIs0LHE4rIfExoLqJo9HWOM59Z+v56Qza6p3n
         RNbX6d/4jT2F4/yeTaOFsA+Fy2iDPKARnPUIhGdSYQEIYlvJ2tGStnWpAVitR3RuWRj4
         v/h+ceLjlhHwX5Qqp7+UlBUAIkWjbnsHqb9vS3kWhXpBvAYTpWJB9c08A3nm5UT7fYtL
         Rfjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272307; x=1797877107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=KRG/xQ6hZv51ZPQDS3CaV0ujAlOScan4tBDZhZbfWKfTkTwsHzzxSFw2CfBzeqsj8G
         yhfhrJQs++sb6LEOPa3E1QXulW/wgyTl5Vls8XXI7REVXFi88BSzBrx4T9NJDBkVPJbk
         O7LhbPwc9/q34H8nFAgzlXZgePLxGntOCdD+CAJmYod45zinY/SoI2FL3nI1JA6YY8+h
         EcrogGH7BLpyRkQev7neHOodmQNuU03IxldB01L3+OgQ0r2FAk9kzxwwUTC69173lcDp
         jh9D9wghYf9D7aRCgEpiYdTq95mv5RLyJNtyNqUtCyiOeO7o6gjypyUm1GnNANXBNLAR
         ifXQ==
X-Forwarded-Encrypted: i=1; AL+hErFEHvVoZParC5tDUKskisngN/nZvUkbNHUZ0WWg6SKU9s+yqvAj0FJN9iV3IW2Uuqzz2B58Aa4=@lists.linux.dev
X-Gm-Message-State: APuU4Z++EdIsKz8N/Adc0sJcjeD94mqe3wPasN2M3g0DZQWKnZana/yW
	G57ravF/SYE2L9IG3/wQEXmGjYYEkrQfyiZJvtiIhqdQAKx12KTZr9xHr+Upjz9qXYQiUQ5vms4
	fiQp0tNtG0R66hirTMQAn1mvNELfgkSEwVH1wveLL
X-Gm-Gg: AZFdTZfalg3wjoq0lxatiluh3vNn1863RI/QwHA0ouaXvNNwtaQsGVViEpePFghNViZ
	iI/6jfNmJ66PHCMGLrqCRi+cb2PXZd5YcyfZKNY0Zh+uNZLAYFp38eTuh7XVA/sFR9SGQ9fx6Lu
	wNx5RdT9d3LVON6AwY+bR+R0DJE9qDWL/G5Fi3vPXvoNTyg65aCWquhbsw6nuwS8yIEv8pWZORv
	oPqImHh1gch9O75PHNSgzOvW0HJJ4TvUE8Hpzg6b50lngm8FWYDVnGTH5drAQyvfuKvdwiE51lg
	4eOuhSs5AsPe+kGZUrGBqogKeH+81uhVwk7ud7f+orztzOMUktanPiCQaO3vEvMUqt6jdVD8LZt
	w8sDjHIYGMFB9imkl/V+UzJk9G+Qg7ZGp3UAEftYwHENbxCLp4dkgS/7F30W4UuJocll4g3JZ/3
	RkLI2NysU/UxCpobZrPI3fEnZQ7Kf1e1LvkLpPDyfDwvMx1yM=
X-Received: by 2002:a05:622a:2516:b0:534:313:9b4e with SMTP id
 d75a77b69052e-5602f37f410mr121191cf.5.1797272306312; Mon, 14 Dec 2026
 10:18:26 -0800 (PST)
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
 <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com> <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
In-Reply-To: <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:18:15 -0800
X-Gm-Features: Aa3M54qU0SJax-iiARVMTNrJ95TjJzyWW9RUB9VjDdMaG4o3iqsgPsjUC90ay74
Message-ID: <CANruzcRKnGVyHQ+A_hKrvOSstpTALKveT0Z+-_R7=pLREQAyTA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, djbw@kernel.org, vishal.l.verma@intel.com, 
	dave.jiang@intel.com, alison.schofield@intel.com, 
	pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, iweiny@kernel.org, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:38=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Mon, Nov 30, 2026 at 10:08:28AM -0800, Sourav Panda wrote:
> > I was trying to keep the errno unchanged for existing character
> > devices, but being consistent with block devices makes more sense.
>
> I'd keep what you had. I'd rather not change the error for all other
> character devices. EOPNOTSUPP might cause userspace to "emulate it" and
> that makes no sense for e.g., a tty.

Gotcha! I just posted v1 yesterday; it diverges from your comment
here, so I will fix that in v2.

https://lore.kernel.org/linux-mm/20261214030448.2826328-6-souravpanda@googl=
e.com/
