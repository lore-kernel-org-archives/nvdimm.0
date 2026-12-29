Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551322;
	b=m7AOJsHAkXoJIXUiSe80GKKQ+gS18w5qV7VDJgkMjiOVTg6e/r966Rapggn7UJdGESXm
	 6/V+HikafRDU5BWJm4se0PuxmyHldd8CeKXkBddeauG27REvqB0c4R3jVOfNG8Lnd3BXc
	 wXrpUUX5U3urROa0QzXE//3MlUN7MVZ9D/4S3rPYUsGRs2DGhI3LOdc4eNThsgFlcdctR
	 9bfn3mApqJ1N9aWfcehqakCIIAFmOE4g3S/pL8tYcHy6jb8I660ZIfsSCS7CnLjyj6RRu
	 nxRFq1ni4ChuqsyL+cSXFdRO+qoMs87+fSgyE8KcwXYmitac+uPwCe/l30aePsNZEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551322;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=OQyyMKpULz3o0YwvlRnsgyZPoFn8Ltokimy8izIvyt8=;
	b=O3CPNe/OlyjSoahi+D8Pkm1i/bfHRhSYN1wzCd+eaYHsok7jn4fvH/8Nh/Z8tAVtB8JL
	 6eLo8tW+Rf0npYx21aoK05rUmHlKinTLK3vmJqokyDOAzU+qGgluIpYKc3kEyPijyd+GL
	 W5U9MP8aU+xivisT+ngQQfCwSLw4snqBNUga3ulyOeWHiOJXYE3/soOk3K04z4ymdJbM5
	 3dybxM0R8QqfZsxMTBqGS/mu/m4qPS7CuL+9GZBlJF/9hmeEJ6ObNZv5yZdVzic8+JTe/
	 H2ZBJVJI+aqMx/1SHzMXHicGsB6qHR5e0b5Z/jRKmrYZkysjT3JNLJzcUQcNHyFDwgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0420606A6B4;
	Tue, 29 Dec 2026 13:35:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017D21F000DB;
	Tue, 29 Dec 2026 13:35:18 +0000 (UTC)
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
Subject: [PATCH 22/25] null_blk: avoid spurious -EIO when reading badblocks via configfs
Date: Tue, 29 Dec 2026 21:33:40 +0800
Message-ID: <20261229133343.253158-23-colyli@fygo.io>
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

