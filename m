Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360620;
	b=Vszbn59fxsIdhtErTvRkYK5ErJUR2rl6CUws0M/Lh0pxCfbK1uFqPfV7DsLHQboPGfoh
	 hmkcu3+mktoxvv7gVUjOpIogb7TSCriLB0dTUKT49kOiWypG27IQhvjUMNDmtT511ncbG
	 ozKRECcPBbuNHf97VmXe0+HRicKwPP79NfWFG1sfdaUhwWSuG4BlePFPRAzVVP9nnrJ/2
	 5FMZFrLH53RNWKGESAMMNXqvN4YaAbeCqzR5f9GhKI2Z/BKaxr/n26PO7uB1NkM6YFfIu
	 fdQ3d5IQjrG59j6K34b4o7SGH2QDHNZ0cKSQ7MTBwX0VMcMX7OpecO9Wn5bjvbYXY7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+V6BT2FoU6fb2aQ47bSuOWbx3CCnjvkPm1j4R6KrH4o=;
	b=jOfQHb97FGANJlI73voH3d7xFT/xo8pZxHtP9cHpkNFv+2f0ztNM+Z7w+KfCcaqpT8QU
	 Ec0UrDEgOPz+FZvd7iasEu5fp1/ZDXpiqo+XHfp+ZwxdNjiVTh58oD98xob0dZLRjENhu
	 DeUzwjz1Y0OAVGve6uJOnhBDgVHU7XIqMvUItcmX1otl3OsJd+BimVy7sSB6yhpBCVkcu
	 JPD2KMm+Qoh2kQxsv1LG8foKZphqDmSQrM1damKTkLpVPfiJ1kVWaIgHj8IDUnd975cUu
	 M+8C0aWpVcRRqy3c+Y27/G/0N/QiHACNQDquYz+4d3Y8VHlrImjcyi5emyvdOfT/Kbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVFqvz2z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5708606A327;
	Tue, 15 Dec 2026 18:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVFqvz2z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECEC41F01567;
	Tue, 15 Dec 2026 18:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360620;
	bh=+V6BT2FoU6fb2aQ47bSuOWbx3CCnjvkPm1j4R6KrH4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UVFqvz2zMvf5Npp2Qwgl11ADWs/kDaim0xDTdezhI3uEMuQJ1qpdO1sAa0nHQWH9c
	 bl2OIKQjULRdUv6XefC0haU3GjfqUtmxOpdQQWZ6RiQaRBTt+fcMdpjk9dTD0XtOTl
	 J8fBYhOdKbPr/keZrNrDKYJO92JQWI+C7C9xC65RVa5sJcA6S5bxRBCuRTq4AS+q/+
	 h6jDM3Jmj46CmudJfKD5hSclfBQgYZmANp9ZOVpvJ9rsD8uZDW7Y0ccHinHc2gShzB
	 r18CCzMsHP52XzwyJscJdQE0GXX/AcAxbR8KHpGlH5EtyDONuqlipBUDwRRknt09Cd
	 tWEmbA+aqDUxA==
Message-ID: <sashiko-outbox-271276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KEYS: encrypted: Add soft dependency on aes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Volker Diels-Grabsch" <v@njh.eu>, "Mimi Zohar" <zohar@linux.ibm.com>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: "Paul Moore" <paul@paul-moore.com>, "James Morris" <jmorris@namei.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Eric Biggers" <ebiggers@kernel.org>, "Dan
 Williams" <djbw@kernel.org>, keyrings@vger.kernel.org, linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org, nvdimm@lists.linux.dev
In-Reply-To: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
References: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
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
Date: Tue, 15 Dec 2026 18:50:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KEYS: encrypted: missing Signed-off-by trailer in commit
  message
- [Medium] KEYS: encrypted: pre: aes softdep bypasses arch-accelerated
  AES modules
--

commit 8359b90fffc8e9eedd597c3e279fc01011189b50
Author: Volker Diels-Grabsch <v@njh.eu>

> KEYS: encrypted: Add soft dependency on aes
>
> init_encrypted() allocates "cbc(aes)" and fails the module init if that
> does not succeed. With CONFIG_CRYPTO_AES=3Dm the cipher is in aes.ko, and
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
> CONFIG_CRYPTO_AES=3Dy. That is how the problem was found, in a 6.18 VM
> that could not use its virtio-pmem device. This patch applies to those
> trees unchanged but does not fix them. 7.3.y can take it as it is.
>
> Tested in QEMU (x86_64) on v7.4-rc7 with CRYPTO_AES=3Dm: the commands
> above fail without this patch and succeed with it, and virtio_pmem then
> loads as well. dracut 060 puts aes.ko into an initramfs for virtio_pmem
> only with this patch. With CRYPTO_AES=3Dy the problem does not occur.
>
> Not tested on real hardware or on other architectures.
>
> Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
> Cc: <stable@vger.kernel.org> # see patch description, needs adjustments f=
or <=3D 7.2

[Severity: High]
This commit is missing a Signed-off-by trailer from the author
(Volker Diels-Grabsch <v@njh.eu>), which is required for kernel patches.

> diff --git a/security/keys/encrypted-keys/encrypted.c b/security/keys/enc=
rypted-keys/encrypted.c
> index fca809819f8e9..32768ec216616 100644
> --- a/security/keys/encrypted-keys/encrypted.c
> +++ b/security/keys/encrypted-keys/encrypted.c
> @@ -1008,3 +1008,4 @@ module_exit(cleanup_encrypted);
> =20
>  MODULE_DESCRIPTION("Encrypted key type");
>  MODULE_LICENSE("GPL");
> +MODULE_SOFTDEP("pre: aes");

[Severity: Medium]
Can preloading aes.ko bypass architecture-accelerated AES modules on
architectures like arm64?

Loading aes.ko registers generic skciphers (including cbc-aes-lib and
xts-aes-lib) at priority 110 on arm64, arm, powerpc, and s390.  Once
registered, crypto_larval_lookup() finds them via crypto_alg_lookup() and
skips request_module("crypto-%s", name).

Accelerated modules without module_cpu_feature_match(), such as
aes-neon-bs.ko on arm64, rely on that modalias to autoload.  If
encrypted-keys loads first with CONFIG_CRYPTO_AES=3Dm, they never load and
dm-crypt is stuck on single-block library loops for the system uptime.

Using crypto-cbc(aes) instead of aes in MODULE_SOFTDEP() would avoid
preloading only aes.ko.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ayGJVuk8EZ_9y6We@61=
53f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu?part=3D1
