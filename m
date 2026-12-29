Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551259;
	b=Db4xeV6RhTzZAXvvb65fmLhWwjtDCUnSxQuMfEIT1dvUgDhM7Lr5kIL3TrpE/hqC+kT6
	 mAnIxntgAIzEACDxzdzSMIkdaSUoTwgXHmoL28WPIEBJZeOfrS+b4LWvw4abeRD0Usz+x
	 S0dRto5+HMNblj3JN8Tur26iz+Wj7PDISup0qV5Ef7QKmgHgvb/EGYpmJ4B2WEcyCsBhG
	 KTyAZ8H5u52Tsbrgda7kOvbcO7PqTekAOyNWkq1XyKb9yaimsIX/WhjJuVMYMRrtkA4Fg
	 OhJXsF7yyDj4CGGglX4nGoWAuN0KuS4hodvMjlgN91TSlB9Yzjovr1qVdNg11PeNE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551259;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=F8+NnJ9PpwJtihRF7y2jka/9uGHFXujoJaPweRFuGVE=;
	b=Bsnt/cIUYpqRLlAP/B81sEnygRlA2sthuGla6JsN9BGOvM3zyhL+iashq06AiGLzRS3m
	 KM97oIC5XzREjYEk1LdYCuHNDXaZdQSYkOAAJ5UbSj8gL/rIKMBbgmwwZnd735UG96EFT
	 ekiMNGg/4tk0gpw8At8JTEswipdGt+Rytz5bVsu6XEGu7ikHaiQxxpkSO1WNuRIVT+tFZ
	 nJd4/+Kz7JUqxfnu1i5ipWaDEBEHqspScOJSSESTBblwHMFKljJ1YkpHn9Ed16bugZL4v
	 iAUGN3tBXqfi+K8pt3bsOQfnMS12Ko+rZ+yT/OvqBTH+1gu7OH9n40hkJmTcJrZhzbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB14E606A31F;
	Tue, 29 Dec 2026 13:34:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5FF1F000DD;
	Tue, 29 Dec 2026 13:34:15 +0000 (UTC)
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
Subject: [PATCH 07/25] badblocks: check for sector range overflow before block conversion
Date: Tue, 29 Dec 2026 21:33:25 +0800
Message-ID: <20261229133343.253158-8-colyli@fygo.io>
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

_badblocks_set(), _badblocks_clear() and badblocks_check() calculate
the exclusive end of a sector range by adding the sector count to
the start sector without checking for overflow.

If the addition overflows, the exclusive end becomes smaller than
the start sector. When converting the sector range to block units
according to the badblocks block size defined by bb->shift, this
may cause the following problems:

1) In _badblocks_set() and badblocks_check(), calculating bb_length
   may cause unsigned underflow and result in an excessively large
   block count.

2) In _badblocks_clear(), the sector range is incorrectly considered
   to cover no complete block, and the function returns success
   without clearing any bad blocks.

This patch uses check_add_overflow() to calculate the exclusive end
of the sector range before converting it to block units. If the
addition overflows, _badblocks_set() and _badblocks_clear() return
false, and badblocks_check() returns 0 without modifying its output
parameters.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index d30202ee5c44..e68379961e66 100644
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
@@ -842,27 +843,31 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 	int len = 0, added = 0;
 	struct badblocks_context bad;
 	int prev = -1, hint = -1;
 	unsigned long flags;
 	sector_t bb_start, bb_length;
+	sector_t end;
 	u64 *p;
 
 	if (bb->shift < 0)
 		/* badblocks are disabled */
 		return false;
 
 	if (sectors == 0)
 		/* Invalid sectors number */
 		return false;
 
+	if (check_add_overflow(s, sectors, &end))
+		return false;
+
 	/*
 	 * Convert the requested sector range to block units according
 	 * to the badblocks block size. Include every block touched by
 	 * the requested range.
 	 */
 	bb_start = s >> bb->shift;
-	bb_length = ((s + sectors - 1) >> bb->shift) - bb_start + 1;
+	bb_length = ((end - 1) >> bb->shift) - bb_start + 1;
 
 	write_seqlock_irqsave(&bb->lock, flags);
 
 	bad.ack = acknowledged;
 	p = bb->page;
@@ -1048,10 +1053,11 @@ static int front_splitting_clear(struct badblocks *bb, int prev,
 static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 {
 	struct badblocks_context bad;
 	int prev = -1, hint = -1;
 	sector_t bb_start, bb_end, bb_length;
+	sector_t end;
 	sector_t len = 0;
 	int cleared = 0;
 	u64 *p;
 
 	if (bb->shift < 0)
@@ -1060,18 +1066,21 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 
 	if (sectors == 0)
 		/* Invalid sectors number */
 		return false;
 
+	if (check_add_overflow(s, sectors, &end))
+		return false;
+
 	/* The badblocks table can only clear whole blocks. Round the
 	 * start up and the exclusive end down when converting the
 	 * sector range to block units. Otherwise, clearing a partially
 	 * covered block could make bad sectors outside the requested
 	 * range appear good.
 	 */
 	bb_start = s ? ((s - 1) >> bb->shift) + 1 : 0;
-	bb_end = (s + sectors) >> bb->shift;
+	bb_end = end >> bb->shift;
 
 	/*
 	 * If the clearing range covers no complete block, the following
 	 * two cases are possible.
 	 * (Assume bb->shift is 3 in both examples)
@@ -1323,24 +1332,28 @@ static int _badblocks_check(struct badblocks *bb, sector_t bb_start,
  */
 int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 			sector_t *first_bad, sector_t *bad_sectors)
 {
 	sector_t bb_start, bb_length;
+	sector_t end;
 	unsigned int seq;
 	int rv;
 
 	if (WARN_ON(bb->shift < 0 || sectors == 0))
 		return 0;
 
+	if (check_add_overflow(s, sectors, &end))
+		return 0;
+
 	/*
 	 * Convert the sector range to badblock block size units.
 	 * Round the start down to the first badblock block size boundary
 	 * and round the length from that boundary up to include every
 	 * badblock block touched by the original sector range.
 	 */
 	bb_start = s >> bb->shift;
-	bb_length = ((s + sectors - 1) >> bb->shift) - bb_start + 1;
+	bb_length = ((end - 1) >> bb->shift) - bb_start + 1;
 
 retry:
 	seq = read_seqbegin(&bb->lock);
 	rv = _badblocks_check(bb, bb_start, bb_length, first_bad, bad_sectors);
 	if (read_seqretry(&bb->lock, seq))
-- 
2.47.3

