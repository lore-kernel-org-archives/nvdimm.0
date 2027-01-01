Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827198;
	b=PoA9p5eqM2e0MoH2Noa8C23qBoXjwQoILp6gt4R4OCqVgaHSRBLFdkd3SLezTm3nEss9
	 day82dfSclsUzBJNqwW5T+w5fsr7rUo+84YCDBAHDRg+fJAJLGs3qzasFBRvExYfWd2nM
	 g+18x3B/4y76EyVniArHN54Kjy+UA0DfAbXYrbfENPW9wzUBmt9XncuWt61jZGuqgIHvE
	 whyZzx7CTSGptMeLPy1AWMZpXzIp0AVlVQDVGm/Yh7qJhroecGIJ0lplCqyrHYEcH0I6T
	 D+MC67ZDttj9got7GpVD+Y3R5lbw4quYJXp430khsthQ5xRrKnIWGRHGqtC3uNvrszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827198;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=OQyyMKpULz3o0YwvlRnsgyZPoFn8Ltokimy8izIvyt8=;
	b=DvtVePt6BPTeqxX5o+NeyEQ4l2KbOR3yEbK+BV5ye26l2VlobJnSRzmHXsiXysz5FP3t
	 zkXfs6xYD8aXrf+GSmLFAEKn0Kd+pzjaAHjtE4740YmanL3eKr+m+bQ3lh0nQ6FO7csYK
	 D9uZw6BxaeDfR1coOH1xu8GteVX9uKMpSyFWiQDFc+YYOwZSZIgIwopF00TY5wTi1r1qL
	 QqIH54z9SkdFF51JzzCObihLnJD0QXG9otABi1nKFc3293C+8NFz4L2DaMJizA+Vw6/yH
	 HgEPfWPLM1o+KIFrPakbRaRUNIQpL5JMmLMJIqzFnk6fCZxKGaENAtYWhKVZawOcoUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B301060A2604;
	Fri,  1 Jan 2027 18:13:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA93F1F000D1;
	Fri,  1 Jan 2027 18:13:15 +0000 (UTC)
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
Subject: [PATCH v2 29/32] null_blk: avoid spurious -EIO when reading badblocks via configfs
Date: Sat,  2 Jan 2027 02:11:38 +0800
Message-ID: <20270101181141.463524-30-colyli@fygo.io>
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

The null_blk badblocks attribute is a normal (text) configfs
attribute. Normal attributes have a fixed read limit of 4096
bytes (SIMPLE_ATTR_SIZE).

On systems with pages larger than 4 KiB, badblocks_show() can write
more than 4096 bytes of text into the PAGE_SIZE buffer supplied by
configfs without overflowing it. When nullb_device_badblocks_show()
returns that byte count, configfs warns and returns -EIO because
the count exceeds the 4096-byte limit for normal attributes.

This patch limits the length returned by nullb_device_badblocks_show()
to SZ_4K so userspace can read the first 4096 bytes of a longer
list instead of getting -EIO. Truncation at this boundary is
expected and may leave the last output line incomplete.

Fixes: 2f54a613c942 ("nullb: badbblocks support")
Cc: <stable@vger.kernel.org> # 4.14+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/block/null_blk/main.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d3eef8d3bc46..f1444bc9f18e 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -531,12 +531,14 @@ static ssize_t nullb_device_power_store(struct config_item *item,
 CONFIGFS_ATTR(nullb_device_, power);
 
 static ssize_t nullb_device_badblocks_show(struct config_item *item, char *page)
 {
 	struct nullb_device *t_dev = to_nullb_device(item);
+	ssize_t len;
 
-	return badblocks_show(&t_dev->badblocks, page, 0);
+	len = badblocks_show(&t_dev->badblocks, page, 0);
+	return min_t(ssize_t, len, SZ_4K);
 }
 
 static ssize_t nullb_device_badblocks_store(struct config_item *item,
 				     const char *page, size_t count)
 {
-- 
2.47.3

