Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827186;
	b=vM1svNgv2MUUS8b1hhqh4tR5tPOBEWink/z/nKpganMR6LcsEp57Ly7FfPXA3cGDxWuL
	 ixVBApFoC/2dKO0h0kj1mJ+3wDXJsoMunpDEQ6y9/eW+oIAbog3t8MPEXHgzoDJUu1o6/
	 GZ2Zh+gR8gbfWLNvNUEgW/sGZLzLYGjEPalRVzvSLuCe1zEieL6usv4ifSvtosLKLxguC
	 u8ZDTW3hIi6R1GnfAtE3Ld16AUA2HjWfRQtYeNW6DGVyfKrulyjvXDUC7Ojc19j0AwPnO
	 p/MkdGJbEpo1tyeeb+EnAqm7a4RLLlf1Q+ksrKeDbQzuiH1bLCM/0cIbgwEln0tLeFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827186;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=j31tf6/A4qfXNTyQTIIrgoCKghNkd8oVbQ6sx5e1oJY=;
	b=TjLogyaNI/g4EovkFWtTuSJrrUcY4EXPtBbZzXitM7GvZ29+JpVGIKCXEcGVAUcG3xBy
	 Rtw/gd6AkmRMqLjx5TSnDOwDpDvDGuCe7RjDkvOInE35kW8O3thyTFdR6VwELkbdfroLB
	 y0HNb2gURKr8s3NBKr/1j7FgddRIgYFzp8Q28g6+VKa3pUPh0KRh7jhLdhruamjKqvqpu
	 tN8dh038cMrhJGAyaMOPgydyHaznF2qS+uMBt3WQQ/3otr6+/A8pHyY48Y//suZ0wMnU2
	 eDWHNQGV36RVDwxFiCfDXzAqQgJ7CZycL3JcS8hn/c63cPmTEgsc/YvJnESHzOjC9gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30B7606A69B;
	Fri,  1 Jan 2027 18:13:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D431F000CA;
	Fri,  1 Jan 2027 18:13:02 +0000 (UTC)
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
Subject: [PATCH v2 25/32] badblocks: fully initialize the badblocks structure in __badblocks_init()
Date: Sat,  2 Jan 2027 02:11:34 +0800
Message-ID: <20270101181141.463524-26-colyli@fygo.io>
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

__badblocks_init() resets the record count and allocates a zeroed
page for the badblocks table, but leaves several fields untouched.

This implicitly assumes that the caller supplies a zero-initialized
badblocks structure. This assumption may not hold in two cases:

1) The caller allocates the badblocks structure without zeroing it.
2) The caller reuses the badblocks structure after badblocks_exit().

In both cases, stale flags may incorrectly indicate that the empty
badblocks table contains unacknowledged records or has been modified.
Stale bb->sector and bb->size can also make MD believe there is
bad-block metadata to write.

This patch clears the whole structure with memset() before setting
the fields that are not zero, so all state starts from a known value.

Fixes: 9e0e252a048b ("badblocks: Add core badblock management code")
Cc: <stable@vger.kernel.org> # 4.5+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 4f7708c39e12..773859bca9f3 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -16,10 +16,11 @@
 #include <linux/module.h>
 #include <linux/overflow.h>
 #include <linux/stddef.h>
 #include <linux/types.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 
 /*
  * The purpose of badblocks set/clear is to manage bad blocks ranges which are
  * identified by LBA addresses.
  *
@@ -1678,12 +1679,12 @@ ssize_t badblocks_store(struct badblocks *bb, const char *page, size_t len,
 EXPORT_SYMBOL_GPL(badblocks_store);
 
 static int __badblocks_init(struct device *dev, struct badblocks *bb,
 		int enable)
 {
+	memset(bb, 0, sizeof(*bb));
 	bb->dev = dev;
-	bb->count = 0;
 	if (enable)
 		bb->shift = 0;
 	else
 		bb->shift = -1;
 	if (dev)
-- 
2.47.3

