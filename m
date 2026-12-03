Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796258259;
	b=O9MQJUwKvuSjsuYCb9oeiyJpgInRanWFSB4aGkSXSfnsX2GLTC4jLpL0yf6uailT3PHB
	 nVld9IjNuhD2q4UPDvHFRhTnSF9kb/RS3yhRngOp0a3JKWGb764MhRXCr0XhW9xF7Pe0z
	 ODp70r488hricfYSefto148pA5x5Cuh+BmpAwBrb1c1wn3EyCQELpoUcbAXlFiNxckLjh
	 XlzmLaJELSfoQ7015tuC1bg1UVIvBqxAOcGpIMBdoUZAf4nPPCzY52Qsd0lcyObA1Qjvb
	 kcrMSnrBE9xt1BSDwcH6pSbg8cKNMEngVEhPNGNsnhs6TPxvq3tSwu6Eb/YHRA79UHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258259;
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
	bh=9mLGrlqbJtFw7MUWCWWIOX2T2yd3CqnCaGHhWWD33hg=;
	b=kSsJHNoTv+IWTOKAdZ8KnRwXtVlDxFHFzplIk/KSlIhABuHTgTOtLktETxG5hKmGiYtF
	 ptZaYH7X0YN+vN+lFTzQkx4rJFCALZRdyWfsKe/FmXtnIh3wG3/2C1yQ7IiLjiJBJehdF
	 rntKdenwU3qB0pkFM3PnhYJm5vvgkg1U0CY11cCdogeYEN2izay+yhDhPD6u7d5Dq4CVD
	 DyzKioqflwo9g23dwRBaA0oKcjyDNMr+x2x1w+8U6vwTmUQ9nyYHFUCT0/UeqcjeGib1X
	 ZoOQ0tYhiPLAmx+SylppX+w+To0OT7NWSYlZEeABGma0HAy2baAdPIjI2XnZl32imPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oFEZ1ZZa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3139F606A322
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 00:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3139F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oFEZ1ZZa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796258259; x=1827794259;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=9mLGrlqbJtFw7MUWCWWIOX2T2yd3CqnCaGHhWWD33hg=;
  b=oFEZ1ZZaH4pVV308UyEjyJroKzyNiZ8MgqHZTIGg294AhB0+TTYTBQgO
   PckcjdRMGv8iYHBHiPBYHGgxAuKam1eyFZwbWHSn4BMJYhaYdlDCQs7Xb
   grWmOI4IgtE54hwpuZPAvipY6S5nnyuwKuWfrTmSCkDDo2VFZl6nuuytW
   Jw6N9i64y+ZsNUaCHPtBMOv4LFlRkuBt6CWnCgd1BTCQiPas6520BwjVc
   DEQBG/Dn1ZTpLoZTA3EisLuOvTqUWonAXx7Crt0GGas6EAD1MeLt0iMmM
   /IUTNKrlsVh1rlLSaMEnTzvSeMZKCVlxV7OIb7jJO05zG4rKOgwGZcsld
   w==;
X-CSE-ConnectionGUID: 5QPYcWrASOG4rMrcp0+FBw==
X-CSE-MsgGUID: +4oUaWxYTBuh4tc/7rpy7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5108888"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5108888"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:37:38 -0800
X-CSE-ConnectionGUID: ahpVnXtvQN6GQgmyWHposg==
X-CSE-MsgGUID: jvxLAHveQcOmhZf0GYlxzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13908835"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:37:38 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:37:38 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 16:37:38 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.43) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:37:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZMsk4W+p0oavKxxJAufklwW6eo5V1yMADXhOhPkA1TNzdnv8zWhpNm39xq6DJxKbVw18mzg6iYETyjgHfop6qrq7QhkFDldCf6cWK6aDVl5x/HER3e9OxY0D9x1wEOY/T3se8K8mwGiEeVzSihggzqtiQDnaZc62kNvSizhgwYkOLUdTKBtZ4dbiOaDY7MYfxaA5n7S5lNwfSCMgpNIrXsmxKVLqbk0lWrWAwhkxvAPVMI24DTP+nE82clrQkUmPWvbRomwbwHQMrjRn8EF3zbsiIJ0D6VYt6++Kwz3rdblDARp6jFiHVptkwXpWz4T9rrYzi9pr91r7yqNiJ8wb+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9mLGrlqbJtFw7MUWCWWIOX2T2yd3CqnCaGHhWWD33hg=;
 b=QK8l29Dm8UC32aIKetO0sWx9E5JDKgk3uFXw5EuVkrA0VZe1qhZiK2+IFrnO6SyVPd0zvehooga6pSbGM/82BdDfEhqmTt/o1G1YS7eKjq39cHVfawGle9N1Sw83RN8cYd8pyGIO5DdwsK7dRuKxAdI8QtdSJLHh+Ubuo5DzGiM/GwVZZ7/ZmFT/WHBkLKSn5foaaAIT818t6Bpp4RGXEDraT6VvhOXMz8OsYO0SFHAv18L3CPXWOzJmWUEsqM2Ls8DiFH1X1M6OFFjxT+v8JUnZpDOSFBFOtwxfiehj/k2sQLZhmBr6iQ7rlH+5Lzi3uepmhpxLluJfiGRZtXLyjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by LV2PR11MB242941.namprd11.prod.outlook.com (2603:10b6:408:3a8::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 00:37:36 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 00:37:36 +0000
Date: Wed, 2 Dec 2026 16:37:32 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
CC: Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang
	<dave.jiang@intel.com>, <nvdimm@lists.linux.dev>,
	<linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Dan Williams
	<dan.j.williams@intel.com>
Subject: Re: [PATCH] dax/bus: Fix size_store() error path locking
Message-ID: <axC5zIb55RFyp5iK@aschofie-mobl2.lan>
References: <1c8cdb292623bfb846b1b8c7256a1002f7eedd6b.1795994997.git.bvanassche@acm.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1c8cdb292623bfb846b1b8c7256a1002f7eedd6b.1795994997.git.bvanassche@acm.org>
X-ClientProxiedBy: MW4PR04CA0103.namprd04.prod.outlook.com
 (2603:10b6:303:83::18) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|LV2PR11MB242941:EE_
X-MS-Office365-Filtering-Correlation-Id: e38bb8c2-2c81-4cbc-328b-08df50d5a054
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261102123227099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: hs5hkKiSYR22OL9nnAkmls2XRFY+5DzhRrMuxrVtUtrjWYbrUF3kX2uTtiIut5JJiN9AlSeftgEq7GejihUmCUYig2S8vnDzvgfNTGSU0Vg7kOyBOIjG7FNjPEIXM7YSKczHTsWAdNc0ulkvlQgAVFVesWIHiVg2AmAQjYMIJi1ZKD4LJ+taPPg8nnpIWbEYC12yWYnGPm84MIs7LXVWtLfhF88kxYVmXX/L2sWzzkI6AaE83RaXnQh0+lZqSUwo8ETHVGwT//4LKEKh8PRPbNN6LPJaSJehSRmv7pnsGiX5JSqytnbm9+8T/5jy8g1vvb9Yt9nA24CeX4uflu4TbrG2TXslSbi6dbVvsQaxEsc3gx/Y5qR2AGMvGRvwinVPBUJqIvnAVznPOCMUK5e/U5UAuCygWCZrktTFubhbVjCSf3+SwtDzixIj++DRarnuswzfshtOydL3gZE3YPbxucVSLg6DT9Di7xteBZHGCUxdVKL8jx24PTyoKxTJeTakLhhWXtobYJzu2Mzned14AVd2tonPP9a6PV/43HhIeCYJnaHxguFMQgWGQLdVVSLRaZlTLV25NaHrPt6H7OFCwU9wkDLqfMFmbI48cqHi6yA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gN1Tr8ypprkas7sDOW/GixdjJSLz9cHwypXTqA2ePoTDWoo7En6LTPT6GEuO?=
 =?us-ascii?Q?8yp6nRRhaIMJ2m4RaqjR5n/9J3/lwdyHov4GYghV2MR1rbiyNLPTQ5RPuC2q?=
 =?us-ascii?Q?YNz7PDktH2DpmrsNUUnpwzneMtjP9kFrNsUu1iYkN71JuKmbK4HqDKt3FVG0?=
 =?us-ascii?Q?IukTl15m0PkstrhYlRJHkyV6LpQm0e+7Vqbdz36/fJK99z9v+zycZdHTrf3h?=
 =?us-ascii?Q?LBtaBAxOxUVOzmtJ+n9Fz+eZn0FeAiiCCKcemd4IXQjrII3pyzd1cJO+PtNE?=
 =?us-ascii?Q?2cqstZJPsXNjpvWdG+ZRCTQauv1Eq8pO26/3U1TBCcWx2Pm2p3aHX5nFG+Zc?=
 =?us-ascii?Q?1ZfGTsDi13SUvu6wZphbeOLYZwNBJnsV7iM2BdoDbIF3GGvqo2qiuhvYvKya?=
 =?us-ascii?Q?ovDuTDH4S6+Y2ebQEK4XOKO73wvsip49IMAx3laqghveUryikCyR7maxMe7g?=
 =?us-ascii?Q?5GLzaJpGvogxUYiBg0coWuVjGFkkzmzscE49kT9EoKfXPBjB8DbWFk0OlnKi?=
 =?us-ascii?Q?Yp+xxuakdc6VwomdDKeO6lWK+PUNHpuS/tvuNa37wVn/vWFJGWCjo05GvFpN?=
 =?us-ascii?Q?vzKkvYhyOqgxlX168A0ZBi0moDAfSDmfbXdiRjx0Xx+w1UgVtHT/+bEmtM4x?=
 =?us-ascii?Q?0vyqyf8S269yRGpA8bo+8oonzRPW0k7kMPNxZ8K277BRBbD7HUqOCsdRwwSu?=
 =?us-ascii?Q?yASVU/vFJRbczm+ax/G9dF2Lr4Ra6OBsoq7fmg15wj2O4nnvemvrGy2dlks4?=
 =?us-ascii?Q?l0jP/C6ZqB4thAvYsscqCoM2HUSlhKRqsWE1mYy6NSB4xq67HpL3AlrcTxgo?=
 =?us-ascii?Q?bYwQoWodjkjrXky420AzSh2lqa6uUfdE5FltMbS2Axxc/AkLkc2hzLJp2GEG?=
 =?us-ascii?Q?B3agEh7QaGfJvErNfr22ZT7LHc4qCQjS14Sv/+0gc+qK96yNBCiW8MXkgKNz?=
 =?us-ascii?Q?IDHLLflj3m4O8Cm5RZN5hn7dpUxf4d08HlnjtH3iGsQrK284nJuQ6fOMacW7?=
 =?us-ascii?Q?wJwnxhzeNc7SPYe8BurZfNoPpqv+sFkvAwTnWG0VwgUoSKumvO4st8VCp0lF?=
 =?us-ascii?Q?LjitnOLdqVIPcmHAnyRUFfQ+ZK6NZD7hJwyORf3IAkyvOc9sz0T9SkbywvTu?=
 =?us-ascii?Q?6kwN/yKmoBA01wyP0Y5cDIjfAqE0fiWWEGQHRjVXDDZKL12fQD6cP/dRNad4?=
 =?us-ascii?Q?F70BC/GOhRo1bL9EItawwi1vvHbsmY3Xbjyrf9z6k2rv3r6O7bgHnojIe75Y?=
 =?us-ascii?Q?1CZBi0iyeVHCrTEpZPWfmBlYxqhLMtFzV7P5YcqM0+BeRTG4AeIKwbJEEfHk?=
 =?us-ascii?Q?l49x8i9O3nKXGiQ07DKn6rjC5B6e0OnPGa9hO67q3KxdZLLACvOszTka1ZLw?=
 =?us-ascii?Q?duOLhRYNvmmGIVxUBkKdxwnjViXJLOBpWzUDHfk0moxrsyPNOAorTNRN20YC?=
 =?us-ascii?Q?a5KNsD1ApiJhJMkEjEYP3pHFm2W0bswnFnvk58Ofqk87Oxjc6idwNoB2S8TK?=
 =?us-ascii?Q?sYWuqM+rn2sQaOqFG6lPnTWR3XrwNMwFpXIZgVHBaweyPT6hDBikt+oah838?=
 =?us-ascii?Q?PWfhojBXjVuMKTkOSKd/eK1UcHpvcAFeoItnGIXeMKceHWknxfM3S8NUHp62?=
 =?us-ascii?Q?jNjQ0LJUgKMX/tPostut85QNMJoOhcdYQO+s+iKhzrqasHtA6Mw+Zg/0ncvF?=
 =?us-ascii?Q?6PIF3qcJSHL5+Py0MiTQAA69E0mc+3egqrhT+e5KuMMqgwtBtprKiTluk3Es?=
 =?us-ascii?Q?OC/c0xTYncxUkEmmMtqqS8gLOkU6zZY=3D?=
X-Exchange-RoutingPolicyChecked: UTK4Ops+gZKALd7luzSQyC0IXTfRGf19g56EBU/k3YU8rQxiE1XmC7Jy42XdrYmeB3iG4pyFx6yYumcZ/l49p78TERBeDVi3u02YhQ1538aN/IQW2E+QobkQGFN/bUyPfU3vdGHV29jQc7vJitVWIy4x4DzLl1SSJtQeRMjDNMvFjxgAIU99BvEIVeDEftcUjzpbjVHHO0sfX+uXzoFCZHiC0q26dkl3dff1Yb0VUustans6/I2MONUiVLSzJ9Wr42GjNPE0wY7MpF2gD6qT89fGttOwoMws5sdJd+n96L6eZdFMxR63mf7S1MN13K/wK+EYLVWKkDNMItBoi52hEA==
X-MS-Exchange-CrossTenant-Network-Message-Id: e38bb8c2-2c81-4cbc-328b-08df50d5a054
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:37:36.1767
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yIvARJ6IrVEjNZwTfh0JZhR6eWgExEWHWbm0pIBq7TRZacwnagVG1AsXeopsSeYk/MU83479epB+7Q7lGo69MinM20Cqd5/ylUfkfTCXpwk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB242941
X-OriginatorOrg: intel.com

On Sun, Nov 29, 2026 at 03:29:57PM -0800, Bart Van Assche wrote:
> If down_write_killable(&dax_dev_rwsem) fails, size_store() jumps to the
> err_dev label and calls up_write(&dax_dev_rwsem) on a rwsem it does not
> hold. Jump to err_region instead such that only dax_region_rwsem is
> released on that error path. This locking bug was detected by the Clang
> thread-safety analyzer.

Thanks, applied to libnvdimm-for-next
https://git.kernel.org/nvdimm/nvdimm/c/9e63bbf25119

with [ as: update commit log, including adding user visible impact ]

