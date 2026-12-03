Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284317;
	b=tqJJLLVSI0DiVJ0pt7bxMdKFIL1MqWJIJbS+wKxlEAZ/F3vhSy63ulaUpMvpESlsY1lL
	 9PQ7uSNczUQNB0SM5JG9FGn+T+TW2lap0sNUelYXNoLQwkV/L61c4yxrMuEeX0x2vSPtV
	 7xSGr3CeHz+BNmePgQX/voc07jbIrX6Zm0/cxMJPVjySB23DwcD9fqkoqiEpHR5bKzpdG
	 kFqK+DGY6DEFDCAHjyyhXVV3aBuJ7qcteN5OHzi4H74wzrALWU3oHF5vYxS+3Yljv4EeJ
	 BExtyxoShvBdC4ZwtCKKFWkiuHHgIOM665DGgbXGwPnZb9DW/rp7KUoOLOUdrVlJYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284317;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nPEpHX6/0nP2owe9XZkw04ExyVwuiwW1XVkTpEU3LjA=;
	b=5bIMy5gRa51ikwKrmf8kc3tptj1E+GtmjDUtLiGHlRt5cDgZJt+HogVMdDDZkAgZGPJZ
	 6kAxlhxfep04uBdFc1aaAmvy4n0Jfm/Xx5v6XIHes1BQrUMz+CXqi4JOjPBFAeR4nPHlP
	 7VXAkmYPz3FIrCRMsCUbhtqvoSs0SreMfQmJsjB8mFS5q1ubYqMD8mVmkfHgEdiF0wqQl
	 pN+CCjdPoSyXD2G5PWF+vYjqR9o9YKrwf91tXBuMNpYOJg+EehdaGZmHAqFdfzM1HDMyu
	 Axxm8xGLe9DCYxjhHH6HBavfmMwKVDCbJpTeFyHhfLowqtRn2NIjRtjCss7zQUAB1UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="R5/laW4K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B953606A322;
	Thu,  3 Dec 2026 07:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R5/laW4K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ACF51F000C1;
	Thu,  3 Dec 2026 07:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796284316;
	bh=nPEpHX6/0nP2owe9XZkw04ExyVwuiwW1XVkTpEU3LjA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R5/laW4KlTPFsnym+69XpD7HzgcMuwFrJnQCevaXs+u8o7eeDQYJQ1oB+Olm8w/iW
	 VH0ADCoDBZpBA1xxlHMTUJncy49Fr+fUdG8yB4nLqoLm10VkqGXQghcXTI9ESYb74e
	 3rC2MuC9vlwJogZTd9+9UFzWJXNHz/wHF2oaZUqo=
Date: Thu, 3 Dec 2026 02:51:55 -0500
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
	Changwoo Min <changwoo@igalia.com>, Josh Don <joshdon@google.com>, 
	Vineeth Pillai <vineethrp@google.com>, Peilin Ye <yepeilin@google.com>, Zhi Wang <zhiw@nvidia.com>, 
	Lee Trager <ltrager@nvidia.com>, Balbir Singh <balbirs@nvidia.com>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Himadri Chhaya-Shailesh <himadrics@protonmail.com>, 
	NchangRoy <royfru44@gmail.com>, bpf@vger.kernel.org, sched-ext@lists.linux.dev, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
Message-ID: <20261203-eccentric-industrious-zebu-603cbc@toolbx>
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
 <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com>
 <axESaU7dczuVf6Jt@gpd4>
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
In-Reply-To: <axESaU7dczuVf6Jt@gpd4>

On Thu, Dec 03, 2026 at 07:55:37AM +0100, Andrea Righi wrote:
> On Thu, Dec 03, 2026 at 04:25:33AM +0000, Alexei Starovoitov wrote:
> ...
> > Only half of the patches reached bpf list.
> > In this shape is unreviewable.
> 
> I'm hitting this issue quite often recently with kernel.org addresses
> that forward to Gmail. I checked the bounces and Gmail rejected your
> copies of the cover letter, 2/5 and 5/5 after forwarding through
> ast@kernel.org, reporting an SPF failure for kernel.org.
> 
> But it looks like all five patches and the cover letter reached the BPF
> list:
> https://lore.kernel.org/bpf/20261202182648.2239421-1-arighi@nvidia.com
> 
> Konstantin, is there anything we can do on our side to avoid these
> delivery failures?

Unfortunately, no. Gmail is pretty awful these days.

Take this particular case:

    Dec  2 18:27:25 ... postfix/smtp[207088]: A6DEA4540D: to=<alexei.starovoitov@gmail.com>, relay=gmail-smtp-in.l.google.com[2607:f8b0:400e:c09::1a]:25, delay=0.44, delays=0.03/0/0.27/0.14, dsn=4.7.28, status=deferred (host gmail-smtp-in.l.google.com[2607:f8b0:400e:c09::1a] said: 421-4.7.28 Gmail has detected this message exceeded its quota for sending 421-4.7.28 messages with the same Message-ID. To best protect our users, the 421-4.7.28 message has been temporarily rejected. For more information, go to 421 4.7.28  https://support.google.com/mail/answer/188131 41be03b00d2f7-cde6ceca70csi69339089a12.1 - gsmtp (in reply to end of DATA command))

"This message exceeded its quota for sending messages" is just chef's kiss.
Even when worded properly, it's just a completely arbitrary metric invented by
Gmail to stop legitimate mail from getting delivered.

    Dec  2 18:42:03 ... postfix/smtp[235252]: C0BE3455DF: to=<alexei.starovoitov@gmail.com>, relay=gmail-smtp-in.l.google.com[74.125.195.26]:25, delay=0.32, delays=0.01/0.01/0.06/0.24, dsn=2.0.0, status=sent (250 2.0.0 OK  1796236923 d9443c01a7336-2f0472a7856si957428775ad.47 - gsmtp)
    Dec  2 18:43:15 ... postfix/smtp[235251]: A6DEA4540D: to=<alexei.starovoitov@gmail.com>, relay=gmail-smtp-in.l.google.com[74.125.195.26]:25, conn_use=7, delay=951, delays=950/0.42/0.15/0.16, dsn=5.7.27, status=bounced (host gmail-smtp-in.l.google.com[74.125.195.26] said: 550-5.7.27 Your email has been blocked because SPF authentication didn't pass 550-5.7.27 for this message. Gmail requires all bulk email senders to 550-5.7.27 authenticate Authentication results: 550-5.7.27  SPF [kernel.org] with ip: [172.234.252.31] = did not pass 550-5.7.27  550-5.7.27  To set up SPF for your sending domains, visit 550-5.7.27  https://support.google.com/a?p=setup-spf  550-5.7.27 To learn more about Gmail requirements for bulk senders, visit 550 5.7.27  https://support.google.com/a?p=sender-guidelines. d2e1a72fcca58-8c872c5153csi91938962b3a.70 - gsmtp (in reply to end of DATA command))

This one is my favourite -- two back-to-back messages with one passing the SPF
check and the other, from the exact same IP a minute later, failing the SPF
check. I'm guessing because some lookup failed and Gmail doesn't believe in
caching? And then immediately at that exact second:

    Dec  2 18:43:15 ... postfix/smtp[230805]: 450BA441EF: to=<alexei.starovoitov@gmail.com>, relay=gmail-smtp-in.l.google.com[74.125.195.26]:25, conn_use=2, delay=923, delays=922/0.69/0.16/0.1, dsn=4.7.28, status=deferred (host gmail-smtp-in.l.google.com[74.125.195.26] said: 421-4.7.28 Gmail has detected this message exceeded its quota for sending 421-4.7.28 messages with the same Message-ID. To best protect our users, the 421-4.7.28 message has been temporarily rejected. For more information, go to 421 4.7.28  https://support.google.com/mail/answer/188131 d9443c01a7336-2f12cd525e6si301869005ad.31 - gsmtp (in reply to end of DATA command))

SPF passes again! But only to trip on the same "too many messages with this
message-id".

I wish everyone could stop using Gmail as it's rapidly approaching unusable
for any serious work. Unfortunately, I can't make this happen, and there is
also nothing I can do to stop Gmail from arbitrarily rejecting legitimate
mail.

My best recommendation is to switch to using korgalore for mail delivery if
you must use Gmail.

https://korgalore.docs.kernel.org/

-K
