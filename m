Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150034;
	b=CXpIPlCdbAwRYWsRl+rL5AdbiTS2Mz4pixiZQhnALjjj3YrEc8LulB0PE2VQDSL+0Kjq
	 KXqxfAn7AbSFMFU5JXLkd9wKe6Usgbs6dv1WzGsjSJrXeQOitZygfl0sV1eDeW//qXot4
	 W51Ftx5chHBuZWt9GcioLnQyCA1+VP0o1d/tklzHvQm7a9qgbuZP2i4U+QB+FRf1jHZX1
	 FF9w71s0notytnJGtRNEQ4expq6xlcxDNRahODvwssNd1Bb1dxyTYa0zQsGrGIMCrvPUF
	 /zPAXCNhLPb1ZvwmyrzhpsBF5e1LwR+H71/kZzLWqx8rWAQvAfXFmsKtK3oteVnl2Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GhRr6BzIAyJb71K6SyiG0ArvC1wIOgZOznYdZe9duLc=;
	b=A+aNDpAMnq4GIH3yExRcWIL3eo/OGgE2+vLEypf3kFhIcjngeAIDqxav2vDsZ7InPPBH
	 /IvRuaWSkF/+rqCl+K5Bt5x+ZrG0WftOAE3raEW6XcEQ4Q/gJ9FqEuHpntucCeyfjUubv
	 lSIOOHp9NXdaAWCWJIY4HjBQUTszqvJbK9CgvnCZ9KxGuW+g1aYdzS2EmN26J1f140cUp
	 CaT1B1+M0+RfoFoxKtFqxt+IWCRPQyF9Keb/pTlelNw8qzX3QxMiEfzPD5lYreczLYwfZ
	 kduhHHRCV6zPLweyqlbLRrNDcTa8+aHPmqh/d9UFZ+kTEwF5O+itVHhFZ7ir/xx26Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=Jx2GAGn3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E22A606A320
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 18:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E22A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=Jx2GAGn3
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so18223436eec.1
        for <nvdimm@lists.linux.dev>; Tue, 01 Dec 2026 10:33:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150033; cv=none;
        d=google.com; s=arc-20260327;
        b=hfHiBfPYFPlUefRHLRBIuUqobhYMbMlYBCofuQGCAgWKtHamB/ojPblEvIL/awIZTb
         FIuJQ67MYfYm/n4Ai23kN+tF5eFROxRmWrBQDMoziZmzN0xqzTk+myivwKMPRaibXG0p
         B2AUd2ZqeSutPYHUxrgOsgrN6X3ER1oM2942qCl0n7Jd6017Fouuw1vRqrc26unvtebk
         XcPPSCBcdcBw3TSBsz8NlwxByHNh7A4CxISRagp78FT0WfxTorFYFm5Sni/I5bW7AKoI
         4H0lvYkKZHRvoqgiPuk2ga9vS1/5Aejl3oRLO96wYW+vf1apUe0zurek+R2QTq4bv8eg
         ohDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GhRr6BzIAyJb71K6SyiG0ArvC1wIOgZOznYdZe9duLc=;
        fh=7UYppgZ7EgdZSbT+DB0yKHklfrPyEqtH5bhJHQHJIRQ=;
        b=MQuYvzqH0KYL8w0XAW5QtuxT8umFL1c9vLE5SFfNw37eLq5CNleUbo2YaOY471CMRq
         CI6W37hSZvyIUwGteDsAltBMAvaecmFqNdQ8Svfx5hiQAJOI8b3HGjBJHX6Yp3cHdsYT
         +kf+PFJ4mkLn0jOlNdvKzXlWrrA0ml2MspU6cqBD+Am1KS5UUna09YW++AHg7jhJPguX
         Cf4sxiEEP5ZmoJJzWUUN4mEKXbYNMnZg2E3q7fTFtebNeyv94PJHO7vttwqkvrzoIoes
         hIlSIDJo8WNne/V5eVbVRo5x26hnzHWUlsRJ3Gc3rP04icGHxygQE7+8fd5y3MiQXbYb
         KCTg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796150033; x=1796754833; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GhRr6BzIAyJb71K6SyiG0ArvC1wIOgZOznYdZe9duLc=;
        b=Jx2GAGn3BhCjCXa4gHuWsofwq3+VtfTbg/oV6YjoySPawmkcoZuItSENibZkS2/CJv
         elcVwSJ/vPckCCwAfPpNaRnueURVIMMQ3lut+c+RxIf5ilc0t6v2LclvczFSThFNgN0a
         TKLZq63Fkrc/BeXcc+SpXP1L5I5Fmi1Omb0bUYt1OtPQBORGYpxLjdhlSHHFI5mQNlR3
         AJhT0xbXfc97+d4b/GrTK4zzwSVoa5guDP5ehUo26Vvw0pnUVHckd6N2kZfKvWYtib1r
         QiFFkD7M5JN7hovE6sJP0O4MSkLPGte5zRPRwL9j9p/kJIwE7ehAb2rI/Y0jmiW0UCyd
         xuvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150033; x=1796754833;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GhRr6BzIAyJb71K6SyiG0ArvC1wIOgZOznYdZe9duLc=;
        b=QDgXVhu75RWc987wWNixrJn0HLFLFtOu441RpZnNURsQUyIShNM6a6gngcti6IRkOG
         U8ZAILDFwzoMMFIGRv91jmrhQFzQobXjDY/FmgHxZu1x6Ss7gms+06waJf8bAdVtAne2
         QXVQEhQUeqn+g3old04IMXlPY5VwaZwgGyRQSQz+fAcFf4evmsnwe0nRGfk70eE9gsd8
         35wlzd2e21w/yMd7NPW/gUWbaEvYMMdlBnSQqLzwJKwGTgP/UtoX1NJalUA9MdTvcz2L
         YWVi5X64z8dodsSdb3Pxhj6lY16mqE0325Lp1w0YeQbXzt/NgO/FVydX9W8cwHj+pPeN
         q4IQ==
X-Forwarded-Encrypted: i=1; AL+hErEz+/SoKhgZiN1nTfXUAvlByVNx9WC+iX7/LcqNKG5BHeFjl5D0UYwCLwHdrP7Xate7yxtm8cw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/8yRXgBGOILbwFaQPOYUb9lqp7kkbFHYsIyfY+AO8xxXJ0tBC0
	A+2sCrEayrHAI7WUKhLyCwBJF5T/KsR8vOzHE1NYUE7NOPBxtTA0sKLnXNz18NNfC4EVYjH59iR
	R/yFUVS5Tit8AMs5PSErX4ZDwl2SiENy+P4veBHt+2Q==
X-Gm-Gg: AZFdTZdu98iEbWa5swe6EONR9hVy2UU1OIO+Hbq/LvDrRt1GOMZKJPbZZYjdPdOh8md
	XQ88xVJC6rjnpkiK/Gpqxh/eV4B580MtmfEr8pqCPdtcYZz3glwQ8aQID3rf+5Xz9v59PalDI0M
	9i6s/pmjt4F1NnCd5SFMIV6TI2fX/HMNYKHPNTX2QCYuPde+z6MWsRlga/5cqcyIRp1jPZfo9p9
	RZbmtzjNjGaQ/rUWhizOk81RG5hhjnp210WmrdueDavj58S3LHP1wBNbcbGfHaYG4+wlTu21Rvv
	vRju9KIm0DdlhyHah9D6YpWHDwQWB9hixbz86+z8NP/rzpZMyhBAOiC8e/ShAHMegJpmeZzNrSD
	9s0XQG7onTXe5jVv6QSfChXt7CzwvuCtGMk+Dxr0=
X-Received: by 2002:a05:7301:4b10:b0:386:ab5a:d3f6 with SMTP id
 5a478bee46e88-386ab5ad528mr27902916eec.19.1796150032910; Tue, 01 Dec 2026
 10:33:52 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201174324.5991-1-amit@modal.com>
In-Reply-To: <20261201174324.5991-1-amit@modal.com>
From: Amit Prasad <amit@modal.com>
Date: Tue, 1 Dec 2026 13:33:41 -0500
X-Gm-Features: Aa3M54rrwVnjmVIGlZQi8UMkwpDKFWyEVIl7NNMuMeQTBFVFoeQddbPOtE-oqi4
Message-ID: <CAOZ=hg7_LpHqtZ5tE=VNKxtYAYHba2TKaxy=ZibK=75A1B2+4Q@mail.gmail.com>
Subject: Re: [PATCH 0/2] fsdax: handle short dax_direct_access() ranges
To: apopple@nvidia.com, brauner@kernel.org, viro@zeniv.linux.org.uk
Cc: jack@suse.cz, willy@infradead.org, djwong@kernel.org, 
	alison.schofield@intel.com, nvdimm@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Adding Alistair Popple, I missed this notice, sorry about that:
https://lore.kernel.org/nvdimm/20261110210152.3494345-1-dave.jiang@intel.com/

Full series at:
https://lore.kernel.org/nvdimm/20261201174324.5991-1-amit@modal.com/

Amit
