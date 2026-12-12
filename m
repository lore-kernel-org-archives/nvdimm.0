Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797039480;
	b=0bJM6H6OxOxKo//qyFINNKC8QKd7pu1I0IIUN40h1FMYRf7l3deL7ehlPJZzDkDO+KKL
	 HpIMq8DArmq0S/rALJ3/LbZnyKw8sE4HmhPDrBYcW1X7XM2iQKFC4Zh9RDAyDKeCUdGfd
	 JbniYROs4Df6WPzFyIHfo4zLcC1WnMEZhO1jPWaNTz+I5vxe+WeBlgGUnPRMYSZOt31ve
	 Oe+VkRKtxsAmzkKlwmhNm4vAJfGTDTB2LGZXKy9fiD50ulJHVDCRiQthQaG3scXbS1k4C
	 3FYawmyLKfiu8fxq5oHnOmnq/SPotucrrYNUfO8dxLe0g0FpsNkcyBCaFOstQg80cVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039480;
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
	bh=RehXYv3UUgLPeOASZfwI+gd8rK1JWILHR1nIYTZiAJM=;
	b=hsTrKZu8pQRvD7c8GBV4QshEWfzE56iGypgRAB8du1NT/2jWioC9+ortXT6h5VxZJ3nQ
	 wM8TD2I1kL/ZC5QqRjT8eZcRptxiVgPW+1RYPWKLo/XVvVoAEf+Uwc/CYVdM7eXeZgpUo
	 pomNuMI/CiTYcME7cGTBeJDUuu21fwRitSpvF+5aUeoF3A11m0ghUV3PHbKrjy1BU22+E
	 UNqiceYi4S3+317YHOaFUA1eIEA/8Sbfj+do+0AAs+RcK45duDkC1Z97c6579lCSfuMxy
	 LZTTqsbgZljvNiuivGB9hKI8PFE7hDRITfcMiF4cWnHDWVLtxwgYaKxK5276aeNZZrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G0+v64EK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68251606A334
	for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 01:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68251606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G0+v64EK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797039480; x=1828575480;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=RehXYv3UUgLPeOASZfwI+gd8rK1JWILHR1nIYTZiAJM=;
  b=G0+v64EKQsRr+AbVA0xVMFy6C6/AYh0RdahNX+pLw2d4+51n85dmIOoz
   srInBY14LNj0EJ+G/unGxCSWxodfxNGjFSUKINMawtD/RDOg/zbpo8BwB
   gATrhyc2aYhCcYbTchqWzFbucDAvAiZdrJ1bndhDdXUOFEaLATh71XF42
   7olZE2umdoak8j6ZueEU4EbjhoGy8f4eSNQOqeNnmGXMEvq9XMPWe5mmf
   OXDtbgRVYozoW4XiAAW7RM/fd1MgHFd/RmLlOTPi+FwakJM+grSePY3N2
   g+JzDCSscvM8Dwnih1XScRHxoknvpeqeR4CxDjI81sKFNtx4pdMFq9F3q
   w==;
X-CSE-ConnectionGUID: 3KN+0J1iTnesZMx8ynBSjw==
X-CSE-MsgGUID: 7P3ofOvFRiK6fZbGZ2ofRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5994257"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5994257"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 17:37:59 -0800
X-CSE-ConnectionGUID: wUSXR4ugRqmQEm/QOPrpKg==
X-CSE-MsgGUID: fzDrOLGrRRCVkZq/iNz3SA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="15814431"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 17:37:59 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 17:37:58 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 17:37:58 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.61) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 17:37:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R+S2C6oDTCIA683gqQvGI1EKjMYqxYtQtyY5phzzs3yVVtNAEt6MBYrjYTklmfsYOj1kQxm8wV/4PuIoKjXrS5aKUaCHs6MOdOlP5Iawgi+tOoZukfdyYEF71S/6CXf9tKL4iGtg3lC4vTXTO9YKJKKqsHo1lfPGOiwsPql3WxonzzBfHQRBopATPxTtLzl2BRDC7CZdowgA5eA18DcPsDNHDm/OxeE9CSweYUNXpqJJkShOxULK4vDNdjOSk7MX/dUN0j3dasVKKIqqrI/H/B8ulxjG3iI15PNkdlugr1XtEIxO6OAW6W495gdKKw4LQluLe0koXQvQbWVH+KcLFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RehXYv3UUgLPeOASZfwI+gd8rK1JWILHR1nIYTZiAJM=;
 b=t5pTEfsLi1MmaBHyqudYmj2fxvpD2wwDL6t1M7ddbgvgfiV952Q5lGBYEVDSsC6xnYSFrVFUsh9+DmWsBa2521MMIp6LXkWN+JyD7huffEPc1A6+JHnTBvZlMQdD1OjEQBY4/ORP9zI3ZpYzunaKHKQVqK4MIKvtjgiTCp8sc3ixBcG8WByArRRWIj2a0TbXt815lN0mj+hpKIjPvbP+4l+++IxhBTdsSjiraoB8ddnNtIAlQikCmCdUnu+NGj8my/3nJ0GYi13b85/Sxbjkg3CGm0OC6pSTjPcpgp7cZVnyBTdyNifAfq9QWdTvI9uR3JKEeRqanBfih/bJLZshfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by EAYPR11MB491740.namprd11.prod.outlook.com (2603:10b6:303:2fd::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 01:37:50 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 01:37:50 +0000
Date: Fri, 11 Dec 2026 17:37:41 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Unsung Lee <unsung0317@gmail.com>
CC: <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>
Subject: Re: [ndctl PATCH 3/3] cxl/memdev: Fail update-firmware --wait when
 the upload did not complete
Message-ID: <axylZUudqJRAqvOV@aschofie-mobl2.lan>
References: <20261121120506.1562043-1-unsung0317@gmail.com>
 <20261121120506.1562043-4-unsung0317@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121120506.1562043-4-unsung0317@gmail.com>
X-ClientProxiedBy: MW4P222CA0029.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::34) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|EAYPR11MB491740:EE_
X-MS-Office365-Filtering-Correlation-Id: 83c4c753-4b15-44cc-85c5-08df57f0888c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|261022115727099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: dPhLP1I/2RXt8R33S7jQLTWMuV8uBuhMOTQTGt77EiyGefANlu2Gt/o/txWOrWL7q96NyGJFIdPwl9WaqXgdGw1hHHZ4dUISuL/2dPVjK+YRgY6bR3sfT8drmMUoFjgJt8E+0+OPwrMyLjM5vmmxybEgltpzNeKCWhOHsw5RJGhxlwrDrzdEO5EFbH0JYY3atHIFwr9GT/un7ug97Z++5OP+gbnU5oXTpRMzncfb+4qa0BMP9B6mwmRRdSZUh3SQKa7tQ1jBas3ypfTJGz9ntzSux6W+wAuKXJ3gwiEFAl5umb7qJZJcG+rRCN+CirjV9tKfJLdIq4ftYJRrGSJJbGTO4upZClgeidRpwLT7JelBsS1UPN7u1Je96/DBHa1ycTNJz6gVCj4wE/LcrNzXQ74m+zo3gz3UzP48ZP0goSNKuUNEEwbY75un6cCTcAxkxW54YL90O//W0NMqfPEWB6aiz++RSDEk/s0rAjCQFaLlSEV5945aQkQfoeut1oRKK5BH7JHM9Aj2/CYN3tzWbKOyP/s8hCeArmEI5X+YBqboHAYxjcyKkhIwxlF+BZXepVtWPDEWtkvd5sltho/FxuctSl/Uef8TgJIggJaDdsd2M2nT+PmLvbD+4MdqAIvI9Y/W2hwVB99Rns8FCQ09sPJmpQmkhjdVPxPHiUoEiE8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261022115727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9f12KlKE/SykHazONYPgLxzx2sR+E2reJnGVAaxujAi1b+EchpRG8mxg0tnR?=
 =?us-ascii?Q?byv2nuwIF5kC7ohbQZB6xXrmNrRqS2EtkV1UvMUsicy+IX152Oq35unjnNwk?=
 =?us-ascii?Q?5I6AW2oPyhEpUX5O51ePUHSr3XpE8t1r+qz1/M03BcPRxV5Uq9jkIZ9CTjWr?=
 =?us-ascii?Q?5C0aDhAfdYHY8DjGcMhy85Tijeo8wSi4soR4Vokl7edBVK6vCxNXSKmbhODt?=
 =?us-ascii?Q?gazOi5gqJeKEklOfBkVbTMg1KGq5htq637kNbzOpFrCOo//kFCkoPj/SMxtv?=
 =?us-ascii?Q?WUGRsB/MI8TXehfJ3tHqyvjajheG9jZdDEGueHdl03JPCkjJRCggQGBAFZ1H?=
 =?us-ascii?Q?Ws8UJ6LIEY7rIX3EeizQDkApflKStDEQNZqHFGnU3MQrRLme82sANft1liFN?=
 =?us-ascii?Q?x8qAhHbm+aYBQ5MvfijyZtKiT7lpaoMfgpyPoE0v0N1v66Au1CDpYLS0sNW1?=
 =?us-ascii?Q?Muy+OLPSdVtsT3+7o4Ojd1JmdRJDiI/UleWSYMaZS8HV+jCB4XrslFGB5ZQR?=
 =?us-ascii?Q?wbV/CFUQPNTBVGjuhAD/e6FDmp/M8vsOKuEV8VekGQj3755DjLctnZ686shg?=
 =?us-ascii?Q?mt5nnDH2HsTjoolUL01dRbKEyrOHlp+2t0oE7kJj1m9ucZxrGLSXPIDQR0zZ?=
 =?us-ascii?Q?Q/FyskxgJwYZFnlGwXpmsgMlpsOhx0wZNPMaNCnHK/dKggFSoS/zwBAeZ5r0?=
 =?us-ascii?Q?+KjlllBeTKV0l3fczYad6KdSBa3ZFC3TSfWIqvErDcwArnG31OID6nf9U1HU?=
 =?us-ascii?Q?4eG1Av1q78pMXmtCOk9ge0mKqpohPWdUoo2Ci95mEAI8x3KTJ/BJep/JUA4h?=
 =?us-ascii?Q?KlyKgj0yMQoogtkGGO6dUpQLzf2LCPlUkbQphTJrnah2RhtSepE7+O5Rek6h?=
 =?us-ascii?Q?8zWvca+KFrKXUmQ0l/+ZDv3w907htOM0RoZ1m/8GI4+FZnHAbpMogeLaJ0Nb?=
 =?us-ascii?Q?102DTnvKFLJHYhBbes2SmXbSNQg60U+bm+jECb59UhG4CNlscZkmNEVG/QU5?=
 =?us-ascii?Q?5ugplQVIAA3P7uUPMMzIFa5PfpEB9E2R+VcW2FUwqQFPGjcS7jMKBX4LRpX+?=
 =?us-ascii?Q?nNMPz/WzqOXqkUrDD76jG2dIsibsZdLwo5jVy31UNhQQ6grt+OnHWUrS554J?=
 =?us-ascii?Q?dpph5wyRiiwu6ff7yQQijsHyk6BGo66GpYi9kfaAxltOF9ZSE0BR9uaGosi8?=
 =?us-ascii?Q?845QjGjSaucEC/fJd+GTqCjFv2HZ440Xq/tJ67Y+mCXLUiVQ9OwfGN9CT0sk?=
 =?us-ascii?Q?n1AoIUJvuWDfsafqIRz/RUyUu8s8UEaPLwUZ+cQAvOHv+p8LrwzBBhBj1Oj3?=
 =?us-ascii?Q?SHzLjlQElmnRZMyzk5vrmHW9qvHI+ZtGF8OJXGViK5W8LVpKeAQP5i9KEFss?=
 =?us-ascii?Q?V4+gWHn9GNje5qz5RNDmN43nTpOXokjO5wMHaWLrxutGgLb1sYQNrjvTvAcj?=
 =?us-ascii?Q?pYBXeiqZ8ExSBMJVvSuWCnk6tHcx0EInwOQaXk+eyhK4cbMqvrjF8XOevRGn?=
 =?us-ascii?Q?NHzLyexHgN66KZKE02L2hpcqZ+tXoJbPh55ilqj03Qf4I8Ug59wvAqh5Dt3f?=
 =?us-ascii?Q?gCUcPEAE0edlxrDcvAjfpzcBgrWcdyDWIlNnkBz15d959n9e4rf44j2crJZG?=
 =?us-ascii?Q?euNxESeuecpYOhcx39u8GN3hblas1m1E4wBqntwhKqW5Em04RnIVPL02D4zw?=
 =?us-ascii?Q?dzhY0CryqugjP0BPF0ZYK5zKoTYRoozOLHcrfqGhtWvjpsXxv/2pfFCsbzqs?=
 =?us-ascii?Q?ZEautE/0XStejsjqaPomDshjAhLCvIw=3D?=
X-Exchange-RoutingPolicyChecked: Gv+AcWfVDnNKrwNvCTSIDH4+duPh8v5MNwpxPMKaIeZ8ds/8nRkQIvIN78ushxwtAZpZ1dmoOptQwwULDCNjJmE4XPobAysV+9I3Qkt4W0LeO0qQioPJXUgO28p0Ca2McwAJWXGONYl8sWBHNAjOoawbZiXXxyzd46oU+vEPYffoIohXCWk5UL+Cno8Ua9fkpDoY+TFZCAn+tmIAOrY3u+W9JVTVhfVxa7Ve29Lth9VFe4sYg284dLJYB9b1Dstzxd4eTxNVnIDM//1zkFzu3rRYg5+1KQwMD4hdhlMp1il9E47PKrZWqGfGCwPNqzcLtYU1r6POKTFcxbDS4XNl3g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 83c4c753-4b15-44cc-85c5-08df57f0888c
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 01:37:50.5776
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SegTAiyZPcGmbOXceMnx2YFV0LDDK9rijU9arDPzKpAiV9NMoW/5iPuP4fCs0oLj6VghaprNIRVdB+eexnElX2O3MAh1OaNB/K9wvCeYC44=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB491740
X-OriginatorOrg: intel.com

On Sat, Nov 21, 2026 at 09:05:06PM +0900, Unsung Lee wrote:
> 'cxl update-firmware -F <file> --wait' returns 0 even when the upload
> was cancelled or failed, so a script cannot tell a failed update from a
> successful one.

Hi Unsung Lee,

I've applied patches 1 and 2. Thanks for the thorough testing!

For patch 3, yes, please add the libcxl API to read the firmware
loader's error attribute and use that to determine the result of
the update. Please include the error information in the diagnostic
as well.

For the new API, f8263bb8aa8b ("libcxl: report Back-Invalidate
decoder state") is a recent example of everything a new libcxl call
touches, including where it is documented.

When you send the v2, that will be a single patch, new email thread,
but do call is a 'v2' and include a pointer to this version in the
changelog.

A few smaller things for v2 below...

-- Alison

> 
> When an upload fails or is cancelled before all data is written, the
> kernel firmware upload core leaves remaining_size non-zero until the
> next upload starts (fw_upload_main() in
> drivers/base/firmware_loader/sysfs_upload.c). After waiting, report an
> error if remaining_size is still non-zero. This covers a ->prepare()
> failure, where remaining_size is the full image size, and a failure or
> cancel during the transfer. A failure after the transfer, in the
> programming step, still leaves remaining_size at 0 and is not detected;
> that would need the loader 'error' attribute, which libcxl does not
> read today.
> 
> Only check an upload started by the same command. With --wait alone the
> value may be left over from an earlier upload, and the command keeps
> returning 0 as before.
> 
> Add a test that cancels a blocking update and expects it to fail.
> 
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>
> ---
>  Documentation/cxl/cxl-update-firmware.txt |  5 +++++
>  cxl/memdev.c                              | 12 ++++++++++
>  test/cxl-update-firmware.sh               | 27 +++++++++++++++++++++++
>  3 files changed, 44 insertions(+)
> 
> diff --git a/Documentation/cxl/cxl-update-firmware.txt b/Documentation/cxl/cxl-update-firmware.txt
> index b7342aa..5af6520 100644
> --- a/Documentation/cxl/cxl-update-firmware.txt
> +++ b/Documentation/cxl/cxl-update-firmware.txt
> @@ -76,6 +76,11 @@ include::bus-option.txt[]
>  	it will initiate a wait on any current in-progress firmware
>  	updates, and then return.
>  
> +	With a firmware-file, the command fails if the upload ends
> +	before all of the firmware image was written to the device,
> +	for example because it was cancelled or the device could not
> +	start the transfer.

This text describes what the remaining_size check catches. Once the
result comes from the error attribute, please check that this
paragraph in Documentation/cxl/cxl-update-firmware.txt still matches
what the command reports, and update it if it doesn't.


> +
>  include::verbose-option.txt[]
>  
>  include::../copyright.txt[]
> diff --git a/cxl/memdev.c b/cxl/memdev.c
> index 7f0d021..fe54258 100644
> --- a/cxl/memdev.c
> +++ b/cxl/memdev.c
> @@ -798,6 +798,18 @@ static int action_update_fw(struct cxl_memdev *memdev,
>  	if (param.wait) {
>  		while (cxl_memdev_fw_update_in_progress(memdev))
>  			sleep(1);
> +		/*
> +		 * The kernel leaves remaining_size non-zero when an upload
> +		 * fails or is cancelled before all data is written. Only check
> +		 * an upload started here, a stale value may be from an earlier
> +		 * one.
> +		 */

This comment will change with the switch to the error attribute.
Please keep the reason for checking only an upload started by this
command, and make it two sentences, like:
"Only check an upload started here. A stale value may be from an earlier one."



> +		if (param.fw_file && !rc &&
> +		    cxl_memdev_fw_update_get_remaining(memdev) > 0) {
> +			log_err(&ml, "%s: firmware update did not complete\n",
> +				devname);
> +			rc = -EIO;
> +		}
>  	}
>  
>  	flags = UTIL_JSON_FIRMWARE;
> diff --git a/test/cxl-update-firmware.sh b/test/cxl-update-firmware.sh
> index e93bb00..d172994 100755
> --- a/test/cxl-update-firmware.sh
> +++ b/test/cxl-update-firmware.sh
> @@ -190,10 +190,37 @@ test_cancel()
>  	rm "$file"
>  }
>  
> +test_cancel_blocking()
> +{
> +	file="$(mk_fw_file 16)"
> +	mem="$(find_memdevs 1)"
> +	timeout 30 "$CXL" update-firmware -b "$CXL_TEST_BUS" -F "$file" --wait "$mem" &
> +	pid=$!
> +	waited=0
> +	while [[ "$("$CXL" list -m "$mem" -F |
> +		   jq -r '.[].firmware.fw_update_in_progress')" != "true" ]]; do
> +		if (( waited == 10 )); then
> +			err "$LINENO"
> +		fi
> +		sleep 1
> +		waited="$((waited + 1))"
> +	done
> +	do_update_fw --cancel "$mem"


If the err above fires, or the cancel fails and the ERR trap runs, the test
exits with the background update still running. Please stop it before failing
on those paths.


> +	# the cancelled -F --wait must return, and must fail
> +	wait_rc=0
> +	wait "$pid" || wait_rc="$?"
> +	if (( wait_rc == 0 || wait_rc == 124 )); then
> +		err "$LINENO"
> +	fi

Above check will miss a crash (139), a missing binary (127) or an option error
(129), which would all pass as the expected failure. I believe you can just do 
this since a failed update exits with EXIT_FAILURE - try this:

          if (( wait_rc != 1 )); then



> +	validate_fw_update_idle "$("$CXL" list -m "$mem" -F)"
> +	rm "$file"
> +}
> +
>  test_blocking_update
>  test_nonblocking_update
>  test_multiple_memdev
>  test_cancel
> +test_cancel_blocking
>  
>  check_dmesg "$LINENO"
>  modprobe -r cxl_test
> -- 
> 2.34.1
> 
> 
