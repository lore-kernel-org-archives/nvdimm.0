Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992906;
	b=aryXgaoTTMrC+WBlgcvwZNnhFA6xcUkeI0hxPT8lF7Ql8m1mCZyI/F3dWX4MRuyMMnEJ
	 DO54JP6Ygr6NZcQ9rLFqimjplNwu9piUNS4tkOk43sM3h98iElI565fKBeT/jlI0pazWg
	 aKxHUl5KBUXq6b68yXXXj3DQdeEc8f+wPLv0tRdpyKZl5uOtjb+KwULWO6sDHJaI+lKxP
	 cw2E8T6j6uFJEsLSjeS28PH3T0rI7RE/VZuXk9LOBPwDuBKrF89ozORR0ETSZQJ5z7WOO
	 9LC8rLf9uk1oOvsDCM3DlEBTh8gTKK1Vf7T7fuJaNBuxFMloqRw4ebDsQXsYdJG0JWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wdpwiiDtfBmbrMuhPQfC9UVa8x+d3a/jGGCnWVo5qMQ=;
	b=3g/feNZfe3TOS4XaVpjLT30zYCCEvzV9PqzCdOatSWnE+5sYJb0oV4ukQMW/AesXflha
	 oLCvCy8dhWZ0XEe/y5WT4fjRbgiAOab3g0mHYSazrKYjoanB7XyGItMYDMingVkCrnIYO
	 QvPQWJfc218n8VeTsU010GkUjDCVYUY+nsXNKFOvA0xNiiK49xc2fY1F9tPJEUYDvhWQX
	 eJL8GTUkkeWIydqZYLlWNoBD2Eidap3TwoL8T0tNta74FkzFN4XIU/XzCKUOu4wvgDk/D
	 /4b7oC66f4/zlNJc6F3JlO3eziTHpV+KsLaRSd3ziYOGfgJczNWwmMdEbluyLzxpRnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJD3yWmY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECB2606A31A
	for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 12:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJD3yWmY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53A171F0092B;
	Fri, 11 Dec 2026 12:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992906;
	bh=wdpwiiDtfBmbrMuhPQfC9UVa8x+d3a/jGGCnWVo5qMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BJD3yWmYa4IQEwA3k+U01Z8Kzr0I53Mp4nWA9e4X4hSLL0VNg2dUQKjMXv7RCEG8u
	 +195oToLGbXlsc0kMgmHr85tx0WLYAtFjJ5SftdysGVsgmqepvhOEhLJz9UA2oQAoW
	 yC+QJBXStuly9hyLDuGS4+TIUyWpNHRp6G6+3apHohryO/AdDhuxNvBY5M78KOypz7
	 zJ4YP9yAvDElDI2GsZRM0oXPdp41roW8hcnpBBzV8/7Y8JIljsZuE0jyHcTu7ZjZyx
	 /UEwFJKJ2F4hyPiVqb9WAHY4HudSBsPmjxgyEQbfkw06uv9WuE8yNJbot+EsYIPFPY
	 BZnRuAbC4i5MA==
Message-ID: <sashiko-outbox-263418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] fs/dax: do not replace existing shared DAX entry on
 read faults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramon Nogueira" <ramon@echophase.com>
Cc: nvdimm@lists.linux.dev
In-Reply-To: <20261211-dax-shared-read-v2-v2-1-8e41cba1deda@echophase.com>
References: <20261211-dax-shared-read-v2-v2-1-8e41cba1deda@echophase.com>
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
Date: Fri, 11 Dec 2026 12:41:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fs/dax: inaccurate read-fault qualifier in dax_insert_entry()
  comment
--

commit 74b336398d2c9d623dae7682b1de09ca4ebf9c93
Author: Ramon Nogueira <ramon@echophase.com>

fs/dax: do not replace existing shared DAX entry on read faults

This commit restores a cow (write && shared) check in dax_insert_entry() to
gate unmap_mapping_pages(), XArray entry replacement, and
PAGECACHE_TAG_TOWRITE while keeping shared for dax_associate_entry().

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..de39317881de4 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c
> @@ -1078,11 +1078,12 @@ static void *dax_insert_entry(struct xa_state *xa=
s, struct vm_fault *vmf,
>  	bool write =3D iter->flags & IOMAP_WRITE;
>  	bool dirty =3D write && !dax_fault_is_synchronous(iter, vmf->vma);
>  	bool shared =3D iter->iomap.flags & IOMAP_F_SHARED;
> +	bool cow =3D write && shared;

[ ... ]

> @@ -1094,7 +1095,7 @@ static void *dax_insert_entry(struct xa_state *xas,=
 struct vm_fault *vmf,
> =20
>  	xas_reset(xas);
>  	xas_lock_irq(xas);
> -	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
> +	if (cow || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
>  		void *old;
> =20
>  		dax_disassociate_entry(entry, mapping, false);
> @@ -1102,12 +1103,13 @@ static void *dax_insert_entry(struct xa_state *xa=
s, struct vm_fault *vmf,
>  					vmf->address, shared);
> =20
>  		/*
> -		 * Only swap our new entry into the page cache if the current
> -		 * entry is a zero page or an empty entry.  If a normal PTE or
> -		 * PMD entry is already in the cache, we leave it alone.  This
> -		 * means that if we are trying to insert a PTE and the
> -		 * existing entry is a PMD, we will just leave the PMD in the
> -		 * tree and dirty it if necessary.
> +		 * Only swap our new entry into the page cache on a CoW write
> +		 * fault, or if the current entry is a zero page or an empty
> +		 * entry.  If a normal PTE or PMD entry is already in the cache
> +		 * on a read fault, we leave it alone.  This means that if we
> +		 * are trying to insert a PTE and the existing entry is a PMD,
> +		 * we will just leave the PMD in the tree and dirty it if
> +		 * necessary.
>  		 */

[Severity: Low]
Does "on a read fault" match the code here?  Since cow is write && shared,
an existing PTE or PMD entry is also left alone on non-CoW write faults,
which is the only case where dirty is true and the retained PMD is dirtied
as the next sentence says.

Saying "on a non-CoW fault" instead would match both the condition and the
following sentence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dax-shared=
-read-v2-v2-1-8e41cba1deda@echophase.com?part=3D1
