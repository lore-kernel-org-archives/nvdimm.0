Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551252;
	b=rO8rm2mpfM/7doLBHMWproAblasZV6IMtG0mVxdoyZCrp7GM4Y0wzB4CMpcjYZQtPQtu
	 oiOKU+/+WMw9oC8ekvNXcqN9buARPFBx1D2Ys6/MddAqXF/Fl6MykCWTu9T8vlDBMSSgO
	 VUUfIKmo2FsDYW13CGJresHq7Q1lxFtrhVE5OL3Wnt5TPc/CXa2OBR0T8YVqnd1LjO9Zf
	 HMNtHLLgHCH6Uyc63J4GTnLlNzrp1wwjAHX3XyiH6CBdZLGGwNS2sRr5TRsp+fNRjYcpO
	 kK0GWMcl0jwzdWWFw/eQPREXlVjjm8ODck931F4rPP+XvRs+vp8tgW+EIfdZGvrwe2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551252;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=O7qPDiZFh+FrcPeH5pYT1Y/IioZ4gSKc6AMcHn4kByE=;
	b=zddRuv77KZAVB7euGsekFnrbkqpme8L2E1RvNvjxvEwKVO9L+ppC5lUkXvv+eyPjL9Z1
	 Rbv62zQ95Hv5lLgi5Clw8lRSipwdTgijrwDX3Ze8sCVgampGjJfK2zcjkdpgwhZEe+v8f
	 ekElnpl0IHwkDGNPlX2zjbj/7Zk64KyB5T3wLcbl12YpN175IWkoXDtH365k8FaQTTYnX
	 Pb69KF3rnmdFzXcZXLtZDgLetG3XCHplCfJtz/7Qlh1KWmxjWH6qZ6VL7Fio5YfdXF6wR
	 yhJFMEthUvKIk7zPPT1T9Ylzc9T007xodYBQ0td8hgb/K6KRk+Fa33St6aDjeOfjjbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AD2606A335;
	Tue, 29 Dec 2026 13:34:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A86F51F000DA;
	Tue, 29 Dec 2026 13:34:08 +0000 (UTC)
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
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 05/25] badblocks: fix sector length overflow in badblocks_show()
Date: Tue, 29 Dec 2026 21:33:23 +0800
Message-ID: <20261229133343.253158-6-colyli@fygo.io>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229133343.253158-1-colyli@fygo.io>
References: <20261229133343.253158-1-colyli@fygo.io>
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

Each record in the badblocks table covers at most 512 blocks, but the
number of sectors it covers depends on the block size. When bb->shift
is positive, each block spans 1 << bb->shift sectors.

badblocks_show() converts the block offset and length to sectors for
sysfs. It shifts the offset as a 64-bit value but shifts the length
as an unsigned int. For example, with bb->shift set to 23, a range
of 512 blocks spans 4294967296 sectors. The 32-bit calculation wraps
to zero, so sysfs reports a zero-length range. A shift count of 32
or more is undefined for an unsigned int.

Such an overflow is rare in practice. Even for a 512-block record,
the badblocks table would need a block size of at least 4 GiB for
the sector count to exceed 32 bits.

This patch uses sector_t for both the block offset and length,
performs both shifts in 64 bits and prints the sector count with
%llu to match the start sector. This also helps avoid static analysis
warnings about shifting a 32-bit value by 32 bits or more.

Fixes: 16c791a5af3e ("md/bad-block-log: add sysfs interface for accessing bad-block-log.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 5fada2621715..142c56bd4169 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1459,22 +1459,22 @@ ssize_t badblocks_show(struct badblocks *bb, char *page, int unack)
 
 	len = 0;
 	i = 0;
 
 	while (len < PAGE_SIZE && i < bb->count) {
-		sector_t s = BB_OFFSET(p[i]);
-		unsigned int length = BB_LEN(p[i]);
+		sector_t bb_start = BB_OFFSET(p[i]);
+		sector_t bb_length = BB_LEN(p[i]);
 		int ack = BB_ACK(p[i]);
 
 		i++;
 
 		if (unack && ack)
 			continue;
 
-		len += snprintf(page+len, PAGE_SIZE-len, "%llu %u\n",
-				(unsigned long long)s << bb->shift,
-				length << bb->shift);
+		len += snprintf(page + len, PAGE_SIZE - len, "%llu %llu\n",
+				(unsigned long long)bb_start << bb->shift,
+				(unsigned long long)bb_length << bb->shift);
 	}
 	if (unack && len == 0)
 		bb->unacked_exist = 0;
 
 	if (read_seqretry(&bb->lock, seq))
-- 
2.47.3

