Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797038687;
	b=W694Wtbe5SLT4dUwCnjl5w5RMJvN7Mj6gcuCUP5S0eBQuJjL1wcJGdCBA4xiGzKz/2gK
	 W9dbhDzvLMJA3+3n3XqDDuALUuLwGrtUgJKqHeYdA+6t9o4OwfXQ1zarwLGwfAd0LZ205
	 ONxVfWJvsYzvtjGkKFU0Y8kPCxT8crKvqN1XwcxLCBsAGIZ443gQ9ikAwlSjtswmU4jHq
	 g9PVVOKfwlUNk0M7Bv5xZE0pPPjOivqYWUbJrAAAnnlfSGjW8GBHt0jYvboLMg+y1vr3K
	 HwiQ4kY9e8t8Z/a4xrP9q4icW7Fj+AA8FPBVNuFEyxRmJIDiEQnA5dVmdwFdtaF67cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038687;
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
	bh=jwjSD3TkX6/f3rC1ZDpKslbhx6FtNFh6BBtc++2B5o8=;
	b=fg06xsKFVpA849JQEufIoUPS2I66qdbotlej2jcibhzi5SC6mh0ximut2triJ400/i86
	 339KbHyFJtzZ1gTfDa03VXAE0yPtFNT48R+1rCmvQWW9dELq/wSJvZflUpPZWkovVrxwE
	 OO2VkxYS4fmgBILESrdIU/bqlYkolDCj8+TpkGiJTUYb9It+w8ejr04FWx25srsi4REa4
	 39/VvMHu7UJdwwMLvHEEstU3dV5oks90wztGwitO81BGykvI83ekfHX6P48ymK35tL6w5
	 oSq20XH/CM8E4T5R2zh9tZhenfWALF0NwN7lBjppWn547I+MfnUwVykMenZbG1rxw2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="N/9QjPHv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC84606A325
	for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 01:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC84606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N/9QjPHv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797038687; x=1828574687;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=jwjSD3TkX6/f3rC1ZDpKslbhx6FtNFh6BBtc++2B5o8=;
  b=N/9QjPHvIP9jTf3VWNzO4gs0lCKkk7Cw+OZD1r0zwqQez0kQvBwPeSlw
   oMK5KOnYFdmTrO9i4Kk0js0CPCgcsOuavH160rxk1nUhsHfHL7cZT3wpl
   GbBOXTnDICmy7ltuCVo5cXWdv/GRM2/RiGzjUTJht9N1nWXOZ1rNntDog
   e41kUcASkqqyUHdbkuOPUcTd7sq+pmrg6vaKwrc+gnnWqLJzPXLuwgQH1
   yUYB6JnoNy7S5OG5wKbdTCotJskGgZhnfAyLR8Am2bjumRl4rDrXFqONK
   Iq1PAYqE7sZ/8nvOSdR5mbZI3VyMb/xKMDDozpGHqtKjXjjUfu3JJhvr0
   A==;
X-CSE-ConnectionGUID: kJuUUwwBT16K8pjAUipglg==
X-CSE-MsgGUID: 5ofkSHVJRvOD4fUcp78iag==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5982006"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5982006"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 17:24:46 -0800
X-CSE-ConnectionGUID: hhEDdWtBQqSCdgZ/leCb3Q==
X-CSE-MsgGUID: 5CVWB+e6RVCDN9249qaqjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16137878"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 17:24:45 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 17:24:45 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 17:24:45 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.49) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 17:24:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jnR7Wi1yOSmOXX7f3zy3Avjumh/nTUyqhu8BLEerxk7VSkA/omZI3HSqcOcc4tYxWoLIPsYt14qHq7/nOjgdlN1xkrBMfMWExWaq4IuO5yqjL051dagT/mDE6AGdbbLl8fbNL2SK7NJuVl5tGxpl8huWjdn7PuUN5SQBO6NcPbyGdTd5IVbZFrWHwGbQcpaG2Rz0YhNRN6wQh1glnTEHNgsir9MphGXUgJTT4rX2w/8qzeyNlhNnYc8hxsKkZToXD6Ttn4fVYMcbAfbe36Jy989rnZkLiNtlrraIbv8L4GeOtQHuK2ch+3XGqVw/wnPrXkn92ev3qg2jP3sVgjtQTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jwjSD3TkX6/f3rC1ZDpKslbhx6FtNFh6BBtc++2B5o8=;
 b=shfzVhvlN/8GJh4pBbopQIZOBUi5IBrGCFvPKInfPr4bv4t5/5rL9Q2QNEJy7CukxZiDyQ1bHUmMmUatMZO4oFOUNoriDt8kkivGAhIwzVuS7JpKK72x83Bkmasm/uUUw3IPDCoY8DMJwr/ZV1vsSImpGkqg/50LaCV3vBzNMdzEDoKJq+GWF6i5auLi8kLLsA8nvis8CYhqwBLT2vpxBg+I1880RXyEMtbupLQs/Mn+fNTTS9rHJ8UJjpBoKfIa23CqVJfh6PxtDApqSk6LLx+HgVhSkhzGdRYHY6GwrsMkvmrgSmVkxaMekJ4NC3ra+XBOLERS/TVpU2ZH+yuEPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by CY5PR11MB6416.namprd11.prod.outlook.com (2603:10b6:930:34::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sat, 12 Dec
 2026 01:24:42 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 01:24:42 +0000
Date: Fri, 11 Dec 2026 17:24:38 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Unsung Lee <unsung0317@gmail.com>
CC: <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>
Subject: Re: [ndctl PATCH 1/3] test/cxl-update-firmware: Make wait_complete()
 honor its timeout
Message-ID: <axyiVhJiZzqE0u7F@aschofie-mobl2.lan>
References: <20261121120506.1562043-1-unsung0317@gmail.com>
 <20261121120506.1562043-2-unsung0317@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121120506.1562043-2-unsung0317@gmail.com>
X-ClientProxiedBy: MW4PR03CA0251.namprd03.prod.outlook.com
 (2603:10b6:303:b4::16) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|CY5PR11MB6416:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e566ac3-5db8-46a9-649f-08df57eeb233
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261009223027099003|261021123027099003|261022105027099003|261102123227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: foMvQDO3k4qVLwC8N5OtFc/4L+2pRnfMBzXLJWrLxc6VXCXg3qYPX5lXx39uC7/9wLDwFoCfo3E2skorHS5oJhBmNKJN7E8/gMeJXGScF2XkbEAt6iuIr3GTjvH+GaGKxxuQnuy3s0GNXiGkd0pBZuCQOcOqgR99OxjJLhbsZqQIGue5y22vfs5vtAJI/AfEdDyJm3o74qdJpm2K9DIqtra6LqUHWGCI9c0yiI30CSMU/2xr8cZxBnZPtqWVfywmunLBozG0LFC9mi/Im4I2s9xwXjqC2sWu+6I5fshex0BgYzT7ds41mpOS+1a1vPc83yhMncLtNp0loBcllIie6V10TqS3saQbQb/Eos98YtdYCtkpewQ929ZH5EQsBZLBmS8BcOJaVrYHxqnpBr6Ja955/MuL8av+g6hcgGRnKvvDKgyJtPc4sCa+NQcwU7ikO7/GE97KCCNCu9wDB3Tu1JDVuYHCNuMxIxtR85uWPusU5CGLBGzoeA5lwY8apMJtx8pGbjY8S4gL2BLQXhkrsjiGrosWXQlLjuCeU4+pJP82KA9i5v+fY1C+G+yohgwrOAUTMFwP8v05BoB2M4dEJnZB5jdsB4RRosaDHhWFdYP1Ywd5XtZNzAup4IWw/VZrH5U4IqHQ93InaLMvZSg5YEp9rFeeVRqUQINm6t3w904=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022105027099003)(261102123227099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?54sJ+DgaKx7nYLmjDkcYzOiD8KTa435CI+4qjxCejTMV5wZSrZ5UG8GIzp/S?=
 =?us-ascii?Q?oe5C4xLPg1LyDpxMzAEUTwsWwEDiwSCIh7TcadN9A5+0bYH5BWphGbmajyWp?=
 =?us-ascii?Q?Ap8aQ2a4+bmTd0BDsW45D0+82XG+zo1UG1f2+verDI3jUpOIwywVQX7tIt4k?=
 =?us-ascii?Q?jzk3GZQlkqHpX5g54XzI8r096qwf2/S+zcdIgUTPV01OnXbWVe+A34FLpgZk?=
 =?us-ascii?Q?a6ZV0jo+vQo72DdttXfa6PxFJsFVTIHKi5BpuzXph5TKoky+MdHdM5agc5aT?=
 =?us-ascii?Q?EXIv+Y7tye+mBJGuoYJNy9e17YSNKRvLWf+7EmozJTjAlc6P2e25sz/6LMqj?=
 =?us-ascii?Q?P4SQ1NG6/DuOvWcuYRkgPK/kMIbUlCs/U2kUKHRzOZUHMiL86V/wK8IZ8vK1?=
 =?us-ascii?Q?MDE8HH8UBGn3UohZjR2ltQluFqQ6zHAdcroofQZgG6wrVFFOPqsb6ON+tdQf?=
 =?us-ascii?Q?ROsmFY1w4mCUP1W0TozPtj6eGhjfJE+XV+a+TRr837KCyD8OzmVJlqYeHbYG?=
 =?us-ascii?Q?1MLJMjK94UrRYWQ1UUQNwrp+UmqECleyJK85YTtj/tjehsMtBdfJlA+dM/gK?=
 =?us-ascii?Q?4OvYsMYtdP4JVMpZqGYT7NP/aRzmbdMCp4xzmXOE1rZvVMddpfNFsq3MqcTI?=
 =?us-ascii?Q?So8WaYPLII4B6+HKF6bah9nmh9WeTZpCmMVd5kVmKExnQTB6pqGK+QvTvHZe?=
 =?us-ascii?Q?cTYXTUcG9y1cikNlVkTI0MMhc2C15jgud58yxngEA6i/8Va1xtj89w50e+X5?=
 =?us-ascii?Q?a6A4lKr9o9HEvoRNoAkghZP/XdmXNTZtYAqsy0r2z5pMwDmFxK1tx6cw73/t?=
 =?us-ascii?Q?7mULFcHzs/CI0DE9e/JCQaZerjJDd+quqmsnW/5CGOG38vldYZl8WNq/GSo9?=
 =?us-ascii?Q?cLTsBy9s9L4/o5WlNwWFJewPMb2sFMHkEFzG4ldEAPCvqL1Mjyj80ZGZgGyn?=
 =?us-ascii?Q?V1iziTsQA90MNW1JESYxXTCcbujpM1WMGoSwiguDj8ymOEzQw5LfIUwoeORt?=
 =?us-ascii?Q?i+RN1D4W3Z8waBzlI9PeycYzAAkDA9uVJu3zlJcuAKHEMrjxArinKL3GTxUG?=
 =?us-ascii?Q?cTCDzmU5i7eYxx6Pc6jr77lvLW7zm8Fn7jFN/tj1NzJW84mck4RTx3vrBa/4?=
 =?us-ascii?Q?4WSpy2nwndeh2R3MYJzki/PcyGTB2UUuuJjIbd7I+QOZksxCrrI1jLuhEyYf?=
 =?us-ascii?Q?6/ofpFMnbvUBXUP3clIhot9mIW/m1BAK+6dWHG7CpKbfw2NxBf3OxR/sbNrT?=
 =?us-ascii?Q?7Gk73seiDLKV7Yf6I7gEyz755Gq6gSgJwMsDvWZzpzhkj0Cv7ueIXzJyeRDD?=
 =?us-ascii?Q?V6BdJQlyWxXfmDBT5u+v83SUFKTcFWg4sH8faU55Z8IwOc5PV/ALYyd5E5Hg?=
 =?us-ascii?Q?W4DO2rLeenhrhXBs1o8shx04YCeeT1NjM5PuYRqpPKZcjB5JNmcN3Wnk7MxD?=
 =?us-ascii?Q?HrhzX0ksRazsb+oA8+6OWaSu/gD3plHQ7Y9UmTYEfDvf33PsIGdwN2EV6KOU?=
 =?us-ascii?Q?iQfGFLgYRqGuuuhvnVhsJOnABq2G+mVUWiPmO4UqMVC7WJYwKT+zOEUq5kl5?=
 =?us-ascii?Q?4GoH4ClkSSikm/qR6Cuum7ZOvrllJb1YF9RFpvrq4BV4C1+haflJcNYOfL5Y?=
 =?us-ascii?Q?Wy1HJwZmBBaXh1VcoUSoNPcqK7hbUT3fegdu4jbyxdXBzTOITy1leNPX5+X8?=
 =?us-ascii?Q?+Q2ZT5DIbbmoa4m+wQDiRWuG+8oa9bs/995QyM3FitPUGkSaphN8/B5Fw1nC?=
 =?us-ascii?Q?BtIMebQnpUWdVkA4tQstA8Chpq5ZSiQ=3D?=
X-Exchange-RoutingPolicyChecked: A3RBo8J1EpTDRvHxbylLMMjx1wM8r2roWwsgWEnQXMDm+tRNGFcOyaas2fgorhzR5eert4voeVSX8CinlgTyj2fYxnUiKCvMeotcyrueVxMwkcZCvwSgaqUU0jCR09MRoaIlA6FSELR5ta1cdbaSQwA5s1G6ipnCC3SEkHSKNiUhbPBoJ8iCyLnyW0bNO9lMMKQh51cmY0BDfb5ZXgw+tuctByP0fYw6MZRMEn0GBk9eyL7HyfFvUH2UQAhgVmJE3CbuAdulDGjoR58tSrnu7pTXsD9lopiIiyz3r4MRhqT3DB9ncOAg3qhbDL/aMwByZiAhddE4J6PoXG22eZERuw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e566ac3-5db8-46a9-649f-08df57eeb233
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 01:24:41.8696
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3uMmA3DSo9XKjspMjQqq4JqkeBdznC3Zotv7HvwKQ1Vkk5d66ftxvxbN7vCyXGbc/SDke49WYSXNaDFlqUkW0aY49K7PHuAvTARDvbl1IvI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6416
X-OriginatorOrg: intel.com

On Sat, Nov 21, 2026 at 09:05:04PM +0900, Unsung Lee wrote:
> wait_complete() either sleeps and continues or breaks out of the loop,
> so the max_wait check after the if/else is never reached. A firmware
> update that never completes makes the test hang instead of failing.
> 
> Check the timeout before sleeping.
> 
> With the timeout enforced, the 15 second limit in
> test_nonblocking_update() leaves little margin: the 16 MiB upload there
> takes 9-10 seconds against cxl_test in a QEMU guest with lockdep, and
> 10.1-10.2 seconds with KASAN. Raise it to 30 seconds, about three times
> the measured time, which still catches a hang quickly.

Thanks Unsung Lee!

Applied to NDCTL pending branch for v86
https://github.com/pmem/ndctl/commit/68b797c



> 
> Fixes: 813809ed318f ("test/cxl-update-firmware: add a unit test for firmware update")
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>
> ---
>  test/cxl-update-firmware.sh | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
> 
> diff --git a/test/cxl-update-firmware.sh b/test/cxl-update-firmware.sh
> index f326868..100d15f 100755
> --- a/test/cxl-update-firmware.sh
> +++ b/test/cxl-update-firmware.sh
> @@ -61,17 +61,15 @@ wait_complete()
>  	while true; do
>  		json="$("$CXL" list -m "$mem" -F)"
>  		in_prog="$(jq -r '.[].firmware.fw_update_in_progress' <<< "$json")"
> -		if [[ $in_prog == "true" ]]; then
> -			sleep 1
> -			waited="$((waited + 1))"
> -			continue
> -		else
> +		if [[ $in_prog != "true" ]]; then
>  			break
>  		fi
>  		if (( waited == max_wait )); then
>  			echo "completion timeout for $mem"
>  			err "$LINENO"
>  		fi
> +		sleep 1
> +		waited="$((waited + 1))"
>  	done
>  }
>  
> @@ -149,7 +147,7 @@ test_nonblocking_update()
>  	mem="$(find_memdevs 1)"
>  	json=$(do_update_fw -F "$file" "$mem")
>  	validate_fw_update_in_progress "$json"
> -	wait_complete "$mem" 15
> +	wait_complete "$mem" 30
>  	validate_fw_update_idle "$("$CXL" list -m "$mem" -F)"
>  	check_sha "$mem" "$file"
>  	rm "$file"
> -- 
> 2.34.1
> 
> 
