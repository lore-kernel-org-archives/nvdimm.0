Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827183;
	b=2sCcKNCiGIUjIdz+ULfTdLHhsLIdRdkp+8IICGRBG4QHSqe5dg9hXrxEKM3TJ8Q1+XTP
	 KK70Xsa3jryhCSQFjPk3S+bP6J2GxVRCNTBKnxqWHj2Lw9W0j3T/JJM102Fbh+gF4s/nc
	 dQXs9TBru16Ty8quMfh7kaEAV35af3Wr5aXlxgd7OtY7SZPA36/P6TxMVNNlU1rO7NTsq
	 +5lUBq8bdTKT42cOrUsk4PEBvN8c0B1dA0X7y62TRm9ROeg4UfgeXEKIgtlAV+HCRUqtC
	 ElrqQiii8ktCamssM9jzc9wTPjvpkXa7AGLcmeE5RgmcNXLyY7fqED46Kc/QL/z+uzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827183;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ODR/poiSbLO5iV9xDQHSihI0I63Ke+dgItLoL/nQ4Fc=;
	b=ytrjNFzPThhFmviEezIJvXQe0JiUdVz7zVkLZHRgZXPXeaNdZn8d/dIUa9w6UMrypuxo
	 /lAn1zkpTMZ+CffuE4GI3muLvS02thTLxyvPKaDp2qoxOV3amETJJaJqK+finKKltW6AQ
	 FL4+OCdA6/G2eHoGWaY7vPuQfrL+mBWIu+w8R/dMqcSsoxpJw9bVWg9yIj+o4LQFJ2Je/
	 KA4gbMDQutrd6uOZhsSjC8KYBy0ISbuTwUjG7X4p6MxqEeChbrmHO9T/SuvE1Kjck/YLc
	 vGht/CHJKC5xlSv14Shb3D5PbYuKgLJKsDFMnxhro6ZtNuTwtgkJvFystdSq3dMh4IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092D9606A69D;
	Fri,  1 Jan 2027 18:13:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEFBC1F000D0;
	Fri,  1 Jan 2027 18:12:59 +0000 (UTC)
From: Coly Li <colyli@fygo.io>
To: linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	nvdimm@lists.linux.dev
Cc: Jens Axboe <axboe@kernel.dk>,
	NeilBrown <neil@brown.name>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Zheng Qixing <zhengqixing@huawei.com>,
	Vishal Verma <vishal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Hannes Reinecke <hare@kernel.org>
Subject: [PATCH v2 24/32] badblocks: return the actual number of bytes written by badblocks_show()
Date: Sat,  2 Jan 2027 02:11:33 +0800
Message-ID: <20270101181141.463524-25-colyli@fygo.io>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101181141.463524-1-colyli@fygo.io>
References: <20270101181141.463524-1-colyli@fygo.io>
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

When an output line does not fit in the remaining buffer space,
snprintf() truncates the output but returns the length of the
complete output line. Adding that length to len can make
badblocks_show() return PAGE_SIZE or more even though the write
stays within the buffer.

For example, with six bytes left in a 4 KiB page, a ten-byte output
line contributes only five bytes of text. badblocks_show() returns
4100 instead of 4095. Sysfs warns and clamps the count, while
configfs rejects a null_blk badblocks read with -EIO in this case.

Use scnprintf() to count the bytes actually written. Stop at
PAGE_SIZE - 1 when only space for the terminating NUL remains.
This preserves the existing truncation of the last output line.

Fixes: 16c791a5af3e ("md/bad-block-log: add sysfs interface for accessing bad-block-log.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 90eb7914e73d..4f7708c39e12 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1584,11 +1584,11 @@ ssize_t badblocks_show(struct badblocks *bb, char *page, int unack)
 	}
 
 	len = 0;
 	i = 0;
 
-	while (len < PAGE_SIZE && i < bb->count) {
+	while (len < (PAGE_SIZE - 1) && i < bb->count) {
 		sector_t bb_start = BB_OFFSET(p[i]);
 		sector_t bb_length = BB_LEN(p[i]);
 		sector_t start_sect, len_sect;
 		int ack = BB_ACK(p[i]);
 
@@ -1610,13 +1610,13 @@ ssize_t badblocks_show(struct badblocks *bb, char *page, int unack)
 			       __func__, (unsigned long long)bb_start,
 			       (unsigned long long)bb_length);
 			continue;
 		}
 
-		len += snprintf(page + len, PAGE_SIZE - len, "%llu %llu\n",
-				(unsigned long long)start_sect,
-				(unsigned long long)len_sect);
+		len += scnprintf(page + len, PAGE_SIZE - len, "%llu %llu\n",
+				 (unsigned long long)start_sect,
+				 (unsigned long long)len_sect);
 	}
 
 	if (read_seqretry(&bb->lock, seq))
 		goto retry;
 
-- 
2.47.3

