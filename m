Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.125.139.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194966;
	b=E3nDI9xu/lHlScoYOYCQVzWZOeT+rhc7WqihlTGwRlgzEMQFzuC3JwIfWsFsb5Y/tbD2
	 op3+n+Ss+1bQaBtYUS4Q0s4S/MPxwI2NfFyaz3WpDqxITnee9XNX8xDXd5AvP74vOvHrK
	 F4ogfzbGwfe5lV/+v9VBj00YkUnU5ExCDdAmcABE/a0n8GgTpLvwt5kmhruljDRr8ly5t
	 98iJea3pYqZx9/ZFhDUwrCOCv4iO+zxtVqltTKCkPG2R/s85p4mpLiZ5GyG3mryPLPwsk
	 3xY4aE2n39aRkA32efq0BowuEhmiHGFTF55dCDwxwA3LABb27Z0y9Q6tqzgQeWITDeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194966;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HJWj5Q/xw9cKWKrjV38C5cprtYC8s4qnRW/maBft/Hk=;
	b=rHydnlZWznuN+Pfdp0y7B9ogHMcSMu6StCqgZR4dnomwViUbeYc3Tjsx6bGEjM3DsMe7
	 pO4eZ1sYa94h51jElzR/Ozv1pu9Oo39YIOmjpibD1M+3vZhu6nL8dLo7IUYR7DiqxGzO5
	 Lh06dJ5LeIH2fYIuMH7D6WQH9sPlbfbm8MCiJ7euAk2Cz3Pq7J8ONBw9SrpQUVcEIMPH7
	 OdPskFZaTd8ND4/l7LyYYp3HSSZbDBI/h3496OAloZV3U2q9ugsSKn5q2AV0ujY8rzQcS
	 FJWSVH8PKDsSg23Z3TrcsQRRQmWXryo/RoA6K38muRsMWiCSTjccQcBZuuGkWDpGImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sony.com;
	spf=fail smtp.mailfrom=sony.com;
	dkim=pass header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=s1jp header.b="aTRCe/DP";
	arc=none smtp.remote-ip=211.125.139.72
Received: from jpms-ob02-os7.noc.sony.co.jp (jpms-ob02-os7.noc.sony.co.jp [211.125.139.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EB1606A31A
	for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 10:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64EB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sony.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=sony.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=s1jp header.b=aTRCe/DP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=sony.com; s=s1jp; t=1798194965; x=1829730965;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HJWj5Q/xw9cKWKrjV38C5cprtYC8s4qnRW/maBft/Hk=;
  b=aTRCe/DPYLH74nyf+CzcXp/PaonPQtHSI+r82DbEpQO4+2Pwe0Wr0OQ2
   GCJy293fIUKxyE8OiFZLFWeancjT9K+H0/hEPApcR2ERwwB1az3RPKB7f
   KK2sGm2f5Oec8HW8ImKbz69R7PIdBuX8glDsiO9hdhuJ75xFyRW1vfjbp
   81tmpQKlSjasbzvTO87fOd/cUsBetI1vqdWLRfQlwMrnfPNObMfIl+3eb
   pVn0s+iAKHwd0f9wKVenX3BLeNpnC0GzD7jSM8ZqlG8ta3LHmcsN5XSYQ
   72IyIgSHpXS8t4IRzhitmjz84TWDdtU7SO5ocFDfcYeYTblBfDAjtsSiY
   Q==;
X-CSE-ConnectionGUID: kRtutpYOQx2s4IRtXol6qA==
X-CSE-MsgGUID: xQRC4hflQlW7u9fj8PY4Kw==
Received: from unknown (HELO jpmta-ob02-os7.noc.sony.co.jp) ([IPv6:2001:cf8:acf:1104::7])
  by jpms-ob02-os7.noc.sony.co.jp with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 25 Dec 2026 19:35:57 +0900
X-CSE-ConnectionGUID: BplcChTtS76quT9TQ/rNgA==
X-CSE-MsgGUID: lQ6f6AanQ9+4OjPMjBrniw==
X-IronPort-AV: E=Sophos;i="6.27,166,1786978800"; 
   d="scan'208";a="82288091"
Received: from unknown (HELO cscsh-5109200313..) ([43.82.111.223])
  by jpmta-ob02-os7.noc.sony.co.jp with ESMTP; 25 Dec 2026 19:35:55 +0900
From: Friendy Su <friendy.su@sony.com>
To: Alistair Popple <apopple@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev,
	linux-mm@kvack.org,
	Friendy Su <friendy.su@sony.com>
Subject: [PATCH v1] mm/truncate: drop inodes cache for dax inodes
Date: Fri, 25 Dec 2026 18:32:47 +0800
Message-Id: <20261225103247.917402-1-friendy.su@sony.com>
X-Mailer: git-send-email 2.34.1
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

Though dax has no page cache to drop, dax inodes are still in slab
memory. Current mapping_try_invalidate() does not invalidate mapping
entries in address space, which results in dax inodes will never be
dropped. In the test below, erofs_inode count is still 3 even positively
drop cache.

mount -o dax,device=/dev/pmem0 /dev/pmem2 /mnt/test

 # ./slabinfo -DA | grep erofs
 erofs_inode                  2       1297       1295   0   0     0 1    0    0
 # xfs_io -r -c "mmap -r 0 4096" /mnt/test/file
 # ./slabinfo -DA | grep erofs
 erofs_inode                  3       1298       1295   0   0     0 1    0    0
 # echo 3 > /proc/sys/vm/drop_caches
 # ./slabinfo -DA | grep erofs
 erofs_inode                  3       1298       1295   0   0     0 1    0    0

with huge amount inodes are remain in slab, observed OOM was triggered.

This patch invalidates dax mapping entries in address space, then dax
inodes can be evicted from slab.

Signed-off-by: Friendy Su <friendy.su@sony.com>
---
 fs/dax.c            | 11 +++++++++++
 include/linux/dax.h |  1 +
 mm/truncate.c       | 21 +++++++++++++++++++++
 3 files changed, 33 insertions(+)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..b1748f6c3576 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -2273,3 +2273,14 @@ int dax_remap_file_range_prep(struct file *file_in, loff_t pos_in,
 					       next);
 }
 EXPORT_SYMBOL_GPL(dax_remap_file_range_prep);
+
+bool dax_check_entry_invalidatable(void *entry)
+{
+	struct folio *folio = dax_to_folio(entry);
+
+	if (folio_ref_count(folio) > 0)
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL_GPL(dax_check_entry_invalidatable);
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e4d408..4907397d8b24 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -260,6 +260,7 @@ vm_fault_t dax_finish_sync_fault(struct vm_fault *vmf,
 int dax_delete_mapping_entry(struct address_space *mapping, pgoff_t index);
 void dax_delete_mapping_range(struct address_space *mapping,
 				loff_t start, loff_t end);
+bool dax_check_entry_invalidatable(void *entry);
 int dax_invalidate_mapping_entry_sync(struct address_space *mapping,
 				      pgoff_t index);
 int __must_check dax_break_layout(struct inode *inode, loff_t start,
diff --git a/mm/truncate.c b/mm/truncate.c
index d79ab40dfcd0..e0a6f3032192 100644
--- a/mm/truncate.c
+++ b/mm/truncate.c
@@ -599,6 +599,27 @@ unsigned long mapping_try_invalidate(struct address_space *mapping,
 			if (xa_is_value(folio)) {
 				xa_has_values = true;
 				count++;
+
+				if (dax_mapping(mapping)) {
+
+					if (!dax_check_entry_invalidatable(folio))
+						continue;
+					/*
+					 * dax_invalidate_mapping_entry_sync() invalidates
+					 * entry if entry is 'clean'.
+					 * 'clean' means neithor PAGECACHE_TAG_DIRTY nor
+					 * PAGECACHE_TAG_TOWRITE is set.
+					 * Do not call dax_delete_mapping_entry() since it
+					 * invalidates entry unconditionally.
+					 */
+					if (dax_invalidate_mapping_entry_sync(mapping, indices[i])) {
+						spin_lock(&mapping->host->i_lock);
+						if (mapping_shrinkable(mapping))
+							inode_lru_list_add(mapping->host);
+						spin_unlock(&mapping->host->i_lock);
+					}
+				}
+
 				continue;
 			}
 
-- 
2.34.1

