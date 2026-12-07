Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663226;
	b=lpLqCxuic0S1OOB4yjvOUeWc3ERRi5kqk75D0xZxnwrpp/gDWPNj+kb5GXE9J5YtBah+
	 NL3nRoEnq6mWHZPLOE3pZ5ee798+vhYzbTNNcJeNLnbMPvtmNCsHGlC4RmVdYesmb1Nb8
	 xgxaNIa35DOwwJ3LXfcb8+UTGEvYE2Tyc296VHWkhiHdufVO7pcpMZINrhpWQj8U6bsIe
	 J3lB+cE8Qtl4hJzrRK5D6IDuWuM8zvaMwY8v4DsdIPa7rOIS5UA+zqz/9wq5JYSrSHd9k
	 gAV4PVkN0fVTwbPjTn3sLxXjYlFOcgmMMDuaXho/90xjnnzjO8J7V0ZoJIKahILYNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8dR7yYMqmYwX7bvbqisbMyxkBweTcRea/1PnBXHTnec=;
	b=oaDzBXUycRMB29afu5cnkMy6L0+wGPxdO1O0NU7Y4QhmY9Kw9+TdaEEI5zf4E5qK48zT
	 stX2rSpVuj3+DXPT0eBaYYY7la9yRqC6SoXez58mX7z2GMhEfb/UGaHB6zvnNrIamPnNl
	 M8GD7kosQVjQOcmz4L/rncii1+Z9DyoOCT3dOosZ+OqJNy2fJCUncZaktQeeqbex1+Hrz
	 BBN1g17qHoYRMjEGv5RzzQjq9Ld2lRoir23ZNwZxdGXXUqRdcOshmQDGH+H261NGzK/7n
	 nLrPQS6viQAfYUJ3Xuiiy5QnqpFsfs33/iLpK8pS2D4Xg1QfqxmkofrSqkPeR3a2scQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MSpf+vYo;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572CF606A324
	for <nvdimm@lists.linux.dev>; Mon,  7 Dec 2026 17:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572CF606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MSpf+vYo
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386d1859e1cso45770eec.0
        for <nvdimm@lists.linux.dev>; Mon, 07 Dec 2026 09:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796663224; x=1797268024; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8dR7yYMqmYwX7bvbqisbMyxkBweTcRea/1PnBXHTnec=;
        b=MSpf+vYoWFpjWajj+tYCQht/k+WGyCeAZEPuWzv3Mk7o2hJiLwz12f0EDdTT/xRzeL
         KLBaKmyD5Ypt8/joA7/bQciUoCu06jdLx/2U0zbDCzq702/w5efkae8ALyETDJwhOxzm
         ZMHSjOVFvvZAn8vy8Y24W0DldphaOeWJ17Sz/fiRJ6A3RNoB/AO/D6/DFqhms+i3agsz
         sMbxTVQTc9iTQ4rrcnzpOnJ1pj+VZHkIB8vEc1/IROocaG9IlUk8qK6b5IUlESy9KTRI
         3WXoQVhMxEpGO3omANpfT+1rzouMte31YzHP3iWA6H+ZTuStn3xlsMHK8TXqE5F4iRMR
         7wSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663224; x=1797268024;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dR7yYMqmYwX7bvbqisbMyxkBweTcRea/1PnBXHTnec=;
        b=xwvxXevnLgwfnzrdtogrZj5W+u35xBGcE6U8JpzEWV4f5QgMFwXlknT921ZuMtseah
         69gdeGvW0IPG0E3Ik7skUDKto4sX2hy2ZH17dMj2+QqWUrbOuF5GEY3hsg42JbTgdEaI
         4eN9Bcnc64WCai66766qP2nZBGuVjURL0Anes1qQjJ2VYMvq20/pwZWFncka+Z18MBTj
         0+IRjxij0FW5v5Kk38wDLMI8QFIo6yOVSgMHLWmqOuP3AcAUVkEkjjS8r+uihkXw+oFj
         TSFtCbu4+46fBcNcM7pWkrK5mHrdQAJv5JAlfXPrIRyexXIrDfXaXgXXKqY7bSd+5DRo
         13Sw==
X-Forwarded-Encrypted: i=1; AL+hErFMEItp4LG9FlwqurqMa0w5yvyv3oqeOi09HIUWirRpR7gQFfGan422yOc15bCgdMvOka09dgM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEK14afMbmuorOcJZjQjvh3McLMj4PBmxWxkrnJmWwjHefmncdc
	6GMQosviTFH149OjjilETSFHRUSMwngGKCRjPAYkn0Bfwmq4o2A+V56DLBN5HRgOnBs=
X-Gm-Gg: AZFdTZfozZJac/nj6paDZCqpCqpAnevPNo20ZKsI8D+L8BjYeNJ8kg8xIwC5pkdiIC+
	gJMG2wWhDUqP4jlqSq6cpTF2EbQ+L4KxSIV1bCZiuqJXB6gw9VP0ZY8o8nKfWxiL4nC7eoVvnDe
	28VXVCFQ0YFVDJX6HwzX81m6vA+oRZaeSeWTzNjDOOtWCKJLadLlOU2f6hqNkdJ08jQS8gmSKmY
	17BzQBHl0uce1S37uAWwVx52LO3ED51dqIPYD+Tn0B1a0b++cq2eyaHJTJ3ouA/ST1eRrG0B5bl
	aqECjpKANKbL73RKsgAirncjnrfr1a6mFRyqhn/gmCc+411uDeDujXMMJeQZuaZg5faiNNDvmtW
	8gSMNzbAImEcz7k8SKaOJ3+IVegpkDbhQOMI22SI3hLQ6r4asGgJpjwCQhGVbENNNuqlTL5mbaj
	No3B6vM1fu/v6cw9qm0hIsZNeQt9Y6Jnx/aVYKqJH6kAEPko8FT31tgJIxRg4vsiQaVjtEoi+lv
	w1wfkjHUg0tjMku909zLYpAABv6w8xg/4AqTIauVGI9PUHZWLODjjUAU8s2oYri98FqAYBZT8sO
	//VMLHDJhzwEEuYHpsC5K7Cvbo2p9WgSKbD5G4FWiEJ5S0ggM/4XkP7TMXUlg8TIxmeqrudmRAX
	GyqfzvwFpyfAzyTlVQEtNGbYqnTscpPekzoRQx72pQSe+LVyA
X-Received: by 2002:a05:693c:220a:10b0:386:bd8:7abb with SMTP id 5a478bee46e88-389abf1c684mr71733eec.11.1796663224201;
        Mon, 07 Dec 2026 09:07:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm43660754eec.12.2026.12.07.09.07.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:07:03 -0800 (PST)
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
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-Id: <179666322281.13885.3137418719651229732.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:07:02 -0700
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


On Mon, 07 Dec 2026 00:39:20 +0100, Christoph Böhmwalder wrote:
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
        commit: 5b6194036b4e9459eeecfe21137ff251ce3c7bbf
[02/21] drbd: extend wire protocol definitions for DRBD 9
        commit: 4b86158126635d9e3725329ddc46d57ccd0c9c77
[03/21] drbd: introduce DRBD 9 on-disk metadata format
        commit: 8f0ae37b13b07f5767236dd2182bcc98396bc1db
[04/21] drbd: add transport layer abstraction
        commit: 0139097a98379a060163d3a27ff3f850cc7b41ac
[05/21] drbd: add TCP transport implementation
        commit: bac1fe2627f9ecd33556ff0622594029361fe7f6
[06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
        commit: 34a8aa47247a2283bc3b7a4ae5ece0b9c7fd3ffc
[07/21] drbd: add DAX/PMEM support for metadata access
        commit: e83a94a7252c96ef7e8145462b09b9fe41eb1274
[08/21] drbd: add optional compatibility layer for DRBD 8.4
        commit: 882fe6a23262085a4e65a41762c68684f14d6ef8
[09/21] drbd: add application/resync IO synchronization documentation
        commit: ff40bfa1ebc98661b115b5dd72f22be8c3f66818
[10/21] drbd: rework sender for DRBD 9 multi-peer
        commit: 7ed52b81a2205c5649ef528ed3cb03b42d351182
[11/21] drbd: replace per-device state model with multi-peer data structures
        commit: 3bd4578c151f4d8d2cb03192b5923f5c8d6bc565
[12/21] drbd: rewrite state machine for DRBD 9 multi-peer clusters
        commit: da45a90e19e1569dee9d7ae43b559d0695922bb2
[13/21] drbd: rework activity log and bitmap for multi-peer replication
        commit: c84a736fd1c02c80e83d54e1072162898681d43d
[14/21] drbd: rework request processing for DRBD 9 multi-peer IO
        commit: 222d51c74a1df0e3c767705dca0846b5dda07a10
[15/21] drbd: rework module core for DRBD 9 transport and multi-peer
        commit: 3bc02ff5d2cc7f8d0bc0c6690a6b28a18372fbf1
[16/21] drbd: rework receiver for DRBD 9 transport and multi-peer protocol
        commit: 7fa9349f172b510a16cbb472ab1b85750eef94f4
[17/21] drbd: rework the netlink core for DRBD 9
        commit: 5861e91284b4e28cba572707ceb132fca7cf18be
[18/21] drbd: serve the "drbd" genl family at version 1 for existing userspace
        commit: 5f17ae095c63a3dcb3e5572ea9f7e9f6c3c2e24e
[19/21] drbd: add the "drbd2" genl family
        commit: db6f079164c8ac5179267ef5e864a5be14fb8eb1
[20/21] drbd: update monitoring interfaces for multi-peer topology
        commit: f39093771cec27f9e0bfd9e258a7ac86f586c4ed
[21/21] drbd: remove BROKEN for DRBD
        commit: 0f9f9b83b2f99c9db645485f40ea0a56301a379a

Best regards,
-- 
Jens Axboe



