Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364087;
	b=3oNt6wGvXj/dr2DvGT5ePnWSuFR6lp7pSRiy7XQZ1IKsWmUoXMt8KuByTy3iQ+QJN2xp
	 1EXKtRXJgpV2789ex//Mpa1zCq0+M35j4P7+V4uD1IfRN3H/wjicunXUjRajFzZvEdUpq
	 8F77K/8fPjDQotD7pxwg6uyhNc+Vzbyhc9pWG4/O86SEM+5CZ2wqJseOh/jDv1Os+RUlg
	 2yOf1qUcodLJZ4dciyp3pK5n7lMfmwRcuKessRkw2NIrLembnAR1bbYE3ctD/tLld5g7s
	 6Xc1TR6QnLa4bOFBxQnqjCfrV6s+8d/Oy5TYAsJog30qqddlrTQaLTxfktAgT7BlPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364087;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0vCnhF2nkXG6yOxl46V6wPnnFcBqCmLl22vueOCNvys=;
	b=WIPYIRJrV5KoyNmAXuDF0Y4YeKir85EMdsoWyWricbi/7d3CyySAVupc1ZKtrJeF9mcW
	 Qyc4IgSRUAEoeXDFfIfJcv4YOkscj5qnhALMnqCNUjaBHCg1d5Z3kDtLsXk/lyJnlyAhA
	 xo6uZQokSPl6tvXagZmFqAPTksZImaZJ7YculJthOLtRnUiXEPM0y+gW9c97uQjW/7dD/
	 T0nzcyzVhP/Wb6yDIOp3BSjrj/b4Ap0VzrSaeHxmshFAHN7LvyDT+dVmHCd70r4nSsxIx
	 KO4hNNHloh3fR+zMXw+BKLn6/lnXIrw6+gZXGMmiDAuTBiQ2utCEU08AncwfOMnhmhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTlCcdON;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B48606A31F;
	Tue, 15 Dec 2026 19:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTlCcdON
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB4B1F00936;
	Tue, 15 Dec 2026 19:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364086;
	bh=0vCnhF2nkXG6yOxl46V6wPnnFcBqCmLl22vueOCNvys=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KTlCcdONhxc54GXGNUqyAkum/bp9CXiSBLfH8iMKzt0Q9Z7cxDGYDf1Gjr1xZaots
	 lhxsHIeTPoc4nReiW3xnvQ0Vg1epcD/RJky3WCShtNnE9d4tTDcByTVeN9XQesZKWn
	 9Sqpi8TYNZtrAfrZ+j6+/zXPpegcrMTMXhGBPiglO6nM0vpPmLZj4rgGEqbYSwuAPC
	 b/qKV55B4YQ6aUJIHCdU94Xtk1SunumjHYTtMDFxOEI2L7Bt5xFLUzHHtisAS53b+m
	 Iq9yNm4Lf7kgLUnRsRPxCYDwAbqc7kqDkHfqRV6q2dNKxB2TA/ouwLmhaeKsmGZAVP
	 tAvNm2IolYcew==
Date: Tue, 15 Dec 2026 19:48:04 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Volker Diels-Grabsch <v@njh.eu>
Cc: sashiko-reviews@lists.linux.dev, Mimi Zohar <zohar@linux.ibm.com>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Dan Williams <djbw@kernel.org>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH] KEYS: encrypted: Add soft dependency on aes
Message-ID: <20261215194804.GB3183571@google.com>
References: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
 <sashiko-outbox-271276@kernel.org>
 <ayGVlxJxiM6HTS8d@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayGVlxJxiM6HTS8d@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>

On Tue, Dec 15, 2026 at 08:31:35PM +0100, Volker Diels-Grabsch wrote:
> Correct. aes-neonbs on arm and arm64 is registered with module_init()
> and is only loaded through request_module() for "crypto-cbc(aes)",
> which crypto_larval_lookup() skips once aes.ko has registered
> cbc-aes-lib.
> 
> Alas, I have no arm64 setup to confirm this.
> 
> The suggested "pre: crypto-cbc(aes)" does work with kmod 31 and dracut
> 060 on x86, but the review of the 6.18.y version found a second gap in
> the list there, so I will not go on with soft dependencies.
> 
> v2 will remove the allocation from init_encrypted() instead: the IV
> size and block size it reads are AES_BLOCK_SIZE for "cbc(aes)", and
> without it the module no longer depends on the cipher being available
> at load time.

Yes, the runtime query of AES's block size using a "cbc(aes)" instance
is very silly, since it's just the constant AES_BLOCK_SIZE (16 bytes).
If fixing that is enough to solve this problem for now, that sounds
good.

(Of course, encrypted-keys will later be converted to use the AES-CBC
library, which eliminates the problematic dynamic loading by name too.)

- Eric
