Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637744;
	b=H9XSl+FxenhiGg2iotvkjz5O53j85VY8IHX5K8kN8RWK5LWcFhDtOuvt7v3kDBQQd91/
	 X3efuhFFnJIOmZYcwqO5SJjzAGcIWxSnDpd5vXduzlpnv9qsz1wmI999iOE6+gn3ybBgS
	 oG8g2hc4uGcuY54Ofn4leDZBmyGZP2HGb2vpV7GLyvP6tV7/JDVTL8LshQJ31mh3ehaAX
	 tSxrnoAy6VkpcLToXJBQh58Puc2iARKWqJ+iRimVC3dQExW4RTpHDyTmild+1SkNubcAh
	 ImHreDcVSV7ACA1YzEf2B3e5KmFddY2uLDLxblHfewxyGKVP9ElGx3O/O5wyRIZDQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XzPdVDJPD8Q7gmRUaMgK9+IX7SP2QaejYV92EtvLlEU=;
	b=gm+T/Fn/ztPkMuomZds7Kbc0uOvArK2XEEC+ApXov0OmxMZcOXkqUoq0HU8yKx3WTa1s
	 OqrKd+ZzuBQOcPyyjFRwEl9MaMIOD8XkmGPFkzu9L6efKWdh0yplfVGQnJR74cDf8vREO
	 xEDSOBDhE/Y1aUq6beoDcNF2hDKwhXOzFYO3s6dwlHl8JToiwVsVVD6GBpZtRTXtZZkof
	 JSVyJPYHWOu0x8UBonlbaeTzpxH5oZR18suW3OYSln7HKXEZ3fYy3r6KMxZ70LnV7osb3
	 vvj6eHwYstVysGZif25EB6d500zHmgTi3YDR/lFKohxVREXO2VJQFwoRUsxXSWCbSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJ8yRJfC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E887606A68D;
	Wed, 30 Dec 2026 13:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJ8yRJfC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62741F000DA;
	Wed, 30 Dec 2026 13:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637743;
	bh=XzPdVDJPD8Q7gmRUaMgK9+IX7SP2QaejYV92EtvLlEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bJ8yRJfCddeJg+WA6jLjeG/Tud9h5/42zpqOoHdfKxk5Vs7VQoBp/8QkgfGbaSDM2
	 an4n5EuhxvK8DrRsvukff2XHOs9zls1UFiRkHF3sDCfe7y+XmSsbier+zgIgtsIxQv
	 5A7+a749YIA3fBGTjI9FDO7hFVP5MgalXpThDFXirG6LNm9Yf2K6ma0mnEvVVSNs14
	 ilpID6dN8nYI6cQg5rf5uHaTu29Ez1CIU6XtBUog46mr3yLCexIUuE0Wbe1kfMoYgy
	 lxvj0otZ7QLxDrcYghGG9wkxCVO4VLYSMNBo7L+jfTEtmrhJCR9NSbpukPUzKYVTng
	 4gLSPo+wzngng==
Message-ID: <sashiko-outbox-292886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 24/25] badblocks: update copyright and authorship
 information
Reply-To: sashiko-reviews@lists.linux.dev
To: "Coly Li" <colyli@fygo.io>, linux-raid@vger.kernel.org, nvdimm@lists.linux.dev
Cc: yukuai@fygo.io
In-Reply-To: <20261229133343.253158-25-colyli@fygo.io>
References: <20261229133343.253158-1-colyli@fygo.io>
 <20261229133343.253158-25-colyli@fygo.io>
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
Date: Wed, 30 Dec 2026 13:35:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] badblocks: retroactive copyright conflicts with 2023 SUSE
  authorship
--

commit a9e2d7d11f60ece51fd86b96c4f07500696d3efb
Author: Coly Li <colyli@fygo.io>

badblocks: update copyright and authorship information

This commit adds a 2023-2026 copyright notice for Coly Li and updates the
authorship history in the block/badblocks.c file header.

> diff --git a/block/badblocks.c b/block/badblocks.c
> index 56cb87e61db0c..7a9ac6a9e4103 100644
> --- a/block/badblocks.c
> +++ b/block/badblocks.c
> @@ -2,9 +2,14 @@
>  /*
>   * Bad block management
>   *
> - * - Heavily based on MD badblocks code from Neil Brown
> - *
>   * Copyright (c) 2015, Intel Corporation.
> + * Copyright (c) 2023-2026, Coly Li <colyli@fygo.io>

[Severity: Low]
Does this 2023-2026 personal copyright notice conflict with the ownership
of the 2023 rewrite?

The 2023 rewrite commits, from c3c6a86e9efc ("badblocks: add helper
routines for badblock ranges handling") through aa511ff8218b ("badblocks:
switch to the improved badblock handling code"), were authored under
colyli@suse.de.  Coly Li also authored no commits to this file in 2024.

Contributions made under an employer address typically vest copyright in
the employer unless personally retained or assigned, and
Documentation/process/1.Intro.rst notes that merged kernel code retains
its original ownership.

Unless personal ownership for the 2023 work is confirmed, should this
notice cover only the verified years (for example, 2026), or attribute the
2023 work separately?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229133343.2531=
58-1-colyli@fygo.io?part=3D24
