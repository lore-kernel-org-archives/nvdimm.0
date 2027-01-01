Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827128;
	b=o7drI5rwsgunklrLWe7sYYl/O7wrte8BCKlRpErGnu679PV1DOHXw/1pczOKTRbkwqk2
	 F3oO+eggyZ9/YxwZTnLM0XX0cxTEenzji/sjnqv+T7pU2cN+hRpyLDFba/EWSCKdYKPjy
	 MHxun697+GWEfps2kMOUa6EuY1wZFXHlr2LNr6eTvn0yEZ9499eHCgaLZbgbB+tYHLuY0
	 cJLrVC9QwiTrxrxkM5hq2qHwh7HnXdKSg/x3AZUEIf7fRQUu8zeFfXc5ukJ7ijg7vmrt2
	 MRTSRY2fAUrcQlgxacXlfp84NhAEgArJfe4LmspS2OZ8yP4ZIkIhJhYVMo8ITtd01Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827128;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=StR+gPbOzivzj+m9fdN1i6w5WEI7KwLIv3P/+7YfXHc=;
	b=smPGxw3eBMCatq54+hRf+rc948ejdnFlM4FA+AomIklbVMrbR6iCxEB1gxv1q1vLg+Vz
	 4U002twHxqyRihKEc5jaHP0uaBYOtShsoTdX2GkDP3m3fq7ePFLVnh9s3zAdTfRWufgy/
	 YNZzN7DD40mnLZ+fKCP+RJ71jenhZmAdaGzRX/iYscJYihDpZ4dQkUFWd+2fTIXBkw9FU
	 JyRUTPzUbksoACP6ZeTxFTw/wyZofSSWv/Y/ZqCC1gS/I1WeXNn1bDoEIknzfq6qVeiZR
	 siNJeeCycwYSERVYBtA48Muf5ukYarqY1L1zPzKJg7xsP1ek86wBS7WzYxOWjB+owbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94819606A31F;
	Fri,  1 Jan 2027 18:12:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0E81F000C4;
	Fri,  1 Jan 2027 18:12:05 +0000 (UTC)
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
Subject: [PATCH v2 07/32] badblocks: fix sector length truncation in badblocks_store()
Date: Sat,  2 Jan 2027 02:11:16 +0800
Message-ID: <20270101181141.463524-8-colyli@fygo.io>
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

badblocks_store() parses the starting sector as an unsigned long long
but the sector count as a signed int. Although a single record in the
badblocks table covers at most 512 blocks, the corresponding sector
count can exceed INT_MAX depending on the block size.

For example, with bb->shift set to 23, a range of 512 blocks covers
4294967296 sectors. Parsing this count as a signed int truncates it
to zero, so badblocks_store() rejects the request with -EINVAL.
Other counts can be silently truncated. Writing "2055 4294967299"
to bad_blocks passes a length of only 3 sectors to badblocks_set().

This is unlikely to affect typical systems, since a single request
would have to cover at least 1 TiB to exceed INT_MAX sectors.

This patch uses sector_t for the sector count and parses it with
%llu so that badblocks_store() can read back the full sector counts
reported by badblocks_show(). This also helps avoid static analysis
warnings about integer truncation.

Limit the sector count to the range 1 through ULLONG_MAX - 1.
The kernel's sscanf() stores ULLONG_MAX for an overflowing %llu
field. When the starting sector is zero, adding that count does
not overflow, so a range check alone would miss the invalid input.

When backporting this patch to kernels where sscanf() wraps on
%llu overflow, first backport commit 6e30111dbb40 ("lib: fix
_parse_integer_limit() to handle overflow").

When backporting this patch to kernels earlier than v6.15,
also backport commit d301f164c3fb ("badblocks: use sector_t
instead of int to avoid truncation of badblocks length") if
it is not already present.

Fixes: 16c791a5af3e ("md/bad-block-log: add sysfs interface for accessing bad-block-log.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 8203303d3132..9be5d51a27f2 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1546,20 +1546,27 @@ EXPORT_SYMBOL_GPL(badblocks_show);
  */
 ssize_t badblocks_store(struct badblocks *bb, const char *page, size_t len,
 			int unack)
 {
 	unsigned long long sector;
-	int length;
+	sector_t length;
 	char newline;
+	int fields;
 
-	switch (sscanf(page, "%llu %d%c", &sector, &length, &newline)) {
+	fields = sscanf(page, "%llu %llu%c", &sector, &length, &newline);
+	switch (fields) {
 	case 3:
 		if (newline != '\n')
 			return -EINVAL;
 		fallthrough;
 	case 2:
-		if (length <= 0)
+		/*
+		 * sscanf() stores ULLONG_MAX when %llu overflows.
+		 * Reject it here because adding it to a starting
+		 * sector of zero does not overflow.
+		 */
+		if (length == 0 || length > (ULLONG_MAX - 1))
 			return -EINVAL;
 		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.47.3

