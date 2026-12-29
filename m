Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551284;
	b=uni8jwKej7KftY34Qc7RQeLolt+AwYF8YFs0ksN1W4wKq5FbPYtPubwzVWnNzlOyK4gR
	 GYVpYawECUXFvdJlMTx7ne0SFqc3lwCf4++LxgyvEaUf+QJgbi0dqeK6NRfenEr7QT9UV
	 8v6vt63yNP4k6azZTCejPH7g60+t4yMEAQ799O2K0vfk+IggfIMrstjD/7KVlaJ+j5vCk
	 tV4fC3MENz4SAGCKyE8fjPSXbEaunvI8BLdxvH43C+wJit5MV6w4h91TGhndVX016b54w
	 DE1RLB3EkhiS7YsWt+wDDsNAIKv7ALrhB4WTzcxN+98Bpl2HEXSRQs0vfFo4OSJpWJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551284;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=p/Fs0zQdGUji8p5/3vtxLJBb2T5cZDfBDVxiCQ03r/0=;
	b=SwhFcINICFXuhCpDYIMxA4iQOgxfG/OVyuOqj9PJEDVnVhIaBUy76X8H8J5lthxD+jY1
	 0A/X8igyC0Tc1DBVbAmLiT3M6Iyd2unKocwR478fD5lxIK/Zi23oP/ITprC7HYE01bINB
	 /RjvHVCFtuO22jumJDRiq0UZz5l2Lm9Tc/Qg9b2hmfudtcmY+C6oLHyJDzjjOU4TJR8e7
	 IEo9JIiLYs3sj/rDojcvHcsByGezpoSRsSkzAVaqAfT5LXb0dEyB5lF+w+BGU8byGMNLy
	 6tFSD8Q86kH/XbEqndGVR9kTul5Atfz7v+JWMLZL6puMhzwKrpKJr+EGxJzn6pOpPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7D4606A684;
	Tue, 29 Dec 2026 13:34:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 567C31F008B4;
	Tue, 29 Dec 2026 13:34:39 +0000 (UTC)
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
Subject: [PATCH 13/25] badblocks: stop clearing unacked_exist in badblocks_show()
Date: Tue, 29 Dec 2026 21:33:31 +0800
Message-ID: <20261229133343.253158-14-colyli@fygo.io>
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
index b73676da0816..5be96ed58049 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1530,12 +1530,10 @@ ssize_t badblocks_show(struct badblocks *bb, char *page, int unack)
 
 		len += snprintf(page + len, PAGE_SIZE - len, "%llu %llu\n",
 				(unsigned long long)bb_start << bb->shift,
 				(unsigned long long)bb_length << bb->shift);
 	}
-	if (unack && len == 0)
-		bb->unacked_exist = 0;
 
 	if (read_seqretry(&bb->lock, seq))
 		goto retry;
 
 	return len;
diff --git a/include/linux/badblocks.h b/include/linux/badblocks.h
index 4f89bd5ebf2f..421fb7f9f87d 100644
--- a/include/linux/badblocks.h
+++ b/include/linux/badblocks.h
@@ -33,12 +33,12 @@
 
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

