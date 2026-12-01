Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144112;
	b=VA/HEjgWyKxjmmPFFhKauAlIgfeo2BUDZ/KUL5LfxXi0Q1KEDukUlVEU/f1COObIWzNl
	 ukFq3VV8Ejg7pF0ldg6rJCM1k/VwXbg6JPQqy+TSsTPNeoeirop1aXO5xh2yLkkl6FxLb
	 JY8Gnsvx9CvwB3WEy8aQ22dPWgWcahULiWIL5NwLYIRq/zYV76/xDnkfkcLEGbgGfO3vH
	 hqFraliw8nmqgfyBAhqXFBkbJsMR5KcdXzbvXJlmTm/KknMhavuvm26qL9wsabFkEiKq2
	 inXj1XiYCOh7vn7SjA28vcfcLQ/r9eFACTJ/ZMaZg6qbQGKBKrJ9UTzdd+K/qbfbDrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144112;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=5wMpv/GytcUW6BQASF8z64x+qhYIGoPdLeK5GH5smdk=;
	b=m696MhkzBXSu5+wuC7R95xqm2t3OZKaQgzZe72yEIryQxZXPBpV2JiUf8bYtsuz+0Drt
	 Z6vHZld/toCg3bwx0MXCNwMwkRrqyoskIvvKx0CkmcsVi36pwOlTvvctx97hM1M5olAhZ
	 wufZGOsZAqdgcZhh2I6TILgWCsMrlHnFO2A/xDW7OLo2F5RoLXjuNx2VZqEsAGToQ18yW
	 M/TranhkdYTW5ctCyN7veiGnrLNgWc6j6a0OwVSydLLxE5e9g0y/4xFbd65E+Y0zrTuAl
	 EtDhvPpphHj6wy2v/ay4OjuTgsy2SCygk7sHTYgUkYy5XSd2R3LJKrjThQ01bo6FKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JkQ2SZKX;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB256606A685
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 16:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB256606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JkQ2SZKX
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261201165510epoutp031cf37bc965c95253739fa50eb418c74a~tL41Dblag2506325063epoutp03M;
	Tue,  1 Dec 2026 16:55:10 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261201165510epoutp031cf37bc965c95253739fa50eb418c74a~tL41Dblag2506325063epoutp03M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144110;
	bh=5wMpv/GytcUW6BQASF8z64x+qhYIGoPdLeK5GH5smdk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JkQ2SZKXPhG2wA8aAzrwjjPuUN4beNChmVi5sqMv4X28HhqZqx25e60X33kE6e4Hm
	 fyRaWXNzohpMpj8SYV1CVJKhjqVqOatXKe6VA3vzbgdU42aITQR+RhV/tjgbxd658Q
	 YrWT27bvIK1k4P1mpQKqQZdNQbkPIOUWsbQ7g2dc=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261201165509epcas5p2581fa293f3e0fd0e14f032ca3e93bbcd~tL40pmAy22576325763epcas5p2B;
	Tue,  1 Dec 2026 16:55:09 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.92]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jf6Ss087Vz3hhT3; Tue,  1 Dec
	2026 16:55:09 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261201160324epcas5p4b0d74d1f10500817ffd865ccd5d8044d~tLLo_EWOj1015210152epcas5p4f;
	Tue,  1 Dec 2026 16:03:24 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160320epsmtip10fd39e657d01da9c201021f4dac4d42a~tLLkqwO2N0876108761epsmtip1P;
	Tue,  1 Dec 2026 16:03:20 +0000 (GMT)
From: Nitesh Shetty <nj.shetty@samsung.com>
To: Christian Brauner <brauner@kernel.org>, "Darrick J. Wong"
	<djwong@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Jens
	Axboe <axboe@kernel.dk>, Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alexander
	Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Dan Williams
	<djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, "Theodore Ts'o"
	<tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li
	<libaokun@linux.alibaba.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh
 Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>,
	Carlos Maiolino <cem@kernel.org>, Pavel Begunkov <asml.silence@gmail.com>
Cc: gost.dev@samsung.com, nitheshshetty@gmail.com, Mengmeng Zhao
	<zhaomengmeng@kylinos.cn>, Li Wang <liwang@kylinos.cn>, Anuj Gupta
	<anuj20.g@samsung.com>, Nitesh Shetty <nj.shetty@samsung.com>,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org, linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
	nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 11/13] dax: refuse dma-buf iterators in
 dax_iomap_rw()
Date: Tue,  1 Dec 2026 21:29:31 +0530
Message-Id: <20261201155938.3028275-12-nj.shetty@samsung.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201155938.3028275-1-nj.shetty@samsung.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261201160324epcas5p4b0d74d1f10500817ffd865ccd5d8044d
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160324epcas5p4b0d74d1f10500817ffd865ccd5d8044d
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
	<CGME20261201160324epcas5p4b0d74d1f10500817ffd865ccd5d8044d@epcas5p4.samsung.com>

From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>

DAX copies data through the CPU, so it can't use a dma-buf iterator.
XFS and ext4 give DAX inodes no tag, so this is a safety net for other
callers.

Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
Signed-off-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 fs/dax.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..feea8eae52c1 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1753,6 +1753,10 @@ dax_iomap_rw(struct kiocb *iocb, struct iov_iter *iter,
 	if (!iomi.len)
 		return 0;
 
+	/* a dma-buf iterator has no CPU-visible pages to copy through */
+	if (iov_iter_is_dmabuf_map(iter))
+		return -EOPNOTSUPP;
+
 	if (iov_iter_rw(iter) == WRITE) {
 		lockdep_assert_held_write(&iomi.inode->i_rwsem);
 		iomi.flags |= IOMAP_WRITE;
-- 
2.47.3

