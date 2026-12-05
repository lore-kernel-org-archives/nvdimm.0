Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467547;
	b=KQXeFK+Rrs0f2JIlGlFk20Nj6LOBg/C2jArVVEnxikYefEDn9u5ZQnJgxQWUFYH0TRIV
	 qRCkm5Xs0aACaqXChD70FK0flFuervz0siqZjF4qnC+IAS95wpySytBy/qD2BQ1h6PoEQ
	 OwiBDXm9Wn0p8ENFS2R4ZoKat1OLVwI4KcQQd4aH97NDBRFsPRg/9q0VmgjXtP0VQUs7a
	 /x8LdXDyERdxlA42ufKT+p3xa01p4YLNNMvRs9cnvCO1H1YdYPQR5G37IYRHfDX5t3UpP
	 v7BF/lqrd7EysFq1jAHq+Bc/EQqzYgf4eLFtGfNB86t+NgrPli4S1TXHSDMFu/gEuwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467547;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=zzqjLVySEgqaAn5nJmIu1HoLAapR5vi6nRTfkGdGPiI=;
	b=VcPPKBoe9pRyyPBS1VWjoM0NgV4QnLWl9Kwu9fnsDYWZNtadm4SyQLW/oa1f3VM1SCVX
	 3YsoPt5s6NizBAEdK0PRolkTM4Q1dyvcDNxl8ONSfDlvxfAyZxDiUsJcARYaOuVDOThEU
	 +E2woBcrRx042dN7nusqChyHivJOeqlC1rjeV8Yn96pU9XgYAI5rF9AsFYmcLGsn7tbla
	 PsD94YmmxByFb0voxM7MolCfpCIPybdnmqsH8V0TKjmpFgX117TsTh8xq4+kYd7G77ACF
	 m7BE9HrQB8zvT0P/iRW03IhL43vcq9rAz8FgHMfJPbEAwiFeGGlw7ZGiFBt9J0rbL2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJOtwKY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0736606A338;
	Sat,  5 Dec 2026 10:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJOtwKY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6671F0092B;
	Sat,  5 Dec 2026 10:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467547;
	bh=zzqjLVySEgqaAn5nJmIu1HoLAapR5vi6nRTfkGdGPiI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=eJOtwKY+Q1wQl8JWxFdLaaN8bvV/ZqWT/D6cI0plNCP6benizob/+8M5DBtldQ3Vp
	 hvM7ORumSQlVrqbZpk2WtKKWVW2mxd4UBmh1iuu69TYhBqRCyLkBG5oSJiionHEHUJ
	 2qsbfz7uILpslZ/mGwOqgs7aJtbiDEF6ab5BKuo7BBkGkkJEjZsxI1sgSCMysqUSMH
	 o9moHLM8IUDSyO/rngh5jC0jwc/hbDBtHEkbL8/2jhVcvsECGFTbxBqypoiNOFcLk8
	 DIT65vYN+yqp5lFw5YWMNL4T81DEnL9Qdp5Sy0KXqxyr2t8Q2ZqGrBCPZBpiKX/aHw
	 uPAEQZQApzvTQ==
Content-Type: multipart/mixed; boundary="===============6854431482867270660=="
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <543b3163e4bfa4ed9e6f066f65d09396ff420d0348ac967ba5a17ad6461c9e83@mail.kernel.org>
In-Reply-To: <20261205100518.687948-6-arighi@nvidia.com>
References: <20261205100518.687948-6-arighi@nvidia.com>
Subject: Re: [PATCH 5/6] selftests/bpf: Test importing pages into an arena
From: bot+bpf-ci@kernel.org
To: arighi@nvidia.com,alexei.starovoitov@gmail.com,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,vishal.l.verma@intel.com,dave.jiang@intel.com,alison.schofield@intel.com,willy@infradead.org,jack@suse.cz,tj@kernel.org,void@manifault.com,changwoo@igalia.com,joshdon@google.com,vineethrp@google.com,yepeilin@google.com,zhiw@nvidia.com,ltrager@nvidia.com,balbirs@nvidia.com,skolothumtho@nvidia.com,himadrics@protonmail.com,royfru44@gmail.com,bpf@vger.kernel.org,sched-ext@lists.linux.dev,nvdimm@lists.linux.dev,linux-cxl@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 10:45:44 +0000 (UTC)

--===============6854431482867270660==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test importing pages into an arena

TL;DR: Nit only: in the arena_import selftest, do_alloc(), do_import() and
do_import_dax() duplicate the setup and run logic of do_ext() and could call
it instead.

> diff --git a/tools/testing/selftests/bpf/prog_tests/arena_import.c b/tools/testing/selftests/bpf/prog_tests/arena_import.c
> new file mode 100644
> index 000000000000..9d2753bcc49e
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/arena_import.c

[ ... ]

> +static int do_ext(struct arena_import *skel, struct bpf_program *prog, __u32 pg, __u32 cnt)
> +{
> +	skel->bss->pg = pg;
> +	skel->bss->page_cnt = cnt;
> +	skel->bss->ret = 1;
> +	if (run(prog))
> +		return 1;
> +	return skel->bss->ret;
> +}
> +
> +static int do_alloc(struct arena_import *skel, __u32 pg, __u32 cnt)
> +{
> +	skel->bss->pg = pg;
> +	skel->bss->page_cnt = cnt;
> +	skel->bss->ret = 1;
> +	if (run(skel->progs.op_alloc))
> +		return 1;
> +	return skel->bss->ret;
> +}

This isn't a bug, but do_ext() is already the generic form of this
run-and-return-ret helper, and do_alloc() has the same body with the
program fixed to op_alloc.

do_import() and do_import_dax() repeat the same pg/page_cnt/ret = 1/run()/
return skel->bss->ret sequence after setting fd/fd_off or src, and
test_async() writes the same sequence inline before running
op_import_async.

Could do_alloc(), do_import() and do_import_dax() set their extra inputs
and then call do_ext() with their program, so the pg/page_cnt/ret setup
lives in one place?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47508970196
--===============6854431482867270660==--
