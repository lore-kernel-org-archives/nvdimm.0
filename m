Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412554;
	b=xE/ZZrkugJwhAoq0mg69OTx423dvglrKTVGWEGGNZHDWtOxe/qvCXmcgS6rtI/ej4El6
	 LmKIXNBPwZDZey6Yx1v8av8iuaIvCDrEvMsk0xNmPiZ8yjN4twlzjOynBwDptALuxfW1m
	 nMSzYVy0PuRF8LOfENmXOW69KEDp7D2feE8oLHcOPfppGhpwmfueoIXPMbMuhrzWPVfMR
	 5IkgEUzJHgSYk7a0w4E2OJGYA4Hm4YxHDk5pKf648mE7MqAz0FvZuRDn3eCWuDs8bckqL
	 7ran56RUAP4dXJo/lRmHpiTkUuHLnxpd1xukBa9eCp7HkD9YRsIZw4fO2WafTMdrEIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412554;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 In-Reply-To:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-Sendblock-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=Sk7aQjKyfvyQmvPRog+4QrVTLizJF9oIkBl7iCuXR/s=;
	b=IoM6dUFNok91KGORs6Cg3YbJVW8M9f+dDF/00GBdD0zerrQ3lu4J4CwOjXSmphKX6Eqe
	 wKJB7zrYarZ+aQyU4Pkrg2mGNPKFSASzTIXfGA2+p80mZVmLK8NYVlYXkKaGygtXNrNSX
	 TeoqMsSipWwBZha2ursoHCn4g4k/Aj/0W96O43eQA8uwS9fZZGBfy2Yn/EGBq/dJAGOCZ
	 nzJY/x1eUDr1MayxfMnbvkC/aSN1MxbZBe9KERTyT1SrvnUhwkevKBo4xGp0E14LeHXrl
	 3IBGjLesVJNc3ZHV0b8XKqVO7ahek+tymsEVIh6CqFED879ZcOrtDHB1jaSLaPdsAbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=oJsrs75N;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE1F606A321
	for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 09:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=oJsrs75N
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261216091545epoutp023a4af5b7b8481f9a60ed880105e06c2a~xsS-4xk422101821018epoutp02N;
	Wed, 16 Dec 2026 09:15:45 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261216091545epoutp023a4af5b7b8481f9a60ed880105e06c2a~xsS-4xk422101821018epoutp02N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797412545;
	bh=Sk7aQjKyfvyQmvPRog+4QrVTLizJF9oIkBl7iCuXR/s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=oJsrs75NKXTqu9oL3FHlXT5GDiyfpxDUaSewRj42LMxkbl8LmiPYtJb1p2s3TlQ7k
	 d7Y9H0S/lU06M4Xm31oPomJ9++2vI/oIBMyi4ic0DLeKeexzK8qnKwibACyglghzDK
	 ca/RhD+dEQOjI1WQ0K4/EkRv97YDBRkSHCs4TOZg=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261216091545epcas5p2afa8a895e7ce8df9040b6a8cfa706419~xsS-pKGy72218522185epcas5p2J;
	Wed, 16 Dec 2026 09:15:45 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.93]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jq7Yr6PkQz6B9m5; Wed, 16 Dec
	2026 09:15:44 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261216091531epcas5p4be3f73d541b89ca50d1436f8c1648d62~xsSygSHxJ2761527615epcas5p4N;
	Wed, 16 Dec 2026 09:15:31 +0000 (GMT)
Received: from green245.gost (unknown [107.99.41.245]) by
	epsmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261216091527epsmtip2fe54d2fcafffc3794173f2cb927027b1~xsSuaCpok1365213652epsmtip2R;
	Wed, 16 Dec 2026 09:15:26 +0000 (GMT)
Date: Wed, 16 Dec 2026 14:44:30 +0530
From: Nitesh Shetty <nj.shetty@samsung.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Jens Axboe <axboe@kernel.dk>, Sumit
	Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?=
	<christian.koenig@amd.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan
	Kara <jack@suse.cz>, Dan Williams <djbw@kernel.org>, Matthew Wilcox
	<willy@infradead.org>, Theodore Ts'o <tytso@mit.edu>, Andreas Dilger
	<adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Ojaswin
	Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)"
	<ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino
	<cem@kernel.org>, Pavel Begunkov <asml.silence@gmail.com>,
	gost.dev@samsung.com, nitheshshetty@gmail.com, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-block@vger.kernel.org,
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linaro-mm-sig@lists.linaro.org, nvdimm@lists.linux.dev,
	linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [RFC PATCH v3 00/13] fs: dma-buf direct I/O for XFS and ext4
Message-ID: <20261216091430.g7kwues6ygcxfkka@green245.gost>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261214-nannte-abhielt-tierreich-cb6f632111a3@brauner>
X-CMS-MailID: 20261216091531epcas5p4be3f73d541b89ca50d1436f8c1648d62
X-Msg-Generator: CA
Content-Type: multipart/mixed;
	boundary="----LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_5e3ec_"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1
References: <CGME20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1@epcas5p2.samsung.com>
	<20261201155938.3028275-1-nj.shetty@samsung.com>
	<20261214-nannte-abhielt-tierreich-cb6f632111a3@brauner>

------LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_5e3ec_
Content-Type: text/plain; charset="utf-8"; format="flowed"
Content-Disposition: inline

On 14/12/26 01:21PM, Christian Brauner wrote:
>On Tue, Dec 01, 2026 at 09:29:20PM +0530, Nitesh Shetty wrote:
>> A new dma_buf_io_tag() file operation returns a tag for the device a
>> file does I/O to, or 0 if it can't do dma-buf I/O.
>> One registration serves all files with the same tag.
>
>No, please stop piling on ever more file operations just for dmabuf. I
>granted one which seemingly also got merged last cycle without an
>explicit ack from any VFS people. This is annoying enough already and
>next time I'll revert this.
>
>Now you keep piling on. First taking a rare FMODE_* bit and that got
>dropped thankfully. Now a second file operation. What's up for next
>cycle? Three more file operations and a couple more FMODE_* bits?
>
>You already have ->init_dma_buf_io_ctx(). The tag only exists to answer
>whether the file's data is still on the device the buffer was registered
>for.
>
>But that can be answered where the bio is built? iomap knows the device
>for each extent and the block layer can simply refuse a dma-buf bio for
>a disk the buffer wasn't registered on.
>
>That was even part of the first XFS RFC. Then a registration can be
>used with any file whose I/O ends up on that disk and you don't need a
>tag at all. Why is that not a design that's acceptable?
>
Thanks for the feedback and sorry for the churn. We will move away from
the extra file operation and do the device check in the block layer
instead.

--
Nitesh

------LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_5e3ec_
Content-Type: text/plain; charset="utf-8"


------LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_5e3ec_--
