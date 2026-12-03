Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796262909;
	b=2TrIANtBJGI+u2orrTIL6ndp/fDvhNAa62/86/Iwktmqey6J1HqupYlR2q048FL+yPM0
	 0U+q2EdBZnTtT2xf8yGQGYVUQMP/XM9XDLkUqsJE0FEhOI2O30Hxc7UBgBmTjymHqdpFm
	 g5TNFE4EotyrPmAsEimbvgAT9AKnVtZEs6BBQFIDtXQ7GStBKcX5w9uCY9YY8flY/OQ8y
	 lyTW+xxgIomg1TQMQp9cTDunPFYSO/ChP82O2u+x+7TSTYcDcE9dks5bdJFCo2BFlcjiS
	 hwLxEUmvKtxZiKtd10f3yFiJkUSKjroFMBHnqVqVO3lf0uqRP3VMM0+i7b9JPKFB1NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262909;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=6fTvBlHH/JP/1dOA8qhoNNnSpR2+2HVHa8OKihWx6WQ=;
	b=ysjIH3sy1PZ0oDu31VgMdafI2TgDhW09L2OrIFvudcspn/HIjagAJO12QYJYQQFg93rr
	 4f3nrjaRrOZyoXgCRtTWWr7BU7StaM52u5bnQtcz7ruCwOBVSDv68gztrR1RXAi4+eSKn
	 LP0LJ1llUzcC+21w2YKT3KCGNnVPIEtvf+mxZaW91q8ErrsyAC0Kj6S61d2zIZmmgSwGd
	 fBqGT7RuzC0LX7r1UosMCIGVH2293UJuk0JjK66qz+GxzifUob5AkgL9fa63izqctEq/E
	 J3JS+1jB/ER7jC7KogkJVpXiinYB1jmIVpewddFx6eKI0kTbDanQMKCRxyscPx5SURg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOPALlqN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE6B606A6AA
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 01:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE6B606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOPALlqN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796262904; x=1827798904;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=6fTvBlHH/JP/1dOA8qhoNNnSpR2+2HVHa8OKihWx6WQ=;
  b=ZOPALlqN+QPgfvCphTJPPZpZAqZLGD3AUYHJ55ceExrVn1bhFMGR4gnR
   Q1s0jfX8vshZt9Af/PLJMdHz46N65xjSc04hga9BgKU5iVObynD/vIo00
   V+kfjZ2ndspl9WV7cSMjWlJQOrFujvl5Uw2FFi43r3jl730iWVOYWwRwN
   86im4fOLmHLRPA0S05d7kuPQoNg+jwLlZrTQQaphLHA/17xIv6UMn71Qq
   E9sDgQRcSGydQucC+ul0+T4cEUpDAwJHQ2KyzxW+gDNEeAqFQOlJZlREq
   fnlCAaexULKCZQBnm1QJqwOcN0pqClENaUpNwvHoh6qZjmcUCbQqCfyOH
   A==;
X-CSE-ConnectionGUID: cRxNMlLvSyu7YliimqTE1w==
X-CSE-MsgGUID: 0BISXm0KT86b1w0/jcMFZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5095173"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5095173"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 17:54:51 -0800
X-CSE-ConnectionGUID: XrJOAZ8HQJuUjX/D21lr2Q==
X-CSE-MsgGUID: rDhdH8+XTneDZW7SRCUBSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5158044"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 17:54:49 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:54:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 17:54:48 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.15) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:54:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GvBqUrlfCNmLkr3Cf/p4dwHsbG106tjMGYtCPv+OE274z2WfEv2QCZpqBgnTT4EqaG0bkte07RFf3V9onpYienx7ITZAE29ps81oG+2H5ixxJ/q5kgdlHlP9CbT/Wd5uIohOxn40ttbV+ltEoiJZ1Vgw9elABnrZgEsAgLmfDKC4pi0wDCFj5OAELI+5j6QBdYLdnt3c1qZxY85eYw2w5hu5LBEQ1HCfFlm9/MsBtZldcn37yJ7FBJWdEkcEURBGO9U5M8EuBV/F+gj7NOoZyIjql1asA/rjET/f5kv8pYIKA5wmWIvpH4vKz/hE8PDr0lDbMmYaSxsr3BGOOrLC7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6fTvBlHH/JP/1dOA8qhoNNnSpR2+2HVHa8OKihWx6WQ=;
 b=RzVJ7P2IXryhAVX5CuerotisACHuMI8Th35+JVOmOsvAirL1tB8bIWvp3dr+lpXbuKXB5hEnBghEGKOSVJf/zYNc0pMGU+h+R1RdLGO+7yDE9kwAjR+svEDxBdDuZHFSHF7/Yq9jrrV7JNP4bZo8lvoEM5xyZlVsKBz9Tc6dWCehYB3l1ldx+gnwULJZdeY9jbEBf1H4cVy5koVzdj/Cne6z2JAJBZ+Ob7dEyXXjSe/y3jwYUga7om/dXtPP8odDw2+J0LLWnjuWjJXA+YPWUtcS7jkV/4rdpvOd+bkNAN2JDSbwfYt2Ih19WjFnPs/5qmk1gOdF8ekG4wPZPybY5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by SJ2PR11MB7714.namprd11.prod.outlook.com (2603:10b6:a03:4fd::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 01:54:45 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 01:54:44 +0000
Date: Wed, 2 Dec 2026 17:54:41 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Avi Weiss <thnkslprpt@gmail.com>
CC: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, <nvdimm@lists.linux.dev>,
	<linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] dax/bus: clear parent drvdata when releasing a region
Message-ID: <axDL4RgJY33u-1Ok@aschofie-mobl2.lan>
References: <20261028065000.580077-2-thnkslprpt@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261028065000.580077-2-thnkslprpt@gmail.com>
X-ClientProxiedBy: MW4PR04CA0281.namprd04.prod.outlook.com
 (2603:10b6:303:89::16) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|SJ2PR11MB7714:EE_
X-MS-Office365-Filtering-Correlation-Id: 364b43a5-1683-4e20-32d9-08df50e06759
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: RWWOflx+Mafm/HwbjSI5/A6BAp6BQdR6A81ZeCB4tyT3OiOipa0CbdoCiudZuZlGLNmc7AG/T0BKraIe5ZuZwFEvfWDoJ+2tz4lK7aOSrbZd+qCfE6KscmDHGDqnfBiT+bHspqs2p5pqgpPciXDLy0j6BsVTYyeV1R3GRhEfT/XSFxhFtfuglrwhKvDlke0vifmyAiekGPhcve37mrMNtZCn6VdIHYpnapU+/TadEEzl/G4RxTT7L6tR+F2G3kqYlpzScB6W8YKaAEQYR4KERxYcOQ4cXrg8fjNHK1qXN/ngcW5nJXX/wOVcyrOzB23FECs8Cw6vb6MR6w9Y+aA8EJbvGm0y82uZfPU2hkd1GuJD5nZBrzuNK+tL2jmwBLu/WxzAZqiyzq4nKraa+j1VOkwpbskHG1hwYz97TxokpAI4fT2d/6CGjPbB39GPOwLlBjOAorJsIf7crSHXht8lR3eLJK021HrzHIe6R7AzJmtB3B3ibyCoh2st16JuZCOmoxi1jOUTWyeBy7o/uaIOW6DUFuxyUsgGgh6kAqqpuTD7LYcri8Zgo6+rutJSZIKn9+vLUWICZvPUSAnfpwVbcHiIlntd2JPwH/e7hs2Wj5+h26bwW0ERd5PpojTjb5v4Pjl6/LvclLScpxjx2SpC3wvMlXUg26sy8b4woNEig4s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U3hiWXFwZmRGRC94VStVV1VLNzEySzFsUm1zbHZBd1djMFJnVlA1ZXN1T3o1?=
 =?utf-8?B?RU83RW9NWGNTcURXMWwwNGt3K1JCcWFHMjV3NFptSEErT0pPUmtLaFIxWEhZ?=
 =?utf-8?B?NlRRUitUU2JtWDc1YU02aXpzMzZ3cm9IM3FQVEQvR0hkZVV3eVJUVkxsa0Fo?=
 =?utf-8?B?S0Jmbkl4UHhIKzd5Wk1jSGtBZmRRZElZOWxrSWtuK1UvUUl2RWRWdHhjTmhI?=
 =?utf-8?B?ZkN3eTR1UFN3YndsTXUxNEttZDBlNGhFT1BYMlRFSXkwbjBwTHZPNEZCZjZU?=
 =?utf-8?B?d1p2cFVOYU90b0JxczN1c2dXc3dtTXFEVld6a2pBcklzZUkvZDd2RWRZS3pm?=
 =?utf-8?B?TkVnY3Y2NW1ZWjg3MzdzS05OWmp5SXF2MzRVNGpJcFlGdXFHL1dIdERSUmRk?=
 =?utf-8?B?NGovaklaMncwZVg0U1YxVHlKUmJJVVRQY093eS9TMmNTTzViVW80R2k0UDNt?=
 =?utf-8?B?UWhuN2RmcWFDNHBlMmp3UGlrbDEvV2dwWVJjVFNEZHhZZzI0dC9URERkNkt1?=
 =?utf-8?B?cDR0akxnQVNuVTNkOEpkb08wZ3lVcWtlK2Y0d2FWaWdXMnloQ09JbHpvdXdl?=
 =?utf-8?B?Y2RQbU9WdmpJTVU4YU1zRDVYNTNwRVJSMU1jZTNnbjdCRVFJOFFaL09LenBo?=
 =?utf-8?B?K2VOSmQvdjR6L1JsR2dEdGlYcSt4c2YwRG9pc3FVTkdRMDZFVHlKNVVNa09L?=
 =?utf-8?B?RVRubTVpbXhxek1ZOGRuZnowM0N2aEdQNUxVc04yQ003QzZraW1kamM5M2dq?=
 =?utf-8?B?Rko5TEt4Mm8rdG1RNWtjWVBrcXdHSEpwNGY1T3dhU2FSYURlN3pDTVBLNytr?=
 =?utf-8?B?R2RINkg1U0JTVTlaTXZBT29TSHptVytrQTVtYW5mSkdyMW9BMW04b1NDaXVR?=
 =?utf-8?B?L0p2clh3aUx0akdzdGtkblFBSGt3RGppYkhGczlYOGV4REdlazZTUUZEZU4y?=
 =?utf-8?B?WlRsWTdzUDJvUHNFUFVoTUloeW5QZG52QmROV01EbjRrZjJtRGM0UVJZK1ZF?=
 =?utf-8?B?N05mZDBIRldOZWU5bUxXZGYxK29yZnZFK2MzdThibVNjTHpzVDNyM1BqZ2ND?=
 =?utf-8?B?ZFpTZkVHV1JUTHVhN1JWN0Yzd1hWZnRmeU56RTlCTjNsb3pKWXhPQXZvQkMv?=
 =?utf-8?B?RFpnZlc0RUMwdmRCaFJUdmduSHdQNmZjK2RHVnljRUN0VVNOMG10V1ZFT2Vi?=
 =?utf-8?B?OWl2V1FQUUtaMHdHSkI2YkNINWlVNzZnR09IZitkb05WckpPck9wVjJnaUs4?=
 =?utf-8?B?UEd3SDhPcmZ1Q2srN0hKWWJ6cCtkK2JhZm9FNTlsYmZJT2xGd3BQUzJxZFhu?=
 =?utf-8?B?VGVGcXUvMTkrZW82NnRTL3FMckVlOXFxTTNRYWc0WW56MmRWek1DWTZ6clhL?=
 =?utf-8?B?NXI3U0tTc2ZoU0xDQWlSWkswN2RaMXI3VVppTCtUZERJYkFLUFQvQjg0OXA1?=
 =?utf-8?B?MjRzejF0MXZMejJYMkZwMklOTHJ0dnlGdWtRbHBiVklaOTBXQU9WbzI5TVY1?=
 =?utf-8?B?ZHB3SmdDQ2hWTENmY3I4aEhXWWNZUUlJb3UrQ09WcnZmMDBhUGhDSjJjTU83?=
 =?utf-8?B?QXNQY1hvTGNhbEN1TTVGTW4vekcycWtIVDBIR0dYbHBFOXdMbWtCaEJNQWxu?=
 =?utf-8?B?RnVLZHd5Tk56QlJPWDZSaWxqeUx3ZkZ2R203R3VDWGUzWmdJUmI1bDYrSSt5?=
 =?utf-8?B?REVxTnJyaHkva3o1VFU3K2pMSTE3VGpDQ3pmZzJreVM3dUVzREo5bFZBSTY4?=
 =?utf-8?B?Rkl3Y0doTEttemVHdXBvckk0bVFhWHFwSm5uUHlqcWorc2o5K04vVXl0YTYx?=
 =?utf-8?B?U0xNNzRHRkw3UkJYSTltTVAzanUyNkVhaE9NYkdveFBJdFVDbitadjFkWUp5?=
 =?utf-8?B?YXd4c2oyRXNhTzVDenV6SFRNZjNvVUJKaE1TVXFuS0g1WDVmeXNDNHNWZ1Mz?=
 =?utf-8?B?eE44OEk4OVlaR290NHNOdlF6ZXhMU3pvejNrRVh6N01UZUU2NEtqRzdjRm5N?=
 =?utf-8?B?aTZSSlBJdjBHdmpsTDU2NGRsRXNWME5laEFoM2lTbktjY2VXYld5L01hUThl?=
 =?utf-8?B?RjVJOGVBR2FEY1BsNG1ZTzM2dmhFUjd6QTBNaFFuTzJXUWhWeUdHaVMvMWNq?=
 =?utf-8?B?QXp4OU4wZlJESnkrL2crRE9ZOUtpb1lnSGFnNXV5RHE4RkFSZ2tMNVdkQkxh?=
 =?utf-8?B?aUFRdVltQ0FSZ0tmT3ZCUTA5b284QnZTandMdkY2M1dVTzA1WmpJZ0FZNCtD?=
 =?utf-8?B?SE90aDl6aDR1bEFlZ2xZbTJhTHJ2UDJRQndSdWVKYUdRYkdoSkpudnVYU256?=
 =?utf-8?B?RHRDU09IQWZaQ1VZOHR3YWprZTVsN1dKVFdHN2xHTkxkenhqdENzTzJ4YzFF?=
 =?utf-8?Q?FWfA71B+Sn5miznE=3D?=
X-Exchange-RoutingPolicyChecked: EnWnxvPoX/6NPCvBA/c87tCGamJO6WlzWAJee+6d4VpYyFWIedMjRUtwr/weINi3WybSExclZHl1epN/Cflw16bvi7kNWqtmpoePUTx3EP8XnrmyZzuAbG6asZTmT1AnSs7o+XDvEi8/5jtewg40jdeCiPQ0A2vEceUClIP+VAkQf1c2/YBWcWsas4ptqf1BvSotWhW/akvoNhl9NDfSBiDEp6vFJLvxn3dcRW8fFkCasXfLkrvxIOFo5aYUCNIxWirDP1R3MdgCTlcVWNyke39vxJeH3JT4YOlNsls2S88wqqOAeZ8krw3rLdSY4bEQPqoWNYs9No92hu+v275DUA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 364b43a5-1683-4e20-32d9-08df50e06759
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:54:44.8750
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UrQhHlzExP1m7E0iB5WgKiMChAR0EDWWYmnqcI4xG0mGZvNBHPwnAo5WFIiI/lGzmvWdClUjCONmCPzUMcPJbSSUXY2ZsEZ9c7KZqKcPXdI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7714
X-OriginatorOrg: intel.com

On Wed, Oct 28, 2026 at 08:50:01AM +0200, Avi Weiss wrote:
> alloc_dax_region() sets parent drvdata before reserving the resource
> and registering sysfs attributes. If either operation fails, the
> region is freed but drvdata still points to it. A later allocation
> on the same parent is rejected by the non-NULL drvdata check.
> 
> The devres unregister action also leaves drvdata pointing to the
> released region. Clear drvdata on both allocation error and
> unregister paths.


Hi Avi,

Thanks for the patch!

I'm not finding a way to reach a second alloc_dax_region() call with stale
drvdata? The PMEM, HMEM, and CXL callers all fail probe if allocation fails,
and the driver core clears drvdata before the next probe. On unbind, the
driver core also clears it after releasing devres.

If there’s a path where the stale pointer causes a failure, please describe
it in the commit message. Otherwise, please drop the reprobe claim and the
Fixes: tag and describe the change as clearing the parent’s drvdata before
dropping the region reference.

The code changes look fine as written.

-- Alison

> 
> Fixes: d7fe1a67f658 ("dax: add region 'id', 'size', and 'align' attributes")
> Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
> ---
>  drivers/dax/bus.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
> index b809e1a264afa..dceaa395760e7 100644
> --- a/drivers/dax/bus.c
> +++ b/drivers/dax/bus.c
> @@ -627,6 +627,7 @@ static void dax_region_unregister(void *region)
>  	sysfs_remove_groups(&dax_region->dev->kobj,
>  			dax_region_attribute_groups);
>  	release_resource(&dax_region->res);
> +	dev_set_drvdata(dax_region->dev, NULL);
>  	dax_region_put(dax_region);
>  }
>  
> @@ -685,6 +686,7 @@ struct dax_region *alloc_dax_region(struct device *parent, int region_id,
>  err_sysfs:
>  	release_resource(&dax_region->res);
>  err_res:
> +	dev_set_drvdata(parent, NULL);
>  	dax_region_put(dax_region);
>  	return NULL;
>  }
> 
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> -- 
> 2.43.0
> 
