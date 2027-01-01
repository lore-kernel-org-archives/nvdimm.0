Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827138;
	b=xwtn9XxOZq8N4fEF2qUIs0xAvdUM+X98s7qBHLt1A4CEo5x87g0Kupqc6Rbm5ROnjPvq
	 kRBrxKEqXz/PcCMSeK4mUuVKnJnOO5YtavYKve8DIDzQ5cTr2+JfNvxR5wu2usdkqd7ks
	 eLHim70X0jkORsjPl48D+K0LI1eIZ+LRJywv7oynnoiTEylfJrKwMfL30yyiYHcuIrNXx
	 VomHEe+8tQ2++kA3Ia37NPsgmQpactRX+bUGNB8WWaLuZGre8R/9nF5pHRxbzDQZmi+/d
	 1OP0PMfxB5u5LREb3oo6JKrRwasMKkOcztEprCRPW+9v7c0scngnK+avmHPDrvX6DKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827138;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=2kbJfsOw4iivaaaBVViXwxPBP1J5stW7fq8e7PQ/qOg=;
	b=AKBSo0l60QnqnV3hxKJXhNXDUgpXj5omOa1I6E5pNWRIglKiUHPTjS3usOd8tFVA6Vdx
	 DE27tcUU2Dp41j/MXgclswbyc/sx93ZYBtBHLrKYKPN8Apwuo0mYY56ezGUnA7MO38SCB
	 EpJqLHXbCBpBU36x5fPm29jkDOFwUvEiC8f3IZFGcXis/ii3OyHCBn5qJg5ILLhgxb/QA
	 y7nG5AqqvQpI+QTf6YQuEOgv+ovEGu+u5hR3of4m9rkMxGzcvZ4fiWxpX+zcm08uwZZ9W
	 NEeWl6BuLeXy2B1dDks6UoIn99BkjfCLzxbkphvaBgdqJNaLEe8YAHBplS5KOyLyNLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291B9606A684;
	Fri,  1 Jan 2027 18:12:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509B01F000C4;
	Fri,  1 Jan 2027 18:12:15 +0000 (UTC)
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
Subject: [PATCH v2 10/32] badblocks: reject block ranges exceeding the record offset limit
Date: Sat,  2 Jan 2027 02:11:19 +0800
Message-ID: <20270101181141.463524-11-colyli@fygo.io>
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

The starting block number occupies 54 bits in a badblocks record.
A sector range can fit in sector_t but still exceed this limit after
conversion to blocks. For example, BB_MAKE() encodes block number
2^54 as block 0 with the acknowledgment bit set.

Checking only the first block is not sufficient. A two-block range
starting at block 2^54 - 1 fits in a single record, but clearing the
first block would leave a record starting at block 2^54.

Even when the last block fits in 54 bits, rounding the range up to
a whole block can make its exclusive end overflow sector_t. For
example, with bb->shift set to 10, a one-sector request starting at
2^64 - 1024 marks the entire last block bad. Its exclusive end is
2^64, so badblocks_clear() rejects the range reported by
badblocks_show().

Before modifying the table, check that the last block fits in the
record offset and that the exclusive end of the rounded range fits
in sector_t.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c         | 15 +++++++++++++++
 include/linux/badblocks.h |  1 +
 2 files changed, 16 insertions(+)

diff --git a/block/badblocks.c b/block/badblocks.c
index bab35dcdb150..e7b4964fdf26 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -880,10 +880,25 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 	 * the requested range.
 	 */
 	bb_start = s >> bb->shift;
 	bb_length = ((end - 1) >> bb->shift) - bb_start + 1;
 
+	/*
+	 * Check the last block, not just the first. Clearing part of
+	 * the range can leave the last block as the start of a record,
+	 * and the starting block number must fit in 54 bits.
+	 *
+	 * Also check that the exclusive end of the rounded block
+	 * range fits in sector_t. Otherwise the recorded range
+	 * cannot be cleared by badblocks_clear().
+	 */
+	if (bb_start + bb_length - 1 > BB_MAX_OFFSET ||
+	    check_shl_overflow(bb_start + bb_length, bb->shift, &end)) {
+		write_sequnlock_irqrestore(&bb->lock, flags);
+		return false;
+	}
+
 	bad.ack = acknowledged;
 	p = bb->page;
 
 re_insert:
 	bad.start = bb_start;
diff --git a/include/linux/badblocks.h b/include/linux/badblocks.h
index 996493917f36..2410ef8fd487 100644
--- a/include/linux/badblocks.h
+++ b/include/linux/badblocks.h
@@ -10,10 +10,11 @@
 
 #define BB_LEN_MASK	(0x00000000000001FFULL)
 #define BB_OFFSET_MASK	(0x7FFFFFFFFFFFFE00ULL)
 #define BB_ACK_MASK	(0x8000000000000000ULL)
 #define BB_MAX_LEN	512
+#define BB_MAX_OFFSET	(BB_OFFSET_MASK >> 9)
 #define BB_OFFSET(x)	(((x) & BB_OFFSET_MASK) >> 9)
 #define BB_LEN(x)	(((x) & BB_LEN_MASK) + 1)
 #define BB_ACK(x)	(!!((x) & BB_ACK_MASK))
 #define BB_END(x)	(BB_OFFSET(x) + BB_LEN(x))
 #define BB_MAKE(a, l, ack) (((a)<<9) | ((l)-1) | ((u64)(!!(ack)) << 63))
-- 
2.47.3

