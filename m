Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637742;
	b=p/6Dw14hKLFUVWxhbl2qCTQ65eLUzzmLlAqWgFZkqojvjNTe5n+ZYTYb3rBCHVg6hhMN
	 +uHtAbTwaiexvpl/jApFEySAesA6Ca6zB9Hem7xuJOqeC+vlEyI0PBbPvQ/zCymeQSBEv
	 ebqfM6h27XCbRaPT4h+m2AtReY8xXZj++djiaMPhdq+0UDsbOJ1mg5RAMZQ8qdubYxtyp
	 BK4DpuHDZJMBbNBShoZa+MpG0mvnagULhx1+u3NH8KEYZMvfJ3SZyuFz8OhVBmrlUlyXm
	 l2Gs5n9FwYBcYh7iEAlbXiiVVgqd2OJ9OW5gxj/xY5kQd2sok0dv5q52FMWjglP/YsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gzpNXIecgrR6l2RO+fUa/8yzJJdu0FfBqFtdJjR5HCU=;
	b=bHHIrmpOtIFeDrVPLWypSwqcGCN+wiSaDjMJXdivHcLmj2MGLUno9eZBfrvnoDL60TQE
	 7/N7aLFjfBORgOPcNKxmJdKGXvX0LL2yLmFjxbumQJ3uH89kXQAqXkCmbOjHNAvEzsA26
	 92n0CpPaOaQNy39CrioLg1dZfiekuTNSttvXvVrDyIKvsQRv9qX/3QCLEntZ963VunAVU
	 eBl4pD37Zppukt8lpvWQb+HqyflUaBiSsCNLh/hgnFa5D84IA2oID8boPWSD49aQbHGGI
	 z43/HJs7Kbn80asHQChFoe5D27Qc/ctLOKFLo4//FIC6QBKhCs/yxPDYOBfoSDHJQBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sxhc5/Gk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99831606A31F;
	Wed, 30 Dec 2026 13:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sxhc5/Gk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4FD91F000D9;
	Wed, 30 Dec 2026 13:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637742;
	bh=gzpNXIecgrR6l2RO+fUa/8yzJJdu0FfBqFtdJjR5HCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sxhc5/GkcJobMBvwgXf7LP7wOJL3pwsFfUvjPR40lcKsROv3w8M5OGMcJ2K1Haf0t
	 NStYh9wL6NqXn+NsvjhIP9ICY4SV08C6gufIEre1DGsFY8vuruU0g71QyJg2zfQHaK
	 UzZGNGYWLhDaPeUBlqmivQDtoLHsMS0IHka5o0bgOWFtGcz/gPxkTcW7DL0c40eCHm
	 xxqIhKSAsVCHUm35vZIwrhJzLR1KasG/muZdPOPn7LlkGzvYnETUudcKTFVihYE1hK
	 /crUjNytPCxmw9Sn8/1rtAXfrLpyN1Qh3fUwNzHQE/bn6w6IkLo4QiRBSbaC2WdmaE
	 lj5TuDXtD7ewA==
Message-ID: <sashiko-outbox-292870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/25] badblocks: validate the shift count before
 converting sector ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Coly Li" <colyli@fygo.io>, linux-raid@vger.kernel.org, nvdimm@lists.linux.dev
Cc: yukuai@fygo.io
In-Reply-To: <20261229133343.253158-9-colyli@fygo.io>
References: <20261229133343.253158-1-colyli@fygo.io>
 <20261229133343.253158-9-colyli@fygo.io>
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
Date: Wed, 30 Dec 2026 13:35:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] badblocks: badblocks_shift_valid() allows shift 55..63
  overflowing length
--

commit a9bae8b1736c96b172d47d662f0a6109faf181de
Author: Coly Li <colyli@fygo.io>

badblocks: validate the shift count before converting sector ranges

This commit adds badblocks_shift_valid() to check that bb->shift is
non-negative and less than BITS_PER_TYPE(sector_t), and replaces the
existing negative-shift checks in _badblocks_set(), _badblocks_clear(),
badblocks_check(), and badblocks_show().

> diff --git a/block/badblocks.c b/block/badblocks.c
> index e68379961e660..ec77c33837be8 100644
> --- a/block/badblocks.c
> +++ b/block/badblocks.c

[ ... ]

> @@ -836,6 +837,11 @@ static bool try_adjacent_combine(struct badblocks *b=
b, int prev)
>  	return false;
>  }
> =20
> +static bool badblocks_shift_valid(const struct badblocks *bb)
> +{
> +	return (bb->shift >=3D 0 && bb->shift < BITS_PER_TYPE(sector_t));
> +}
> +
>  /* Do exact work to set bad block range into the bad block table */
>  static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t se=
ctors,
>  			   int acknowledged)

[Severity: Medium]
Can bb->shift values from 55 to 63 still overflow *bad_sectors in
badblocks_check() and the length in badblocks_show()?

A badblocks entry stores a length up to BB_MAX_LEN (512), so shifting
bb_length left by bb->shift wraps 64-bit sector_t to 0 for shifts in
55..63.  super_1_load() in drivers/md/md.c accepts sb->bblog_shift up
to 63, where badblocks_set(bb, (1ULL << 63) - 1, 2, 1) stores length 2.

When badblocks_check() matches that entry, *bad_sectors <<=3D bb->shift
wraps to 0 while returning non-zero, and badblocks_show() emits a zero
length to sysfs.  MD callers like raid1_check_read_range() assume
bad_sectors > 0 on a hit and compute a zero or negative read length.

Should badblocks_shift_valid() account for BB_MAX_LEN (requiring
bb->shift < BITS_PER_TYPE(sector_t) - 9), or should the block-to-sector
conversions handle overflow?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229133343.2531=
58-1-colyli@fygo.io?part=3D8
