Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848347;
	b=108uX+PLDptHWBS6PMNtd47ax01kTVCCB+8V/VD5T5LzXA+AT+yG9lJYcSuloHupxzUT
	 xm53/zr6rJTmLpwEX6+J167UrK7kDhv/sbISzcUKfZmvqXiyi81upkSj7vGgk5BHFaQo2
	 HeldRPCagTQS+tCp+jKmI3Q95SUKXnfMcfL7GJyyJGzHLpX/wbf43GwT1m0dHE5w7ZUkV
	 LX3fgel7BqNVgRghua87RKDPE03/GsvZ8E1KuVM08WNkq2lYq2hBB5yvHg9rEU/Bzdzop
	 E0WvA/oXSLNNypuDC4mzFoXZA2zuj1a2rBBkmrpHlrViMqkPMAteZye0YbUgFWaQ4nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848347;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NGE6E3+M+CNw69RUaE+6u1w55RYWgW9rQt1bhTcjmfw=;
	b=TQGq+8ZGr6wzFSM74qQr19pmZFrztoLj28iw1iV5WV2322OaJBxjdw+wuT7M5CeXzO3P
	 tLpf7OpA7dBc/AclUVSinifa1ZvfowmMXY7z6FipG63Y+jTwp28klnNk0Pjb1OxUIgsh8
	 1KRpQJVBFpiUXZAv3rzW5GWoRyaXF9povMLeklmmnU/aVw9jWAvDH8choIRdMuG+SRbB+
	 HX9Dgka3DGE7Ln8wZZ7ICt1mkI54uTXpBmnkJiueRHdjvLV4Ndz7y1/7Nd3TtGOXncw0e
	 r+MDYEfWc2CZsd8zFQ90kPJc4rE7AN0o2KaxUG17QRGRFhQH75puBQi6ZfkIhszt/Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ob9UOhEG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8FC606A31A
	for <nvdimm@lists.linux.dev>; Mon, 21 Dec 2026 10:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ob9UOhEG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96121F000D9;
	Mon, 21 Dec 2026 10:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848347;
	bh=NGE6E3+M+CNw69RUaE+6u1w55RYWgW9rQt1bhTcjmfw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ob9UOhEGBLfUp4HDFLK1G1ROTZzRvj8qhKthNyJhqvwzIqsugpQgZ6pMmELkZMGRS
	 HteVBNxEgrLcxXXYsCT25BxDYRnq9taRvW37vPW8w2LqGfA2c8Q3Obp8HyD7UIaKbV
	 f1Bqm4ezY10zrIiVUAlZa1qDj5T7EFriUeOn/s5FknMZJ8TJtaEs2GOKgyGylB0vfU
	 moaV1JAJft+YJF5/tPHbMN80K/tr9mF6IvWhznF9dCdzPjxjGUMn76ZuhK0dUHb7Ml
	 mHuxqzAvw7f7MKG9k16KaWKuSfx+qTNzyw+agJFa3/jPwR2s8pgAyZe0H4ZzGAXILG
	 0HMytu/1hNrfA==
Message-ID: <sashiko-outbox-281447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] ACPI: NFIT: core: Finish the tracked scrub once ARS
 is idle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shubhakar Gowda" <shubakargowdaps@gmail.com>
Cc: nvdimm@lists.linux.dev
In-Reply-To: <20261221-nfit-ars-scrub-spa-v1-1-37bde524e16e@gmail.com>
References: <20261221-nfit-ars-scrub-spa-v1-1-37bde524e16e@gmail.com>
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
Date: Mon, 21 Dec 2026 10:19:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ACPI: NFIT: __acpi_nfit_scrub() calls ars_finish() on
  status-query errors
- [Low] ACPI: NFIT: ars_complete_all() is dead before unconditional
  ars_finish()
--

commit 12b2e47cc4e03530169818ab83232d061ce80d83
Author: Shubhakar Gowda <shubakargowdaps@gmail.com>

ACPI: NFIT: core: Finish the tracked scrub once ARS is idle

This commit factors scrub completion bookkeeping and poison revalidation
out of ars_complete() into ars_finish(), and calls ars_finish() in
__acpi_nfit_scrub() whenever acpi_desc->scrub_spa is still set after
ars_complete_all().

Link: https://access.redhat.com/kb/6929751

> diff --git a/drivers/acpi/nfit/core.c b/drivers/acpi/nfit/core.c
> index 591d2608374f7..36630faaba1e6 100644
> --- a/drivers/acpi/nfit/core.c
> +++ b/drivers/acpi/nfit/core.c

[ ... ]

> @@ -2852,6 +2860,14 @@ static unsigned int __acpi_nfit_scrub(struct acpi_=
nfit_desc *acpi_desc,
>  	}
> =20
>  	ars_complete_all(acpi_desc);
> +	/*
> +	 * ARS is idle (-EBUSY and -ENOSPC returned above), so a scrub started
> +	 * by the kernel is over even if its results could not be matched to
> +	 * ->scrub_spa: a short scrub (ND_ARS_RETURN_PREV_DATA) may return the
> +	 * results of an earlier scrub of a different range.
> +	 */
> +	if (acpi_desc->scrub_spa)
> +		ars_finish(acpi_desc, acpi_desc->scrub_spa);

[Severity: Medium]
Can this clear acpi_desc->scrub_spa while a hardware scrub is still
running?  __acpi_nfit_scrub() also reaches this point on status-query
errors such as -EIO from xlat_bus_status(), where acpi_nfit_query_poison()
returns early without confirming ARS is idle or processing records.

Calling ars_finish() there sends a premature NVDIMM_REVALIDATE_POISON
notification and clears scrub_spa.  If the scrub is still running and
another SPA is queued, ars_start() retries on -EBUSY and the region misses
NVDIMM_REVALIDATE_POISON when the scrub later finishes with poison records.

Should this completion fallback be gated on query_rc =3D=3D 0 ||
query_rc =3D=3D -EAGAIN?

[Severity: Low]
Does the unconditional ars_finish() fallback make ars_complete_all()
redundant?  ars_complete_all() has no other callers and only calls
ars_finish() on acpi_desc->scrub_spa when the reported range covers it and
ARS_FAILED is clear.

When it skips scrub_spa, the fallback right below immediately runs the same
ars_finish() call, leaving the list walk and range checks with no effect.
Once completion is gated on an idle query_rc, ars_complete_all() can be
removed in favor of calling ars_finish() directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-nfit-ars-s=
crub-spa-v1-1-37bde524e16e@gmail.com?part=3D1
