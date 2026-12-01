Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088254;
	b=08nolJM2tQYtZcpJL0muaL2bzi+Ufmbefv6BWJP8hIsc7MuMLJwSLlCvMLeHfxH++wjQ
	 7+I21retqkHnHTR8RBPDCGE7wOKfxl8ZcBKoSfzMUFTMM2kBgcXjj33AOHJhljhylnjwU
	 9OMUpWOlFs0QRTsjIFSsL21P/NWXTAiPfi7KsgMQ/fM+V6B+so4D6Ix1CXyLZlrPhPDeV
	 19C41Cno8JMKxy7AnUiLNNs/rNRB5285V/PPkx5utEQ8JES/CmTE5JaV0gJn34Q/atWo6
	 MtwTxMah1u9edzdvkAiyWeO2HxPAbOqrQmZJscUplMtLJR3juiBCGibCPEkmlx0eHdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=656ncrlf5ttXkHiBDvrzhRvo9gsv9CQC4MurTqks0/k=;
	b=OLFS/iLRBjTvm6TOL5FmRTVwYtU8jXlIzumls9Mo3sUYNMThaN4eSytY3VVMj+nyig6k
	 6O1pTLiC/q9QaWOkuRwmzG3ts8C0ckzXyT2kkUm6xaIHGYJji9aXVDzk7Vn6axaC1RvPj
	 CZirOfECfiOfWZ9j9xvME4QwCBnrV2UETlILRjf0C9rq8VTvC8DFAWNaeTfwPwckrRICs
	 LQEjfkB4t08TtSxuQRxTtaS0ye1SeBJzCWzNNt7x7cvputz0aa4uuI+LoV7jPBDo1FMDF
	 //JOXWvJMP762WKf/PHe+FTgnYYt/Ip6hxjQqr2qd9MlkGL/KCGXANlvvwVIltbRyZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W53zQzEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3141B606A31A;
	Tue,  1 Dec 2026 01:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W53zQzEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80451F00897;
	Tue,  1 Dec 2026 01:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088253;
	bh=656ncrlf5ttXkHiBDvrzhRvo9gsv9CQC4MurTqks0/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W53zQzEmXqTMBAOhmPvfqwqTpBCAifJgsx/wth9XWj0sEiu7eqTV8NDsIPiOGIpyF
	 DVSNPcyN23aVERv5gl/drTGTYQb/9Mr8tkEq4oEEyDeOKMu7ycZ3keXOUBiBWRpzLA
	 /DJQDq0VKUJrWtbwdjbKtNGbbDVxvMLj3ODpB+IV2ia16iZ8K1b6mDViWhXYQ+0Lgt
	 5wRRMingHkl+v2VRTNwKEaiL9jUq6Y5Ti0YZ37A6hBejuuWGkSnVZnuZfMjzi0/97k
	 pdx41+lRDB+Ti/sBQMh3M/fxav46N40Y6dqOZoDgJt5OvU0o0utwiZP73DlZmsoT99
	 YYLHBIVlKFlGw==
Message-ID: <sashiko-outbox-242330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/5] selftests/dax: add devdax_discard tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>, djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261130012354.1894611-6-souravpanda@google.com>
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-6-souravpanda@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 01:24:12 +0000
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/dax: daxdev() defaults to /dev/dax0.0 without
  operator opt-in
--

commit 1e1297c97ec7f971120dea46ce76c41dea821f58
Author: Sourav Panda <souravpanda@google.com>

selftests/dax: add devdax_discard tests

This commit adds a kselftest for fallocate() hole punching and
madvise(MADV_REMOVE) discard on device-dax instances.

> diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testing=
/selftests/dax/devdax_discard.c
> new file mode 100644
> index 0000000000000..4fae31b186d8d
> --- /dev/null
> +++ b/tools/testing/selftests/dax/devdax_discard.c
> @@ -0,0 +1,250 @@

[ ... ]

> +#define DEFAULT_DAXDEV	"/dev/dax0.0"
> +#define DISCARD		(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE)
> +
> +static const char *daxdev(void)
> +{
> +	const char *p =3D getenv("DAXDEV");
> +
> +	return p && *p ? p : DEFAULT_DAXDEV;
> +}

[Severity: Medium]
Should daxdev() skip when DAXDEV is unset instead of defaulting to
/dev/dax0.0?

Because devdax_discard is registered in TEST_GEN_PROGS, a default kselftest
run executes it automatically, and discard_reads_zero and
close_preserves_data overwrite and punch holes at offset 0 of /dev/dax0.0
without saving or restoring existing persistent memory contents.  The sibli=
ng
test tools/testing/selftests/dax/dax-kmem-hotplug.sh skips unless the opera=
tor
explicitly opts in via DAX_KMEM_TEST_DEV for this reason.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130012354.1894=
611-1-souravpanda@google.com?part=3D5
