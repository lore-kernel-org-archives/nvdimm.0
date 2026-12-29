Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551296;
	b=4uU+DI95SuB95k61MpFtBaKHWjBTIqt8V0OvW2aF128jf/w7PUt3XCQy4abp+wNjbTKn
	 FULch41VUTT2ztXUoUGkKbQzkRhQxLeoD3FWXLQo9UUzfyjE6vFTc4U7Lw33m7CDZIfDj
	 cgO66myYm3JNC3m/aXRabf7Y8+wXAujh2eM32pCeilchkBBfvbrdH5HWgrZqipwFRlx++
	 6V2u5Anfgur0QElyqSBl/DF3c2A089D5dYJ/jWsuNAlgaVOk/1ux9L+/W0ivqNKQp7HXh
	 OiZxRbWlINT09IeuCQLjK3hiChC2CLQNLSgwIx9uJOY6Zdrzgr4eO529TkgfCMAaPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551296;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=0OYEgHQbdte55ofhZa/B+739u9jHhbE9yAsl2/q4UPE=;
	b=FOWtUWTEuEDTnDnJ5aA4ok7FtQl0ze0zpaqu6HNqBgJBOiFY0Kknk0N5H0F3cBpvOXU5
	 2ajRYMFoKo7wzXvvaJeu9/WsZEDVIBx0OAKWSjc8BtvTWEGjcfP8y3r0GS+fHOhALajXo
	 ty+1GJASIP2rwETMc5vQ3AylsRs8l/MgHmYqNp+E2kzoxSf93w/p3B8V0zcwqFl+WtY0H
	 Kk201RM0txkda7wgtO5IIcoOnpNVSSkgjt2DdDv3w7So7BQUVpUsUL8hZ0F7DLtnaURXH
	 Jr2dzaGAUROefSWoPqe5xX84uGj8AqMbSiVllnW1DMxOpzDTJvzdOTmAuvYdjJvqgmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09509606A699;
	Tue, 29 Dec 2026 13:34:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F34D1F000DA;
	Tue, 29 Dec 2026 13:34:51 +0000 (UTC)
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
Subject: [PATCH 16/25] badblocks: return the actual number of bytes written by badblocks_show()
Date: Tue, 29 Dec 2026 21:33:34 +0800
Message-ID: <20261229133343.253158-17-colyli@fygo.io>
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

When an output line does not fit in the remaining buffer space,
snprintf() truncates the output but returns the length of the
complete output line. Adding that length to len can make
badblocks_show() return PAGE_SIZE or more even though the write
stays within the buffer.

For example, with six bytes left in a 4 KiB page, a ten-byte output
line contributes only five bytes of text. badblocks_show() returns
4100 instead of 4095. Sysfs warns and clamps the count, while
configfs rejects a null_blk badblocks read with -EIO in this case.

Use scnprintf() to count the bytes actually written. Stop at
PAGE_SIZE - 1 when only space for the terminating NUL remains.
This preserves the existing truncation of the last output line.

Fixes: 16c791a5af3e ("md/bad-block-log: add sysfs interface for accessing bad-block-log.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 73659ef61eb7..07bf45a0897e 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1523,23 +1523,23 @@ ssize_t badblocks_show(struct badblocks *bb, char *page, int unack)
 	seq = read_seqbegin(&bb->lock);
 
 	len = 0;
 	i = 0;
 
-	while (len < PAGE_SIZE && i < bb->count) {
+	while (len < (PAGE_SIZE - 1) && i < bb->count) {
 		sector_t bb_start = BB_OFFSET(p[i]);
 		sector_t bb_length = BB_LEN(p[i]);
 		int ack = BB_ACK(p[i]);
 
 		i++;
 
 		if (unack && ack)
 			continue;
 
-		len += snprintf(page + len, PAGE_SIZE - len, "%llu %llu\n",
-				(unsigned long long)bb_start << bb->shift,
-				(unsigned long long)bb_length << bb->shift);
+		len += scnprintf(page + len, PAGE_SIZE - len, "%llu %llu\n",
+				 (unsigned long long)bb_start << bb->shift,
+				 (unsigned long long)bb_length << bb->shift);
 	}
 
 	if (read_seqretry(&bb->lock, seq))
 		goto retry;
 
-- 
2.47.3

