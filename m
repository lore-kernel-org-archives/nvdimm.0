Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551255;
	b=dWXESdTFn7eWYdc7oiw9zWgRHJIulK/NqVUWkLGLbdUuKxiBBbqop9HA5cZUM0CxK1L/
	 hmAW08f73mych9NIRzRA11Y+/EZIR00yBT9iUnxwATHZQeWlvB11v8DfQBxB6uZ/M7pTz
	 SA0QmkTpoICWLJlHQcgj02v76XjH5wr6iKf5p9rkExU+q6lljlNI3xEaGR7oKvimB4854
	 u+mm3KEGF1S7AZ3wsaID2ZDOmGo7vK4cx3fqWZBPx1A64UoT6xDpV7+GyrORYz5WTBKAE
	 ApcsPVqHcyaPvjmfAZkc631BkhezaQl5gbEUvAxN7naYc2S7sWgkMECq32PePMmr9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551255;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=BgOo4MHL4ZexxnKmzdac325pmhxRFocgRy9uS8Uxk6w=;
	b=vnJii5E5ZkUZt2ssMsiJ4Zd2/KwdxygpZ5BnAJ8Bu8IdWztxYce2RyyEVZN6jd/RHK0M
	 QKsrQa2zQwvHD41ZJs4xzjE5+MOUaBd7rwZjhjvMe1UIB1WN1FEo294hmrnKUdO1yDT9F
	 nPNoW12xxHjyDzJswAvOMcHNzsBNTRW8H51eSV0eb+j5ZPoWQ4zY+NPnecQ6Ejdm0uF9b
	 df8zK4muNhXXIK6/O1XHWh8Lw4sijs5hbPdITVX4TWcIFitilguqvBHYiaSRaQJ+Nu74t
	 CUBJWKeXiPjQZ/P3HdvT1PtUBFTgL/Eqy4jhKAu8+PFwhucM4tufkmffjYYKliK0VYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE63606A685;
	Tue, 29 Dec 2026 13:34:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82DA1F000E4;
	Tue, 29 Dec 2026 13:34:11 +0000 (UTC)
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
Subject: [PATCH 06/25] badblocks: fix sector length truncation in badblocks_store()
Date: Tue, 29 Dec 2026 21:33:24 +0800
Message-ID: <20261229133343.253158-7-colyli@fygo.io>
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
warnings about integer truncation. Since the kernel's unsigned
conversion rejects negative input, only zero needs an explicit check.

Fixes: 16c791a5af3e ("md/bad-block-log: add sysfs interface for accessing bad-block-log.")
Cc: <stable@vger.kernel.org> # 3.1+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 block/badblocks.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 142c56bd4169..d30202ee5c44 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -1496,20 +1496,22 @@ EXPORT_SYMBOL_GPL(badblocks_show);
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
+		if (length == 0)
 			return -EINVAL;
 		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.47.3

