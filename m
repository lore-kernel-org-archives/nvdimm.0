Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796352790;
	b=484fsr9ZP6pTNBPx3S3ogMOfBZZNYksfBCCn+kN8g3rfXfeMvgohDO0beT4bdSep7h8K
	 KzPK+wHVoIW0I/HlAt7/uqSjPwa/Jw+7T3qLjVrJ8DZmdFSmKaDiAHRpbNOHGWqdvA0P1
	 E7p0IwOsmSQA9Rc9Ost3ORDpiUvH0978tYZGhixyw890fWWf2gUTx3kKfQYmh2kbqkIkt
	 atxr3QCYL+G6AZ071SUn+OSK8bnpgR/mHcIMhpljMk0fSKYn6OpvLQQR24jcfUHjAchZ3
	 P0d4Vq1jSuxIQXlTvwN166nMYil86c3romGggfOjzy2gJwbpgSxY8KRIdMJcO+TTfTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352790;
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
	bh=me3bJmWG7pp+kkurSu+zMmJr0VbVYXzVY9S5TVbrQaM=;
	b=faKyM2nBFP4rFHfAptIPl3Plq86QqSN9gEFJqolX/Jt0nlSLpPQnHmgstcH3LLf/OXN7
	 ASFZVinqRHmx9LoMpNUOhni0NyD4je36HFHJvWxmj06zUVAuyCtHbHpLtS5oxzZyd+17w
	 9B2pmm4bwtBsEBa4ntlZLw0WbMgdGlWILXeNEi/B68Bd8Xd7Vt25+wP7yoDeTPyW66tnQ
	 2RoMIx9OvzIpjXoQ/TaGUXnacjmXTLTUtLYYBWKv3LIJ+ke5Ct2bV1NrTP6SM7UZEtTWP
	 77ymKkjCS3LGipJrwHC3GrSZT2y8W/VGFGaBNnNFV6dLA5QW45mSF3FRxIpj1k3d2wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsZqB5+I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FF4606A322
	for <nvdimm@lists.linux.dev>; Fri,  4 Dec 2026 02:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11FF4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsZqB5+I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796352790; x=1827888790;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=wcnjQ3Ev4tzuERq4kWrfOAmoxq7ws5PfM7vjLVqBPhM=;
  b=WsZqB5+IC8GmOQUR1nnFZ3pWsBPxG+MH4ugOEL68O/tdPG4cy6EgsoWc
   Svqxoa4V0uGloSUId/rifbY8/1iL9J4B98a80ZMmo6TARJDFzoUyVrkkw
   QWtsIFHBTPJoNrLvdU43howXRjwX+CwAE/sjBgSV+UEWYe7xDkhOydMZ8
   4IZrKDfGpO9XeAMVKW0792VgbqcMNBwXop5QIkcd4ljdEDWTLM1xbDovS
   2cxwhPF9rXJzxlk1cjjlZXXKkGAm2Ufl6IE6QfvEUg1d8JnRDypRPjk12
   R7KAy8ftPdfCOX3SxQECMLAYvhZxsm83lbpFLyuNgcVm4Vmf8h0ClsKIl
   A==;
X-CSE-ConnectionGUID: ZWHSr0npTleYCVpu8a+M3A==
X-CSE-MsgGUID: T2QNeLEwRXSw6SDJenzpqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="10187"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="10187"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:53:10 -0800
X-CSE-ConnectionGUID: TPPslDqMRo+pJ3w+VTSIcQ==
X-CSE-MsgGUID: QWDof8vUS8GX7DiKQ9zT9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14137026"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:53:09 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 18:53:09 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 18:53:09 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.7) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 18:53:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pDh110O28S2zkr9zeGpq5J4xgX6Gv+xjwiku5fnCrqB/X1O0wBkPpERkn0VCKhnyfnKLjhIeV5yW6oYSpZwEwj7psuuIk+qibS8xjnIOHU1nVfTAuUBD/fHkoTeWthjl7DSEh0bUdPcGTNNVpchPx3+vD30t4D6bcncIoFLIeIo0QAEq39a+ws/46Yb92HcBxhfSgkdKewCAnqocYqIvNUB86iJUS/DyEpFo/jPYBcIodzhahdWVAXrcUIsw2TouU4lZcUgjfsIGtPY/ECFEMsI/E4plfTpuab+11q3FJFumymiF4FEZIMzgwVStgF2mnA3xmLHIM1VIo9xzvfS47Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=me3bJmWG7pp+kkurSu+zMmJr0VbVYXzVY9S5TVbrQaM=;
 b=jTQlTTAG9wAtFCexV8znmT/xsCpAcQCy8z/xY70z7tGBxhUUSj302daSMsEdnopMLZjNM+grvunyI53kHWfEex1SWtL8cB3a8as2o5pDv7lU+3/WiROZ94XIW008Po5ELGYQX8hq4e4kjTjatLRO/zWCGPp0r+OsBgw80fbA1yuH7P6L2wNWdK1548TrC40kFKvfB07DStzbUUonc9oQcPuL5yps3vrEiKS/2w8NZMOqbz2iQfkHuxkZWHQ/5Z3aqkHxFFBTMbJLjN+cgRDGQMVmlNub1TUPR5Am+I5W+UEl2tjow94FeMVM6/RMbEMcdzA6FFeyAiy91JaNsTb98w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by SA1PR11MB5875.namprd11.prod.outlook.com (2603:10b6:806:238::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 02:53:02 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 02:53:01 +0000
Date: Thu, 3 Dec 2026 18:52:57 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Pengpeng Hou <hppiscas@163.com>
CC: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Ira Weiny <iweiny@kernel.org>,
	<nvdimm@lists.linux.dev>
Subject: Re: [PATCH] nvdimm: add missing prompt for NVDIMM_KMSAN
Message-ID: <axIrCVJA5Pqmypra@aschofie-mobl2.lan>
References: <179635015160.74470.1493242467117928008@163.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179635015160.74470.1493242467117928008@163.com>
X-ClientProxiedBy: PH7P220CA0128.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:327::15) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|SA1PR11MB5875:EE_
X-MS-Office365-Filtering-Correlation-Id: 3153eb4f-c385-48ae-c335-08df51b1b619
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|56012099006|261021121427099003|261022075727099003|261026140227099003|261021123027099003|10067099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: my0Sm8P1PSr6fEucuru5oNReej3PhuaBEXfbtPdEWpTfCdwsumzP8ypdfLQpLfUOjbh0vENGQ7yFfzHQOs76f46rqkm7pj4KQ3OR8EKoYfqRbF7fpsSEpHMwbZeXc9L+FJHsFZ0eCFNzZa5qzj4TaJsuCHBItd5T6mD78S89S0DUD0Y0t6ZFx7Q1WW6KXPQfp1ZfC0JOkwWN+SPlfIaYUJWZ/cBm/LSTLmhOTlDadtCINbVVsBeemV+gBqH98jzUMdLZDrZGfuZc6TVDiGBJOryn9BQi+H9OvpjI5wzqrZ8WPfaypFzCcLpZ/sGaMVi8mgsE4MmLoMjhlW3iWxv7EUBKy4/BCcLSObJ2tUuH9TLvem56YWAtnrpmv/FLf0OI2v3u5U9LxXwoutGW32tEbihs62cch5Ab3H/YWvkPkM7jMJ1MOsjE2lq8ebgcbyMYC+PjdgICt313vK7DNYRgHbLsqyvtH3YTpCdGv0BUgh/gMIf+FrzfFcvLqXNKdjfa5RgFfER28Ahcj+EqtlcZnXPMeXDOJ1wXQGwlV/KETYzYCDL4MR9tLnILf02mPtFZOKKqc9yyL1dtp233vJ5PsPtxZCnF7EX3HNWEwXDOkTuwswMY65S61BHkm9JH+37J3NaWQEZNKeoFfap502g1rVwM0ONq8/uU8ep8TelmiZQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(56012099006)(261021121427099003)(261022075727099003)(261026140227099003)(261021123027099003)(10067099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OXM3YkpaYW0xUjhnL3hjYlRrcUdQTXNoanQwTCthM0p6OGs1ZlVEODZkc1pC?=
 =?utf-8?B?MVR4Wk5YcW5KS0RJZUgram1WMFRaaXE0NjUrMkYwQkFsQThPOE9yUzEwUDUy?=
 =?utf-8?B?bHRuVHZ3dkpkSFVESlJiUnd5YlliZGJ1c2NGSXlCQ0M5VTlDVWovc3Z6aFhv?=
 =?utf-8?B?THY1aHdPSXNlcG1ObzBsbzhiSUdmZ1g0c3lQMGRabmZZdFU4a0s3dE4xTEl6?=
 =?utf-8?B?eEFzTFRWUWZNL3RqTFZReUFBSXR5SnZyb0h4TjFGV2ZNZnRnNWJ0SjM1M2s2?=
 =?utf-8?B?WGR2VHp5RHQ1SExLTnVGMFJGY0h3OVZCSDQzK0ZaeVlaMndVdlIzUHJTelIz?=
 =?utf-8?B?dlI3Z0xibkZQT0tBM2pjcytIK2xSRWFKd1FTK2VWZm1wODY4Vk1qYkJpNGF3?=
 =?utf-8?B?eEZ0Z2dRVENSa3JUZnNacEpJTWtnS0V0U1hiYlRMRzdPS1hvdmRUWVo4V1Bs?=
 =?utf-8?B?UGNEMEhFMk9lTHVWVEZvT09wbEFyd1NiRnhSR2ZDV0lOTzlkR0F1U3Fra0c5?=
 =?utf-8?B?cjVKM3ZVc1BzbVNSNmRjMkYrZVhKb2hkSzJqYXRZWDFZZnFWTlM4NDhEaFBu?=
 =?utf-8?B?WGovZ2xFUDRaR3JMOW80KzZocXpnNnlQcXFtd0lqVk1lNlU1V0QrdVFQbm9P?=
 =?utf-8?B?ODIyakZVWGsveEtSVS9aTVFYK0RMdHNOeXRhMnlDSTRodlJKQTVGVVNkRWdU?=
 =?utf-8?B?dTVGdUR3QUFZN2JDR25KOU14M0xNdVYvTGxNVDB5MUN2bDU0L0hHVmo1bkJG?=
 =?utf-8?B?NVRzYlZRRUI2VUtMMkpUS0NOZFlWaUVZZ1ZhOWdCdDBCcm1jbkUxa3hPbXpN?=
 =?utf-8?B?Z0Z6SjZQU0VXaHhhZW5ydzFkWGZISHQ2YW9sbHpMRzhvU0tUblZNMkUyVGp6?=
 =?utf-8?B?WklqMWgwdS95bEIvSUU2SjUrSjNYQjEwVGhqbnRKQTh1YmFMOHMybGM0SEZl?=
 =?utf-8?B?MDJyWWNGdjlJRzJiZEZ4VktMN1lva2dNQkh5a0toZXpvSGF4dk8rZXNtZk1C?=
 =?utf-8?B?eVdURWpYeW0wVHRqWHpLMGRhbDkvVTk0aXptU0x3QTdoaVRyN3VodXVwZzdU?=
 =?utf-8?B?RTFRVGhCNk9NK0wvR2FLMVBseCsyMUV6R2FaOFFFdU5lbEdXUTZQQkNIS1RC?=
 =?utf-8?B?dkNDTG1nQTVyaHV0ckNtckR6TWpNbUltVDlCdGtYd3RobmJMblJERjBkdmVz?=
 =?utf-8?B?U0JKRU5uY0ZOL3VPejR5QkFKUjFTcWpXT1oxc3FZK0plWEJZa0p1c04rUkRy?=
 =?utf-8?B?T2xVL2J3WDJMTU9zV0tMK2VyVDBqay9OeThWOU4zdjZLMk9Wb3Q1M2h3SGFN?=
 =?utf-8?B?ZnNmTnBnTXlSbVZrRXk5ZmVZWVZscEZzNjgwM3QxOXptK0FGc1FsM0dIeERQ?=
 =?utf-8?B?VFRTR1dKcWJWczN3RFZuU1hrRDk4N1dTeU1PZkwwRGtiaHR2dGJISWRoY2Nq?=
 =?utf-8?B?Q1ZLWGFld0dUczFkMFFweUFaQ0dlTFkrd3dNTWx4WGFoMmZvKy9hSmYyZk1w?=
 =?utf-8?B?YU5HWDFuZEdDZ0kvcnd0SWU0TnM5RHhFOS93aDl1QTBqMllSd2svYVgxMlNE?=
 =?utf-8?B?SkJlQUVFc3F6RVNPb2NySVNKcHhWV3BGN240R2RNRVoxVnh4bUxjRmtTalNV?=
 =?utf-8?B?MnpyM0t4QzhSV2Q4dlZIK2dSZCtOZzhsT3RvVHpIVHFqTnI1OXFUS3ptUmZa?=
 =?utf-8?B?RE9IZDhobi94NkRqd2hFWDNNTklGeklRbTc0V3hYQ0NvVEk0NmN3bWFNL0pO?=
 =?utf-8?B?MDFnVzZjUmZ1U1llU1R0bitmWDZWb2UxRWpOTnJSSThVVkk3ZW9HOVJHbFpH?=
 =?utf-8?B?eHpIakVyZ0tHbmVPTmt3ekdXSWFyWnhpbGZGbkxWdy9GV1BKcXAxRUN6Yk9H?=
 =?utf-8?B?NE82bnAzQXN1clc0c1pCc1FyYURwdXdqUzVmY3hoR1N5YVVpWE9rL2JETjZl?=
 =?utf-8?B?anZoK0xUSVhNd3NGR1hVRm0rb1dsQzljcXdRV2NoSWcwWDFrck81aEx2Zkhv?=
 =?utf-8?B?c0VxMmgrNDZMRmNMTWEzUzhMb2NsTUlSYi9HdVZObkpEQ2hla2RsQ0NUNmJF?=
 =?utf-8?B?bVgwK3ovZHVwVVlFUHB1Q29jdytkZVZaNjg4STJOS09KRlZkT05xMHQ2aGNv?=
 =?utf-8?B?ZnRuOTRKVzMvd1NVMXVtakdPL1ovZXF6dFJkMUdkcUhHSnhuVTRwdGpQc3Rk?=
 =?utf-8?B?ZmJFMFJXTi9yTHpJZ2R2bHFjY3VudlJZTFpyNTdOdWlta2xpdzcyWG9ra3g3?=
 =?utf-8?B?ZGJZQVczRW1iWEhlY2JjaHRJcms2eEZCTHZib3RKMHFLbk94N2Z5UExjTzZH?=
 =?utf-8?B?Z1hIVG9OZmxYSGJjaFlTMzIvcnpZeVF6SzVJMkFOemtLdytCcVdMOFdGZ1J6?=
 =?utf-8?Q?MCcN9Cxw2AsH/iCg=3D?=
X-Exchange-RoutingPolicyChecked: HR3rvZdO15VA6Awerx+ohpaXo1nLTE1RYWTo8Y0Py/yuL4zEk4AOBnlmuD7ir/9+kfhRFQTeEfoAHSwK8zZgkJfNetXqPqM1wd692t5+KJssYBkUa8sBUvfesfJeyQ6xxMuKkz/yrKh8p4v3Q9gwQZEGqV1tcED2GtWHTRjyP3tX6Q/gp3Cw+k2jhHWbhFVL/thhM1d0H+Ka2B+uJO8I/eDhkSTde0wnekhbgQQswFD/AxDo+jt4/sv43lorm05QcpCh2z8mzF8toInbKE64lo3PemPMICCbe2dsGk89SlJwtz+atFF1+t+wiQcR7qeZZLV4V/2GU0YaQnSj5K4dog==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3153eb4f-c385-48ae-c335-08df51b1b619
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:53:01.8654
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EEPBuBkKWOoy9ltfxm70A/7aj1QC+aprZv8lugkWBfND1XRGtb5W9XKmMoomx06EfL95KzZ7qIJHgAwVAVGnv1VW7Jmr4GkHlYnhPAL/+Y0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB5875
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 10:09:11AM +0800, Pengpeng Hou wrote:
> NVDIMM_KMSAN has help text asking users to choose whether to allow a
> larger struct page reservation, but its boolean has no prompt, default
> enabling value or selecting user.
> 
> Add a prompt under the existing KMSAN dependency. Keep the default off
> and retain the warning about persistent namespace capacity.
> 
> The issue was found by our static-analysis tool and manually reviewed.

Hi Pengpeng,

What’s the use case for exposing NVDIMM_KMSAN as a user-visible option?
What did the static checker flag? A bool without a prompt is valid Kconfig.

-- Alison


> 
> Fixes: c91d71363084 ("nvdimm: Support sizeof(struct page) > MAX_STRUCT_PAGE_SIZE")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> With real Clang 18 and KMSAN and LIBNVDIMM enabled, Kconfig ignored an
> explicit NVDIMM_KMSAN=y before this change and accepted it afterwards.
> Without that request the default remained off. This was a configuration
> test; no target binary was built.
> 
>  drivers/nvdimm/Kconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/nvdimm/Kconfig b/drivers/nvdimm/Kconfig
> index 44ab929a1ad54dcc94b2ee1f0aa45643311440d2..7db8fb321279c81565816226737c6dd93788df20 100644
> --- a/drivers/nvdimm/Kconfig
> +++ b/drivers/nvdimm/Kconfig
> @@ -122,7 +122,7 @@ config NVDIMM_KEYS
>  	depends on (LIBNVDIMM=ENCRYPTED_KEYS) || LIBNVDIMM=m
>  
>  config NVDIMM_KMSAN
> -	bool
> +	bool "Support KMSAN debug builds with oversized struct page"
>  	depends on KMSAN
>  	help
>  	  KMSAN, and other memory debug facilities, increase the size of
> 
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> 
