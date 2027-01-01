Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827205;
	b=fYgZtfyJjQVs0eyQalDDoi5GjoXtBnneM4QhTZGSqg4bplfZjbXRyNnSun8otLI8kIWF
	 7qTfKr11SF0wMeqCIFmThrnFvPtS9JqnZ7ULQ12nQqLmtRfhR+p/J0NiYSQvYS/6T2dlN
	 /L+bo2Q0pK2Uie5k50Z40C1vCS57DxPkdq/urK9AHjTAaX5NKSmpKOqDK6JR7edonXsLm
	 bzALMlKYPSViVrkZ97nlXqpBL7I+r0wTqNgmRm4iixTXgD5UPJiHJYHzrHiMnNsqohCCs
	 KqAzJWQgOa5X6SwxZMioiYby10eXDyVm3E1y7CWXMIDa3+aT/lTS3PwZqYpbhvXHNQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827205;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=RZkiMT2vW/yybynDVj0yfbP9AZ87fwrDt9ACH2UyUrc=;
	b=PwAJVfDlJiY3X2KXYdqmoSstyxStUh0T3i0YqesZEiCNOcAZSn+s4JaMS93Aw37c7Bn+
	 GtRcbW6N8wOX0ipM3V1UHQLVk0IrvWz1dHgcLlsajsVNShls5zcjJtqC5jm+8tO61rxyu
	 xPO9bOahtA+2XElaGCXvGDNPXPoJlwt/Mx3s31O5bb67FmErQUAV0pD2E1NgaO1wpzjM0
	 Lzmhlqh8izlLDWCjZw2ArIwJZw3xi3SxdXMFguYqjeX3fcZqBfv6vWRQbvJ6FJSA2qOI7
	 zRoAWvjJuhpjcv+xYgfYZGg413XiiREn1PPpvDJRpN2FIYb7DI96u4zJ7Y0z5X+FCAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A358606A692;
	Fri,  1 Jan 2027 18:13:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429861F000D0;
	Fri,  1 Jan 2027 18:13:22 +0000 (UTC)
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
Subject: [PATCH v2 31/32] badblocks: update copyright and authorship information
Date: Sat,  2 Jan 2027 02:11:40 +0800
Message-ID: <20270101181141.463524-32-colyli@fygo.io>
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

The badblocks library was originally derived from the MD badblocks
implementation by Neil Brown and generalized into a common library
by Vishal Verma in 2015.

In 2023, Coly Li largely rewrote the algorithms for setting,
clearing and checking bad ranges to handle requests overlapping
multiple records in the badblocks table. These algorithms were
further improved in 2025 and 2026.

The existing file banner no longer adequately reflects the
evolution of the badblocks implementation.

This patch adds a copyright notice for Coly Li covering work from
2025 onward and updates the authorship information while preserving
the original attribution and Intel's copyright notice. The 2023
rewrite is recorded in the authorship history; that work was done
while employed by SUSE.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index a9b2d2c7b70a..b36e423f7906 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1,12 +1,17 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Bad block management
  *
- * - Heavily based on MD badblocks code from Neil Brown
- *
  * Copyright (c) 2015, Intel Corporation.
+ * Copyright (c) 2025-2026, Coly Li <colyli@fygo.io>
+ *
+ * Originally based on the MD badblocks implementation by Neil Brown.
+ * Generalized into a common badblocks library by Vishal Verma in 2015.
+ *
+ * The badblocks range-handling algorithms were largely rewritten
+ * by Coly Li in 2023 and further improved in 2025 and 2026.
  */
 
 #include <linux/badblocks.h>
 #include <linux/bits.h>
 #include <linux/log2.h>
-- 
2.47.3

