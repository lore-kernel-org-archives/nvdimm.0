Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.10.199.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363720;
	b=gqOelsS4MB0CKcbGLXBbhpWWPRQ748MsenBwlk/uXk/UJXVYGU1+TaEWZLm4qBNxn4Kc
	 Rrd8jYDv0+HS5cGlUDxVzjQ+al1otX7O511ClWapB7OCRKDu+Q1Qr2m033FGPd1l8Gjqe
	 RvmgtMcuuKvpa9qOQcW2CKVh/vgu5XjqLp3LTan5eBZJk52Qg0I1XJofCIZjiMNgXGDWs
	 0+Saw4tcodKMuZmBWFhwsfSSw0vWQPIbF3Um9oo+Y8vD4YcDr3WSx9lh80NNLkY/A7oAJ
	 oll9fyxBOpVedj5y61YmUz17PWlkfluAvHjpbkIRMlwEY4UswgQvDYBbjz8g+oSr8gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363720;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=3xTmeplqQ1X+8C0Jt+ICg9eF8cQ45ybIIMmOXyg7wig=;
	b=K+lSU4sqPX2cnENjLiFIQ1LkGUgnoHJMObRX0SOzzqPAV8fjjEY1F1xmzfOqID5aTJAh
	 IqBq0+uABWfJ08T3bgaiDh5i34orAMNYlDsx2NMkTfQnu7eg1ytQMLUbeeGLtJGlBkse+
	 OXe5JJnehWP4tm9Dl81qIA+JQq6UkofKGtE/rQ4WLyltfNKRrgOgAdoOXUT7S2ZN/Q0ME
	 1NxuozkiLhVLojVwq3l4d+RFQ02SGvvPD6MyfjvUoG2UDNWnR89NCroebofx2K+ix/rnR
	 PMTI60fF8MklWxsAkl4OPD7EmNgbHwx1W+0+yOENM9aT0p64uGrW6JBBGuA/M0jr37g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=njh.eu;
	spf=pass smtp.mailfrom=njh.eu;
	arc=none smtp.remote-ip=85.10.199.6
Received: from mail.notjusthosting.com (mail.notjusthosting.com [85.10.199.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC40A606A31D;
	Tue, 15 Dec 2026 19:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC40A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=njh.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=njh.eu
Received: from dynamic-2a02-3100-1ace-8b00-f606-adec-f3fd-b6f9.310.pool.telefonica.de ([2a02:3100:1ace:8b00:f606:adec:f3fd:b6f9] helo=vlap)
	by mail.notjusthosting.com with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.89)
	(envelope-from <v@njh.eu>)
	id 1xdYPB-0003tT-Ap; Tue, 15 Dec 2026 20:41:45 +0100
Date: Tue, 15 Dec 2026 20:41:44 +0100
From: Volker Diels-Grabsch <v@njh.eu>
To: Mimi Zohar <zohar@linux.ibm.com>, David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Eric Biggers <ebiggers@kernel.org>, Dan Williams <djbw@kernel.org>,
	keyrings@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v2] KEYS: encrypted: Don't fail module init if cbc(aes) is
 unavailable
Message-ID: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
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

init_encrypted() allocates "cbc(aes)" only to read its IV size and
block size, and fails the module init if the cipher cannot be
instantiated at that moment. That is the case where the modules
providing it are neither loaded nor loadable through request_module(),
as in an initramfs or VM image whose module set was computed from
modules.dep: encrypted-keys has no symbol dependency on them.

  (with CONFIG_CRYPTO_AES=m on >= v7.3)
  (with CONFIG_CRYPTO_CBC=m on < v7.3)

  # echo /bin/false > /proc/sys/kernel/modprobe
  # modprobe encrypted-keys

  trusted_key: encrypted_key: failed to alloc_cipher (-2)

With NVDIMM_KEYS enabled, libnvdimm needs key_type_encrypted, so it
cannot be loaded either, nor can nd_pmem, nd_btt and virtio_pmem. A
pmem device is then unusable although no encrypted key is involved:

  libnvdimm: Unknown symbol key_type_encrypted (err -2)

This was found on a 6.18 VM whose initramfs lacked cbc.ko.

Both sizes are AES_BLOCK_SIZE for "cbc(aes)", and encrypted.c already
relies on that for its IV buffers and padding. Use the constant and
drop the allocation, so that the module can always be loaded. The
cipher is still allocated whenever a key is encrypted or decrypted. If
it is unavailable then, only that operation fails, with:

  trusted_key: encrypted_key: failed to load cbc(aes) transform (-2)

Tested in QEMU (x86_64) on v7.4-rc7 and v6.18.68 with CRYPTO_CBC=m and
with CRYPTO_AES and CRYPTO_ECB built in or modular. In the
configurations named above, the commands fail without this patch. With
it, encrypted-keys, libnvdimm, nd_pmem, nd_btt and virtio_pmem load
with insmod in modules.dep order and no modprobe. Key blobs written by
an unpatched kernel load on a patched one and the other way round.

Not tested on real hardware or on other architectures.

Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
Cc: stable@vger.kernel.org
Signed-off-by: Volker Diels-Grabsch <v@njh.eu>
---
v2:
 - New approach and new subject (v1: "KEYS: encrypted: Add soft
   dependency on aes"). The Sashiko reviews of v1 showed that a list of
   soft dependencies cannot be right in general: "pre: aes" would keep
   aes-neonbs on arm and arm64 from being loaded on demand, and the
   6.18.y version also needed ecb (confirmed with CRYPTO_ECB=m).
   Removing the allocation needs no such list.
 - The separate 6.18.y patch from v1 is no longer needed. Please
   disregard it.
 - Add the missing Signed-off-by.

v1: https://lore.kernel.org/r/ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu

Stable: this applies to 7.3.y and 6.18.y unchanged. 6.12.y and older
need the context adjusted.

Tool use: I ran into the failure myself in a NixOS 6.18 VM, and used
an LLM (Claude) to track this down.  The LLM then assisted me with the
test setup to check everything in a fresh QEMU VM, and also assisted
with the patch creation.

 security/keys/encrypted-keys/encrypted.c | 27 ++++--------------------
 1 file changed, 4 insertions(+), 23 deletions(-)

diff --git a/security/keys/encrypted-keys/encrypted.c b/security/keys/encrypted-keys/encrypted.c
index fca809819f8e..1afe2d707add 100644
--- a/security/keys/encrypted-keys/encrypted.c
+++ b/security/keys/encrypted-keys/encrypted.c
@@ -42,8 +42,8 @@ static const char blkcipher_alg[] = "cbc(aes)";
 static const char key_format_default[] = "default";
 static const char key_format_ecryptfs[] = "ecryptfs";
 static const char key_format_enc32[] = "enc32";
-static unsigned int ivsize;
-static int blksize;
+static const unsigned int ivsize = AES_BLOCK_SIZE;
+static const int blksize = AES_BLOCK_SIZE;
 
 #define KEY_TRUSTED_PREFIX_LEN (sizeof (KEY_TRUSTED_PREFIX) - 1)
 #define KEY_USER_PREFIX_LEN (sizeof (KEY_USER_PREFIX) - 1)
@@ -80,22 +82,6 @@ module_param(user_decrypted_data, bool, 0);
 MODULE_PARM_DESC(user_decrypted_data,
 	"Allow instantiation of encrypted keys using provided decrypted data");
 
-static int aes_get_sizes(void)
-{
-	struct crypto_skcipher *tfm;
-
-	tfm = crypto_alloc_skcipher(blkcipher_alg, 0, CRYPTO_ALG_ASYNC);
-	if (IS_ERR(tfm)) {
-		pr_err("encrypted_key: failed to alloc_cipher (%ld)\n",
-		       PTR_ERR(tfm));
-		return PTR_ERR(tfm);
-	}
-	ivsize = crypto_skcipher_ivsize(tfm);
-	blksize = crypto_skcipher_blocksize(tfm);
-	crypto_free_skcipher(tfm);
-	return 0;
-}
-
 /*
  * valid_ecryptfs_desc - verify the description of a new/loaded encrypted key
  *
@@ -989,11 +975,6 @@ EXPORT_SYMBOL_GPL(key_type_encrypted);
 
 static int __init init_encrypted(void)
 {
-	int ret;
-
-	ret = aes_get_sizes();
-	if (ret < 0)
-		return ret;
 	return register_key_type(&key_type_encrypted);
 }
 

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0

