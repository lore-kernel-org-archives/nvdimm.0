Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796255805;
	b=MEbr1j92mmAGYiGm3xRfa9csYW20xe1bf6g+Qg1h4P/RvTqVtTonS4fRPuqI2ayyBT+U
	 6iKQAMYwf/0FhbNc/dpAjolGRyUHBe08DJSDtqDohoF2JNHw5K1z6VA0y7t1qkM69Pc1E
	 +OgKl+OiCJjmTP8YuyLvS/5avLlBLQHKd/3mpLmT8k4WxKg+UpaMXI+UqmpCF4G2khVIM
	 p+KCFVgm7v+p92yDdF+FDx7irCwecVI/pVa6EyhL6iPYkiAHfWNp5kB+Ytj+AEO3mTCds
	 0P3z8nqPKc67c9UhZplUSvEEkm6ZZU8JC2UL2BeEu4wJ0HhZv/yU7UtVssnvl4QD0tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=vMQeGtEsVnq2sh0F2pcKfJZw4mirhKT572OlgVK0pkM=;
	b=oEGAh0Eyiwz5gNP3ffO3JCIjtr61VLp89uxEL3tj+pnvCl7CEsr6m1W//qmoIsBBhCq3
	 8/7qgruFmpSn9PCyXyGwfTZ4ZjXY7nrt75JJoV9Dh5X2g2GovPL7ZaniJfWo4pzvfFXJb
	 oK/pdqSV1JoycFQTCKL91vY2kn9z0f3gHZlpqpyFDXehgD0qWcihbW5uDNXhpkBfZhLCG
	 /0CH2NUjDI4G377UuXnc9NZsGIP5QlMt+Qj9Xy6SA18JX3jOWtPdnkKijbj1kt5wBwbjn
	 GgH5ZhRW6h3YFCjY49bDPr6rH8p7Ojf8m+/U5jOI7idbolOcLqxuJTEMhmWGFzNKrMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RwbXtL3g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E052606A322
	for <nvdimm@lists.linux.dev>; Wed,  2 Dec 2026 23:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E052606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RwbXtL3g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796255806; x=1827791806;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=vMQeGtEsVnq2sh0F2pcKfJZw4mirhKT572OlgVK0pkM=;
  b=RwbXtL3gVhbGzjKuN5UBpPNMWeEHbHmWPV4LanzeRatThuWCd1h17Wg7
   QLmEqHdImIOuK7fSfzruFfTdvtywrVf20RLd62M5auCz/KlFKPC3gltQU
   6CwyrUij3RKO5dsazatd5rA9G7FRey1r4cVLE1ifjIq4u5nC5fZSACgZM
   RS93xc78JpJ/gmrwJoESamCvSPR5iB++EUGJgtNnKR9X/rrEz1+0EuiuO
   hTCEtdEk9Gxp3XGNonHcj37nEKVmxQPMYVMi5cfSNPJUqqTIVrE7zZEEM
   8i8YtKPD5AGSKZ7WKb0uI7vDt4tEiVdWjfI9Xt1ORHQV7G3axfRN6qFw/
   w==;
X-CSE-ConnectionGUID: whMncMnNScCkg5p/q+sGHA==
X-CSE-MsgGUID: 4uALyEIzQy2xTFYFx+/lmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5167653"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5167653"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:56:44 -0800
X-CSE-ConnectionGUID: Tfm6QLr2QO+hwAw+j6F6WQ==
X-CSE-MsgGUID: 8Ie1k4mHS7akDTANRR+rwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13900685"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:56:44 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:56:43 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 15:56:43 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.40) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:56:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KI1sO2aA4qlwkwmhkl0MGHHqOKgaMGZk9X0fag8C/ZdbpMRyEPRQFrRfV+Yp9zSv+/yKvB22Z8fN5HOfDinWuKYSyx09Z8IQVPgwDWqhz6MKe9GNyCW69dVQFTJGDXUwjH/+qw+YbGd/zwbxB0QHCbkwFURKy2SuV9gWR6R2+IatXJ4eXe6spxnMDkMng8fROm7eG8zJT8pRl4Tw6WC3A7aMbV9tjxyrLhCimTYrMyQeC7rvfmBkEingd4mN0yHK12aT6U07p2QgbAs44/0YPpL3lRxvIjaAPjpO/D7EqtCqx2U6bz3/dR89E4JDSRPdoRRKQ0tUmUfaCqxy1V2ldw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vMQeGtEsVnq2sh0F2pcKfJZw4mirhKT572OlgVK0pkM=;
 b=CckHjYBZcg0tm2xqohtbP1yckr4RjSzjLcp0zpx5CYAdJmQuhxRdRdGCYug+G0DPxm5SspU8xe+SPlS6CWQ+n+fZVPfC2hYDkT+THWOieRf+FC5zzf+WVy8l9qGCxJSO/aUQAT/uhgvyOc6XkAPOLR7SHNrLRa21VC1xBTqYqDURp26rZsDc6oSwniLwgEsd8pyYbNPPt1fvI25RiBjD35CDhD/JIBJeyTKzlZi1/w3dGcdzHlTgOQlELyxunzODaZMBRgbfpKO9nT83G4GyTpSEYw3AU05UyqnV60a2fsoAxotJCyxavJCaW50MdHGWthxuC1OIs6y3THMn+86B+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by CH3PR11MB8343.namprd11.prod.outlook.com (2603:10b6:610:180::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 23:56:33 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 23:56:32 +0000
Date: Wed, 2 Dec 2026 15:56:23 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Avi Weiss <thnkslprpt@gmail.com>
CC: <djbw@kernel.org>, <vishal.l.verma@intel.com>, <dave.jiang@intel.com>,
	<iweiny@kernel.org>, <nvdimm@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] nvdimm/pmem: propagate personality discovery errors
Message-ID: <axCwJ--9bVAmkOGT@aschofie-mobl2.lan>
References: <20261108082115.2029038-2-thnkslprpt@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261108082115.2029038-2-thnkslprpt@gmail.com>
X-ClientProxiedBy: MW3PR06CA0001.namprd06.prod.outlook.com
 (2603:10b6:303:2a::6) To DS4PPF0BAC23327.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::9)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|CH3PR11MB8343:EE_
X-MS-Office365-Filtering-Correlation-Id: 9385439c-3c9b-4f5a-f6d3-08df50cfe41d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|11063799006|10067099003|56012099006|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|261021135927099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: yF+2CKBP2jI50CzU/kJ16U2sHq7CMP6OqpgAV74C4XFVRvTTwnp2Rrk45Rn3qc/FlV5zwmo3PNPj5r+PafptMny6v5QH6XHa8oNXr3ZqqAskYkU9mAKS9+wJ/a4ym19JQOvVJsEIKWp05zRlNoYtePgVWbdO+3mAx9bYmK1ZB9aByJ1eSaPxRH35FjZKrk5xp30IbeLqsmEO1BgBrCnxQY2VkaNF4NQHB9+S1nBDRj1pRKrjL0YEdboyxyuJvaLg3nnOgdt6nrAIje/BQ5hwxQu7RUNlDKz/Q5xO4yv0EHkJG0ffF72m2kO5aqmDPed85moNHqSQbdqRVWvtNhyh31KnFueqMpArV7A0c/cCO/UzcBfk9iDgLW+WsY0ZGMIrjRTh5fFA9SGukgC3z6vUx/n0CQR7HTKdrzvMdIKqF0RBeLjujTyVffy3EbOmwYrIgiZDYVMYM9zcH6dchPAri3pP1AOkgIt8Jar7wvlMBuXP7wCTo8kOuRCLpbzn0hdBHFUReifbxJjXeIWHnsMLaJF8oMKAKL7YVh6bGA37eHSduJEpesQQ7i+fmQiAxiuaCaQA3lWvlGtsjqaSjo4X2p6dkIMgK5LolHsLJDLU8vWJT4xQvMTXOGmre9LJzblk9LItKUklN76KR3KFyRcdwbGpV21mkgG1fpX5cNfyl90=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261021135927099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9YNN1SF2hFxFZzVlX5xx1yVJiI5h+TrKtQ3Y7rzHSlwJlH2w76RYwl522iSc?=
 =?us-ascii?Q?AvWqRmmpOCdXySTQLIB7pgoEDB1PHwuqT2VsLRDAdWHyESvpchZ67siRWyHe?=
 =?us-ascii?Q?+QhK14hpBL6HK24dmeuI/Hzo98XXqlgOE838QF/D5wMvOoQWKDEEWrUS+6Tc?=
 =?us-ascii?Q?BMczR+mRfSe0fxbiOwbPuAhyC7vcDCsZMU1X7yy0NQZsvqdebIOs3cJckndX?=
 =?us-ascii?Q?JRLy33oDVHskl1rQbTgq+DOlaLZDW2al3YQt3FjPm8BQG1WMPXfOgqiSQbVh?=
 =?us-ascii?Q?Sntb3ZyarbLxNErNpAKp9Yv0M65FL5nK5sURFU55prfzELFi555kvduqOmsq?=
 =?us-ascii?Q?HWKlAfaxjXpBnmlmiyXOpaK3UcRetED1FfzBlubL/6FDsMiQlBW1fhFYgPGT?=
 =?us-ascii?Q?5fKVsT3QNDNHx17D5hLacJHBwpfnz5wFGci5oFLerBAhdpjjYygqc8AgSnSf?=
 =?us-ascii?Q?UtTRtyn/0+T8sFKZDMkQalIBSWYHmYpxZ69yMpTNP95CwOaIr/z/oxpHL0g8?=
 =?us-ascii?Q?q4zY6VhZlgvm5m22uA5+c8VAvqMl2LFpnOuGdjKO8kKMlm5ZrAwyIYcWIiKj?=
 =?us-ascii?Q?ygV890gSukQoEZjBHPcXTt4wfwyxHoaa6YNmOfGj0Ss1gL8fcPpItpT3kHMR?=
 =?us-ascii?Q?NZARg222ddKMecjzVcGIwrGmTMSC3pfWy8lqD/Y1kWmDJeRAQGQGkOB12ZvP?=
 =?us-ascii?Q?Ax4mKnGnLZ3If+cmdAxzhi1wc5ww8pqnIJl5UKHljkY587jlSs8FJeO4xEBM?=
 =?us-ascii?Q?lF8DC9ZqUwOLxHIDfw8NwZobtVE31pqWmKpCJ9BZmPKzJlojH+yV6PX5fsSo?=
 =?us-ascii?Q?VtvoHikAaNO4DOw4ObZbANuc08PcxhEZTINiHjv7jJHjoI/48aWfhbqxsMOA?=
 =?us-ascii?Q?8LTfRzKN7+XTvO074wZWz2hCj1qZZNAXYDQIy03FiuL7KVfED+iyD7kJWpEI?=
 =?us-ascii?Q?wLIWbn68jTLwpjdyj8R4nkX2GeFQDQbi0EL0LGloS2oeyW9wzXenLQmFXtFo?=
 =?us-ascii?Q?NsluLZfu8CkDu5vN4jihQMxnLNfZ+7vv8phf2ysggCmKAc1Came+pe4T69c5?=
 =?us-ascii?Q?0PhyNKPBYLHtskuJi+YDI2Yjgz5WNJFrTm0jFnTv9asY4nN4J3hUePSBWEUS?=
 =?us-ascii?Q?UYkExepO40gc05zLVDkD4snEjRJCAoEZMbGtPkNmJLg2JK1iQ3Wl24oJ43Hm?=
 =?us-ascii?Q?gjr5IfvpFG+jdUeSDEHML8YXZGPJCpJziIvWT7o6NHLFuM1WKDNsrYJmrR3f?=
 =?us-ascii?Q?qHnTv80dyBcTMBhdrR4UH+3Dp50lxR/md31QvbwFwiwNdcZxrCOupziaJS/O?=
 =?us-ascii?Q?NAG6g/tBNhDg7xhr+iijdOnAtjRWsGm1tXyEWOSqVLOaySB13X0A4uvSzvBP?=
 =?us-ascii?Q?57XV12PUGn8YewZySh8v9YfnmieOA1WySw8Rb+1Qj8kWpn7Nx59JL5bJ975e?=
 =?us-ascii?Q?YbwEUmS8dtV6fGyk1SsYkQM43OR/5wgt2+zZ8vMe9oEg5K97M+Zm/ptnsrc+?=
 =?us-ascii?Q?RMJtfluF4wCbrDtaiFqlr+nRlcqXjUrFrnk93wjnrSUOaTWb7g2IkbqKymd8?=
 =?us-ascii?Q?527T/asaXaXdJalL+j3RyRlEpQ0wO/URfqjCiWXTk/d98GDXNlMI9eN4DB3Y?=
 =?us-ascii?Q?0M+Bq4XPrMi/GSD5oJfHsd78fJZvZqwEdjoptSkJnIt2dWynavBqRZUNVVBt?=
 =?us-ascii?Q?LD3eRpmVjKMXB1QATYORUtFmxAmuxXFO+aglvMzmLC+2RJnyRkwc8pRoIZMt?=
 =?us-ascii?Q?QIzIXAcu+D0T03BiwDTFsPQt0XewA+o=3D?=
X-Exchange-RoutingPolicyChecked: OTMSMKqOwM9goxu82c2rFDcRBD2zdaDc5pBl1HU7zVKUr5dSTEUkzLRawSlZw30j6C6+BaY/J1uXVh499ovemdNWrV8dJMofrYNM38r/AMmNeblJJGx+FNrymLM+0lWVSJGGv2cti3PgB0X4g9ymaHvu+5XhYqJoEn/HJiyTVbvcp3+9vBIyVdvy6W69tjKSzwtIrP6fr9wlIMHFWwY8qKkqjCfoFME0YQUKnPilIHkOcdhKuBl2vHqwq6Q6+5tgkgt3UN7wHDXiAMogswx69LOz2HfwcKnay6pOk8HleMo/E5Nm6C2k2UfhOrDT1sKE6QZM0ip8Cx/h9IK+5zCYdA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9385439c-3c9b-4f5a-f6d3-08df50cfe41d
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 23:56:32.8589
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iBYvpnC3jk+ccIhq/I67P6orkHadoq2Npb6J/yjPTgle+ET/8TK3Xmgk4WI6PzxFQ/p1Y22TdzGFn9E4+CsL/4wFA8dHiKw/7jzFhwvkiv8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8343
X-OriginatorOrg: intel.com

On Sun, Nov 08, 2026 at 10:21:16AM +0200, Avi Weiss wrote:
> nd_pmem_probe() ignores errors from BTT discovery and only propagates
> -EOPNOTSUPP from PFN and DAX discovery. Allocation failures can therefore
> be mistaken for an absent personality, allowing a namespace to fall back
> to raw PMEM.
> 
> Report -ENOMEM when allocating the BTT, PFN, or DAX info-block buffer
> fails, retaining the existing device cleanup paths. Propagate discovery
> errors other than -ENODEV and -ENXIO, and keep raw-PMEM fallback for
> those two error codes.

Hi Avi,

Thanks for the updates from v1.

This has checkpatch errors, trailing whitespace, and renders some code
dead, so it'll need another rev. Please go ahead and rebase on 7.4-rc5.
I had a conflict applying your rc1 based version because there were
tree-wide changes to the devm_kalloc helpers in rc2.

FYI - 4dd10fbbeb9c treewide: Convert devm_kmalloc() family to the devm_kmalloc_obj() family


> 
> Fixes: 8c2f7e8658df ("libnvdimm: infrastructure for btt devices")
> Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
> ---
> 
> v2:
> - return -ENOMEM for BTT, PFN, and DAX superblock buffer
>   allocation failures, retaining the existing cleanup paths
> - correct/clarify the comment describing raw-PMEM fallback and
>   namespace-seed advancement
> - rebase to v7.4-rc1
> 
>  drivers/nvdimm/btt_devs.c |  4 +++-
>  drivers/nvdimm/dax_devs.c |  4 +++-
>  drivers/nvdimm/pfn_devs.c |  4 +++-
>  drivers/nvdimm/pmem.c     | 19 ++++++++-----------
>  4 files changed, 17 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/nvdimm/btt_devs.c b/drivers/nvdimm/btt_devs.c
> index d6b2f157368f6..c3c5cb686743b 100644
> --- a/drivers/nvdimm/btt_devs.c
> +++ b/drivers/nvdimm/btt_devs.c
> @@ -349,7 +349,9 @@ int nd_btt_probe(struct device *dev, struct nd_namespace_common *ndns)
>  	if (!btt_dev)
>  		return -ENOMEM;
>  	btt_sb = devm_kzalloc(dev, sizeof(*btt_sb), GFP_KERNEL);
> -	rc = __nd_btt_probe(to_nd_btt(btt_dev), ndns, btt_sb);
> +	rc = -ENOMEM;
> +	if (btt_sb)
> +		rc = __nd_btt_probe(to_nd_btt(btt_dev), ndns, btt_sb);

This check makes the btt_sb test in __nd_btt_probe() dead code.

The pfn_sb test in nd_pfn_validate() is dead now too. 


-- Alison


>  	dev_dbg(dev, "btt: %s\n", rc == 0 ? dev_name(btt_dev) : "<none>");
>  	if (rc < 0) {
>  		struct nd_btt *nd_btt = to_nd_btt(btt_dev);
> diff --git a/drivers/nvdimm/dax_devs.c b/drivers/nvdimm/dax_devs.c
> index decc70f2fe3ff..4d4048578efac 100644
> --- a/drivers/nvdimm/dax_devs.c
> +++ b/drivers/nvdimm/dax_devs.c
> @@ -113,7 +113,9 @@ int nd_dax_probe(struct device *dev, struct nd_namespace_common *ndns)
>  	pfn_sb = devm_kmalloc(dev, sizeof(*pfn_sb), GFP_KERNEL);
>  	nd_pfn = &nd_dax->nd_pfn;
>  	nd_pfn->pfn_sb = pfn_sb;
> -	rc = nd_pfn_validate(nd_pfn, DAX_SIG);
> +	rc = -ENOMEM;
> +	if (pfn_sb)
> +		rc = nd_pfn_validate(nd_pfn, DAX_SIG);
>  	dev_dbg(dev, "dax: %s\n", rc == 0 ? dev_name(dax_dev) : "<none>");
>  	if (rc < 0) {
>  		nd_detach_ndns(dax_dev, &nd_pfn->ndns);
> diff --git a/drivers/nvdimm/pfn_devs.c b/drivers/nvdimm/pfn_devs.c
> index 8fa9c16aba7ea..39b8d5eed7ef5 100644
> --- a/drivers/nvdimm/pfn_devs.c
> +++ b/drivers/nvdimm/pfn_devs.c
> @@ -637,7 +637,9 @@ int nd_pfn_probe(struct device *dev, struct nd_namespace_common *ndns)
>  	pfn_sb = devm_kmalloc(dev, sizeof(*pfn_sb), GFP_KERNEL);
>  	nd_pfn = to_nd_pfn(pfn_dev);
>  	nd_pfn->pfn_sb = pfn_sb;
> -	rc = nd_pfn_validate(nd_pfn, PFN_SIG);
> +	rc = -ENOMEM;
> +	if (pfn_sb)
> +		rc = nd_pfn_validate(nd_pfn, PFN_SIG);
>  	dev_dbg(dev, "pfn: %s\n", rc == 0 ? dev_name(pfn_dev) : "<none>");
>  	if (rc < 0) {
>  		nd_detach_ndns(pfn_dev, &nd_pfn->ndns);
> diff --git a/drivers/nvdimm/pmem.c b/drivers/nvdimm/pmem.c
> index 0766a6949b285..efdb804ad5d78 100644
> --- a/drivers/nvdimm/pmem.c
> +++ b/drivers/nvdimm/pmem.c
> @@ -632,28 +632,25 @@ static int nd_pmem_probe(struct device *dev)
>  	ret = nd_btt_probe(dev, ndns);
>  	if (ret == 0)
>  		return -ENXIO;
> +	else if (ret != -ENODEV && ret != -ENXIO)
> +		return ret;
>  
>  	/*
> -	 * We have two failure conditions here, there is no
> -	 * info reserver block or we found a valid info reserve block
> -	 * but failed to initialize the pfn superblock.
> -	 *
> -	 * For the first case consider namespace as a raw pmem namespace
> -	 * and attach a disk.
> -	 *
> -	 * For the latter, consider this a success and advance the namespace
> -	 * seed.
> +	 * An absent or unreadable PFN/DAX info block allows probing the
> +	 * next personality or falling back to raw PMEM. Other errors
> +	 * are propagated, including -EOPNOTSUPP, which causes
> +	 * nvdimm_bus_probe() to advance the namespace seed.
>  	 */
>  	ret = nd_pfn_probe(dev, ndns);
>  	if (ret == 0)
>  		return -ENXIO;
> -	else if (ret == -EOPNOTSUPP)
> +	else if (ret != -ENODEV && ret != -ENXIO)
>  		return ret;
>  
>  	ret = nd_dax_probe(dev, ndns);
>  	if (ret == 0)
>  		return -ENXIO;
> -	else if (ret == -EOPNOTSUPP)
> +	else if (ret != -ENODEV && ret != -ENXIO)
>  		return ret;
>  
>  	/* probe complete, attach handles namespace enabling */
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> -- 
> 2.43.0
> 
