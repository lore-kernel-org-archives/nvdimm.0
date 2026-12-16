Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426647;
	b=L3z4p9vONw+6xOIYDEgqwSPYukn79Ndo2mEdq/2fPignNBa9wAS6swkWuGoZsU6LGDcP
	 4gnrvH/7dJJOruQJHg68P+LBhFJDSxqHaxv/tSygT4aTnXA+NliF0UabhqyBvbIfRS/Gj
	 xermmsYpkEr3raknLkMgm9tWn163VezyjXriBApDVNjNEvCjhV/2K51KIc4HRJfOvSCXQ
	 rfCEY5/g2rVWOzsZBQEsB9SBBZHezwip0wTPqD2hfMcHEKHZ7/0c7BEhM3xYx0U7RM4r4
	 Y+z0yrUZd5/+WMWshqbB80x3gp15DdUQX+YsaYvN3bZUT+sSbRYZUSWmYm9BYzsbGgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426647;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=t8/lsFGun9sVDyH4IU5GPl+xoV6+Dl4L76rQHDOiyGw=;
	b=aaJuGIbKuFK2Vkg3fKFAd7wRXvtS4zlGvg8vitHjoSl9vCchtQLnnIjdi7S+TQOISWbG
	 +iz0jIIEH9Uqq6e58iZtGWQsJ8BzWyW2hI995rnmuTXaNuYhKD7NR7nfh4cK3KbDMD3lX
	 QkJ2MseN0kQ3m9qqkW6D2HTPmZGPwR53vYB039ar0WxdePcVCXOw2OD2lCntONjozFS6W
	 DRQyLdq7u3y0IhkH2KVmjvivkhC4MWPWQYhRflAWlPN0xyVfKyPo/usbnxJSj6FS4XBER
	 0c9RdPN1SGRHCmBbRuQB6TG3job9DGzgXZ90WKhKOgISdUlp86V9s/0sKD8Uyv4NYzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uk9LRPVd;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0DC606A31D;
	Wed, 16 Dec 2026 13:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uk9LRPVd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=t8/lsFGun9sVDyH4IU5GPl+xoV6+Dl4L76rQHDOiyGw=; b=uk9LRPVdfVFYYPLsdJymn5C2Gm
	Y4TRd0UjUJ5neW3DIPXYTTO+wZw9N7F7IvStU+RVHVVb98BKer1B42NErnZ8zlVm/lc9DT+LrRbG+
	D2tKpxV1FlR4bOmJ3NTLA/eh+7yLuUCUPT28duUNQDtT0KIpG+4bUAPQPMwM+/EeU5XF31JZW4D4u
	157FQN+3REx/vJmHQflqw1G/FjNbxHWzi1feGOgRmYGWtRhk4s7RbFxzMFlNOimmVCRIj77A5Ygzh
	nA+S4nNf81C/Aw5wKs+3PmY567sFNJJZMPWnAtQbfyFHJwGqy/wmbo+AK8r0nSI/3gIXhHk6QvOqf
	jltyPhrA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdomL-0000000DoqB-3y01;
	Wed, 16 Dec 2026 13:10:45 +0000
Date: Wed, 16 Dec 2026 05:10:45 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	Donald Hunter <donald.hunter@gmail.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-ID: <ayKN1cY6Dqw2z1Vm@infradead.org>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
 <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 08, 2026 at 07:06:48AM -0700, Jens Axboe wrote:
> Either way is fine, I'd probably prefer follow-up patches for issues in
> the committed series, and then when you do v6 at some point we can
> replace the series wholesale with you having folded in the fixes.

Eventual wholesale patches would be very useful to get a new full Sashiko
review.  Right now it has so many complaints that looks valid that it's
hard to track.

