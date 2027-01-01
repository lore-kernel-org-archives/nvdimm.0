Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827173;
	b=204HzXTWzw629HMjPqlcu5/Qomc0PtceFa0Uk5Ytp0iKOCyDe+v39g92ckl3GqyNO5l9
	 zttndQwPsi6SeaRFuL4Lub2q3MTocc1NYyeoJgIfnIJNF3BYKhQjjUoSKhYyv5x8rQjYo
	 KxMYLm3zQAT13OZlqcG87fDZikTfr/45J5gpxVPV1u+eoOv0VcMraX7d1uwkLx6uUqsah
	 WcyEVzzXB6iZEkpIx+j5ctecylr+Rhavp5DBC1ARk6gkA7CxTkuplRgqUL9c/UwnGhHOe
	 Bvah2vRrts7QU5A2BZc6NMIEqNR1zqTcUd7wbHlXmvIRcgUhJ5rVIWMOkrF6bzObfDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827173;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=VtWCLpLS0c/Y26RJOJVtexgONrWDrEzkMUhXw5fhJ6A=;
	b=GACHIUgb1L9a8O3Mdaf7bTy4fX+Jl9f7Qd2efmxSR9K/NUpu1gUJ0Qakis1UXyFoIQYH
	 yLY2MQSziMwVhMGGfDWI5d0RxLh4Yx715lvS86DGD3tGCjkJ7luTIJnjlgF095lRkIllo
	 9hRrl4u4aL6Ov+gQk67XLFGQZowsdsXbdZAMK56FK7gZ9ARz8NPC+PIS092cFdXqeZbbY
	 6b8eX3SeaN1skh3vF2augo0AsPyOlrjp/y9AKgFvl9n5IfE5hdHA81xybMhrdO7uByjEE
	 iR+3JnVqpYTcJDlWjqPMfzRt4xNTYlyyRECyB3AQgaPdBk7BuR25h7PM93jfCNtkyAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D85606A690;
	Fri,  1 Jan 2027 18:12:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63AC31F000CA;
	Fri,  1 Jan 2027 18:12:50 +0000 (UTC)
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
Subject: [PATCH v2 21/32] badblocks: stop clearing unacked_exist in badblocks_show()
Date: Sat,  2 Jan 2027 02:11:30 +0800
Message-ID: <20270101181141.463524-22-colyli@fygo.io>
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

When reading the unacknowledged_bad_blocks sysfs attribute,
badblocks_show() clears bb->unacked_exist if no unacknowledged
record is found in the badblocks table.

However, a concurrent writer may insert an unacknowledged record
and set bb->unacked_exist after badblocks_show() finishes scanning
the table but before it clears the flag.

Although read_seqretry() detects the concurrent modification and
causes badblocks_show() to retry, it cannot undo the modification
to bb->unacked_exist. The sysfs output is corrected by the retry,
but bb->unacked_exist remains incorrectly cleared.

As a result, ack_all_badblocks() may skip acknowledging the newly
inserted record after the metadata update completes.

The set, clear and acknowledgment paths already maintain
bb->unacked_exist under the write seqlock. This patch removes the
unnecessary update from badblocks_show() and corrects the obsolete
comment in struct badblocks.

Fixes: de393cdea66c ("md: make it easier to wait for bad blocks to be acknowledged.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c         | 2 --
 include/linux/badblocks.h | 6 +++---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 8bc48e02a574..e64caeea6f61 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1613,12 +1613,10 @@ ssize_t badblocks_show(struct badblocks *bb, char *page, int unack)
 
 		len += snprintf(page + len, PAGE_SIZE - len, "%llu %llu\n",
 				(unsigned long long)start_sect,
 				(unsigned long long)len_sect);
 	}
-	if (unack && len == 0)
-		bb->unacked_exist = 0;
 
 	if (read_seqretry(&bb->lock, seq))
 		goto retry;
 
 	return len;
diff --git a/include/linux/badblocks.h b/include/linux/badblocks.h
index 5a143598d821..8ef2a808e451 100644
--- a/include/linux/badblocks.h
+++ b/include/linux/badblocks.h
@@ -37,13 +37,13 @@
 #define MAX_BADBLOCKS	(PAGE_SIZE/8)
 
 struct badblocks {
 	struct device *dev;	/* set by devm_init_badblocks */
 	int count;		/* count of bad blocks */
-	int unacked_exist;	/* there probably are unacknowledged
-				 * bad blocks.  This is only cleared
-				 * when a read discovers none
+	int unacked_exist;	/* There may be unacknowledged bad
+				 * blocks. Updated under the write
+				 * seqlock.
 				 */
 	int shift;		/* shift from sectors to block size
 				 * a -ve shift means badblocks are
 				 * disabled.*/
 	u64 *page;		/* badblock list */
-- 
2.47.3

