Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637741;
	b=4vdpVAVGU199WYVuERUkbfECmLp75OMcift4f2vft08mmJgA0SFufkBVF3ITFpUT7Vv6
	 r9dV+POULLXsONE3Ha8WxharuTt273uppYELBN2JYl9Vln037dFlmKoqZcof5McJ0q5RP
	 gwmx6ircWG0wmYr1V0fcva0xlducfoPEeafa942tslUPjLQYJvA7fcbBHV7J+YWKEobqO
	 sWdmgr3HQaUwhkrTxl8uasARpp1/cF8fcyBt+KjCHiFVTZoEJ4ytd3Zp2LwhwPBZpW919
	 IBbC9iMkZzmh7CeN+N86LFsJWnWtIQ8PQhM36qdHA6eiChesiFA/ipOo5qLegwbOG+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+CJFzhYZ+VFuY7m0IZqVl8LQ7mtTanWIo7NwopCqPT8=;
	b=DDRqMQPKtaDBZOUCTj0SUUGBlz5/kjmHB1n1OSfDyuEQwLPsh7M/+EFg/1vXWNs/nRrC
	 1I4qXZ6kcGW75KodH6EcOe/74HMd6lzhAMNp1cnPHIIRDRP4Kz6DYkm6Wnk/6DJ2SsENJ
	 0xGCrrIRJXZVoVs484Mt1IsfwcAuZVcouZq1RL9I6Ffla05VBEAIreAqkXZTfxzkePgaz
	 RrBjTDKtxq2MyBJxkgLLL2ik1N4K1exWNdYpRlUc6adQZiyqnyR2idiFFPpM2zIyChUPq
	 PJAR98IHEreHqQ93LuDqoDU1zqmcvApn5XL3zkawKq8yfKoSQudFNNTVgX+z9qy/joQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgNUGGJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE776606A68F;
	Wed, 30 Dec 2026 13:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgNUGGJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36E1E1F000DA;
	Wed, 30 Dec 2026 13:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637741;
	bh=+CJFzhYZ+VFuY7m0IZqVl8LQ7mtTanWIo7NwopCqPT8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WgNUGGJ5Hs6vXhlUz4rLB5bOFRGyY8iGEoJnf4gzZFIMRpAKhacuJ7lUtgFodjioo
	 VkCoYddM1BfRIS31S/h3DTn79l0O0pq5sSdX96RGgSMIp1O2JMOKYnl8Q4JAGlLn1M
	 GrjXqlXQ0lPvtLCiZu57r8qYBtUiZI75P94EaSI6UtcpQtydEqa0zFuO+JPkyXogAg
	 6/P5o5jP1rT1antqXn/MPo2+lWUKAjK3dbTupCrEKxoN/YP1NPcFvBz8MYktcj9eov
	 SA4QTDqYwM1LnKwh//onltKdHczDTRCpXCt/MJ5a3YanF9EquWpRXKB9CHqfrG8pRh
	 hdxasqTCWh0jA==
Message-ID: <sashiko-outbox-292869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/25] badblocks: check for sector range overflow before
 block conversion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Coly Li" <colyli@fygo.io>, linux-raid@vger.kernel.org, nvdimm@lists.linux.dev
Cc: yukuai@fygo.io
In-Reply-To: <20261229133343.253158-8-colyli@fygo.io>
References: <20261229133343.253158-1-colyli@fygo.io>
 <20261229133343.253158-8-colyli@fygo.io>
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
Date: Wed, 30 Dec 2026 13:35:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] block/badblocks: left-shift overflow in badblocks_check() for
  large shift
- [Low] block/badblocks: badblocks_store() returns -ENOSPC on range
  overflow
--

commit f08c1b5b4386ad4eb57b5122bc430136a22d07bb
Author: Coly Li <colyli@fygo.io>

badblocks: check for sector range overflow before block conversion

This commit adds check_add_overflow() checks to _badblocks_set(),
_badblocks_clear(), and badblocks_check() so that overflowing sector
ranges are rejected before converting to block units.

> diff --git a/block/badblocks.c b/block/badblocks.c
> index d30202ee5c441..e68379961e660 100644
> --- a/block/badblocks.c
> +++ b/block/badblocks.c

[ ... ]

> @@ -854,13 +856,16 @@ static bool _badblocks_set(struct badblocks *bb, se=
ctor_t s, sector_t sectors,
>  		/* Invalid sectors number */
>  		return false;
> =20
> +	if (check_add_overflow(s, sectors, &end))
> +		return false;
> +
>  	/*
>  	 * Convert the requested sector range to block units according
>  	 * to the badblocks block size. Include every block touched by
>  	 * the requested range.
>  	 */
>  	bb_start =3D s >> bb->shift;
> -	bb_length =3D ((s + sectors - 1) >> bb->shift) - bb_start + 1;
> +	bb_length =3D ((end - 1) >> bb->shift) - bb_start + 1;

[Severity: Low]
Should badblocks_store() also check for sector + length overflow so
invalid sysfs input returns -EINVAL instead of -ENOSPC?

badblocks_store() maps every false return from badblocks_set() to
-ENOSPC, so writing an overflowing range such as
"18446744073709551615 1" to sysfs now fails with -ENOSPC even when the
badblocks table is empty.

[ ... ]

> @@ -1326,12 +1335,16 @@ int badblocks_check(struct badblocks *bb, sector_=
t s, sector_t sectors,
>  			sector_t *first_bad, sector_t *bad_sectors)
>  {
>  	sector_t bb_start, bb_length;
> +	sector_t end;
>  	unsigned int seq;
>  	int rv;
> =20
>  	if (WARN_ON(bb->shift < 0 || sectors =3D=3D 0))
>  		return 0;
> =20
> +	if (check_add_overflow(s, sectors, &end))
> +		return 0;
> +
>  	/*
>  	 * Convert the sector range to badblock block size units.
>  	 * Round the start down to the first badblock block size boundary
> @@ -1339,7 +1352,7 @@ int badblocks_check(struct badblocks *bb, sector_t =
s, sector_t sectors,
>  	 * badblock block touched by the original sector range.
>  	 */
>  	bb_start =3D s >> bb->shift;
> -	bb_length =3D ((s + sectors - 1) >> bb->shift) - bb_start + 1;
> +	bb_length =3D ((end - 1) >> bb->shift) - bb_start + 1;

[Severity: Medium]
Can *bad_sectors <<=3D bb->shift in badblocks_check() still overflow to 0
when bb->shift >=3D 55?

drivers/md/md.c:super_1_load() allows bb->shift up to 63.  With
bb->shift =3D=3D 55, s =3D 0, and sectors =3D U64_MAX, check_add_overflow()
succeeds and _badblocks_set() stores a 512-block record (BB_MAX_LEN).
When badblocks_check() later matches it:

block/badblocks.c:badblocks_check() {
    ...
	if (rv) {
		*first_bad <<=3D bb->shift;
		*bad_sectors <<=3D bb->shift;
	}
    ...
}

512ULL << 55 wraps to 0 in 64-bit sector_t, so badblocks_check() returns
non-zero with *bad_sectors =3D=3D 0, which can confuse callers or stall I/O
progress loops.  badblocks_show() similarly prints 0 for the sector
length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229133343.2531=
58-1-colyli@fygo.io?part=3D7
