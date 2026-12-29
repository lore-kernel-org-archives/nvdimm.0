Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551272;
	b=lsHMoGAWky5YhqJcJlfLDi6G6NcKli9AmMwprAYHwaJkex9dXEwDVqn8erwKtWrUZcY1
	 NB37GAQUTFsEpE+DDiz1K/amwvW9Sl16ZhiLmbfu5Z64vRxCWGiWPAthnL00S9OK+sdaj
	 9bFdOZ5sNYpwsFLCIQfE51Oc6xWMGIGycAwd0HQqAnzUMwgabivrVHlO3d05IshcPEfSi
	 /R+HT7tEtQZdWe22RKETYIuqBWOVutdopcryzhBwsJkb5pKcRQ4VAiKlnez+AJRj8VLW8
	 IsZTqtBof/jfu1FltLRkvA+BjVNV36ly+P15ZbMv0M63UoMp8D78ecaMsl6POF5qzqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551272;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=+CROuz6gMb/+teo12omNnIqIIkZYjft476BerGD7DAA=;
	b=DgSit3HYn7wguStpQESfQY+USeYNgfFz3gLg/e6E0yKnZ18Z6tAzutVyDsBayFncT7Wl
	 TkKFSAsNe/MCLaZDOo4sJIQ6Yt2hl76VpYopwvIFkbxGV9BY8pPt3lUYd/zaU84Iv9Gy9
	 XBthQbH8gJOWMqOVx4s5hynRrSyOTPKD+hszME7ZcnMXUNLkV0LerT8FFeaN23hxNEK8k
	 +Z2MHh2f0VMQWQ7z+AkvENIeyGeMyTLdNPCubM+zunAifjG3w/G66aTHjryJiPapbsWGs
	 pTwcz6CEckcEtXu+8l1CzGHJ6RUPiAh/GM/uYjrcRqHd2viWujOmKo9T5EV2uf6qwtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FE5606A682;
	Tue, 29 Dec 2026 13:34:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E27681F000DC;
	Tue, 29 Dec 2026 13:34:28 +0000 (UTC)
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
Subject: [PATCH 10/25] badblocks: clean up try_adjacent_combine()
Date: Tue, 29 Dec 2026 21:33:28 +0800
Message-ID: <20261229133343.253158-11-colyli@fygo.io>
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

This patch cleans up both the comment and the code in
try_adjacent_combine():

1) Correct the function comment.

   The old comment describes an overlap check and refers to 'bad'
   and 'behind', but the helper takes 'bb' and 'prev'. The new
   comment explains the merge conditions and states that the helper
   returns true only if it merges the two records.

2) Simplify the size calculation in the memmove() call.

   Use bb->count - prev - 2 for the number of records to move after
   a merge and replace the hardcoded record size of 8 bytes with
   sizeof(*p).

Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index cedcd35ee2c5..f235e8801840 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -811,12 +811,14 @@ static void badblocks_update_acked(struct badblocks *bb)
 	if (!unacked)
 		bb->unacked_exist = 0;
 }
 
 /*
- * Return 'true' if the range indicated by 'bad' is exactly backward
- * overlapped with the bad range (from bad table) indexed by 'behind'.
+ * Merge the records at prev and prev + 1 if their ranges are
+ * adjacent, their acknowledgment states are the same and their
+ * combined length does not exceed BB_MAX_LEN. Return true if
+ * the records were merged.
  */
 static bool try_adjacent_combine(struct badblocks *bb, int prev)
 {
 	u64 *p = bb->page;
 
@@ -828,11 +830,11 @@ static bool try_adjacent_combine(struct badblocks *bb, int prev)
 				  BB_LEN(p[prev]) + BB_LEN(p[prev + 1]),
 				  BB_ACK(p[prev]));
 
 		if ((prev + 2) < bb->count)
 			memmove(p + prev + 1, p + prev + 2,
-				(bb->count -  (prev + 2)) * 8);
+				(bb->count - prev - 2) * sizeof(*p));
 		bb->count--;
 		return true;
 	}
 	return false;
 }
-- 
2.47.3

