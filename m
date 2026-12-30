Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619042;
	b=mNSE0JT98o4RoT/dtDjaXX392jL0ZnDIDbG2AYbUNoxA1ZgtY2ntw6WtK/ywx43pbiyf
	 Jm0MoY+glR6D2FVe4+W3t2XJZo6flLbDoqB9c6AI2G4sGJAbfttMevnmVDwNlqV3kMEhz
	 Y64Fs0I6qiOjHDqWdva06Ss+FF87QhZMq97lJrNe+Bg8gtXKjMJJgX0uWSMxW9eyg3PwL
	 VBIMxf5RXb7PQ4GGCy8Mip/bbba5ejHOjGY6RRNE0V2Z63i02tkGDlrALuqN/fim5TeNk
	 X6kIfW0Ztih4FrGkYL/uKUpgOZb1uO0Sh0/peP+cY+UnVkxyuLEYenRfWX/9ZQgIngA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619042;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Feedback-ID:X-Zoho-CM-AccountID:X-ZohoMailClient;
	bh=KlZ4FGH3z3ZfXNOb7ZFYajsCDajoKn/f70JMjffwC8E=;
	b=q3ZbEWVb3LJxlzWUcFo85Lr4DvgCST6wIBtjVvuM7bsU7Wl1MijkuffEerbi705i9eYB
	 SxpyDeb5viXE2nJJ9OU+Y6kR5mnvJXawgo7+GWaND3sXvzv6gX1klAHBxniY3/PGHvvXt
	 OkUW7w041TLbKFwQybE2xxqPuUKdGbjn8XE8EEqhZ4NQa3yPTSJzE7AKVb+T3txxYv5pw
	 eZFQw5ooD4XVL5s+IfjlLJROZyvnjWU7dIh0MVOFAbfzLhqexMMdA8420aLCHvXFD1AxR
	 E/GbcLXEvVIbGBu5/IxDJvvsdPiLaCVYKt0Ts/hFdBGKujr74W3iaZBZ0XDQOBPnukg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=U1q8BlkQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.91
Received: from sender6-pp-o91.zoho.com (sender6-pp-o91.zoho.com [165.173.180.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF46606A31F
	for <nvdimm@lists.linux.dev>; Wed, 30 Dec 2026 08:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=U1q8BlkQ
ARC-Seal: i=1; a=rsa-sha256; t=1798619039; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=HoibAGQVYM/U59FJpbQkEvUIu8gdNDsh9gNyt6Q4v/Vi93aJBPgTBTuFMIR6IXt4rtZuquAqY7hFG8F7ZcDce43SlEKdSlVYoe+k8JkZAmhKCAZQVw6g/qMw9TXpkeemHcWza2P8ZNmnXOBeStqPyZiK2rbqskZSjDiNlvoJZ7w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798619039; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=KlZ4FGH3z3ZfXNOb7ZFYajsCDajoKn/f70JMjffwC8E=; 
	b=XANfxfCz6XnzV60Z0NvGYf3y+SrNx3/2ouyfszZuXiIA7+AA6s+goUWwlB+cyOp+1wC5Rbi9ITqMAiQ6X0r+I8iqYaHxJx7Ut8c+hrLND2p9Nu+PON3ipAWZb0usyDuIheXoE4tU8+T0QOHGy0kmKkbxaRRnQnJ92tXJf3sPQX4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=ming.li@zohomail.com;
	dmarc=pass header.from=<ming.li@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=U1q8BlkQMINJSMAlv1myJbUV/mgxWdKz5rh5WXXHXAR84I/Ozya8MB9ZJMc69F1rsKdFQCXRdHlmaObM8AJdPOY29rnED6DsRCupByFy6qxG+W9BqtWeHg+27J5Icz6REcZkDuWK12FWqX8balMxnzBQ7ErPE5mNLNGDj9WH1uU=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=KlZ4FGH3z3ZfXNOb7ZFYajsCDajoKn/f70JMjffwC8E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179861903875027.893058075875274;
	Wed, 30 Dec 2026 00:23:58 -0800 (PST)
From: Li Ming <ming.li@zohomail.com>
To: dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com
Cc: linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: [PATCH 1/1] test/cxl-topology.sh: add support of 2-level switch topology
Date: Wed, 30 Dec 2026 16:23:54 +0800
Message-ID: <20261230082355.4161237-1-ming.li@zohomail.com>
X-Mailer: git-send-email 2.43.0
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
Feedback-ID: zu0801122726b73873db27733899a210ba0000f33e5e68de2fbf1d4d934c135d4cd2b3050c49630f5eddd2e4:ZohoMail
X-Zoho-CM-AccountID: abd763e7b9fa23acf4f42a44f9876d2d993e05abdb9290f9ccb1008c977bf7f0
X-ZohoMailClient: External

The CXL mock infrastructure now supports a 2-level switch topology,
but cxl-topology.sh does not cover the new topology.

Update cxl-topology.sh to support the 2-level switch topology and
extend the test coverage to devices behind second-level switches.

Signed-off-by: Li Ming <ming.li@zohomail.com>
---
 test/cxl-topology.sh | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/test/cxl-topology.sh b/test/cxl-topology.sh
index 7d4e4eb..c475591 100644
--- a/test/cxl-topology.sh
+++ b/test/cxl-topology.sh
@@ -48,10 +48,10 @@ count=$(jq "length" <<< $json)
 root=$(jq -r ".[] | .bus" <<< $json)
 
 
-# validate 2 or 3 host bridges under a root port
+# validate 2, 3 or 4 host bridges under a root port
 json=$($CXL list -b cxl_test -BP)
 count=$(jq ".[] | .[\"ports:$root\"] | length" <<< $json)
-((count == 2)) || ((count == 3)) || err "$LINENO"
+((count == 2)) || ((count == 3)) || ((count == 4)) || err "$LINENO"
 bridges=$count
 
 bridge_filter()
@@ -92,6 +92,7 @@ check_host_bridge()
 check_host_bridge ${bridge[0]} 2 $LINENO
 check_host_bridge ${bridge[1]} 2 $LINENO
 ((bridges > 2)) && check_host_bridge ${bridge[2]} 1 $LINENO
+((bridges > 3)) && check_host_bridge ${bridge[3]} 1 $LINENO
 
 # validate 2 switches per root-port
 json=$($CXL list -b cxl_test -P -p ${bridge[0]})
@@ -148,7 +149,7 @@ count=$(jq "[ $decoder_sort | .[3] |
 	select(.nr_targets == 2) ] | length" <<< $json)
 ((count == 1)) || err "$LINENO"
 
-if (( bridges == 3 )); then
+if (( bridges == 4 )); then
 	count=$(jq "[ $decoder_sort | .[4] |
 		select(.pmem_capable == true) |
 		select(.size == $decoder_base_size) |
@@ -161,7 +162,7 @@ fi
 json=$($CXL list -b cxl_test -M)
 count=$(jq "map(select(.pmem_size == $pmem_size)) | length" <<< $json)
 ((bridges == 2 && count == 8 || bridges == 3 && count == 10 ||
-  bridges == 4 && count == 11)) || err "$LINENO"
+  bridges == 4 && count == 14)) || err "$LINENO"
 
 # Test that switch port decoders have complete target list enumeration
 # Validates a fix for multiple decoders sharing the same dport.
-- 
2.43.0

