Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304521;
	b=Jhr7RJo2OP7ZcgJZX716UIqfXnMkxB1Qk+9hybZp300dllKW5ME5S17Se+W0MPZ4xKzG
	 ojyS6BEG642P0Ld8LoM+tyebuS3165chWNwDUU7hiDjr9CLZuE2+BI5kL5gU1/pznK0Ks
	 kVWUdQ4woZBnMsXGPlIGUCUv9R7n+KYzuO1ZgNCNSB9zaJFs285GD/VeQNwFvtM2Thoj+
	 /1hfGDpA9q/gZajwgOpmyK4H5f6HbzeERy9NoJ3iQ6qDy2nJs/6znqyql8D913++cuxdt
	 gkC+NKFdIfiSr1n/gkx8DAB5rRdNmvc/voSvgGarBXUgHjTR/Vu1H3cRZHrhej/iJuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304521;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fzyDtDO82aat5pcChXJ5qe3qsSR9I4Su6rN2Y7mFKQU=;
	b=B0v6Q/ngMWMQA9nc54Ju8C0DSkuqT/wrWmiGVzlc2LeOSpErhuLEkW/mSPOMWbkYK+R5
	 F0usA3E0632mJsvdmvKk9+nKm9aBPsqkMgh+lrNr/Qk/0Aj4zVkR4niF7B1Qs7JGkigI7
	 ztoR8zLYz1LPRdKHdSQqDq3G2WXwAWjHydAKAZ28FXmG3qxFP6FMctv6cA3YbFZPbvYUS
	 uq93AaE4bo6uUl5HyJOwgqtIcPbaKCkx92I4hFcCmj35WVDVomo5OwOfNAuu6K5mRtjMh
	 P2j5xXwGsIoQR98vBThKBP+KQuRor0Qw49q2QskVskqYEZdJgL/H5yGyjpwaVMwe4Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BCY5Ycvp;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F027606A321
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 03:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F027606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BCY5Ycvp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797304521; x=1828840521;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=fzyDtDO82aat5pcChXJ5qe3qsSR9I4Su6rN2Y7mFKQU=;
  b=BCY5YcvpcHXPXqL5ptfrb5KZ5XEyEzTVb7K4dFE0jsXH8E40VgvbnbN/
   LHJc2ORxm/+PaaUOw7IXxfx/ySvRl0p8UBrGsc+ahQUzonaHGTQLU2JjA
   yCPN6TPC3Kyxp68sRmxTHtHUWxrzu8AMy3587sOH3mNW10+m8FB46ia6v
   TZaVMqvfwVJQ6a8pe/Xs/RKxYE4Rjr3EWOf1oXfjsPOUR6MuVMVR7ziC9
   2CsrwEfAhW8ksL9hsg/PRxjsrX6WG9CRcjv9s+ytQqnGsL0F13Cs8e2fF
   VKUOgUFUVJ6R6Kn2xmX96CaAiA88tGWf853vhYLLN79vG6nArFffyS+wT
   g==;
X-CSE-ConnectionGUID: fuObo0ZqTk2VVi/e/ozGbA==
X-CSE-MsgGUID: 1YMGquW7RlixHltphGVpUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6223637"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6223637"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 19:15:20 -0800
X-CSE-ConnectionGUID: 9i85b66OQKGe0fHvwcaH4g==
X-CSE-MsgGUID: Xl6LO4xHTzu26buq1ZbLMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="18573660"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO localhost) ([10.125.110.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 19:15:20 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>
Subject: [ndctl PATCH 0/2] contrib: update Fedora release scripts
Date: Mon, 14 Dec 2026 19:15:08 -0800
Message-ID: <cover.1797303947.git.alison.schofield@intel.com>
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

These updates follow the first use of the contrib/fedora scripts to prepare
the ndctl v86 Fedora builds.

Patch 1 adds the Bodhi update script inadvertently omitted from the original
submission.

Patch 2 makes several improvements based on the v86 Fedora build experience.


Alison Schofield (2):
  contrib: add missing Fedora Bodhi update script
  contrib: improve Fedora release scripts

 contrib/fedora/01-prep_build            | 187 +++++++++++---
 contrib/fedora/02-do_build_local_checks | 118 +++++----
 contrib/fedora/03-do_build_push         |  20 +-
 contrib/fedora/04-do_build_branches     | 304 +++++++++++++++++------
 contrib/fedora/05-do_submit_updates     | 207 ++++++++++++++++
 contrib/fedora/06-cleanup               |  40 ++-
 contrib/fedora/README.md                | 317 +++++++++++++++++-------
 contrib/fedora/common.sh                |  71 ++++++
 contrib/fedora/config.local.example     |   3 +-
 9 files changed, 992 insertions(+), 275 deletions(-)
 create mode 100755 contrib/fedora/05-do_submit_updates

-- 
2.37.3

