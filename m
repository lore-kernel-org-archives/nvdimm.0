Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013109;
	b=R3sBXNPOSNDzr7oH1xPI/ybCFgJfoPdU6ESEgwXqxvJrr07WxmK++GD2xMcM+jubavr2
	 /4hJZAnPcNCLrHjNYRInQ7WB1d+nU3yER3pSWzp04pSjyzgltx5BwBPuf6JG7JyItVl7+
	 C7AJBogKWBUU0cRnqJVxT9rswDv4a8vJVcab+ivb5uZX/LlojGQp3lHpCVMSdUW4ghlxI
	 pEH+xXbws0PKEqVuytSTx8iXrEtMaGxycFYQ2fiRuJsaEOhrH5azDU8o87VAD98p7aSE8
	 u/tJNGwms2S40+OcAzxvnqz0nLHGtFiFewMsM2yrtDl8k6yzc4Q7VMQb0ar0FSREIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
	b=2BlADqlIJbyparYh4+FAum+BwoxdEVMwMocm3/yZfXONHhqZso8abiIEewouN6VdfsSc
	 Zz/XRhQO34zDaWBpdqr57fAX+MqFI8yS43wk+nV/Ltfja0loRk590TQ9Clo7zw7ClmZ6F
	 28dHhhRhHOTMq2CuF7rY8rpfal7puxHocLZ3dUzwss4Xb7ibCp+h+k2SVVXmeZh/zMjA8
	 h3rDZ+bEYmXtcZ/tyWIvJUTFVWzBlAzI+OtnL3K9UPCmM8YfdKxR0Njh+QZZyGVGTsi5K
	 FLSq/NotYvvfjpbBnqDCCosT8ItJ+jKeoWGQJUqFkEso+tFz67JIwX34yc70uEkt2yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hw6PnwCr;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B19606A32D
	for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 18:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B19606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hw6PnwCr
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso561882a91.3
        for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 10:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797013107; x=1797617907; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
        b=hw6PnwCrh+Guwe3pK70Cyccu0e3+2WnhYlwr15mugZbjh2KGljKJk+lwN0Jrn53+ao
         NdgtWPqorhpWQyr2h2JVgk6imPaDJjXbc28HhSnsappp1z+eOaDZLYDQ4HIvKYdaOUmN
         4op5pz2366gVy9qPjh6UMA7NzJ6e6hJMtdapZQGBJ5mvPl8ttcxQUqIXcqs8iitqiy9U
         pZTA2yt7Mzg8pimtW2jQKQHw7wQU9Qp3VObaLE6/yi4eeC69S8gwot+wkGbHhUzMkBOE
         DDXifRdLQalDk4pI4RmHlJnwOQFxDeg6sL/oHB5vLwYftZK8PXTsKtutM0ba5+QDWoJf
         LT1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013107; x=1797617907;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
        b=I9MqRCq5uZT1jF1PKg1Jzc233/Ub3eIdQ3ZqC11zqV/EeHBO0js30a5TrLjcGo8Os2
         MTacpL+P961c/e3P7zvT5oFviWsO18P3qjAJAwkWk59kty7cOHbijaTOQDKfXKt/F5Mk
         0zhN1IZ8laM5IEJv3OMPVPL+O3ijyHXGYFbqcCUcLxGkKUtThe3vji1qMaNKpsvQK1UE
         QxkJjaZeiexq6/iYOiOGRbrDAjue/c4kksuAgSFQB8aThyTRF8mcSnEn/0sbpdx2GPs9
         9ZCoEpHpR9/hNhR4NlKMrSA+Da+B6t5S2Kf+V38heSWCwWTABZOFLzgZfGj+xzbHyxYI
         JBTQ==
X-Forwarded-Encrypted: i=1; AL+hErFjbcVCxeXbMzApsC1JppGqCpsALrIEArrxZX9tCW0JZvMMp2REHhEVRJWep7QRv1v83TsnAG8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHIJTHHejhbATWk2FSLHsySFsjnHjEGy1G+isVfb8J8pNEw82JA
	RfI+In0YCYc85FM8jdUp1TPSkyIknvzGO4z0ZV+UwSd24AGM+vI1RSXp38VS+Y/UPMk=
X-Gm-Gg: AZFdTZcEn+RAsHUrCjd1TNHdztPMtHcR7La/4iX7sxE3bSaBjq935fNo5cdSi5J/8OV
	lKlnnVAOY1BcZARPM2bGUcNBODdTW7Kkk6EOT4Y+hJplTojLJ3BM7KGI1oIA03TqUKQjFTzG6Tu
	TW1qGPDTU9Sp6mPqyQaBa3I6dENJBqvJxZ8fr25RcqEqRrLDBRarmYfABm9d4ewmkTln/JhVfzL
	/SFPjORvhQwKAlqoaRnWQQLxZN2ciAjp6EEPMtCetENq95/z7C4bIEVGkozxYXpVZB/xwfGobOf
	6hiH37zrYHisdLnaK33hOKWFHHR55d3Y6xZZvVvgeTF/6AT1P2tR7I+7dCC7Yhn2t+KaGZLh/tw
	PO11uGVQG+HCAy168wpAnoUUByZdgTls4np1/CsxX+XE8uV5CFHwEcvQZut/lO+dYbBW/nkriXS
	0PZzwWlxVSIeN43Ic98mB9o5VH2/0yNS7fqhDNtCqy2zBQZotqRRXpctYOOoCkO/p6SfHmEAlT4
	nEOE3a2xnsZ3CBHcT6PKyQz/VCjDfRoGU/a0Lkzu50mq0DzZzmK66I4Rk2wqSa357mLgoL5Dsce
	lYmibatIPZIMlpYh0aOqeNbY1b1j97lZ9dV89nSU9olDq/sAYeLqO5jitsy2lSlBteA3PO+SWCt
	a2PO4ts/7bjQ4jehxnQe6on9QeGZ0m0wJv4O4j5shVtXEML1p
X-Received: by 2002:a17:90b:2d07:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b8ba834a49mr3024328a91.40.1797013107081;
        Fri, 11 Dec 2026 10:18:27 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm2983203a91.2.2026.12.11.10.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:18:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
 kernel-tls-handshake@lists.linux.dev, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 Donald Hunter <donald.hunter@gmail.com>
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
Subject: Re: [PATCH v6 00/21] drbd: DRBD 9 rework
Message-Id: <179701310545.224513.4553994912975101578.b4-ty@b4>
Date: Fri, 11 Dec 2026 11:18:25 -0700
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 11 Dec 2026 18:51:25 +0100, Christoph Böhmwalder wrote:
> As discussed in [0], this is the DRBD 9 rework series, for
> for-7.x/drbd and linux-next, and later the block tree.
> 
> The in-tree driver is DRBD 8.4. Development has continued out of tree
> as DRBD 9 [1] for more than ten years, and the two have diverged a long
> way. This series brings the in-tree driver up to DRBD 9: multi-peer
> replication, a transport abstraction with a TCP transport, the new
> state machine and meta-data format, and an optional DRBD 8.4
> compatibility layer. The patches are grouped by topic. Some of them are
> large, because they replace most of a file.
> 
> [...]

Applied, thanks!

[01/21] drbd: mark as BROKEN during DRBD 9 rework
        commit: 894be69a45c91af298f126c713b9f61ba8ef3505
[02/21] drbd: extend wire protocol definitions for DRBD 9
        commit: 35ebcc2cdce61b940fb54a178f055fbdfe79a174
[03/21] drbd: introduce DRBD 9 on-disk metadata format
        commit: 6a6d50ffb66833017ba5cf7daad2977b7bb6841a
[04/21] drbd: add transport layer abstraction
        commit: b45a1a6de49aad806dbf91d81f74e89e13677dc1
[05/21] drbd: add TCP transport implementation
        commit: 51f6f616c5e0815adaf80949d063c9c62e63b984
[06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
        commit: a2a3e16f2b4298d2b33aa4ca64e30e3be84d82ca
[07/21] drbd: add DAX/PMEM support for metadata access
        commit: 4a24085dd66565ebdf65887cfb7e2486630eed4a
[08/21] drbd: add optional compatibility layer for DRBD 8.4
        commit: 1004a2b661ad003fadcae1578c3ecd988369043b
[09/21] drbd: add application/resync IO synchronization documentation
        commit: 3bca0312a83ba03c85b0a6e723d9a15047008be7
[10/21] drbd: rework sender for DRBD 9 multi-peer
        commit: 4412307386aeae6fdcc2f8246bad8021e9039a58
[11/21] drbd: replace per-device state model with multi-peer data structures
        commit: cd4fd315fbfa1b3918ab6e8aa4573a1cec9d646a
[12/21] drbd: rewrite state machine for DRBD 9 multi-peer clusters
        commit: 398e6c7c2c0ef7cd3a0afe3400ff43ceeb35e287
[13/21] drbd: rework activity log and bitmap for multi-peer replication
        commit: 466cdf600e8f687250cf0f0839839fa59f4528a3
[14/21] drbd: rework request processing for DRBD 9 multi-peer IO
        commit: 84026f05c0515223f161d20891e8a655e3f223f4
[15/21] drbd: rework module core for DRBD 9 transport and multi-peer
        commit: 0375d719bbc305ec56da236a3673dc6719f1b0a0
[16/21] drbd: rework receiver for DRBD 9 transport and multi-peer protocol
        commit: 51f1a95480b8f08c0f887bf02cef4a4be9d786cc
[17/21] drbd: rework the netlink core for DRBD 9
        commit: 4e54202c982ab38e927d14a2592dff07d364a2c8
[18/21] drbd: serve the "drbd" genl family at version 1 for existing userspace
        commit: d4a205c7379a7da8af6571c5f62a5b6b6e7bbf0b
[19/21] drbd: add the "drbd2" genl family
        commit: 1af33f80c430fa50587dc9bd885a5f8ac49bfea2
[20/21] drbd: update monitoring interfaces for multi-peer topology
        commit: b973b4ece519a2754767d53ffbb288dd1ac30fbc
[21/21] drbd: remove BROKEN for DRBD
        commit: 28528f9c58dca69b99afa308e9e0f5b64693d7a2

Best regards,
-- 
Jens Axboe



