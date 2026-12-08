Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765324;
	b=X8mPidNn6ONAjUbdHSuJSlXHfGunXYRIr2AtB/iXJNJHUU60HB2TZNVG+yCKn962312V
	 ttP9QHVXoKKxfpbdtYhnBosoXCu3qbFQ0MRj+ruGYN90hA59+PhNN7Y7mU5/weHPfAV5T
	 YQjjN+unFomLhrfICizm7gb56fmd73/V2zftzlaq1740W3PWvCLL0c8Gq6dnlDRWA1byy
	 MvVdAyKPKi/t8+cylJuPk7ZNC5JFZkAEOcOtNwrs3agSiIvuAAQH40tbZn8nFfCd2a3aA
	 PNU5pDbFpvjFG6R3wf1iMgzHi13kQNF0ABUiMcb88GZ6Gukz8x6nzvNxKEgGHXLpjhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765324;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=gyzKZKh/CkyrX0CY2+rLsL89lOhFY6AEI3XoG54vEPM=;
	b=1/TSPG7pQUEZrrLfN/4XuJM2Sff9QcTOjLOqrA5UIBPmylGXaRFTUM209xMfnYx7AJOD
	 IP1xd/0NU6az0sNbJQco6QsehmeYnBIwZRUb1JNDPrJYnZfSvZUKzbpxuSWTg/AHFJGSD
	 Fu1ooA0qduOg/p2agR8RrQs/sBtCxxaXKhuzNgQCwqm/PYiIcBt2zj4F7JVmsyUMhglzI
	 yc7q+mx5/z9WYMLUQvzg+zNnTiDbAqB9jq44BaOAKWnHjXDcVT6y/iu3sBmYuCFww3EYt
	 5wj7VnOUCdimKmftOoRsPkQTlJIlTePue2s+E0NX8ElffWORWeuQ9+71dendkRq09dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="c/xQPo9Z";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E59606A334
	for <nvdimm@lists.linux.dev>; Tue,  8 Dec 2026 21:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E59606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c/xQPo9Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796765324; x=1828301324;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=n1D7MPvSpbmoKu5LBPDcftL5V8ZvcauIe/073JVMD8w=;
  b=c/xQPo9Z5k6XO+I8Le68WloFCCBUe2qUCbw1q5cnJ12G5g2+y3x2U0aY
   8s+XhWnmvPUKyCNE9sJu3Gbxto3LKbvL2dJtzEcZA2F5TOwd/2Nul530M
   MEO2o0g30l65/KGvfn4clmfHxZDcNVMBJQ6WXQkYY5vCnSAhl92SRkgO0
   qAuNELkeupKg2f4frxjRJIC/2j80dAeScRCYdY+JfRnJ2QMjy+PbFq+PT
   Sd68VO/cCo8ys8B3dhqtOe2OBVHLUahNeQPFZeQnz5w0ALpQrmCbZDd3W
   IITdWAIk5yeqaQrsYfZZ2L6l172Gs1/keuifNk516oGOkCtHioYILkpgQ
   w==;
X-CSE-ConnectionGUID: EmVwQvl6QjG44lLHogAU7w==
X-CSE-MsgGUID: pFVGUQJxTFCJSgWLCLKIOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="70076"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="70076"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:28:43 -0800
X-CSE-ConnectionGUID: UEko1MFQRwaV2gWmX/gSdg==
X-CSE-MsgGUID: 7FhAxLwpTmuMUXdAauDAsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15227671"
Received: from vverma7-desk1.amr.corp.intel.com (HELO [192.168.1.200]) ([10.125.108.202])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:28:43 -0800
From: Vishal Verma <vishal.l.verma@intel.com>
Date: Tue, 08 Dec 2026 14:28:29 -0700
Subject: [PATCH 1/2] mailmap: Update Vishal Verma's email address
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
Message-Id: <20261208-b4-vishal_maint_update-v1-1-0ec55310424b@intel.com>
References: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
In-Reply-To: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal@kernel.org>
X-Mailer: b4 0.17-dev-e5168
X-Developer-Signature: v=1; a=openpgp-sha256; l=996;
 i=vishal.l.verma@intel.com; h=from:subject:message-id;
 bh=n1D7MPvSpbmoKu5LBPDcftL5V8ZvcauIe/073JVMD8w=;
 b=owGbwMvMwCXGf25diOft7jLG02pJDNkSZS19Kum3/hdb+rf6T10w3W/5zfzGFtlvegtsW5r6h
 UXXFgV1lLIwiHExyIopsvzd85HxmNz2fJ7ABEeYOaxMIEMYuDgFYCLBjYwMm7qfu33aE+4x0/hY
 7qxfnot65Z457V+RJat/19aNy0JuFSPDNIPNckcrJJkNmC+fXpTEe979H6+8EKuccdaMl9Nuqrr
 yAAA=
X-Developer-Key: i=vishal.l.verma@intel.com; a=openpgp;
 fpr=F8682BE134C67A12332A2ED07AFA61BEA3B84DFF

My Intel email address will stop working soon. Map both my @intel.com
and @linux.intel.com (which hasn't been used in a long time anyway), to
my kernel.org address.

Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
---
 .mailmap | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.mailmap b/.mailmap
index eea09e36f8525..b685b711eaea6 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1028,6 +1028,8 @@ Viresh Kumar <vireshk@kernel.org> <viresh.kumar2@arm.com>
 Viresh Kumar <vireshk@kernel.org> <viresh.kumar@st.com>
 Viresh Kumar <vireshk@kernel.org> <viresh.linux@gmail.com>
 Viresh Kumar <viresh.kumar@linaro.org> <viresh.kumar@linaro.com>
+Vishal Verma <vishal@kernel.org> <vishal.l.verma@intel.com>
+Vishal Verma <vishal@kernel.org> <vishal.l.verma@linux.intel.com>
 Vishnu Dasa <vishnu.dasa@broadcom.com> <vdasa@vmware.com>
 Vivek Aknurwar <quic_viveka@quicinc.com> <viveka@codeaurora.org>
 Vivian Wang <dram+linux@dram.page> <wangruikang@iscas.ac.cn>

-- 
2.56.1

