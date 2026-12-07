Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682559;
	b=lP0A+4q0ayZWg5inypQF/YxdAs3MmbbzuyuPTRSkqU4eYkgsdvPGPcOgDO+o/gfwGyWM
	 f/nTt5cXepJ6/UjtliWldro5rYeJmwsRAfULnJ3qL8fFu95dflpUHvU7x8CNM7Tkruxho
	 3VgB1udhdY8T9KRn3SOkf1805F95aEi0e6QUSxsUXWZDznfIm9EH1nXNkrpu6Mm0ag33I
	 VuOJoTXpAOxi2u+XN0dZe5Q3mjhWbx5zkPqYP7xiFHaWSnbz6hPjYFHrg2muBeCB7Air0
	 lOryUUgNUJsPzR9ooH4tqMVvwSeMkSumaiAQcDc6xEnmtaVRbXsi8K7e1CRRpmlATzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682559;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9m5UlxcOQ5c6BgrVp2q5YEL11/UXO2voKQ9B4E/zjRg=;
	b=ouVCHXW4h8NUeTOTU3Uxysr/pXJ7OYe6mIswlsCyWfIIFwHjjEA8t9Pt84p94T4nitSu
	 stKx8S7L6KmmlbPS9dvDGolYgn9KkCjfPiSrq+wTJzXWu7fw2U7OeQpCmhQWd7aoTcao5
	 1si/JBUF4gO+airWc/wcCPU758GvgXrVyEKZpAmNtorm6dlGcnvVo6GOkyRx2scs70U63
	 p94JDrts//7/h4q03ExWAA2Ypry7ck6u58KiU1Or+goqvrJWi5cGZIG9yhUvh5557sql1
	 bAIcqOVqakPusW+EezhyWN2WSditc5S0l3s86kJ9hXXmCUxJvC3R6bFDq3gwYgOnWkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PNknTsF7;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EFA606A330
	for <nvdimm@lists.linux.dev>; Mon,  7 Dec 2026 22:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EFA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PNknTsF7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796682559; x=1828218559;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=9m5UlxcOQ5c6BgrVp2q5YEL11/UXO2voKQ9B4E/zjRg=;
  b=PNknTsF7wGESfRIEzszwhC26h5G8e5wcFYpUzS4oJ5a7hkisBp45SAcf
   dD7PmUbVf8YcA76JhKUsOpC3Ji0hvDA0glKjGETfeIcKkbgPDmELLMEnU
   FfGnP/netnav86O7kxVUJ1QpNuYQqluQwR3qhCrpi9RaY+TXHQ9BUXzFX
   bpxQNMDT7BCPQRPd4EsIQSb91Ns3wfzUaEhMxWlMlkI7CYChsiQx6PFsD
   ReVOtNuiNIEJu3dZ9s824aIIuV4d+Q6rAE24mjmk6BOos2xgbXdcRespg
   IPU5pqtR+eDj+OJ/aRpy4sNmeHg+EugZqw30bXaul7tfWmPY533sJ090w
   g==;
X-CSE-ConnectionGUID: 0YTSDt7XTimqKX6zDgbsUA==
X-CSE-MsgGUID: f/XcGgzYSLCUqeRhPfZVPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5621129"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5621129"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:29:18 -0800
X-CSE-ConnectionGUID: gcNLU3MgTOq4eZmiIhb1FQ==
X-CSE-MsgGUID: /ZCw53HDRc6fqRgVqtTIuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14951541"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO localhost) ([10.125.108.140])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:29:18 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org
Cc: Alison Schofield <alison.schofield@intel.com>
Subject: [ndctl PATCH] test/cxl-region-sysfs.sh: test a mode change of an allocated decoder
Date: Mon,  7 Dec 2026 14:29:12 -0800
Message-ID: <20261207222913.669774-1-alison.schofield@intel.com>
X-Mailer: git-send-email 2.47.0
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

A CXL driver fix in upstream review [1] makes a write to an endpoint
decoder's mode attribute fail with EBUSY when the decoder has a DPA
allocation in a different partition. Without the fix, the write succeeds
and the decoder's mode no longer describes the partition that holds its
allocation.

Add a test case to backstop that fix.

[1] https://lore.kernel.org/linux-cxl/20261207221547.669415-1-alison.schofield@intel.com/

Signed-off-by: Alison Schofield <alison.schofield@intel.com>
---

Adjust check_min_kver() based on when kernel fix merges.


 test/cxl-region-sysfs.sh | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/test/cxl-region-sysfs.sh b/test/cxl-region-sysfs.sh
index a7b7268c9d41..6bd6c6afb6d1 100644
--- a/test/cxl-region-sysfs.sh
+++ b/test/cxl-region-sysfs.sh
@@ -36,6 +36,16 @@ readarray -t mem < <($CXL list -M -d $decoder | jq -r ".[].memdev")
 readarray -t endpoint < <($CXL reserve-dpa -t pmem ${mem[*]} -s $((256<<20)) |
 			  jq -r ".[] | .decoder.decoder")
 
+# a mode write that would move an endpoint decoder's DPA allocation to
+# another partition must fail and leave the mode unchanged
+if check_min_kver "7.5"; then
+	ep="/sys/bus/cxl/devices/${endpoint[0]}"
+	if echo ram > "$ep/mode" 2>/dev/null; then
+		err "$LINENO: mode change of ${endpoint[0]} with DPA allocated succeeded"
+	fi
+	[ "$(cat "$ep/mode")" = "pmem" ] || err "$LINENO: ${endpoint[0]} mode changed"
+fi
+
 # instantiate an empty region
 region=$(cat /sys/bus/cxl/devices/$decoder/create_pmem_region)
 echo $region > /sys/bus/cxl/devices/$decoder/create_pmem_region
-- 
2.37.3

