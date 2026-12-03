Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265207;
	b=b4mjdthDR1v2E796PHH98RVdg/ADLcrj49rIOIu5hUxH30yMkd5AVtq7Lgf4Pa2IxLN2
	 p721kWfy3H1i9Vlc0zO/HZnkMghPL1y97ouQ3hMqqbh3rBoOiqWA6Kz4HT1549bd9ozsA
	 WKk+cEfSrGf0wyNtpkwttERC4KjnmzGv5NoMVdCCwbTOliTWpuy+/n/VdnJgJS3Xi4zVW
	 CRlg7L40Gx6IZv5rMxoOjq9VsbcSS8rWyfc0BooZiAjT+2OnYK3ILLFq9PnGCZN+Q/PRM
	 AtrnQTlQmXZ/wlUg8Sxhv1roWD3kKZmUm05iHxyIeOUO7FSA0UXaW505H9xODr4X6FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
	b=m3eRhy7pVVKWFK7iA68AhmcjwTm9RxF0j4lM1bZi3gepRZ9bb+gKUlj7tznhj4avDSPu
	 PBO2+zCMCRh4GuNFursn5G0bp83YhuDuL4cgdQoa6V31yi8aN0FPD6Bjj6lMmXtdWNm5E
	 IzFWoOzzTEFlniNJIi8PtXTZg5lKziXTemXg8cjcu2c5gT+7gL0Brq59Hz8AV5t557nQ9
	 PaMDAG6QcI7hxLeL2QinHa74k8swHWZK0K9dvSgw+K9qSQUGE0yMYWPgUPeu9qsU0107m
	 qNIXakDeg9T+vdBMa0UgoF4RGkySkxe4iBhKhnYXaWA4Jmj1kAykWkdH5efgbVCVzuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=M+noitsP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB81606A33D
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 02:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB81606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=M+noitsP
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38692f62b22so4428417eec.0
        for <nvdimm@lists.linux.dev>; Wed, 02 Dec 2026 18:33:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265206; cv=none;
        d=google.com; s=arc-20260327;
        b=Ij2gm4qk4onCfLbjS96+i5HnbqywAbjNh7ydvgx+yrBSR928IH3GvAzz/NN5B1qV6W
         SVS1FuNEIHxi6/hwYRuLECFxPago3KJjMpAJdfBXstB/v3z5O/RlspHs3KXrNH24nDPE
         jWAEBziiXowC1OREP/IbD+uVJKrFcSpOmt37oORcQzqd5z8tDKtxfneWcNKAgM2Se9B/
         nPDz8BtfTDF+f2EvI9SYU3n2iU+un/Q2HOoGLwafbt/tHd7ALxyTe6p+s89MBlSe/gbo
         EQfbgojaIUKE0O9AEFHklcMD8BURyNVBEIugI+J/DnrZHkMCYBRIlj5uP5bngIxM26qc
         FqXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
        fh=vHfTVMvLuIslngxTfx7rVsWKbQj/ilUiW1zAYuL7sp4=;
        b=oKAUux/cozqKNdS70ZSbVR9tiIaghkfz9i3JdOtnUfEwuhkdnp7VqwZymTml+KQ8QH
         c3n3ltt1lem68mh2pEn7D5GzVz+qp56ISGPU08WMB7ZcpvhdxS+zN/NQpMX4TcF1A98X
         dYHG8k3p2JbthO3/Eninu2rlZ9f0ZDzC/ZTWf+xXKORYLlSgsKfUI+djTW6Zw3iFHLt3
         to7ux9MSoIxQaXI/+UMyyO0Vck1kOcN9acXfZzTFYoX1U1LMNuoZeGIKs40amRWL2Gfb
         AYqCm3Q3iMuAXav9HdfndR57Loo9Q9vaQZXTkkd/p7nBLXepixELHl1uz1jUsTkxPfXh
         vpwA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796265206; x=1796870006; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
        b=M+noitsPUaTm76vrNpQUYhdPj0pVoXbezBVnKaVEx7MznigKatDlRmaEu60a75rXkg
         yqV0e9bGVB8duxQFplScNGYs4lpXlpistX/K7gxmEbC2keadYDDuzw6CkITct0znxO4Q
         /Md9jt1CSPHZFx44+74R7rinHGCYjtGyGD4c8BtKoXU1oTHncrvCM17yKYO8bmopLK7Z
         5QpcWFWBVADfxLBLT7eqopq13TOaOn96zhPTO+rPiXhAFfNJEpCKTdMaTplija3qexfx
         wy0cko+OxWehP7vlT21WUzdLs98OxZQ9j/iTIYcCkkqXJFc2OK7YwdPOx8ClR+cnKN5i
         E/fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265206; x=1796870006;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
        b=LqWZv9pQsx8WwtmFRpjZgfsizswldHD2bx8WtzQG/l/1OT3XKM4h9Mj99aZu9mf9ns
         lSgrJtzBWd2ZTGjmnbpMcFfo//+ryc+QC2zKiu3uoGNPR2XDKHlDrL5DpmuUyEmjz+oB
         BcU7XPlSSgXKqFVtrkkwI6+2htwrXh7AFVKPD9X7B+sht0U8VM0Qc98qa8+wvOF+xr2d
         OdzzjCQPABsZbvuNnppPcxNvB2C4H08XUu9HJ6iza5sf8tZ+czknClJY9wyoLXVRyF4T
         Z9v6R7aJTSETRbUzH7SQ262bK1VQ1kAEqK7cekm5feHwK8m1Z36K++XcaGozz+NAMuoV
         eYyg==
X-Forwarded-Encrypted: i=1; AL+hErFTxnxsiyLlMXccKqMx5u58c5CROBE/FD8Fk/0A0XSc9dE2q5zCrtRVYvoiUdac9RK2UTGGH2A=@lists.linux.dev
X-Gm-Message-State: APuU4Z9UVrK7T+4kBUa/oCMdsoKIz1OdDfp7c+NmwtK4EtEX9yr8+vet
	CKoCiK0EcUJOsvWwjHrbSTh/L7+bzGBPOYdo2E66EQpIsbJbJcmX90aW3vulhO/5oTTsVE1t/31
	8BTry/MAl/7kXr1xaB0vnscwGto4LHCo5BKJn5HuLHg==
X-Gm-Gg: AZFdTZe6/uG5zPx/YKuf71WvkaTF5BfyIztmEAGcuHf4vLCJ+EtU6r7NI5SZ6WP8rwa
	A/rLrq8o9iPcwdpRGcE+n+P1UvsoTQa0RQ5fqy8rMQu5CM0RGI1I2+muBzBuNnd8yrH3AFH5Pas
	S0YBBZxBH2JdXwjTp0qQ1n3jkX1ZWP25+XSAUREyyH+JttmBNxI0FebRN8J0JFx/HDUL9qc6DhQ
	wxazJ+ldNsiSFYeCm+g9pkEeM42IK6+FP1o+JpZWLNblnPSvbKMeEx0QipAOS4jBe5SN9AVZP3S
	PX+DX+/0b8AFMCsw1fChv21Rc4UcJXGVrshK6Tp3aa6Bhzp/yj/8EIzzpLwzD1bC2QoA/NNTE8E
	qjAovJ0jrgA+D0HzU/6MUvatW+dfgW3+ZeafxdQ==
X-Received: by 2002:a05:7301:4308:b0:385:496e:80d0 with SMTP id
 5a478bee46e88-3856f55636amr46596163eec.29.1796265206036; Wed, 02 Dec 2026
 18:33:26 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201174324.5991-1-amit@modal.com> <20261201174324.5991-2-amit@modal.com>
 <axC4nR6158JWFbQ6@nvdebian.thelocal>
In-Reply-To: <axC4nR6158JWFbQ6@nvdebian.thelocal>
From: Amit Prasad <amit@modal.com>
Date: Wed, 2 Dec 2026 21:33:15 -0500
X-Gm-Features: Aa3M54p0anu8HvzYm1vDnLSHkvkUB0e81BbwE1ClI0lIdk5Z8_CBIF9dvwPBkc8
Message-ID: <CAOZ=hg7G4367_TH8anNZfWOV2=xdNQpEh4FnEN1OacsxZx52Ww@mail.gmail.com>
Subject: Re: [PATCH 1/2] fsdax: check the mapped length for all
 dax_iomap_direct_access() callers
To: Alistair Popple <apopple@nvidia.com>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, 
	willy@infradead.org, djwong@kernel.org, alison.schofield@intel.com, 
	nvdimm@lists.linux.dev, linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> This does have a user visible side-effect - specifically a PMD sized
> copy-on-write fault could now cause an application to crash with SIGBUS rather
> than silently corrupting data.

Thanks for the prompt review! I've updated the message and submitted a v2:

https://lore.kernel.org/nvdimm/20261203022139.1022927-1-amit@modal.com/

> Just a nit for future - I don't think this is required as responsibility for the
> patch lies with the author regardless of the tools used to generate it.

Makes sense; I wasn't sure what the disclosure policies/standards are (this is
the first patch I've submitted upstream). Updated!

Amit
