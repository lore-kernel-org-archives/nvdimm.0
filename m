Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765324;
	b=sY1Dhz+B3uFqlXlRbl9lWuDGK21g5/xaeYt0kb1LJMt/xypkeldR2eCPsx5f0ePy/ALW
	 MFj9KckeL2f1AL6MipoQ+/0SY2hPgzindkm2+1kvzUKd3T3NGUlatGg0KN+4pD1cDxAVg
	 3R8QZDUP4/LVQdGLEKpjVPm9GJiwOkgBk8RbGGecSAtmPS0fxLjO24kEoDv74djZNmrjy
	 FGp/F+XujXMBXN/zJuc/d6Y5MyhTB1qRIcF4FYv++6oiIIkF+cQF0m3XRxscnaZ3Pl1MS
	 r/GaFnvaVbcyrFyQ25cYV7oIJ0nFV4w8zTfBPDFHveBuZiuDvtVBay4VGw7jEokuFAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765324;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=cIc4mPq1GAnlpuahb/gRse9kT7FjUZs8FLNWKRSJGc8=;
	b=h8w+sZNIbXv7Xi8dN/aM3pScxCtKh4+Ox0yqdBT0m2S5UYQ/nwJ/ys7ud2rkyPr51wfK
	 Cf84RXtyab32KhPdVZNI71uaLsKIZYYlwUDHA3aZBjH+baC5wtiRsXSQCfUiSlQO9WA1P
	 wpzEFrQD3vjbTV/oJI1EvhgyYjFHa3tqgReS6dHll7L97TrAMTBcxHZqBiSEBVbN3nQ6e
	 jE8v1K1Z1OFozoJUyVafZSsNhOkQ/VbXc/15lZbYEmsD4VaEgNedvkfU8Sdhq9e4yJLjA
	 mPZ63hGwe/X2FN8LbWH2My3CaQecHKzJsJsdgA0Pgpjk7zCvg3yteYQCdJVtJVezTBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gBUh5mNF;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D57606A680
	for <nvdimm@lists.linux.dev>; Tue,  8 Dec 2026 21:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D57606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gBUh5mNF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796765324; x=1828301324;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=gmOM/tJy8v1t8trRhnmnDsi/UWPhJr9dkbGbiqZJSCU=;
  b=gBUh5mNFdj1ApA91arJMiDV1Xo5RNb9ZsZS6hA1xU71zGpqSIBu7dLtK
   B3NX/H3qWx5eHP4nRfAE1DSDZqe16Bjfjx84qgtYpn+JPxO4SKFWE2NSs
   N1o+3kV9xjDvtLkQNeXLzCAOYPSVAyP507ngXbFYzFc1I19GmzoCsMfCQ
   sg2jtqZtaDZUc7Fygu1OvR4qFcrGnwp1AyDiuXfpQmzQCX3eNEKoL2btb
   JtcpRMkSe6FJNd2VW4aK8vLipK3rgvTsYs1CTGN5T1WG7p2mrNUFwkhD9
   IgtNyi52PGjKxKYciZgEVkY6Oui66HH5DxWpgjQQXwnJOiRk/9b3NC40v
   A==;
X-CSE-ConnectionGUID: ASFkF+4VTWiiiWWFfY/nQQ==
X-CSE-MsgGUID: FqaY0a0xTL2QV9Wh86WSxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="70079"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="70079"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:28:43 -0800
X-CSE-ConnectionGUID: +lFXkwNCT96rizMYNBiONw==
X-CSE-MsgGUID: St5b8kT8T2e5+5I1Yg0jaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15227675"
Received: from vverma7-desk1.amr.corp.intel.com (HELO [192.168.1.200]) ([10.125.108.202])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:28:44 -0800
From: Vishal Verma <vishal.l.verma@intel.com>
Date: Tue, 08 Dec 2026 14:28:30 -0700
Subject: [PATCH 2/2] MAINTAINERS: Move Vishal Verma to reviewer for CXL,
 DAX and LIBNVDIMM
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-b4-vishal_maint_update-v1-2-0ec55310424b@intel.com>
References: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
In-Reply-To: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal@kernel.org>
X-Mailer: b4 0.17-dev-e5168
X-Developer-Signature: v=1; a=openpgp-sha256; l=2529;
 i=vishal.l.verma@intel.com; h=from:subject:message-id;
 bh=gmOM/tJy8v1t8trRhnmnDsi/UWPhJr9dkbGbiqZJSCU=;
 b=owGbwMvMwCXGf25diOft7jLG02pJDNkSZS1B+8p2ejh43+ALSPbije/TusJamVSyoM36csa5i
 MbQsxs6SlkYxLgYZMUUWf7u+ch4TG57Pk9ggiPMHFYmkCEMXJwCMBHnEIb/DvfiUgNqJ7yecHJC
 eWLiIdcm05Xfj0y/zbXU6OrZzDfFoYwMpy4V8IUHeaUoeV9KXbep1jRzy1WxKZtTGBdPEKm6tUi
 KAQA=
X-Developer-Key: i=vishal.l.verma@intel.com; a=openpgp;
 fpr=F8682BE134C67A12332A2ED07AFA61BEA3B84DFF

I'm starting a new role, and won't be able to keep up with maintainer
duties for CXL, DAX and LIBNVDIMM. Move myself from M: to R: for these
entries so I can stay in the loop on patches, and update my address to
my kernel.org one.

Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
---
 MAINTAINERS | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..db92aa7ae3005 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6727,8 +6727,8 @@ M:	Davidlohr Bueso <dave@stgolabs.net>
 M:	Jonathan Cameron <jic23@kernel.org>
 M:	Dave Jiang <dave.jiang@intel.com>
 M:	Alison Schofield <alison.schofield@intel.com>
-M:	Vishal Verma <vishal.l.verma@intel.com>
 M:	Dan Williams <djbw@kernel.org>
+R:	Vishal Verma <vishal@kernel.org>
 R:	Ira Weiny <iweiny@kernel.org>
 R:	Li Ming <ming.li@zohomail.com>
 R:	Richard Cheng <icheng@nvidia.com>
@@ -7625,9 +7625,9 @@ F:	scripts/dev-needs.sh
 
 DEVICE DIRECT ACCESS (DAX)
 M:	Dan Williams <djbw@kernel.org>
-M:	Vishal Verma <vishal.l.verma@intel.com>
 M:	Dave Jiang <dave.jiang@intel.com>
 M:	Alison Schofield <alison.schofield@intel.com>
+R:	Vishal Verma <vishal@kernel.org>
 L:	nvdimm@lists.linux.dev
 L:	linux-cxl@vger.kernel.org
 S:	Supported
@@ -15291,10 +15291,10 @@ F:	include/linux/net/intel/libie/
 K:	libie
 
 LIBNVDIMM BTT: BLOCK TRANSLATION TABLE
-M:	Vishal Verma <vishal.l.verma@intel.com>
 M:	Dan Williams <djbw@kernel.org>
 M:	Dave Jiang <dave.jiang@intel.com>
 M:	Alison Schofield <alison.schofield@intel.com>
+R:	Vishal Verma <vishal@kernel.org>
 L:	nvdimm@lists.linux.dev
 S:	Supported
 Q:	https://patchwork.kernel.org/project/linux-nvdimm/list/
@@ -15303,9 +15303,9 @@ F:	drivers/nvdimm/btt*
 
 LIBNVDIMM PMEM: PERSISTENT MEMORY DRIVER
 M:	Dan Williams <djbw@kernel.org>
-M:	Vishal Verma <vishal.l.verma@intel.com>
 M:	Dave Jiang <dave.jiang@intel.com>
 M:	Alison Schofield <alison.schofield@intel.com>
+R:	Vishal Verma <vishal@kernel.org>
 L:	nvdimm@lists.linux.dev
 S:	Supported
 Q:	https://patchwork.kernel.org/project/linux-nvdimm/list/
@@ -15322,9 +15322,9 @@ F:	drivers/nvdimm/of_pmem.c
 
 LIBNVDIMM: NON-VOLATILE MEMORY DEVICE SUBSYSTEM
 M:	Dan Williams <djbw@kernel.org>
-M:	Vishal Verma <vishal.l.verma@intel.com>
 M:	Dave Jiang <dave.jiang@intel.com>
 M:	Alison Schofield <alison.schofield@intel.com>
+R:	Vishal Verma <vishal@kernel.org>
 R:	Ira Weiny <iweiny@kernel.org>
 L:	nvdimm@lists.linux.dev
 S:	Supported

-- 
2.56.1

