Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551304;
	b=PLZMvMzApJ6NBsYP2rOdDWfNALMKJu1o9vvJTVPBSwPH9sLWDvbWwc2Kxo1cr8vXCe6z
	 ruGtQqk5b8dhYYNmzocSgKtKzDbpy6q+3jvL5Hn5QXncK+AC5kZqAgvFAgP/iVv8X6wgE
	 ypTr944eDYa2el+BwDbPlZE3qN6vqafnYAr3pOSOm5ygvt4IHszZrok/TVagIaLz/NMTh
	 mLS+4cQGP3+DWX/GuBnPvjgh5Q546QaQ4Af26vreEjSjWCpttBkP0tqreCcsrTA8GsS4d
	 tT2SBiJdd/7V/4axRboixVYqklfDQoXNkSr6MGXEUQJ/KxqVdE7LqcOiI5c1+u3oVHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551304;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aMyOAUSGuNlDR1cSwKofLef/TQRI6sn9zJY7oshbSAE=;
	b=u6nzJA1l2KpNGcXWxh4STV6tvGDb1oroVG2zobrAJMBzEy39Vuxw3yLYgxj5MkqA7ojM
	 S9FDiWIIIiCnJSZmoaxDDW2xYqPnIyD1kAI/+BJqqHrwsWzC7KBnMAq15zczsDnlvnJAU
	 3KNfBUCX3j5rLXzJFGAqembyt7yLC1GbzhCzusX9pIYi0ERd4UYwrWbpNHxft4GFjCahD
	 JfJpxcPJCiFlPwdtVbQwIYbD77FDYT1E/kv2a5ttf2ZabzdaBOW2a7ZTyq26lqVRqyZN3
	 rNV/QtzcLeiNioTeXqXKw+OeGcvME89xnsjAJP/HrkaTElSQtiDhXSaU+2HOP/XQeog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3763E606A69B;
	Tue, 29 Dec 2026 13:35:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FAE51F000D9;
	Tue, 29 Dec 2026 13:34:59 +0000 (UTC)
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
Subject: [PATCH 18/25] badblocks: don't change lookup result parameters from failed seqlock reads
Date: Tue, 29 Dec 2026 21:33:36 +0800
Message-ID: <20261229133343.253158-19-colyli@fygo.io>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_badblocks_check() writes the starting block number and block count
of the first overlapping record directly to the caller's output
arguments before badblocks_check() validates the seqlock read.

If a concurrent writer removes the overlapping record, read_seqretry()
causes badblocks_check() to retry the lookup. If the retry finds no
overlapping record, badblocks_check() returns 0 but leaves the stale
results of the discarded lookup in the caller's output arguments.

This patch stores the starting block number and block count in local
variables. Only when a validated lookup finds an overlapping record
does badblocks_check() convert these values to sectors and copy them
to the caller's output arguments.

Fixes: ab05613a0646 ("md: Reassigned the parameters if read_seqretry returned true in func md_is_badblock.")
Cc: <stable@vger.kernel.org> # 3.7+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 65ef4b34ba1c..ed69320ecd37 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1350,10 +1350,11 @@ static int _badblocks_check(struct badblocks *bb, sector_t bb_start,
  */
 int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 			sector_t *first_bad, sector_t *bad_sectors)
 {
 	sector_t bb_start, bb_length;
+	sector_t first_block, bad_blocks;
 	sector_t end;
 	unsigned int seq;
 	int rv;
 
 	if (WARN_ON(!badblocks_shift_valid(bb) || sectors == 0))
@@ -1371,17 +1372,18 @@ int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 	bb_start = s >> bb->shift;
 	bb_length = ((end - 1) >> bb->shift) - bb_start + 1;
 
 retry:
 	seq = read_seqbegin(&bb->lock);
-	rv = _badblocks_check(bb, bb_start, bb_length, first_bad, bad_sectors);
+	rv = _badblocks_check(bb, bb_start, bb_length,
+			      &first_block, &bad_blocks);
 	if (read_seqretry(&bb->lock, seq))
 		goto retry;
 
 	if (rv) {
-		*first_bad <<= bb->shift;
-		*bad_sectors <<= bb->shift;
+		*first_bad = first_block << bb->shift;
+		*bad_sectors = bad_blocks << bb->shift;
 	}
 
 	return rv;
 }
 EXPORT_SYMBOL_GPL(badblocks_check);
-- 
2.47.3

