Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449508;
	b=n05rd1r8A7qoGsBFcLvPjMMMRbSGalmxACER1GhQluqdESyBbSaoxXos3P0D5dF+b1Pf
	 9nqFzVlSPTXdrvHJA+BbGrleKX9OYdfI8ouZs2bXFeL7CYy4DCp+aDmTlz8Nq8XOaZH08
	 uF97iwuuGciQ4/Mk3iS7NQfRO3q4tMViStK/ygF5LgvYFdRdY/Yb4HEugq3fIDxwq7KoM
	 Jl17zVaPXbB7IWOeDuK4zZMv9DkCVrWDJZ4HuQ42lrOStBlYFdg6wF+zLTygXh3EMTNGe
	 k8N04CjH6R/8fa/tqm9HW5UCvZ2do6kIlQ09P9MCpKMkayhTJZyJjYEvBci5Sz3eFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449508;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=OHmsNET644ZXbpa+lU68gGXufmeCAtQqDsxPnfZdYrE=;
	b=I+E6byB1LnFHInynkCdoXlsvLXyk9kwpu0of/Vnt6kIOpiUDOttxgddNgIBBNe933zZ1
	 F9QUB1cLCB7IYsq/m2Fs/bTmaxbOFAscmUX6fGSQwy1X/P8fs+Mwj5lXSomBMEoMw0Pvi
	 pH35Fa1td5HhyOoI7lur38KNn3xsWsWqv3PANinDtDgE+/eYQCyVXST23+RUGJp+fzUAr
	 C53CJN4kr0VfPqmF72QRbjftb/vBft1uxqDDOiNMKx1/QB8BmRdWlqs1ZbmUBV6BtRDW1
	 aIeOfO8trFTFVpEO/bmqlGu9OF8ndnKBQXnYuwPwJU3baNFc3zVy2uT9Mektoea9b8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goAAy4aJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458A9606A339;
	Wed, 16 Dec 2026 19:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goAAy4aJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96551F00936;
	Wed, 16 Dec 2026 19:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449507;
	bh=OHmsNET644ZXbpa+lU68gGXufmeCAtQqDsxPnfZdYrE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=goAAy4aJegit3j869Pyad4VNekcxwQ4Wdsx253EB8EIKHMOsTHG8vrZkXGzJ6zov6
	 KaUzuaA/pUnYXDR50Ni02guhIXKA4v++PduXjdrFmCz4KgQG3rAFPHsMecB6xFwYls
	 WaNGwjvwkEN3UyeHv3APL/07uf137w3Subbww7DaMupioigKhD0RxIx+KtUid5Gc5k
	 gVZ9CdTZDhwqlq9svixH4r39UmizMNBxiOTulof+lgrTxMgoBwKBsuLwt8PT93IW/g
	 iu+OuSCKMigBGq0vGhRiI4QKzAwVXZc92LKEs4zqnEUabtzG9h6BE/IkLUPbgrQf43
	 PlHemves5yrfg==
Date: Wed, 16 Dec 2026 11:31:44 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Mimi Zohar <zohar@linux.ibm.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, Volker Diels-Grabsch <v@njh.eu>,
	David Howells <dhowells@redhat.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Dan Williams <djbw@kernel.org>, keyrings@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] KEYS: encrypted: Don't fail module init if cbc(aes)
 is unavailable
Message-ID: <20261216193144.GA2008@quark>
References: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
 <20261215201803.GC3183571@google.com>
 <ayGvDIXL4yrTgF5U@kernel.org>
 <7e091cac789b1d580e0eb938eb534be8334f77f4.camel@linux.ibm.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7e091cac789b1d580e0eb938eb534be8334f77f4.camel@linux.ibm.com>

On Wed, Dec 16, 2026 at 11:58:07AM -0500, Mimi Zohar wrote:
> With this patch, encrypted-keys can load even when "cbc(aes)" isn't available at
> init time, and cipher allocation happens later when encrypting or decrypting a
> key. However, if a system loads encrypted-keys and then enables
> kernel.modules_disabled=1 before those crypto modules are loaded (and they
> aren't built in), wouldn't "cbc(aes)" remain unloaded — potentially breaking
> existing setups when an encrypted key is actually used?

kernel.modules_disabled=1 is rarely used, and anyone using it is surely
quite used to maintaining the list of modules that they explicitly load
at boot.  So I would be surprised if this issue is blocking.  I don't
recall people raising this with any of the other uses of the traditional
crypto API, which is fundamentally based on dynamic loading.  There are
many other examples where crypto allocations in initcalls have been
removed, and this issue hasn't gotten raised.

If it's truly a real problem though, then this is just yet another
example of why directly-linked library functions are better...

Note that the AES-CBC library is available in 7.3 and later.  So we
could go ahead and switch encrypted-keys to it on mainline, but with two
caveats:

* The change won't be backportable to earlier kernels, as the AES-CBC
  library has a lot of dependencies.

* The AES-CBC library is currently slower than crypto_skcipher on some
  platforms, as not all the arch-optimized AES-CBC code has been
  integrated yet.  (I am working on it; x86 for instance was done in
  7.4.)  This might be acceptable for encrypted-keys, though.

One option is two commits on mainline: one that adds module softdeps on
"aes" and "cbc", and the next which switches to the AES-CBC library (and
drops the module softdeps added by the previous commit).

I wrote an experimental patch for the library conversion earlier:
https://lore.kernel.org/linux-crypto/20260707053503.209874-20-ebiggers@kernel.org/
(It may still need some work, and it would need to be resent.)

- Eric
