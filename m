Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551331;
	b=lJzUnHwO2kSr+VN3b2vP5j4jgoqZ+LIOVnLEZziNwzLABTukzLpboZZEJewhsZiIWfDw
	 MvEorB0OflLQq7pzZKVCHACmcIu2go0Igi/kHOCLvcaPuRHTaFzPd7rckGyH0koN/LsX7
	 knyrufAjh1M5bQihbudBvnwuXSbX79AlebTXkmKnOjlblU5KXs8FtdXk1ivXSXmaHlHxu
	 9lwvEPg3KZkf/gipX40TfIlBvnJMe4C7Y1qnTYRuYnf9WiqJP/pK8Gloqvb+kPWdszo8x
	 U2rLz92n/AWGlxLTcjd4QzujrcN8fMBDdiKe6vmsIo+B4G8oOrYWUYdCyZk2ETNvdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551331;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=vTBpfAFeJTnYZPMOYNuIvSmFn1qxec6NuW/tvoLcLr8=;
	b=S5fEGf/v2Vp62CzGoWM69Ko1yGfsCUOGkUxzVlYbtPBWxCcprVdL2HFzB7cCdIAlWGaA
	 D6kyiFUTgYKKRY4bFsI8LlRjR2Buve6Av1b6RPRsEKTk238gxdue6ML+jZzipUwNZhDxY
	 ZMLIgtt1ig9MO0ELpvNhTmrPZ8a4YAT6x5DhUpRRBD4bKAQYwlY9XNpJGF/7/LKH0JdWd
	 sgEL5kSzHjhFGW+fI9ouUXlqUknctyVeIlUHeo5TuXFCh1DxoEQ+bWgdax024MTyW11k/
	 B19x/LY6UbnTVGAyULaz4606oE1qC8m2RgDjJZPq4OJIdQNfjXEpr9RPuF0mHP+CoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B208606A6B0;
	Tue, 29 Dec 2026 13:35:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6547D1F000DA;
	Tue, 29 Dec 2026 13:35:27 +0000 (UTC)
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
Subject: [PATCH 24/25] badblocks: update copyright and authorship information
Date: Tue, 29 Dec 2026 21:33:42 +0800
Message-ID: <20261229133343.253158-25-colyli@fygo.io>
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

The badblocks library was originally derived from the MD badblocks
implementation by Neil Brown and generalized into a common library
by Vishal Verma in 2015.

In 2023, Coly Li largely rewrote the algorithms for setting,
clearing and checking bad ranges to handle requests overlapping
multiple records in the badblocks table. These algorithms were
further improved in 2026.

The existing file banner no longer adequately reflects the
evolution of the badblocks implementation.

This patch adds a copyright notice for Coly Li and updates the
authorship information while preserving the original attribution
and Intel's copyright notice.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 56cb87e61db0..7a9ac6a9e410 100644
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
+ * Copyright (c) 2023-2026, Coly Li <colyli@fygo.io>
+ *
+ * Originally based on the MD badblocks implementation by Neil Brown.
+ * Generalized into a common badblocks library by Vishal Verma in 2015.
+ *
+ * The badblocks range-handling algorithms were largely rewritten
+ * by Coly Li in 2023 and further improved in 2026.
  */
 
 #include <linux/badblocks.h>
 #include <linux/bits.h>
 #include <linux/seqlock.h>
-- 
2.47.3

