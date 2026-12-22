Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971119;
	b=BWk9Ds51UZvW9nIbbZzeanZP5Yr0Zi+RruBv/AspalnxghS9lPsvAlOamqLfM/Y0EC5k
	 VC52rto50ipCdQmSZ3ORZhK7u2yyQi8q/zXE/q5dTwBvjLxWG8Qs92rGM4xen8K02OXAn
	 9FDJl7atwQEWz5gOxjTizFL0v2yIHhoEfqa8iFjImSfwVxRSnTuf+miG3JZO41VUs9jvy
	 lgrUjYT/gOQJAQDnoO89OFavCoJLOBIpiBGK77Hf4XZYT3eDnC5HRqYL3PSNsXELSOps1
	 iBvUIfj6M3mcXysM2VfiJazfgDlmXmg3HgEhWx7mwJeB7KXE7+IAKW0SA2aqUIs1Mxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971119;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kiXwIfERqi9ZrcI0GxYYQuuDJrRNdZudt2OgpZF7tY0=;
	b=mEcmRpwEBr3H238wISS6nO6cEq0/KNX+kA/gVqvvl/55KEkEQp+kIA8WITdaonF2oovU
	 jbzCveKa9siCL5b32amD24vochDkab1LpmWp6DQYAV1Vc3US3PIZyY55XB1DzmTFmUB4j
	 34i5no+mTds838AgXnMTbE8S9706OccfozlwV3oRW2k3BsTPE8RES34Ld2HmVXNt08nNH
	 qU8+cNJmPYjJhchX3DvrhjIsoTUj9pytFVvTWRC4WLaqaUGd/wG6SAbbb9TILf+00EnaR
	 Bt+BfhshLkiLGHKfsrqyO7b7+yNyvd6gtb1PriXcyY0R6Ga2C5Ju8+mIGq+AyXs6rFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isX38y5b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 86479606A336;
	Tue, 22 Dec 2026 20:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isX38y5b
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D23A11F000D9;
	Tue, 22 Dec 2026 20:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971119;
	bh=kiXwIfERqi9ZrcI0GxYYQuuDJrRNdZudt2OgpZF7tY0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=isX38y5bNfB+cd/DboELq6azaT05Yrw81zkzzJrjJoUB+SyJDeRgQhKUJNvxHJIqV
	 kzJIbkxwW7CZSst6HBl8B85f48ziyZJb1Zxy6A+oobTxuyxDFODJdeiqkIlAvwNXS7
	 KN9ONrGDKVBg7QnCWyyhAjkgOA9y+qgA4bRjpD3E1d2BycoI/YQ6ajaGWzVuxfX5i4
	 PaxjsoGH5qz0N6I1rNcuchiqwt1Hg2nDfJxPncLrwaJFpoupNJvoUxnVXdG7/FMy3x
	 HulSM7gIVvdBef01uPoixCH+BpPsddBxPprtapbJrqyowIFVeXiB9NJmasxSSGdyQE
	 w2lapmmhzyXFg==
Date: Tue, 22 Dec 2026 22:25:15 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Volker Diels-Grabsch <v@njh.eu>
Cc: Mimi Zohar <zohar@linux.ibm.com>, David Howells <dhowells@redhat.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Eric Biggers <ebiggers@kernel.org>, Dan Williams <djbw@kernel.org>,
	keyrings@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] KEYS: encrypted: Add soft dependency on aes
Message-ID: <ayrcqwzkJw3W-nrS@kernel.org>
References: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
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
In-Reply-To: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>

On Tue, Dec 15, 2026 at 07:39:18PM +0100, Volker Diels-Grabsch wrote:
> init_encrypted() allocates "cbc(aes)" and fails the module init if that
> does not succeed. With CONFIG_CRYPTO_AES=m the cipher is in aes.ko, and
> because it is looked up by name, neither modules.dep nor
> modules.softdep says so. The crypto API falls back on request_module(),
> which cannot help where modprobe or aes.ko is missing, as in an
> initramfs or VM image whose module set was computed ahead of time:
> 
>   (aes not loaded yet)
> 
>   # echo /bin/false > /proc/sys/kernel/modprobe
>   # modprobe encrypted-keys
> 
>   trusted_key: encrypted_key: failed to alloc_cipher (-2)
> 
> With NVDIMM_KEYS enabled, libnvdimm needs key_type_encrypted, so it
> cannot be loaded either, nor can nd_pmem, nd_btt and virtio_pmem. A
> pmem device is then unusable although no encrypted key is involved:
> 
>   libnvdimm: Unknown symbol key_type_encrypted (err -2)
> 
> Add a soft dependency on aes, so that modprobe loads it before
> encrypted-keys and image builders that follow soft dependencies include
> it. Tools that read only modules.dep are not helped by this.
> 
> Backporting note: before commit
> 
>   20df21a482aa ("crypto: aes - Add CBC and CBC-CTS support using library")
> 
> in v7.3, the generic "cbc(aes)" was built from the cbc template, so
> v7.2 and earlier need "pre: aes cbc", even with
> CONFIG_CRYPTO_AES=y. That is how the problem was found, in a 6.18 VM
> that could not use its virtio-pmem device. This patch applies to those
> trees unchanged but does not fix them. 7.3.y can take it as it is.
> 
> Tested in QEMU (x86_64) on v7.4-rc7 with CRYPTO_AES=m: the commands
> above fail without this patch and succeed with it, and virtio_pmem then
> loads as well. dracut 060 puts aes.ko into an initramfs for virtio_pmem
> only with this patch. With CRYPTO_AES=y the problem does not occur.
> 
> Not tested on real hardware or on other architectures.

Rewrite the commit message yourself. Fully. Can't stand that QEMU
crap that models throw.

> 
> Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
> Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 7.2
> ---
> The 6.18.y version ("pre: aes cbc") follows as a reply to this mail, so
> that both can be reviewed together. It is meant to be applied only once
> this patch is in mainline.
> 
> Eric's conversion of encrypted-keys to the AES-CBC library (patch 19 of [1])
> would make the soft dependency unnecessary in mainline, but it is not
> stable material. If you would rather have a single patch for all trees,
> I can declare cbc here as well.
> 
> Tool use: I ran into the failure myself in a NixOS 6.18 VM, and used an
> LLM (Claude) to track this down.  The LLM then found out that mainline
> is affected in a different way, and assisted me with the test setup
> to check all this in a QEMU VM.

OK, so?

> 
> [1] https://lore.kernel.org/r/20260707053503.209874-1-ebiggers@kernel.org
> 
>  security/keys/encrypted-keys/encrypted.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/security/keys/encrypted-keys/encrypted.c b/security/keys/encrypted-keys/encrypted.c
> index fca809819f8e..32768ec21661 100644
> --- a/security/keys/encrypted-keys/encrypted.c
> +++ b/security/keys/encrypted-keys/encrypted.c
> @@ -1008,3 +1008,4 @@ module_exit(cleanup_encrypted);
>  
>  MODULE_DESCRIPTION("Encrypted key type");
>  MODULE_LICENSE("GPL");
> +MODULE_SOFTDEP("pre: aes");
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> 2.43.0
> 

Br, Jarkko
