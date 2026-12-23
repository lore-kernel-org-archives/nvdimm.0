Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045337;
	b=wRzh0k4QS2CQiL6mx3Hzufqw0aAtAzQR9A3zxSO0LgcxYM3+Ve/vWLhDb1eht+mEMA1d
	 PFOc00L5VwAc8DWfLqGB5VbZ0TX7JAGxyscsd0tSfO1MPMu68lsGfUDP7TwAYJQOtKlWH
	 bnqlJ/oEmuIOnlQlsZPfgH+lVv2fU4IYxb0bbUXVSJYvlM6XE7KgnIDWN0dlyzpKHH8LO
	 7lB4sslkojFTDLBUMUIlKEzRVgEvPWvxk6Z7BNixfDxB8vHw7DLYtqQ3+QmIKIjx9WOHg
	 8Epg/YTdZ9jRANr1wv5CRRROn0S+R/WIWxej+eI8oItpHJsVnAGDtDK8DyEAd8Y822A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EkIJSS9MOyGTJ2pGx8IH+F935UnxZxGi7XDyi0v6/Vk=;
	b=e0dUE4skvcq7jqG6BvCFjg388wvLV2m0cnORnYpaavd2r/9LWkZy+7OuLfvG8HN6YL7s
	 3plfaQ/dIXum4xG+KpgPr8X5cCpNOJSxaVDvAGK5j5y+7z7jAs5qUEKUJYYZ7EpUwGwMF
	 mPA9WISQmzN4E29nFNFqWvfDOkaFTRDAeVk7B0VbD1H/QS1nkSleXK6hAqG3s2FNGpWPv
	 EnDm0rG++MNahRcWTWw2+6FD+dqV6Wa+qiN4GNNQlN+16JaMtz+gLW9870dgkfM1q6bmr
	 jFZAlhVTeMvLac/s1TqpgCbXk7yThnC+MUOPUz9vihxldUv+xPzFcp6TEwFxfA9Hzyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH5YcUm1;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B39606A31F
	for <nvdimm@lists.linux.dev>; Wed, 23 Dec 2026 17:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH5YcUm1
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso456173c88.0
        for <nvdimm@lists.linux.dev>; Wed, 23 Dec 2026 09:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045336; x=1798650136; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EkIJSS9MOyGTJ2pGx8IH+F935UnxZxGi7XDyi0v6/Vk=;
        b=kH5YcUm1s9FCUkgDl22DkIBSz6sJMPEOWux2OVjXyVJZf8S7TUkkXfAMg1DRSoX9x8
         0NzxsYMKtPrkFRKVxGnrCS2VomPjU6lXIG8gGUjkrNx1+BRc1wrPhMmn23ya114qGDUA
         0MkHp9mFKWK9qlEGBwuKL98sffNKEn49Z9AetbbPHBdOPUbig5BebgzAJpPcLLgef1ys
         S2/rO9gkYZZc5z4VkLDkbQJs/xx/orSaECD3jCkTc64QwwGel7Vvkwt31CcdECp+8CXB
         IJnW/+edHQ4GL96j6JuW2PHNloISzDBlFydHVC0/eqkPUeDGvbRfIV8P7u0iMpPZ7r/9
         3u3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045336; x=1798650136;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkIJSS9MOyGTJ2pGx8IH+F935UnxZxGi7XDyi0v6/Vk=;
        b=mI/akUg9DWZPVR5tgYT/PMjAnwW9a6Vv9j5cBUAnKlB1qYtmdv85qMNXOUHB+ExNqp
         2yIQWxqu5PBN2ffk6UQlKt2SxMadAZ81xEq8kRXqaAe/vxvLjXczVElIycRpw3mQwJSE
         SBld+8YjvhPx7csMze8CtqLLzR0afD4J9lfnNAAjPDbkL6kgsFIVrOHoVUz5q38g6A0Q
         EVhi0g106tGonzv+DAJmVndn0SPQFwklEDmPkLAQJ0UEqeEIespDbym0JdURElE/1bTU
         n/3B96jKeQfeW8Kwb+gF6CCV6iRdkcoUFhGNEsKGlpBGqzD3V+oyswurKBUR5eJV4T3T
         uZqw==
X-Forwarded-Encrypted: i=1; AL+hErHXkJqZGBxA+Rt1ZC2mKNntvKRzsADNopJfn8hmN+L0gnC73YOhGvYdhGayPEBtR6jTXV0qwhg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHWKGFwimOo1uEXjxy+d7kCaTN60ExAWicaIfV89AhCHeg3Va8J
	/1HRPQXov9i/T3MLkL5RnNxfB673l3+9HQxrT/8VqGh6Y6NFrzXrjDc+
X-Gm-Gg: AZFdTZfzZXV6/LcWpzYveVWd7w2Irs1XspBUOIHFD666RN00TLc6xYdIUsMcEFT2j93
	uFsxaBmeax+RAlQIf78oydcr5bk8lugfp8XDXMxULh8t/YpfROSrca+mUJdqjrLilu+13C0PzkQ
	d+aPuZ//a7Q6yV29Czi6qIq9YPNIGxyhXmLCFKYuk8UZzrfZElBPA0+uJMJ9JIt73jIBAK3ZwEo
	88KQoCi1cNjS8xG9LUbSUOzCJ/9aIkUkfRXWQ17knK5h28BqiDanFv9IIfBYJqKLD/087cP5hbn
	JS5m7NA2ap5W8Ed0VzclVsGfgJuFdfzt+2kJdEW4255mBex9CrKg5M7plAy4HSqc/lbw3tvfwa9
	+kYjvmIf0krvvPw83UtrApoPlfx2ZAa9otaM5bs3FjoKW7KgD3zScDp4TE29TFqLZA1F8fRq3Ur
	V7Ek56Q/Bdl6ghfwhVsys3jgiMLtacsw53pzzMQQ9bBcY2Ja6lribkvT8OasimbqWTX5qKOARHw
	qOi86VZ+Fbbmn+MMWqjOg5aTHvaJ38eucqstEBdUuWGlUDo6j0XFWOnsCmhnfFZiNLAUA27ihVK
	VhqB0jtYIssz79OYPGTuH5LCWtZKTqfFrU9FOmptTwXys4PB9ljRLqRE0DOkU/H3YUHwm5b44HE
	HC1twyttr8zKqessm7P27/XmNWxHpC+2f4GMC
X-Received: by 2002:a05:7022:b186:10b0:1b7:7637:2513 with SMTP id a92af1059eb24-1c9b818857cmr5863874c88.13.1798045336522;
        Wed, 23 Dec 2026 09:02:16 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm43745121c88.5.2026.12.23.09.02.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:16 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	fuse-devel@lists.linux.dev
Cc: Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	John Groves <jgroves@micron.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 01:02:11 +0800
Message-ID: <20261223170211.76356-1-zhuruofan.zrf@alibaba-inc.com>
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
with MF_MEM_PRE_REMOVE.  fuse_dax_notify_failure() only records
dax_error, while the vmemmap pages backing the device are freed.  DAX
entries left in an extent-map inode's address_space are invalidated
later from fuse_evict_inode() via dax_break_layout_final(), which walks
them with dax_to_folio()/pfn_to_page() and faults on the released
vmemmap.

Add dax_zap_mapping_range() to drop DAX entries without dereferencing
their pages.  Keep DAX backings referenced on the inode after the last
passthrough open until eviction so that fuse_evict_inode() can check
whether the backing's dax device is still alive.  If it is not, use
dax_zap_mapping_range() instead of dax_break_layout_final().  New faults
and I/O are already rejected via dax_error.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/dax.c            | 33 +++++++++++++++++++++++++++++++++
 fs/fuse/ext_map.c   | 32 ++++++++++++++++++++++++++++++++
 fs/fuse/fuse_i.h    |  6 ++++++
 fs/fuse/inode.c     |  9 +++++++--
 fs/fuse/iomode.c    | 12 +++++++++++-
 include/linux/dax.h |  7 +++++++
 6 files changed, 96 insertions(+), 3 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..259c895 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -945,6 +945,39 @@ void dax_delete_mapping_range(struct address_space *mapping,
 }
 EXPORT_SYMBOL_GPL(dax_delete_mapping_range);
 
+/*
+ * Remove DAX entries from @mapping without dereferencing the pages they
+ * point to.  This is used when the backing dax device has already been
+ * torn down and its vmemmap may no longer be valid.
+ */
+void dax_zap_mapping_range(struct address_space *mapping,
+			   loff_t start, loff_t end)
+{
+	void *entry;
+	pgoff_t start_idx = start >> PAGE_SHIFT;
+	pgoff_t end_idx;
+	XA_STATE(xas, &mapping->i_pages, start_idx);
+
+	if (end == LLONG_MAX)
+		end_idx = ULONG_MAX;
+	else
+		end_idx = end >> PAGE_SHIFT;
+
+	xas_lock_irq(&xas);
+	xas_for_each(&xas, entry, end_idx) {
+		if (!xa_is_value(entry))
+			continue;
+		entry = wait_entry_unlocked_exclusive(&xas, entry);
+		if (!entry)
+			continue;
+		xas_store(&xas, NULL);
+		mapping->nrpages -= 1UL << dax_entry_order(entry);
+		put_unlocked_entry(&xas, entry, WAKE_ALL);
+	}
+	xas_unlock_irq(&xas);
+}
+EXPORT_SYMBOL_GPL(dax_zap_mapping_range);
+
 static int wait_page_idle(struct page *page,
 			void (cb)(struct inode *),
 			struct inode *inode)
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..03b2e4f 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -327,6 +327,38 @@ bool fuse_ext_map_is_dax(struct fuse_backing *fb)
 	return fb->extents[0].backing->type == FUSE_BACKING_DAXDEV;
 }
 
+bool fuse_backing_has_dead_dax(struct fuse_backing *fb)
+{
+	unsigned int i;
+	bool dead = false;
+	int id;
+
+	if (!fb)
+		return false;
+
+	id = dax_read_lock();
+	switch (fb->type) {
+	case FUSE_BACKING_DAXDEV:
+		dead = !dax_alive(fb->dax_dev);
+		break;
+	case FUSE_BACKING_EXTMAP:
+		for (i = 0; i < fb->nr_extents; i++) {
+			struct fuse_backing *ext_fb = fb->extents[i].backing;
+
+			if (!dax_alive(ext_fb->dax_dev)) {
+				dead = true;
+				break;
+			}
+		}
+		break;
+	default:
+		break;
+	}
+	dax_read_unlock(id);
+
+	return dead;
+}
+
 int fuse_ext_map_populate(struct fuse_conn *fc, struct fuse_notify_backing_map_out *arg,
 			  struct fuse_extent *ext)
 {
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index f2acbe4..8098834 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -1347,11 +1347,17 @@ void fuse_file_release(struct inode *inode, struct fuse_file *ff,
 /* backing.c */
 #ifdef CONFIG_FUSE_PASSTHROUGH
 void fuse_backing_put(struct fuse_backing *fb);
+bool fuse_backing_has_dead_dax(struct fuse_backing *fb);
 #else
 
 static inline void fuse_backing_put(struct fuse_backing *fb)
 {
 }
+
+static inline bool fuse_backing_has_dead_dax(struct fuse_backing *fb)
+{
+	return false;
+}
 #endif
 
 struct fuse_backing *fuse_backing_lookup(struct fuse_conn *fc, u64 backing_id);
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 98af2bb..f9a0023 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -146,8 +146,13 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_is_dirty(inode, false));
 
-	if (IS_DAX(inode))
-		dax_break_layout_final(inode);
+	if (IS_DAX(inode)) {
+		if (FUSE_IS_EXTMAP_DAX(inode) &&
+		    fuse_backing_has_dead_dax(fuse_inode_backing(fi)))
+			dax_zap_mapping_range(inode->i_mapping, 0, LLONG_MAX);
+		else
+			dax_break_layout_final(inode);
+	}
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index a571d54..6e99daa 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -134,7 +134,17 @@ void fuse_inode_uncached_io_end(struct fuse_inode *fi)
 	fi->iocachectr++;
 	if (!fi->iocachectr) {
 		wake_up(&fi->direct_io_waitq);
-		oldfb = fuse_inode_backing_set(fi, NULL);
+		oldfb = fuse_inode_backing(fi);
+		/*
+		 * Keep DAX backings pinned until inode eviction so
+		 * fuse_evict_inode() can check whether the dax device was
+		 * torn down before touching DAX entries.
+		 */
+		if (oldfb && (!IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) ||
+			      !fuse_backing_is_dax(oldfb)))
+			oldfb = fuse_inode_backing_set(fi, NULL);
+		else
+			oldfb = NULL;
 	}
 	spin_unlock(&fi->lock);
 	if (oldfb)
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e..381e08b 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -233,6 +233,11 @@ static inline int __must_check dax_break_layout(struct inode *inode,
 static inline void dax_break_layout_final(struct inode *inode)
 {
 }
+
+static inline void dax_zap_mapping_range(struct address_space *mapping,
+					 loff_t start, loff_t end)
+{
+}
 #endif
 
 bool dax_alive(struct dax_device *dax_dev);
@@ -260,6 +265,8 @@ vm_fault_t dax_finish_sync_fault(struct vm_fault *vmf,
 int dax_delete_mapping_entry(struct address_space *mapping, pgoff_t index);
 void dax_delete_mapping_range(struct address_space *mapping,
 				loff_t start, loff_t end);
+void dax_zap_mapping_range(struct address_space *mapping,
+			   loff_t start, loff_t end);
 int dax_invalidate_mapping_entry_sync(struct address_space *mapping,
 				      pgoff_t index);
 int __must_check dax_break_layout(struct inode *inode, loff_t start,
-- 
2.50.1 (Apple Git-155)

