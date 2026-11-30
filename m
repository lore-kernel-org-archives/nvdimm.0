Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796077795;
	b=fX+Z3qlA2qC/QC4oPWQ5k/NdoQL8kpeC6JPOakqihpfTZDZKmV2N6C7rkyHBqQUMKRDA
	 8bJJeOdm1cAi58Z/vgx9oEUbqIZOKssWjqZVV5d9ZxwzxT6IALvXVwe/SHZJ/ZZkegM6N
	 fMtVN9sjq2l1B/10A2APHMp7QMOq/rMbq6ZfXRcJe0xGGDcqHbugsDsvs/WDPqdUbugxh
	 C/btxdmV/EKyVbpgkBxh5vXNYmjyyB+XIZQPvHdwma+5ozHhopBWdRWXu+SY8ydnbs3on
	 L7WkHq9JPknuH0j3GWIdo1zx3fQdQaZEkDNdYjAii09X5JYaCD4hsdL6wUa5LZINbtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077795;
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
	bh=g14k9urF06Nmkun5sbNKEhquinB+5/pNrAhi8AmoIFM=;
	b=L0gJee8ZMvtk+5WLh49QWrysJ8WxYgfqvGrW4K9VV6+4t5+AfxO/yOAm30AcKS4dxCDC
	 fEZdmPpNBLOAT6qzFY4l35b+gfNVtxtIsgt7+KuFJ/BhEgrOoxE2S3N04MWjc92fXryjk
	 rrhn6ZwLJGsl+5aPQ663ATdUTDdhI20L72xnpzlhvbEHpE4+d+XdzifBUsa88izmDrlB5
	 zIREKpXOgCEWLISAWiSc7zOpcnUTXoR3p6aInegV/rOkZu1zniSh/FyM9En4zXGf2MyZN
	 E4G3YqR+K2zaaXYHvVwXkv2RUQsVeLg3EYIze2VWETxwJAsfVdpFEGUYNXmQ29k8VDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nOVRB0iO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28019606A682
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 22:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28019606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nOVRB0iO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796077796; x=1827613796;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=g14k9urF06Nmkun5sbNKEhquinB+5/pNrAhi8AmoIFM=;
  b=nOVRB0iOlQi+g1ELXolvoMkUwzRhCPSO7hBuwqvtfG8p9ryVV1Ri9cr4
   z175rxpMct6jGkMNw2/wctSpQcCU/+O4DtnYS3U8dvWUPOxtD1kuP0hWw
   tcf6p77nlhSCLL4Nn7VEKLehTi1jPLKYj2GqLqOJi3iSdgfPHXWoq0HdO
   ylzledK8RUFje/KSK4f1TIcQZQH76cvwcX7Lu7OmPiU+6Uy/GDnlPj/3S
   t0y24lqg88VhiZsI8yhASzFYNWZ9fwwY0md87uABy3jhS52zV9czRGa+N
   Rr1sqEw5P3rW/V5ow2FXibrhywv5o6e9TFVnmGKK6MjZ4Joa4Ld1bP55R
   w==;
X-CSE-ConnectionGUID: woW0+GWoTIe/eqmOg6cfDw==
X-CSE-MsgGUID: p1oqriquSc2raNzrI9u/Rw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4932179"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4932179"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:29:53 -0800
X-CSE-ConnectionGUID: SmvDqzT1QIydWAMv5RBUXg==
X-CSE-MsgGUID: h7Eh3KjqRKGTkFM4/6BGDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13351952"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:29:53 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:29:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:29:52 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.19) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:29:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nbYbSF/46ij/MgtZQCY5WpmoD1Z7GE3HVVIrNxbSCiLXA5IBkJE8pvzxzXcGO0jHN2eG/rvfGYeUIgSO6Pu1HdnOB11EaseFiamRVi2IicB6zRzaAgrbXo+b9Io+YcA7043voKFuj8yQKE14HGgcsMNfcL9UHT7yzDwX4FSHLY3rv0+xc8TLU67CUfjmdPP+2CCzzoeygTgf+Tr+5hHLn6JNhbObsUl2Fpnj94PhxAu/GBjEb6OTiPc/uhxQ1JkK3pzkALKdLTq9rhwf8oMJTBRxhMwJnIYW6jpoVYomWArovdYyrywNRI2eWgc83ogNwqkdxs80y1s7Qy3aoEeYWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g14k9urF06Nmkun5sbNKEhquinB+5/pNrAhi8AmoIFM=;
 b=J40iiL0xbWpx2dNkNPLgcTcvSOsutuEetzFuBhGKRnSfKDkWeZbLA88DY1soQHo/SMrhw98bCClfXr/e25N1Rf0ldV/gUokkbw5g3ZxUu8NpfpaEL2Py5QICvUCQQOMiMqpbDtaoJRqeHrUaYqPT5sC35xTAbddHndmtqog28j3gVadDDNrb+YL928z6kZm6cioeqLWcn7WCZ9k3hc7QK0EnwJHU8h0/Q0//WtJOi3elo+STGKIJ2SlmIiKOi5E3ZGFYTNrZYlzeMc6Tn/NfoAH6OdeDZPAInY3BtisasUo9Q1l9+veXuzmFFhIBfB7HMh7asBH+8E0Oo5p2zGmG3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by PH7PR11MB7550.namprd11.prod.outlook.com (2603:10b6:510:27d::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:29:49 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:29:48 +0000
Date: Mon, 30 Nov 2026 14:29:38 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Anisa Su <anisa.su887@gmail.com>
CC: <linux-cxl@vger.kernel.org>, <nvdimm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Dave Jiang <dave.jiang@intel.com>, "Jonathan
 Cameron" <jic23@kernel.org>, Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny
	<iweiny@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, Fan Ni
	<nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>, Benjamin Cheatham
	<benjamin.cheatham@amd.com>, Gregory Price <gourry@gourry.net>, Richard Cheng
	<icheng@nvidia.com>, Anisa Su <anisa.su@samsung.com>
Subject: Re: [PATCH v1 13/14] cxl/mem: Trace Dynamic capacity Event Record
Message-ID: <aw340jP4CUdEWisT@aschofie-mobl2.lan>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-14-anisa.su@samsung.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104230445.66625-14-anisa.su@samsung.com>
X-ClientProxiedBy: MW4PR03CA0168.namprd03.prod.outlook.com
 (2603:10b6:303:8d::23) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|PH7PR11MB7550:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b0305bb-e725-4ec7-d8f3-08df4f317127
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|4143699003|6133799003|18002099003|22082099003|3023799007|11063799006|56012099006|10067099003|261022113327099003|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261022115727099003|261026140227099003|261026135527099003|261026130827099003|261021121427099003|261021133027099003|261102123227099003|261021130227099003|261009223027099003|261021123027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info: QR34f/z186SQuH4KPXt8BjZt+vN4ZhAr8PJxL7yF8eJYKcOKh15pSFbwnXKtGMH2Bc5lr/h+TZABMwJ21BJriiywWoZQOcj58rHrrHJ8xQ6wwEZ18GcMpSSBaOq4SqFU1vZ9nvbDuPiflAiUjXWzDntmm/dy0BL0IpsOjhshC7PklmERgJhOgEb5yTWjZ7BgObRBJ6YNb8fsOnawvtBGFajZOLzmtEeLWfiey7aGieADKTv4IA6sd0zhSOtHhvoCno9WkCplTHE/NxGlHZ+T2NCpCbjzHB6QClPt5OxyzN0XgddW3f8KmVgvqlb/r5reA+AsCbLYymyo/Q3n03m/Zb2CWnZ70a5UPVyO2rXKzHNljBNE6D7jhrWyenTn46jZrbo09chCGO1eDRBHjYgS8HemChaRqFpyfw8waBL+sohF0B4K+wfRGKYz8ZkD7kaVc012UEKd3wpbka4KC0Xy7uLMpCxisXzCVPpyiwg9t/fNuD4wfe5z0YNaaOMmMDd2o2GHPemLp6nc5g2t90cqsd/WVFcUrLLgHaqcebY002W413JBkw/TbGyyHP7nqGZMFKlP8g8bWjaGnT6/JHg7Vp7OG2j3yQd1LROhIMffk4UYFWxPxhLJDOsIXq6bhZZubszldyY7OzQ0z9O9NaYYnKqmMaWm1phkNU2w9uz/RhU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(11063799006)(56012099006)(10067099003)(261022113327099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022115727099003)(261026140227099003)(261026135527099003)(261026130827099003)(261021121427099003)(261021133027099003)(261102123227099003)(261021130227099003)(261009223027099003)(261021123027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KzemhcbskU9lWbXnCvPmkDyKlJO4ErGUsN+SLvuZQ6vKNttNEc8qOIPF2Uk1?=
 =?us-ascii?Q?pKoIb7XDJD702AnRrmmENyPwZdxFC8XGiaBn6i/G1pec/VuYAZD0rYn2c1rO?=
 =?us-ascii?Q?lkVRYz47PYfoALrXRQTusxIXCJYxyUqi8UMEbc3KQXxMNNapXGZD4lkXjJFN?=
 =?us-ascii?Q?9pZ7aFWlM5sstQrO4nGX4TK92ijKxlwCUU3vHE/UL61Awvi97pJMjIhLvuLd?=
 =?us-ascii?Q?momLsuVCf7pUGvXCaDiDzXNZL/Tl7vEMoPKtbpkQ6Cn/fKsvdP9tXbmkkpsP?=
 =?us-ascii?Q?D+V83cDJgyDs9F4n4wUTsNhHuMXuycSunmGX5WiHer9hGDnw9EeAPCETaGBt?=
 =?us-ascii?Q?hNccOsEwYDOmlC2Qy0Nn6DO6GnZrKcY8CPrjvCA4NEUl5mEcVyLBla5sm4o3?=
 =?us-ascii?Q?FFVLr/8GhlXRyIxkh6t7Aru7vaMbsj+8JWBwAPGOX7nR6STZo29iARddaStc?=
 =?us-ascii?Q?546uHURA7oLpn84UQRkg1mClU2jGm98tMUhb131KI6HbpZzHCDaYChJM7IRD?=
 =?us-ascii?Q?tEfLxKZaXnjc6vnIvEjMI8VTNeCdVVJRlqChz3mIn357p5ZIzO7aPpWnS7j+?=
 =?us-ascii?Q?mQcQiPAGrRvy9WKV2xFbu1fryLctWZnWMMptCWeedHcQNzkZ8tr2oH8PV/1e?=
 =?us-ascii?Q?Urs6QWJrXTmCBEnZdFoXLmUWDfdAgvOQlAYH79jvGjHDnAspthX008uGPGaf?=
 =?us-ascii?Q?5AiXeJtQMJuGgPeIfMd0VIUdNv9EC9iwA4e2hPTDJ4VZsRY6R3fNSW7RP+jK?=
 =?us-ascii?Q?2UV6PzpVD2SmD/rhdtl9ylETXHEklI5UdQyeVU/bHuvxVMEF9jH2LInV51Do?=
 =?us-ascii?Q?XW19I/Bqh5lz0SMzOa/ldtrZaJCZjUiy276T9kZjcWjprFCkGAUPJK2QO808?=
 =?us-ascii?Q?UrpwTaAl504LiIT4XJLGo5CpPK4oeJ0ia99JYoKVz7INWx6wx6xOsFyffoOB?=
 =?us-ascii?Q?urXvIqxJx8EU639hY8Bo0jJA2pZ7pETgC+zRGW3JqBWZeAh+/C15JTaDwhjY?=
 =?us-ascii?Q?LAExwoK3ub9hD1qYCaFwAdfYG+3GOMi0UQ15nloLou8E0qkioZgDl9uy5V3S?=
 =?us-ascii?Q?oIBa0rWywcA49oJ633EnAJmKQPza9FX64KqNobzbp8hrwKHAv53m1QYAlchT?=
 =?us-ascii?Q?WaslfqvUroEvAbc9GedFd72IEBqekThYlrtsVXF+4q9/KLjdMytBoXeTLKSA?=
 =?us-ascii?Q?2gM97+Q+iE3EUA7g0tCOvvmF/MSbtp6oJNzvdupUjc1+pizzYWixsY9s5jwT?=
 =?us-ascii?Q?5eMu8yTqhajUbjzm2nc7xPmLFryctSj+xin59ON16oOAsgiS/+nvU1KVQeC8?=
 =?us-ascii?Q?n3BVAJq42H6xYbe5QL4xoT6Bv7rHSd1Yt/7+SlK6kHI8cyTroAxEDzg1NCZc?=
 =?us-ascii?Q?8IWKm82qMDi3NPEkfLcjcK5w+hKjB89pshP3VxpzWZvEY7WI7As0s2kdfsyy?=
 =?us-ascii?Q?VtGvmccsKYkgYx5PNV/F3tfvgnm5ZthkhS6VVsGdbmbfCfoTOpwJi98YRPGb?=
 =?us-ascii?Q?l7JTK0wzKtIa48XZLXk3YLNC3AU0qjLHcU3SYgBR3N4Hbi+EXgzPS1bmjl7j?=
 =?us-ascii?Q?Z6+olgUrQrVaodg8SNotzWjrPGkmhZKm9vkJWHobnSYaCN8gJw6ld/38gPvw?=
 =?us-ascii?Q?oaI9jRNa7wpmJay4fcvJwOPc2A7LgriWnHTWTd0DuXUGgjCu9o8E0ll4ZtGq?=
 =?us-ascii?Q?p1nKhPJqz7Cv017+0FTN3lUVw+gAnLbwV4gfpgPq/XpYArJwV7uQ9f0LyJ1z?=
 =?us-ascii?Q?qcHRTgEVUDrvnhXHMFuqpMdP2+epVvU=3D?=
X-Exchange-RoutingPolicyChecked: Yw+CTebfSBNHFbOImZ9RA4QTDqkVqBThavENfZag3HjMswKKOUoDxWfmotn8XIfQXNUmeokhCOcDW96z8hDo91cKS+co+d/1JmqCAre7UU65hyKuleaZo6saDlgcOZoN1fM1tXOMWtg+byVDQDNMfw/DZAxyCgDbEpk82uI1P9fTqsuLUNM3JvHt1XVO2EB6mfQozy8xlhvcPBq24/LfANfGvNMeJnWFM62gePQ1e5N86cZTr/AzyuXPpArZBL6g5Rr8eNlIGEkI325i0DzYh+wYyH2PF4sNwmdGLs/uxLDzisNLz8XFoIBq1dndYaqvNnU6+y3Ogk3Dnqh26uj07Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b0305bb-e725-4ec7-d8f3-08df4f317127
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:29:48.2788
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6Fm9C+LMUnYFVVyLfitTUiNSoWvAMxry4BrcdN58iKuP0xRKKn2nBHwKpI1Cc1NhS8fZo4R+ZTA0DwsyYO5rtimdhHg266MWhQVfyxBghvg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7550
X-OriginatorOrg: intel.com

On Thu, Nov 05, 2026 at 08:02:37AM +0900, Anisa Su wrote:
> From: Ira Weiny <iweiny@kernel.org>
> 
> CXL r4.0 section 8.2.10.2.1.6 defines the Dynamic Capacity Event Record.
> User space can use trace events for debugging of DC capacity changes.

'DC capacity' expands to 'Dynamic Capacity capacity', just write
dynamic capacity changes.

snip


> 
> Add DC trace points to the trace log.
> 
> Based on an original patch by Navneet Singh.
> 
> Signed-off-by: Ira Weiny <iweiny@kernel.org>
> Co-developed-by: Anisa Su <anisa.su@samsung.com>
> Signed-off-by: Anisa Su <anisa.su@samsung.com>
> Tested-by: Wonjae Lee <wj28.lee@samsung.com>
> Tested-by: Junhee Park <jh9934.park@samsung.com>
> Tested-by: Heesoo Kim <habil.kim@samsung.com>
> ---
>  drivers/cxl/core/mbox.c  |  4 +++
>  drivers/cxl/core/trace.h | 76 ++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 80 insertions(+)
> 
> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index a18b41ff5d23..c60c10d7bd31 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c
> @@ -1041,6 +1041,10 @@ static void __cxl_event_trace_record(struct cxl_memdev *cxlmd,
>  		ev_type = CXL_CPER_EVENT_MEM_MODULE;
>  	else if (uuid_equal(uuid, &CXL_EVENT_MEM_SPARING_UUID))
>  		ev_type = CXL_CPER_EVENT_MEM_SPARING;
> +	else if (uuid_equal(uuid, &CXL_EVENT_DC_EVENT_UUID)) {
> +		trace_cxl_dynamic_capacity(cxlmd, type, &record->event.dcd);
> +		return;
> +	}
>  
>  	cxl_event_trace_record(cxlmd, type, ev_type, uuid, &record->event);
>  }
> diff --git a/drivers/cxl/core/trace.h b/drivers/cxl/core/trace.h
> index 64c6ce0878e2..d7b237203bb5 100644
> --- a/drivers/cxl/core/trace.h
> +++ b/drivers/cxl/core/trace.h
> @@ -1108,6 +1108,82 @@ TRACE_EVENT(cxl_poison,
>  	)
>  );
>  
> +/*
> + * Dynamic Capacity Event Record - DER


"DER" in this comment is the DRAM Event Record's acronym; the other
records use their own initials (GMER, MMER, MSER).  DCER?


> + *
> + * CXL r4.0 section 8.2.10.2.1.6 Table 8-229
> + */
> +
> +TRACE_DEFINE_ENUM(DCD_ADD_CAPACITY);
> +TRACE_DEFINE_ENUM(DCD_RELEASE_CAPACITY);
> +TRACE_DEFINE_ENUM(DCD_FORCED_CAPACITY_RELEASE);
> +TRACE_DEFINE_ENUM(DCD_REGION_CONFIGURATION_UPDATED);
> +
> +#define show_dc_evt_type(type)	__print_symbolic(type,				\
> +	{ DCD_ADD_CAPACITY,			"Add capacity" },		\
> +	{ DCD_RELEASE_CAPACITY,			"Release capacity" },		\
> +	{ DCD_FORCED_CAPACITY_RELEASE,		"Forced capacity release" },	\
> +	{ DCD_REGION_CONFIGURATION_UPDATED,	"Region Configuration Updated" } \
> +)

Inconsistent strings, suggest
s/Region Configuration Updated/Region configuration updated


> +
> +TRACE_EVENT(cxl_dynamic_capacity,
> +
> +	TP_PROTO(const struct cxl_memdev *cxlmd, enum cxl_event_log_type log,
> +		 struct cxl_event_dcd *rec),
> +
> +	TP_ARGS(cxlmd, log, rec),
> +
> +	TP_STRUCT__entry(
> +		CXL_EVT_TP_entry
> +
> +		/* Dynamic capacity Event */
> +		__field(u8, event_type)
> +		__field(u16, hostid)

Is Host ID ever valid in any record the host receives. Table 8-229
defines it only for Add Capacity Response and Capacity Released, and
those are reported only to the FM. Drop field?

> +		__field(u8, updated_region_index)
> +		__field(u64, dpa_start)
> +		__field(u64, length)
> +		__array(u8, uuid, UUID_SIZE)
> +		__field(u16, sh_extent_seq)
> +	),


flags byte is missing above. That's where MORE bit is.
Other record tracepoints in this file record validity_flags.


> +
> +	TP_fast_assign(
> +		CXL_EVT_TP_fast_assign(cxlmd, log, rec->hdr);
> +		__entry->hdr_uuid = CXL_EVENT_DC_EVENT_UUID;
> +
> +		/* Dynamic_capacity Event */
> +		__entry->event_type = rec->event_type;
> +
> +		/* DCD event record data */
> +		__entry->hostid = le16_to_cpu(rec->host_id);
> +		/*
> +		 * The Updated Region Index is only defined for Region
> +		 * Configuration Updated events (Table 8-229); report U8_MAX
> +		 * (not a valid index) for other event types where the field
> +		 * is reserved.
> +		 */
> +		if (rec->event_type == DCD_REGION_CONFIGURATION_UPDATED)
> +			__entry->updated_region_index = rec->updated_region_index;
> +		else
> +			__entry->updated_region_index = U8_MAX;
> +		__entry->dpa_start = le64_to_cpu(rec->extent.start_dpa);
> +		__entry->length = le64_to_cpu(rec->extent.length);
> +		memcpy(__entry->uuid, &rec->extent.uuid, UUID_SIZE);
> +		__entry->sh_extent_seq = le16_to_cpu(rec->extent.shared_extn_seq);
> +	),
> +
> +	CXL_EVT_TP_printk("event_type='%s' host_id='%d' updated_region_index='%d' " \
> +		"starting_dpa=%llx length=%llx tag=%pU " \
> +		"shared_extent_sequence=%d",
> +		show_dc_evt_type(__entry->event_type),
> +		__entry->hostid,
> +		__entry->updated_region_index,
> +		__entry->dpa_start,
> +		__entry->length,
> +		__entry->uuid,
> +		__entry->sh_extent_seq
> +	)

Tidy up namings...
sh_extent_seq in the entry, shared_extent_sequence in the output and
shared_extn_seq in struct cxl_extent. Make the entry fields match the
record fields?


> +);
> +
>  #endif /* _CXL_EVENTS_H */
>  
>  #define TRACE_INCLUDE_FILE trace
> -- 
> 2.43.0
> 
