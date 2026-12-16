Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429239;
	b=UoU1uRCPvDcl92p3QvA5llie06Q2ka0/h4g9j7EiQA+b/bnNkHbMaN7xgXBsHpFTH+NM
	 J5BMaFbkaJtqmKrvegftid23/l/TJl0M+oFPKFskBGTmamvzU9SSUdnqWrMtzoswzh7k7
	 jlAp49ZjdnHcBtUQp1aiXDpeibMEb3OxmuhL8jNxNq9HGpg0EQ+ERXc+PMFKdjSo/OR6z
	 /7M4cM3tb7v8a1c9Tg4AeWsOndau7JaiiTAWRPbIq4OgLstiHXLRhlP4hK8muyhPZ3xcm
	 q6BJ3PlP3jT71q9KHAOXv2jufYCqWyNfZMXUk07Usl9cV+OPeKNxsKVNbU269+AGQpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
	b=16dzLDkE7xYfMZCe2afoZpxo5bD2bzZr0zpeJwgjZi0x7mEkqk9NQR8PPFwez8As1mqK
	 T5beWwQMKWFnNMUko57YPbjo9KNSKimBlLs4mpaHBrH1UzvH55+lX9cyNSVgLl1GtzWnZ
	 vUtljW6oMNqsRcQ7E11RCde2FNlUbuED3LmKzn506zRAGN8rAxK/xOwU8VKZW+o6V/Lu9
	 LrpCKrKlAgKV3jsPvWJdIYdfAoxVBgdIfTu5sjAd0QbZAkcITvoqnj5CXxvqxQkJb/nte
	 UZLLjN4SW8BzpGzaihCVwH/mprbHNDYi4N38eNzG57QsfXz7zSYmtuArM08KD0BIpBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70770606A326
	for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 13:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70770606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2597430c88.1
        for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 05:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797429233; x=1798034033; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=L1od9gKXiTYWcCyNO8Ga5sCdKSRGyTyi+rObErUjGTxLyzfVJKM1e25tpZPIBkKFzX
         /K78TUXaN3//D7/Z3iXxagOcSD+9jk9BRppKfI8JKj3/GujETJGwNqXP2n9YDtxp/Rez
         qiOqI3LUS8MFtvg6aOcMNJorsqKZi2S3v3f1hcLMAOEabiNVxhgfhQeBkKz+hUfa5b/i
         zjxaqIEGS9QRO1J33YT22kSXBcCzdjOF4y1iAdlHJYNE4GkNFikHPQyZIo4HOd+ZI3Vk
         matj24xvqW7HMrwkCX31p5d7Zso3kEr1go7eERej87KDTyu2qHXcG+0olhGzpfZNb/hP
         R1wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429233; x=1798034033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=tAAXc1W+IkhdHCk3GnShQ79q/nsizGwrdtWiS8Tg4vlQSqJmmTFg9cMGzMFvR3fqeH
         SON2H/aeoEmpjJ1D7smLok4FmsZQKhscZS/8w/1kntCe5vl/1lNm9KPrJ71fQn0zBHZm
         +6nlnFApTgoWn3uLjUTZZ7Bb3sIlaHhVq8nY6v2M2sDL2G5z+md7xZCeHjg4EYcEO+lw
         6p6mi7mpH7UA2DGPnh53DdXzgKucwAypsR0IGvjJ8ZXWLSKsmzSIlVuHa1wnRokBWY0z
         aV4RgFLw4q2Lt9PwA7gTIItyOvHF+Ensoymf/LrG7VU5TjEyVoTfh9cSNPZ5TcWfvDZA
         UIbg==
X-Forwarded-Encrypted: i=1; AL+hErHmtqORLXwyZuAlSTJjZyBO+7l1H4+2bAOlKds4ngVEHDhisTUrWDxsHEklnBnTA12vUT73juA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFAK6QjgI1WUU2e9efqbqJ/ayN/8+4VqYCKimV77eMvwOWM5mKn
	ZPjk44l3wP/TxWok6phLNUVN2+ikIwycLkA0k3Foce4Kk/5+WvztVZgJZXB9nf2/x/M=
X-Gm-Gg: AZFdTZfELa0vhldZ2DXC/cWPWF1afn/vpHxliX4QauobmP6mM/mX2w60v+v3Y6qtIzs
	/R4GEpZuQjJoxB7IzMG+rn4dpDbi5OAMnk8U0Ij+wZoj1VIvktjGMKzRdGIetzNItg8Gc+WijZ6
	xLyCVTvD9apvQi3DxWhoSpgBfADHrHS1SPoFiOHXi21qAY5JoyQfQYk955JqmoDn+2lwRm5eatQ
	W8ditXRzt3s37mHotrTocYseYaeImtsc+fif9J9AlxipEsc3CHbS94AzBP2/Je8YELEv5O4GgNv
	LleYjQ6ymqXKwbf91J+69P5eXw4mm8dgspNzaqup9rO1sNAJ6fnFF/Ymqz/ihbMP0lMZ90R0DSi
	7EkGyk7uKYuKtCre9vL0YTRJUBhcB+0svQYhWXET9akdqydry7m88Caxqc7eyHku9WEcoJ4juqY
	WLZTaC8Km8uFLhCO1MaPE8xyawys/ZX1yG2Mg4fDZrez9MVikMrjhxwex7/FTmPUa5WvcSykwjF
	lXNy1pHZHaxWdeP7fvMb35rT4JMSnKRZ5MRh9alc9dUcXEpu7AMmbAf3uKSNiYEGf8xvhv3+Enk
	hEL9eaUdZf6hUbSKebjurFvYhZiBRwr0OwUtUNEUtPqBQRWvXeB9pq5l/sjsk4oi2kKKYyZutV8
	N95oNXnZs/66PjuRTC2tHLZr4kU94GVYtrrKOhfMQmChRd5vkv2LoZC0ktRaghyGzd5Wq0Q==
X-Received: by 2002:a05:701a:cc55:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1b859cca970mr2933793c88.24.1797429233401;
        Wed, 16 Dec 2026 05:53:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm11214073c88.7.2026.12.16.05.53.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:53:52 -0800 (PST)
Message-ID: <f3de0730-41b5-4d61-9143-e99f032ba392@kernel.dk>
Date: Wed, 16 Dec 2026 06:53:51 -0700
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
To: Christoph Hellwig <hch@infradead.org>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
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
 <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
 <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 6:10 AM, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 07:06:48AM -0700, Jens Axboe wrote:
>> Either way is fine, I'd probably prefer follow-up patches for issues in
>> the committed series, and then when you do v6 at some point we can
>> replace the series wholesale with you having folded in the fixes.
> 
> Eventual wholesale patches would be very useful to get a new full Sashiko
> review.  Right now it has so many complaints that looks valid that it's
> hard to track.

Right, but we get wholesale patches start of every cycle when the new
and updated batch goes in. Mid-cycle, follow-up patches are easier to
deal with for me, and easier on the mailing list too rather than get a
new big dump of patches.

-- 
Jens Axboe
