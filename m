Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827125;
	b=qq1zLcquPOx0eXJqAbvIwr6Aa+0Rqvr6JTKcLE5nsa9NgrDhLaV7Cp43cGUFfHXnsCCu
	 YXcFQeSYVeuyy4/ZV0YLVhim7D8mogKZktoQsuNO9ANrp4NIZL0CvVnnyJx9YjmbILwYv
	 gZ/B7ifqKcXRieIQ5u56hQqfKo08TICtuBLmZL46Wj5m7MzfLUE/XwMUdWSmTDBzKlBL0
	 cdHvQVB/Vl/FnKH7suMiwFUTIqO5t5jrpGTz4Fg8NvjTCkR+NcUm3cIlz4lQt6hwFg5xz
	 vDhlMz0awnskWlwxMQsXhoh2eVIE6O/iM34htE40lwXU98+mF1hy99yhRMuT/yiSj/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827125;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=RtmT1w18DyTKrmVyrFUQHe7LgAzK9Xpmp1kEjy8jxvs=;
	b=2QLw36l+r2jDparMtgoeVStR7635ruAV9/AlK/SrmO2fYF3AcZ8MpB6ZjiaQ0viBrlGi
	 eXUJi8Ivn8PnTIBr3ZoNwmu6bAWu4K2FIBUYqHKtub66r2h3QAt820m5LpS91W0JIjZPy
	 Jf9OvznjFji/EcjPUF21/3PRDsqsfO9QsXTjmBEzHgDdXNAtOiqLK5F4oYbz3FGjoSUAP
	 SST7iOzOXDQPDS2bt8/lvsKCbRsZAbgz8uqF1eUJR2VtW5L1kTh0Mt9guA7ux7khxDgHa
	 lPfMitiLsio8MGEbDkOmZA7VhZ2yu3AcgUXo3rBW9cbpFFtq6MUyuMPEo7SiRFoyjww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69A3606A684;
	Fri,  1 Jan 2027 18:12:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E61C1F000C4;
	Fri,  1 Jan 2027 18:12:02 +0000 (UTC)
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
Subject: [PATCH v2 06/32] badblocks: fix sector length overflow in badblocks_show()
Date: Sat,  2 Jan 2027 02:11:15 +0800
Message-ID: <20270101181141.463524-7-colyli@fygo.io>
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
%llu to match the start sector. This also helps avoid static
analysis warnings about shifting a 32-bit value by 32 bits or more.

Check bb->shift inside the seqlock read section so that the check
and the conversion use the same snapshot of the badblocks table.
If badblocks are disabled, return 0 only after verifying that the
sequence has not changed.

Use check_shl_overflow() for both conversions. If either overflows,
log the corrupt record's block offset and length and skip the record.

Fixes: 16c791a5af3e ("md/bad-block-log: add sysfs interface for accessing bad-block-log.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 0c6cd92179d2..8203303d3132 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1481,32 +1481,50 @@ ssize_t badblocks_show(struct badblocks *bb, char *page, int unack)
 	size_t len;
 	int i;
 	u64 *p = bb->page;
 	unsigned seq;
 
-	if (bb->shift < 0)
-		return 0;
-
 retry:
 	seq = read_seqbegin(&bb->lock);
+	if (bb->shift < 0) {
+		if (read_seqretry(&bb->lock, seq))
+			goto retry;
+		return 0;
+	}
 
 	len = 0;
 	i = 0;
 
 	while (len < PAGE_SIZE && i < bb->count) {
-		sector_t s = BB_OFFSET(p[i]);
-		unsigned int length = BB_LEN(p[i]);
+		sector_t bb_start = BB_OFFSET(p[i]);
+		sector_t bb_length = BB_LEN(p[i]);
+		sector_t start_sect, len_sect;
 		int ack = BB_ACK(p[i]);
 
 		i++;
 
 		if (unack && ack)
 			continue;
 
-		len += snprintf(page+len, PAGE_SIZE-len, "%llu %u\n",
-				(unsigned long long)s << bb->shift,
-				length << bb->shift);
+		/*
+		 * Skip records whose sector offset or length would wrap
+		 * when converting from blocks.
+		 */
+		if (check_shl_overflow(bb_start, bb->shift, &start_sect) ||
+		    check_shl_overflow(bb_length, bb->shift, &len_sect)) {
+			if (read_seqretry(&bb->lock, seq))
+				goto retry;
+
+			pr_err("%s: corrupt record: bb_start=%llu, bb_length=%llu\n",
+			       __func__, (unsigned long long)bb_start,
+			       (unsigned long long)bb_length);
+			continue;
+		}
+
+		len += snprintf(page + len, PAGE_SIZE - len, "%llu %llu\n",
+				(unsigned long long)start_sect,
+				(unsigned long long)len_sect);
 	}
 	if (unack && len == 0)
 		bb->unacked_exist = 0;
 
 	if (read_seqretry(&bb->lock, seq))
-- 
2.47.3

