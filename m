Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637742;
	b=Z8kKw2d5RT8YS1bKNSd8avszLw0pmKJZrvjuOpjBf33AgREez0s7XvRw5BleIvujaWoU
	 zj2KFm+4ORa8fSBrNrW9zvoMurAnQ3U7c4V2gVObOaO7JyzBNTxOu8TwFN7/aZWcPDQcV
	 MjaPbxcbh9tPbQOEpdpDPRPu1UXg1Ky9bkvqGSYqd8FhsiYtq7IbITIetc/qHjCt4RCo5
	 meKsMpVA2EyDhZGXnoEAYzjv3CofELq4Lg3Y64q4MMDhDifXKWp468zl6vQRKl/2fgSlU
	 hthjHYbzf4mzBTOtWYNNKc+wgCAF+wYsLt9GHFXFE79agm0aRIo870KRT1Ml1EcwaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7h0mRf2PunK+aod//PZt2DjHfL7Imd4zBikdg2npUkY=;
	b=mke7GhUYqHvWpViUKbkMskXJB35RDQU/jHQXktGYsb9LrDArmjGkExaeEEABPW1Ahulf
	 Cx73dauX+wpLO38MZQfWInXHgltAqbzk1FDZlep0b3CrxEIhA0j5QM7d3jootYsz17w6g
	 c0VFyz2AaNfFp5HxtznWQHaflIoZskiPsWIRlLo9gPKsWuVFUKaTk8jT4LuF9jIZVvED7
	 iUuxHwl5ngS1qz/ptE3MYh5bI4+nHFkMY5ULZba14oOKk5QfxYftkmdTHmNwBOlJr4nyy
	 2UqRFNZbESyOFa0EMX4xU2Kncpe1gOtZwPAvj0ZkvbYCp8YHDKMstSNib97I+4Ecn9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MC5hqyqG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DA8606A683;
	Wed, 30 Dec 2026 13:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MC5hqyqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78A901F000DA;
	Wed, 30 Dec 2026 13:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637742;
	bh=7h0mRf2PunK+aod//PZt2DjHfL7Imd4zBikdg2npUkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MC5hqyqGbFGAsB2po+kCGQmiCVDRdAE+srtZCpJ2/0abETKdyxRiZQQ6E1AcJL8T0
	 tNK8AJDtIeM8OhOAnbkGzJUMjEsARnK1+a/kRpdiNSsigRd9R1sgoA+LIVFBqAr7Vo
	 RlwhQO3l33MYMiOHOfDsQRH5JpSlG13g9C2oWy6WIFwWJgkil08FCvFaYffK5AcXjm
	 sjRDU3F2NkFaSkF65yHaggV8EQa2bkmAHNg4u6fxI/k2HGhmxccz6eZuFoAXJ0a7B3
	 3K7VBYJDybSG5pS79GtPutNqpBNa495cFnU1wsYQlqpre/8DToKNcpfQQgJEEvhoUY
	 JKZmb/dJpo1SQ==
Message-ID: <sashiko-outbox-292879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/25] badblocks: initialize unacked_exist and changed
 in __badblocks_init()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Coly Li" <colyli@fygo.io>, linux-raid@vger.kernel.org, nvdimm@lists.linux.dev
Cc: yukuai@fygo.io
In-Reply-To: <20261229133343.253158-18-colyli@fygo.io>
References: <20261229133343.253158-1-colyli@fygo.io>
 <20261229133343.253158-18-colyli@fygo.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 13:35:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] block: __badblocks_init() leaves bb->sector and bb->size
  uninitialized
--

commit 90d0bdb03b4033a1318630087f37a5bf20df3078
Author: Coly Li <colyli@fygo.io>

badblocks: initialize unacked_exist and changed in __badblocks_init()

This commit initializes bb->unacked_exist and bb->changed to zero in
__badblocks_init() so callers do not have to pass a zeroed struct
badblocks.

> diff --git a/block/badblocks.c b/block/badblocks.c
> index 07bf45a0897e6..65ef4b34ba1c8 100644
> --- a/block/badblocks.c
> +++ b/block/badblocks.c
> @@ -1586,6 +1586,8 @@ static int __badblocks_init(struct device *dev, str=
uct badblocks *bb,
>  {
>  	bb->dev =3D dev;
>  	bb->count =3D 0;
> +	bb->unacked_exist =3D 0;
> +	bb->changed =3D 0;
>  	if (enable)
>  		bb->shift =3D 0;
>  	else

[Severity: Low]
Should __badblocks_init() also initialize bb->sector and bb->size?

If a caller passes an unzeroed struct badblocks or reuses one after
badblocks_exit(), those two fields stay uninitialized or stale.  In md,
md_update_sb() checks rdev->badblocks.size and calls md_write_metadata()
with rdev->badblocks.sector if it is non-zero.

Zeroing bb->sector and bb->size (or calling memset(bb, 0, sizeof(*bb)) at
the start of __badblocks_init()) would cover all fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229133343.2531=
58-1-colyli@fygo.io?part=3D17
