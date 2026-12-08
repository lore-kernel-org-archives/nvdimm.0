Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738534;
	b=5lyx3d02bldMOffT9K8RpbpOKVux6+BzaC0DQvj61pe7S7nYFK9OUSt/f7tVqnB+cMqH
	 Xq05w8aCNEEc2a4nfR0vY4y1ribJuZucaOGnqC8V/gv9GjNLmgv3ze1bPtIEsns/JntPi
	 2zIJ7DdWtSlrCVckqxN2CBeNGBuoycopoWHCliNwAgxdEwr1PwgygemNSE2p8mb5/Yqqb
	 pAYuC+mUkYADbdQJkMRTUMvovTQPTADxAd7VFaQHtTEwi9XtPyX2LwBskEuCxEkm8f4FF
	 HiteRlfyZHB9aGjPm5P3pKWTOA3ZpiCG0uKFT6qNaJmWuZMGeOxAbwj4CBbELX9Es1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
	b=nN00x0uJXOEhEpuXT5lnh56/cW8T8fzA3ldaejuk4LkodR8o23DDyyAi98a5ewun+59o
	 i+t9/mnml4MjTw3NUE/rP0IXKiezQ8HmPlfsub7JcY6UVKN9tTAS52DlwAPMn36SfOjkF
	 xAlZiM3RZJIbTnGbTmhb4rCwSxvL5UfHPAGjr08kECL2rYemhc8L1rW9opA/e++Z0AAqb
	 H/JC+BFYN5yOH6VKq7TfxwT7Z9iYUVHWV9c7QjcEq6NFqj+8qYis/hL+nH9Hpa9PaQ4Jk
	 noV4W3//BKy/2FsXi76+d87jBRk4I20QoaTyEHcXTMA87+f/ZKmeA1zveRmBHTcMczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=RSBQSHZ2;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3931606A697
	for <nvdimm@lists.linux.dev>; Tue,  8 Dec 2026 14:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3931606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=RSBQSHZ2
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5545be03b2so426637466b.3
        for <nvdimm@lists.linux.dev>; Tue, 08 Dec 2026 06:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796738532; x=1797343332; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=RSBQSHZ2i+C3fSF2sUdBYowTUsq0AGi1j1oiZv6+jY5w/5V2nBlPWS04QfQkAKztGA
         R9Gxy2czkzJ8C3ayHUB65Nl46YLCalaGSMtqI9jBCoF5mfn9oCESbdrSSTJSQ8mj/fe0
         Q+otG2F/CvARexJBd++V4icR/j+wUQ+19oe8viFpmbvC7Z5zPY3dT092f5Ap+J9eDV0U
         0Akw3jJWAkMLgg80WC5qrcKpQKQhqhL2V9uex0uUUKGk1ejcQczNoHL2w+Hnr8N0rh56
         KDG+kYAjKub/eUe1WueySkQFW9JDqIdRWIseYHZneVjB5XPtC1s4MCMGjmakrnOJ166j
         cOdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738532; x=1797343332;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=r0fKqQBApvm0jgvMA75Fv/xxZ0JYoUCw5zKNF0Ij/fZ1cVciOEj+ISYEAowVclKrJt
         chXaz4xjmZi4fgTccOVdOOFHH5LGswvzqi42QQDMk6ZZxJr35QdNaGLJ8bnqcHq5lqRR
         uA4ifj1zDqec6f3+3CHRoquYu57ZRDtJIPHhixKj3HROqDTnCRFxUDw+I4EWeJnnuYPd
         DlKUertq/d1mNN9zAQUj5i+tdOF7GDcqlo32Iwm6JjLopNPSNLiUVLQ9Rsun4krUNoWq
         Xn1Z65qYXjiF/E8P8aR4dLl5vw+gcRYqUuGnCLNUvSlN2hawhjU9lTRrUvDa+4SovfNI
         PDxA==
X-Forwarded-Encrypted: i=1; AL+hErEGRgnQKNjOdJ+J1PuUKTxeKnCfx2Y6KogcUC7yRxTTZm41ihjDpP4o5dNYr02Sk3eE/1r1Ri4=@lists.linux.dev
X-Gm-Message-State: APuU4Z9m35MSJ2IAwjbo0AnBMdabLu2+8GJzeC7rDlyOhfP7Y8MDt8FH
	QTLnIEbRBEtKIzYk/RNoKcACQhs7hI+wcFLQJhRVZyIAeKlfQSHXLL6OgN1twaMHRLA=
X-Gm-Gg: AZFdTZcgwLSd2gQrmvvkhA91RD5Mc0gWkqi2qBqfE3i0LbRqsZSXiXYXHDXfP3q7K+W
	1Yu6UJSvgr3uHXtJYnfn0gX+41J5bl6rp8X3eHZAQEwt7pgZ8l1UAo1PFlt1POQ1t/mXlD3WB9l
	U86qU/ow++rEitnO4DpTXxfJu/mprwkeatSCqj2jBEn28PN70aa5fdnB3k1U12afekcS6JWEVLJ
	h7wzobB2BfPvNGQ7Eb3csWDiir4OOb3hyhq0FdLQw/G4Zb94V7z/2uKwI2hwhcFbuUKVwtsWSco
	sFk6uUIw6JcQ9fo92LM+60VeUpfIyBsoVlNJa5rEnHwL5XmwCtK2WP97AzLRhWVZisgdEEr20XF
	S1Qdjqn/SXXCI4AEf8OAmttTKxF3y2ljZtSVTcGYGRtJm2Iy2vOQflj1xMQjbLYZdLEpLbOWusY
	r6yl/YQfKlbwNcuUVXvoiXK796WJxcpp2yJHrniQdAq/q4zFEj0FriggwgGKiagzZiYRAZifXMa
	w4YzVDgIfrnF8mqwXqmxUJx5h+hBL1BDp4YD+OxzPl9wS8IbRPCMNW2ENWwKMfzayN4e1pcJA2r
	/Pzf/p2hWG288Yi6HqyMnA3GWZW+vU3736WjfM2aJ2JCTzOWaMoBe088u6aqncVPRBGIqRM=
X-Received: by 2002:a17:907:3e20:b0:c55:8c17:377e with SMTP id a640c23a62f3a-c558c173d8dmr99183466b.6.1796738532157;
        Tue, 08 Dec 2026 06:02:12 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm31304520f8f.27.2026.12.08.06.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:02:11 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:10 +0100
From: Christoph =?utf-8?Q?B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
	Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
	kernel-tls-handshake@lists.linux.dev, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-ID: <axgM71ja7qe_czQG@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>, drbd-dev@lists.linux.dev, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, Dan Williams <djbw@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179666322281.13885.3137418719651229732.b4-ty@b4>

On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>
>On Mon, 07 Dec 2026 00:39:20 +0100, Christoph Böhmwalder wrote:
>> As discussed in [0], this is the DRBD 9 rework series, for
>> for-7.x/drbd and linux-next, and later the block tree.
>>
>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>> replication, a transport abstraction with a TCP transport, the new
>> state machine and meta-data format, and an optional DRBD 8.4
>> compatibility layer. The patches are grouped by topic. Some of them are
>> large, because they replace most of a file.
>>
>> [...]
>
>Applied, thanks!
>

Thanks Jens!

Just to make sure we're on the same page on how to proceed: can I infer
from the naming scheme (for-7.5/drbd) that you plan to include this in
the 7.5 merge window? Originally, I think the plan was to only let these
patches sit in -next for a while so they could get some exposure, but
I'm obviously also fine with it landing in 7.5 ;)

Second question that ties into the first point: do you want fixes as 
follow-up patches with Fixes: tags for the above, or should I continue 
to send respins (v6+) if any findings show up?

Thanks,
Christoph
