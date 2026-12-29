Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551326;
	b=puhnpeQsfeMAFu7p/X2EWiAD2zr1lsHlyzl4HHD4wKIvlZ/OZbyK/zfB+iC9JZ+JvcNu
	 litB6O02icZhrerWc380Ryiiz5WNf5lJ7pLVEana9EayliKmLEo33X7LhjoI2/gIIR3p4
	 ORXCwGvfgAES5zhBoYGbXuKw139k4kakn0C1dmTZtf6FeDag6rolMSpbbvNhX8D0Dy7L1
	 U6y9PAZ+h8xmHyUB+5z3pme/9tXY9CSk/NlNZ66opnKkbfoJQlt7jMhvvMwBxQZlM+DSf
	 ZRLYL32/1OYqyNG671AlmHuDy7pKQFe4bReUbK1ZXD0BELZCz6EuJ96kbEPxmenDmzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551326;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=uBWojy1izsJxJRJVPdelWncHLy31loogZaZJlTnyBQk=;
	b=l1NI2P70d9MsLEQcjxM+gYyhksisoaTkff0xCQpyEoqs7hM/K/dATreBjuuIeI7Q/0YC
	 gWtNg/yUg5zvo9DIz2Pf4NE9tFZvPp6/HqMC2QvwJOKXhl+6Sr0o+SQnqX/QKDCg0qZoC
	 AWGNEC3HHcyWSDhTOo86imVh2OBEuLFeMlUEem1LNqhXQVyE5x63QLa9gNQMjiX96prlU
	 Ch6iwBIVjlBaVDMsgD7IrfjUKt9YRsoEjUullzAwcR3jDra+/majGf2i12ukLOqTtgy/i
	 wDYHQI7TxzDp34s9eEIHiua98c2k1/o6dtAKb7EdJ0Ro6gJkvuqS6mWgdjkV4x/tZPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F72606A6AE;
	Tue, 29 Dec 2026 13:35:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D2AD1F000DA;
	Tue, 29 Dec 2026 13:35:22 +0000 (UTC)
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
Subject: [PATCH 23/25] pmem: fix DAX recovery stride when badblock starts before the request
Date: Tue, 29 Dec 2026 21:33:41 +0800
Message-ID: <20261229133343.253158-24-colyli@fygo.io>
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

This patch returns 1 before the subtraction when first_bad <= sector.
Otherwise, the distance is positive and PAGE_ALIGN() rounds it up to
at least one page. Return actual_nr directly and remove the redundant
fallback for a zero page count.

Fixes: f42e8e5088b9 ("pmem: implement pmem_recovery_write()")
Cc: <stable@vger.kernel.org> # 5.19+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/nvdimm/pmem.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/nvdimm/pmem.c b/drivers/nvdimm/pmem.c
index d7e161e10671..9a23ec8ab97d 100644
--- a/drivers/nvdimm/pmem.c
+++ b/drivers/nvdimm/pmem.c
@@ -276,21 +276,25 @@ __weak long __pmem_direct_access(struct pmem_device *pmem, pgoff_t pgoff,
 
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
+		if (first_bad <= sector)
+			return 1;
+
 		actual_nr = PHYS_PFN(
 			PAGE_ALIGN((first_bad - sector) << SECTOR_SHIFT));
 		dev_dbg(pmem->bb.dev, "start sector(%llu), nr_pages(%ld), first_bad(%llu), actual_nr(%ld)\n",
 				sector, nr_pages, first_bad, actual_nr);
-		if (actual_nr)
-			return actual_nr;
-		return 1;
+		return actual_nr;
 	}
 
 	/*
 	 * If badblocks are present but not in the range, limit known good range
 	 * to the requested range.
-- 
2.47.3

