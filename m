Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720326;
	b=Ow3wPzTD3EUS6iLRTPyaX8v/XWN12eGL9rECll+tjRNW3YCU4ShEhUhXy1Gx2e6w+6AV
	 OMmtt6QQCsXdj1Ni9ofHLwsfu+dEPo3spUSKaHK4EuD650x+zj+puFS2bwYCs3BsGqeSj
	 HycbwG4DXjRNXjFGqgtajrvH/mkamFQr1q/9hT7aOmPUjEZdI9hKoI4X5O/1Q6dN44swY
	 MGE4GGan9HgH82mCIRblYTdPKBRXHaXLt5T9qxdavC2bV1TxFe6ZVqf9ihb1j6a7GFiWS
	 B2vUMS8ikpfymIfceDDTbpnwzwAOgt+mYL7Ae2huuaxw9cm/SUt1T/YvrPvpT0k6MQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720326;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=TJuVTwgayCWmUp9MNXGsEDSrMTLtgmoK1GgzEBxKBTE=;
	b=aoLWhZ8n7m32SEY3BAwD4Or2FePqpBfNGPvwWCIY21ioFfQW+KjVkAKXt1+4YsgvRJ4x
	 NwPMkEzDLpppTgdARKDTquWjttkusNKLxW4s6a16+GJ/r8MAfvAVlYiWeLl5ek+bDc0Bw
	 aMbsH/DvxkoErspBwXZK4hGyyU5R5LIWfYZLSFqMNFNPPcP1vPRfqrwGcRWuPdRQQvSTG
	 ZUzVapzuWnRYnH0VoljyZC/ul89dzmxvox6Nnm5yXnhZpT+erkyOIoKhiV8yFEX6mW23T
	 M9wBCMmFJK4r+tQ2jvNCRuxJjPxAuwxVDrBuQxJSp1cZ/ExfIjhPjLFpbRwfx2n3VGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=teOjETDu;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67307606A31D;
	Tue,  8 Dec 2026 08:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67307606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=teOjETDu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=TJuVTwgayCWmUp9MNXGsEDSrMTLtgmoK1GgzEBxKBTE=; b=teOjETDumX+9Yy2AIs6Xyr0QJS
	O4YYnUF+xF6sNw956py0FCcoW3wYB1CEx5twu1Btd7Cdhv7XVhiqJfeCYuhq7rASul96irzVxLZGJ
	Oe2uJNZduR5JfpDlncQS5GSq3wpoweLQ06r63gdtwVlzryWogihZPCKkoWSsSIhU9StaPUAeVGlb4
	RUy9j66EGPwxmbzNInPpjSAe+SeWCkbRPV7zK+DhPBjYLlm10uQvJNgcg+R7Cc2kSK+vYnjOWqmcN
	QlzmiSmOqpR/FFD0GWbE4leFf1lDKXlPQfIqS2T8632mi98YV4ht4oLIXpHu61hWRD/HAvsk2iuK9
	ptbF2AuQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xar21-00000008ZRt-13Rm;
	Tue, 08 Dec 2026 08:58:41 +0000
Date: Tue, 8 Dec 2026 00:58:41 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Josh Don <joshdon@google.com>,
	Vineeth Pillai <vineethrp@google.com>,
	Peilin Ye <yepeilin@google.com>, Zhi Wang <zhiw@nvidia.com>,
	Lee Trager <ltrager@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Himadri Chhaya-Shailesh <himadrics@protonmail.com>,
	NchangRoy <royfru44@gmail.com>, bpf@vger.kernel.org,
	sched-ext@lists.linux.dev, nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] dax: Declare inode_dax() in linux/dax.h
Message-ID: <axfGwRV48W3VwOer@infradead.org>
References: <20261205100518.687948-1-arighi@nvidia.com>
 <20261205100518.687948-2-arighi@nvidia.com>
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
In-Reply-To: <20261205100518.687948-2-arighi@nvidia.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Sat, Dec 05, 2026 at 11:03:57AM +0100, Andrea Righi wrote:
> inode_dax() is exported, but it's declared only in the private header of
> the dax drivers, so code outside of drivers/dax can't use it to find the
> dax_device of a device-dax file.

Yes, and that's very much intentional.  Entities other than the DAX core
and DAX drivers have absolutely no business looking into it.

And no, ebpf maps have absolutely no business knowing about DAX
whatsoever.
