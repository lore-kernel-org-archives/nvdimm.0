Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819632;
	b=XDnFSrzKqupSKq6VQINKA04a/BoTU55H7+MnZ4iuVEbnnwC3vgVulo3ggaHVkymmNI+j
	 xeXYstH8yEMkGmAO7aH0S6c4ggoXAJue6pM2moK0zQXF1BQTHeuJOxhXf3c4S3ljXvIaD
	 xUgB0wpsqq1rOLzkJtIYR8L1oe5tEjZO0t65p22CsZDHPV8wEGEjWV0FYYOivPy5gb5wl
	 Xe2g8pt1wAPuIyODRad6MfABhujhaFr6stETZgJ8ZY60C3qB1QyOgoS7m+Jb5V8pmYk68
	 8rCykQpCUlMUtjV8oJ6LPEMOMBcuBIR2YyPWdAU4vrw/fWcjFqkbbt6s/UHuhQyc52Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UPvSFnPVbujoJNfqVypfkCZ0zkrHbh9g2E0xB+E+Xj8=;
	b=d7enzzmYVwqOqJaHf7YjVu8j7LEdK/wzhHdDc4+SzWY6PZ6NPuzkvJUYvCTYxJqNl9rP
	 YvPlHwQMttjX0FoqsGeWkWhBeJN8ySNABN/rKJh1whCqjLAt/cPGHGKQSHhT6hjtH0pkc
	 o7xrl5PiowptHUemZZVNzwYD6WdNy3wH8BUyYepptEcvpWun9tqo9LtVUmQtkuCptJIUt
	 OBeCFlkKSZZoimdKb8L2+NbrGGnNVdyaKq4Kx6piJ2enogB6SNPpw6xw8seF6dzDVtJvy
	 TbfumzLu/aCyA7TorRB/TDOp1VEkIm6eEacQiq+UuMSOwBJ8BbXOJRunOJRxG8l0KHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EbI/GGVw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6A6606A31F
	for <nvdimm@lists.linux.dev>; Fri,  1 Jan 2027 16:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbI/GGVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DBA31F000C4;
	Fri,  1 Jan 2027 16:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819632;
	bh=UPvSFnPVbujoJNfqVypfkCZ0zkrHbh9g2E0xB+E+Xj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EbI/GGVweYKNhHjfkAcHjQW3mPrU2w0kDPB786h9fN3yNoSt2/kXT6iPHuCu/TzHC
	 yO4UL0F0ZrSf+7lFwp/FBIhyzA8C9G5drvZEyQtR2/8xwNDzazq/R/BWAAuUTEGfIa
	 6Nzhq+yLVlSqzQjukddg3ewsQ2W1BwLoAiVi7rMsI95sWB8ubOa1l+hpaiHqVH0rET
	 kxVhFhsSnnbwjFHNQU5f6NA+g9Qq1SC3UDeG/0SV/MI20wZlmqGu80z1p7a8+5MSse
	 AFowlFf1kJm2lQblnm6gXmXqBmSutNmrAPAnSmbYNEPfYYittwHvjuJOI72H2x9ids
	 7MAZ5iOsSxmGw==
Message-ID: <sashiko-outbox-294844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nd/btt: use proper memory barriers for arena->rtt
 synchronization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: nvdimm@lists.linux.dev
In-Reply-To: <179881814718.715276.17538961117874005715@otcaix.iscas.ac.cn>
References: <179881814718.715276.17538961117874005715@otcaix.iscas.ac.cn>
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
Date: Fri, 01 Jan 2027 16:07:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nd/btt: per-iteration smp_load_acquire() in btt_write_pg()
  RTT scan loop
--

commit 3061086793d488f8b5ffe08d9d1d71adcdc003af
Author: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

nd/btt: use proper memory barriers for arena->rtt synchronization

This commit adds memory barriers around arena->rtt[] accesses in
btt_read_pg() and btt_write_pg() to order RTT updates with map reads and
sector data reads.

> diff --git a/drivers/nvdimm/btt.c b/drivers/nvdimm/btt.c
> index d7d22689bb627..fde8cad05406e 100644
> --- a/drivers/nvdimm/btt.c
> +++ b/drivers/nvdimm/btt.c

[ ... ]

> @@ -1354,10 +1353,17 @@ static int btt_write_pg(struct btt *btt, struct b=
io_integrity_payload *bip,
> =20
>  		new_postmap =3D arena->freelist[lane].block;
> =20
> -		/* Wait if the new block is being read from */
> -		for (i =3D 0; i < arena->nfree; i++)
> -			while (arena->rtt[i] =3D=3D (RTT_VALID | new_postmap))
> +		/*
> +		 * Order the preceding map update before reading arena->rtt[].
> +		 * Pairs with smp_mb() in btt_read_pg().
> +		 */
> +		smp_mb();
> +		/* Wait if the new block is being read from. */
> +		for (i =3D 0; i < arena->nfree; i++) {
> +			/* Pairs with smp_store_release() in btt_read_pg(). */
> +			while (smp_load_acquire(&arena->rtt[i]) =3D=3D (RTT_VALID | new_postm=
ap))
>  				cpu_relax();
> +		}

[Severity: Medium]
Does putting smp_load_acquire() inside the arena->rtt[] scan loop add
unnecessary barrier overhead on weakly ordered architectures?

With the default arena->nfree of 256 (BTT_DEFAULT_NFREE), this runs 256
acquire barriers (ldar on arm64, fence r, rw on RISC-V, lwsync on PowerPC)
on every uncontended sector write, degrading write latency and throughput.

Since exiting each while loop already depends on the load, using
READ_ONCE(arena->rtt[i]) in the loop with a single
smp_acquire__after_ctrl_dep() after the for loop keeps the same
release-acquire ordering with one acquire barrier per sector write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179881814718.715276=
.17538961117874005715@otcaix.iscas.ac.cn?part=3D1
