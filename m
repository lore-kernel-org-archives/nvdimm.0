Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733524;
	b=3jwi5nACLSlZfhUNar2eKzU46aeuObyahXtrqngS3JDR9b836iUbYpZLR0Kw+xV3Qncb
	 nn9lTFX3gnys6VH1cnHSk6y0F2vCWdfqx7cXrp0LAPEPZ4s765i8lOhPB0CV39cLN7Udm
	 ibameWnEDsqdx3ORlJdH5iPjJ91PxmbWrVkFMmsr3iJtvWmcIHmXXcr5P3mzEZCnBvnAS
	 QQzWNv/PLkwADYmfrvm7cDX5ccpkOLwN0SV4ckSrgNSMKcdJ6v9sKkGW0lg8Rl1F3DJ/W
	 7F//GL7QoYdh3F1wEE0aEWDQfLJbqDqe3h5ehq4gugTLjBbkb1tomepyCCf7vlD/jQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733524;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 In-Reply-To:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-Sendblock-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=jsKwp/oTyDRN4++Z9p/9XZNthDUB7NOs9Oj1E3Wp6LE=;
	b=gMHR5i9iABHpUZirnfJgxEQ8oPOaV3CvA71LpVbJT8lpkaURT7Pic0a/DSW70cuzJgI4
	 LBrJWjNY0tjWBZeL++Ea4Xd8Evms8d6vnY4lNwbcME/yI0HcNjxjC486zWz5OAff2UW1F
	 HngcdevQD34EfmSPOsFaiTwueTTFHkx/l0Kb9nnbwfvtTFN/bgoZt+tGwd9rPWZD8oUws
	 bhCTiW8HT7j2dsFXSNKMKsdjp6oP3Lm4VV/+4rOkxhMmAESjfMKe7wXBgagg4Lr6QBK1I
	 fl+2Nz9YE6Mkl2VJG+F2IelFxYbI6dTPyShLRFP/ijRD9ZrT/iPNj2NKL9XbmO9/jWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=mD18RW0N;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9995C606A68A
	for <nvdimm@lists.linux.dev>; Tue,  8 Dec 2026 12:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9995C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=mD18RW0N
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261208123840epoutp02f5b82c61a5c820b2a9ac52af4a018a8e~vR54DQqyL1026610266epoutp02V
	for <nvdimm@lists.linux.dev>; Tue,  8 Dec 2026 12:38:40 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261208123840epoutp02f5b82c61a5c820b2a9ac52af4a018a8e~vR54DQqyL1026610266epoutp02V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796733520;
	bh=jsKwp/oTyDRN4++Z9p/9XZNthDUB7NOs9Oj1E3Wp6LE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=mD18RW0NDknFjDytzQ2zBu3Ln9sXvixLgHQQ3jgFj0g7rIEPtBbJ8WWol9Xo2Ts+X
	 Ab2uPEEZ3KEuGOxUaA4KJkvjm1aFA1/UUDTNA9kpWgGRlcmh1vUfsc5+05lDztZ7wT
	 7oufmyiEfWAcjbuKuo1hte7z5Jsl2AMOCPDnflN4=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261208123839epcas5p43ae895815cc76923564257e642b0f824~vR53THdV_3017730177epcas5p4J;
	Tue,  8 Dec 2026 12:38:39 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.94]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jkJRf5Kf3z3hhT4; Tue,  8 Dec
	2026 12:38:38 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec~vQ9ZKUuha0531905319epcas5p2J;
	Tue,  8 Dec 2026 11:29:23 +0000 (GMT)
Received: from green245.gost (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261208112922epsmtip1bfbc09fc6f8ab901e7f885d8192e9f3e~vQ9XyVrI62890028900epsmtip1h;
	Tue,  8 Dec 2026 11:29:22 +0000 (GMT)
Date: Tue, 8 Dec 2026 16:58:28 +0530
From: Nitesh Shetty <nj.shetty@samsung.com>
To: Mengmeng Zhao <mengmeng.zhao@linux.dev>
Cc: sashiko-bot@kernel.org, dri-devel@lists.freedesktop.org,
	linux-ext4@vger.kernel.org, media-ci@linuxtv.org, nvdimm@lists.linux.dev,
	sashiko-reviews@lists.linux.dev, tytso@mit.edu
Subject: Re: [RFC PATCH v4 09/13] iomap: don't fallback to buffered io for
 dma-buf iterator
Message-ID: <20261208112828.b4ntg6aih75avks6@green245.gost>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261207093012.186688-1-mengmeng.zhao@linux.dev>
X-CMS-MailID: 20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec
X-Msg-Generator: CA
Content-Type: multipart/mixed;
	boundary="----XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec
References: <sashiko-outbox-243800@kernel.org>
	<20261207093012.186688-1-mengmeng.zhao@linux.dev>
	<CGME20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec@epcas5p2.samsung.com>

------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_
Content-Type: text/plain; charset="utf-8"; format="flowed"
Content-Disposition: inline

On 07/12/26 05:30PM, Mengmeng Zhao wrote:
>From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
>
>-ENOTBLK tells the file system to retry the write as buffered I/O.
>A dma-buf iterator has no pages, so it can't fallback. Return the
>real error instead.
>
>-ENOTBLK from the file system's iomap_iter_next_fn callback becomes
>-EOPNOTSUPP if nothing was transferred, while a partial transfer still
>returns its progress.
>
>Only files with a dma-buf I/O tag reach these branches.
>XFS and ext4 add the tag in the last two patches.
>
>V2: remove mapping -EBUSY to -EAGAIN under dma-buf, which will trigger
>ASSERT failure and an infinite loop in xfs_file_dio_write_unaligned.
>(sashiko review)
>
>Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
>Reviewed-by: Li Wang <liwang@kylinos.cn>

Thanks, I will carry this in v4 of the series.
I will drop the Reviewed-by from Li, as I dont see review on the list.
Li Wang, feel free to send your Reviewed-by on the list. I will add it
the next version.
I also shortened the comments and documentation text a bit.

--
Nitesh

------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_
Content-Type: text/plain; charset="utf-8"


------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_--
