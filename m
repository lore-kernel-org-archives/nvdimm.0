Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796351672;
	b=F4hUbICGJ19v5/gmHtXT63zwfn9eZaO/rcRYkHWtn4QcchrMz7fsiBllbNKWgUIayCoy
	 xL7IAO1mNg88yHkts5B2i1GPFPbk9+svNHcX813VeTSQbNj7KsIVzm+NvlxaqdVIeKKwG
	 gxFoUlh+gL/nKNW8w2/K+6TQ3W5iOA/5SADpqUHnFZe06CfAA2Yb2kK/G/Y9qFwVADqZ1
	 HhRSvWySytXIQ/Rp5T/W+omjVVL04U+6JsDOkC/+YfV4I8kYbnq5HLjwERAhXotRQYtJs
	 afWq96hgYT2UO5YEspCzYs9a/v+rxFNXiX9lpxRyVW12Wda3X86o2xBhChaFXcukS8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351672;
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
	bh=j6yB9IYYLRb6V0A5wis8NpjEaLbZIf12CWCDZT0us14=;
	b=jTCFOaYxMxmGl4fEiaYZH03UA17izOSvAWc29raLcBE/n5K3cgJceeUb7LGdu7+fhq6q
	 HWQKfj+dM1yKEfL9GT9cGSrw8RigDZr6C8iwI/zjRIoeDp9FVx4a3TiWrV3q6WQFfR6lT
	 U7SrSCeXz6e9Emm9dlC2HtxAau/Tx/T4bZGXdkBYnWo3fL4fI5WVeri/7Havr4fKJGvV+
	 IEQN50QekkEFVtDGjySZRyS2m+2Fzu5ofNTdF0TW9jXpERqiGmLR0kgfjNC0nmUJTceQ9
	 /0qml3Ga9xlPlEMDaK1IP6oU1UmtAzpxJD7sXyj2JUzB6azib0BRLD5vbYjZQ6W91ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SEZ1jutt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF347606A322
	for <nvdimm@lists.linux.dev>; Fri,  4 Dec 2026 02:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF347606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SEZ1jutt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796351672; x=1827887672;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=9btLu6vO+aF+ypfrD9Ht2PN8yL1y7N0SsmYzkFkhaAE=;
  b=SEZ1juttSxAsQjKD/5D06gQ2rR41CmYoTVILgvGhSC0AOq/x8N46PoE2
   Yhs2lZ5rHlL0tIbujyP8SsNl3PBUwtnDwH0YG97krSDWlLpH6Qqd8dtDh
   nB+TbYE/tsgrSxqcAw04TabZe50g81n1nDTQa+qKYMJ4BONEb0PDIz/EU
   u62nFfeOycCAaddUE4kXSxaF8F/PMRc5ZFe0lnSmWX5dsceLtarAveCfo
   0IgcVuyOPdxqp1mlGZ21RTSM0XP5BXvhbhc8782J87YZRnwdUdL+fCQMk
   9Aw9qHryiVgcQ8pM7ZfFKuxqnOaorOxeGZERWZ8Bi1zKozbRGg9mgH1tw
   w==;
X-CSE-ConnectionGUID: ikPzCph0TCOft9Xl1bSGsg==
X-CSE-MsgGUID: WUBkEE77RamXdnB8HhG8+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="9716"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="9716"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:34:31 -0800
X-CSE-ConnectionGUID: dV5NCHGaTJeMcn+XezCFVA==
X-CSE-MsgGUID: yTrFqaLaTZ+n6/FNXvrypA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13797809"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:34:31 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 18:34:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 18:34:30 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.56)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 18:34:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kjE13yx6PwWfl6HgM+FfsOmgqf3cU1D4RviVLjR5SThWCxIElKo9RMHsZEpXVWWxHnwwlX5N4L6G5IyB6jWxOyPosCkVap4PIhJGctl7HmtPNAKfvzbdQ5Q9trDwlreELH5ngivkPiS+0IGkm7BHrpfx7n/+JlF8ogbVQiW4u6M9nfFhPRAV/WTrvE0EqeOfR4M7zcD31+K8yn/+Jm0rt48zmRoxG2qbDPj8e7l7OktDqVTkwh3XITxh81WrvUR2eoZYFoS1vgADVGd0ue2KurXbr4ZPCPz8QVrun2xunAu7yatsbjwr4g7BZxLGQPw2WBy2BU77fOy5BSAMmpOlKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j6yB9IYYLRb6V0A5wis8NpjEaLbZIf12CWCDZT0us14=;
 b=yChFAknZOoJIIHoO4o2/4MYsqgX9pFq0gPL+BSxk/SSaeRszbW0zgfVC/gc+yWR0LoG9pGpgYOyZkr1fXnIihy4QHGDU3IXuOx+/kwFp0+H6eP7k/uaY6egGt3v7p8rCd7BvrLQHAwRRrCA4NpBPTT+aD6l1xBEL9CMLg6CaS4EtisibVDZ4O+rmEsY65QkEpGYazkV+bOdHF6iWnD+MYZP8t3CzzQ1D0g3Hv+Dmx+VrStkQE15drn8mLXPoWkGNOmug4+d/2DehxJv0T+zLU60ACRka9eY48VWW/rXwaqQFdj86X4/uK5osKuCEdGLeWACkhmKXhk6urbtiVborng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by PH0PR11MB4887.namprd11.prod.outlook.com (2603:10b6:510:30::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 02:34:28 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 02:34:27 +0000
Date: Thu, 3 Dec 2026 18:34:23 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: <zzjas98@gmail.com>
CC: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Ira Weiny <iweiny@kernel.org>,
	<nvdimm@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] libnvdimm/security: Reject malformed security commands
Message-ID: <axImr9PO4g0VDYAs@aschofie-mobl2.lan>
References: <20261203-b4-l936-v2-v2-1-75186c6af4aa@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-b4-l936-v2-v2-1-75186c6af4aa@gmail.com>
X-ClientProxiedBy: SJ0PR03CA0026.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::31) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|PH0PR11MB4887:EE_
X-MS-Office365-Filtering-Correlation-Id: c6bb5e38-ba48-4cad-7bae-08df51af1daf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|56012099006|10067099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: wvq6cBg4IaZ3bvD/FpcLX/e8QIaGxrZXz4q6nqnGgTa4yp+Bhv6VVKcxWIeSiMIxibWyPw+Q0rH/Ri3lZaZZ8udJq14rx1iGZnnwxQc34PAQGKPuzVWZyIY2/0dFUBbWsA9seihk56LtYhlOy87XapkGCkoSdOPNaV8ute14bfUZ+cAjEZD03tuNP3fVSDeZK/xna7Z2dSc9n+gTN6MrVd+B3kV7MI1+u/9bHWzzqS97WUbjR2sAHNSa0PY5s6I/0B0vIYj7qti6TmAS56Y4NnJtBfR1zzt7u6NIIl+ozrY/qYg74wj10i5ytgvGOA64oolBLc2kGIIpgl3IJ22UrXNeiWA+8MJZnXb/pK4EhNY0ujvxSb9RNTecKuCIkBKhS4qnXgN8dimDb/Yk2imLFG+sgTT4yyD8CVizAeFwZeTpUaVyZJkpXjtlZzmuv/1nSjiV6lo9qQ/hjDsX67KrUAyoVIVvyC+DRp5rx2hGiHb08L1D89O1iP/tzkCmeXLQAMrvh1AlfKO1Q+A0p+U+2X2mRUYWIwOiZcL81DmXUUtum3Oxqr3q9+ksmnoVn7ZLcDgM7S3H1HDhx3ArwPkt+N8Xzl6SwYydEqfl3uTkMzQq4fHbukAQlG1kwXhKOEVu
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CGf02yngmBXdZDvUy0IfypcfbOfZjE7hJZusiQdUWti4ZILQ7CZIuPbvtS6/?=
 =?us-ascii?Q?q4YMl29KST7KVmI2MNgrnMp8tXAAJ4AaolZuNOLk/GOa4kSmG04Ptrgrgxid?=
 =?us-ascii?Q?P0JUr17hDW6SZrVEzdz6JGVtA+5/VwDvIB68n4xoIN5iB5+cHDGGPWO8CnSP?=
 =?us-ascii?Q?lykhVSyjefhRjzLp4giICekk/MKUgpsclWFaWwvlqXBAxMvD5zSm33+U7NpI?=
 =?us-ascii?Q?IkAsQqIvFyXYAYiB9SfWd+KqBizZHTsTq/eB2KnJGbRfbDzRSCoeNTLx0ADj?=
 =?us-ascii?Q?6j6oM8qtOziGvdq1Dhugrne9lNq0qHrN/PxakB+VzxaEANWoNmkYoYx3zG5U?=
 =?us-ascii?Q?kJy0LxNypsDeqEktE4ipjYQKMRBLUSCqbHjClG+bKNlCt3R8RgqThK9ghln3?=
 =?us-ascii?Q?ZUsOXLXwaOZqtnEsx2Brmp4Hz44hdX2QqrkbjW36gDJp2Bp5lr7s8em6qyWd?=
 =?us-ascii?Q?OOCVgy+XfN+0xsa7IQLqZc1T90XP553jj+ab5G2MWdDlPuWUTE1d270YxR55?=
 =?us-ascii?Q?dnh2tW7w7WiJ7dHzQkOIZGC3z8TCHSwB+NjCL9KL9CgVEL3YHRZs6K5XIU5c?=
 =?us-ascii?Q?xlOmTtpuUFS6UoLG9GxKG5Ekm78hiTij7h2GCGa7joi60c80oeTR57xIJ8ki?=
 =?us-ascii?Q?Azx8eTB0zRcIOSvJPI7q4XcG0a580rre2B+s3zzgPem1ePpPsbO9T+Vw0SPJ?=
 =?us-ascii?Q?ldIrQNPn/mV/5w+bIbTEu6nXeUjoxA4Y50eqs01OnmYRZ02lcw2KfYPQLesE?=
 =?us-ascii?Q?xON7L3t4QxvGUfB+Mp8G+Pp51rEFvUJVqyTYHuu34bP0rtby4gr1XSi3CY0i?=
 =?us-ascii?Q?NCSAcnWnLlUfDqtbuWohfZnFHkix+RMVlpB/bu7W4teuBXqEkbmilWDMrd07?=
 =?us-ascii?Q?epcCDCRvoKFegTKJ9qmpNnibfvSKjX6RYWLchlqJ0HhCkyNNbsmhUxD0lcT2?=
 =?us-ascii?Q?DzjFEZG/k4HbUd/Hg86kgKDokVU//tT0pLJiLJgyDhnIHVbwUxKhd6bCaMbk?=
 =?us-ascii?Q?FpgSJk9tofcvPOv6X4zHg0TRq2OSepIJ1CVhgpn7lX22DyVv0lG2rwSOkhi0?=
 =?us-ascii?Q?b9XsUFbXHTK1R4d0i8HvXlSN2g3mY4lXdVJSV9Kq61v7VFhJjePM44lntTbq?=
 =?us-ascii?Q?P0c3m0YXuVBh0BANOvHc8T26qvDpSPsQMDAIpKRQ8L9oHvaKLENCLNNlaz18?=
 =?us-ascii?Q?aPjoq57Xsj8CboQ+/W2ua3jsfAfE7pBqpSn/mvGKNqlhSmB7IazM2ck8lApo?=
 =?us-ascii?Q?67IZA8/vrKpAA2iv1CH8slmgmusohpi/QI9PFud9Im656KZIZBBpEVtvTzq+?=
 =?us-ascii?Q?qlekTZfKui97c+SNJOPTt6+uOmW+pdpIoPabioRBFhwTDziNNkMTgNwTTac8?=
 =?us-ascii?Q?TLBHL9V4CYzTJdcdHUR98K74y+merqvG/rQnQhYiCnHhS40NPdjeCQb7Rxoe?=
 =?us-ascii?Q?IEHyhENRkJOsErvgCeCSf8MVnabbhzxkfkCmNoBXm5omY1taL/WI08jesxSf?=
 =?us-ascii?Q?yXjoKXgYXKdbA3a3Pe51RELRRNNbrTzI6gq/mgDU1s3CWpIn6NpGCi2vbv4k?=
 =?us-ascii?Q?kmQPYQNR9sM75OMOVEHNFkSk6/moLc/xv0YEZ8BTjH/hh07S1ZKsjEiIPcP3?=
 =?us-ascii?Q?asxaO04tohv/UGDb7ZrfaczQpLLbrJPnSmWbaTd18DmSb6UHoqjh5co8SyDN?=
 =?us-ascii?Q?TDHyI2xFcYkOIgjiQeXi1oQEI4KMQxBMTfR9VqAI4JiLIsRvlWRIhkzBFyVy?=
 =?us-ascii?Q?g/UX1zrQPFe2WWC0n21pI1I3hvT6CMs=3D?=
X-Exchange-RoutingPolicyChecked: IfZio9oAqiU24UcrZUElbMp06ATTPRxkwc4OHbScsmHU7Xrm/pKvEu1ylksi4zedD7+8t2I81Cjno9YGFL/eeDvbbjktRJIIUYj5vpqseyUeNVfmTLrizgqVjfbTcQcSvTBmAZmo1q+iQ0J8PgLaH9rCEjAc2duTgw0T+bIqC7QVcNFRHe597FAfABbr8vpSE9br8/RP+xLaZJkzNAhfaOyP2WkDUTH7ZpUhYt27ShylBD9xxNfbdyN3ydeqphK0yfyC+UPA0Gel+mQdkKOk0n4VbHfwHi6EJ0Gam1cc7ELpDKKhjHh03OOSI0RXXf6+u9Ouq0FV088yHbTfNUVUOQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c6bb5e38-ba48-4cad-7bae-08df51af1daf
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:34:27.4415
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JQLXI79nY/0NXU6Tms1WKlUCZUz7vQi7UrfNwvktYIeAPsNYkKPS1O4d5AzCf1yqF+JEYoJ405KLVWvWe7ZQ4vsVKroJg6BrJK/mLNYbfHg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4887
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 04:41:27PM -0600, Zijie Zhao via B4 Relay wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> nvdimm_security_store() parses writes to nmemX/security with sscanf()
> and only checks that a command word was found, so it accepts malformed
> commands:
> 
>  - A missing key id ("disable", "update <id>") leaves its buffer
>    unwritten, and kstrtouint() parses uninitialized stack.
>  - A key id longer than 10 characters is split in two, so
>    "update 12345678901" is read as an update from key 1234567890 to
>    key 1.
>  - Extra fields are ignored, so "disable <id> 0" disables security.
> 
> ndctl always writes complete commands; only a root process writing the
> attribute directly can send these.
> 
> With CONFIG_INIT_STACK_ALL_ZERO, the default where the compiler
> supports it, the missing key id buffer is zeroed and the write fails
> with -EINVAL. Without it, stale stack bytes that happen to form a
> number would be used as the key id (inferred from the code, not
> observed).
> 
> Observed with nfit_test under QEMU: "disable <id> 0" and "freeze 0"
> succeed and change the DIMM's security state, "update 12345678901"
> fails with -ENOKEY rather than -EINVAL, and on a KMSAN build each
> missing key id write reports "BUG: KMSAN: uninit-value in kstrtoull".
> 
> Split the input with argv_split(), require exactly the number of fields
> the command takes, and parse each key id from its whole field.
> 
> The missing key id case was found by an AI-powered code analysis tool
> that is still in development.

Thanks!
Reviewed, tested, and applied to libnvdimm-for-next:
https://git.kernel.org/nvdimm/nvdimm/c/182f43e35f38

I noted a couple of very minor mods upon applying:
[ as: link unit test in commit log, reverse fir tree func variables ]


> 
> Fixes: 03b65b22ada8 ("acpi/nfit, libnvdimm: Add disable passphrase support to Intel nvdimm.")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> Changes in v2:
> - Parse with argv_split() and require an exact field count. This also
>   rejects an overlong key id that sscanf() split in two, and trailing
>   extra fields (Alison).
> - Rewrite the changelog: configuration context, what was observed at
>   runtime and what is inferred, which tool found it (Alison).
> - Add an ndctl regression test, sent separately as "[ndctl PATCH]
>   test/security.sh: Test that malformed security commands are
>   rejected".
> - v1: https://lore.kernel.org/all/20261201-kbug-l936-v1-1-a2e78263625c@gmail.com/
> 
> Testing (x86_64, QEMU/KVM, nfit_test and cxl_test built from this tree,
> ndctl v85 plus the new test):
> - nfit-security.sh and cxl-security.sh with the new malformed-command
>   case: both fail without this patch (at "update 12345678901": ENOKEY
>   instead of EINVAL) and pass with it.
> - Whole ndctl "ndctl" suite (54 tests): 40 pass, 4 fail, 10 skip with
>   this patch; without it the same, except nfit-security.sh and
>   cxl-security.sh fail. The 4 failures (cxl-translate, daxctl-famfs, dm,
>   firmware-update) and the skips (mostly DAX tests, with CONFIG_DAX=y
>   here) are the same with and without the patch.
> - KMSAN build (clang): the four uninit-value reports above are gone
>   with this patch.
> 
> The fix, this changelog and the ndctl test were written with the help
> of an AI coding assistant (Claude Opus 5.5). I have reviewed all of it.
> ---
>  drivers/nvdimm/security.c | 39 +++++++++++++++++++--------------------
>  1 file changed, 19 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/nvdimm/security.c b/drivers/nvdimm/security.c
> index e41f6951ca0f..07f9026a8371 100644
> --- a/drivers/nvdimm/security.c
> +++ b/drivers/nvdimm/security.c
> @@ -511,35 +511,34 @@ static struct {
>  } ops[] = { OPS };
>  #undef C
>  
> -#define SEC_CMD_SIZE 32
> -#define KEY_ID_SIZE 10
> -
>  ssize_t nvdimm_security_store(struct device *dev, const char *buf, size_t len)
>  {
>  	struct nvdimm *nvdimm = to_nvdimm(dev);
> -	ssize_t rc;
> -	char cmd[SEC_CMD_SIZE+1], keystr[KEY_ID_SIZE+1],
> -		nkeystr[KEY_ID_SIZE+1];
>  	unsigned int key, newkey;
> -	int i;
> +	ssize_t rc;
> +	int argc, i;
>  
> -	rc = sscanf(buf, "%"__stringify(SEC_CMD_SIZE)"s"
> -			" %"__stringify(KEY_ID_SIZE)"s"
> -			" %"__stringify(KEY_ID_SIZE)"s",
> -			cmd, keystr, nkeystr);
> -	if (rc < 1)
> +	char **argv __free(argv_free) = argv_split(GFP_KERNEL, buf, &argc);
> +	if (!argv)
> +		return -ENOMEM;
> +	if (argc < 1)
>  		return -EINVAL;
>  	for (i = 0; i < ARRAY_SIZE(ops); i++)
> -		if (sysfs_streq(cmd, ops[i].name))
> +		if (strcmp(argv[0], ops[i].name) == 0)
>  			break;
> -	if (i >= ARRAY_SIZE(ops))
> +	/* The command word must be followed by exactly the key ids it takes. */
> +	if (i >= ARRAY_SIZE(ops) || argc != ops[i].args)
>  		return -EINVAL;
> -	if (ops[i].args > 1)
> -		rc = kstrtouint(keystr, 0, &key);
> -	if (rc >= 0 && ops[i].args > 2)
> -		rc = kstrtouint(nkeystr, 0, &newkey);
> -	if (rc < 0)
> -		return rc;
> +	if (ops[i].args > 1) {
> +		rc = kstrtouint(argv[1], 0, &key);
> +		if (rc)
> +			return rc;
> +	}
> +	if (ops[i].args > 2) {
> +		rc = kstrtouint(argv[2], 0, &newkey);
> +		if (rc)
> +			return rc;
> +	}
>  
>  	if (i == OP_FREEZE) {
>  		dev_dbg(dev, "freeze\n");
> 
> ---
> base-commit: 5a277aa7eb4d4f1f05534d6c3dcb1a9fa4f6b8f2
> change-id: 20261203-b4-l936-v2-08b2f20f6c84
> 
> Best regards,
> --  
> Zijie Zhao <zzjas98@gmail.com>
> 
> 
> 
