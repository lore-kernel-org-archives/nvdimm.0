Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356350;
	b=paE48ti7ogxt9K9DPgDptfjYpA82pilOoe/doqHykhrQAU7kgOgcGVQCO/8D9fGSIHvM
	 i1VcpnpUXKSMP3a3zRQOZDx+jPwiuE7Y1pge2gXHPUolnZLO6lotCoiVafEgP+UD5zDB0
	 N4mdiexqSjbIyVhNflz/wifqpw/RmwwIVPttB19MOBSq3/+8YaD/SkUB62jUHHKMm+nys
	 QeL5aNaAL/lJbnqp2wWgGupHzXamSoQ9Bk1s5QYGcH5tPaRvnNWHHEndX5ySdfwtOdhTR
	 9rg2eqb9+7Yqav+JZsvRgdmGaMSlavuwjfmm46IuTg5rU/eeNFzmNEgXvTUbK62fRxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
	b=fam69Xi6UrS7ZAVovVYDO852aC3tGPu1otGpOz8e4Jeq4KL9hrLMjElSbLTQdPJaGxmw
	 9pEWQm3oRBFbcOnzAygmUJmVtIsGoaK9nD3dPWYjNAGwUmEdI4X+h2swCBGsrKqaUmR8Y
	 xGvNRAMm4oeZQFKoX6Ox/qKlWZvjhPKMmPN5J5YUnXQYbLfTP/5pmd0Nxgpw/rnNYVBMG
	 1SqwFyZDyGEGMJFkEch2ZDd6BCK6h5n3VJ3TNu4Chrj+TToeLzL+i+v1pLtjhQpAbIP6v
	 RYQ9CwPXj9zfGmBOpVpWJqKNh5Heqy7PWZsl179eRqzb4T/Hnj/Jn9pFbT2EtzM1wQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vcMcWIa/";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE32606A32C
	for <nvdimm@lists.linux.dev>; Fri,  4 Dec 2026 03:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE32606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcMcWIa/
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so273124a91.1
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 19:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356350; x=1796961150; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=vcMcWIa/Z2CBHHNTjZSnFO8IRW5B9qZEh5P0PtwKhL2Y3LmeQfyVjSKzzYROe9spi7
         1DDg3TwL/29iZdzc39AcT4ppQUpen9ZaS5655W6vknvdJnHgV07rAlJc5a9vI9YeHxZ6
         VGh0vyZwQWApWIo00pXTdCxwXn0rQ5Kbx3WDCYB0EXCGZtz/JT16O+3qJmElHLmT2JeW
         fnVBJsTYcmqaYWw8pGlxj7j9XHxmVamDsoRvwYZc+xBff7td98poh8sBU/0JWmMEetXJ
         Q/ikbj/zE0cSjdDyuo9bBC72yLsNeJKwMA7ut5+gBnxmOHDPdWIXcMGWgwK2r/DZONcm
         +npw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356350; x=1796961150;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=GpHjRiAx6wz2/MjIEstNES1Btfrr23csYESqOPhAJIL93u6fUnuwxpE42JDxjgsohc
         8ed23twu+xfhHX8N3UIp5zr1W4VEBsy0VoMJ3zq1rQXkY/gGcPpGoBXGEYc5NPEGmwlu
         4UkliaZxFbMyp8diqL7R/Ky+MaE2/0m3AZdftDTk8tkPZq3j2n3SDalE/Na9wfr4swW5
         8+yQazu7Z24fmbpu+Y1kq19fV8JbRteCR6780btYtkjqeoZua+PelfM/CHK/E3OIyGrv
         Yor7vZS7v/2faU/X1A4aQq6abu+BrYdDSSV533nOFDOY+gqhIWfZo0dqk4phR847QZm1
         ludw==
X-Forwarded-Encrypted: i=1; AL+hErFw4R6An9hKEhDu0QvDMchZuFAdQk9iJNiaHPYfqLeuwWcoIfRWrvhrmJQCuPL4muR7MT/XYZQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8YZSkygQyILmLTfUy4dHG+NkOs7PSxt4aSMTSo5sHnsixXl9wg
	gIQbk/NcXUH7I3P6eIt9qW4TFp1DVooHs6XlBMaJJWWERuCp+8BFpygN
X-Gm-Gg: AZFdTZfS+RFpFVsLyJjpBMwEYnwS1C8vHLhgPzAvvogqAVJ1cQ7/PvasCTuRyRVGjRY
	Hs0Uldoy6ZhxvCHHLgCeBNVvfraU27zfdYQhqJ/A+/S3VFlA3PdPxgnz9svwlK4kQ/mLTXczjO7
	Mbh/KlbL36iKLcHRnM9E7gU1CS2vvbIdmpJXHfBOWJaG1u+2vvpjgFL/obXfX0RQ2SI6gnbklK2
	I7WjleqWpQ3lEYeHCdXx4FYgPa6/HJt4hO39SOhV+IJ6Jb+UDnc8JEsRY5AvS6vNBxl4BAOPs+c
	3xIOp6+YYTZCei3GI2FIux4YiyCqO96nv/BHpCjOwbG+YNwrd0rTkDSiWuT9w0DOzpQUNZULhUN
	hBH/r97dIoz8Ptaaexbf/tgiCT2ruXb1XO9npodgB+PnqtR92W3FYzbPVSuwMfnOXhhTk5efTMJ
	CJQXhMjsZGCBnzN/vs7XTAjTbuFzXKZRdBTrdFm9qhW4LkuhYwp3Cpbwj2NdrhNWPQsnNPY/YfY
	OQYtEWYFr6DxK0WcQkTD9R9ACFPdSAc4uj2HsB0DwsHFbg/AaZmpHyf9QDVXhffEFU220YgkeTv
	jpecFn2+nHUfrtJdnkX25TOm0k8ETkjVytUM3s7fMbpd3sJQdmfhVDV0l4Li3WCHCGlaBeMXu3C
	YWbnA7ou5V2V+KD4E6nRYZuJ4jyZTmUGo8Z0=
X-Received: by 2002:a17:90b:1650:b0:3ac:c98e:345e with SMTP id 98e67ed59e1d1-3b5e064624amr476629a91.45.1796356349592;
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm1653687a91.1.2026.12.03.19.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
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
Date: Fri, 04 Dec 2026 03:52:28 +0000
Message-Id: <DNBN6HYLSK0C.2Y915DYJ40L34@gmail.com>
Cc: "Alexei Starovoitov" <ast@kernel.org>, "Konstantin Ryabitsev"
 <konstantin@linuxfoundation.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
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
To: "Andrea Righi" <arighi@nvidia.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
 <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com> <axESaU7dczuVf6Jt@gpd4>
In-Reply-To: <axESaU7dczuVf6Jt@gpd4>

On Thu Dec 3, 2026 at 6:55 AM UTC, Andrea Righi wrote:
> Hi Alexei,
>
> On Thu, Dec 03, 2026 at 04:25:33AM +0000, Alexei Starovoitov wrote:
> ...
>> Only half of the patches reached bpf list.
>> In this shape is unreviewable.
>
> I'm hitting this issue quite often recently with kernel.org addresses
> that forward to Gmail. I checked the bounces and Gmail rejected your
> copies of the cover letter, 2/5 and 5/5 after forwarding through
> ast@kernel.org, reporting an SPF failure for kernel.org.
>
> But it looks like all five patches and the cover letter reached the BPF
> list:
> https://lore.kernel.org/bpf/20261202182648.2239421-1-arighi@nvidia.com

Sigh. gmail oh well.
Pls resend.

