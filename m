Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796271935;
	b=jcJIDojsaJu/msgFOLi2KD+6U9ThG0i/kTfEJL4/h8hH52F5O9LzrfHRQOxdEi1evwXZ
	 NSgjhXFAjd0YEgUcsUy9uxJq8+ri763AJ5xzHp3L9WWCkb4IZRj+lWZdJDwskWi1P8w+Y
	 cRm0UpXFmcYN4cghyP8KMuc+aPUZ2b4j7+ruEmPyiL/ldVUYBc5f0DLaXggzziILL2AsN
	 ocXpN00M4+CDeHqvYqBcXeY/wiTFqDi4HT6jdTS3IpS1ME/8cPR8Kb3n71M6J9I7mpVkK
	 SjdOjUk2/tO+ekujvM6+Qv13sVSMnT4wgt8GjYeh8TPd9It18y9AjKjeT2mKr2FiL2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=2tiBGhEtzYyObLM8lw5atJDcluDceXStPZEpBW1Ee78=;
	b=bBxgT53VLRIjJta4Cc8EdX2CTixVAipaRabd0vaT1UK1IsmAdYNsyzNywgyXVWWhTZj4
	 7z/2oqI2nLCdkvyT+zBBdX6bdt/C0cAFWSZwv6Ifkz5G9jdQt2ZKqGfsJhUeGLXQiGzoI
	 oBlqdwKfF2qwfCgcmRTjSthfNehDTiL9ZEZRt0m4uEZ4vGOMyunxnxxolWofzlepSF5UC
	 2KU7rKVD4AP/kCJcjd6KOWPvnkSd7Wilw3g+B+nO6+b5M26b0b+lPDs6KSEe9SyThaokf
	 HnQPZKUqgLVLjL1mUN3pMh47Y3M0NvJsf2mdEqipNmgTm3tGZii/714i8+MJJpGdjwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQKM0pKn;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E74E606A322
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 04:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E74E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQKM0pKn
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a06e79e152so6729193b3a.0
        for <nvdimm@lists.linux.dev>; Wed, 02 Dec 2026 20:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796271935; x=1796876735; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2tiBGhEtzYyObLM8lw5atJDcluDceXStPZEpBW1Ee78=;
        b=AQKM0pKnlH0fhhCbvFdcT0olFdJSJB1EPxMBL3ojJ3NagiLcPdwXuvBf0rQVYV9BCJ
         V9+NhzWIb5eKGcTffLc5p3nrZoWW90YDrf6auvz6iOa6FgM8O+NmIu0QTXfbChkbk7cw
         M+ozMVPikZ5ng7Y8YzUQAVh66zn7E2KkmjqLdX0KoTvumCJQZ4EtQsSg1g/+P0RP7oLM
         lSlnFrz5aM+gwszgedFuIcWbDvZukYCPhxLQaV3haRIMJlBgT450cuybohpfsTRLQjoB
         uNJRyK3P0NlPMuRkqOocy1d54yMkNvVytqqba4WL5zjmgeQEKmIbZqfH0OC2I5gtxADE
         AIOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271935; x=1796876735;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2tiBGhEtzYyObLM8lw5atJDcluDceXStPZEpBW1Ee78=;
        b=OicUuw/Veqdlmk+x1XIovsFNzitX8hwyH6I8DTNa95avx/Gay3vqzDOVuUY9pyToBn
         73lH6gf1EAH7qVUb/4behi3GzfAxBxYNcNPAG01bddlwnaF3zLmcxj8Is93qVfe9X5PY
         I3oJ6uQkh3V8jVl3ywt5HU023eFNypJIuntPSUVQq34wG35weE0A3VrT9GkbQOxzI0Yt
         3m3cvv7/l9ffqWpg45k9BOz6WAVy77t49T/6ratUIj1HQFVAoAQnSl47+Lu1J8eZ83MT
         IhpMsBm21apBn7cDB/OXwu3IuOGzLCwPbTN4R5M0SglCN5oF7M4bW48CDpnMXtsgpHcS
         iCqw==
X-Forwarded-Encrypted: i=1; AL+hErEy2VGeY4tjHPE6vilsmiLsGs/4XcnFqpSdsGIWNFQHm94s5sPrvxAuJ1TOqSwBnZ9+yoiJjdE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/cR56Ez0KYnADCMWIFRugUUAt959z14XzeHQ8qiZ2dvTuKQsWt
	+02mtZ55HbEv06buLrurO6qEZ1hkkcfE5aYeJIn1ob1qJzj5TG5D+/G0
X-Gm-Gg: AZFdTZe73L468DsRuznchXJmY/pIlavXcCnv3CO0XKwd1FcH9ZiMR7Z9RiEcQgbyRR/
	tL0JVo8ZBTtyDvY84YllJYWEnTDjGOv9gN/kwhoonZA4m+OOG1mbaCXC0J6OSVajP6MiGEFf3qS
	pAJaElbJ8KGtHxoUQbaIYtbH0aeTjRU4bceqL3hcf3BKEJ5+4zBaiaLMX8Ss9Ip734pA0x56ccV
	z4RtIAJ2SqRUtqeye7XWN31omtLBV29jJkweFpc6aLBCJSOi0p21RQRD2oDyot6qIAnSp0NOpbh
	uoer1MCbUyaGd5PMXzNOkghPsq3zRG9Hxg8xCyN4aX9F7vPlBNp53D3Zb0vEOsmFmeU9OTZYzto
	RdKGTR0DAaog3P9Dnv82xlXpqOkwH8n1+CA4lF72XWQBBaKVTOBjkWHcPqfEyavfM2aq8CNAPsg
	X8jjVnD36mS1q45gAaUi84MYdOsaZSvCThHBhlqwoKDcDib/TJeC965znRhncJAzyLyoFjgF3/L
	Gp7zqa7OkBNwv9hYEb5rN70n966f+E8J14rhATJPTEK1sBfjdh8LKGNgDnVblIInbjafVvvbevJ
	w8F71auo0/mtfbJCR/TSS6DeUQlbBaHnq0ZMzQJtZn24ZbzspTUduObwWtVbVEWChg941YoADK6
	xoVqyfGfFC2Z7d8UWG8+WkZplrW4H9BwbUw==
X-Received: by 2002:a05:6300:8811:b0:3f9:b4c0:d3bc with SMTP id adf61e73a8af0-4014c94a9dbmr43314658637.24.1796271934572;
        Wed, 02 Dec 2026 20:25:34 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c219sm23052944b3a.18.2026.12.02.20.25.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:25:34 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 04:25:33 +0000
Message-Id: <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com>
To: "Andrea Righi" <arighi@nvidia.com>, "Alexei Starovoitov"
 <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Vishal Verma" <vishal.l.verma@intel.com>, "Dave Jiang"
 <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>,
 "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Tejun
 Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Changwoo Min"
 <changwoo@igalia.com>, "Josh Don" <joshdon@google.com>, "Vineeth Pillai"
 <vineethrp@google.com>, "Peilin Ye" <yepeilin@google.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Lee Trager" <ltrager@nvidia.com>, "Balbir Singh"
 <balbirs@nvidia.com>, "Shameer Kolothum" <skolothumtho@nvidia.com>,
 "Himadri Chhaya-Shailesh" <himadrics@protonmail.com>, "NchangRoy"
 <royfru44@gmail.com>, <bpf@vger.kernel.org>, <sched-ext@lists.linux.dev>,
 <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
In-Reply-To: <20261202182648.2239421-4-arighi@nvidia.com>

On Wed Dec 2, 2026 at 6:23 PM UTC, Andrea Righi wrote:
> A paravirt transport, such as pvsched, can share guest memory with the
> host without a file: the guest registers ordinary pages with a device,
> and the host driver pins them. Such a driver needs to map the pages into
> an arena, and to revoke them synchronously when the guest detaches or
> the VM goes away, without waiting for BPF programs to free them.
>
> Add a kernel API around the imports of the arena:
>
>   int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,
>                               struct page **pages, u32 page_cnt,
>                               void (*release)(struct page **pages,
>                                               u32 page_cnt, void *priv),
>                               void *priv);
>   int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr,
>                                 void *priv);
>
> The pages are mapped like the ones of a memfd and stay the caller's:
> the arena calls release once it no longer maps them, whether
> bpf_arena_unmap_ext_pages() revoked them, a BPF program freed them or
> the arena was destroyed. bpf_arena_unmap_ext_pages() returns after the
> release, so the caller can free the pages then. BPF accesses to revoked
> pages fault like the ones to free arena pages.
>
> Suggested-by: Vineeth Pillai <vineethrp@google.com>
> Signed-off-by: Andrea Righi <arighi@nvidia.com>

Only half of the patches reached bpf list.
In this shape is unreviewable.

pw-bot: cr

