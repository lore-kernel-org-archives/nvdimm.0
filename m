Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797038785;
	b=wFnyuYwSoqxtdkmbVH1aXIevOl/ZyvIUf1QQYoMGNIdYTQn+agOaDKNQLZzjG6ZSHtFD
	 9kxErAGyhtvmGfiB3zd16CeOCOzlzve7AnPc2IgluNFpqE9U4ipJgYqT6Zia7e4dOwyqH
	 Dp1JL1X+rhPaoGCrioYrGfpR3gh8b6WqYa7rLb1kqakQ2WNFqOAMiY9+H8vHYMsDMy0M6
	 5ZAt10Il8TfJdDuoCaeNT/ANE64yPONPN1bTnoG9wp/CAkN0SKSUSSkgOmZHSFmeeF7ZQ
	 et3eKyIWL6lbMfa8N9Aq8ACgvVid9O6Sw4QvrtWWAsJeIRMTvz3UpCE+Akx3nCePkow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038785;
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
	bh=MJhmjXOqTydaieyUROTgI3cFZ/TZ4YAs3Vf0TUe2xP8=;
	b=29enwU0LIRXtGgCXgJHrJGzEEa7Nv76CNt8JfpeGLN3zscCTKBjiIx8iBCbmGCzvdmC4
	 kSTZxaIpMnbVEJ1y3MIFczY5c1TL3YMxRY9H12Sf1cmEL+s23/hZMEPcjqamVM6KItKy6
	 tzzlzgS0OJGcsF40tIJvoMh3KEgSbAO992bqaBUt1GQr6juHZFcA/795o4iz3A0kfvz5t
	 j7LvyaONi1aVk0E9kuUCRnwWWi2JfrSEXSWyo7lDSPi0NgXT/FyhpwvIWlSbmS0R8UF/G
	 J4LcgSpNkMj74YKRNxO6oSz2tMg5ElWQtN5cgR+kwd+WQrw0I/hbV9iIME+b64p2SNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="UYU/b3Im";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2450E606A31D
	for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 01:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2450E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UYU/b3Im
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797038785; x=1828574785;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=MJhmjXOqTydaieyUROTgI3cFZ/TZ4YAs3Vf0TUe2xP8=;
  b=UYU/b3ImEgzsP7Gk59Z/f2QOBe/CkTGFs5J1ZtjCI8g2D6CSeM0uhu70
   oLmNT0/e0fXrjtxQIYN32T7u3eaN4r50+hLTAICB9wK/FSjcGvfMzEufL
   EqLAozngX3o1eLGGmeJZ3q62n0Jlo6RM3DUTtizHQLZEtut1tpojlW+H+
   GCAeOmo1uWZN2QfXg2PRDtS9cFGpEYbPOtyQuWpRfJPi8D+Us4/NcG9E3
   tNaJeDZifF/ndaq18VdbszGMefJWbohA9Ic9t6qQC/YJTs5zsBi7NDaHs
   bIiXCFlvYPmCmltMOS6lhu5/RIO2tw+JY5DJhZze3oVV6D2x5fLpjBbRD
   g==;
X-CSE-ConnectionGUID: dV8tlhDiT4C95Ji+rkVQBA==
X-CSE-MsgGUID: o9YPghy8RPG9mCX7y18BYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5990992"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5990992"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 17:26:24 -0800
X-CSE-ConnectionGUID: MqJ1zjHwQA2SmIxiTtv0kg==
X-CSE-MsgGUID: J4u39KHPR5OMWKPcTgY37g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16566451"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 17:26:24 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 17:26:24 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 17:26:24 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.29) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 17:26:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eaiwp2z/0dtsbF91m2jNRnWLx200E9/C5q26zUhsWTo/A0n1xFJTbgF3HJ1U8CQ3dXV12AJlDjXNOgrRvS7qMrYtkAVfhSiabAk2KL8juF7E3Pb3d6KMJTwkuUDfPvJmK6B3V28rx3d0sMZaktx4C2RyUAPSQg0PzJW+ttqxwB1huudwzn66Fq3xonJGNsVtdj7h0vW+3UWkC7m8EmBQPT1Z7iaGKFFIx8Gh/3cvDxZk5ZCyzIQFFjbifeX4u1xen06qR2kvPWBc7sCp05rB3aiXwHZtzXmLM0ekNppj4EptUknmsrtSa8JO2DdbEN6xWdnbRr7rtkIuumIwfJGFFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MJhmjXOqTydaieyUROTgI3cFZ/TZ4YAs3Vf0TUe2xP8=;
 b=kYX8SJ0wQdlTUUtwoHIDpLckEQFNQak7t+eK/i4Ipudd7P4EVE+hZRnNHNB9cm6nrgG/mdDoYvWQ9czgyyHd/uVGUs6CPF+ZdYnyH93NZ3uRY7g5FveN9JqsQbBHTe/1jLP+qqTivV5XpjOJ2D6eaEl+5HpF8Kw6rDxywnWZm1Imyl+SDMnhrP7UP0VRO9VgI0hYsjk5UWWJkf/zeMlYzjaHX1PFD6OtiGHyDLXiAqnOe7lN0j4kS/IuHvpjI2KW/mqXi5kbo5CNn++HWeRkNzCsutO86BAHkKHbzlnrXc5wca0xLMKf0wQhkt0HFJhem7YGU0ZQdWpAjTbTb++xuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by CY5PR11MB6416.namprd11.prod.outlook.com (2603:10b6:930:34::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sat, 12 Dec
 2026 01:26:22 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 01:26:21 +0000
Date: Fri, 11 Dec 2026 17:26:18 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Unsung Lee <unsung0317@gmail.com>
CC: <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>
Subject: Re: [ndctl PATCH 2/3] cxl/memdev: Stop waiting on remaining_size in
 update-firmware --wait
Message-ID: <axyiuhs5P8d-37gc@aschofie-mobl2.lan>
References: <20261121120506.1562043-1-unsung0317@gmail.com>
 <20261121120506.1562043-3-unsung0317@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121120506.1562043-3-unsung0317@gmail.com>
X-ClientProxiedBy: MW4PR04CA0079.namprd04.prod.outlook.com
 (2603:10b6:303:6b::24) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 02370648-678b-4140-61c3-08df57eeedae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|261021123027099003|261022105027099003|261022115727099003|261102123227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: VIakXNTF8KSYogCdbdWnk6p+TFG61xOhZzJNet3rs9NCcNSq0ZUaOKrrkwW1ftBFLk0ch2fWnivU4VLhQnqbx9gTh2asLyZhqFXxt2/OfHrWzGh8nU5iji7DZxaCzAUMmB4pKYi/3ZD2T1dRM6ttE2iYGh+ws2oB/NrhaaB/niYb2oL/uYKbGUR7Og6qYL61f//FFQatvzPYS5DWfzt0nZd3GSyoXfkPeuJQqdrE+V9FMzHsrQEe3KpaQB2wVjuU8wUlzKjpnT9wpAxQ3GFdR5s8oUAwL6XoHqorXQTR1ddJmOtNKUlOqxq0+p3yhEjXRqKvajv1sGKy7pwS+bbShVKUZslLQJ5Hi5ETQjBzqXVOuFujcYT7IL7NG5W2swFcjLCsL/n9IgiCokZSG0Z+1U8hnta953yh8zNflBOGrJPJupWGIg8d3/n4IAGONWRhqnlTYYYTIcYVWQBZjWRP8jggByLjxx2c290Bzs/SSBAjR9lcZm7bJKyPKe8zSz6zGzZB/ng03Uc5Ey4m/8zaABRs7oodknwOLtWSRVMln0ng5o+I956/PtqyUfKE2GbV0XSwE37GZTrVJR6YJSnBGo/gzLowF6JluCz8973mK2NCdumKhNoKOxNq/JGYpSrbzBAA1S/sNN4yrqbKI5EzlTFJ4ZlAAZCIzAcjynI9xKo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022105027099003)(261022115727099003)(261102123227099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Su0tkTyiLv7vZM87bLHZfhxVhMhPy3OJWhPSdQzSvTSZE2OLtgudu4dz6A7W?=
 =?us-ascii?Q?l8K9snQcB9MJax4tsfqACTb5MNifAsiCGrnvk6fkdOMJdiQ3ckQsgHGgUB6e?=
 =?us-ascii?Q?ie448lf4CCJQd2pNX9MMA+FtEvFEGa4d5hfQ/EmjNz7LwKeuD8KvePTd/sPx?=
 =?us-ascii?Q?B6WT/7cO4yt21hafcBs5SDJBGlo/wZQ3VYxcWbakno1n3PU7fkriwvTPv1yH?=
 =?us-ascii?Q?VjgZj4ilkvW4VW7Z7yRHjZTfFfwg/kPRs/rsAsixAneATb2r5uanHFm4s1GX?=
 =?us-ascii?Q?ojYy9jbSw4II+CTlcM06Cq4GSElEKEDb6shH59z2a4VPaWH+aeP7kzX9M117?=
 =?us-ascii?Q?mThqll1dzKDypNUlomtBsebEvycuBP+PVnlxIKbDg8zPXqRqe8T1F5uKn3dz?=
 =?us-ascii?Q?qBVG96KklpkiAQQrdB6VM9KKR2T3kV2lYb3FZHwYfjEid3Tn3UCXa7Y+xEGL?=
 =?us-ascii?Q?RBvJTyAVsdB3MiGnA3HzVoplDfj03/SLTa9Cp4lqFnuBMG5ZXFyuIRny/a3u?=
 =?us-ascii?Q?3fjYWogSODNHK1l5BAqIwz7IJy0BEBDNHJQCPGIM/hPuawlBRCR3Js7cnWaO?=
 =?us-ascii?Q?rrdIEIs1sQWk13VbxxBq9J2hfTS6W/KgrwmoJImWtYo8HwNCzome68slslRg?=
 =?us-ascii?Q?79yJG6AUEH0REXRjssxyQFzhMv+Ycpq+IG9wBZJLaPbCs7xPndILgZdUL4vs?=
 =?us-ascii?Q?CphmulQaX91A1ffgGGJwVp/2MIcx6o5RBw81WMcBoPn50LpUv5aLU5OlfEhP?=
 =?us-ascii?Q?n7KE6CD6vLFcLP7dB2lIDorOzBwZ4XphJM7DwIVkIrd9Mu/U+cbB9HM3OwoV?=
 =?us-ascii?Q?NOUVwy9rsZ1nN1o8IrhmyzNb5TGVllTQvv4/wVz8jlHlrGltk0WZBzfdJkSm?=
 =?us-ascii?Q?RJy/vQqK5sii3En2v00FofWgSUgh9crnx1MZjMtrK6Og+Ej/z8UegbWhm3Qq?=
 =?us-ascii?Q?z/Sy1xaHcQ2GHZyb7mV0bw1DOScX2fSHBDa9yvc5QJdmQOuk/0P6e0RSHJ1X?=
 =?us-ascii?Q?gdd5lRP5xQPZCuGjVuCgoE0RZLTtmoqf4T8gW0OBPpji8Ge6S7e5ECa28ePS?=
 =?us-ascii?Q?NUlxxVxsdkOFW9X6tEmY42nnL3SU/FqYjnqAOKdkK1pZMi/JaHlopYI5/kGy?=
 =?us-ascii?Q?DAmb4Cw3fCoqDMNtK+Hozkn+K49CRpRz9PmDtAMho5gp5AaFuKhhTIFkRlTZ?=
 =?us-ascii?Q?1GkXTcMaQ1XjarKlntgyXceGGtYpdmbNFyCHaUfzVWFqMWeNnemYyuQwplSC?=
 =?us-ascii?Q?c0YTFCN8wWnhz072x/dysKZArj/HccTRvoERj+aZUJLfd3vkoJExONbKSS5L?=
 =?us-ascii?Q?5Covh67iC6T6bzJl4tkLQUiru+XidD4abZ7aN8jG7flFgdJXyvRrhIBjPTdP?=
 =?us-ascii?Q?bmG2fhscTVRZA1lbFhAc+NqZY4TSEJjJZAIAIwPTVJRvNQhAPYSd5hHTABcK?=
 =?us-ascii?Q?YsIxmFadkuiLLSQpJnq0Hy+oz7y8T0o7YWX904yX56ZwuPid4S04Rko6/gQq?=
 =?us-ascii?Q?tw85J2iDLuKGQo4l+Oj8Ku/3MxQ18kJws0BfMKg28S5rmQqkJ0qlr2yXVETR?=
 =?us-ascii?Q?9NCDTmBsww7gs79C0voeQZMSX6CfAG0METx+lytDq4y6cgItDbGLu67XEPoE?=
 =?us-ascii?Q?+KhTKt75dgv+roCJBWquNFnDySWSDEbI2XrEOQ76YnQDHkm+Y6GQRsMTKK2w?=
 =?us-ascii?Q?BXYGgF0VILWWfHmNy4JWBao+9k416SrRc4N3UVxZ+7Iz+m5f6RQI46V4KCPn?=
 =?us-ascii?Q?VdquqpLordjqgGpMEv+fbx8JsBxSolY=3D?=
X-Exchange-RoutingPolicyChecked: aZ7qWkpo/DdOLURtl5sfurcgFktNX+ZVID9d9y/SfdH2rBGM4D7HGhm1VvvxNJ7E0GRnZvil+GbswI8AWqwmE6Ar+HBW/5xjWI7JVL/XKylaFn9nJazLVhN2vjvKx500oQC7TCni7lCx9R/YSQlEU9ipm3AGk5Qsl6xP1C/uy2YqysRcYAXx076nmmn0ajECjq59lhgnV572POLH4V1j5o2L5p6fW6OkBYw0/kUTAKxPq75b2EZSdtKPTdXTqP9Bn16SZ2NX5dVVzMBHXFrzo2twc9oacs1ZuxGEffpA3lryr4/faywdkGTYrdgQX1tHk5nAZMgn+9jLDovgis87zw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 02370648-678b-4140-61c3-08df57eeedae
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 01:26:21.4336
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ab/h/gZ7e97qfVMzAVGHsF93/In1ceYxVGlgDXtcXbKyjcKh2EgDYwK/1d+ZzePApubGVa3rrN6YREFkI/+xJlyW1ZdSy5AzJ4zYsP4Jg24=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6416
X-OriginatorOrg: intel.com

On Sat, Nov 21, 2026 at 09:05:05PM +0900, Unsung Lee wrote:
> 'cxl update-firmware --wait' polls until the firmware loader status is
> idle and remaining_size is 0. The kernel firmware upload core leaves
> remaining_size unmodified when an upload fails or is cancelled, "to
> provide additional information on errors" (fw_upload_main() in
> drivers/base/firmware_loader/sysfs_upload.c). After a failed or
> cancelled upload, status returns to idle while remaining_size stays
> non-zero until the next upload starts, so the loop never exits.
> 
> This is easy to hit: start an upload, cancel it with
> 'cxl update-firmware --cancel' while it is still transferring, then run
> 'cxl update-firmware --wait'. The same happens after a ->prepare()
> failure, where remaining_size is still the full image size, and with a
> plain '--wait' on a memdev whose previous upload failed.
> 
> Checking remaining_size is not needed to cover the start of an upload
> either. Writing 0 to 'loading' calls fw_upload_start(), which sets the
> status to receiving before the write returns, so the first poll after
> cxl_memdev_update_fw() cannot see a stale idle status.
> 
> Wait on the status only, and extend the cancel test to run --wait after
> the cancel.

Thanks Unsung Lee!

Applied to NDCTL pending branch for v86
https://github.com/pmem/ndctl/commit/2940ad5



> 
> Fixes: 64ad46b4a147 ("cxl: add an update-firmware command")
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>
> ---
>  cxl/memdev.c                | 3 +--
>  test/cxl-update-firmware.sh | 5 +++++
>  2 files changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/cxl/memdev.c b/cxl/memdev.c
> index 6e44d15..7f0d021 100644
> --- a/cxl/memdev.c
> +++ b/cxl/memdev.c
> @@ -796,8 +796,7 @@ static int action_update_fw(struct cxl_memdev *memdev,
>  	}
>  
>  	if (param.wait) {
> -		while (cxl_memdev_fw_update_in_progress(memdev) ||
> -		       cxl_memdev_fw_update_get_remaining(memdev) > 0)
> +		while (cxl_memdev_fw_update_in_progress(memdev))
>  			sleep(1);
>  	}
>  
> diff --git a/test/cxl-update-firmware.sh b/test/cxl-update-firmware.sh
> index 100d15f..e93bb00 100755
> --- a/test/cxl-update-firmware.sh
> +++ b/test/cxl-update-firmware.sh
> @@ -181,6 +181,11 @@ test_cancel()
>  	# cancellation is asynchronous, and the result looks the same as idle
>  	wait_complete "$mem" 15
>  	validate_fw_update_idle "$("$CXL" list -m "$mem" -F)"
> +	# A cancel during the transfer leaves remaining_size non-zero,
> +	# --wait must still return.
> +	json="$(timeout 15 "$CXL" update-firmware -b "$CXL_TEST_BUS" --wait "$mem")" ||
> +		err "$LINENO"
> +	validate_fw_update_idle "$json"
>  	# no need to check_sha
>  	rm "$file"
>  }
> -- 
> 2.34.1
> 
> 
