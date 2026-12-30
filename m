Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637740;
	b=gCOAF8sirnLYG7JsmWN2UrHa0Yn7Q3wYOXgQQnIWyrUuMjFuHE6e1okUA6I1tVXbi1Uy
	 Gzktm87Dyh/HHP1BnGYlI0CVgeImLtY4r4J1Z08nMTcFB/SWxE5ZLGz2nmGXz/k0jnjY1
	 k/1qQhHE12xlsBbY1tkPj8itbmvVuKZBKgX1KPd8eBMbdL2/KYptz0RMUW7OJtE8rDQv/
	 S3WxsF1WdQhnIhtbCAckv8vU86dahM+tfFaLCIlpK40OqKO8XPjJUQEuUimhqfNk1o2w7
	 1LhEU483GAN1gA35gLNYQxBuYwxaqddIlQ3SVoDoPbvu/3LX4fZ3mhfHrGtAF320Kpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WSadd5IYp3z8RXQQEzQJk4TMHVI1tY6u9kVE4SUhXwE=;
	b=PYxOQ7xm6PfHgdCEalvSj9i+nOsTjuJFou4UEpehiPaPx9XyOgSDw2181Dy9+UbsoiPd
	 IHGg0LNs0RoxYUGIxfK7+Il7OQP63L5KjvH6aqTZvTP1g9kFPWX6DZq4MEo0+ZyRSizbc
	 EHLNXcwIOQkqDHUky2/IsXj0CHSYGgWI04U5cYCswQjj6ahqgYIexz69aWeVg+Xh9WJOt
	 ynchDETTCc5mkOo8swKYRPCaSkPIkusO1FsQYn+HTh6rRbA8NMrzMIog4TPevmGpRmoTl
	 j8/sztGdUe+mDTzDwICWC0cqlWRPBHgHNHMJ+8X0thzFg+1Ra7DYqWBjET5MnBD4kyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d96dK8oB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AE6606A685;
	Wed, 30 Dec 2026 13:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d96dK8oB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A94F1F000DB;
	Wed, 30 Dec 2026 13:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637740;
	bh=WSadd5IYp3z8RXQQEzQJk4TMHVI1tY6u9kVE4SUhXwE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d96dK8oBONhqWcsQ+Dz7dP7RFEr0BF122UNT9LBbh5X8nl9reuMkY9vr42P81CoaP
	 iBaPCcGhIrf5EF8QyWtn+HccLDB8ykIa/G9lAI4eRFomiLcbvG2gzXIe99LBLBW9Jv
	 oDM6yaTGY4MAyL8Hdtw1UqAdRdC8Zh6rrtQwRKztsTx5023FqHRXVx4T1B+gEbUjlN
	 o5iPqlvZD4TrJh/UmJ3jgLL7hTlhTChh5U6vqHcAttmWg5bJf30+JeaADolccis6m0
	 iF/0GeyDH1Qg8P/sBVxXd/af3lzYxrpF4yJkO55AZPj4PLCV6nRdVJhe3y/uztYSi8
	 slsQhlLIDCSgA==
Message-ID: <sashiko-outbox-292865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/25] badblocks: convert sectors to block units in
 badblocks_check()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Coly Li" <colyli@fygo.io>, linux-raid@vger.kernel.org, nvdimm@lists.linux.dev
Cc: yukuai@fygo.io
In-Reply-To: <20261229133343.253158-4-colyli@fygo.io>
References: <20261229133343.253158-1-colyli@fygo.io>
 <20261229133343.253158-4-colyli@fygo.io>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] md: unsigned underflow in is_badblock() when first_bad <
  rdev->data_offset
- [Medium] block: badblocks_check() overflows sector_t when shifting
  bad_sectors
- [Medium] badblocks: unordered bb->shift load before seqlock in
  badblocks_check()
--

commit df7f563df13a1c482244ebfc8cf96932ca06a06e
Author: Coly Li <colyli@fygo.io>

badblocks: convert sectors to block units in badblocks_check()

This commit converts the sector range passed to badblocks_check() into
badblock units using bb->shift before searching in _badblocks_check(), and
shifts the returned first_bad and bad_sectors back to sectors.

> diff --git a/block/badblocks.c b/block/badblocks.c
> index 9e09701b0a434..7c6956be8dcc4 100644
> --- a/block/badblocks.c
> +++ b/block/badblocks.c

[ ... ]

> @@ -1322,26 +1325,32 @@ static int _badblocks_check(struct badblocks *bb,=
 sector_t s, sector_t sectors,
>  int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
>  			sector_t *first_bad, sector_t *bad_sectors)
>  {
> +	sector_t bb_start, bb_length;
>  	unsigned int seq;
>  	int rv;
> =20
>  	WARN_ON(bb->shift < 0 || sectors =3D=3D 0);
> =20
> -	if (bb->shift > 0) {
> -		/* round the start down, and the end up */
> -		sector_t target =3D s + sectors;
> -
> -		rounddown(s, 1 << bb->shift);
> -		roundup(target, 1 << bb->shift);
> -		sectors =3D target - s;
> -	}
> +	/*
> +	 * Convert the sector range to badblock block size units.
> +	 * Round the start down to the first badblock block size boundary
> +	 * and round the length from that boundary up to include every
> +	 * badblock block touched by the original sector range.
> +	 */
> +	bb_start =3D s >> bb->shift;
> +	bb_length =3D ((s + sectors - 1) >> bb->shift) - bb_start + 1;
> =20
>  retry:
>  	seq =3D read_seqbegin(&bb->lock);

[Severity: Medium]
Can bb->shift be read as -1 here before read_seqbegin(&bb->lock)?

On an external-metadata md array, rdev->badblocks.shift starts at -1 and
state_store() sets it to 0 without suspending active I/O when userspace
writes external_bbl.  On weakly-ordered architectures (arm64, powerpc,
riscv), the plain load of rdev->badblocks.count in is_badblock() provides
only a control dependency and does not order the subsequent plain load of
bb->shift before read_seqbegin(&bb->lock):

CPU0 (sysfs)                      CPU1 (raid I/O)
state_store() [external_bbl]
  rdev->badblocks.shift =3D 0;
badblocks_set()
  write_seqlock_irqsave(&bb->lock)
  bb->count =3D 1;
  write_sequnlock_irqrestore(...)
                                  is_badblock()
                                    if (rdev->badblocks.count) /* 1 */
                                      badblocks_check()
                                        s >> bb->shift;  <-- stale -1
                                        read_seqbegin(&bb->lock)

Previously the shift arithmetic was guarded by if (bb->shift > 0), whereas
now observing stale bb->shift =3D=3D -1 triggers a spurious WARN_ON() and
performs a negative-count bit shift (undefined behavior).  Reading
bb->shift with READ_ONCE() inside the seqlock retry loop after
read_seqbegin(&bb->lock) would order it against bb->count.

> -	rv =3D _badblocks_check(bb, s, sectors, first_bad, bad_sectors);
> +	rv =3D _badblocks_check(bb, bb_start, bb_length, first_bad, bad_sectors=
);
>  	if (read_seqretry(&bb->lock, seq))
>  		goto retry;
> =20
> +	if (rv) {
> +		*first_bad <<=3D bb->shift;

[Severity: Medium]
Does returning a block-aligned *first_bad cause an unsigned underflow in
md's is_badblock()?

super_1_load() accepts sb->bblog_shift without checking that
rdev->data_offset is aligned to 1 << sb->bblog_shift.  When data_offset is
unaligned (for example, bblog_shift =3D 3 and data_offset =3D 2052) and a b=
ad
block is recorded at array sector 0, badblocks_check() now returns
*first_bad =3D 2048, which is smaller than rdev->data_offset:

drivers/md/md.h:is_badblock() {
	...
	int rv =3D badblocks_check(&rdev->badblocks, rdev->data_offset + s,
				sectors, first_bad, bad_sectors);
	if (rv)
		*first_bad -=3D rdev->data_offset;
	...
}

*first_bad then wraps around to a value near the maximum sector_t.
Callers such as raid1_write_request() fail the first_bad <=3D sector check,
compute a negative max_sectors =3D first_bad - sector, bypass the unsigned
max_sectors < bio_sectors(bio) split check, and write directly to the bad
rdev.  Clamping *first_bad and trimming *bad_sectors in is_badblock() when
*first_bad < rdev->data_offset (or requiring aligned data_offset) would
prevent the underflow.

> +		*bad_sectors <<=3D bb->shift;
> +	}

[Severity: Medium]
Can shifting *bad_sectors left by bb->shift overflow sector_t to 0?

super_1_load() only rejects sb->bblog_shift >=3D BITS_PER_TYPE(sector_t),
allowing shift values in 55..63.  Since BB_LEN can be up to 512, merging
adjacent blocks (for example via bb_store() in sysfs with bb->shift =3D 63
and BB_LEN =3D 2) makes *bad_sectors <<=3D bb->shift wrap to 0 while
badblocks_check() still returns non-zero.

Callers such as raid1_write_request() assume bad_sectors > 0 on a match;
when bad_sectors =3D=3D 0, they either pass 0 sectors to
bio_submit_split_bioset() or underflow bad_sectors -=3D (sector - first_bad=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229133343.2531=
58-1-colyli@fygo.io?part=3D3
