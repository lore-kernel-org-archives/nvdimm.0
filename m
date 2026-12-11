Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796959663;
	b=jUhVdHTDRAptfMshVyyp+zWAun53Ym313t1o99LlFd/s7SMZ81glL3+tljLbgs2Ukof2
	 bsxm8jGSr47ytTreUim+8NHA0r0QgcBz1jmVf0yYHMtsCdyADRMHCXUKsEUt8o78IvCkB
	 9lfDboh3lYPH6EnACx3Uoj9T+0bEusyy5B8TtvpAIMrjGKLA87WD/dglcaVkSFHVk92aP
	 XmRIdqKAeBrUqSA+vmP0/nS4UBjtqJ0lzy0CoxWF7hqiTTUISOu6+JG+e7xPeO8kR1Cj9
	 5VuOSiM4qH/Zj/Uofx2H2nHWy5HfIYHweUq7YY0io4MBoV1Bf0uVhrjfOesE9/zQ6hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959663;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=kmY/1ZWEor/r5pIu2/o2zN7TE44dmq5841hAHphKiIU=;
	b=G7EhGOIWKKdqJoM/Iw2710Otl01dpPJCm2QwxOrlTurTnwKJbW+fTHOuOpoZDuodan7c
	 icvF6YsaBvmnj9YDIUafkAiO6X02/RjYTtT5HX74GwmM6IJGr15TLycfoyx2qyGuHieHP
	 VaD5O1vJaANtAuyYbPkd7f+pqb+4gr3WBz5WVKqvYYDqezkCnmvlVTTpPrLXcSGdCwhM0
	 ckMaCf5dbiC89qzHcO8F9o/IOEnIvhCpF5aA/WhUNNazzRCMg5uYkbLO9mOor8op8hFrV
	 jep6fawuJ6EEVRrEPpaCLb2LZdZQFQSluLjU+SudTctaExP6/aDGdsMKSuL27QVEA8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="GmV/Shk8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0311606A31A
	for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 03:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0311606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GmV/Shk8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796959663; x=1828495663;
  h=date:from:to:subject:message-id:references:in-reply-to:
   mime-version;
  bh=qpreZAeZst9A5YlK78HUh8dyu2Tg6c2DRxUsEkfWX78=;
  b=GmV/Shk8jO1PUAqg65mgpKxRqu+kOYiTD7TQpIhEKSMFoEn/NklvGOlX
   ISiT3LYqKr4XvR2cHqjPgsRpniGq8Flh7/RNGElI2zlqRTaI+C3gvQBsC
   14sYKw4petmbCWZY1UjFxJALyqhEo3EQU+3HchtmK8QGczn68wa8t0xoV
   yIEIWm/uyEsvD+UiGUw1MJ7S/9aD5VkKdyZruLcAAiopuO0PJ+YacmoJX
   8GCQdaMoa7OXEYAA/PrQCkmqox9kuQ51ioEhV0V2kOOzzpDfgCv/XHpJf
   xLW7qACM2XrDfJj9M+o5MSHk1o3oQXB/ZhZy4EopaWh8uH4YOV5y2yGwu
   A==;
X-CSE-ConnectionGUID: EB4cVYyiTTyjR7yJjpbWJg==
X-CSE-MsgGUID: vQFn28QuTT+cE4o4/z9qDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="415250"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="415250"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:27:43 -0800
X-CSE-ConnectionGUID: AEKxK3zJS9WIDQPlLKVuuw==
X-CSE-MsgGUID: QHtQeyLORheM032bGM2baw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15913457"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:27:42 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:27:41 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:27:41 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.25) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:27:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ssZEBk/l5vdg2uK+yZ9xuOoYi6HU8rJXvnive4eGmGJQQHJk5TBGcj85a5ycghQKcmbvVoJP2qPluqiKUOZoqm41bGbXHF6tRwtwDW20H20zJh2gNh+IYNGQOtda5n/KA9DGAFJq2VLG6CvJCHT+3eIbQ5GZpu56KEMzCORF16/tuCaEXiZxVXxL/YBl2vMMq5tWzReww35VCZIuwQ0Cjv9L8hL6W6ZOxrLjouv9rpXX0RQHvHjLn6ok9OJaoy65a7H8jOgW9EJF5PT+jFMHfG8Pqr7/UHLSxQ2zy7/t+zWppXnSBBpOUIv2XuxQxh9l+uxw2kxsYKuaYJ2GyCuOrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kmY/1ZWEor/r5pIu2/o2zN7TE44dmq5841hAHphKiIU=;
 b=niyeUU89RMediQQtVrTDcNBoWCLS/WTrjVHDwMsr3Bm4jpStvCXMJYcY5uuAKx8GGVYaeiGIPm4bGguS+9JIlQfrs7ct5KVwIGR7t8IjHscpDMSC5F8Pha1ey7aZ+2lo95yMYv6OEqrhizOuK8kbE5WDHoO3l1QcN7BNcV6wvXL+u8Bxke/jL1OX9h9KlU9k7wuWZzX2bMQ9HLolpG7Oyv/jmZRZ5MJ6FnQIX3sRycJlPCZ1yRhS3t0YV6zOi0euiYsP+BpyskQAXcTBZQAATK8EqlVGf0xOoEwTzQ2qwyE5y28DxJZS6dl4EGFsgTfpvom0Zfbv7qphBmedR5hy/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by SJ0PR11MB8295.namprd11.prod.outlook.com (2603:10b6:a03:479::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 03:27:36 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 03:27:30 +0000
Date: Thu, 10 Dec 2026 19:27:27 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>
Subject: Re: [ndctl PATCH] test/cxl-region-sysfs.sh: test a mode change of an
 allocated decoder
Message-ID: <axttn8HrHO3aoKC8@aschofie-mobl2.lan>
References: <20261207222913.669774-1-alison.schofield@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207222913.669774-1-alison.schofield@intel.com>
X-ClientProxiedBy: MW4PR04CA0308.namprd04.prod.outlook.com
 (2603:10b6:303:82::13) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|SJ0PR11MB8295:EE_
X-MS-Office365-Filtering-Correlation-Id: 0579ce09-5da9-46d6-1970-08df5736b043
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: EZtzMPBVqZsBQaJUcbO4xUgKvqQ9Zr23QZwLVnuBtjNyM0bYoHN94rwaZaDtHpzOTDsjmDOjxL8CyPhJ0L+0B5a9HXtxDlR1cpT36ZYYz3jTdHRcfF3BmnVfJPqEYf8petGVA8mfmKldZJ1/SRfyEpQE8avQeDEGVoTP6LhQINqJf87kfZJRzxeMIf/eUFvDBvQUEYQ21Phb8o8Z3D4pY3eO7O6j3rT5/HiPFeT6hXvRFzIHKbOLpBRmP4F+Mn0tEy/nPDMJUlZbWc7U9tr/vjYhjoA4yx0XmUlcYJmaUDpu1DUykg9qXiTqF/tVFgEn+qEAq+we9XrM9+chBAp6w4N2Aagxsw1A7GQyyLxOck6iGsw2YevUKdbnJ5fM3Njw0PCEtM2ZgQm4E/rHn7cVsuqUc4yZ34sgNE5SdEXqyAi0y0XNNxLl3cu29W8stvXbSKu/10EoJ+Hz5Mp48IeNMWk+a6uIsgeY4NSpDgB8tjRaGtOZachharXm4zXvXFSkz8i38YK6y77sPbF5ZLs5OmshkG0c/FMETl7hKv88HcBmr5/LpbFLK7PPPNZACv9f8+KuxHWa/RqcEszO4saLTdDhU8ZZ8ATCfkA3sVzodXE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?f6vBmfc5kbudKJfZiCBXZpKBGpM9oWRdS6b9cw//25bbVpP1ZJJcPHFg50Jx?=
 =?us-ascii?Q?l3mOQRIBeoklE/2QEOr+8Kh5Jp0lwSUh7+yq7SPnBJQP4HAacslYtj8/pQI1?=
 =?us-ascii?Q?2hV/NwUoXvCRykNjhG94Dxbld9DzTHg3TeBO1dSkJTsT3wDkZwEgS4bPDi/e?=
 =?us-ascii?Q?qd6Ioc+UsZMSxl/lO29WuxguEslKsnCSUd4TXas05+nLPCMuoR+b8W2czuyp?=
 =?us-ascii?Q?U8oKHaxRAOWtJ1vppLTE0QvNooBUaDcxDwafHQuV625Bul/KUfbHH/HB6qXj?=
 =?us-ascii?Q?Ep3jZHqFbUPzeBXaSy8x0Z2pwFcsIrEtOfO7hYLrK95zsQR3N0gd6QHBU+aF?=
 =?us-ascii?Q?Y2jk6AhACWCJZ40NvmLuOOfMMtPBTBAftRN2SAoMdU3zZVnUdvCQ6e6BxqFj?=
 =?us-ascii?Q?EZ/P0n7oxKQ8Q03Ovgi+ZPlqN7MENZJQ9GTps4WirZAANyaDlB48yx2Ya9Zf?=
 =?us-ascii?Q?7op5bPSSM1jXiF9z9sgo6BVzBPKCpQTFk6W7mr23Xk8uu7Z9N5nzeSbzNTZk?=
 =?us-ascii?Q?8rOY+OlqKh1o1MZcBhMkS1cgLu4sI95KuGMxT8pnf2lfnTadnjss9Q/t0C5K?=
 =?us-ascii?Q?YnE4jwuffu48sguuQcUKbjctBjOryCJjIFKYZKNHu6RhtenKYOsp1jqfG6HM?=
 =?us-ascii?Q?Jf82aWU2XKOh5Ll/QTOlel/qyAx7zanQ8xhz2QHWwDr5d/1XJP9/tyATGl9Z?=
 =?us-ascii?Q?C2Qmq5tEzzp+pYWBUEIWHhgMcEdML1+eBY/BigoxPT6mS+6auiF0jzn/sEOU?=
 =?us-ascii?Q?/xPfRp19IOR4G7ZSYPN3cZKgxqL3g7UtbEVai6xO4eB01+zQ5buW7qDzaczi?=
 =?us-ascii?Q?ROpa6IyvkNvXRLDg4Bn39MZ24knws2S3RG9b0C6ixck3fdTMKxOt6KuePfig?=
 =?us-ascii?Q?LsjaQbto0D/+wMValZYAsjQwiRBfR7VTdzSrLGDBOr9NKIh5FrAT+La/AkGl?=
 =?us-ascii?Q?SMX4m4uZPHAoh+ikLI4ec/xub85DAzcTH+ddxl0ourqCuyz/RiZ7C9us3P87?=
 =?us-ascii?Q?KFtWK0yDhMGLj6paRC7hQkHBy6+pAAf8uJVAa3x1486UCTuNlajEb/RQo/Bk?=
 =?us-ascii?Q?k5tLTPjTv2q39d9EPlry2K5rDAD4HZjMJHlKhZ5xSC93NsbOmny1jWsETSNx?=
 =?us-ascii?Q?ao5ANHhghtpFZ8sIPFzddJO3V2eHVNiy5LCKvd722NIp103L1RT3C/usZLVc?=
 =?us-ascii?Q?XGafqTvxQ4zJdgOK+HDTgkcriay/pie6oGOv7OMCtIQCl1JqkBRddit5JL78?=
 =?us-ascii?Q?YXM7+KQTmtNNp0QJHmXxPvsjkbukmJ5h9ncaTXmFxthZrEdJprK3KEtN9wte?=
 =?us-ascii?Q?Ss6c+KsWUzgGgf6ISXmkYYmXR5PtVRBU+LL8+D4nNGS/6waVmmHw4gP4f2A8?=
 =?us-ascii?Q?Y2nDATGGvAU2l0825yCByw5ta8hj5Jtel76mkcRAZ3sjFT1+gob161Izd1gO?=
 =?us-ascii?Q?gj4jOhsc66NOaq1kks5vgR3xzkSD8xtJ+TM8m9Rh2NEBY7h/R0TL0j/X2mzC?=
 =?us-ascii?Q?mJz6V89CuN+uQ1PrwmeZ1P+LBko8L7CYgkSWAxDlt8QYV44XZF4iEXOesln/?=
 =?us-ascii?Q?+o+VI+FoXauh1KWKmE35hztshJjQqwuaSaUn0fI4SqhMIcI1o2FAjIf3lVoi?=
 =?us-ascii?Q?ThdB7KoDcFcg2i/7WtBu0nwpvSeZGv2QUo5nVAje0O7wmZOLc2ToX9/BSlfh?=
 =?us-ascii?Q?n5fOjDfWVLMmIQvp822QLQlm9zkaU8uuppT/2rrsV0tC19kwvY8TKNBGtWAu?=
 =?us-ascii?Q?9sHdTzyE8fwoZn8zmBdG3Z5o5RkUhWc=3D?=
X-Exchange-RoutingPolicyChecked: pMfMnEd0B5s4kzrXiVXcje5wWavS4pNMmMsOE89w1gV+WNmOAdHrTF9PEFf7NMn5pQ+3M5ZEzIazrRw3+hkvM7+NIGAedBiCCulayU2u9xkHtdKfViT02+vwDRsfEBhpMnc6AdNx3WwQcONbJ87Lx/k4mMZ0rF1nNsQ/WhdpLPUphEH/Dfkpp0eMP4bIQQY2HHbnSzHV/fpY68becXBmBDdqRZGNnXFM3sgYaXWitSfeZWdlmmXbk/Gh8O9C7upervstJVAaVwbqcD24ELYcaLMqjUXo7BsmK15Tnba+qw4Bak3ELFU1gt98uncvYiBLdxYnDaTl3fjO0lWqlIqTfA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0579ce09-5da9-46d6-1970-08df5736b043
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:27:30.8397
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VE6Ea+0LFZX40WrNgNzvXhXQvBWXSYcL0f8E3fTz7aEFpa19OQ3vtuWagv5hkhz7sBA3kOdHE1uCKNasbEl+H+yumeQbs/+p7VEXsLbmpQQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB8295
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 02:29:12PM -0800, Alison Schofield wrote:
> A CXL driver fix in upstream review [1] makes a write to an endpoint
> decoder's mode attribute fail with EBUSY when the decoder has a DPA
> allocation in a different partition. Without the fix, the write succeeds
> and the decoder's mode no longer describes the partition that holds its
> allocation.
> 
> Add a test case to backstop that fix.
> 
> [1] https://lore.kernel.org/linux-cxl/20261207221547.669415-1-alison.schofield@intel.com/
> 
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>
> ---

Applied to NDCTL pending branch for v86
https://github.com/pmem/ndctl/commit/d93a18b

