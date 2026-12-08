Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738812;
	b=uKbpR6URMDv44f9p+9hG9qe5zj8QFd08CvEAmtqJsXjiCh64YBeYdReJB9jZoB9Oqr8A
	 VX4LZm0kBT5Ju4NCvIkmvv6zSTN3RfxUWGVK2W5N6I1pF512FWq8EHePdLM2zvj4EWNC0
	 MFsOYjST00RRH2xA9hAcerm++n4pn/s83Vc0sjYiusMg+0faulvTYwWsUAw+oq4XtA3xI
	 jybsMKpKK5ERSCCtMGkAn2u5EiuU4X6VkSlB35AW0VXd/13SmFHpENfJyvAFWQ9/xYgeu
	 Gz93P6TH/Ykj4/4pYAfPZek5ljefKWOhq3bVtW/CXiBnSs3KxvNrSFtApF/yJDnUMGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
	b=pxmlmlT/izUUspruz+nVFdA7osHmEXrlRP4qwa0nFkosgaeuKt8lktoeVEWOW1GkdWiz
	 TDJluF/vVN+3O43TG3Abov6QOnSBFs0x7cbHY3z4eVv1y0zEDZHKmyNdWt78JrnJfyhGF
	 duMx4RS22JgmgULs4Rh0hcHtetPAjX2i84hffhOMjkHnBfnbDXicaI6LW7KLc2lGYHyZ9
	 +fKnTi7/j9nCFBVdBI/M87ha2AON1RKsB8y9F75/f55TwSLWPtMglTRrdN4Vm3CrT34NP
	 pxVFJtvS/6CtduQWDmP0ioRU+2sEIfHAarhG4jYJh1qLV29BcWYJiMvE2kXa5zydHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JGT8AcUO;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17881606A69E
	for <nvdimm@lists.linux.dev>; Tue,  8 Dec 2026 14:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17881606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JGT8AcUO
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so9372988eec.0
        for <nvdimm@lists.linux.dev>; Tue, 08 Dec 2026 06:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796738810; x=1797343610; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=JGT8AcUOQp6NatEOQtpf2Fp7HoWyTMMujfsS4RWygoYor3bp/n/+YUqICto+APi/n0
         ysEWQLwqIYR4iO5GjZX97QJpXla+PenAJPZyieYOg3TQYWdKSSQKNeYFFCvswiJKQ7xV
         W+vOLJUaygZAz4g6wNRvko/BK+NP77mcfVu6lOiJVl7bsbQiFUPqd3EUkvrii2gYN9Ef
         QKXmqN+sTCzUDZq1lpjX7z1eI5TScWp4wyoPFvA/E+71W8y1eaKbBHPKn9YqbsGQp0SA
         tQOUbvjUk3yutmjFJmH1E2HZ+MHu+k3bmK5UG9XJ7VfjzhFcAlFeKQyUrjsa7HEuxKdK
         Qqcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738810; x=1797343610;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=GPWqS21elyPeNCCtVrbNoLA8jFPGaKTdyEgXal4nLVWnl9Y+TEIQqfE9XyUkAWZpdO
         8QxeittljdIqVNKdkuHWM8bR2MhA/SvcJq3TQE9WTUrrIsUHYAUXZB8AOBo2m/HAaCTY
         I83l+mhr4bLB0F8Km8JCNy7+1XzKCqftyXc6cKP0VNk7Be1+XEJSuKxEl7cfxEVpixdT
         b5Ek53G7NcmVxbMrelXZQfaPrP4PCwkmT28jg794PZnXwpBmjkHG659oJvMr5BnzR8dN
         cQHBvpO1akpPS5wj+F27QkC4XBdXRANaeNfHkN8jx8PKdpmJrJDWhRl9i+Y1fY2RJEB9
         pT+w==
X-Forwarded-Encrypted: i=1; AL+hErGak8Plw9GOBRJX2oo/Bv0XA6BYKTWvuvnqpTbt/A8yj8v/gDv2zlSfkFJta6Og+NBFSugNVfI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGERX2Gbz234G3ucUdn/ZmYDbwzFXi2YHu6hzRK2CSGg7O9387l
	peJzRgZeCdXZI1pv+b0e4A0Je61/C5oBkwA2w+WucVaOp8dMRtjGewnJnXSTX9p5ZnY=
X-Gm-Gg: AZFdTZdm/jNyEDg73fKF/db0fMg574ejv5NoNoQpkuStQChh6YQZRjuU4Sdl/Jcjl3I
	xRsgs+tqIAYimdMDSMz1zT3C5yUZZygnFofvpqqjSbTnwbWWPux5GAw0OFzKjdoox59DoyIDq4k
	Xm3OKOJ7RhF4F+d6uxqJhRpK5vXum+LzPYD6SzPeXc5T5cB6aL374op06Wnaa3ymSg5JOFf0s5P
	Paw53DLAFhxtt6aHMxew/FbGRi9l6Zk4JhKfTO0FvUgLZCR3cH/biv/7NMboyZ6SvTkYhcTWIoe
	ACcBl/hLLKyDgn6WvruH7g1lK8G182LHkUIHGKQ5RLWw4NFZ3Pqvg7CFdRmA8bL0iV6Qea5jCRP
	i43eMHckr0bcNcRaue8XUFZ3z1b1Bvxo37pwvkhRI78PujzunuwjQ5wmarPz9FRW6NJCpFQfxH9
	hSA2P+pBTITPrToiX94bFZkUD7qFErb1uq+xH9IiRvJi8d9TjYfctzMuQeOJdMA2RS0Xkfy29U1
	CFe3jgl016thl6tWmK6Qr/Wy9m0/Dm8D2gwi204aYckBb3f+YRGhX/KeI5i8mL5wZhEn+SmZOdc
	xHO8m3rKvHVAm8rtfLTJbqqT3fQQ59nBPXHgtfySJ3Iv/q5O+viVRresfIqI0di2QNQfKUFE+Qm
	Erch4Pl4NnovWSfj/pfOLiae7R/xjTizyR9ppqhuC1JQujHiURFYXFUycfAz15FOEqa5k
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr14684551eec.11.1796738809893;
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm54974293eec.5.2026.12.08.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Message-ID: <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
Date: Tue, 8 Dec 2026 07:06:48 -0700
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
To: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axgM71ja7qe_czQG@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 7:02 AM, Christoph B?hmwalder wrote:
> On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>>
>> On Mon, 07 Dec 2026 00:39:20 +0100, Christoph B?hmwalder wrote:
>>> As discussed in [0], this is the DRBD 9 rework series, for
>>> for-7.x/drbd and linux-next, and later the block tree.
>>>
>>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>>> replication, a transport abstraction with a TCP transport, the new
>>> state machine and meta-data format, and an optional DRBD 8.4
>>> compatibility layer. The patches are grouped by topic. Some of them are
>>> large, because they replace most of a file.
>>>
>>> [...]
>>
>> Applied, thanks!
>>
> 
> Thanks Jens!
> 
> Just to make sure we're on the same page on how to proceed: can I
> infer from the naming scheme (for-7.5/drbd) that you plan to include
> this in the 7.5 merge window? Originally, I think the plan was to only
> let these patches sit in -next for a while so they could get some
> exposure, but I'm obviously also fine with it landing in 7.5 ;)

You can't infer anything from where that goes, I just wanted it to get
some exposure in linux-next. No current plans on including it, I'm going
to let bug reports and you guys drive when it should land.

> Second question that ties into the first point: do you want fixes as
> follow-up patches with Fixes: tags for the above, or should I continue
> to send respins (v6+) if any findings show up?

Either way is fine, I'd probably prefer follow-up patches for issues in
the committed series, and then when you do v6 at some point we can
replace the series wholesale with you having folded in the fixes.


-- 
Jens Axboe
