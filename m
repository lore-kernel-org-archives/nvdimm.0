Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071569;
	b=TkJE0i8td3aETU+w+Vf3vZZfNZCyZZlILypkL9kY90GgUEAMecNEZS+P90VA2j+At3LR
	 JQEG2i/Q1eZTqy/VmCa5Ue1N/FlBN4u5ivKFsT8CF4KsJ4+Tro1g5sl9Q/b8efiae7ZOh
	 s4oaV3hm5c8gQYEYSyG3w201wasZ/BWErRojXJXRC23NUt86kqBNsIWAO+nFd/G+Ablwg
	 8jr5tQFaVrhH6e20QLQQCjRYffduCvLCeMu05S26acE4FgOeD17EAJHrF/0gq870TzLKS
	 IBCCCFIIi6JnKwCuhAgL8VmJmL4+G3TuKyK8pDAvtM1UdfGhAJI6vYdgSeiBRl7xVJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071569;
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
	bh=6vOVrRy+c6iXRifeGYZ+EZHLvLQ3nT3AwPh3wmjtMcw=;
	b=QuMmGv0r4TZm9FmL0qPE7h/Nqz4VILYNSsOJc3gxHzyFYVIDak/WbtxXT44EG4FoUWLC
	 cxbS5aDu5qan1RBm+wAsWvUNHHQTGff7aqu8viPca+IMkUx7dGsiMD8F0G+ZHVRQ0T/lF
	 YWyttKX/ezOjuSb+4YlkAEIB5kgRaCDZ+HmkUrI6AEB+bSLw5XMRDpJQqCIeTklroxKyv
	 bL6G3wVPn+OViiZ9Wtd8jRw0zOQDuDbA/xsQ+ky5DiN+OVFnbwOKTsGA25k9h6UqGpKTu
	 2itD+tVl33AsLV37j2xWPE7w5eCbjtM1zdUGZeVmlSQmWLH5R+p6oiZAnU4za+MrhdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fFpSOU9Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E088606A31A
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 20:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E088606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fFpSOU9Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796071568; x=1827607568;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=6vOVrRy+c6iXRifeGYZ+EZHLvLQ3nT3AwPh3wmjtMcw=;
  b=fFpSOU9Y3y0BpVWRpNhv8QaoznjOy4Tk75ILQ5PZ3DF+WMX5SD8+MCCi
   dbniI0N0uG8NJl9jf91syyaMfu3B6C0NG/W7/MPFiaeHn8pvra3jBOC7u
   +yYoQ+yyavgOadaHjAQt0PGgrBcWerYzRk0T0rYUtxUC55ZAbpfiT0ZXd
   I7fb6RTfsBkAfV0+0zJQcdHSiTfjDP7wxImKuaYEew2KVzF4dltRe/YMW
   RR+lLg4wVKEygUKGoXock3uZ30OoHgVEY4+pa/UMTbW900rFGPdmERmtZ
   WXAA+0jc2cOuQ7td8RU9kXq5z5uqQlhTJCO2KhG6b2S28RZD/yr1UgNZG
   A==;
X-CSE-ConnectionGUID: S0aJh9zSSZetlmLeXdwdig==
X-CSE-MsgGUID: wbNJowxzSpamPDEZDZyMOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4806707"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4806707"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:46:07 -0800
X-CSE-ConnectionGUID: lhdCQAdIRiaxI+5t971n0Q==
X-CSE-MsgGUID: WTCZzYRuQBWNF+XEM48tAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13453496"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:46:08 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 12:46:07 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 12:46:07 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.47)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 12:46:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZRgjBsI/TTWjXDw2Jm1hkHTyFUSKQdp2FTbEpiXn9TPp2ciB4T5JxuKGFqzzD1IlzvKfltw9H2z8iw+9ykm4s3wztVZjq3hlALY5IpJTmUuOh63/x+3xXqWaWvROt0ESMMfE8u7BRG+pcEQNNS1S5h1okEoDElhOfSW0tTPwkAYcozoYch7EKCQHPmPseeslKsRNdgttYBX664g4zMx1x7WrnWZifp2IJ1Wj7OHdcLzH5+QsC3a2NjWlJCjnA+bvKkh0Vm6np5jPVfbZu+M/byY6zxCAHehg6Wq+CLWTexxVL/ids/bWTWyxFnyijns4HJ5RoQL/F8sG2BsG6y795Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6vOVrRy+c6iXRifeGYZ+EZHLvLQ3nT3AwPh3wmjtMcw=;
 b=AqFIuUikXxR+gk8pEudHoz7m5KkMWycXEafDhE1xLwaLtrwCJSxWbteYdfLYrEBgacB1CcyTXPMWis3cePnkPAO9jpgY75+O/D5GU8APn444wMrUu4q3ZDO07ujb5acGJF0ZdRt+CK+e+Zg9dHotcfAydnoEJ3cJaoV9TKSqE2dS/D8LOoQ+EICAU8ZkrRbdrpPdyeB1d0sKANs7gGUDG8pIDhRvw5290fYii+QiXn+zy1ZOnFcTjybsrHzh4jsYNlGlBGJabLqyNhDE/Ejk57plI+Xg7SyXrkr2qrskJbB2pCdl+/PBuElIneId6vW1B2Z4TajfMpW2hqo1n+aIbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by DM4PR11MB7208.namprd11.prod.outlook.com (2603:10b6:8:110::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 20:46:04 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:46:03 +0000
Date: Mon, 30 Nov 2026 12:45:39 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Anisa Su <anisa.su887@gmail.com>
CC: <linux-cxl@vger.kernel.org>, <nvdimm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Dave Jiang <dave.jiang@intel.com>, "Jonathan
 Cameron" <jic23@kernel.org>, Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny
	<iweiny@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, Fan Ni
	<nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>, Benjamin Cheatham
	<benjamin.cheatham@amd.com>, Gregory Price <gourry@gourry.net>, Richard Cheng
	<icheng@nvidia.com>, Anisa Su <anisa.su@samsung.com>
Subject: Re: [PATCH v1 09/14] cxl/mem: Enforce tag-group semantics
Message-ID: <aw3gc1ObD_K05Rn0@aschofie-mobl2.lan>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-10-anisa.su@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261104230445.66625-10-anisa.su@samsung.com>
X-ClientProxiedBy: MW4PR04CA0307.namprd04.prod.outlook.com
 (2603:10b6:303:82::12) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|DM4PR11MB7208:EE_
X-MS-Office365-Filtering-Correlation-Id: c44fb310-0b54-45df-fec9-08df4f22f2fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022113327099003|261022075727099003|261028144727099003|261009223027099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: OyivrdMFG+USyVxxsUN5QKqzy/LcD925kPCVLl9KpmZqh2RXh153WCaqQalhDbzV2sBPtKVafeJ+Sm4HX9rhiEMv7N8Ksufg2hkDnQkyPWxpwgrk5jeODeEaGt6JN1PhBB0104Qtv+EzcSA1KD4bctLGZ0jOcwPEYSArCverU+gGMJdma1JB208sjBb3abd4h5x7xfSUyp2qJ/kzHRlslao8qo4h7llwufKMo+oD9pwn0oGZICAoM0smI9jloaAzEBel28/43npNcUAT/zk+fd5kRpif49dieE2sgq9ZfxzrJQr5LD9V5/wMHZz5kEdnd7kQSAMaR5JvOR/ulDENOw7hGA+k9pHTD2NtL4DZaBoRT4yrfVcjGwMLUMGjPh3akVKKR2Lm9ABh8QSnlZTA1gBb5YhNoPyAx9leaX3N35OxxcYyP20zSuyImghi4KI6dBISV7uSzwnBhPHKpBqps5tomEh8GkKT6DXpZ9MKzRCiMFR+CbUs4nDmaWZY5b15/6x1AXRT7rIkE5GQmmADlhvUY8kl2MVUUSjmaZ8JGekV7AKVBzJ3AB5kqqsgVrI5LN5pX2Hq1i7F9Tq3+7OxcppyC6ZZdvfXGwMfybjIYEdyhLV1+r+VJrADKU98GRWzVu5XL+Gro3xbhZ+Kc4FbL14gTrwrFhbPsJgwX1rJvTc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022113327099003)(261022075727099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bzgyL2RqdGdVbXZCYUhNam5qd2FjTFJ2c0xSMVFHYVhVWmxiVlRLQ3B3VEp1?=
 =?utf-8?B?TjR1KytCb1JmK2xvYUtQMXlEbHN4ZmVCTzFCcUZpemFtZ3lKQ3lQNjNGTGYr?=
 =?utf-8?B?a1NpODNBMGE1Y0VoNVBDSUFsZ2paRHQzOXd4T05pN0pudjRVcUk1NzhHdUlV?=
 =?utf-8?B?aExZa1RrSld4dnZPcCtRc05WaENRd3RQanptZURtZWppZW40V3dPMlNaZ09K?=
 =?utf-8?B?RVZpa0NYa21JQW5xRzhwMWFGY0pDMnBwSGgvblBaM2VEQXdoeGRQMXhXZnJV?=
 =?utf-8?B?aGxFa1hmKzlBMC9TQU9HdFl5QVdNOVlnOXlTWTY4cys3TGhDQkJ1eGVvb0s4?=
 =?utf-8?B?TFZmT28zd29mRXFpWm0vcVBtY3hKK3BUL2ljZ29VMTlCNHBnYXNCbkdZbGlw?=
 =?utf-8?B?SCtjS3dCSi92OCtwVC9aSS96V0JmUzRSSm9zSFZwNy9tdFZzQkx6Q0IvdldN?=
 =?utf-8?B?OXNaMFRnRW9DanRLbmZZSE5sQlBoTlBMRFVXTGY2NTBlZUkvYmVFTGpKUDdo?=
 =?utf-8?B?N3FVUzhJRXNVam92aE9PWFVnS1U4VCt5Um1ib0lhZGVQSDFKT0J4VXljZExz?=
 =?utf-8?B?YnQxczhJMWlDV3FIWDlKUmhlWXo5eEoya2Jsb0xiMWhNNE9VdytNc1pHWElt?=
 =?utf-8?B?N1orZ0F1SE1kRUZRUEtITlpPUFZpN0VLYmJITmRGWGVWMURHcUxNZmdxalNY?=
 =?utf-8?B?R0RwVkFlTGk0ZzV4VTJBbi80UW1lK0pVc2Urd3F2UnRzOHhhZnNESWlranpu?=
 =?utf-8?B?d0pyaUFMbTNseTRnK2hIVExOS1NEYzBqR1lhdkxmeWs0cWtEZTJEazBwTjNX?=
 =?utf-8?B?WURtQ2VBNHdvVTVUbEJTWnJvMWdQUkZBN3pHS1RMem82b0RGVXhob3ppaDlZ?=
 =?utf-8?B?S2FUQ1BCVitzRjJ0T0xoci9HMlRsVjVWTWloMWJyclM3a29RNmVkbXF0VGlp?=
 =?utf-8?B?VTl6QVlabDk1VlNsbHVnc012UWphanlZY2FSenlwMzFudUQ2Q2JoN1N3akdM?=
 =?utf-8?B?WGE4WkJzeS9NRCtndWt0THhjY0tFK05hbllrbnZ6WWo5aERCaVA5WS9BZmZE?=
 =?utf-8?B?N1FLT3liYkc3SnpyYWFHMnhMbjlvODVPTG5XUnljK1lwZWs5dFNGdm5yeGJo?=
 =?utf-8?B?SXZ2WlUreDZNb0w5U0h2YkdZUVJiZExUWGxTTTVlaEJLR2xyK2cwclY1Qlpy?=
 =?utf-8?B?ZEhGeTYzTTRNamFPbndkNjZPWFR5RVNpZk9UWThmSWdCN05Ba0sreGI4WE5F?=
 =?utf-8?B?eWFibkliTG5sUGZpRHJjcHFsY2VIZS9ZOTlvZkwxNnUzVUpXTmgzbEJGaUl3?=
 =?utf-8?B?Ym5UYncva2FLNWJFNVk1T1crMUVoRVNoWDN2dTMzQjNnRk1rZUdlQWR3YzBv?=
 =?utf-8?B?eWM4bUpWOWlRQVg3d0xFTnRvYms1Qk11UDdiYmhDQURsN2RVRzZ6Rjk4NEtM?=
 =?utf-8?B?dWxxdWdwSXBKdUIxY1JBVkRSU2FVN2FKUzV4REFENGtpMDIrcWZjMDhQS213?=
 =?utf-8?B?UDdQaC9kTUU4RVhUUmJpQkc5UmU5dFR5cUZ5Z3dOd3Qvb1dPMi9mbmY5NHRO?=
 =?utf-8?B?YUU3YnVuYlo1c1hLck5rM1NnS3hIT0szc1dQb0R2aWlRS3czS0s5ZmU2SmZt?=
 =?utf-8?B?eFJCelc0Z21DVzBRWHE2WDJtN2sramN2Tis5L0xGRWRPMk8yckYwTG1ydkJu?=
 =?utf-8?B?YlVXbllpQWxXOVBhTjl3bGd3Qk8xdk00cHJOOUYyYzBYdi9yYUZ5Y2pidzFx?=
 =?utf-8?B?eHlCckErZzNJTUc0NWczNFczMDdRdk5GTmRqUkw4NCtEZktaSTVLRFcxdXdP?=
 =?utf-8?B?Qm1PWGZoWXNsR3oycXNSbXZ6dkFhSnVzMFR0bVJHd01uM0lUb1ViTExBdi9t?=
 =?utf-8?B?MENXT29McmlTd2lHNmtTWVRHamFNL0VKMDZFeDFwaWNGVm0rV1ovUGZPRlds?=
 =?utf-8?B?OWljM00yRHF4MFczS3hVQmpCYm5lWDdBOFhEWjBkZ25qNVZwdVdhSlBZZWU3?=
 =?utf-8?B?WjR6KzBKVGxRMGs4ejdFazJWTGVWVE4zVzRZTnBWY2NKcW0yT0RyQnpiK25i?=
 =?utf-8?B?YUF5NzNwaXdxZyttb2l0SDRYWjg0Q1VRTGVIZGdvaWVGN3dtQWNxNkhFNEh4?=
 =?utf-8?B?ZDhhSTNpMlZwTzhoQ3JJSGNYcjhGdFE3NE1nWTZTV05PTFZGUlViYlFCRmVX?=
 =?utf-8?B?cHcxeVJMbVJ2d1kxQk5xRitsOW9sbkZrTk9haWZsWVVYQVdhS1NWajhMQVp3?=
 =?utf-8?B?Y0ZVVGZNc1M0RGRKdHVqSTcrcWN6RjJva01KZ2VZekh6NVp6M2ZqTDZMOWNQ?=
 =?utf-8?B?aWszSXhoYllGa05nKytHeWl6SHM5WHJZQytnVVdhSlFlQkhCQmI2VnRMVTlN?=
 =?utf-8?Q?8BKYCiHTmOc9pSjs=3D?=
X-Exchange-RoutingPolicyChecked: jHjDzdNCSFcExab+n5GlxcmnhKS9NFSGOvmbvz1jbjKpnYfu6XebcjsrR3TOjaYZs8/LZXaup2l7Ny9evpXHbUHsTRAl1UetFGtyOaYQGYe1dn6SuIK+9JIS0vfCzFCtmUdUE5JNFoOpvHB9In/e9fDGkupoxKRN/IebOg7vdlxOBWV1r0DENaiMsVXYbthEgv3TerdS9wkO3M2HlKEaau/orCjNeoNE2i2c24QOEjDOtofuX4kiNts7w4tn22IBqYk9r07ap9IB60YHLMjN4ImSn7qfgUQwFI0ek19EPSV1K9tIsrDVkcTGpKVIt98fi2qqliecAXfbVrL0nLQJtA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c44fb310-0b54-45df-fec9-08df4f22f2fd
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:46:03.8979
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: umPjk6Kjh2gjTOTNBSo0KQamqA6j53i1MbnocV5usgBmuPjiuCI47SIGQFUvsPFID1LPVn49lu4+Myj6DzWczbc98s3EvqPWrmbtz64kkWY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7208
X-OriginatorOrg: intel.com

On Thu, Nov 05, 2026 at 08:02:33AM +0900, Anisa Su wrote:
> The previous commits added validation for individual extents.  Add
> two group-level checks to cxl_validate_group():


"The previous commits" depends on the series order.
How about something like this "Individual extents are validated as
they are added, but some rules apply to a tag group as a whole."


> 
>   - Sequence integrity (cxl_check_group_seq): sharability is taken from
>     the group's DC partition attribute (cxl_group_is_shareable).
> 
>     For a sharable partition, extents have a shared_extn_seq number,
>     which must be 0..n-1 for a tag. Any gaps or duplicate values are an
>     error.
> 
>     The field is reserved for non-sharable extents, and
>     cxl_validate_extent() rejects a non-zero value there when the group
>     is realized.  Therefore, cxl_check_group_seq only applies to
>     sharable groups.


Table 8-30 says field shall be 0, not reserved.

> 
>   - cxl_check_group_partition: verify tagged allocations
>     don't span DC partitions.


Func names in changelog read better w parens.
Use parens, or describe the checks without naming the helpers.


> 
> Each check drops the whole group on violation.
> 
> Tag uniqueness checks land in a subsequent commit.


This depends on the series order too. Perhaps drop or say
"Tag uniqueness is enforced separately."

snip
>  drivers/cxl/core/mbox.c | 138 ++++++++++++++++++++++++++++++++++++++--
snip


> +/*
> + * For tagged groups, reject allocations that span DC partitions.  A tag
> + * is an allocation identity; the partition's CDAT DSMAS entry is what
> + * tells the host which attributes (sharable, writable, coherency)
> + * apply.  Untagged groups are skipped — the spec does not define a
> + * cross-chain identity for them.
> + */
> +static int cxl_check_group_partition(struct cxl_memdev_state *mds,
> +				     const uuid_t *tag,
> +				     const struct list_head *group)
> +{
> +	struct device *dev = mds->cxlds.dev;
> +	const struct cxl_dpa_partition *first_part = NULL;
> +	u64 first_dpa = 0;
> +	struct cxl_extent_list_node *pos;


Reverse fir tree order please.


> +
> +	if (uuid_is_null(tag) || list_empty(group))
> +		return 0;
> +
> +	list_for_each_entry(pos, group, list) {
> +		struct cxl_extent *extent = pos->extent;
> +		struct range ext_range = (struct range) {
> +			.start = le64_to_cpu(extent->start_dpa),
> +			.end = le64_to_cpu(extent->start_dpa) +
> +				le64_to_cpu(extent->length) - 1,
> +		};
> +		const struct cxl_dpa_partition *part;
> +
> +		part = cxl_extent_dc_partition(mds, extent, &ext_range);
> +		if (!part)
> +			return -ENXIO;


Maybe the partition can be looked up once per extent?
With cxl_group_is_shareable() and cxl_validate_extent() this is up to
three lookups, and an extent outside every DC partition is logged twice.


> +
> +		if (!first_part) {
> +			first_part = part;
> +			first_dpa = ext_range.start;
> +			continue;
> +		}
> +
> +		if (part != first_part) {
> +			dev_warn_ratelimited(dev,
> +					     "Tag %pUb: extents span DC partitions (DPA:%#llx and DPA:%#llx), firmware bug\n",
> +					     tag, first_dpa, ext_range.start);
> +			return -EINVAL;
> +		}
> +	}
> +	return 0;
> +}


Should this also catch the 2 region case raised in patch 6?



> +
>  /*
>   * Realize a tag @group: assign each extent its dax-side @seq_num and add it
>   * via cxl_add_extent(), then online the resulting tag group.  Returns the
> @@ -1460,7 +1573,7 @@ static void extract_tag_group(struct list_head *pending,
>   * the caller to drop.
>   */
>  static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> -			     struct list_head *group)
> +			     struct list_head *group, bool shareable)
>  {
>  	struct device *dev = mds->cxlds.dev;
>  	struct cxl_extent_list_node *pos;
> @@ -1475,7 +1588,12 @@ static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
>  	/* Each extent gets a dense dax-side seq_num, 0..n-1 */
>  	seq_num = -1;
>  	list_for_each_entry(pos, group, list) {
> -		seq_num++;
> +		/* Sharable: device-assigned dense 0..n-1; otherwise by arrival */
> +		if (shareable)
> +			seq_num = le16_to_cpu(pos->extent->shared_extn_seq);
> +		else
> +			seq_num++;
> +
>  		rc = cxl_add_extent(mds, pos->extent, seq_num);


Is shareable branch above needed? The group is already sorted by
shared_extn_seq and checked to be 0..n-1, so seq_num++ gives each
extent its shared_extn_seq anyway.


>  		if (rc < 0) {
>  			dev_dbg(dev,
> @@ -1517,11 +1635,19 @@ static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
>   * added, or a negative errno if it must be dropped.
>   */
>  static int cxl_validate_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> -			      struct list_head *group)
> +			      struct list_head *group, bool shareable)
>  {
>  	struct device *dev = mds->cxlds.dev;
>  	struct cxl_extent_list_node *pos;
>  
> +	/* Sequence-number integrity */
> +	if (cxl_check_group_seq(dev, tag, group, shareable))
> +		return -EINVAL;
> +
> +	/* Partition equality (skipped for null UUID) */
> +	if (cxl_check_group_partition(mds, tag, group))
> +		return -EINVAL;
> +
>  	/* Alignment gate — drop the group if any member fails */
>  	list_for_each_entry(pos, group, list) {
>  		if (!cxl_extent_dcd_aligned(pos->extent)) {
> @@ -1559,6 +1685,7 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
>  	while (!list_empty(pending)) {
>  		struct cxl_extent_list_node *first;
>  		LIST_HEAD(group);
> +		bool shareable;
>  		uuid_t tag;
>  		int cnt;
>  
> @@ -1581,13 +1708,14 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
>  		 * the stable sort maintains arrival order.
>  		 */
>  		list_sort(NULL, &group, extent_seq_compare);
> +		shareable = cxl_group_is_shareable(mds, &group);
>  
> -		if (cxl_validate_group(mds, &tag, &group)) {
> +		if (cxl_validate_group(mds, &tag, &group, shareable)) {
>  			drop_extent_group(&group);
>  			continue;
>  		}
>  
> -		cnt = cxl_realize_group(mds, &tag, &group);
> +		cnt = cxl_realize_group(mds, &tag, &group, shareable);
>  		if (cnt < 0) {
>  			drop_extent_group(&group);
>  			continue;
> -- 
> 2.43.0
> 
