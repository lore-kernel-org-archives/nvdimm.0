Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.10.199.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359979;
	b=gJoCCcujDfqqMaFmr7D/l6O6JkSPZCw9t8+cYZFHIHUIubtRGTMi1/xvFYSkqYUOnROh
	 u0eQTfRHqb9SEfAJhuPmsCq/q4Xc3De3llg0x9eYX73I0mtiAgkti/fWTcnCSvEXyrftc
	 BTM+dxPhMyysH8kVx6U63jziVatt5h47Am8e5Yajic2XE3Y+XGDqXa7tR1CcDe8ENxn9N
	 8OBiNeQPiV4p7qhpfUeQkvw7+ZTOJ6ibdnVKue4/t2QNpN05/rOwTqeZWtihV2csfcyl+
	 o/ij8m6yX+Tb7UUTqwQjrgn6lisRxzit8RU1R5GlLxAY+kyEcwEV+Al+9LwtNC0HS5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359979;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=7PJm0N7rwA+cTOIqYtlhWpchd3scFed75PAE7IHTrPg=;
	b=nXHER394PsSOPIUNm7fQ/sXgtLeelnq0r1ev/2V7+V4jdNkWKUmAagjB3iZSq7OUJx2I
	 uvP7r3EMNjmmOae7jJOdz8mhiio78zYmfIOLXq8PWj67YDo74YTc/0g4ZkUCvysd08+Ms
	 EhY+2XcnO0F161nXwU0e2bsLeLZrjnuNU944r+sMZ0yNqYTAiRCXR+B7kKMVhFmqggikG
	 sGHMtWtLjrey01dWM2oie1Hdgi8qZLkZs6AkJuHO39r28rDH1F9DWXxrNyQaPoLbc5Otz
	 8OAEPVb8baZi0EMRgusAaZHPgJBqLzo3z8pzhhZupluczyhJSoLI5c6HdbAG+2TUsPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=njh.eu;
	spf=pass smtp.mailfrom=njh.eu;
	arc=none smtp.remote-ip=85.10.199.6
Received: from mail.notjusthosting.com (mail.notjusthosting.com [85.10.199.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83B8606A31D;
	Tue, 15 Dec 2026 18:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E83B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=njh.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=njh.eu
Received: from dynamic-2a02-3100-1ace-8b00-f606-adec-f3fd-b6f9.310.pool.telefonica.de ([2a02:3100:1ace:8b00:f606:adec:f3fd:b6f9] helo=vlap)
	by mail.notjusthosting.com with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.89)
	(envelope-from <v@njh.eu>)
	id 1xdXQl-0003bl-7j; Tue, 15 Dec 2026 19:39:19 +0100
Date: Tue, 15 Dec 2026 19:39:18 +0100
From: Volker Diels-Grabsch <v@njh.eu>
To: Mimi Zohar <zohar@linux.ibm.com>, David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Eric Biggers <ebiggers@kernel.org>, Dan Williams <djbw@kernel.org>,
	keyrings@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH] KEYS: encrypted: Add soft dependency on aes
Message-ID: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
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

init_encrypted() allocates "cbc(aes)" and fails the module init if that
does not succeed. With CONFIG_CRYPTO_AES=m the cipher is in aes.ko, and
because it is looked up by name, neither modules.dep nor
modules.softdep says so. The crypto API falls back on request_module(),
which cannot help where modprobe or aes.ko is missing, as in an
initramfs or VM image whose module set was computed ahead of time:

  (aes not loaded yet)

  # echo /bin/false > /proc/sys/kernel/modprobe
  # modprobe encrypted-keys

  trusted_key: encrypted_key: failed to alloc_cipher (-2)

With NVDIMM_KEYS enabled, libnvdimm needs key_type_encrypted, so it
cannot be loaded either, nor can nd_pmem, nd_btt and virtio_pmem. A
pmem device is then unusable although no encrypted key is involved:

  libnvdimm: Unknown symbol key_type_encrypted (err -2)

Add a soft dependency on aes, so that modprobe loads it before
encrypted-keys and image builders that follow soft dependencies include
it. Tools that read only modules.dep are not helped by this.

Backporting note: before commit

  20df21a482aa ("crypto: aes - Add CBC and CBC-CTS support using library")

in v7.3, the generic "cbc(aes)" was built from the cbc template, so
v7.2 and earlier need "pre: aes cbc", even with
CONFIG_CRYPTO_AES=y. That is how the problem was found, in a 6.18 VM
that could not use its virtio-pmem device. This patch applies to those
trees unchanged but does not fix them. 7.3.y can take it as it is.

Tested in QEMU (x86_64) on v7.4-rc7 with CRYPTO_AES=m: the commands
above fail without this patch and succeed with it, and virtio_pmem then
loads as well. dracut 060 puts aes.ko into an initramfs for virtio_pmem
only with this patch. With CRYPTO_AES=y the problem does not occur.

Not tested on real hardware or on other architectures.

Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 7.2
---
The 6.18.y version ("pre: aes cbc") follows as a reply to this mail, so
that both can be reviewed together. It is meant to be applied only once
this patch is in mainline.

Eric's conversion of encrypted-keys to the AES-CBC library (patch 19 of [1])
would make the soft dependency unnecessary in mainline, but it is not
stable material. If you would rather have a single patch for all trees,
I can declare cbc here as well.

Tool use: I ran into the failure myself in a NixOS 6.18 VM, and used an
LLM (Claude) to track this down.  The LLM then found out that mainline
is affected in a different way, and assisted me with the test setup
to check all this in a QEMU VM.

[1] https://lore.kernel.org/r/20260707053503.209874-1-ebiggers@kernel.org

 security/keys/encrypted-keys/encrypted.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/security/keys/encrypted-keys/encrypted.c b/security/keys/encrypted-keys/encrypted.c
index fca809819f8e..32768ec21661 100644
--- a/security/keys/encrypted-keys/encrypted.c
+++ b/security/keys/encrypted-keys/encrypted.c
@@ -1008,3 +1008,4 @@ module_exit(cleanup_encrypted);
 
 MODULE_DESCRIPTION("Encrypted key type");
 MODULE_LICENSE("GPL");
+MODULE_SOFTDEP("pre: aes");

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0

