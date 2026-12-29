Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551287;
	b=ISAo9hy1/gK1QgcJ/Fsy5OnZiAeMF4PCSzq6pmRi6mBxBdvqF2KbLrgtUomyCyxsfrA+
	 G7g6W9Mq3FBX1e1E+OadHGpdYPQdzrvadZE3H4Ejnpuy8uyvkdK4dnPB1/0Rvphx5xzom
	 n0rXXZpEc93OeflJZX7q15+Yxi8DvGJfMOkIgQI8rwcJWmb1hap+vFut+fyg887r5k0Vk
	 Zkis/p+U2nMaKhUDzjngwU2arLcdF5bHGTohWtg7OHz9D33ptUNcoy2tNG+6oDYbk4rpP
	 gbra9lR9hTnko2uPcyh3jD8EYrGXSNnQQ4Ya7QmOLa+Wc760pw6kQceiO54Y27uZlOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551287;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=KXPJ1hTDHSZv6o0qu69zg0HKY67z+TsKaD3tiqifIfg=;
	b=u1fHDrChR8rIM8tP2zsdZ13t0vjXs/iaoxs+o1Cwik7oRWkr44fbjNCEehC3NzaJsC1w
	 IePejWqhN+glM/umBHqEw3H657ywMquDvj0Ta/+/Yyipmfu6ytGA6VEa6CfG1lWlU4uIC
	 0g3RBdp/w0NRzxmyaXl10trUawNZgLnqFbOZf/UDunztER1XoqY5k+QSkPju9wWm13vkF
	 4nv4fogVUpnUOowcnL4qKAIFXpojk8MRSs2pmY8GkPafvuwbw5ue3VAQ3ik2QiMOStKIE
	 RzzWki1ziw1PhfPgcuhFNr1NTFx5Ep4JzM8MtAEsJkIzchJARHd2Lwqq9ALhI2AugCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B107606A68C;
	Tue, 29 Dec 2026 13:34:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25BB01F000DA;
	Tue, 29 Dec 2026 13:34:43 +0000 (UTC)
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
Subject: [PATCH 14/25] badblocks: avoid marking the table changed on a no-op clear
Date: Tue, 29 Dec 2026 21:33:32 +0800
Message-ID: <20261229133343.253158-15-colyli@fygo.io>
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
index 5be96ed58049..6024b35709d3 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1171,20 +1171,22 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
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
@@ -1209,14 +1211,12 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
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

