Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004799;
	b=zubD8iuIGWPtYH7uHrSLPfyF4JT/JVruDixf7PqaqExqhh7wwkL5bFcc7D3kJNEOcOm+
	 5B3OT69H5TZ6wRZ80gxJZITwi4gaQTGqwp7M0F6MuX/zvzD88qn4NdUZvQxfBW4/b8+c7
	 QVtB9402/tB4aN6tKOonrBRWDpcl/1o2y3WUsj/Y51+lHen3eyww5JeOrvyXrsBBeKwQ2
	 8jedWnMETJFJ3urvF/BKgda5TqodUPw6HH0SS5udo8C9YT/fgBu4FbSxpGHUhcorWNtRN
	 D86720b4CQQGuAnuldZE2pdVc8uBkiNKJRCxkwKHT75BuOBthbYAqsn4bxWrkemgevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004799;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=h617IuhcW4s/l2a2oTCyiqegMn2wcH7zStK/duppDEs=;
	b=AniAiew6QsKiCvMOeZJOVGlIfQKhjKbxJkj4BmH8cwMT+48Iz0yDaJU1h2r5tr0x2sa0
	 DPYJQdT5PZx2vOuA0HJVhk5Gqd3Sk6YetURgRRMiYNd/U/hYZiwSUerjZ0BDwZzRt/RYK
	 h6yaEwriF+f+vcKd9YXlGh3xQO9ns9DZIJoP/qmue/kr8EF73GodZWgmmFs5gOVkWaKju
	 KYLZutIaRdRI8pg/HiojSBrgaaHOSHth+FtdzwAe2AegmhHhp/fpdJBm6WUsszdfxkhUK
	 zknVFpxkZzuQ8Ycf3U1A2oupsFcjVm0yisukVYUtlun9gS/IfsldFl+wEN2ikMV/c9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=onH4RKWd;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06473606A325;
	Fri, 11 Dec 2026 15:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06473606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=onH4RKWd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=h617IuhcW4s/l2a2oTCyiqegMn2wcH7zStK/duppDEs=; b=onH4RKWdtq2e+oQ9vT7B7k4jvH
	e4Xs8w9rjNEQMOe9dChS0ZNcn83y/384EP1CqXazC24uN8NVPoEsXpd8FyhtIpjEjwG8egPXLf0Vf
	DRvvYYq2rKtvjv4tYzLG4PkPZ+ooq+fIai4W3A4/lQ2UvEHcarQScS9UHwqBEzNxQRzBXkRKyLGy7
	NgIfoX3wcDdh/bq59uE1tuMh1ivV9HOCbHkjC+akrfeRTr0OWvhWNY+uyzE8Gxu5RjDKZXyJAmMuJ
	KHYm5QcoML5A5kjDV1yHxv8dQtw8Wuu3F72XkyA6sNDayabnzjUpblkNuWs37i7ClkXIILxjesQye
	FR5WcRVQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc32I-00000001F98-1O2y;
	Fri, 11 Dec 2026 15:59:54 +0000
Date: Fri, 11 Dec 2026 07:59:54 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Andrea Righi <arighi@nvidia.com>
Cc: Christoph Hellwig <hch@infradead.org>,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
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
Message-ID: <axwd-tFsJmu0dMzn@infradead.org>
References: <20261205100518.687948-1-arighi@nvidia.com>
 <20261205100518.687948-2-arighi@nvidia.com>
 <axfGwRV48W3VwOer@infradead.org>
 <axg3r9ciU6GGj-F9@gpd4>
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
In-Reply-To: <axg3r9ciU6GGj-F9@gpd4>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 08, 2026 at 06:00:31PM +0100, Andrea Righi wrote:
> Fair enough. Basically what I need is a way for a BPF program in a guest
> to access memory shared with the host and device-dax just happens to be
> what the guest gets from virtio-pmem / NVDIMM today, but BPF doesn't
> really need to know what kind of memory it is.
> 
> So, how about dropping this patch and turning bpf_arena_import_dax()
> (patch 4/6) into a generic kfunc that maps into the arena the pages
> backing a user address of the calling task?

Conceptually that sounds much better.  But I there may be dragons
that I don't know about, so better loop in all the relevant mm
maintainers.

