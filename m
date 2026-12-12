Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797037118;
	b=4XTQefmgifGhzE42VSQVDGjzFd3PtNyp5NqZCh8kifNy5fXCQj6dFbF+/FDq//UtZICx
	 pVIQQDAcYiv9Wtr105dDshQ8zJlIULvMfNXCjo0O6DgcTHuEOFVgrDYW2yYiyNaWc1M5u
	 ZWJV81MNO0MsNPYz/6Mt0B0gsEsz48ksTbDBdqPW6q2t62hCCZvsp8Xsn2Sp1SxLHR2TU
	 +MW0uqeP+GBFjebzPjtlxaH9gVhJGX9gP1niJq2z+g6IYm4iOXf37UZUJAFkNyEqJMX4x
	 tFowDpOrHREZT3SKW56i85+GMENcv1QUozPOO1OZpkkgslDY/KVj/xPGL/wre0ZG9Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037118;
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
	bh=THAKvcwF3/f6RFuNXnbGB/Il9+U6UEgfToF70QbDKIA=;
	b=MT8EIHTj+R8d3ppYj3jOWrEqyFjfMj8gxv816GTxfvJqTguQ3Ny1NuBxVHr1HLRxmt4F
	 4lhdROZLZRd9SMb35zLyCCVZ4efU9emm5h7TnrGePtetqtYf/4Zc1N1ujY+ZNBZRLy+YU
	 AMgRZe4UTeKwI9MmLSK4Rx63mI+GA9HMrpkHtL7nlLsM2CF8TNyvMsBEJYOoRiEdvNGM1
	 UaLWALCzQ2F5LNM2M0PIuExpR1Lnzppd6jvQuEbNQQVCETCbDWifX7eUnfuQ8miNce8UZ
	 u3D9EQkGm5mArrmYBpbcsjQsG4l8GGBVklVakjLOATdUI8939vYwZjyWPNStBorgkUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RhEMAjiS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69438606A31D
	for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 00:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69438606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RhEMAjiS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797037117; x=1828573117;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=THAKvcwF3/f6RFuNXnbGB/Il9+U6UEgfToF70QbDKIA=;
  b=RhEMAjiSruKrEd8A9FGviiNXSnnMMs3q2TDXqmZOOqA2BbnyWtP38y79
   Hz3iSD7GTOuc8MNTx3tdOfpOSlRlRcgBtIBDy4qhIFNkzjkgWYXBzULpC
   KtaUolbfzcMaZyATLsCjkS9tPxbl+1SZzoImVv2TTblLZqiGV5GsydRAG
   TLHvrXJpbJSI8bDszLuaQpon6jqIERkK4W002KHU63oZ94pnbZbLemyZf
   6dD33KOcWtovqjk+pOYXDt64qlJNBrFnZEG8ILUzxYkhbHNcouPiiF/VR
   UOghcfUvAnIBabm2okfaBKsExVa1eF5YtMnN5trODpWxsBGgKSWeJ/dOG
   A==;
X-CSE-ConnectionGUID: rysO6Ed3TPahZGdCTu9qFA==
X-CSE-MsgGUID: qECsAAH0Tm+m4NdhvrUbVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5940718"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5940718"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 16:58:36 -0800
X-CSE-ConnectionGUID: roNC2fFaRNawkP5gBfgbjA==
X-CSE-MsgGUID: avgjPNFbQ6ukXzuZ/v2atA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="15897915"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 16:58:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 16:58:35 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 16:58:35 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.35) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 16:58:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UThoqer7c8CJ6FrJqBm47MiH10WIIuJ/ab7jc26TUo0Cabqv69Den0LhUY+9rfpA5RfjunqlIWZlHBMhT0IHHnuF8H6VyiEelHln/6BaUlKT//3j7kO7RC20+qkVPAhOH7tnyZPaG1Jy7OPWsipKMCTBlD7FfZfp7Dz9yL5JCODrRL++InqJSeuDqlmLa96IN7dvLzl7ght90XIm+g0OOLRTj5jGR+YvaqJ7K6u0l/4fdQCgQXDpJjsAEm/W7Xb6uO5q4+32BwBgh4xl7GrT+sArPsyBFkH+Vqcqvp+NLddmxPaMfmrhdBNU2NrnY1JDHtoh3d+hqzSP1k+TzkS3SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=THAKvcwF3/f6RFuNXnbGB/Il9+U6UEgfToF70QbDKIA=;
 b=Wph0k2BphLXbkQy1Z0dUvXHCYLRcYDKsIdVVvw1K2COHETBDMpaE/Ea9t1DNWOV4N73diwu83hKOkPsGGDSXz5MP9X5lg/m4Q4n3Jmiw57CFwGARjH578Lyxmtcnpz3tXfeqXnIZ/eJ/uY9ioeQPwdBZBF/NLeMsiyZdGU9+TskgEYQ+Q3sRWL/FHKdQ6nEyuspxaldJKvQt0vhhuMSg6/z2DZISxm/FdbEizizIr3dyjR+U6n+twmqXI9XXhHwg3DJcGczBkAB9LFzZdxdVVXz4KiGSLMbEIKBkiH/hN0izwvxKuWb+EbFQUfasqkrLmKH9+hrSk47I8IftKPofkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by PH0PR11MB4918.namprd11.prod.outlook.com (2603:10b6:510:31::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 00:58:32 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 00:58:32 +0000
Date: Fri, 11 Dec 2026 16:58:29 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: YeeLi <seven.yi.lee@gmail.com>
CC: <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>
Subject: Re: [ndctl PATCH v2] cxl/filter: reject trailing characters in
 identifiers
Message-ID: <axycNedbx0LgH4kg@aschofie-mobl2.lan>
References: <CALX8JfR2cBZtMyX=KJ28mX0r6u2LLUrsiC6xzfNVgAy6811Cyw@mail.gmail.com>
 <20261203082837.238868-1-seven.yi.lee@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203082837.238868-1-seven.yi.lee@gmail.com>
X-ClientProxiedBy: MW4PR04CA0048.namprd04.prod.outlook.com
 (2603:10b6:303:6a::23) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|PH0PR11MB4918:EE_
X-MS-Office365-Filtering-Correlation-Id: f77de59e-b690-4169-7612-08df57eb0ad4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|261102123227099003|261028144727099003|261022113327099003|261021121427099003|261022075727099003|261026121527099003|10067099003|261009223027099003|261026140227099003|261022105027099003|261021123027099003|18002099003|22082099003|11063799006|5023799004|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: wiRCmuZJRwoI+YJBMR86BgiJNfk8LvtQp5ZvEtqimBDbnxqqMhKj5qiRXNm5kBr1/YtqVwQu0A/H6J/DFd1lgEMeWpbUYIbAhlmUp8dad1/X5qTOpPr7/TR6ci4bt5GamJznZVNFVfN0vZwSg9spEyIgQ5EpkItWaM7qwmw0peCuRTelFz/uisVT4hwxg3sFUZc9Qc70qEpBDwDQPvcgXFp2vA0bOoT3SX/99yWeE3HBwKNlGX2/lfvKbhI+Y33m59rmw7A7iJefRPZ/+XWXdN5JJwbBzY08S8JMyUs71mx7sZFjcBQykJhRvkIvCEJXGVWYCS7Kz+7C7eCvJREKC1apVWPJ1hhMK4g8kl9frs1DeSlMNahtOi7lGKTtfQ9AOdT8spox364mZT7uAmCt07AuCj+5Qlq/Wa8Mak9vhJkG5G+gyee8uBtEFXLXGwgheo6uoFHqcGQxccLFnqY1H52STlVvebYZCa3DjpWUoNoYQlsNw3hqC3yprCr3M+60x+R9JLd7Rcg2RfRqVUyezsU79sjtWYeqt9wrHLoaB35QIMlMhtxItlFU4vVEdaYjvZyQERiuXabd2lpgu4CWNOCWEv4cbVEEjLJw1ScWnwWC78NdMGSviaIAsc+O8Ab4odh/KeZzhpDleQ8gLcpXhcXjSWcrX5/YAUznS2QxHKs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(261102123227099003)(261028144727099003)(261022113327099003)(261021121427099003)(261022075727099003)(261026121527099003)(10067099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021123027099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4neARQA6y7SALFj01x9Ch31fyvgXkkVuudqy5zWKllt5PUe3cIw+azqm41C5?=
 =?us-ascii?Q?IL43BmZd9ybwePqE888gGMs8PM9e//OdWG3rQQbJYnU+ThsA/UF5XfLTDYWg?=
 =?us-ascii?Q?GkNxugjBnhayso3hrqjTBXLqqn3Rr37qV5rW5s0k+c/zkOelvw9k2j6H5GHK?=
 =?us-ascii?Q?b+F3/nzBbgeRUvhPsjRyOk7E1Wr9B9uWIFJ29VCxgyxdKZLVf91DP6ddb0u2?=
 =?us-ascii?Q?NBlPiJjkIFZXEYIkKQ2i28n1l+D/EWrw/+doZS7/gwCkwFT6mSMjvACqBKf4?=
 =?us-ascii?Q?8afKQlvGEXk41QYBQ6BHULok87rHCZAA1Gvang5ht6w2eTpbLXTbC+NrmRIx?=
 =?us-ascii?Q?+0IueWsymh/8EZtw8VM7BnX1FNOZX4Sn/BEWQOWyygfZjTJ49PlGFTcrLbcK?=
 =?us-ascii?Q?s/ebdCi5+0ZKnMk4ooNc6rAyU6vwNkXrTsjMeyzsPzahdNZD2W6uCBcYFX3y?=
 =?us-ascii?Q?rPFSfhisuKV1kZVHSmdJPmR4+Id+vrbIidbf7Aav8tSGloy++zy8LanHAxjk?=
 =?us-ascii?Q?g+xn3UafNDTbdaTimPPqWYpPkkbKTObXW23/3xVAE1OWfOvJGH3CRFxYWgBr?=
 =?us-ascii?Q?MTdN+c2iQrkGMv8xfyAwiZU+rg5N4GD19BpqdW8ARql3QfHSwD3jsGL4rNTD?=
 =?us-ascii?Q?8j9AWyArTFjry4Pc09yeAAPV/r0kztEhiF7z4LWod5f+WObrdrxTuyE8+Fwd?=
 =?us-ascii?Q?hDueMyjGZoQyRuE90lwbqNVDk9DlohOjFt62LfBU4StIMliMQnikBlruedvK?=
 =?us-ascii?Q?4EMT2b9GxYOX+3I2eXYk2eAZvUwpXQMB742GiK/8M/KWLfytfMgxZ4rAiJkD?=
 =?us-ascii?Q?jrhLGvtEeieTn3s6M4aN8eQo6eP5FMrRvDo/D7lQ2thOIZBqQ3EflylNuqM/?=
 =?us-ascii?Q?lYiQBmlOkWkOJ2AWIRNyxX8oOauTgjkGJAlhHhj/+Fc+hIdHT3R8UWBIPCga?=
 =?us-ascii?Q?oYK7+4RudzaiDEN78iVGKDqFfBnZNncWKfnt8I17mPOwy81/CaahbFJflOSg?=
 =?us-ascii?Q?4bQtpr2rbEkgF8VLtn3zQ00l7gQDPZydwk9akBOd2F/WZz2/p7VVBLc1MQk7?=
 =?us-ascii?Q?Ycm1yh+uGPcDxguMOaah2PDNdxFGBGTpWMF5MK7nPQdK4a0jXTJIn0xL/3Dr?=
 =?us-ascii?Q?6hKD/y08PCjQ79PcZO5BF5vPuTWpmD3QBqkpcHVSJvxJNEZg1NuCgCcG1Bo7?=
 =?us-ascii?Q?rcphXmALAW0k59UasQDv/wYAz6aqpSXC9MQPniEcWkNsEM5/zRuhM2yqU+8l?=
 =?us-ascii?Q?Po71Ez27P9amLS7gA0u5P7XL6j4B66uYaHKE2ZP+hIFZ41a3Ts8CLnSpYmln?=
 =?us-ascii?Q?pGT9sdvBqh3mfAheCxom//HXM0UqgEqJrcnCgjIstNTeTT7k/fhFJEPr40Am?=
 =?us-ascii?Q?LQXtbZClgwkfG1Pq/beufPh9lDsc9MvNBcQRFnM1xnW9aOrIQLraU5oKWeVa?=
 =?us-ascii?Q?jaTpoGZSVLz9X92U0NwuqcvADVR78bG1R9XVDTgHy20iwoLb8J84CpGibg4e?=
 =?us-ascii?Q?R/1+tcUSqgfey4JnAk/IaEx1lELv6qA5KlcHWUFawAJcmlne9T3kOZBF/ng+?=
 =?us-ascii?Q?eRYkk3qCu10ORlPStIdvld6R3NScNDTVdtsjsc88SStliVt038V+h+Vc+7Bg?=
 =?us-ascii?Q?9z6Vrc347lOioK7c6g0XApxeUqqE7s1NeuksM+nntIuMO40yCj6C5iuEnWM7?=
 =?us-ascii?Q?rveLUdtm1iVPRDf4Fv+UlypE/kAcenZ8Z3YtWHqFvqA+t0LC+5WiFZdJbg+y?=
 =?us-ascii?Q?E/XFw2mlB7cq/EGS+LMBTOytTVC1Vfg=3D?=
X-Exchange-RoutingPolicyChecked: bFQjtCeb9jYBebNM62JGKwLlswanmu63tjoK2X7Il7pLsQEl0ehMYG7WqS3q7NargQjUvPNETLGGvg2xn/criKwe1LvPpr5KLymxzIwHpIe7IzaUAip1kPeO9TqIMpzYAJcuMcLFqF1cE//27MMli62QilzVxYJ0CGAkOHpa+PsUsJca5RJ6rRpkmCtj5XtHiXASo7GwqveHA9Rf/ShOM0WZXcUSz/ppMZZn6ZeSXp3U3D2KJKlMfyUTHlipTVayYs/23e5FLRxNaikNoGBYgGNVE3yMIe6tCU819xR56HK5xBQXqp1mpkJVGNE14XkR67JESs67KnmmrXMop/8AOA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f77de59e-b690-4169-7612-08df57eb0ad4
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 00:58:32.4652
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fVXu7Zl7V7HYD8LGrOSRggDysYWG4VDeUkaJKBjCjS3GDNlrTXhepMQJnh3G9q1U4oAAmZ3MYYHpxVzHHjYtKVfda2X9RGnnEZ+axo7Tsoc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4918
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 04:28:37PM +0800, YeeLi wrote:
> From: yeeli <seven.yi.lee@gmail.com>
> 
> The CXL filter helpers parse identifiers with sscanf("%d") and
> prefixed variants such as "mem%d".  These conversions stop at the
> first non-digit, so "0abc" and "mem0abc" match object 0.
> 
> The same issue affects PCI host identifiers: "0000:0d:00.0" is
> parsed as ID 0 before the host comparison, so it selects mem0 in
> addition to mem1.  The same extra match can affect disable-memdev
> when it is given a host identifier.  A port BDF can similarly match
> root0 and pull in its descendants in ancestry mode.
> 
> Make spaces and commas both list separators before tightening the
> match.  With "mem0, mem1", which_sep() previously chose space,
> leaving "mem0," and "mem1"; the old numeric conversion accepted the
> trailing comma.  Add cxl_list_sep() in cxl/filter.h and use it in
> cxl/filter.c and cxl/region.c, so mixed lists keep selecting both
> devices.
> 
> Then require the whole token to be consumed by adding a trailing %c
> and checking that the conversion returns only the expected fields.
> The intended host-name match is unchanged.
> 
> After the fix, cxl disable-memdev mem0abc reports "no memdev
> matches mem0abc" and leaves mem0 alone; the exit status remains 0.
> 
> Tested on a system with mem0/mem1, region0/region1, port1/port2 and
> endpoint3/endpoint4:
> 
>   - filters covered: memdev (0/1, mem0/mem1, host), bus (0/root0),
>     port (1/2, port1/port2), endpoint (3/4, endpoint3/4),
>     decoder (0.0, 3.0/4.0), region (0/1, region0/region1);
>   - comma-only, space-only and comma-plus-space lists select both
>     objects for memdev, port, endpoint, decoder and region;
>   - "0abc", "mem0abc", "region0abc", "0x0" and "0.0" select
>     nothing;
>   - decoder "0.0" still matches decoder0.0, "decoder0.0abc" does
>     not; "0abc" already failed to match;
>   - "0000:0d:00.0" selects mem1 only, not mem0 by ID 0;
>     "0000:0f:00.0" selects mem0 only.
> 
> AI disclosure: the analysis, reproducer and initial fix were produced
> with an AI coding assistant (DeepSeek V4.1 Flash, OpenCode).  The
> submitter reviewed and verified the change and added the sign-off.

Thanks for the v2 updates!

Applied to NDCTL pending branch for v86
https://github.com/pmem/ndctl/commit/58368eb

In the future, when you send a new version, send it as an entirely new
email. Do not thread it under the previous version. Adding a link to
the previous version in the Changelog is helpful.


> 
> Signed-off-by: yeeli <seven.yi.lee@gmail.com>
> ---
> 
> Changes in v2:
> - Preserve mixed comma/space list separators with cxl_list_sep() in
>   cxl/filter.h, used by both cxl/filter.c and cxl/region.c; the
>   generic util which_sep() is left unchanged.
> - Update the commit log with the positional disable-memdev syntax,
>   host identifier impact and the expanded test matrix.
> - Add a before/after comparison against the pre-fix binary:
> 
>     selector                  before        after
>     0abc                      mem0          none
>     mem0abc                   mem0          none
>     0000:0d:00.0              mem0, mem1    mem1
>     "mem0, mem1"              mem0, mem1    mem0, mem1
>     decoder3.0abc             decoder3.0    none
>     "decoder3.0, decoder4.0"  both          both
> 
>   The mixed region, port and endpoint lists selected both objects
>   before and after.
> 
> The mixed-list verification uses cxl list.  Without the separator
> change, the stricter parser would leave "mem0," unmatched; because
> "mem1" still matched, disable-memdev would silently operate on mem1
> only.  With both separators handled, both memdevs are selected.
> 
> Trailing-character checks per filter: memdev 0abc/mem0abc, bus
> 0abc/root0abc, port 1abc/port1abc, endpoint 3abc/endpoint3abc,
> decoder decoder0.0abc, region region0abc.
>  cxl/filter.c | 75 +++++++++++++++++++++++++---------------------------
>  cxl/filter.h |  5 ++++
>  cxl/region.c | 10 +++----
>  3 files changed, 46 insertions(+), 44 deletions(-)
> 
> diff --git a/cxl/filter.c b/cxl/filter.c
> index 5d634d3..31932ea 100644
> --- a/cxl/filter.c
> +++ b/cxl/filter.c
> @@ -12,15 +12,6 @@
>  #include "filter.h"
>  #include "json.h"
>  
> -static const char *which_sep(const char *filter)
> -{
> -	if (strchr(filter, ' '))
> -		return " ";
> -	if (strchr(filter, ','))
> -		return ",";
> -	return " ";
> -}
> -
>  bool cxl_filter_has(const char *__filter, const char *needle)
>  {
>  	char *filter, *save;
> @@ -36,8 +27,8 @@ bool cxl_filter_has(const char *__filter, const char *needle)
>  	if (!filter)
>  		return false;
>  
> -	for (arg = strtok_r(filter, which_sep(__filter), &save); arg;
> -	     arg = strtok_r(NULL, which_sep(__filter), &save))
> +	for (arg = strtok_r(filter, cxl_list_sep(), &save); arg;
> +	     arg = strtok_r(NULL, cxl_list_sep(), &save))
>  		if (strstr(arg, needle))
>  			break;
>  
> @@ -53,6 +44,7 @@ struct cxl_endpoint *util_cxl_endpoint_filter(struct cxl_endpoint *endpoint,
>  	char *ident, *save;
>  	const char *arg;
>  	int endpoint_id;
> +	char c;
>  
>  	if (!__ident)
>  		return endpoint;
> @@ -61,13 +53,13 @@ struct cxl_endpoint *util_cxl_endpoint_filter(struct cxl_endpoint *endpoint,
>  	if (!ident)
>  		return NULL;
>  
> -	for (arg = strtok_r(ident, which_sep(__ident), &save); arg;
> -	     arg = strtok_r(NULL, which_sep(__ident), &save)) {
> +	for (arg = strtok_r(ident, cxl_list_sep(), &save); arg;
> +	     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
>  		if (strcmp(arg, "all") == 0)
>  			break;
>  
> -		if ((sscanf(arg, "%d", &endpoint_id) == 1 ||
> -		     sscanf(arg, "endpoint%d", &endpoint_id) == 1) &&
> +		if ((sscanf(arg, "%d%c", &endpoint_id, &c) == 1 ||
> +		     sscanf(arg, "endpoint%d%c", &endpoint_id, &c) == 1) &&
>  		    cxl_endpoint_get_id(endpoint) == endpoint_id)
>  			break;
>  
> @@ -90,6 +82,7 @@ static struct cxl_port *__util_cxl_port_filter(struct cxl_port *port,
>  	char *ident, *save;
>  	const char *arg;
>  	int port_id;
> +	char c;
>  
>  	if (!__ident)
>  		return port;
> @@ -98,8 +91,8 @@ static struct cxl_port *__util_cxl_port_filter(struct cxl_port *port,
>  	if (!ident)
>  		return NULL;
>  
> -	for (arg = strtok_r(ident, which_sep(__ident), &save); arg;
> -	     arg = strtok_r(NULL, which_sep(__ident), &save)) {
> +	for (arg = strtok_r(ident, cxl_list_sep(), &save); arg;
> +	     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
>  		if (strcmp(arg, "all") == 0)
>  			break;
>  
> @@ -112,8 +105,8 @@ static struct cxl_port *__util_cxl_port_filter(struct cxl_port *port,
>  		if (strcmp(arg, "endpoint") == 0 && cxl_port_is_endpoint(port))
>  			break;
>  
> -		if ((sscanf(arg, "%d", &port_id) == 1 ||
> -		     sscanf(arg, "port%d", &port_id) == 1) &&
> +		if ((sscanf(arg, "%d%c", &port_id, &c) == 1 ||
> +		     sscanf(arg, "port%d%c", &port_id, &c) == 1) &&
>  		    cxl_port_get_id(port) == port_id)
>  			break;
>  
> @@ -185,8 +178,8 @@ struct cxl_dport *util_cxl_dport_filter(struct cxl_dport *dport,
>  	if (!ident)
>  		return NULL;
>  
> -	for (arg = strtok_r(ident, which_sep(__ident), &save); arg;
> -	     arg = strtok_r(NULL, which_sep(__ident), &save)) {
> +	for (arg = strtok_r(ident, cxl_list_sep(), &save); arg;
> +	     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
>  		if (strcmp(arg, cxl_dport_get_devname(dport)) == 0)
>  			break;
>  	}
> @@ -213,6 +206,7 @@ struct cxl_bus *util_cxl_bus_filter(struct cxl_bus *bus, const char *__ident)
>  	char *ident, *save;
>  	const char *arg;
>  	int bus_id;
> +	char c;
>  
>  	if (!__ident)
>  		return bus;
> @@ -221,13 +215,13 @@ struct cxl_bus *util_cxl_bus_filter(struct cxl_bus *bus, const char *__ident)
>  	if (!ident)
>  		return NULL;
>  
> -	for (arg = strtok_r(ident, which_sep(__ident), &save); arg;
> -	     arg = strtok_r(NULL, which_sep(__ident), &save)) {
> +	for (arg = strtok_r(ident, cxl_list_sep(), &save); arg;
> +	     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
>  		if (strcmp(arg, "all") == 0)
>  			break;
>  
> -		if ((sscanf(arg, "%d", &bus_id) == 1 ||
> -		     sscanf(arg, "root%d", &bus_id) == 1) &&
> +		if ((sscanf(arg, "%d%c", &bus_id, &c) == 1 ||
> +		     sscanf(arg, "root%d%c", &bus_id, &c) == 1) &&
>  		    cxl_bus_get_id(bus) == bus_id)
>  			break;
>  
> @@ -312,8 +306,8 @@ util_cxl_memdev_serial_filter(struct cxl_memdev *memdev, const char *__serials)
>  	if (!serials)
>  		return NULL;
>  
> -	for (arg = strtok_r(serials, which_sep(__serials), &save); arg;
> -	     arg = strtok_r(NULL, which_sep(__serials), &save)) {
> +	for (arg = strtok_r(serials, cxl_list_sep(), &save); arg;
> +	     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
>  		serial = strtoull(arg, &end, 0);
>  		if (!arg[0] || end[0] != 0)
>  			continue;
> @@ -334,6 +328,7 @@ struct cxl_memdev *util_cxl_memdev_filter(struct cxl_memdev *memdev,
>  	char *ident, *save;
>  	const char *name;
>  	int memdev_id;
> +	char c;
>  
>  	if (!__ident)
>  		return util_cxl_memdev_serial_filter(memdev, serials);
> @@ -342,13 +337,13 @@ struct cxl_memdev *util_cxl_memdev_filter(struct cxl_memdev *memdev,
>  	if (!ident)
>  		return NULL;
>  
> -	for (name = strtok_r(ident, which_sep(__ident), &save); name;
> -	     name = strtok_r(NULL, which_sep(__ident), &save)) {
> +	for (name = strtok_r(ident, cxl_list_sep(), &save); name;
> +	     name = strtok_r(NULL, cxl_list_sep(), &save)) {
>  		if (strcmp(name, "all") == 0)
>  			break;
>  
> -		if ((sscanf(name, "%d", &memdev_id) == 1 ||
> -		     sscanf(name, "mem%d", &memdev_id) == 1) &&
> +		if ((sscanf(name, "%d%c", &memdev_id, &c) == 1 ||
> +		     sscanf(name, "mem%d%c", &memdev_id, &c) == 1) &&
>  		    cxl_memdev_get_id(memdev) == memdev_id)
>  			break;
>  
> @@ -432,6 +427,7 @@ struct cxl_decoder *util_cxl_decoder_filter(struct cxl_decoder *decoder,
>  	int pid, did;
>  	char *ident, *save;
>  	const char *name;
> +	char c;
>  
>  	if (!__ident)
>  		return decoder;
> @@ -440,8 +436,8 @@ struct cxl_decoder *util_cxl_decoder_filter(struct cxl_decoder *decoder,
>  	if (!ident)
>  		return NULL;
>  
> -	for (name = strtok_r(ident, which_sep(__ident), &save); name;
> -	     name = strtok_r(NULL, which_sep(__ident), &save)) {
> +	for (name = strtok_r(ident, cxl_list_sep(), &save); name;
> +	     name = strtok_r(NULL, cxl_list_sep(), &save)) {
>  		if (strcmp(name, "all") == 0)
>  			break;
>  
> @@ -452,8 +448,8 @@ struct cxl_decoder *util_cxl_decoder_filter(struct cxl_decoder *decoder,
>  		if (strcmp(name, "endpoint") == 0 && cxl_port_is_endpoint(port))
>  			break;
>  
> -		if ((sscanf(name, "%d.%d", &pid, &did) == 2 ||
> -		     sscanf(name, "decoder%d.%d", &pid, &did) == 2) &&
> +		if ((sscanf(name, "%d.%d%c", &pid, &did, &c) == 2 ||
> +		     sscanf(name, "decoder%d.%d%c", &pid, &did, &c) == 2) &&
>  		    cxl_port_get_id(port) == pid &&
>  		    cxl_decoder_get_id(decoder) == did)
>  			break;
> @@ -668,6 +664,7 @@ struct cxl_region *util_cxl_region_filter(struct cxl_region *region,
>  	char *ident, *save;
>  	const char *name;
>  	int id;
> +	char c;
>  
>  	if (!__ident)
>  		return region;
> @@ -676,13 +673,13 @@ struct cxl_region *util_cxl_region_filter(struct cxl_region *region,
>  	if (!ident)
>  		return NULL;
>  
> -	for (name = strtok_r(ident, which_sep(__ident), &save); name;
> -	     name = strtok_r(NULL, which_sep(__ident), &save)) {
> +	for (name = strtok_r(ident, cxl_list_sep(), &save); name;
> +	     name = strtok_r(NULL, cxl_list_sep(), &save)) {
>  		if (strcmp(name, "all") == 0)
>  			break;
>  
> -		if ((sscanf(name, "%d", &id) == 1 ||
> -		     sscanf(name, "region%d", &id) == 1) &&
> +		if ((sscanf(name, "%d%c", &id, &c) == 1 ||
> +		     sscanf(name, "region%d%c", &id, &c) == 1) &&
>  		    cxl_region_get_id(region) == id)
>  			break;
>  
> diff --git a/cxl/filter.h b/cxl/filter.h
> index 70463c4..54cd6b6 100644
> --- a/cxl/filter.h
> +++ b/cxl/filter.h
> @@ -7,6 +7,11 @@
>  #include <util/log.h>
>  #include <util/json.h>
>  
> +static inline const char *cxl_list_sep(void)
> +{
> +	return " ,";
> +}
> +
>  struct cxl_filter_params {
>  	const char *memdev_filter;
>  	const char *serial_filter;
> diff --git a/cxl/region.c b/cxl/region.c
> index 85d4d9b..03d996f 100644
> --- a/cxl/region.c
> +++ b/cxl/region.c
> @@ -140,8 +140,8 @@ static const char *to_csv(int *count, const char **strings)
>  		if (!list)
>  			return NULL;
>  
> -		for (arg = strtok_r(list, which_sep(list), &save); arg;
> -		     arg = strtok_r(NULL, which_sep(list), &save)) {
> +		for (arg = strtok_r(list, cxl_list_sep(), &save); arg;
> +		     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
>  			len += strlen(arg);
>  			new_count++;
>  		}
> @@ -161,8 +161,8 @@ static const char *to_csv(int *count, const char **strings)
>  			return NULL;
>  		}
>  
> -		for (arg = strtok_r(list, which_sep(list), &save); arg;
> -		     arg = strtok_r(NULL, which_sep(list), &save)) {
> +		for (arg = strtok_r(list, cxl_list_sep(), &save); arg;
> +		     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
>  			cursor += snprintf(csv + cursor, len - cursor, "%s%s",
>  					   arg, i + 1 < new_count ? "," : "");
>  			if (cursor >= len) {
> @@ -184,7 +184,7 @@ static struct sort_context {
>  static int memdev_filter_pos(struct json_object *jobj, const char *_csv)
>  {
>  	struct cxl_memdev *memdev = json_object_get_userdata(jobj);
> -	const char *sep = which_sep(_csv);
> +	const char *sep = cxl_list_sep();
>  	char *csv, *save;
>  	const char *arg;
>  	int pos;
> -- 
> 2.34.1
> 
> 
