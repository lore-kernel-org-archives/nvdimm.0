Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827119;
	b=ebi1GJuvYCIftK08Z9auB8ImxTMl5h5y0aQ+Lsmk+r2A1EKXdhugEb2dtVSwE0OpHvoN
	 H8GX1dUHj6ooZfoHJJLLzOs7lfpw+6riUvf8dPRWTzUJGeleIP9wJWFzwuXwqZMhilNtr
	 J5UuqhJmELGATzLYkdcu5y76EHZ4guqibEfACvyRMU63bFClxce0Hv5/RS/C2GFz+bxEz
	 iDRaZdhUlUilzcyTUqsEz1+iP4uK7YBDli8NsMyCdH5/M3uNIZsrz7DFJLxeQQ8DebOHq
	 tk4ocaEixxPjg0TTyt8sWtYT5XYRw9pGJ8dTwZVjqwPWD69GDCP4iKi7SwY3emdEEqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827119;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=oJwDEOSgD4kn0GUcz+7ePDsjXHUyU/dQDFIYkdcxkd4=;
	b=THfeMMR6bquj/DqP+tG529NAbQC34bMAnZ086nZQo/SnmEzelgKgtHdB1UM7mxMGjzEF
	 wy9u+RGjYb7PP7T04k8AMgRumgqZxFg74DoL2nvRkTk2cSouwIN0vL0nxK0mU+jGCbXTs
	 l4xPnBi3loldv91qTY+jQBMlVI7bRRGRaczQ8SZcgvPHPuvOy4pYRUDfzyDDqjU7NXOt4
	 maYRtAQAekXr0hI9ji+wPsPCQlyxnWyJkR7azZhBk5R6neABUIqtRnjKApt8JMmSGge7P
	 PvK1FYM2HOj8QvQfpY1yf3uvo1N0P49E2ITDxgKyzNRLDFt0tqs8M5IH3DuHM7OM6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC0C606A683;
	Fri,  1 Jan 2027 18:11:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32BA01F000C4;
	Fri,  1 Jan 2027 18:11:56 +0000 (UTC)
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
Subject: [PATCH v2 04/32] badblocks: check for overflow when converting lookup results to sectors
Date: Sat,  2 Jan 2027 02:11:13 +0800
Message-ID: <20270101181141.463524-5-colyli@fygo.io>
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

Converting the start or length of a bad range from blocks to sectors
can overflow sector_t. For example, with bb->shift set to 55, a
512-block record would be reported as having zero length.

Use check_shl_overflow() for both conversions. If either overflows,
return 0 without changing the caller's output arguments.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 49a7e06e06ad..0c6cd92179d2 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -10,10 +10,11 @@
 #include <linux/badblocks.h>
 #include <linux/seqlock.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/overflow.h>
 #include <linux/stddef.h>
 #include <linux/types.h>
 #include <linux/slab.h>
 
 /*
@@ -1360,12 +1361,20 @@ int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 	 * _badblocks_check() takes the requested range by value, so reuse
 	 * bb_start and bb_length for the first overlapping bad range.
 	 * On retry, we recompute the requested range from s and sectors.
 	 */
 	if (rv) {
-		bb_start <<= bb->shift;
-		bb_length <<= bb->shift;
+		/*
+		 * Convert under the seqlock so the table walk and the
+		 * sector conversion use the same bb->shift. Reject
+		 * wrapped results so callers never observe a zero or
+		 * truncated length. Keep the converted values in locals
+		 * until the snapshot is validated.
+		 */
+		if (check_shl_overflow(bb_start, bb->shift, &bb_start) ||
+		    check_shl_overflow(bb_length, bb->shift, &bb_length))
+			rv = 0;
 	}
 
 	if (read_seqretry(&bb->lock, seq))
 		goto retry;
 
-- 
2.47.3

