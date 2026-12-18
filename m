Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622028;
	b=phTZZRNEqX7n5FOrfVjEp4UbLqYcbYpqLZDVsaxk77jYMU9ed3UNwrJA+bFYnZwoIQC4
	 3YDHuLq8C0Nt0sqdD/Z5sBF7QbqZRminU7hLEyf/4ZeT30JrKT3/5uU3Vriw6IUKZVU0X
	 iJk72zZbhfECUrODgPDLwBwFFZ9lhRS4K73byUo8P882h7IPQQyHv6bBkAzJ+XeN5A6S8
	 px9uZdc36Z+vT5kjUfZxER9ucH6UCn4NNMqgerAnKu+jRoIAzG8bhb9F8JvsSrUBgV3U8
	 pdpWjhPvxdCtAtSAN0lnSqxIVl4YxOS4/cc6zh8Jn7cFgSrElJ6jRwyxy6bevSAZMDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622028;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Content-Type:Content-Disposition:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=ZtWsGSvKybxL04Yji5fGfESLZZkmfZ3vuZV0s+vwacU=;
	b=MyH0ZXdpx5W0YH4pGXg6jsPoS2Qv+6fa/EXcEhgkROcuNikK1okVVPw7vfW7QtTy7Zp/
	 thh8b7n6uTyLuK50Y8TtIhd/TzChA9TpKEMG3zQRqy5KgOV5aq4t8GmiwsU2pV5RjMnSa
	 FMC5TdWPbl5ntQsf4mi7gr9Q3a62lt6Djx+WpRVZib47wsPpIefgMsraE4965mIpqPaIZ
	 Ebw2U0Tj3yykGKU0gjfNPE31dKJ6832KraFrz6UG7+tifGDBzp6Ex+J1jiz9k+7OjZfS4
	 DkBqfJrZxjRSGBgJ8KMBCBT7CKARDMSoph2tZT3FSzzR05Up98whsbNsQrJ1cPD8Gaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zu5DOFuJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10B1606A333
	for <nvdimm@lists.linux.dev>; Fri, 18 Dec 2026 19:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10B1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zu5DOFuJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797622026; x=1829158026;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=wKw1cY23OAO/P7qPt7o8jlkxzC7oezumbY2o1kUIips=;
  b=Zu5DOFuJPEtxAoLZfPpyQYmgD2gQQqKpkt+dxQrbazBc4ez2xONzCNJw
   xLDDhiKiYBQJFlXvwU8x1qLT/h132h8Je3CXwO4V6TXjspNNqYsdRYHwF
   q5Gfp9yekMbFd8eSp4VWgHxshMcil6ODvM8N8YJEHcnVBSXi5mtLexiTb
   OFj6m/1EBGayTckw13y+KOhSs1CF+NQ2MFyJXYwNTgbyMjuEC+Droxh6M
   X6+KOxBGqjvWMSKV/cV9kpZS39L7RmskzWpGlM2cVs5DZ3i20d6ip1BBR
   papghX+IK5NCMXCylh2k6ulH49+2RdLl7kajI3F56qb4Vq2vxVgN5eANS
   w==;
X-CSE-ConnectionGUID: JlgGzJqlS7CSDLBllRCxcQ==
X-CSE-MsgGUID: oCEpn2fNSdeQGcF0EfLvzw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="189868"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="189868"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 11:27:05 -0800
X-CSE-ConnectionGUID: 0tlEbdrYRpGDyoLhloTR3Q==
X-CSE-MsgGUID: DBsHIdc/SX+izLbpOt52Gg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="9625188"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 11:27:04 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 11:27:04 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 11:27:04 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.12) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 11:27:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nb64aRodjbVEEoM92Z6InL9doFJZUUC/G4VnaG3MYapa8jsmb9vRDI2BHW/5gTfjeOfTj5KWSoF5NyO2iJRmFXv+3AMdK5EaOvPUJbRYJpHgGB6qGohg40oV1mz0iMzPRJJrPlvk9aHsMpfUXIHB8SlX0hYn05Y2FbAI7JX3RNyaUhBec09rEWN6hXMfEhysil2TXaz30MOxY8jVdpabkJs3FoCeHj/egTSMl23YTMy9/2KP7sdKQOAwI12b9YLPjfaJswb2v1WYEGhwSUIuDHnSIcTT73RyopZgc4Z+UzE6vusYaYmKOq26VlExr2auHEPWPRoptd4xlotWJMZQlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZtWsGSvKybxL04Yji5fGfESLZZkmfZ3vuZV0s+vwacU=;
 b=FuvELlqn6u5j8GKIsZ/BPkdn2DTJBS8zKS/9k4Uhc9Wka0MZcv66LaiScyEyfocllqDpFZ4AYF6RRxXpaFDxOktjJ+Y2XkKQdBr+7rTTjQE0vcxDYqIykmPqODOPrwYKwjLvRy1JN2mzWWPE1f3WBoTt+MtP7YRfb4oQz+29NtgPND7XoGKBPhFvEAVDZHrtRy67Nu368PJ3MOsW+8Tkb25uMyK3u76sAAIjyOz9YLWtinCc+UcD7wWI3YWGfe6oXPuYXYsHefzrH8VuqtYYb3uNaxcvAdOLPqd2jvPKZRGIRFB373QSyvfboLrJiHjWzK4PiU7jErEBmNfeirAAZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by IA4PR11MB9033.namprd11.prod.outlook.com (2603:10b6:208:566::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 19:27:02 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 19:27:02 +0000
Date: Fri, 18 Dec 2026 11:26:58 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
CC: <dave.jiang@intel.com>, <linux-kernel@vger.kernel.org>,
	<nvdimm@lists.linux.dev>, <vishal.l.verma@intel.com>
Subject: [GIT PULL] NVDIMM and DAX for 7.5
Message-ID: <ayWJAsZuB-KQ7kTx@aschofie-mobl2.lan>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: MW4PR04CA0101.namprd04.prod.outlook.com
 (2603:10b6:303:83::16) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|IA4PR11MB9033:EE_
X-MS-Office365-Filtering-Correlation-Id: 56519cf8-3ca0-433c-e7c1-08df5d3ce43d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 7WZV8VDltqgPPGRdsT1gyBISliuN+J+t6Sf6UACbqd6b8i5dk1tXSBv0CzX3NI8iWjy0xFjljVXbnO9nLXlQx5XmhtjarIx+hWBd0GEYN+VLkfMDZQjXqWRALiL8NMNin6b7kYTdCxPHAwZtmI0LzO/X92EzrQ9rGIqemjDQKKIpDNKyc8HwNucrDYcHxjCzdcwohY7R8TnRqJfS976HQEqZK/fjhE9+oLAOKaYyrGnCEQEGYWSiwvOi6Kbixuax7Ohbwv/w08cAVy/Q4lvM9uolPDHf514bm1p220NprizU2o6GV/3IgunwSxFeutlXktdzwyXTTNyaKq9e/go6JqQ7D8OOg61RjqPfx6LmXZkUHcQDptueXLekL0VpK9R+fkaRSwbpGz/tFfv6jM1Fv+0x3CZ+0P2wyYWw1vWIvkh0X3luBqvcV6Thp3AnhMOxLgIJU//jUXNfuSU4q5of/RlgHzM2hL/eEPKexh8rfLdkub0P7KNofaPNPIbuopjMV8ivi/0hl+VdaOYtYkRyies4TiLs+46g+tyn/qUWtAjGWMznEAdsF3+XniLalQs72AcrQURUyEgkN+tqDZHuJ4pU9L2LvAWOpP5AKFSTaPWgrtMFm+dO+lRlhkD8qm1PRPqs27n70xksGFAWHkGX3JwMz52TAOuaQgfjFy6ouQM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nRpe0kNo3EQnss/O1sQ0Mzc+5W075zuLMynoD0+rLuFzaX1Vyj7XU8z2SBb+?=
 =?us-ascii?Q?MQBIFowpBXOyw9mZaxQFlcyIgmvJNUUMxITkAk7ILMZo32caTY1on0aXBlau?=
 =?us-ascii?Q?93fS8tlCaxjjSBih04ITFXf8jHxe6D/5ByqyRiDnHpPGl8Ld15eoAYwlZYcw?=
 =?us-ascii?Q?n6De9Kt6pXBIfACC1s2RF1CY6oHwWNWF6znVhxUg09CMpTWltRooQ5gffwrC?=
 =?us-ascii?Q?bmSfAH1p9FNs/d5CTmshziZ+JafgwjHUUoWwuEK4Uuja22I8zTRAVXvs6oKB?=
 =?us-ascii?Q?XQ+ygIlSkRIS5PV7MJvjYgUHILnxDm89m0Qa5cV1JSqbJgy8EtAp9f3GnhKg?=
 =?us-ascii?Q?cqZI51L1nt2oiOG1jo9IsJ/yHN/Kva1XTuYzj0TtIPe6r1XMKQprQ8jeJBQC?=
 =?us-ascii?Q?SD7GFfK/fCSz4gz5qNF53k95NU/YZNc0mqtS5b2ObhcFdIC2f2gycRASHWjq?=
 =?us-ascii?Q?1aUc7bBCFiEbIK95GFsk9Amq+pTa2oGSmYHpziBdkPhAVmW/xHbJmLYdOlZY?=
 =?us-ascii?Q?bUqnuS33AFeokHOdDAErQl2vesPR0cOBD+EVKp+bqbaDwwxJqQzVVm/+8s5r?=
 =?us-ascii?Q?YyvGcIgD5hT+auCN3CiqS1YbXikRbzH5oc8S77J4rMkifYtCIw2bmOEXuXqu?=
 =?us-ascii?Q?GiKl+6Hxuxt1wUCy90nw0OVTNPMoDxnutIwJnMdkSlxASScTiYq8V+R2aT7Q?=
 =?us-ascii?Q?2l3ClgELTf7QRwx8zUj5bJP9TcbkPU82Crw3/f32SJYMKG7gBb3ec9Wq2zWQ?=
 =?us-ascii?Q?UdVR2NTqW8pLkQhs8t9wxOHcmaU2TWmh/JkbvVgpppNhbY3cNCnpFWgLkCYq?=
 =?us-ascii?Q?9NJFnOESEWUHLMxNXEmuPp390wFIIAJ/hbey/2RHPA/U67q03kgjS+bfTGGn?=
 =?us-ascii?Q?nBdE6PaeejV2+PQcelMF3ifHQ/d8zVbsOwBVwZ2jGsdgDkcG7xvpJDhhWIBC?=
 =?us-ascii?Q?THPC3ebBLkCWhYz+m/biaV+DbbaLMoX5Tn1i3BrvkTOIZDxOhSIQ8wFkdXbq?=
 =?us-ascii?Q?FAglwE5ILbNF8q2OIYY2i7f+aGK3Ye8yL6uGpjZyUntUqU3At3CwYDEfCwGO?=
 =?us-ascii?Q?1uISIi6rGAHYVBbdFHj37TG3UJVjKcs+bcMBBH8ldJbZ9uhRDDChsj6XQ6iL?=
 =?us-ascii?Q?GiLeOGjK9Z41ZiXKA3ZMdM+12oZ1NTWRtjhAKH4zMq7FSbS+CIjSpHXirIoU?=
 =?us-ascii?Q?0yiieCrxPqFG3ZcGGKAwLPNnuA9LYX9thq9w3ypNRCuK7/QMoyoVp5aLjhzf?=
 =?us-ascii?Q?Oo1CTXCM1j2YgcOnbDqVVG76dZdI571kQ3BcfAkCxvZv7AyGKInV72HlAMbn?=
 =?us-ascii?Q?VTBKwT6gly3aEnykGaUBio5Y8d8+h5jdapr0qeOpS2gNGvuQBQ+BCi63td2j?=
 =?us-ascii?Q?NztYWiswyXIaQb6phdiR1wIrqeYB/yBJL/eTSYZ/EqMKqj1X9DLXiPcUOcj+?=
 =?us-ascii?Q?8SyBune52wSFjY0xX4wjw+Noiuc5fg0+cBz89U/r+Ze+ifOkpEiArOxAjBdl?=
 =?us-ascii?Q?MsDGuvJdouUo8v3+do0kR1ieHkq0RAl2V5YwJWKh71VvsTK0LVF9+l0v8hSn?=
 =?us-ascii?Q?iBUTA6zZvkvtZcdhH00F6Bwtr1fPfpsDDAp2mAdRwUpCV4zHY86jybYNKS6D?=
 =?us-ascii?Q?X6OMVUmTlDB2uHDqXSKHY6a7s36n8TYX8qManPszXBt8YRVB29WqWvWIwtli?=
 =?us-ascii?Q?sjF4JFCLFnQbgxnRNsuISpg3ia4fgekbBAw7HK1v7OL/7+MXhHxmtEp8HrQ/?=
 =?us-ascii?Q?J8hWsXUVvB2R2VydHMu6fN1rgW7PyfE=3D?=
X-Exchange-RoutingPolicyChecked: krW0N8Np2UmJtRx1+wXrSS3i3+G9UpTlBbQLTjqsif/B3/nGO51et8r+CQ6prNFyIRAiOru+9oZHmJHsMVcVzJjD3D4S/LhUCur1s+/l2/ogbPwwqnxu4a87sFAWFxeMZ/yE9H3fWYr9v/XCw+Zk+LX9El87Nyts+N0bIb/rlSHipOmOF5Is1odFCeIIPfx8PHXYtmMM5L7OrkqHS9YPWjHOMr3JK2jXykfBNPutbBN9VMjRlV9SjwCnSy6RVgOPE7+MQZ3CN2wHxIzHVtAPPw1A4kw8ktXb+Ku8AszvQSp1NmIfVaWO9fXa/N5g25vnaAIyrZVnHkzVArr8r3eCIw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 56519cf8-3ca0-433c-e7c1-08df5d3ce43d
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:27:02.1410
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2QUAuKwj+a3JV7Y7Mr+xMzuSkTvohiq6cvm/++QCOFUP+r0aK4y6dyQDPZpvbh3P71Cq4X6QQJ4aZnK//JDH7AKIF8HNJibd3fXfmh46WFo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9033
X-OriginatorOrg: intel.com

Hi Linus,

Please pull to receive NVDIMM and DAX changes for 7.5:

    git://git.kernel.org/pub/scm/linux/kernel/git/nvdimm/nvdimm.git tags/libnvdimm-for-7.5

This is a small set of fixes: locking and alignment corrections in the
DAX bus and pmem code, error handling fixes in libnvdimm security and
pmem, and some housekeeping that moves Vishal Verma to reviewer and
updates his mailmap entry.

These have all appeared in -next for 5 days or more with no reported
issues.

Thank-you,
Alison

---

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/nvdimm/nvdimm.git tags/libnvdimm-for-7.5

for you to fetch changes up to 01cd4a8c05a0be2830f0fb95d31b3bd0ed238319:

  dax/bus: Fix Device DAX range alignment validation (2026-12-11 12:56:11 -0800)

----------------------------------------------------------------
NVDIMM and DAX for v7.5

DAX fixes:
dax/bus: Fix Device DAX range alignment validation
dax/pmem: fix unaligned compound devmap initialization
dax/bus: Fix size_store() error path locking

NVDIMM fixes:
libnvdimm/security: Reject malformed security commands
nvdimm/pmem: Propagate devm_init_badblocks() error code

Maintainers and mailmap:
MAINTAINERS: Move Vishal Verma to reviewer for CXL, DAX and LIBNVDIMM
mailmap: Update Vishal Verma's email address

----------------------------------------------------------------
Bart Van Assche (1):
      dax/bus: Fix size_store() error path locking

Christophe JAILLET (1):
      nvdimm/pmem: Propagate devm_init_badblocks() error code

Muchun Song (2):
      dax/pmem: fix unaligned compound devmap initialization
      dax/bus: Fix Device DAX range alignment validation

Vishal Verma (2):
      mailmap: Update Vishal Verma's email address
      MAINTAINERS: Move Vishal Verma to reviewer for CXL, DAX and LIBNVDIMM

Zijie Zhao (1):
      libnvdimm/security: Reject malformed security commands

 .mailmap                  |   2 +
 MAINTAINERS               |  10 +-
 drivers/dax/bus.c         | 207 ++++++++++++++++++++++++++------------
 drivers/dax/pmem.c        |   6 ++
 drivers/nvdimm/pmem.c     |   5 +-
 drivers/nvdimm/security.c |  39 ++++---
 6 files changed, 174 insertions(+), 95 deletions(-)
