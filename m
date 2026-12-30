Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637740;
	b=JxV2Ha3oHkaV6jg/ntYftCQP4XDZsmwUzLji6UEIDzvPQ9jUPb7sbhA9zzIiXuF36PI4
	 ty6YAkdAxZlibD1VdIBUNuk+go3gJqnVat/iG9JxTgKtpW9BvrjtlqCHwAqJjCOUJ2fL+
	 7ITuNj4BU9UwXK+p3YNdeekXsGk+NwB3nmoDtMz0K9KziSvDcMSjXpOHUmQYCBQEvn2Qk
	 mmRSy0ZeIOpe3QYm2ckAFmUxq2Cbv6vjzhJquTtwTdzEuYZW25unbL+yiybDUKERqTHtv
	 H1wzUpVP0A0P+aherDKRbtC+hqCVUxrPlIBw/fI+jSE+dNEfVODPV+vNv5+8YqBsiNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dOsddMgwg4vTZHunhE84S5eWSdRCQ6OsLorfdW/xh5I=;
	b=2i6uPoZLL9F3IOM2GEqZn4SLoeCFq6SAPyeINvtb6A0sbyiL9IDyAZDb74eEUTMblgdW
	 J+UdrHIbiT1UI2bkiz+9FT7IxyFv01YMwjtAnljHJjIeiIcRWw6sknsiTE6ozQ9Zgkg8s
	 m/UMEntSBpa6ttu8sik5NTeFs8MUT6dREs9iERCgk40c02qTup30fcZNP6FNmQh7bp1aQ
	 8/p9DoRZbY6M0ic4z/jskn+TymfdohZWz7BBUpoDJ5ydKYjhqtZMqcC9q/90vweVJgbRx
	 uXJj1Tr8wV5WpkgUbxp8AjtJI0RxsdwoVLEyTVE2SSLa+Hs0/GFLnFgRVqu4lTBk3jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIXroZ86;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C24606A31F;
	Wed, 30 Dec 2026 13:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIXroZ86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6661F000D9;
	Wed, 30 Dec 2026 13:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637740;
	bh=dOsddMgwg4vTZHunhE84S5eWSdRCQ6OsLorfdW/xh5I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JIXroZ86FktfYpTYLnfqcc4X5QCX6IxxKAqIyvXYgRnuL933aCGEEJUEjpGUwNauI
	 79D35xKUzj7h03hS5F6co0TxqPmAiT1KvpdV4v9vqP5WH76a2+TN2JdCVWZxO1f95T
	 J72jv7IC9W2CVVB//BNIXrNqOjLikMjRQ8hLYPfiTdIealdJi1etX0JB0CvXarzJxE
	 rz+Sp2WfYMvGixEkPCvN7eN3p4HMr7aJx+R5z4Tq0Y8yfdqv20VV0VdRRsOwI5UseE
	 /1/vkw7hsMipjnDJKQ6ts3+AfudFAEVIZXtI8Gd1jB6bAo25CIiEilqs3HqN+ppjE7
	 YeT4iXFapgNcA==
Message-ID: <sashiko-outbox-292863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/25] badblocks: convert sectors to block units in
 _badblocks_set()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Coly Li" <colyli@fygo.io>, linux-raid@vger.kernel.org, nvdimm@lists.linux.dev
Cc: yukuai@fygo.io
In-Reply-To: <20261229133343.253158-2-colyli@fygo.io>
References: <20261229133343.253158-1-colyli@fygo.io>
 <20261229133343.253158-2-colyli@fygo.io>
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
Date: Wed, 30 Dec 2026 13:35:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] block/badblocks: unlocked reads of bb->shift in
  _badblocks_set() can underflow
--

commit 96103e4cea6d2b2d8b69391be7793b7c3208fb6f
Author: Coly Li <colyli@fygo.io>

badblocks: convert sectors to block units in _badblocks_set()

This commit converts the sector range passed to _badblocks_set() into
badblocks block units using bb->shift and uses block units throughout the
insertion loop.

> diff --git a/block/badblocks.c b/block/badblocks.c
> index 1d7f14c1d7470..943ca4f05ffb6 100644
> --- a/block/badblocks.c
> +++ b/block/badblocks.c

[ ... ]

> @@ -853,14 +854,13 @@ static bool _badblocks_set(struct badblocks *bb, se=
ctor_t s, sector_t sectors,
>  		/* Invalid sectors number */
>  		return false;
> =20
> -	if (bb->shift) {
> -		/* round the start down, and the end up */
> -		sector_t next =3D s + sectors;
> -
> -		rounddown(s, 1 << bb->shift);
> -		roundup(next, 1 << bb->shift);
> -		sectors =3D next - s;
> -	}
> +	/*
> +	 * Convert the requested sector range to block units according
> +	 * to the badblocks block size. Include every block touched by
> +	 * the requested range.
> +	 */
> +	bb_start =3D s >> bb->shift;
> +	bb_length =3D ((s + sectors - 1) >> bb->shift) - bb_start + 1;
> =20
>  	write_seqlock_irqsave(&bb->lock, flags);

[Severity: Medium]
Can concurrent updates to bb->shift cause bb_length to underflow here?

_badblocks_set() reads bb->shift twice before taking bb->lock.  On a
clustered MD array, process_metadata_update() calls md_reload_sb() ->
super_1_load() to update rdev->badblocks.shift without rdev->badblocks.lock,
while raid1d() calls rdev_set_badblocks() without mddev_lock:

CPU0                              CPU1
raid1d()                          process_metadata_update()
  rdev_set_badblocks()              md_reload_sb()
    ...                               ...
    _badblocks_set()                    super_1_load()
      bb_start =3D s >> bb->shift
                                          rdev->badblocks.shift =3D 3
      bb_length =3D ((s + sectors - 1) >> bb->shift) - bb_start + 1
        <-- underflows sector_t

If bb->shift increases from 0 to 3 between the two reads, bb_length
underflows unsigned sector_t to near U64_MAX.  The insertion loop then
exhausts MAX_BADBLOCKS entries and returns false, causing
rdev_set_badblocks() to mark the live member disk Faulty via md_error().

If bb->shift decreases instead (for example from 3 to 0), bb_length expands
far beyond the requested range and marks healthy sectors as bad.  Reading
bb->shift once into a local variable under bb->lock (or via READ_ONCE()) and
serializing runtime bb->shift updates under bb->lock would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229133343.2531=
58-1-colyli@fygo.io?part=3D1
