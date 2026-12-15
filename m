Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365885;
	b=jpR47FliVPAKPZv9wIMmevyizjL52CwN/+AV6bZVDfgQb7YMx79dJS8Xi9lHlvcuMg13
	 Cc5epEdBQf6vc3hULOUmya4XQ7rDQTknhP54KYUAVUAp1hIlzgta/blM1rDX0NjZpL3jG
	 qN5npx98J4st2nwDVvd06BxjG+rjgYnYXdKt8BJnbYqalahED5fpKqckDpDRIIFd8QK13
	 EeBJ3ZyhFkfBf+x4Q/VtN4Vu6/F0T11HcILmhHPq0I8EyxDUWxjm0zDxkiUxgOn9+lTWf
	 lf1AflW4iuHaU2A9YfhY6u1fRUEw9Ldsjvd1EPftYxfSadYc1n3fo0w+W1I5+wfZkWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365885;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xz5lM66JRxIfvY5Cs7FOQ4N8pdBNnmyzMaObs+zfyMM=;
	b=H7NAIhq6aJDzGuIFxaBHMnxCvuzhiBxLEd2J2CPjWDNlLoiTydDVRGocKXhgGtsLzjKs
	 BP5uT/ij2Y7StaxQgbOWSeD1UnYjMUBeORZ7BwDwAviLlPalZjqfMjKd4wz0KycRTRCtS
	 or5i8wug0+IBoUvKrNiN6kbyvpDsmnQVSGNE5EtEw0dd9jWSwwhlxTYAB4W0Yu8mfUDul
	 Sr30KrGNQXvnWNNriNw2RAzmMX9qsk1GQ+t0ClvTLFEVonfO/9IhiiHgQTVsWIP19/6L4
	 ZSFTK3Hme73Af9/YhvM1jppt12YOW7QdgrGrhzXqadnBxRCQLR2hj8qJXkZIfGmbv/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndu6bXcR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECC6606A31D;
	Tue, 15 Dec 2026 20:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndu6bXcR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3CA41F00936;
	Tue, 15 Dec 2026 20:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365885;
	bh=Xz5lM66JRxIfvY5Cs7FOQ4N8pdBNnmyzMaObs+zfyMM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ndu6bXcR8/nqjbwHFCk6ZUcG6nKH0H1QVOH29SIK9xu1AeJ7a5KeXDm0TuUGbv2Ok
	 KbhuIuL9VO2zgMiGmxQhnzJj2OFD4I/SPbf8YPR99lozUKFlJ04/zYf0GFf0cudsm2
	 PpLtH6rvtwfR4Hm3cp3JUSDQbbrvvmh3v8VVJ9LalwWz5zNzbyIHwsFlDrHwRjCGk8
	 GXu3A2L9NHdpOLAtq3Ny0+tOXntDG/Zm1/Rs3FTTQhPqB8AFQ5jb6h8/qEw3TfdxFR
	 l0HgHlU+dRgdzurlFskaDqYP7uiijQHyk3g1jopwZFNioTTWJhn9dfGgXU9+wdM4uv
	 DIUcXjFfObH9A==
Date: Tue, 15 Dec 2026 20:18:03 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Volker Diels-Grabsch <v@njh.eu>
Cc: Mimi Zohar <zohar@linux.ibm.com>, David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Dan Williams <djbw@kernel.org>, keyrings@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] KEYS: encrypted: Don't fail module init if cbc(aes)
 is unavailable
Message-ID: <20261215201803.GC3183571@google.com>
References: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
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
In-Reply-To: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>

On Tue, Dec 15, 2026 at 08:41:44PM +0100, Volker Diels-Grabsch wrote:
> init_encrypted() allocates "cbc(aes)" only to read its IV size and
> block size, and fails the module init if the cipher cannot be
> instantiated at that moment. That is the case where the modules
> providing it are neither loaded nor loadable through request_module(),
> as in an initramfs or VM image whose module set was computed from
> modules.dep: encrypted-keys has no symbol dependency on them.
> 
>   (with CONFIG_CRYPTO_AES=m on >= v7.3)
>   (with CONFIG_CRYPTO_CBC=m on < v7.3)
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
> This was found on a 6.18 VM whose initramfs lacked cbc.ko.
> 
> Both sizes are AES_BLOCK_SIZE for "cbc(aes)", and encrypted.c already
> relies on that for its IV buffers and padding. Use the constant and
> drop the allocation, so that the module can always be loaded. The
> cipher is still allocated whenever a key is encrypted or decrypted. If
> it is unavailable then, only that operation fails, with:
> 
>   trusted_key: encrypted_key: failed to load cbc(aes) transform (-2)
> 
> Tested in QEMU (x86_64) on v7.4-rc7 and v6.18.68 with CRYPTO_CBC=m and
> with CRYPTO_AES and CRYPTO_ECB built in or modular. In the
> configurations named above, the commands fail without this patch. With
> it, encrypted-keys, libnvdimm, nd_pmem, nd_btt and virtio_pmem load
> with insmod in modules.dep order and no modprobe. Key blobs written by
> an unpatched kernel load on a patched one and the other way round.
> 
> Not tested on real hardware or on other architectures.
> 
> Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
> Cc: stable@vger.kernel.org
> Signed-off-by: Volker Diels-Grabsch <v@njh.eu>

Reviewed-by: Eric Biggers <ebiggers@kernel.org>

- Eric
