Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827201;
	b=GjNJT72FmVtIlaD9mRZnywQuDeAFMLt+BSxo0WINhtu6JFSo649RgzFhvUCz9D8gmrih
	 dFE//San/QWpfMgoy9cpslrm6ymWjIXsK8xXW7SVFi/0wE6GQt7umnNZm96u/0wGZTwFV
	 XLFjQTIGORFQithFWTU4Hym2SK/0jqJy4VKKiM/eI771BIhFEXZOYd8RZF9B10tR6n7S7
	 VLL9mbwHOzNX5OtF3O0G4Y10OHDUhENDlbHnC1py98vWsHInNT0MRVCNM1cHMJ1F1MdRv
	 9Dyizge+cQij5bpg+qfh+Z0XK4EXVMs9fs4EyeYnu8JY5rD5dU0ZIRrnSrhWtU32d9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827201;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=gKuOUH9NmsLVqIDHsY/TMYQXI5E6VFLLA+z+zWg1Mb0=;
	b=lZ1Bpxb1sIvj0XmqIEQaI5PzzhV8vGJn760F3PiXb1uS3c/JLHCx9oc8Rh7Xjdw9fHJ3
	 D5Hdm3t9zh8e2pCMoi61w10Wa9V35X3G7mDJPwY1eW6pqXzizEzx4bWdF2Xb8EaArAzoe
	 Ka83VGq/+ch+RG/YaxvtCaQ70PyvPLMJNqzrAIE1PqN/3cwzPcLDRAw3mI3ok5bTFr/QW
	 aGJ4lVfdfLGI+C8DIsZOtTu7ztflz5WoeQCGI+OQ1mWVYglpmk0JwXlJ/9Anc/ZO29fO3
	 8BXz9Gib3QQB98+BbEeVUwjFIvPZmqm6P/6joywriq8KtKBZQoPzMSzI5s6kYLW5Alw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C24606A6AD;
	Fri,  1 Jan 2027 18:13:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1441F1F000CA;
	Fri,  1 Jan 2027 18:13:18 +0000 (UTC)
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
Subject: [PATCH v2 30/32] pmem: fix DAX recovery stride around poisoned pages
Date: Sat,  2 Jan 2027 02:11:39 +0800
Message-ID: <20270101181141.463524-31-colyli@fygo.io>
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

When a DAX recovery write starts inside a bad range, recovery should
proceed one page at a time because firmware may not reliably clear
poison for large requests.

__pmem_direct_access() calculates the recovery stride from the
distance to the first bad sector. Since badblocks_check() reports
the entire first overlapping bad range, first_bad can be less than
sector, causing the unsigned subtraction first_bad - sector to
underflow.

If the bad range starts at least one page before the request, the
underflow can produce a bogus huge page count. As a result, the
clear-poison request may span multiple pages instead of one,
causing the DAX recovery write to fail.

Even when first_bad is greater than sector, PAGE_ALIGN() rounds the
distance up and includes the first poisoned page if the bad range
starts partway through it. For example, with 4 KiB pages, a write
starting at sector 0 with the first bad sector at 18 would try to
clear poison on three pages, although the first two are healthy.

Return 1 before the subtraction when first_bad <= sector. Otherwise,
use PHYS_PFN() directly to count only complete pages before the first
bad sector. Keep the one-page fallback when the first page contains
poison.

Fixes: f42e8e5088b9 ("pmem: implement pmem_recovery_write()")
Cc: <stable@vger.kernel.org> # 5.19+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/nvdimm/pmem.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/nvdimm/pmem.c b/drivers/nvdimm/pmem.c
index d7e161e10671..a2de69a827f8 100644
--- a/drivers/nvdimm/pmem.c
+++ b/drivers/nvdimm/pmem.c
@@ -276,16 +276,21 @@ __weak long __pmem_direct_access(struct pmem_device *pmem, pgoff_t pgoff,
 
 		if (mode != DAX_RECOVERY_WRITE)
 			return -EHWPOISON;
 
 		/*
-		 * Set the recovery stride is set to kernel page size because
-		 * the underlying driver and firmware clear poison functions
-		 * don't appear to handle large chunk(such as 2MiB) reliably.
+		 * Limit recovery to a kernel page. Firmware clear-poison paths
+		 * are not reliable for large chunks (e.g. 2MiB).
+		 * badblocks_check() reports the entire overlapping bad
+		 * range, which may start before @sector. In this case
+		 * the request already starts inside the bad range, so
+		 * recover one page.
 		 */
-		actual_nr = PHYS_PFN(
-			PAGE_ALIGN((first_bad - sector) << SECTOR_SHIFT));
+		if (first_bad <= sector)
+			return 1;
+
+		actual_nr = PHYS_PFN((first_bad - sector) << SECTOR_SHIFT);
 		dev_dbg(pmem->bb.dev, "start sector(%llu), nr_pages(%ld), first_bad(%llu), actual_nr(%ld)\n",
 				sector, nr_pages, first_bad, actual_nr);
 		if (actual_nr)
 			return actual_nr;
 		return 1;
-- 
2.47.3

