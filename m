Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827170;
	b=a4zCveR9b31z/BOK1/1obFQA/wajumsrNzPbsOitCsOMcxVnlXFZRKHbKuVtQ8MP+opq
	 jYZ1I91rjGVLpmMmX7Jy+y3I/DNClkhDAWW5DywiXjAExGO4wEd53MpW9OssIUfFeYVQy
	 wbaCl+dPuKHdjF2+wxRh9wkmJWTlG8g/dstHTa2QkEqJATK2ZtyMWkJklpwJbK+IY6fdL
	 sKOq1iRQv+DwnXmtvxEsRAnSVF7DyL3uJgq/yODT+l6zHUeM52ay//dKhg5KTGoKVCOY/
	 eyD30RtItoImEXpBBNteyj7yKQ86gEFHoY/WXilECLPronWNPKyJQiCRj5BmAJuXpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827170;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=LrcZ/YNb6P9ZTJbF0leAg3oY3frGf9mIx92woYKbFRU=;
	b=maRNvW95/PurvN7A+hNQF+i+qnIDjphdDDXvIFv7sQidodyHanRel8ImzY3VBBL3w6IP
	 tA98p8XG1yI5f1TChooihrc/Eyehrdvpo+9jq+SqFN48evQYtN3zlgxUtfA358aqxjORa
	 MrkMQXdUDhjm6FEC/V3wHgZifDu/pfE8h+ptgB/OnRt1s2yG2RcglRvY9j/YI3cCXMSt0
	 0HnsnTC7K0XmF3ftg21uwRsDIkf4Clpu5P7PqoDBVZ/c/hFlx4W5pysPg0my4hUZDrJeH
	 JW8ailrCa7g+hNHKuskjAo7KWgr+NrVvjgv4KQXxEFMI/7ckBUe6qw9TI+itUXZqJGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D65A606A31F;
	Fri,  1 Jan 2027 18:12:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36A631F000C4;
	Fri,  1 Jan 2027 18:12:47 +0000 (UTC)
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
Subject: [PATCH v2 20/32] badblocks: rename badblocks_update_acked() to badblocks_update_unacked()
Date: Sat,  2 Jan 2027 02:11:29 +0800
Message-ID: <20270101181141.463524-21-colyli@fygo.io>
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

The helper badblocks_update_acked() clears bb->unacked_exist when no
unacknowledged records remain. Its name is misleading from its behavior.

Rename it badblocks_update_unacked() to reflect the flag it updates, and
also document that callers must hold bb->lock for writing.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 48e8ad297cbc..8bc48e02a574 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -791,11 +791,16 @@ static int insert_at(struct badblocks *bb, int at, struct badblocks_context *bad
 	p[at] = BB_MAKE(bad->start, len, bad->ack);
 
 	return len;
 }
 
-static void badblocks_update_acked(struct badblocks *bb)
+/*
+ * If bb->unacked_exist is set, scan the badblocks table. If no
+ * unacknowledged bad block record remains anymore, clear
+ * bb->unacked_exist. Callers must hold bb->lock for writing.
+ */
+static void badblocks_update_unacked(struct badblocks *bb)
 {
 	bool unacked = false;
 	u64 *p = bb->page;
 	int i;
 
@@ -1003,11 +1008,11 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 		set_changed(bb);
 
 		if (!acknowledged)
 			bb->unacked_exist = 1;
 		else
-			badblocks_update_acked(bb);
+			badblocks_update_unacked(bb);
 	}
 
 	write_sequnlock_irqrestore(&bb->lock, flags);
 
 	return bb_length == 0;
@@ -1234,11 +1239,11 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 
 	if (bb_length > 0)
 		goto re_clear;
 
 	if (cleared) {
-		badblocks_update_acked(bb);
+		badblocks_update_unacked(bb);
 		set_changed(bb);
 	}
 
 	write_sequnlock_irq(&bb->lock);
 
-- 
2.47.3

