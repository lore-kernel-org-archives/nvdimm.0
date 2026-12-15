Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.10.199.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363108;
	b=vMkUr1BgSHCCt+UO8q6Bd1nPNo1SFZOCDqZWboO0apaJ7HRJP1+uJeNveDtR2miYpGnL
	 jlGJuAAeAdcB/owZ1668BXsYa/IFOj0v6wU9nyie9ym7eqPJrWSLv0RkdUUI4onBjAwfH
	 C+b63l/f4Un7lKPFAqSRVVXcxoOYOvDPrdzz1Zn8hiB4XrNhjIfbWqOwsLDtSTUjpXwZf
	 9/Hn06nVFJ6n6d+7PG7nfNs2YhYdYmZ0iqZmW3NskCQ3MRbzli5ZkZDvvMELpx1yViqOA
	 ptPshkNq4na4Iui3EIYAIJ+b6ZpzR0B02fcxj+dzWqB4SSl+hkOiZkEA6DcKuJHfDMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363108;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WRHHwMU7YCWZtA2A38hp4GLYx0p4QH1axkMUN3xH86g=;
	b=QhOJ8E6l1dlB2xp1CQ4hDo1oEahJj/j8uRxuETmvmjAyNraliMI7Qsd8d0iXhm1HVL64
	 23ZqY6/xLV7mrmJIfdfPKK43MqWPfDsOM/rx/pTa40TpOxnBhSX/gOuwrRs6gzRPk2mhw
	 za+T8vnO+6ONlhADlhYkW08nYF8X0SCLz62rJn5yp77Vdr9MuW8dZjiDRsQES1qvdL5VS
	 1zkFLX67zcIvc4AfYG0UQG9rqY8XglMBtzGbuoYVfhTo1H2tZG9/QCi3L26ABooF4RlVv
	 AYx+KAH94RpmWVxMHlulNWfpD2Bsw4aCpJs3SwL6RL/8YWR/VU/v5b1OIXTD9qQFY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=njh.eu;
	spf=pass smtp.mailfrom=njh.eu;
	arc=none smtp.remote-ip=85.10.199.6
Received: from mail.notjusthosting.com (mail.notjusthosting.com [85.10.199.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6513D606A31D;
	Tue, 15 Dec 2026 19:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6513D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=njh.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=njh.eu
Received: from dynamic-2a02-3100-1ace-8b00-f606-adec-f3fd-b6f9.310.pool.telefonica.de ([2a02:3100:1ace:8b00:f606:adec:f3fd:b6f9] helo=vlap)
	by mail.notjusthosting.com with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.89)
	(envelope-from <v@njh.eu>)
	id 1xdYFM-0003q4-J5; Tue, 15 Dec 2026 20:31:36 +0100
Date: Tue, 15 Dec 2026 20:31:35 +0100
From: Volker Diels-Grabsch <v@njh.eu>
To: sashiko-reviews@lists.linux.dev
Cc: Mimi Zohar <zohar@linux.ibm.com>, David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Eric Biggers <ebiggers@kernel.org>, Dan Williams <djbw@kernel.org>,
	keyrings@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-crypto@vger.kernel.org, nvdimm@lists.linux.dev
Subject: Re: [PATCH] KEYS: encrypted: Add soft dependency on aes
Message-ID: <ayGVlxJxiM6HTS8d@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
References: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
 <sashiko-outbox-271276@kernel.org>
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
In-Reply-To: <sashiko-outbox-271276@kernel.org>

sashiko-bot@kernel.org wrote:
> - [High] KEYS: encrypted: missing Signed-off-by trailer in commit
>   message

My mistake.

> - [Medium] KEYS: encrypted: pre: aes softdep bypasses arch-accelerated
>   AES modules

Correct. aes-neonbs on arm and arm64 is registered with module_init()
and is only loaded through request_module() for "crypto-cbc(aes)",
which crypto_larval_lookup() skips once aes.ko has registered
cbc-aes-lib.

Alas, I have no arm64 setup to confirm this.

The suggested "pre: crypto-cbc(aes)" does work with kmod 31 and dracut
060 on x86, but the review of the 6.18.y version found a second gap in
the list there, so I will not go on with soft dependencies.

v2 will remove the allocation from init_encrypted() instead: the IV
size and block size it reads are AES_BLOCK_SIZE for "cbc(aes)", and
without it the module no longer depends on the cipher being available
at load time.


Best regards,
Volker

-- 
.---<<<((()))>>>---.
|      [[||]]      |
'---<<<((()))>>>---'
