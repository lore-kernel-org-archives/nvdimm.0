Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827176;
	b=3B9rJugDaGKxThuaYPq9n2S5O4rx5FajM5Zvh5RBxODnvTman84hycQMH+eRfcrEqExQ
	 D1UxIrLiNrP37YGmT+Jjy60nFQNawzczW3AlTDhiZTcq6NQn2cosV8aQVHR6si/oyd/TM
	 KuK0jT1yzu3wUUsN9wqk4Kh7Z694CtiU5ZCrVA8j3pV9hae7+yjtR/or0Crgu1KxfzBCN
	 LJIvqT3bqOpey2m3wFusmRWA6zuyRhfXFpHZ+9YZpWPYqaUmkP35IvkjPByYy0XMXCUH5
	 T5ASvHkGF+ZWCljh5tvxxWDiNnV4VZC6a6mtg/+xU6Td3pufhDxNMHYMxLi1+aoYQ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827176;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Vq2L6OnfHOymgKm5vMwnvEMRaakRcrgdIb4csHmB0IQ=;
	b=KycmQ5UCYkx+olpbKJztEVKdz/sf6gPg+PScc9VmPeIJD4FBjaU9v5dL7LMZXMntCWQq
	 f6xuGGPtiRA8t6y5RPVCMK+W6NF6LE3I0fWw0SiRhNZ7ZlM0kWdv3Lu5vdgBBszUdPCWQ
	 0Mo2r1GWPfeyTxqny/ovk1sbG6PtZAjnCO1/4K/cQgdZsU7jPWdMFcVOXSgj3ATTfQ3Q0
	 GkNrX325on0zl+vMAeusjS+H0uI6PeniCNu1HoYx7qnBOYIWg6JwxF2X6Kc/oDfttVRRt
	 x7P2TKBBgNSG+tsA0FDFaLCkMLMm4Vm7Pc7jnIZVaiW5lLlv6cVyq/HF01S88Y531Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAE8606A69C;
	Fri,  1 Jan 2027 18:12:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9305A1F000C4;
	Fri,  1 Jan 2027 18:12:53 +0000 (UTC)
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
Subject: [PATCH v2 22/32] badblocks: avoid marking the table changed on a no-op clear
Date: Sat,  2 Jan 2027 02:11:31 +0800
Message-ID: <20270101181141.463524-23-colyli@fygo.io>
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

In _badblocks_clear(), clearing a range that contains no bad blocks
is considered successful. Therefore, cleared is incremented even
when no record in the badblocks table is modified.

Currently _badblocks_clear() also uses cleared to determine whether
to set bb->changed. As a result, a successful clearing request may
mark an unchanged badblocks table as dirty. For a nonempty table,
this may cause MD to unnecessarily rewrite the bad block log during
a subsequent metadata update.

A successful clearing request does not necessarily mean that the
badblocks table has been modified.

This patch moves set_changed() to the locations where an existing
badblocks record is shortened, removed or split. The return value
of _badblocks_clear() and the handling of bb->unacked_exist remain
unchanged.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index e64caeea6f61..ec96f0f4baa0 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1200,20 +1200,22 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 		    (BB_END(p[prev]) > (bad.start + bad.len))) {
 			/* Splitting */
 			if ((bb->count + 1) <= MAX_BADBLOCKS) {
 				len = front_splitting_clear(bb, prev, &bad);
 				bb->count += 1;
+				set_changed(bb);
 				cleared++;
 			} else {
 				/* No space to split, give up */
 				len = bb_length;
 			}
 		} else {
 			int deleted = 0;
 
 			len = front_clear(bb, prev, &bad, &deleted);
 			bb->count -= deleted;
+			set_changed(bb);
 			cleared++;
 			hint = prev;
 		}
 
 		goto update_sectors;
@@ -1238,14 +1240,12 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 	bb_length -= len;
 
 	if (bb_length > 0)
 		goto re_clear;
 
-	if (cleared) {
+	if (cleared)
 		badblocks_update_unacked(bb);
-		set_changed(bb);
-	}
 
 	write_sequnlock_irq(&bb->lock);
 
 	if (!cleared)
 		return false;
-- 
2.47.3

