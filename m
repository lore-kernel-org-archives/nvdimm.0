Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827180;
	b=wG4CoZExvDUByzDo+fsAPES9+8M3TOnVPY49F49Iv6qDbtFKs69RGgSVR68MjIXaufAi
	 VUNYNuzTpIL4bZyzXxgdRF+q/Kc4cS1UBPvysdpyNXToZLTLtY1W1XJOy2xMJOwCbsA+c
	 kBAomU6XrxbWTYDNh9MCZdZCfeA1Ahd+hubxG1LdH6zHbXRH5Hdr3AOgP7ACtxKfkntuM
	 YJeKXPX+G4qoJbwh0xuvAIVRbU8u1xTVtz/EVCm7Y6cGV0oqWsqWDfA7WfK5DlNGRxrii
	 jsObi3Cmc6cPgfPedQbyQWzxpA1/O1IEYk8S4X556tivr7bVw/pnDCkSmbuys9WeT2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827180;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Ihg2gNrP3T1y1236/OSHD6NzVZWCZdRXeTXDoF339T0=;
	b=iI4aZeAKtHPia+X4v82sXuNYNZNnBpho26K32QsOrCdpw4C+liQuA8L3YRujwqqwiBWP
	 3WC33iVXVDKzV2+vl124WGWq1NtwQRBI72o1JbuAjfdLqrTq26a3VMl6aWmCx8AkxCxQj
	 PBkSsKfiRcOFUIprfK8BnvQNscfJqc2AMt0XUfZyexqYCSQ+VFuLsrFEUMq+anwFjP1Jr
	 1p2o2aWJjE/MhHcmgeHhbfao7mfNXlfFRLAFCwYkBA/wvqi/hA/IjRx78C7WclV7DSM6p
	 TVdoSnmdA8JONWafozRRvLkoOmU2OtaMW3B4cxU1AkgACKeSJxlhadjz51VGbzgX98w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1325E606A6BE;
	Fri,  1 Jan 2027 18:12:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19D71F000CA;
	Fri,  1 Jan 2027 18:12:56 +0000 (UTC)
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
Subject: [PATCH v2 23/32] badblocks: avoid setting unacked_exist for an ignored request
Date: Sat,  2 Jan 2027 02:11:32 +0800
Message-ID: <20270101181141.463524-24-colyli@fygo.io>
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

_badblocks_set() can merge two acknowledged records covering adjacent
ranges before processing an unacknowledged request. The merge increments
added even if the resulting range already covers the entire request.

In that case, _badblocks_set() ignores the request to preserve the
existing acknowledgment. Since added is nonzero, the exit path
still sets bb->unacked_exist even when all records are acknowledged.

Only insert_at() can introduce the first unacknowledged record into
the badblocks table. Merging records preserves their ACK state, and
overwriting a record can only change its state from unacknowledged
to acknowledged.

This patch moves the flag update to insert_at(). Set bb->unacked_exist
only when inserting an unacknowledged record and the flag is clear.

Fixes: 1726c7746783 ("badblocks: improve badblocks_set() for multiple ranges handling")
Cc: <stable@vger.kernel.org> # 6.7+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index ec96f0f4baa0..90eb7914e73d 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -788,10 +788,13 @@ static int insert_at(struct badblocks *bb, int at, struct badblocks_context *bad
 	len = min_t(sector_t, bad->len, BB_MAX_LEN);
 	if (at < bb->count)
 		memmove(p + at + 1, p + at, (bb->count - at) * 8);
 	p[at] = BB_MAKE(bad->start, len, bad->ack);
 
+	if (!bad->ack && !bb->unacked_exist)
+		bb->unacked_exist = 1;
+
 	return len;
 }
 
 /*
  * If bb->unacked_exist is set, scan the badblocks table. If no
@@ -1005,13 +1008,11 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 
 out:
 	if (added) {
 		set_changed(bb);
 
-		if (!acknowledged)
-			bb->unacked_exist = 1;
-		else
+		if (acknowledged)
 			badblocks_update_unacked(bb);
 	}
 
 	write_sequnlock_irqrestore(&bb->lock, flags);
 
-- 
2.47.3

