Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827166;
	b=lO7hK0lyQbvICPG1ZekjEPHkxstrxvRt3wOEk0hhFVgMf0iB3WwsuJ8hB+h6FjuEmgb+
	 Dg90Fg69r5X3dXPpFhKuHSPnMGz+gPaY6GlsmTaysyb97H7jJv7O8DlJjBkI6DyyuVr8d
	 iCJV8hVai+/tszJoKkJiMju02kL1aklnVgzogoRycBaanvOiOdfq/9tHqLH0bTQpXbaXM
	 eCqi+FLrS6++j5GsElfjXgqSYKUveV3VhSBUlJbNcPuyVm2xKA+X1Pi7mMn4KpwbncBKk
	 Xcr8yxiKVbypBSumWpZBWLg/ApVjk3gtgeZ8f0E4IRm/2+o44Aa028vdoCu5RALe8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827166;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Z8Nlot+UA9H06x0WCwwq+fKaryHQUneFCqB+nMJVe1o=;
	b=ITerN3/xmMgYRnIil2vIJgZXpilYGR3HB14XYgzkqksh2AyWZjpS1swr7k+9bdjMQpIG
	 BwWfYmvp0vo8ZWiu4ZeNV+Wih8TuPq5S6gTJipEMvYt5UIHBrgpdOUyRCzW40M1wsloLM
	 g1CTWOVXB9YGQq1XZwPPe85+1sThcYPS5wXOOU6ec2ZadrYofy1ZUjzXe2xQneueCQM9V
	 DVuiGrzGJOQ/DO0D2HzoFabiRarJ6xbVyAH7OFaDKo6ZCMTRG8yBFDxKd65qN9HnlyGy7
	 YdXLg++k/XSS4ewcUZHfmYvi6DcLUPyGiSFRjitOquP4iZwE2nDzBlyZKChbXyy+Pvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D601C606A683;
	Fri,  1 Jan 2027 18:12:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 094E11F000C4;
	Fri,  1 Jan 2027 18:12:43 +0000 (UTC)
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
Subject: [PATCH v2 19/32] badblocks: compact the table in one pass in ack_all_badblocks()
Date: Sat,  2 Jan 2027 02:11:28 +0800
Message-ID: <20270101181141.463524-20-colyli@fygo.io>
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

ack_all_badblocks() scans the badblocks table twice. The first pass
acknowledges all unacknowledged records. The second pass repeatedly
calls try_adjacent_combine() to merge records covering adjacent ranges.

Each merge may use memmove() to shift the remaining records down by
one position. This takes O(n^2) time in the worst case. Since all
badblocks records will be acknowledged, their original ACK states do
not matter when deciding whether to merge them.

This patch acknowledges all records and merges adjacent ranges in
a single pass. It accumulates adjacent ranges as long as their
combined length does not exceed BB_MAX_LEN and writes each
resulting range back to the badblocks table as a single record
with its ACK bit set.

The destination never overtakes the source, so no unread record is
overwritten. This allows ack_all_badblocks() to compact the table
in place in O(n) time.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 59 ++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 48 insertions(+), 11 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index d06481e9da57..48e8ad297cbc 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1481,37 +1481,74 @@ EXPORT_SYMBOL_GPL(badblocks_clear);
 
 /**
  * ack_all_badblocks() - Acknowledge all bad blocks in a list.
  * @bb:		the badblocks structure that holds all badblock information
  *
- * This only succeeds if ->changed is clear.  It is used by
- * in-kernel metadata updates
+ * This only succeeds if ->changed is clear. Callers that maintain
+ * persistent metadata can use this function after committing the
+ * badblocks table to persistent storage.
  */
 void ack_all_badblocks(struct badblocks *bb)
 {
 	if (bb->page == NULL || bb->changed)
 		/* no point even trying */
 		return;
 	write_seqlock_irq(&bb->lock);
 
 	if (bb->changed == 0 && bb->unacked_exist) {
 		u64 *p = bb->page;
-		int i;
+		u64 start = 0;
+		int src, dst = 0;
+		int len = 0;
 
-		for (i = 0; i < bb->count ; i++) {
-			if (!BB_ACK(p[i])) {
-				sector_t start = BB_OFFSET(p[i]);
-				int len = BB_LEN(p[i]);
+		/*
+		 * Since all records will be acknowledged, records covering
+		 * adjacent ranges can be merged regardless of their original
+		 * ACK states. During compaction, the ACK flag of each resulting
+		 * record is set by BB_MAKE(start, len, 1).
+		 *
+		 * Compact the badblocks table in place. Since dst never
+		 * overtakes src, writing a merged record back to the table
+		 * cannot overwrite any unread record.
+		 */
+		for (src = 0; src < bb->count; src++) {
+			u64 next = BB_OFFSET(p[src]);
+			int next_len = BB_LEN(p[src]);
 
-				p[i] = BB_MAKE(start, len, 1);
+			/*
+			 * Merge adjacent records if their combined length
+			 * does not exceed BB_MAX_LEN.
+			 */
+			if (len && start + len == next &&
+			    len + next_len <= BB_MAX_LEN) {
+				len += next_len;
+				continue;
 			}
+
+			if (len)
+				p[dst++] = BB_MAKE(start, len, 1);
+			start = next;
+			len = next_len;
 		}
 
-		for (i = 0; i < bb->count ; i++)
-			while (try_adjacent_combine(bb, i))
-				;
+		/*
+		 * If the badblocks table is not empty, 'start' and 'len'
+		 * still describe the last accumulated range when the loop
+		 * ends. This range may cover one or more original records.
+		 *
+		 * Write the last range back to the badblocks table as a
+		 * single record with its ACK flag set.
+		 */
+		if (len)
+			p[dst++] = BB_MAKE(start, len, 1);
 
+		/*
+		 * Records at and beyond dst are ignored once
+		 * bb->count is updated, so there is no need to
+		 * clear them.
+		 */
+		bb->count = dst;
 		bb->unacked_exist = 0;
 	}
 	write_sequnlock_irq(&bb->lock);
 }
 EXPORT_SYMBOL_GPL(ack_all_badblocks);
-- 
2.47.3

