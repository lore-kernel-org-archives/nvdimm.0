Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551279;
	b=mh3az4DMI8GLRnOI7Jcs198uUvwBiVVL8KpXsTwJ8ABvuj8mbSCwD1pzhD6Sanz2Q+V6
	 KbxYCJFGx+HLNNgOgU9K5Pw0FLTnzfUKvzkKnbIOTlzNNzlGom8KKrox80pS3KZp2ZDC8
	 rvZNEcoAKRqL9hs8L8Z+kv/7PNvYT1foyp0E76Y+pJHdL3Gpo+7UWdAknOa8kNIYQvx9l
	 ZW+abfWNEIqOCiJW+I0wLTZ9vnrBlyicqLQkO2VVHIkicofk2DI6p11ZXOdmhFRuiHnHt
	 cBzmO6HPWT2eoDD1fAKHhHhS7qWaSvEuJn5BOioeWl9Lvb/2f8mpsF1XtuWATTXVNxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551279;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=KhyHLCDuA/uXNIoijTZPJ2wy364YoZHrQCNeibFH6Ds=;
	b=TRWEMQLlzwJeg0DZS3K7XT4U2WsgKSoXf/vfMiPbBCYTxvzKGiufLoMPzL04qPHu6wNM
	 TF5c9xjryMuhFGlWSITXbJpuMiTzIzhclHsYEXVV+17dZpNx6PEPiKNFvjQYsKbKyV1wB
	 8jyqCd+cOzpXiK6pjuRBuHOnTAz8aR8YKPusxFuoGqn88tsTlTIVcfEVLrw7yf5JQD2tz
	 cjA3K/1OLeMxUvDrZ5EJ/CylYxw+emI3dXDhDMxf1sAwLlY8MtNdrtTi+dY+04dO1zpPb
	 /SZnidv1HHY6mjRdjCiYz640U4iPi++wbj+TjwOYOPldSFE5vXB9Yk3N9AvWkP6Hc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9262D606A68D;
	Tue, 29 Dec 2026 13:34:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D821F000DB;
	Tue, 29 Dec 2026 13:34:35 +0000 (UTC)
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
Subject: [PATCH 12/25] badblocks: rename badblocks_update_acked() to badblocks_update_unacked()
Date: Tue, 29 Dec 2026 21:33:30 +0800
Message-ID: <20261229133343.253158-13-colyli@fygo.io>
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

The helper badblocks_update_acked() clears bb->unacked_exist when no
unacknowledged records remain. Its name is misleading from its behavior.

Rename it badblocks_update_unacked() to reflect the flag it updates, and
also document that callers must hold bb->lock for writing.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 3a7d78b32141..b73676da0816 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -790,11 +790,17 @@ static int insert_at(struct badblocks *bb, int at, struct badblocks_context *bad
 	p[at] = BB_MAKE(bad->start, len, bad->ack);
 
 	return len;
 }
 
-static void badblocks_update_acked(struct badblocks *bb)
+/*
+ * If bb->unacked_exist is set, scan the badblocks table. If no
+ * unacknowledged bad block record remains anymore, clear
+ * bb->unacked_exist. bb->lock write seqlock must be held when
+ * call this function.
+ */
+static void badblocks_update_unacked(struct badblocks *bb)
 {
 	bool unacked = false;
 	u64 *p = bb->page;
 	int i;
 
@@ -978,11 +984,11 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 		set_changed(bb);
 
 		if (!acknowledged)
 			bb->unacked_exist = 1;
 		else
-			badblocks_update_acked(bb);
+			badblocks_update_unacked(bb);
 	}
 
 	write_sequnlock_irqrestore(&bb->lock, flags);
 
 	return bb_length == 0;
@@ -1204,11 +1210,11 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 
 	if (bb_length > 0)
 		goto re_clear;
 
 	if (cleared) {
-		badblocks_update_acked(bb);
+		badblocks_update_unacked(bb);
 		set_changed(bb);
 	}
 
 	write_sequnlock_irq(&bb->lock);
 
-- 
2.47.3

