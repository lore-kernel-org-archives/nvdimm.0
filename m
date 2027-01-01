Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827163;
	b=WlV7oPKSQsebrpK/cXPWJ5e2NUPzhbJIp1zInNihtl9w9FuqaNcKqMq420bWce8s8s+a
	 CkfOTKS1zJL0ZxuR0Aih4S1r74n7DW2KTJ7wsdKDACCFlJwCjrD2lYXgJhk9BUIHkOdbV
	 zF6h5CgIG+ha8roIQPCdPXugID//hm4wCR+FUYS0kMaAsosaHtYfPaZCYA64T69275wk5
	 DzaLhQlRLHxq3sonSTVDwUgyWdep1ajqMeigvl3JiHIL/TwgDLR8Dtz4oBXboJIRd0rNg
	 jtqpnG8784qH2sRTJVehKmLQyHcp3dDlzon1HR3AJIAfsKZoS12VqVrK+nzyP99sU0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827163;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=vUBqaAR4RxYBJ9F+FCSpqBjOU1debYBiV5H6l+/hV54=;
	b=HnIYrHYaZ+JB7JqB2cDAngD7hX/KW7EO28eChD0ct2AXIpboH33jz4DxhVkgZnQUmxOJ
	 zikPK0SrUbI4ghoihC/LOTzUAg4PzL+VYzg3KmiXHB+/N1vfM+tyAcei5owsRSPf+LrlM
	 zBkF5VEnx/GIyjjN62PaYVzeAlDkAeWxDGWGlVk4mg8Xcr4z91mQXvUrpvYi6sVmrwmYK
	 8pLKaNgIaCb07cgw1YwOGI0V38XaQKp93gmSSjjHW51CvPmDSwIWuMNOpivfwvNEBdLyd
	 WV3DTQZdkmGYPndOuiX+mruPUGkZFrRK4FluuuECywPMeclmurT0ldkTM4am3cZPzKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E01606A684;
	Fri,  1 Jan 2027 18:12:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4B11F000C4;
	Fri,  1 Jan 2027 18:12:40 +0000 (UTC)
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
Subject: [PATCH v2 18/32] badblocks: clean up try_adjacent_combine()
Date: Sat,  2 Jan 2027 02:11:27 +0800
Message-ID: <20270101181141.463524-19-colyli@fygo.io>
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
index 66336d0bc285..d06481e9da57 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -812,12 +812,14 @@ static void badblocks_update_acked(struct badblocks *bb)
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
 
@@ -829,11 +831,11 @@ static bool try_adjacent_combine(struct badblocks *bb, int prev)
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

