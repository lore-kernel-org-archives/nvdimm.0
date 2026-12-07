Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655363;
	b=notGx4mtofjr/3Bl2y31/3ws5z3utiIFZ6xkYkbhW5SX53pT6n7NOvCd/DE3SQaC+Stx
	 i2VrlQON/h10NAdY44etXeoYAafZer45zCTxeQIrPThckYbAAE20cWdz2Cq0hnO0Z6XLB
	 /G86QNZSxBh4wxnxJlwNRlYr6TB+reaNOtB9/QP44xgh31O3He5CtOurHECAMmSLnQ2xW
	 dKZrGsnVproJIPtoRrhe9HszFmOJbcMxQcgbgeXfw1VCvzuDzK0Yhu7ajxIbfZ6R4SjVU
	 ZrbwI0+TcQ4eczeu0aE1M8jEelgxAw+PZeOC/9KCXwS+Yaz9zny379hhjNqUUc211ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
	b=bDliOZkdkcUyjSTo1wFDx58z/by8AwYPfQ+2QUj0QkZ9OgcHcrovYtnY0oZu8LC9p9qi
	 rvTzQjKEvfvyR6rHZyRnjZynWVrAAZp+StfTUhQO44GavqyJnz8oZus7fg3QB30sgqy9o
	 cLTO/srT+hF9Hzo7JTFoOr+sok2Xzw63SLzQr4BPF2cOIzqMTHxlneC2u+ZdNliMtxXDE
	 2pRv90aIsSrTLe0mJDByDXg/pl0TrO+99bK6KxYTJ1qkjL4pmR4+HVdnsyF0W6E0/pi7E
	 Ix6wKnPknkwg2lcv6HqQH0wRFkwiuBd64csB2OPSfGieztMnIJEmz3eP6HEE8A4PldQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eApnrAHl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B261C606A6A4
	for <nvdimm@lists.linux.dev>; Mon,  7 Dec 2026 14:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B261C606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eApnrAHl
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-54492d8a988so433941cf.0
        for <nvdimm@lists.linux.dev>; Mon, 07 Dec 2026 06:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796655361; cv=none;
        d=google.com; s=arc-20260327;
        b=Xdbk65Ov3HTc7Gga4VN5FUQd2WIXe2oozLophomUJsBAkFkxbEfMf3Uq8FxoS73J3j
         M9FoGV6j2qzxTPeHNf77gcH5Mabkshen/1wS/YZ8xdcFumM4RBXI0jaP51y6oEMmorvE
         5LJeXcRBnIxmk/rfXazQFDayawNpRlvKilRLtprt7lSxtI2ynFuF/cpSetpNf5V3+QU3
         ySBr+5CFOBZxffT+aS6nQoR1yLpXRGqDg6du0EYR/ZczczIFZTI1vaMfqNBj3cqshg0l
         /QxMsf8dX6QfhxTYBy+Ofo1LzV5G8BdeBxCB8a1Q9MErWAYSeqnkh1cDVX/5nyMhakiM
         xbow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        fh=UnKkU9dmCHM8QwrbDClcuY1yWkUlBG9fuwQ4shuNMB4=;
        b=A2vW/QI7CDQwx0PqLKkxkW4FqK397BCsEmg6BehkLtPsDi90t91FIthZcPIpa/DgMQ
         A0XkLjdMpt2oecc/feNFr3Qlt0GTBU8aNCO0VKGICEkjeWlkf3ncMu+GFj2Dpem0qYt6
         bW1zKQ/B4vRu+cdJpjwiHZu4UizXpLpqp2/FPD0cYxRCtAmjbbRUdsV24Ft7CoiXGsxS
         Sm/y/SIPhPH3M3G+LdnnIp1ov1N52ME7zl5ouhyEhAFADtkfBwtlW40KIxfg64dKM4AQ
         8XgRsmdriorO3SrlkY36fI7N43UolZ6knDhKus2XzozZJM2y/jnQ1BkvA4dPcZ2Bb0OF
         +uSA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796655361; x=1797260161; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        b=eApnrAHlkpXtgSGZ4xIxYoZKEykabKFnSG0HzgJagHXbZcka2mc6jUGQJ7GvobN8x5
         RglxHMgUXE22Hy/d4cNiS/X7I1hzg+hicrQ6XBtOPOZ3KrtxWdhr7zjtzIg/le3ka8UY
         ESqwA+tnBO5jTBRHE/d6HfQu5c93Te+dzpdaWPKQJAokG571SrpPACSqRyXfMtLtNX/P
         niMXSn0g9nVk2IbANsilndbpFvqQkzkv3lyKFMROYt90290hJzNydipaSavK6IQMlsFg
         ZL2PTS6K6NF1RYMs+ih0Egg0bJoypVVbyQt6ElwUkBj2qdi1cuvPw1t+z095krKO+tdY
         Nw5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655361; x=1797260161;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        b=XcMeozrUzwCRlLYcPolwdZV1ZeEMHkj4pqUwrYiqW9XkW9PgwFD5Mz2bimO3vqwFSF
         z1qOnlohqHZbHUYi/b3p/AaGKtZJMdLPyU21jqMl1CyFNDWun+MLhWQFj+IZ2abOApz/
         0yFyGyXAfVFVa27iAFbuvWXpZR61HwiltU3d7B1BnqI/MZCJyoXQ2wm3grBtlb297IHx
         yZOW0Tk66a0HMHBdlDwgTV81nuOMxb17pC0PonzZpFenmWFJ3KrnXg/vuXvs2o66/nXF
         gBTbYciSK/+9k2mvvOd+ezCiKxc+wAY7XRV1q4egqv9tLfwllroxWCDWq2jot30SfnDy
         9LFQ==
X-Forwarded-Encrypted: i=1; AL+hErGZMm0lCb1G/TS9Z9cQjAdM1+t6kRNTg66ecL0VcYhTryUhj46YDy89RPDxRXJD669oQz82fjg=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Mpab5FrE67ZcVSRHZ56JkcEh/DBrsmbfgztHK9fm7P51/P/cA
	gteHHYIJItAKc8+EZhUt6IIfTzx/BuUo91XLb/8gBRW58+bWCi0+bNpa8XArhf+xXNqzhDmlAT/
	TAPjczaGRghWA47t7Ez2HLLdNmfbkdQnsZX2mcPwT
X-Gm-Gg: AZFdTZeokq4X/aIzVh65zk6GdtF1jRCb3QFlmOqyVcmtcpa9l2iFlOvy7TVOdVzLVqQ
	rTg6tmzQzdA4hj55/aU0E0ZYD2A0g47Sum685iEaXmaqlr+8XrqLVIHso7S/3URJHtshmC3acTo
	0dJKDASKD6cAjKET3XIT5JuwPueD/7faG7ynOGbHdMqKRHwNds538BWPw+C28uyo9VzXdjvHC+c
	FfgRzTnRD/rTYmHHjXtW1og+Vgr5bnx/fSwpL8C3RcSV8nsBnAEndu7SbE6kQ1FHlJWNZQ2+UIz
	nu5Th1TOCXwBgIYYWEatyAsoQvgeN+1Z59i4Rv3CsyWM88X6QPF+YTnRYttdUP9vvvdIVZVbgrX
	ZtlC5BCg3I+M2v671sOcqB28i78yvHgHEA4rdkqlMYzXWj1ZCuSTcuY4NVlMWUSXylyZjSBON
X-Received: by 2002:a05:622a:2512:b0:55e:36f7:edc3 with SMTP id
 d75a77b69052e-55e4879699emr18714411cf.30.1796655360715; Mon, 07 Dec 2026
 06:56:00 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205100518.687948-1-arighi@nvidia.com>
In-Reply-To: <20261205100518.687948-1-arighi@nvidia.com>
From: Vineeth Pillai <vineethrp@google.com>
Date: Mon, 7 Dec 2026 09:55:49 -0500
X-Gm-Features: Aa3M54p_UXV-Vaz7pJjuNAoo_c2ZOuK3gjcQ7NElnwenGr1ep5kDYPXMPDpX1d0
Message-ID: <CA+HDTgT=oVU41n17bZtP0ksB-0e4-tJ6CPm3PqN=qTRLyym=pg@mail.gmail.com>
Subject: Re: [PATCH v4 bpf-next 0/5] bpf: Import external pages into an arena
To: Andrea Righi <arighi@nvidia.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Josh Don <joshdon@google.com>, 
	Peilin Ye <yepeilin@google.com>, Zhi Wang <zhiw@nvidia.com>, Lee Trager <ltrager@nvidia.com>, 
	Balbir Singh <balbirs@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Himadri Chhaya-Shailesh <himadrics@protonmail.com>, NchangRoy <royfru44@gmail.com>, bpf@vger.kernel.org, 
	sched-ext@lists.linux.dev, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrea,

Apologies for the delayed reply to your v2 response [6]. Replying here
on v4 so we don't reopen the v2 thread, and pulling in your v2
questions alongside feedback on v4.

Thanks for adding Patch 3 (bpf_arena_map_ext_pages() /
bpf_arena_unmap_ext_pages()).

From your v2 reply [6]:
> I'd still like to keep the device-dax import as an optional supplier,
> since it works with existing VMMs and lets people experiment with shared
> arenas right now. It may be deprecated in the future in favor of a
> paravirt transport like pvsched/pvshm once that is available. Does that
> sound reasonable?

Yes, that sounds completely reasonable. Keeping bpf_arena_import_dax()
as an optional supplier lets people use shared arenas on stock VMMs
today while pvshm/pvsched matures.

On Sat, Dec 05, 2026 at 11:03:56AM +0100, Andrea Righi wrote:
> The third one is a kernel API, for suppliers that own the pages, such as a
> paravirt transport:
>
>   int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,
>                               struct page **pages, u32 page_cnt,
>                               void (*release)(struct page **pages,
>                                               u32 page_cnt, void *priv),
>                               void *priv);
>   int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv);
>
> The arena calls release() once it no longer maps the pages, whatever the
> reason. bpf_arena_unmap_ext_pages() revokes them synchronously: when it
> returns, BPF programs can no longer access the pages and release() has run.
> release() is called under a mutex of the arena, so it must not take a lock
> that is held across bpf_arena_unmap_ext_pages(). The only user in this series
> is bpf_testmod: the API is meant for transports like pvsched, see the
> discussion on v2 [4][5]. Once one is available, bpf_arena_import_dax() may be
> deprecated in favor of it.

To answer your v2 question: yes, this API and release() model fit our
/dev/pvsched (and future pvshm) detach path well. We can invoke
bpf_arena_unmap_ext_pages() from our sleepable teardown path right
before unpinning the guest pages, without taking any transport lock
inside release().

Two small observations while looking at Patch 3 and Patch 5 (no API
changes needed based on my observation below):

1. Map refcount cycle if a supplier holds bpf_map_inc(map):
   Patch 3's kernel-doc notes "@map: the arena, which the caller holds a
   reference to", and bpf_testmod.c takes bpf_map_inc(map) on map and
   drops it only on explicit unmap (or module exit). For a real
   transport, holding bpf_map_inc(map) across the lifetime of an import
   would prevent map->refcnt from reaching 0 if the BPF scheduler exits
   or reloads while VMs are still attached. So arena_map_destroy()
   and release() would never run and the old arena would stay pinned
   until every VM detaches.

   I am thinking of an option like:
   Without changing the API, a supplier can avoid this by storing a weak
   pointer priv->map protected by a leaf spinlock (never held across
   unmap) plus a completion: release() (which arena_map_destroy() runs
   before freeing the arena) clears priv->map under the spinlock and
   signals the completion, while detach grabs rcu_read_lock() + the
   spinlock, tries bpf_map_inc_not_zero(priv->map), drops both locks,
   and either calls bpf_arena_unmap_ext_pages() + bpf_map_put() or waits
   on the completion if refcnt already hit 0. If you spin a v5, it might
   be worth clarifying this in the kernel-doc and adding an "arena
   destroyed before unmap" case to test_kernel() in Patch 5.

2. @pages array lifetime in Patch 3 kernel-doc:
   arena_map_ext_pages() stores the caller's struct page **pages pointer
   directly (without copying it) and hands it back to release(), so it
   may help to note that the pages array itself (not only the
   underlying struct pages) must remain valid until release().

>  - On x86 and arm64, a BPF program that accesses pages after their release is
>    cancelled, as with any free page of the arena, and sched_ext disables the
>    scheduler. Whoever releases them has to stop the programs from using them
>    and wait for the ones that are running first, e.g. for an RCU grace period.

Good catch documenting this after the bpf-next rebase (in v2 I had
assumed zero-on-fault). This works cleanly for pvshm: on VM detach, the
transport can stop exposing the VM's arena pointer / notify consumers
and wait an RCU grace period (synchronize_rcu()) before calling
bpf_arena_unmap_ext_pages(). Cancelling a consumer that ignores that
contract and dereferences a detached slot seems like the right
behavior.

I haven't had a chance to finish the pvsched/arena PoC yet, but I plan
to build it on top of v4's Patch 3 API and share it early next year.

[6] https://lore.kernel.org/bpf/awIR5y9x9sK8j7dB@gpd4/

Thanks,
Vineeth
