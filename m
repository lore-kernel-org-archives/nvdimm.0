Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079638;
	b=N3FOp9VHL1bRtG7mSWEJ+B9oaORmHOx7BPTu2w3TGH6eEpbSDvXd/NCG5VbPUhnKzuza
	 wIOr560VnpLc6GVX3o62ZItYB+8n1ndyiCL7uG+J7xeDwN0NDgNN7XWCgWafRREy/2u13
	 HFp7dPMkCQg76iICsv9EVmrlImuqihEFYOHArFJyqGzFtKQ7F+byINsqhA7D5IFhmn4Bb
	 3KlNoCUn949ORY2LviYmyzFrGFQOcUS9Yi6nhshgoD3SgxxOgqTYsgMcQJRa23S7mXlFV
	 z7wSUzC5yHTSsuFlraPIVy7WyfG450/1wXOGBp1OVry1mQQFFoDPG/h5LRY+gLR8PJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eWsKD+R69z0aQYoKoo3nyfcC24crfY9XPJesgOX8UFk=;
	b=AksbkeHKySNEcrO0AgH3qdjlMHciW7NvSprj+jCeSog8NDJyKmonXfX7U6uAFQ8X+4vr
	 ze2RsqFqsLVEMHqsjlh0jOrab5WB/sE4gKo45zFGvZ1ISyLiJCIpT74vhOEON25rEanep
	 PPIP3p/1DLjKKmtlMQN8Ob5EC4Di9s0Vmb/Z/Kb5ybDpOtGYmblHn8NjgDEVBVUjscbRr
	 Cb8JTgacZIddtyFHMFt5CIEGKx8XeKMTK2LXc7oZ6rwLXqPguwp1UAMfPR96OmL8fAiXY
	 k2zYd5fJjHnHTtEa5FnEvXXEpqmRLjTtC495+pNMJtFbeXGM9aQbx3QNU66ZLgqEylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTqFtfNH;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C231606A336
	for <nvdimm@lists.linux.dev>; Thu, 24 Dec 2026 02:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C231606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTqFtfNH
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so3822499eec.0
        for <nvdimm@lists.linux.dev>; Wed, 23 Dec 2026 18:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079637; x=1798684437; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eWsKD+R69z0aQYoKoo3nyfcC24crfY9XPJesgOX8UFk=;
        b=eTqFtfNHw5jDueqfgM9Tqs1hDrLPIeS1AElnGHdg3RviOBF3Xu22IzH0/hntmUBPif
         EOS14HuqBJUO5q+CucVHqznO+UlkNPum2gtLFuMZMxI49kN4uGRg+8n5c3qgfCuDXGsT
         wk3IttEadE9pkHed7jbES9eXmWdwp//J1P8do21z1kqxHLR55+PflceifNOY2VkKMC6V
         CoiEzYlb8VI0QiYSUCU5BMUw4JDLfeyGf6s6CQKaloIDPAHoUPHrXerHScU4nx0xb2hd
         YKlPGkvgxaCXv0mKvWyHruRv57CiRKJJ29EijDxKYWfIlAscP69b3tpR7/3OEndbCHtG
         aTWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079637; x=1798684437;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eWsKD+R69z0aQYoKoo3nyfcC24crfY9XPJesgOX8UFk=;
        b=A5yDza5E0FeaDajKVuZdo8zmei8L06+X3eK0GajqrQYGjbi4DeMmupmglxn/OyAdnw
         XOykBAMi2CVmCFKmbn4NyAcIi5jo07gNtkchqGk/1yRHiFx/X6hPIZ1mMh5718vhd2q1
         7TisvW+PGaqhPWuTU5s/14KvGxZQyjACAFslfAdFDtEljDu4y8uIQCPrexddohe3o5rt
         +FaL9d/yL43fmTPf358p3FSZbJ/J5vw5uczsRNao99LT+MeV0DUQ8xU+wYQAOwpwPo7s
         MpyRaktt3wZQcsaXercrFGDQ2rL355lKSbhNt3j9rJmyN3aoRWvmChci+apA1vnIfzRc
         uHjA==
X-Forwarded-Encrypted: i=1; AL+hErH78k5JSx0BRpyQ4VNCIUw5lRE/OdZrdTvF9e9fSCXt0JK0rKDe+AjU5AyrqiYuX064Ol3maxE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHsV67Jtm3uU8NN9ZqRRj6T4kLyVHqcMeXhI/ReP7P5AelJnc5V
	PFeeV3SCodiQsBiT6LLaZsUM7ucaOiG6ZUswbf22OqfPNpgV7sBGqlvg
X-Gm-Gg: AZFdTZdbsT1hl+2rYbAkqTTUPxuesaw5Wp8n2mydo9MYbBvUjHgnVtAyGxZGIwtRS3y
	LEEryqXnszPoIw8A8eMYmfkyMM5Zx0oK34DK+/IBWtVSjMl1H7WgBRnPxnJb5JVcVFSzYzXCTSn
	wA3fR8dcgj/pxRwUCJbMyN6s4yOAQj3zFuL6HoR2eEYSqgLnmtbGObDDgtGF+VlK8Rwj4khGhtk
	TSRaz8i4SBhkbdJ8KizoHIWPSMiIJrvWrnkSDZfkj/9EsMSlqdQ/2/sCKeBKC23+CW1i0QTTk92
	Zt4m9Kz1h1l6uhyimWXvjBaVOEgxlLChDyjXNwxXaXuH9u/VI9yS0QQE7g+MqlKCIEJyAa0E+r4
	z4JEG2hJ+9BoptdPuClLaJ/5Of49B7e10Ox1nShCeMPLU4kVx1Y0zoQcErATpeEB8vCrGAFkjw2
	hFF8IFKV/cT5w6DxDVuOxheIKJGI7x1Cbn8oyvKbanKwQPV0dIyvVbgz1h2ltchJNXEmqUhKK4A
	n/U3c3CstxwvYeO8f50ZSHHw03PUscrA2hbm4xEx4F/ON5tMt7pQzCF9WLYHAh94Ev9kvbH54Rv
	eyjIIqYOs7q7KeE8UnOSQEZuoEGyrl6as7le5mkq34WQDvavYCU00A7+ZUhpucW8+pnovqqILQq
	lM8nUBYuK4N/tVWuHYmuKQ1CeW62ft6pUW6q/
X-Received: by 2002:a05:7300:1157:10b0:38d:1dbc:97ef with SMTP id 5a478bee46e88-38d1dbcad07mr687458eec.16.1798079637083;
        Wed, 23 Dec 2026 18:33:57 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm1352653eec.12.2026.12.23.18.33.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:33:56 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	fuse-devel@lists.linux.dev
Cc: Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	John Groves <jgroves@micron.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 10:33:52 +0800
Message-ID: <20261224023352.97985-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

When a fsdev DAX device is unbound, kill_dax() notifies the FUSE holder
with MF_MEM_PRE_REMOVE, while the vmemmap pages backing the device are
freed.  DAX entries left in an extent-map inode's address_space are
invalidated later from fuse_evict_inode() via dax_break_layout_final(),
which walks them with dax_to_folio()/pfn_to_page() and faults on the
released vmemmap.

Make dax_break_layout_final() take a live dev_pagemap reference before
dereferencing each DAX entry's folio.  The reference keeps the vmemmap
mapped while the page is inspected or waited for.  If the pagemap is gone
or starts dying, remove the stale entry without touching its page.  Each
entry is classified from its own page's pagemap, so cyclic extent maps
with a mix of live and dead devices only drop entries whose device is
gone, and a live device that reported a hardware memory error is still
disassociated normally.

Waiting for pinned pages uses a timeout and does not hold dax_srcu, so a
pinned page cannot block kill_dax()'s synchronize_srcu() for any DAX
device, and the pagemap reference is dropped as soon as the device starts
tearing down.  Annotate the concurrent FUSE dax_error accesses with
READ_ONCE() and WRITE_ONCE().

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/dax.c          | 107 +++++++++++++++++++++++++++++++++++++++-------
 fs/fuse/backing.c |   2 +-
 fs/fuse/ext_map.c |   2 +-
 3 files changed, 94 insertions(+), 17 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..41b0284 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -21,6 +21,7 @@
 #include <linux/vmstat.h>
 #include <linux/sizes.h>
 #include <linux/mmu_notifier.h>
+#include <linux/memremap.h>
 #include <linux/iomap.h>
 #include <linux/rmap.h>
 #include <linux/pgalloc.h>
@@ -953,11 +954,10 @@ static int wait_page_idle(struct page *page,
 				TASK_INTERRUPTIBLE, 0, 0, cb(inode));
 }
 
-static void wait_page_idle_uninterruptible(struct page *page,
-					struct inode *inode)
+static bool dax_page_idle_or_dying(struct page *page,
+				   struct dev_pagemap *pgmap)
 {
-	___wait_var_event(page, dax_page_is_idle(page),
-			TASK_UNINTERRUPTIBLE, 0, 0, schedule());
+	return dax_page_is_idle(page) || percpu_ref_is_dying(&pgmap->ref);
 }
 
 /*
@@ -995,24 +995,101 @@ int dax_break_layout(struct inode *inode, loff_t start, loff_t end,
 }
 EXPORT_SYMBOL_GPL(dax_break_layout);
 
+/*
+ * Remove all DAX entries from @mapping, waiting for pinned pages to become
+ * idle.
+ *
+ * A backing DAX device may have been torn down before the inode is evicted,
+ * in which case its vmemmap is gone and the pages must not be dereferenced.
+ * Take a live dev_pagemap reference before looking at a folio: that keeps
+ * the vmemmap alive, and entries whose pagemap is already dead or dying are
+ * removed without touching the page.
+ */
 void dax_break_layout_final(struct inode *inode)
 {
-	struct page *page;
+	struct address_space *mapping = inode->i_mapping;
+	pgoff_t index = 0;
 
-	if (!dax_mapping(inode->i_mapping))
+	if (!dax_mapping(mapping))
 		return;
 
-	do {
-		page = dax_layout_busy_page_range(inode->i_mapping, 0,
-						LLONG_MAX);
-		if (!page)
-			break;
+	unmap_mapping_pages(mapping, 0, 0, 0);
 
-		wait_page_idle_uninterruptible(page, inode);
-	} while (true);
+	for (;;) {
+		XA_STATE(xas, &mapping->i_pages, index);
+		struct page *busy_page = NULL;
+		struct dev_pagemap *busy_pgmap = NULL;
+		pgoff_t busy_index = 0;
+		unsigned int scanned = 0;
+		void *entry;
 
-	if (!page)
-		dax_delete_mapping_range(inode->i_mapping, 0, LLONG_MAX);
+		xas_lock_irq(&xas);
+		xas_for_each(&xas, entry, ULONG_MAX) {
+			struct dev_pagemap *pgmap = NULL;
+			struct folio *folio;
+			unsigned int order;
+
+			if (WARN_ON_ONCE(!xa_is_value(entry)))
+				continue;
+			entry = wait_entry_unlocked_exclusive(&xas, entry);
+			if (!entry)
+				continue;
+			order = dax_entry_order(entry);
+
+			if (!dax_is_zero_entry(entry) &&
+			    !dax_is_empty_entry(entry)) {
+				pgmap = get_dev_pagemap(dax_to_pfn(entry));
+				if (pgmap) {
+					folio = dax_to_folio(entry);
+					if (folio_ref_count(folio) -
+					    folio_mapcount(folio)) {
+						busy_page = &folio->page;
+						busy_pgmap = pgmap;
+						busy_index = xas.xa_index;
+						put_unlocked_entry(&xas, entry,
+								   WAKE_NEXT);
+						break;
+					}
+					dax_disassociate_entry(entry, mapping,
+							       true);
+				}
+				/*
+				 * If the pagemap is gone or dying, its pages may
+				 * already be unmapped: drop the stale entry without
+				 * dereferencing the page.
+				 */
+			}
+
+			xas_store(&xas, NULL);
+			mapping->nrpages -= 1UL << order;
+			put_unlocked_entry(&xas, entry, WAKE_ALL);
+			if (pgmap)
+				put_dev_pagemap(pgmap);
+
+			if (++scanned % XA_CHECK_SCHED)
+				continue;
+			xas_pause(&xas);
+			xas_unlock_irq(&xas);
+			cond_resched();
+			xas_lock_irq(&xas);
+		}
+		xas_unlock_irq(&xas);
+
+		if (!busy_page)
+			break;
+
+		/*
+		 * Do not hold dax_srcu while waiting: kill_dax() synchronizes the
+		 * global SRCU and must not block on a pinned page.  The pagemap
+		 * reference keeps the vmemmap mapped while we sleep; the timeout
+		 * lets us notice when the pagemap starts dying.
+		 */
+		wait_var_event_timeout(busy_page,
+				       dax_page_idle_or_dying(busy_page, busy_pgmap),
+				       HZ / 10);
+		put_dev_pagemap(busy_pgmap);
+		index = busy_index;
+	}
 }
 EXPORT_SYMBOL_GPL(dax_break_layout_final);
 
diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 7d01990..288234e 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -120,7 +120,7 @@ static int fuse_dax_notify_failure(struct dax_device *daxdev, u64 offset, u64 le
 
 	fb = dax_holder(daxdev);
 	if (fb)
-		fb->dax_error = true;
+		WRITE_ONCE(fb->dax_error, true);
 
 	return 0;
 }
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..25749a1 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -186,7 +186,7 @@ static int fuse_ext_map_iomap_begin(struct inode *inode, loff_t offset, loff_t l
 	if (WARN_ON(fie->backing->type != FUSE_BACKING_DAXDEV))
 		return fuse_EIO("wrong type backing for extent");
 
-	if (fie->backing->dax_error) {
+	if (READ_ONCE(fie->backing->dax_error)) {
 		fuse_make_bad(inode);
 		return fuse_EIO("dax error");
 	}
-- 
2.50.1 (Apple Git-155)

