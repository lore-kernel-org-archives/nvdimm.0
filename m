Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454561;
	b=YRLtTxSSA3xxuEtYnazcbn7PQ5c2nZ+mrDmIcXF0VwAjsoE9M8aYEHDSuhr/I+uGE/Jg
	 tXa+oIApKmiSxZHBCm/pZF0W0tAyIcjEocQToLuEkX2nxkMHc9Z/cxY8hxtShVCo0ZO0G
	 4mcMDNASlMaG7UzIYMENjTm3oFVFB7CgHBEiR0YYtdTXt69Si49S4dEvQuXyULvmKAwpQ
	 rZj4mgg8S0cIsxpSDLe4rFsrbjN3HYaXdqBIomw5G/yPk44lab3mPBKaF+KG7UBg8j7bn
	 W1/Gz8QTNM8mW1mXAGjW+VF/rIXeEHrDFk6v724uxxyFtGWyuMULHf8NLMaeh6gNd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454561;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Um/cKO07UpFViSMG4un/Q+wCqwB+3VnFeCbbTO1cWbk=;
	b=rtqsfrRBfWkTZS1hTNqtF/sTPMr4eeIxqaWOTDBi5yHX2GqAWTofFQ9rTJbfowlmVbQM
	 9vExCpUXkPI3kiubP6aCDX0QCscHlQq6Qqo10zM32j5+iHHjOxcqV6/jpsxnfSWGYgQQN
	 Z/V9b73/s9hMf13BCqXKX18w069PFYMeX+RjjOIn27nJNWpL4QigPpTkvo8Akn5qp3Fa4
	 PFe9orjDJBObIWcZXx4PF/jYYzk33/AnzSyKdiVf+MewyIRv1myWVUqDnPgUWErRbjZ4H
	 d4XfQOWNzxOHXcOcA6aOLZgYKQYclgkbE5c6sjZ1MqEG352IZs24IqV56OiCBg8ukcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRT4k6jd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66216606A33F;
	Wed, 16 Dec 2026 20:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRT4k6jd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE40D1F00936;
	Wed, 16 Dec 2026 20:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454561;
	bh=Um/cKO07UpFViSMG4un/Q+wCqwB+3VnFeCbbTO1cWbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZRT4k6jdyiiJ/YfK/bCK7Vmg9F7FD1Aty+p2ggF/Qb82Ns1AjQfNr8ul+3m9+9311
	 rD+fBLwHLsRZ/fMwlu1BrGp63jkOdiS+i7c5W0qZBSzrFvFvYBH7st2119cqwMsLNN
	 vXHpee/UpB8OuyanWCwaQEj76Vs2aklvD/8+v/C/u89do/d+OVCKXqGm52cpX0jL1n
	 MXSBvn/+Hpzo7aBrBlLtRs07f2XQjsBWRysuqjrJRfb1+M6jk+JvPIvvh4/lJuF7iI
	 DERExy+fGOHMSSstMbuDtbY2DxE1vnvmnED68ChmP3kheMGL1O4OdKTDBHUbtVVfjy
	 5x191ekW+A9vw==
Date: Wed, 16 Dec 2026 12:55:59 -0800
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
Message-ID: <20261216205559.GA11875@quark>
References: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
 <20261215201803.GC3183571@google.com>
 <ayGvDIXL4yrTgF5U@kernel.org>
 <7e091cac789b1d580e0eb938eb534be8334f77f4.camel@linux.ibm.com>
 <20261216193144.GA2008@quark>
 <e9e7c29f0bf5725adf4522017f05905d84b5947f.camel@linux.ibm.com>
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
In-Reply-To: <e9e7c29f0bf5725adf4522017f05905d84b5947f.camel@linux.ibm.com>

On Wed, Dec 16, 2026 at 03:16:53PM -0500, Mimi Zohar wrote:
> On Wed, 2026-12-16 at 11:31 -0800, Eric Biggers wrote:
> > On Wed, Dec 16, 2026 at 11:58:07AM -0500, Mimi Zohar wrote:
> > > With this patch, encrypted-keys can load even when "cbc(aes)" isn't available at
> > > init time, and cipher allocation happens later when encrypting or decrypting a
> > > key. However, if a system loads encrypted-keys and then enables
> > > kernel.modules_disabled=1 before those crypto modules are loaded (and they
> > > aren't built in), wouldn't "cbc(aes)" remain unloaded — potentially breaking
> > > existing setups when an encrypted key is actually used?
> > 
> > kernel.modules_disabled=1 is rarely used, and anyone using it is surely
> > quite used to maintaining the list of modules that they explicitly load
> > at boot.  So I would be surprised if this issue is blocking.  I don't
> > recall people raising this with any of the other uses of the traditional
> > crypto API, which is fundamentally based on dynamic loading.  There are
> > many other examples where crypto allocations in initcalls have been
> > removed, and this issue hasn't gotten raised.
> > 
> > If it's truly a real problem though, then this is just yet another
> > example of why directly-linked library functions are better...
> > 
> > Note that the AES-CBC library is available in 7.3 and later.  So we
> > could go ahead and switch encrypted-keys to it on mainline, but with two
> > caveats:
> > 
> > * The change won't be backportable to earlier kernels, as the AES-CBC
> >   library has a lot of dependencies.
> > 
> > * The AES-CBC library is currently slower than crypto_skcipher on some
> >   platforms, as not all the arch-optimized AES-CBC code has been
> >   integrated yet.  (I am working on it; x86 for instance was done in
> >   7.4.)  This might be acceptable for encrypted-keys, though.
> > 
> > One option is two commits on mainline: one that adds module softdeps on
> > "aes" and "cbc", and the next which switches to the AES-CBC library (and
> > drops the module softdeps added by the previous commit).
> > 
> > I wrote an experimental patch for the library conversion earlier:
> > https://lore.kernel.org/linux-crypto/20260707053503.209874-20-ebiggers@kernel.org/
> > (It may still need some work, and it would need to be resent.)
> 
> What do you think about a hybrid approach that can be easily backported for now?
> Keep the existing aes_get_sizes() so early loading still happens when available,
> without failing init_encrypted() or needing the AES-CBC library backported.
> Going forward, we can switch to the AES-CBC library once it's ready.

If you want to do that, sure.

- Eric
