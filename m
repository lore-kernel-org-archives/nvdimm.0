Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637743;
	b=AsFF6cs/VeEx0asjJt1mwqJJHl8BBP3Yf1fRZ+Eb4mmcNyjrc6e6atJlITwxMb6B6StH
	 IRn1xln2VR3EBZ1CDVsH7VPhI4FpQ9i+HX46++Kt4h0SyCSGNOD0VqNs+3SDeVZjsUCpb
	 h0sOGlrcVlS5ApVKG/f8ReuKxhIqsPTJ1uIsuVA7gCSuRKWLPBjEZZjFUdRgFPx3Dr6x8
	 Yv6nnrAL6ubuprGqPyM6p2Sr7COUWmMoMIk2AVdQLjeWECVT55fYXQhVC9nEmgm2daZyC
	 JTw4l+yXLC7y/PgXiKNr8hhiu0yXWuWPGyJURMgOnxgQ6QOSMOvt25jwXHbm7Xs6C4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ojqUJzsCgj9iGkQ8lTuTaFUefvygdXQD2xsbLw8c9fA=;
	b=RzBx5BcRn1XXQ5K5o41wyWzCsnT0+tqPRJiRoPHh7ewdVxNGQIgfRgHr2m5ifKr7Ksr3
	 E7erxEZRK/LSQowaTJtr7u5fVUorUdQFhplH5Qj2pE2YQn6+diMkRbnOhg0Mif+Ghfqle
	 rQJAM6qzqRhPbZRnK5bh8V5CfmAC+/n4nsW3Hg2/c/JNYg6FCv+11DbvJhnk5unwpITYJ
	 pluZTQY5JU1M9qEJIElWYy/F6PTUKFsR0oqh1Y+bstqulpSIx55mMNdCf6w4r5jVfD/sy
	 7x8MuvqndNUC6gpgo6B3rOjpt0F9/MFqTxnClIzWzPNj+AiwVbaLuUdhEshhJnamGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgdnBxjz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC8F606A686;
	Wed, 30 Dec 2026 13:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgdnBxjz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1A61F000D9;
	Wed, 30 Dec 2026 13:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637743;
	bh=ojqUJzsCgj9iGkQ8lTuTaFUefvygdXQD2xsbLw8c9fA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GgdnBxjzUjYcydJlfArwagjx7q0bcHxfReyXAVT+rBBs4RnCTF21HSHJ4vDYKmx2D
	 cI9uooXd9oTkvF/nGmySFGO2HX1uqx+26pBqivlglj5YNFzsWyybfEgPl8cTMIzH5N
	 XXc7gOlIObMfmTs+RrF1vZJ5mBb4mi7Lknd+sdaQL9XargScfZhCkX4wZnPGSeMWQp
	 rMIKqjU2TlcTISnd2PokGcbI6JQFRNrArBfDG0HRSeTn1qucaCSvHBQnhrN/DVxXNn
	 iTrljKxuriS1pcnRbBCWn1FNekaFC/6IA4NeCkR2HEIXirmD7577LzdKCDGT89+GC3
	 RA3vPpFQgYlvw==
Message-ID: <sashiko-outbox-292880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/25] badblocks: don't change lookup result parameters
 from failed seqlock reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Coly Li" <colyli@fygo.io>, linux-raid@vger.kernel.org, nvdimm@lists.linux.dev
Cc: yukuai@fygo.io
In-Reply-To: <20261229133343.253158-19-colyli@fygo.io>
References: <20261229133343.253158-1-colyli@fygo.io>
 <20261229133343.253158-19-colyli@fygo.io>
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
- [Medium] badblocks: bad_blocks << bb->shift overflows to zero when
  bb->shift >=3D 55
--

commit d3d47f54acceef99f602205e2e22b3fca19ff67c
Author: Coly Li <colyli@fygo.io>

badblocks: don't change lookup result parameters from failed seqlock reads

This commit stores the lookup results from _badblocks_check() in local
variables and only converts and writes them to the caller's output
arguments after the seqlock read succeeds with a match.

> diff --git a/block/badblocks.c b/block/badblocks.c
> index 65ef4b34ba1c8..ed69320ecd373 100644
> --- a/block/badblocks.c
> +++ b/block/badblocks.c
[ ... ]
> @@ -1365,13 +1366,14 @@ int badblocks_check(struct badblocks *bb, sector_=
t s, sector_t sectors,
> =20
>  retry:
>  	seq =3D read_seqbegin(&bb->lock);
> -	rv =3D _badblocks_check(bb, bb_start, bb_length, first_bad, bad_sectors=
);
> +	rv =3D _badblocks_check(bb, bb_start, bb_length,
> +			      &first_block, &bad_blocks);
>  	if (read_seqretry(&bb->lock, seq))
>  		goto retry;
> =20
>  	if (rv) {
> -		*first_bad <<=3D bb->shift;
> -		*bad_sectors <<=3D bb->shift;
> +		*first_bad =3D first_block << bb->shift;
> +		*bad_sectors =3D bad_blocks << bb->shift;
>  	}

[Severity: Medium]
Can bad_blocks << bb->shift overflow and wrap *bad_sectors to zero while
badblocks_check() returns non-zero?

badblocks_shift_valid() and super_1_load() allow bb->shift up to
BITS_PER_TYPE(sector_t) - 1 (63 on 64-bit sector_t), while BB_LEN can be
up to BB_MAX_LEN (512).  With an md 1.x superblock setting bblog_shift to
55 and bad_blocks =3D=3D 512, bad_blocks << bb->shift wraps to 0.

Callers such as raid1_write_request() assume bad_sectors > 0 and
first_bad + bad_sectors > sector when badblocks_check() returns non-zero.
With bad_sectors =3D=3D 0, bad_sectors -=3D (sector - first_bad) underflows=
 when
sector > first_bad, or passes max_sectors =3D=3D 0 to bio_submit_split_bios=
et().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229133343.2531=
58-1-colyli@fygo.io?part=3D18
