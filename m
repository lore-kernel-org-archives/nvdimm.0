Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827160;
	b=R3F5xC9KQAEgmB+aaj/XdS1Lh+iGItgqYHxvA+etBFIJkz2APAfw/TfoIg9ZAYZ4W+cv
	 XzueVVDH7iDVd4l/toeknWaoZD4PfVnZq9AM1J++duKgAXoaeWlY/1sFqap/ga6L/hnxn
	 ONys5UOwPRZ27mm9xxSN7eVBsulWEc1EUTsL/egCkiGzS01lx+5UpDobozXsMD/L/9i2I
	 J34tnXnxSgDYxPDhAg48D70IXHKJO6RTlmPJ/ejC9Gy0tBVdOEN0Z/s3Ok8JRBqPWN0wF
	 Ijwobvw/O4c/qjPpK6ZsjwmTIvV9zYkIUPjAeYtMsY9FuyBg9XZYkW2vcAfpL3g18xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827160;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=3sSYk9SMNpfNrdIFKPplHYlD8V0maNQ4c6JoyAhkKFw=;
	b=V6pM9wpVv3BtN52sw/C1LzQVahdKyE0eDicvr6ox3CG1G1ZCuVu2EcgmfqIAO3rhVsIE
	 FXEOEmxdwMsxnwuBisDTMeTSyee/z6wf8dyStohTprKoU5icrTodx0HgDcyGplG0KQHWz
	 T7MkNhvTPckIelTfsGXXanfD/EO05f2xgAcXl++tz1CGHR+b9xGBFF/8GIraxlo3u6yrK
	 ukjP1LLAHbdpD46MnEv8CbSM+05+TmJ/if8WxcmlaLKgMBPjQKgW32uw1XTZVtDTX0VPG
	 ayGT1dp7IRa37o0PFICh7csDt/iqiF2yCKm19cMO6vNwL/15QnjF0JZBb41uJpIMMcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7924F606A688;
	Fri,  1 Jan 2027 18:12:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8A41F000C4;
	Fri,  1 Jan 2027 18:12:37 +0000 (UTC)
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
Subject: [PATCH v2 17/32] badblocks: clarify the return values of the badblocks API
Date: Sat,  2 Jan 2027 02:11:26 +0800
Message-ID: <20270101181141.463524-18-colyli@fygo.io>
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

The kernel-doc for badblocks_set() lists insufficient table space
as the only reason for failure. The description of badblocks_check()
implies that a zero return value always means there are no known
bad blocks in the requested range. The description of badblocks_clear()
says that clearing must not fail, even though splitting a record
can require an extra table entry that is not available.

Update the return value descriptions of badblocks_set() and
badblocks_check() to cover invalid input and range conversion
failures. Also clarify that badblocks_check() leaves its output
parameters unchanged when returning zero.

Document when badblocks_clear() returns false and why a request
that covers no complete block succeeds without changing the table.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 41 ++++++++++++++++++++++++++---------------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index d03af143a0c1..66336d0bc285 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1352,14 +1352,19 @@ static int _badblocks_check(struct badblocks *bb, sector_t bb_start,
  * to the last range that starts at-or-before the given endpoint,
  * (or "before the sector after the target range")
  * then see if it ends after the given start.
  *
  * Return:
- *  0: there are no known bad blocks in the range
- *  1: there are known bad block which are all acknowledged
- * -1: there are bad blocks which have not yet been acknowledged in metadata.
- * plus the start/length of the first bad section we overlap.
+ *  0: No known bad blocks overlap the requested range, the input
+ *     is invalid, or the lookup result cannot be represented in
+ *     sectors.
+ *  1: All overlapping bad blocks are acknowledged.
+ * -1: At least one overlapping bad block is unacknowledged.
+ *
+ * If the return value is nonzero, @first_bad and @bad_sectors
+ * contain the starting sector and length of the first overlapping
+ * bad range. Otherwise, both output parameters remain unchanged.
  */
 int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 			sector_t *first_bad, sector_t *bad_sectors)
 {
 	sector_t bb_start, bb_length;
@@ -1433,34 +1438,40 @@ EXPORT_SYMBOL_GPL(badblocks_check);
  * This might extend the table, or might contract it if two adjacent ranges
  * can be merged. We binary-search to find the 'insertion' point, then
  * decide how best to handle it.
  *
  * Return:
- *  true: success
- *  false: failed to set badblocks (out of space). Parital setting will be
- *  treated as failure.
+ *  true: The entire request was processed successfully.
+ *  false: Badblocks are disabled, the shift is invalid, the
+ *         requested range is invalid or cannot be represented
+ *         in the table, or the table has insufficient space.
+ *         A partially processed request is treated as failure.
  */
 bool badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 		   int acknowledged)
 {
 	return _badblocks_set(bb, s, sectors, acknowledged);
 }
 EXPORT_SYMBOL_GPL(badblocks_set);
 
 /**
- * badblocks_clear() - Remove a range of bad blocks to the table.
+ * badblocks_clear() - Remove a range of bad blocks from the table.
  * @bb:		the badblocks structure that holds all badblock information
- * @s:		first sector to mark as bad
- * @sectors:	number of sectors to mark as bad
+ * @s:		first sector to clear
+ * @sectors:	number of sectors to clear
  *
- * This may involve extending the table if we spilt a region,
- * but it must not fail.  So if the table becomes full, we just
- * drop the remove request.
+ * Only clear blocks fully covered by the requested sector range.
+ * Clearing part of an existing record may require an additional
+ * table entry to split the record into two.
  *
  * Return:
- *  true: success
- *  false: failed to clear badblocks
+ *  true: The request was processed successfully, including when
+ *        there are no bad blocks to clear or the requested range
+ *        covers no complete block.
+ *  false: Badblocks are disabled, the shift is invalid, the
+ *         requested sector range is invalid, or the table has
+ *         insufficient space to split an existing record.
  */
 bool badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 {
 	return _badblocks_clear(bb, s, sectors);
 }
-- 
2.47.3

