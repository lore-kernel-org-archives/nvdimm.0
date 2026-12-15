Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369617;
	b=ydOC6r4117kIXE7BwF+VsjazqIrQM1ayVOtaAlHjSbuIlhDprT8JguKa5QtBsubYO7QA
	 G5pVxwcyIfVYUkg5TzVFPnpPF7IOnUOa0qHgYfWjAIYcLkqyYpkDL5kxdmz9KRytihXTm
	 Z1BBizr7ZnG+idg2QEPFS8bIOXTeHMaDSli2ZWv+AZFlga4xAqyHrFUxSAl7vSd7cWcHz
	 /+S/WdTf2V8a0gjkS52q7e1STKpBYUrf6xVThyJhtmYC3hh1R2pB2b461k6jQjpr1aMeI
	 XEJT7O8ktfGGvbOuIQ4PoksF/Wn3KRE8c7/o/CEzos8xI/+BuxbSY5i3E+7KYFPrtbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369617;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L5D7N2rzySpRxYxCQxxVVYHq2NiZunsMmnXw04Z4W3o=;
	b=tNW7nr0hvCHI7ApPE2yUx6zrIItxUpVI/uk9DKdAvm0yB7z5RmmuwDi3vb2Kvkwtvqo1
	 NwRfWwfFfVbTWkHDu4U4dKNLBcj1+iX4khZQJqWIELP/Q5dfqGs0jVvwTf4x5xAbfPcQ9
	 jJXpJgNw3QWheM1yYw9xWcDqV/YqLyGwOI4TOVaKlwcBfBFrCRf5gwHo+z4TpEVjdHggC
	 01IxP9HtVFQUxejLIlRDcADDwXrlsKsgCowojAADO4uANl0Idddg0Y2wsoI59tFbDc8Fh
	 cqVl/vUOGH/Sb4IjkbyYeT6Qs3Ll/7bDY/l/w93a6dixlzjQycN4ogDwuA2MSAULpbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVVJkXWw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 50B7D606A31D;
	Tue, 15 Dec 2026 21:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVVJkXWw
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 58F0C1F00936;
	Tue, 15 Dec 2026 21:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797369616;
	bh=L5D7N2rzySpRxYxCQxxVVYHq2NiZunsMmnXw04Z4W3o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AVVJkXWwDzjIaugFvrlqCD7aqq1Y9gAFqeO3sJdbPZ2/zP5mGZj+L6xT6LqL9fr/g
	 rqpXoxaos8qA3K9uIuLQteQUKCXyz5grd9tqaJhNpeFZBsOBASASnNvJagrCIujcC5
	 /TslvMf575xQVvcny1bchr77vDhVJqWF2CoYSC9Nexs8iuLpW5kwyB4kolS8h1rBoq
	 GFn3dIB8FhVeny+Ral9/tfKkw6GLElnBEJDyFiBI/RDs8EDjkPi6ITAWf/iOxinMfN
	 AboPKzIGDEX7QYzMb/NQFQWGzU9h50eKkpmmeFOtCqzlSo8zki1kRhbCQi+xdcX5Kx
	 RYOfEuvC+l2Mg==
Date: Tue, 15 Dec 2026 23:20:12 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Volker Diels-Grabsch <v@njh.eu>, Mimi Zohar <zohar@linux.ibm.com>,
	David Howells <dhowells@redhat.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Dan Williams <djbw@kernel.org>, keyrings@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] KEYS: encrypted: Don't fail module init if cbc(aes)
 is unavailable
Message-ID: <ayGvDIXL4yrTgF5U@kernel.org>
References: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
 <20261215201803.GC3183571@google.com>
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
In-Reply-To: <20261215201803.GC3183571@google.com>

On Tue, Dec 15, 2026 at 08:18:03PM +0000, Eric Biggers wrote:
> On Tue, Dec 15, 2026 at 08:41:44PM +0100, Volker Diels-Grabsch wrote:
> > init_encrypted() allocates "cbc(aes)" only to read its IV size and
> > block size, and fails the module init if the cipher cannot be
> > instantiated at that moment. That is the case where the modules
> > providing it are neither loaded nor loadable through request_module(),
> > as in an initramfs or VM image whose module set was computed from
> > modules.dep: encrypted-keys has no symbol dependency on them.
> > 
> >   (with CONFIG_CRYPTO_AES=m on >= v7.3)
> >   (with CONFIG_CRYPTO_CBC=m on < v7.3)
> > 
> >   # echo /bin/false > /proc/sys/kernel/modprobe
> >   # modprobe encrypted-keys
> > 
> >   trusted_key: encrypted_key: failed to alloc_cipher (-2)
> > 
> > With NVDIMM_KEYS enabled, libnvdimm needs key_type_encrypted, so it
> > cannot be loaded either, nor can nd_pmem, nd_btt and virtio_pmem. A
> > pmem device is then unusable although no encrypted key is involved:
> > 
> >   libnvdimm: Unknown symbol key_type_encrypted (err -2)
> > 
> > This was found on a 6.18 VM whose initramfs lacked cbc.ko.
> > 
> > Both sizes are AES_BLOCK_SIZE for "cbc(aes)", and encrypted.c already
> > relies on that for its IV buffers and padding. Use the constant and
> > drop the allocation, so that the module can always be loaded. The
> > cipher is still allocated whenever a key is encrypted or decrypted. If
> > it is unavailable then, only that operation fails, with:
> > 
> >   trusted_key: encrypted_key: failed to load cbc(aes) transform (-2)
> > 
> > Tested in QEMU (x86_64) on v7.4-rc7 and v6.18.68 with CRYPTO_CBC=m and
> > with CRYPTO_AES and CRYPTO_ECB built in or modular. In the
> > configurations named above, the commands fail without this patch. With
> > it, encrypted-keys, libnvdimm, nd_pmem, nd_btt and virtio_pmem load
> > with insmod in modules.dep order and no modprobe. Key blobs written by
> > an unpatched kernel load on a patched one and the other way round.
> > 
> > Not tested on real hardware or on other architectures.
> > 
> > Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Volker Diels-Grabsch <v@njh.eu>
> 
> Reviewed-by: Eric Biggers <ebiggers@kernel.org>

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

> 
> - Eric

Br, Jarkko
