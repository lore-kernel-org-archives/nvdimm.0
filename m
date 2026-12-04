Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796351909;
	b=pm7OlzMq2EEHZyCLdxRvfqW8nwbhGO/5flZ/OXE9TIdXtAPbEhMe/j9UDvMxnSkZPp8c
	 oBCPE0RPNrukLLQXKU7a+xCHIU90RVghU526H2vacQ6CpdEZSOlvnwehHen9gKUJadSF5
	 wm2zJIvWhnjYusrPsgl6C85PM4j7xaWHuIFpWxIGKRQ1SdxKEQOovLHjH9q8wtTZpiw2a
	 I51FbzX3ANyuQNFxJUhESwclR14MAXTom36owI5lIqsPB6zfgoiPNaR0i7EIu3brFVKVk
	 fb3ve2Y8aoHGAd9eWC9lbPFIzZdFLQn26nbb1w9sPT80DZCuT9OSSPvwCfp79JdXClA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351909;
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
	bh=yfdC7OJ58x4NmBMk0ExCkpZUYMfm82gAwFkmj1JpTmI=;
	b=H742aFIcInZIjqkAR/juTxyvbncSbwT6SOHRI283U6cDGJ96yFCJ97JqQaQ3ZwrAQaEY
	 nt6bMtWY6LPTnC+E8Ou2xCJjgpREfOMmXmfZsxWiptL1tUcXnD1IIY5mbtlEWkldraJ06
	 6OiLpgs8HjthuhN+9hVypQpVR++zyn9iBeBxsoxWGHFgI9JR8D69nN+yqzM69ftRmaek8
	 TSAzvLMbXErfblXHkph9Mg1g5LUKmqYuNDVmNRNwZ1hYhgqCajB3vGHtR2ksoB1Uj3zxo
	 xBtpD4wigSzONFTpCTsrqtbku4bSTVm8ogH+KoiArQsCYBCVO/XspzdNFdHCj5su0sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PqgjfuHB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BEF606A322
	for <nvdimm@lists.linux.dev>; Fri,  4 Dec 2026 02:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16BEF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PqgjfuHB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796351909; x=1827887909;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=yfdC7OJ58x4NmBMk0ExCkpZUYMfm82gAwFkmj1JpTmI=;
  b=PqgjfuHBh4UXvpwxdkuzpPl1251mXzWMXNoseOXxM4G9kcXN2vZyZqSr
   hOHRWveqoBWB5lKx/rV57JfyUQNls90qcKi0tlJPtWC1NKxrRgpd0/qYr
   wIhsMqicGZ5EAw8gz4SfA1EPwrJYTZaCJZR42v49X3GelnGCB7Za7bjhs
   hRaEjDP/tCcpZ5Nr9pcsnp5uKwn31DA7bD+i2w0XCQbctX5dM7oBx89Dg
   ZuN6io2RNKONC9c3RAhJ8HuQQYd5C2JLyN5mOarHKl3SC9GrMyTJep+47
   vX+1lS8QtOR7E7Z+qa0G0C/KGcq8ZnJ7zUaCIkVAyRjgrujwez4dbGpXK
   Q==;
X-CSE-ConnectionGUID: 7BCUU9eRSOyf3b5f1We9gA==
X-CSE-MsgGUID: 2Kr3YwXzTj6U4uUhyIQ03Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5227841"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5227841"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:38:29 -0800
X-CSE-ConnectionGUID: 59BYWudJRJOQtKsTOGanIQ==
X-CSE-MsgGUID: OjJv5JPlQKi5Ey5cboN4pg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5459910"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:38:28 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 18:38:28 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 18:38:28 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.50)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 18:38:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dzC8Jj1NnXY5nlnVRldpGEQGRYWUNNPnqAnpbEFlrcWKLzaS9kHp3L1TduDHwJb46+4phajSjhBPKwbzuKCA1eFxthCwF2gkBu/OcRR0H9e2ybYMjIs/yZVAZ1sFeWsuy8YL4/hNtGFHzPgcd9wSjq3GeU1zctQPHOyI5low7WjXfCVxHPA9/8SEM6I6W+6zfSrG9zKlnVK69Czp0TcxtdVdce87OJ6BDufgJ9ly+zE9osvyVM+tA5SvOeXuP/+bopnNO+44BYvWoupeIY0w1jC8qbaULltn2/GUqO/Klm4SL6fRFwSK7z6WmoYrvZ+UBQ2rFoUt+pzewSMAEZCGQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yfdC7OJ58x4NmBMk0ExCkpZUYMfm82gAwFkmj1JpTmI=;
 b=tKYmgpw9/+wlPzLJjiyIkrjTdgblGmNZsdsO/dfKLGxYGtfuO4Xp/Ye0kBIC7QkGv3tr/wi13Q3mn4wj/PvVQdtPlsTZFv0hEzZYAU2a19AJ5HNg0E+3PSJXSckMNohNn6h04HpnZyWO25ip+eQAS4/dGxr21jMz6u7myHkDt0dcCOgMXupcgNh7DrEjZhoz8QlnIqVhOg4UUqydv1mxbGfwfBVTiKW8Mldtb8cmErVKSafj9pApZXv1V9q44kuT+UxIrhQ9uUm3fTF/uRb1rWMH2PpjmpJ6xKcYYE035tgjASxsZfNW9XyOPsTsEjHR73aHXw862Y1ED4njlhtgeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by SA1PR11MB6736.namprd11.prod.outlook.com (2603:10b6:806:25f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 02:38:09 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 02:38:08 +0000
Date: Thu, 3 Dec 2026 18:38:04 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Zijie Zhao <zzjas98@gmail.com>
CC: Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang
	<dave.jiang@intel.com>, Dan Williams <djbw@kernel.org>, Ira Weiny
	<iweiny@kernel.org>, <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>
Subject: Re: [ndctl PATCH] test/security.sh: Test that malformed security
 commands are rejected
Message-ID: <axInjCVaC_lkd2A1@aschofie-mobl2.lan>
References: <20261203225225.2972551-1-zijie4@illinois.edu>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203225225.2972551-1-zijie4@illinois.edu>
X-ClientProxiedBy: PH7PR03CA0027.namprd03.prod.outlook.com
 (2603:10b6:510:339::14) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|SA1PR11MB6736:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b6da5df-7703-4e30-973a-08df51afa1b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|261022075727099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261021123027099003|261102123227099003|261022113327099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|10067099003|261009223027099003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: hZksjLTtF0hr0eZfmtfbZNaWi2LGsUrX7w4cKp9MopLU/C+uRCgs4o2TkYoluE7cDNx5hHdGw/vPBuVcqDSXtrhfq3lfzniYEgfkD1JGL9wlvRcU204CTiKDINw+Q3IL52LzuafJMLKi/abbiZ2satz1pqvO6ddYBNkRbz5SATRaKrN//vJHEuPBiGWm0a2tdb7sPl+go7OqQgEcP9K7K5f67GLuE+NjabsMCCuykvRp7dpgG3nDIfh7IXsw4Q/+R6YAsEWf0NUqgZf6Ql/Ohnx18GtSYVuoNogVo/dIWXvZEhbD+cAsk4Mi5iTbE8Ej5e1EoNGDjbfrzjYyZQaxkDJMIyp6XjABY6Djh9/cPynGyKCyxNCF8TohfyCnO5D4lpEzX9A59pGSyj3/3yhsX+dtI+ge9r+0sN8YdE0zCpRuu8OUrkkeP9JuAE5JC3Wx0gBLrp/780p23Q6X5aU+CTfL+s9qntQbr9sbRkNu7kaVp3dc7P/HakHvturjQQiH/rlECEtshl2IdPRAYGqiUPm+Dg0Y8B/g7Ts6C254m32TSCp5GL83mcJtDmfKuB9CB290DBfVSY4rojKVOlvpdjo//eSqbsh69ZJ93S7c/UztHpx+8003+mfdzqBD7Va9
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(261022075727099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261021123027099003)(261102123227099003)(261022113327099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003)(261009223027099003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?p7QovmNdj2VkiKtWIZQsWvF3EPA4dBUfj9zCJVxSmbrsCkKvQOlnzg539VT9?=
 =?us-ascii?Q?Uz6OzRCVxsd4Ux4u50ScxibdV0BDny/wCxbW6bhJkRo9UsNSxiPDH2udMpi7?=
 =?us-ascii?Q?JabTyqHO2xJf44xFHOjQuyYEpMjbstg+l8o8+vyk4MOunV8f9xI+tSDf1u4D?=
 =?us-ascii?Q?FywjwOucwuziwZhJUpGhOAkDDo8X7jX4qq8dIcjGg2C8ZZbvkChXKMmU7N7p?=
 =?us-ascii?Q?zahcvPxyXNSoirny+Ukg+mRGGP3sNxUluIQ6ktG27XYhxgtswxeFtX8WB9d7?=
 =?us-ascii?Q?3j9P/qsRJevrSl9rwTYn2aSaHOwO1mxZuV18WQdt5UEBnaoKVWpYHm5Ze0Vm?=
 =?us-ascii?Q?ItASZF03RTnG8VL3WBe1bX2orlyzhUF9Mymuo3a+EdvT6BM9bB5BGJpmCS2H?=
 =?us-ascii?Q?BrOJ14ponECBDb/IEREvPPQvui3gqFMy/tED0E5CMO4BnqbZQm4vRwYZO2MT?=
 =?us-ascii?Q?30kbGG/bPEKcsheoGybO3b3//5hU1oclbHF/A7v/Wpmj67DEms8Qbh+6sSn8?=
 =?us-ascii?Q?WtlfmfcZjyH9YZVM9KpAt65Ur7f+o26hZXCfLO/WZmEotP5Z/1tVeA4BBAdj?=
 =?us-ascii?Q?XWPmq7JmWIbhFQQxG5orwjS8A9PjeB1jO28/eDP6q85DfNLnGZ2m4YY8+HaI?=
 =?us-ascii?Q?mvDTrLDCYnEZ/g91+BYkhWeyj7Tb6XmhlLy7DtUoqspR5NDSr5NzJATM0N2F?=
 =?us-ascii?Q?l7SJnBMpBwcCJQ/FUIbKkosKiq8sHJzHBm3Wl3i4qJ0vLTlXIpQRt/roixnT?=
 =?us-ascii?Q?bKGcc+2v2zZdCjIwm4ZFwMPRj1hrmVHav7joY8IUkipdZX3DVidcChin2IXO?=
 =?us-ascii?Q?WD4+1aHNUNg/EyfFXnSEDsjL/c1UB6+kIUOL9Tm9jiF4JujqxO7O+KCgQSIV?=
 =?us-ascii?Q?w/PNw9HaRBn9t8ujnyjndheGnCOlUOTtLFlduSsp+nPiYY7LBJob4KoqZyYF?=
 =?us-ascii?Q?1VrWgZ+fSASMhSfIKQWRo/4GRnNPXTRG2krHrlCpF8uwDdHiy0+4n83TjUst?=
 =?us-ascii?Q?6w0/Gm/PDLHlNGEMXZ20/1WBllyVPAqVXRh8H6Tmt0e5+yvk2c4xhqs6vKts?=
 =?us-ascii?Q?iifm05Oe0rXt+0pMECTOjspeovZpMT5+OXflVjFcrXaVuVcdFAQnFgoVoN93?=
 =?us-ascii?Q?hNibozKsg0nnxOwys4KqAXILxToGrUySHq9wCCBGjv+1FSd59JgpN9k9SbFZ?=
 =?us-ascii?Q?ad6PUC3+dIfx0pOZT3pElZj9fsMFQbmjBdnut2Et7Hz0a4bxT7wlXCJ/3hWo?=
 =?us-ascii?Q?vfGCilLC6+i2qXGYeC3GBWnnqT6ppI2+UgzlBnIkTmQYKq5A66EXeQKItz7t?=
 =?us-ascii?Q?/Mw8z5roXRtQRdM6vgZUTYXb3Da8OU07rTYeX0eN8BMChZcZIeJXyheYWidE?=
 =?us-ascii?Q?772sLi+zRtrQ97e5a3Fxhr3T5PUi5EV7PDQRIg+KrazJMI3FhEGWWTJ9RRRY?=
 =?us-ascii?Q?lRxjTcSUkbQ7RDf98in1mjW51gnr7HPrMIIk8BBfP3yOsHo0+8i8gqWb5GXk?=
 =?us-ascii?Q?9AFiMVlgZfuFBL3VahZpOYUiI1VxkSz4/qwwbOOWOUtl9edqrVHqPUZlQKGm?=
 =?us-ascii?Q?SK3eI50FDPENlpxVLPykOwjjLB8o6dsQqVz4VeGWKb2bHKFtrWuL9Btg5PS9?=
 =?us-ascii?Q?Bqxr1FK1OZcWjT4CdgwRqgygJEEGOobTjgqH69QXK1+Gxthp/Km0p4lbgwZR?=
 =?us-ascii?Q?ve0SY3UBy9MGXuavFqFaCIJMdhKamVAIMJnWCGdFEY8K8XJfy3xQz9IEiXTq?=
 =?us-ascii?Q?7LxU6X6uQ5Hjgo38VatZb+17H13DXGw=3D?=
X-Exchange-RoutingPolicyChecked: nUJUB3F/PUpVQ38R49trXWSLooL9r87Ra3RzPyeUHqzdTDP2nccRn/RChfAWowgfcXO8laK2M7+9WEj1/v5KgzVt1fWZvjdBwMw+2rLqEEvaFjM9gkNLQNy7qGQ/1H6YiUbxCSYr107mD4AGeqixMs01bDMaG21ZMhXIhjBlN+KHkjtsIa5cB6pBXxlQ6ObQHUcsGRy6Rj4H2WadcqvT+FIM4dCQq6f8KTmyvZHDEEaBQjSqPl7AlNYehGie+1wsWyz1SYmx3D7O54Yhx+9axxaAYoGabqWVkbTpqgN0aZS46NcMiqZyqUlJ6EuL0xPqj3CItgNJ4u4+fVUNCn4q8Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b6da5df-7703-4e30-973a-08df51afa1b0
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:38:08.6373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p1DB6UlW+jh2m1hoY/O+CISmMOQvW5gsafReKoOvTpXsFZ67kJumD4MBDpRp9796auRbGOP0/qkiNrOhUmEXKBplJHjIC0mKewFhPGwNeSU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6736
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 04:52:25PM -0600, Zijie Zhao wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> ndctl always writes complete commands to the nmemX/security attribute,
> so the security tests never exercise the kernel's own checking of that
> input. Add a test that writes commands with a missing key id, with a
> key id longer than 10 characters, and with extra fields directly to the
> attribute, and checks that each write fails with EINVAL and leaves the
> DIMM's security state unchanged.
> 
> Run it before the freeze test, which must stay the last nvdimm security
> test, and renumber the tests after it.
> 
> Without the kernel fix [1], nfit-security.sh and cxl-security.sh fail
> in the new test: "update 12345678901" fails with ENOKEY instead of
> EINVAL. With it, both pass.
> 
> [1] https://lore.kernel.org/all/20261203-b4-l936-v2-v2-1-75186c6af4aa@gmail.com/
> 

Thanks!
Reviewed, tested, and applied to the pending branch of ndctl for v86:
https://github.com/pmem/ndctl/commit/12ce4d9

A couple of minor mods upon applying:
[ as: gate test case on kernel 7.5+ only, sync echo and test naming ]

You'll also see I rebased this upon another patch that removed the
test case numbering scheme so that your changes applied more cleanly.


> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> The test was written with the help of an AI coding assistant
> (Claude Opus 5.5). I have reviewed it.
> 
>  test/security.sh | 58 +++++++++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 52 insertions(+), 6 deletions(-)
> 
> diff --git a/test/security.sh b/test/security.sh
> index d3a840c..cc172eb 100755
> --- a/test/security.sh
> +++ b/test/security.sh
> @@ -158,9 +158,53 @@ test_4_security_unlock()
>  	remove_passphrase
>  }
>  
> +# Write a malformed command to the security attribute and expect EINVAL.
> +# ndctl only sends complete commands, so this exercises the kernel's own
> +# argument checking.
> +write_malformed()
> +{
> +	local attr="/sys/bus/nd/devices/$dev/security"
> +	local out
> +
> +	if out="$(printf '%s\n' "$1" 2>&1 >"$attr")"; then
> +		echo "'$1' was accepted, expected EINVAL"
> +		err "$LINENO"
> +	fi
> +	if [[ "$out" != *"Invalid argument"* ]]; then
> +		echo "'$1' failed with '$out', expected EINVAL"
> +		err "$LINENO"
> +	fi
> +	sstate="$(get_security_state)"
> +	if [ "$sstate" != "unlocked" ]; then
> +		echo "Incorrect security state after '$1': $sstate expected: unlocked"
> +		err "$LINENO"
> +	fi
> +}
> +
> +test_5_security_reject_malformed()
> +{
> +	local key
> +
> +	setup_passphrase
> +	key="$(keyctl search @u encrypted nvdimm:"$id")"
> +
> +	# missing key ids
> +	write_malformed "disable"
> +	write_malformed "erase"
> +	write_malformed "overwrite"
> +	write_malformed "update $key"
> +	# a single id longer than the old 10 character token limit
> +	write_malformed "update 12345678901"
> +	# extra fields
> +	write_malformed "disable $key 0"
> +	write_malformed "update $key $key 0"
> +
> +	remove_passphrase
> +}
> +
>  # This should always be the last nvdimm security test.
>  # with security frozen, nfit_test must be removed and is no longer usable
> -test_5_security_freeze()
> +test_6_security_freeze()
>  {
>  	setup_passphrase
>  	freeze_security
> @@ -178,7 +222,7 @@ test_5_security_freeze()
>  	fi
>  }
>  
> -test_6_load_keys()
> +test_7_load_keys()
>  {
>  	if keyctl search @u encrypted nvdimm:"$id"; then
>  		keyctl unlink "$(keyctl search @u encrypted nvdimm:"$id")"
> @@ -242,17 +286,19 @@ echo "Test 3, security setup and erase"
>  test_3_security_setup_and_erase
>  echo "Test 4, unlock dimm"
>  test_4_security_unlock
> +echo "Test 5, reject malformed security commands"
> +test_5_security_reject_malformed
>  
>  # Freeze should always be the last nvdimm security test because it locks
>  # security state and require nfit_test module unload. However, this does
>  # not impact any key management testing via libkeyctl.
> -echo "Test 5, freeze security"
> -test_5_security_freeze
> +echo "Test 6, freeze security"
> +test_6_security_freeze
>  
>  # Load-keys is independent of actual nvdimm security and is part of key
>  # mangement testing.
> -echo "Test 6, test load-keys"
> -test_6_load_keys
> +echo "Test 7, test load-keys"
> +test_7_load_keys
>  
>  test_cleanup
>  post_cleanup
> 
> base-commit: 15e932c4e1318a9608ad9b799ad83a32a8b5970d
> -- 
> 2.55.0
> 
> 
