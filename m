Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265348;
	b=1KeW/9AN5joXvJrBGydsq+TEgvOxTGkIjI5kIvOhPqesktCyVHPWGvJLAFwGJYud1X9c
	 pWJATkSV8snocedgtppzAT7RKGE5VnGu6JqIPL/3OLrJeu4nRbkzqNUbJXzieVkaTYfYZ
	 IZznUie7GM1gOiG4F/flca6Rf8ip7LZcKGV3+IalpuUL1VmcxAJXkmFE32WrWUZT0gc72
	 Kcu21Bb1Vv3YlTStrR6gohaQaMiF62SAUnpn9mNnRMWZN2jODEiRsZVq6fTA8Wsccd5CI
	 ILtNCryYjwrW9cTOU/6Ys7d6uh39jhMnLd9lPTb7bV96q35d39SuG/bgPXkjHMfL2XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265348;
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
	bh=Sj+h50cR7t8/vm3yrIi4m8gFpOf7cxskVUQ01HRiBJ0=;
	b=2azrZoqyjdFBzjSwTXu4SQYOsrROcUv71aYmH2G+Yn9i7YGBKNN3ypw9eEW6LzCheQ+c
	 WJW+ufDt7HhJ2XCzQYLh1w1Lnd04wWbhCZEm4UreKT9fWky6Sc9kUeSo68Kig1vMLO1VP
	 sasN3UZUal3s5WZWKR63rm5QboowCeympy+FUsH9J/RpO1+/Mi4h7DGhGPH8bTZ5f3gm1
	 iO2S9sos5GKrC0Ge086xj37z3agRiCGMdWU2tvytG3p9NYkzoe7s3pwxvpOKy8582p3tF
	 UejaKt15lr+sPrXro54IPLP6vMt6tzq5edWJf82lxpiJVvHyTS3Io5FvzHiz2kM+Mvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mm1kKXd9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AD0606A32C
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 02:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AD0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mm1kKXd9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796265348; x=1827801348;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Sj+h50cR7t8/vm3yrIi4m8gFpOf7cxskVUQ01HRiBJ0=;
  b=Mm1kKXd9oFtb5VyE9yFJBfpt4ujjtjsntxEEES5idpxdIThM5HkXB408
   zjQbezfT59y46YVKIJ5ERlaGYZqcUpgRZhC5vuMtd0un1c3uGkdtQ6lQ1
   t0Elx6giutUD8U0+6XHNGgyOkxGMg80wamCZOXHRlwdrs956OqRQ/8Xh1
   X2sxiFEtOAbxzkNpOUcZZ8Iz7mdSq3mV5+E3m6EJkQfMFFXMnzWN3NsSN
   3mZdubQ77KN/uBu8Z+MoeSWxRhI5lyETot4dH5HP1X5R8B8sVJ+NvX36w
   OIganybN3hja43fkXdMKs65E2Z06LjiRWjjxO5apIIUAa1cQo6RaVK8Oy
   A==;
X-CSE-ConnectionGUID: 9GH6eezuTHylCLDlx42zYg==
X-CSE-MsgGUID: y3IOsl7OSmyOiza2ndGTiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5124293"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5124293"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:35:48 -0800
X-CSE-ConnectionGUID: GymAjCqyTLeXqwCqHZhBzA==
X-CSE-MsgGUID: q5OZ4AHkTC6uNz7/OqVbVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13669503"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:35:48 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:35:47 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 18:35:47 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.37) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:35:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q9aPhnrj3YzLL/f+dLjSDcGvXKe1ISnXVbzEVRtpQSHvp/PG+TcLL7/oxaWbHi7zs927P75r6Uexwgv7OXD4dk3PSBSkEsHlZEco129pjSRUD2ySleB4ZwRXp1H17LmdnozmfKmkGvxDqAQZPkQysEDgCscaaH29C6TPYRDn1/QJXEph/2xTapSCb8uyug2BvYfHOkg4rrvZ93psweg9mzgUPiNT0dwwWbpGAejDW+NR0DPi0MFrwaAeypOgenpskvQHhbYkwYnSNcr9j87RX4D0tokHeHIG93G4nAuz2eenXYMnLhsPn4ty9NYarokqkwMG2M+l/MLpXZMD0RnAaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sj+h50cR7t8/vm3yrIi4m8gFpOf7cxskVUQ01HRiBJ0=;
 b=dbbVHB5sHg18qaS8L08FmD6ndCQ5D1NJNwcc/f//x6YVdRDAlTVQ7tbzl0wf7W++JGj+aO9tf/AWiPVam/p2XXXaTDpPDhPtLarh0tbMKvStJ/6QWhBbbHzjGHUY/OruQvYgPDjSPVGEOLkkL0ZKF487PSDalynqyRfxDF4M96gAhs1ZOOFU29KST4481Wb+O4VlhJpkckri3LuQxt8xE9LedVFq+sTwcSbwAj1J2AM44rRU2rheXFkLxcuFDW9oJtxxWf4sDYlrUifWlsPm2P0rVC9EcZ++P0pY6sRj60yjoa+1zc5M0W9I4rn9qasBSMVuWJy30lA7Swrr5KIUag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by MW4PR11MB6912.namprd11.prod.outlook.com (2603:10b6:303:22a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 02:35:44 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:35:44 +0000
Date: Wed, 2 Dec 2026 18:35:40 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Li Ming <ming.li@zohomail.com>
CC: <dave@stgolabs.net>, <jic23@kernel.org>, <dave.jiang@intel.com>,
	<linux-cxl@vger.kernel.org>, <nvdimm@lists.linux.dev>
Subject: Re: [ndctl PATCH v2 1/1] test/cxl-translate.sh: wait for completion
 messages in the journal
Message-ID: <axDVfAXdqYCzXLb4@aschofie-mobl2.lan>
References: <20261124074629.425051-1-ming.li@zohomail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124074629.425051-1-ming.li@zohomail.com>
X-ClientProxiedBy: MW4PR04CA0153.namprd04.prod.outlook.com
 (2603:10b6:303:85::8) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|MW4PR11MB6912:EE_
X-MS-Office365-Filtering-Correlation-Id: 72248add-3f1c-420e-f1b1-08df50e62160
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|10067099003|56012099006|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|261028144727099003|11063799006|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: bpYn5zqJqv/9I6w5Q8Rji3pz2Ts9UGNQoFJIWNsWbaWe3cGfNattHTMhabeNRkdnp1lwFJJP+qcH+LKgMeepmA1Eijc5L/Z9HuQ+kWAYFLRveSlh/LAVaVwqSGhsCDsD5CThM54Ssd/7/JDjtFpY6c/WAHqLHJa0qdsFZCeSk7zw8vu+SI0ScZck0GcyEVo55jtgFViyDR6YEZIPVMcUoO54tadi9tQcbRQEJQx0Po78LRe2k5I13t7D+F1fKR8n8hy1zn5rbuW4IhNnvVndY5vrwiqxxx4Ak5tq8iuUi9VklsgaOj6ZbJ3WhTZlQPFEEU59I8ufuHIuHG65uiOgOHEx0IUurZhOa/ay/uNtlLUnxKgEdQNe7hcAWV0x0oQHqJZeD+M2E/alre0zBGolHZ7AJ4kBW4FIBkMC70+/8AfyaqA/PFtMADhlP50/hwm2IiZ2krjYmvBL9YuZqWjEY6dTZHCYEgHCwEBjWbaCAvQtFVNgbEbfQ9EGPX8saW9aJ1mOdBCO6KxfNOEYu+EzqCSF8zhBipGOnGK+veUfhupp6qdwBfypc6k2IIA9tpZL+gWhDlzjYLsajV7Jg6Hnlx5qNUE+QtswGGinG7u2fVIDJ8FqXQqKccvYYoJ1Bks/fAsdIeoUDpLSq8WLsssSjWh/pQuix97zDpc7EpY/roQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(56012099006)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(261028144727099003)(11063799006)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jyZwDv+blVR5KGs3kSQGYit6nOPQj9gcKLsN3cI9/bwTOYc86ybBlO8DrteK?=
 =?us-ascii?Q?X02YsKpMrDxfeV3HAIXFUffwYb55uI6OTxoG6mS1HTAGPCMcrbJg21FGUyCO?=
 =?us-ascii?Q?gJkqQ3kFKBFsUJa/sWExVwtSWKL1Y83nq85F1k674jDX3FVrv55TTYoaUjDv?=
 =?us-ascii?Q?YLRqn8acDHfIeCWYiHm1piQ6KhgHuGO7rcZZ5ZXIv1UiWi10l5KrErGexhJd?=
 =?us-ascii?Q?dLv5oq7liUaCS4pzxXQ9UuTFXcRVut+IXzTEnhFkTN0L8k8i8h+mTEMKPY/n?=
 =?us-ascii?Q?BhXgGfZhPexy2xGMu/QLHucKzG83atzt6PpGC+Ot5MrYXZc23ydKKD+dyViX?=
 =?us-ascii?Q?ER5BF4Hr0WI5u2mv9JpmUv8sFHUfleupwXWhkTlH7+AWUznYbKgijyyD/D8c?=
 =?us-ascii?Q?CcWG8KskUHBWtrzQoCt/mPg/dvzT7bBc67WAoE89Ueuntr/X8m135szb7Ttn?=
 =?us-ascii?Q?R2yGSDdMho6gj6KwAXKc5KcC+UQrrV0k8QA9wSKDKm0H50pQMByK9vWu/prW?=
 =?us-ascii?Q?0jbMB4kriEUrpU7/JiqfO5MaKkw3AW4/s04yi4zLKd2jWLmVDlyAEcmfqwab?=
 =?us-ascii?Q?VEvh1v1n65v0lWnPMW4PiZuFfFIx+mgTcedm6wxpWN9qL87dme1NGwJvaxoG?=
 =?us-ascii?Q?8C2RHQ7Rkn4Cp12/bb6WQ82/FEFNbk2aD+sJJsoAptZbDvTG9wPb3JORNDvJ?=
 =?us-ascii?Q?eThdqqaLkBvoqi0RU4ejvVt1iO4s4WJUckdNhMIGcZx9pIr/uhFTS3iCWpjm?=
 =?us-ascii?Q?lRKSXtOHxW1LRT3hS3kWEsQ8Tj/DZs/tfzpit0ZObLYOZz06IX8Nx2gu0GTa?=
 =?us-ascii?Q?OY+bGALpoBW48Bzt0JjvIw0Jq2ddqM2i7jMjIBCKnIHo3JWM1DVQKHehuHn6?=
 =?us-ascii?Q?wrH/7lfFlqDcxkyIz1IADXLdncOYbSF19bX/xDEiuf6pePU3g+rXzy8YBAeo?=
 =?us-ascii?Q?aK+FElsZ3AtR/fOWcjIiXK8LdbQsJY3CKxXBy2Yoo3ORT4ZkvSTPq6WW9iJA?=
 =?us-ascii?Q?vJ6KvVbwoD+2qwymTpTsI3gmGfmbN0hdtYoRSAtdE7Br5jkLon7yE65La9RE?=
 =?us-ascii?Q?NNO6fO31B65rcw2hHoLJNdQEKEGg2vycLsLgYRJpJRUDW8p7UsEfWiPZGYQX?=
 =?us-ascii?Q?KTeEF2Bgtfng9hkaTckTb+PSJ+3AVzJS/yb39lvh9TjIYVlplqirVJGobGo+?=
 =?us-ascii?Q?QJEKpaXnSEAYsYD2F4K8KqvMXdj0aHuYIoK0KLI7clf6r4p0U4wUOaRW1Hbg?=
 =?us-ascii?Q?tvW3Aq5ZfSpK9v92vUg0nAh1UGXRZbVgIhLBTTnliE+BKo2fI4dyQIcmdBIF?=
 =?us-ascii?Q?woPoPfGAZmDhtgvBfY2Nu5B1QgFgNhrF4zRT6huQ75U9NZIu7c89X4MgR/Yf?=
 =?us-ascii?Q?3ugDOm9jWdKV3Lwn18U0ZqIRg9KRNZZfRhLaZkMLy6l5YVH9q8z58uz7rpxJ?=
 =?us-ascii?Q?MGsl46Jum+gAuWJzWS2QKnf0JS/eilA2CPDh7aglOOqSfjkiwHzp963eV4Y9?=
 =?us-ascii?Q?hCOznpZnSHCnIZt0q4haXc4DPAhWirjYdBTi146RvUJsT8WGOPr0+c1i4qIm?=
 =?us-ascii?Q?7RvFvzVpQt9hJjEOK7qv7sPmH6lXYh13paqJwgvf5CfpnAQfmPoZeDHsy/eR?=
 =?us-ascii?Q?q4/+qvdD7kDJgTCia/b5Rm6DjWMAfIhgHqHgD3Ci8Fx3zHKK2npfEhFD726T?=
 =?us-ascii?Q?a5lFf7J8Jd2QgqGvTeNJRka3/liwwhyoIAg5zuQWT5VThvuHboKxESdmCwhz?=
 =?us-ascii?Q?xDeN2WO8ljOArkflXNRKffIkMhsXlW8=3D?=
X-Exchange-RoutingPolicyChecked: HMXIsSdjXp7rKB96wEbtwoXRe1G/qvFdlk/u3VVmAmfokrJyGilcaDHP5S4570B+U5v14k7ki0D08Csk9BJSpzGz/OpdPBITPteafnOI77bMzKjsbAnhX7WCS2MlDTs6sDSu277GEfQxzvZFeXDpHzo6aRjkmOFiWxZPwGkc61KgYOu/Mg5J6PsptK1IxolihpmSj5oYMSg5Lg6T1rq56XHpel1EtEcPsyosKzmfm2eI9YXfPkV8HKRXHgzW0g3iagg5taRQPvkyWS7ZmkIFFGx5ub+lpsLaQarqlPKaN+6e6K+p0Z/PmUCovaL88xdEGt7zbFZ9vFTep76eEkEgsg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 72248add-3f1c-420e-f1b1-08df50e62160
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:35:44.4972
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YY3D68Qp6tjvc0OoAxrH5OHia8LabI1GZBZAbX+7IQ1qbUMIwdQfCyZfOwsACyTLKSSTxHE23AcpPD5rH/1Td7pXTcj9SkqnWtrczHVqbFs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6912
X-OriginatorOrg: intel.com

On Tue, Nov 24, 2026 at 03:46:29PM +0800, Li Ming wrote:
> The cxl-translate test occasionally fails when verifying kernel log
> messages immediately after loading cxl_translate.
> 
> Although the expected messages have been emitted by the kernel, they may
> not yet be visible through "journalctl --reverse --dmesg" due to the
> delay between kernel log generation and journald processing. As a
> result, log verification can run before the required messages become
> available and report a false failure.
> 
> Add a helper to wait for the expected completion messages before
> checking test results. This avoids timing-related failures and makes the
> test more reliable.
> 
> Additionally, the table test emits multiple PASS/FAIL messages during
> testing. Although the test has completed when modprobe returns,
> journalctl may query the journal before journald has recorded all
> PASS/FAIL messages. The final message emitted by the table test is "CXL
> translate test completed". Use it as the completion marker for the wait
> helper so that all PASS/FAIL messages are visible in the journal before
> the results are checked.

Thanks Ming!
Reviewed, tested, and applied towards ndctl v86:
https://github.com/pmem/ndctl/commit/c9e5bd9

