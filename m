Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551233;
	b=4bXUDM4q968vDmfkhw90HNsMMGo+cPpPvarp4k7HI4kh64rQq8E79imYn3P4y8o0CMm1
	 HnIrEwL7eAU44i5mStyyQVWqlm7MrltKBe/aJlKRMznyJAda+B3Jxr2Ye6q4qHsn2eOve
	 xpeQqqUYcnjAAifDu9mE4L9ljxUxr9/rdz9TImohPsc2krkzBkXxz7Z3zbsuakNxPSMQf
	 O9jrLZiqLZtq7llfSjGND4RCXQIYuP0rkhsLAl9ITNSf2F/3zWlW4Z7xxI6B+6+DqjNZh
	 TLvqjaSktVicqAwetss6wXPXHeMTKocomGNfQm2mHf/8sEq54WGhyqxfr2re/lGt7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551233;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WUZ1p+T6ZjCX5nVqFnsot0bVGO6qEzx8/kSFPbMOSEI=;
	b=Y8dia6BnUziqltOS/y7iFhwa5HKyzgz7UoBncoDMfe7rfe1Urh8oHpGxajCRBVuw9TqP
	 q61x0ccV/o1E1ubDGDAnQM4VNWaZmnJIcLyDmCOhuNSKBo9XCc/ZAZgwlfdhk89N9+qZ1
	 0FwTZVJoUl/MjUp2p/l/dL9DiAJBnSwvUkFj062C1CZTq1fjk0v6Q5iddull1roMFB8Rb
	 /+OoFdvZkGRa+IUYYl3uxfYbSDHtb7/k1s+/zOc32K9/RXTczqLSS9wKcwQpjkNDQE1Zp
	 kXWPEcxPY1cfKcjAwm8KbjV3fB/1f5ucFgUyUEdwmvpBjgUQnpeZq8UB00X0qPSGljw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A41606A31F;
	Tue, 29 Dec 2026 13:33:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C205D1F000D9;
	Tue, 29 Dec 2026 13:33:49 +0000 (UTC)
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
Subject: [PATCH 00/25] badblocks: fixes and improvements
Date: Tue, 29 Dec 2026 21:33:18 +0800
Message-ID: <20261229133343.253158-1-colyli@fygo.io>
X-Mailer: git-send-email 2.47.3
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

Recently I received a number of bug reports and patches for the
badblocks API. While reviewing these patches, I realized that several
of the reported issues share a common cause. This prompted me to take
a closer look at the badblocks implementation and address these issues
more systematically.

When I rewrote the badblocks range-handling algorithms in 2023, I
treated bb->shift only as an alignment requirement and overlooked the
fact that it defines the block size used by the badblocks table.

The badblocks API takes sector ranges as input, while the badblocks
table stores offsets and lengths in blocks. When bb->shift is positive,
each block spans 1ULL << bb->shift sectors. The alignment requirements
follow from this difference in units.

For example, with bb->shift set to 3, sectors 10 through 24 touch
blocks 1 through 3. Setting or checking this range must include all
three blocks. Clearing the same range can only clear block 2, since
sectors outside the request in blocks 1 and 3 may still be bad.

The first three patches restore the conversion from sectors to blocks
in the set, clear and check paths. Patch 03 also fixes a problem that
predates my rewrite. When bb->shift was positive, badblocks_check()
returned the offset and length of the first overlapping bad range in
blocks. It now converts both values back to sectors for the caller.

While working on these fixes, I found other issues in the badblocks
implementation and its callers. Some can cause MD to rewrite the bad
block log unnecessarily or leave records unacknowledged after a
metadata update. I also took the opportunity to simplify
ack_all_badblocks(), which now acknowledges all records and compacts
the badblocks table in a single pass.

I have organized the series into five groups for review.

  01-09  Fix conversions between sectors and blocks, validate input
         ranges and document the badblocks block size.
  10-12  Clean up helper functions and simplify ack_all_badblocks().
  13-21  Fix state flag updates, output length accounting and seqlock
         retry handling. Preserve the caller's IRQ state.
  22-23  Fix configfs reads in null_blk and DAX recovery in pmem.
  24-25  Update authorship and maintainer information.

To make the changes easier to review, I have tried to address each
issue in a separate patch, even when several issues share the same
underlying cause. I have also added comments and examples where the
range handling may be difficult to follow.

Patch 24 updates the copyright and authorship information in
block/badblocks.c to reflect the history of the implementation.

Since the rewrite, I have continued to maintain the badblocks code
and respond to bug reports and patches on the linux-block mailing
list. Recently I have been slow to respond to some of them because
I was not on the To: list. The last patch adds a BADBLOCKS entry to
MAINTAINERS and lists me as the maintainer so that contributors can
find my current email address and send patches and bug reports
directly to me.

All review comments are welcome. I hope this patch set helps improve
the correctness and reliability of the badblocks API.

Thanks in advance for your review.

Coly Li
---
Coly Li (25):
  badblocks: convert sectors to block units in _badblocks_set()
  badblocks: convert sectors to block units in _badblocks_clear()
  badblocks: convert sectors to block units in badblocks_check()
  badblocks: return early on invalid input to badblocks_check()
  badblocks: fix sector length overflow in badblocks_show()
  badblocks: fix sector length truncation in badblocks_store()
  badblocks: check for sector range overflow before block conversion
  badblocks: validate the shift count before converting sector ranges
  badblocks: document the units used for bad block ranges
  badblocks: clean up try_adjacent_combine()
  badblocks: compact the table in one pass in ack_all_badblocks()
  badblocks: rename badblocks_update_acked() to
    badblocks_update_unacked()
  badblocks: stop clearing unacked_exist in badblocks_show()
  badblocks: avoid marking the table changed on a no-op clear
  badblocks: avoid setting unacked_exist for an ignored request
  badblocks: return the actual number of bytes written by
    badblocks_show()
  badblocks: initialize unacked_exist and changed in __badblocks_init()
  badblocks: don't change lookup result parameters from failed seqlock
    reads
  badblocks: preserve the caller's IRQ state in _badblocks_clear()
  badblocks: preserve the caller's IRQ state in ack_all_badblocks()
  badblocks: avoid marking the table changed for a no-op front merge
  null_blk: avoid spurious -EIO when reading badblocks via configfs
  pmem: fix DAX recovery stride when badblock starts before the request
  badblocks: update copyright and authorship information
  MAINTAINERS: Add Coly Li as maintainer for badblocks

 MAINTAINERS                   |   7 +
 block/badblocks.c             | 359 +++++++++++++++++++++-----------
 drivers/block/null_blk/main.c |   4 +-
 drivers/nvdimm/pmem.c         |  16 +-
 include/linux/badblocks.h     |  26 ++-
 5 files changed, 274 insertions(+), 138 deletions(-)

-- 
2.47.3

