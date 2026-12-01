Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150241;
	b=RcDWfxp1AsYIM5j2Zeydq/wsFCFdk2/8pPIo00E1Imb7LA6KbTzw5rxW5K38sIsrgaUQ
	 lraBumHV1veLFhZGoFCgs1R6mBLoeJyczAyHZZEUUcQ5di5QhjWlTmRH9NCAxMMFluoiY
	 rheBFuEnGV2prh/bBPQyys6s6vPj93xCS/FIgHPn89NSKsfCUcV/CoJ1BdBf214xdeSvo
	 QsM2zUcZAzLesZ5zYkIisJqfjyzUFs1CG84gw3fyIJtABpxb8O9H2DIBM+go3v/sopPT0
	 9aAt8wgVxcJixXh+pkL1YPmr97U8iG6xaQ/pW0EAthshuVQ4nfBWbv+nFg1ALN3pQ0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=SoBRF4Rql2VyKPHSeNXV9FXSZUDsCUJBT+YBdIb345s=;
	b=kPQ8svYIdTyjr2/8qa/BizDmZM2LzmMDOSW9LGdAvy71NFfYQblSZQA6tf0dH62vrBlL
	 rx57bPyOKynNfYVi3T8HAx+Z9NWh+oKnoI4zCCfD78T7V43AYrO+sC5QzulmjUb8S+4og
	 DRHkRVnu5V2upBpTbeW8XkHnPqFhwOfWMpoLFVqpCebOvp639rkGiYI29emh1RwrgEHCY
	 jizzOBpNTkWJzW0GiYyCAYKCvgZyOMVFo+4FeExOTYcGpd9B9UHynEN9BmogrZMsi+HnJ
	 UZg8cVP9W55IHWUUu/ZXM2Mrdqs5bm0mutt3RSmO6ybs7J17qK2xugvnWTvScu9nUqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=FrXEl1qm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136D6606A32F
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 18:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 136D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=FrXEl1qm
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so6244887eec.1
        for <nvdimm@lists.linux.dev>; Tue, 01 Dec 2026 10:37:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150240; cv=none;
        d=google.com; s=arc-20260327;
        b=TtJkMCWlJbx8VqKnpFTlvd94Q+pyAQaew3rueFTQ2mqZmjQUljsHBvD1A4gNr9v5g/
         xEQWckFMJhWa5THHAOU+yV/CTf1NZE7BR8iBdvIspNasHlISnlrEE4+evo5E9SvnwSl3
         YIgzxuER+o94VTS0UBDCde6Cy/YEjocLzjyzxwgWDLYsGQhbo+mdNIS1W8lqmYJNdG41
         MUsxqIGXPLChD53TRnvHQOYa1TdpQYI9hrHhU+pKFl10ri0paopmkUA630ZJxBuicBCF
         JhZ86nUYaO8TY8V9gsE3eocUvs2nEP456Vw8vGrdy6OFmZG8Eg4YttdqXZnSP9W3Gwmk
         8lWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SoBRF4Rql2VyKPHSeNXV9FXSZUDsCUJBT+YBdIb345s=;
        fh=m74ElSqHazzSng+Mltoi5J3j8qED2+GBqGz/HsIcJkA=;
        b=h5r5180nfCji50pA9BUidIvs0p1KQj+y+KNBgVwquSAdgcPtlfn6woYEqC/QSl/MAQ
         vDKI2Tn4bGrOfOiy3s8wLWFARktWrgv/28Hzn7gwawLDDid66Wz1X2yJBUBD4SgsiBKU
         wh8/ogHKo4z/xRIU7B4ZCFGDAXlZkoF3BBkwpkpn22SROD6C5YIGacQ5FQdgS1JbeCvu
         Ez5j2VEpMj4kZS448264IjTeL4hYgUmc542D8U1r46Tq1xi4Rhydd8CP+i1dC/CU1V5q
         lVvWQ6jaP1hVL8Yy6m4hapW+J37BaV7mXSGNrSWkzPrrIumi8IIe+XofqXFmiIedxbVz
         HP+A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796150240; x=1796755040; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SoBRF4Rql2VyKPHSeNXV9FXSZUDsCUJBT+YBdIb345s=;
        b=FrXEl1qmzffP0u9PUKoshO7Q4oknKj3ncW4ML58x0gs2pPwKzBrn5LhDXOQ33HRBr+
         SciIiFJm4Vw1yVVhIefDBMQQgYRe4/QGe461Q77AP6WNDgqw33jHfVtXB4LL/xYZWWop
         +5T/OG2D/oEsG3knlZLgzF+AOshjbxb2gkBW1V2FWpR6P7t0chMFJODYxuNtjXEte6te
         SsB/u5Lt1U/+qwIDMQrP5LWEJ6Z5NMPGynPSdWWVf9Hm/0mAxmqXLpc614F2SdygjeiZ
         Za/2DZzL7r+s9jtdySN32GrJk3r44xcbjwjNbs4p1LpE7bM+rudNU74ZN3wv0Devqbv2
         MKog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150240; x=1796755040;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoBRF4Rql2VyKPHSeNXV9FXSZUDsCUJBT+YBdIb345s=;
        b=WpKzdE2c5S+zdwDMSNpS3isALvCBaE5jeKCRuwr2XrWis8PJ//AgXhEQzgqK6SQKcX
         OwY6K0whb/3xFtwsbpN2dmaGnfxdjIbb23G9qtop18lVe2UUCNGhiE6tvrHljRG7YyFj
         1Dhih69M9HyUMt2y7tbZe5eeipqS3YPDEOVazX/3/Q2sPHCPbShkhY1PIzrpagCAe6gI
         ASy+qU84DsBKM+afXOiVYvb3gk6dspY0Y7XM1n1z6KdWF8+WkOKr5nIXxKUQElsKuJC4
         PuS8+SiNiRoxTcLyBpY0mgcjAPOilam3OTyKZPXJNnfUd6eGfZU8MmeNkjZ4FUnYIGHW
         jVCA==
X-Gm-Message-State: APuU4Z8AZHmbOWkKiYKuHh5QpC45Pn6iUZZhHv1UoWg6e0Gdv/tIvTwi
	11vPBJ31RA4f9ZHvCQzfivg4K8JDRh8ykuWqNsdOgqf5sDXl4Y5s2/fSNlXGFCrw+Af77vRn6rb
	7/fhN+Ew3ABVOo+cr07UyTLjFnJrc8U0V77SGhRTzivp9pKFM+9LexLSLsKhK
X-Gm-Gg: AZFdTZc90QaFe7N+fI02bchsnPOhcUvoudXGZ1HhKyHKd4dAzAjUObIWM98VMePP48l
	5NEH0ofbpFa7HIPhbi25Jzn/dOg/LhF0208YWR/laBYTykIO70xW9lE3Qvq0NaWOYHcvcjUCmy/
	ale8kKu4VQ51APFMXCGNy68b4AO/G8FfMI5PLn8WHdyIu9th1VFETGjv5Go2ZiaVhSCU3aMq/0w
	VBP54lW2NxI7cIusXJfbRQXT8peyISjgW4spjVucaINhHTasBbLCDlSHmXaZAV07DMEECf5q+V0
	6DmjixMswTV8vCcScYKyRNXEXhuZsc7O5fprfxOUrhZcRDw0G+XUSolbX1B2n4/2JXKzcqmbcg2
	yQYhFMe56PCe0XFZnV7y6YW4H83sHSABXtzyucHE=
X-Received: by 2002:a05:7301:c005:b0:386:a0c0:5e59 with SMTP id
 5a478bee46e88-386a0c0757fmr35278245eec.20.1796150239826; Tue, 01 Dec 2026
 10:37:19 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201174324.5991-1-amit@modal.com> <20261201174324.5991-3-amit@modal.com>
 <sashiko-outbox-243923@kernel.org>
In-Reply-To: <sashiko-outbox-243923@kernel.org>
From: Amit Prasad <amit@modal.com>
Date: Tue, 1 Dec 2026 13:37:08 -0500
X-Gm-Features: Aa3M54qex7WZP1wjFO2kxWMuF5A3L57O3V6ysYLd-Kuirtugjs5avCnqUAV5IJg
Message-ID: <CAOZ=hg5DFhiVPL7PUoq0rPWG3XaHO7WdZJoaFLfGATybgza7ig@mail.gmail.com>
Subject: Re: [PATCH 2/2] fsdax: iterate over short dax_direct_access() ranges
To: sashiko-reviews@lists.linux.dev
Cc: nvdimm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:00=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> [Severity: Critical]
> This problem wasn't introduced by this patch, but can [1] clamping
> len to min(smap->length, dmap->length) instead of the remaining bytes in
> each extent cause memcmp() to read past the end of the extent?

My understanding is that pos1/2 never starts partway into an extent
as every iomap_iter() call asks the filesystem for a new mapping at the
current position, the offset is block-aligned, and XFS (the only caller)
trims mappings to start at the block that holds pos. In other words,
smap->offset =3D=3D pos1 and dmap->offset =3D=3D pos2 on every call.

This is probably best addressed in a separate patch.

Amit
