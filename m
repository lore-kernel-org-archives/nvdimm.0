Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797023889;
	b=IT3cyPIxCC7rDV+jQn5CuRaxPInBrtLpLanyBgCPVikI3uHm4XhpsPhcCumWmmVxL+4Z
	 Hh6aB/s4NF9OtDmTLsuEy2SQ14WPY9Q1NnD0AcxoY6DaWNq1vkSlsmDIRLy3jDnQgG+xG
	 JKnlGENvsp82pL5zap/p/VD87XTnY/gYNwXjkBsM4XoFILExu7y8zixsEim2BERaI92BX
	 gF/V5S4eb2rcaIM/fM0oxWqrB7WgJXm4puly7/9hHGzJAEzWdjb67lYpyhMazsla5TyWE
	 4Z867bkDHOJva3oiPeDYzQ5iEuJxfFkfNrnXOc+t+FopOBWUCcAewc2dqgA2NYEWmUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023889;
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
	bh=d0GinM+lxbLsTnLrWNlnfVxsRkM8HeR5jGDzYfibWRk=;
	b=ErlnE6pdOtW6AKSlO+ya2amhHgEoceUG7CbVSdWGRCNndR0k0i1UPjosEWZA/9i7H6lk
	 psB3j1mg+LLLyqen84hXlCEX2ZlfuvZ/bY4xyTOvYIOpi/mJE/JRmVPM9O0evmGhaK8S1
	 ADjxTEI8U/5vAFPE9YrwAKWXM1LRAVC14l/9v2cFXxx1UjP8MEWUiwxNi4fq1ixktQngm
	 U8LQahCmPSjsPA+QHDjMR848DnFEC6y04F5K+92Rv1u14CSVolyVmp9542Ag90qNqF9tC
	 utUQsYgRgf/D7S39BXtdyOaVVxTrr45upIfXsuCU+8QqSnRyJO7nSy/HMTdH/xfMmQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XQedPQTb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACB9606A31A
	for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 21:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XQedPQTb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797023889; x=1828559889;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=d0GinM+lxbLsTnLrWNlnfVxsRkM8HeR5jGDzYfibWRk=;
  b=XQedPQTbZRACCCqu1//3AZFnavC06hO9GE0ztwQesJsZX+i9D5yrUOz8
   cva58U098rY3lNxJ0pwu4LDdMes8NSF9OejYXYNGxsIqtwwcU1Az5ksxz
   awi0OQefeFYZCfyTreUrxL3VwZLjiEv7QpuhZCoe64zK9jpnIua5o2OWy
   LoG+YIc/NJvPCCeZlIufbR/lO3Zpu+H3T4jKDC3YaJUDaKRN24XMkA0cv
   KUiLEAiki8j4ADnDYNe05/gbKwL0U0+MZN4xzjD5yQyNxx6e1TKgJQw/H
   deGKz1WDQaGJCCnAyGT4gi1EnO00JOWA8j/mSwEmbG9Uq07MJyPjvt5ky
   g==;
X-CSE-ConnectionGUID: hnSNoLqOT7a+E0zONEbasw==
X-CSE-MsgGUID: 71RDnTxvRr629/CZm3KSxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5968609"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5968609"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:18:08 -0800
X-CSE-ConnectionGUID: T1eBN0acTIGl1LT6kPkBug==
X-CSE-MsgGUID: jWtb+10iRHa85VWDCgeLUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7479748"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:18:08 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:18:06 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:18:06 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.35) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:18:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QHn4o1pXf+wPqY3EFb+5E2Cu+TBws9VJeOFUxYUY04wh0ZsdXr6Kls/ssrktBM+sLcX5GPWlQl+5ay2GTHIWMwXbapVaV0RErb0/dFwWru43MENZ2Q9UPab3D4+rKW/mcNCei49szBlfSSvoE1yWRL8WrF0hSdLXjAL1x9YjR/odwHlRTO0gG/PX6Ef5UBwQxivamnNjSsijfQFL/XqVBAaU2QtxtFoF7mqm2TOwrZO7LZYcftl2UKPnRiJ71vpIa5ZU67thAX3xHoJ3eaYuXF+fKslswYHfCUX6gj0SPuG+CWlHPNBe+Rzn3h6P2m1qzHmzNFy/2BfdidCuqTZrzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d0GinM+lxbLsTnLrWNlnfVxsRkM8HeR5jGDzYfibWRk=;
 b=iMMLzCgTG+OQj8v0y3s9vqlUB03PuSM8+gfBpJkp1cOIqPMnH7ZHTzsJDUp4IYMJv5pX1T1f/d590ZGyNaPIYuHmLq4uzGcokYfP+x/Ay54a7Uar5wHyx6l5hZ1IrjF76dRnxLuUYkckyz9eOHxtRdsNxHvqak+KYaQDhYJ353BFDskGBH9N7siXoBM6lGroaLkHx1y8keiTcGaOrlagR6sPKeYUGsIbS5Xi71d2o6b8Sl+/7+mdbElhsy8PCna0vEGpm6jb8jNXzuKWWjG2oxUE3p+7JJX5yLsEiKuIQTYmE5K+R7UTcCrU8fAUADPXTnukhdVoWe1mzQpR03PQFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA4PR11MB8891.namprd11.prod.outlook.com (2603:10b6:208:56d::20)
 by DS0PR11MB7998.namprd11.prod.outlook.com (2603:10b6:8:126::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 21:18:01 +0000
Received: from IA4PR11MB8891.namprd11.prod.outlook.com
 ([fe80::1128:c90e:54:e8f1]) by IA4PR11MB8891.namprd11.prod.outlook.com
 ([fe80::1128:c90e:54:e8f1%4]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 21:18:01 +0000
Date: Fri, 11 Dec 2026 13:17:56 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Muchun Song <muchun.song@linux.dev>
CC: Muchun Song <songmuchun@bytedance.com>, Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>, Joao Martins
	<joao.m.martins@oracle.com>, <nvdimm@lists.linux.dev>,
	<linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH v5] dax/bus: Fix Device DAX range alignment validation
Message-ID: <axxohCLVRc4D0KT0@aschofie-mobl2.lan>
References: <20261024112555.2476001-1-songmuchun@bytedance.com>
 <40CEC9D8-05A0-417F-BBA3-4C05177F1274@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <40CEC9D8-05A0-417F-BBA3-4C05177F1274@linux.dev>
X-ClientProxiedBy: MW4PR04CA0364.namprd04.prod.outlook.com
 (2603:10b6:303:81::9) To IA4PR11MB8891.namprd11.prod.outlook.com
 (2603:10b6:208:56d::20)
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
X-MS-TrafficTypeDiagnostic: IA4PR11MB8891:EE_|DS0PR11MB7998:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b84b4b7-c16f-4a36-70d6-08df57cc3c8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261021135927099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: yAFarAJLX78wHkdFOoAj6yLut4qQWBWMNaNpM0jYbxNWx9cf/Ce6HRPWrRse+pYXfXdr3B6F+qoemm9QZYUEZqKoCq+aVz2NRlFCpfx28fhppE1rWCwzBaRJRvo4qlqCd0i2qbCp1CimLGxyhBTbq1VWZZVGKEPA5WHGrhXPhcQy6AEaLyQyBypD2Kuy6LJgFZw0gbqUb5f6pgSEITq7C5uM5CY+tAE0Ab+POu0T3He2uWSHEDUt2z9OoTp2q//sS9MqKyMvGYVa9KcZYv9+RYmhlqhD9VXSLxGESlhP2YZfmJlRUIzCIw8BDo34qNVMemOm2Et4cUXkaB6NqGayV2fxhnCTgsksur4PSgB+5xbZ5pitAXwd66pKmBlPfyHr+zUyT6l1NphQGfH5Zql+XtLYGM/2znBovFYJD/KkqLBUC7/Dt3QOX19jKzJbgrXKUPkbFCs3cAsl7xZqb5C5pUQ48jVZpyHVwedbZYPiSB3NfLxfwXRHWWcnAiQnTIuoCQAIGmmD7rBh71H8uRVG6OCePZcb2CJKZ9APMEQru3IiNmdqg7q4RHbemJdgr1h1wJOkkQd4aNH+qc4KFoikaPbnGD9JWSe/Y9mB1EqKCzNXEKM36Sz0Lg0Kw/ia0MeJ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR11MB8891.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UCtDMGpNMW5tVkIrcjV1MU5kTnRRSDFoTkVyR1VXTFh2b3JlWGJOMzkvVXR0?=
 =?utf-8?B?UStGZ3A3ejNCY2FDRmQ5bXdnVmt4WDRGNVNaalNva0RSZlZHMFExSzlWeVpt?=
 =?utf-8?B?Tkg0S3RrZm5BbDFyck5pWjVXUEp0WEI5RE5nVHNXWlpENVRsUmt2U2htNi9V?=
 =?utf-8?B?N3lTbVJlR2FyeExjYlRHNll2bXNKWklEd3JVdDF1eXlSekI4THRjS1ZXSWFD?=
 =?utf-8?B?dWZLbzhCTUI1TUloTFh0R25XZTE1dElZUjBnM1M0aXdPVTdiTEpGdENjYitZ?=
 =?utf-8?B?UmZyVUZTeWx1bVRKcUsvS1dPWHZFdDdDTWVDZzl4WElnM0loeFlwb0MyWVJ0?=
 =?utf-8?B?NU56QTJodGkvWnR5RThYNVpYNk1RVTFPNEZxeEsxSzlrOWs0VHBPcGlkemJk?=
 =?utf-8?B?M2x2OGxEQmVTQ0drTlZzL3FERzFVcDRTMzR6clo4eXlzdDNwWG53OVl2TWtH?=
 =?utf-8?B?V1owNi9VR2d0TXcwS05IUVNhN2ZwN2lzSVhMNWJreWUzNUJXRDJmSEdBZG5j?=
 =?utf-8?B?TmNQYlgvZS9sMjZ0ME5ZcXRqa21ZNEMrc0FDUDlveDVzR3lkdTZpdWRyK3lq?=
 =?utf-8?B?UW5MU3g3Z0dDbXRJSHFoczVMM0pVUmgzZ0lXUWUxOWpsMnFKS2ViUC9UUUpX?=
 =?utf-8?B?RFBPNUdBRFRzVXpVd0lLRDlyUjFLMWREYkhIYTNFcVc1UHNaenkxODd5Skh6?=
 =?utf-8?B?ZmV6MkF6M0REcmhPUG1UMlJsNnM0NWRHT2lINGZsSG5rUmlaaWhuTFZBU1o3?=
 =?utf-8?B?TVNNWnhLRUtyY2k5cm9qMys2RWtkcDVjUENzQW1ZUDlLQ3kwa2IrR21jYW9X?=
 =?utf-8?B?MlI4VE5wc2tZVHozL1ZaR3kyZWUvY2VhWE95MFdEU05vdzBDbUJ2V3pyaVBF?=
 =?utf-8?B?R1pTeWxzY2Z6cTVnWlZRZVl3QzBWMXJFY0NPOXZ4T0l6cjBPbTlHVlRJSlJT?=
 =?utf-8?B?UnRwdFpEN2tnR2ZRSFZ5Ti9OSGMwZ2tJZU1zQ2g2WjNNV21nNFBESFJOY1pR?=
 =?utf-8?B?M3pHZnEwNTJueFF0T1lBK3Q5U3hEc0NFMC9KeHZkN0RhVG9Vbk0rMWJnUlF5?=
 =?utf-8?B?WFFzNG9tMHlQL3c4NzlsTFh6WTdLdHZmbmhEOGxsb0Q1MTM5K00xK2VkRlZv?=
 =?utf-8?B?U3c0RzE2akl4amZ5SENTN285RGsvUXB3NnVpZURyN1NRQlFIL2orQWNhVTZy?=
 =?utf-8?B?dDAyYnphVmwyTXp5NUxHTzByeThqRmRDK2pMbW83MWY5bjhmUFdQdTlpLzJ0?=
 =?utf-8?B?TmtuZk5EVXBlWUE2eWVzODRNd0Q2MXdQN2xFVnordEZQLzFwbERuK2czTHJl?=
 =?utf-8?B?TXhnMDR0YUdNWTFEVmhiQi8zRVNuVGpHNE1LN0FlY1V6MkdDSEFpUGYzNDY2?=
 =?utf-8?B?K1A3N3o1Vm9nWm1jNjlZdHdtQnlEck94UmJIRUNMeDZPRlZMRU1EYkF3L2o1?=
 =?utf-8?B?KzJtaFp0TDQ5eTJKSnBGYjhhTnk4dkF3SVpFeW9RVjYyOVV1MG1FZjB4RTNm?=
 =?utf-8?B?aS9YQWlVU1BPK1JieUJOR0RwUVNEeCs1ZU84eW0zNVkrdU5DRjFYbThYSmgx?=
 =?utf-8?B?eVd5eDFtejlYd2RqSCtBbDQwaUIwYUsvRWtQeXNsbk1QVGlzRXV4a1FhL2xh?=
 =?utf-8?B?VVZIVmdBb3ZFR1RpaGZNU1BEQ2xMQ29OcjdKY1NTS2poQ0V5ZVpnVmdoUlZI?=
 =?utf-8?B?QXpFSjNzVUt1OUQxZ05qTlVnVmRqNHZ6R2JIQU11QUxOOSs5c3pWV21LUk1C?=
 =?utf-8?B?ZXFtRWtUbnh1RWlMOU1EUXN5ZThoUlJpOUpaSWEraHUvNGppR3VuTkFQMWFr?=
 =?utf-8?B?RnJLdURBMUtyVFYzelhIQkMxYXZtcmFSQWdVNU9mdzZyaktSVlkybFRKcTF4?=
 =?utf-8?B?V0JZOWFGMm1Ddzh6MmprbGxzYVVnM0ozTjRvQ1JrNGVMNGhGelpnNTZRODJv?=
 =?utf-8?B?Y0ZGUEdra1lxMk9mRVIwejYvQ0tmRm4vTUU5TWp2R2FqQnpSdW81NW9ZWEtU?=
 =?utf-8?B?VmxsR3pvN1d3MVkxb1JCdTJWbnVLTmdjeSswRDJadW55bTBuUEh1YkpPM3ht?=
 =?utf-8?B?T2ppZ01NanZlZzlFZENBR1VSdUZuVVJqRGFJckF5U0JvYnZyN3A5eWFBaUU2?=
 =?utf-8?B?d1MzakNsNTlzb2t5ZTZsTUpRQXVSTFJoWkZTSjdLZlpmZXBqMzZKWkx4V0lE?=
 =?utf-8?B?WktaNlZtSkNDNjNvQSsvbUZPV2tQaVgyV1FqcXFtVHJmZDV4VG1qZEZDTW5G?=
 =?utf-8?B?djBvWnRUQUVieHUwT2JWUjR0ZWdzdmI1VUdNMnpEckpYOHdEZEczZjNKNCtT?=
 =?utf-8?B?bjRaY3F5QnFxS3NwblNKSVI4QTBiYnkzOVdMaXMwbzJUOGViOTJXUE5OVG10?=
 =?utf-8?Q?VTAssMl5U/GotIeI=3D?=
X-Exchange-RoutingPolicyChecked: Hxd4+RZF6PU0fZY2jfP3zA3mn4Cfgds60+gY1u+CVxX/wJdCyfumKFEMhs1X52stTjJ3mf7nCJH/o1aJ71L35rgij867s/G1jzVF7LtmxLBjzjMCjLwfRGW8g2RmWKXRc+ZGjXklwR+EYQP4LxHP/2fVEnHaBV+gFcNxgDku+qYBrRv2fbY55NEmJElxlDrDLXj0EuS03FN7NM11zJ/NDZojadAGejzzLPBEAl9rsJ7u6W7W2btCdnL2cPwxv2go3Hml41G3byf9vgxvi5MC15cD8kuM1CeHqYB9yKPA0rhGhf4/GczRUVlNnM314ftnRG/Mez5Sej/zNac9jZtDhg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b84b4b7-c16f-4a36-70d6-08df57cc3c8a
X-MS-Exchange-CrossTenant-AuthSource: IA4PR11MB8891.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:18:01.4114
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cOT99Nq5OQc4JZhcmkBU1kO4iHRWjGgMjm8J855+P0SJ/njCFNHqYbkUVk078U3In8cfdN0m/mqCSQxvhQRHHfHAvojhqUsEeFPuyg4x3Ao=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7998
X-OriginatorOrg: intel.com

On Fri, Dec 11, 2026 at 10:22:26PM +0800, Muchun Song wrote:
> 
> 
> > On Oct 24, 2026, at 19:25, Muchun Song <songmuchun@bytedance.com> wrote:
> > 
> > Only range sizes are currently validated against dev_dax->align. A
> > dynamic device can therefore select a large-page alignment and allocate a
> > range whose start is not naturally aligned.
> > 
> > Sashiko found that memmap_init_zone_device() could then initialize the
> > struct pages with a large-page order for a physical range that is not
> > naturally aligned. A subsequent write to a userspace mapping then
> > triggered a kernel panic in testing.
> > 
> > The automatic resize path can also split a size-aligned request across
> > arbitrary free gaps. When devices with different alignments fragment a
> > region, this can extend a range by less than the device alignment. A later
> > allocation then fails, leaving the failed resize partially applied.
> > 
> > Initialize the device alignment before its first allocation. Validate both
> > the start and size of allocated and adjusted ranges. Use the same
> > aligned-gap iterator for free-space accounting and range allocation so the
> > pre-check and allocation path cannot diverge. Skip unusable gaps and
> > serialize size validation with alignment updates.
> > 
> > Static Device DAX already has a pre-populated pgmap whose full range was
> > validated against memremap_compat_align(). Its usable data range may begin
> > after namespace metadata, so require only dev_dax->align for static
> > devices. Dynamic Device DAX builds its pgmap from the allocated ranges and
> > must continue to satisfy both alignments.
> > 
> > Fixes: 6d82120f4156 ("device-dax: add an 'align' attribute")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> 
> Just a ping on this bugfix. Thanks!

Hi Muchun,

I dragged my feet on this hoping for other tags, but I was able to test it
today, so tagging myself and applying.

The test today was w QEMU only but I do have a test case drafted to add to
the ndctl unit test suite. I'll cc you on that for review when posting.

I applied with two small edits. I updated the commit log to explain that
the old resize path could succeed and leave misaligned ranges. Also, moved
the to_alloc assignment below the shrink check so it’s only computed when
growing the device.

Tested-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>

Applied to libnvdimm-for-next:
https://git.kernel.org/nvdimm/nvdimm/c/01cd4a8c05a0

-- Alison
> 
> 
