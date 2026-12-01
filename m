Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796091648;
	b=SDaFi0sqVLQGK4xLYxuWNtcJlptoL2ni/aiIa2fMZhH6mA2p5mK+Rr1BD+duPPWb2UFx
	 R8ubQYmuy0FeBLASbjfDXrCNuU/lY8L6ES2Ot3j1pYAz7mSVs70uJINgI828uGKY8LiZG
	 AOfWqRS1xoFlpbNQf7vSQv0wpZaG14jn50eJLmII+/ohZl1JdXldK7OHZtvSXXEnhw85K
	 q6SkL5tTg5kXanEw8TyjmhEy14lELDRJJY4VzYgL3SbogxvE4xu8habm96Sjr5TjEWx39
	 2UAjlGkjyD++Nhpl9jdzffg9moey7PiYgsW3rkxx5l8V68Vt9zN+vs4oe1LudSBf3Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091648;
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
	bh=TZJOk/xcNXMV+GjPs/RoEL4GJtBhGv/NQAioqoypxp4=;
	b=L0bbM8xrppgad6s9TKpy1pzJydY5Hz6rd4vhyQubgWjKvSep+kqSNJtozyoIsUUg4sOP
	 xEv03+tZylRnAr+9f0jN99YCL4R3Nt80HOCrcTpAf7hQvsNL4xSKNwsg980844Sj+PECT
	 JkGqUddH9HrRgSOAIt8w57L11bWm4rSza8Qp+9Fc3DDrhg3Pokf69EU++E/z1nLA5bOBL
	 Do8uwq/jLiI64aYc06kX0MvziK9pDVtDaBiyCqoc8k3hRh/TnL9dZ0nByP5V97iaviEOF
	 7AlMUEAcyTAB8QUMJlzdXBxzLtmP7RzkH3TFvmmyLfC74Cr+OP8GDhSCSqDJ2vEvmvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="l+ra5/9T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63413606A31A
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 02:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63413606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+ra5/9T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796091647; x=1827627647;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=TZJOk/xcNXMV+GjPs/RoEL4GJtBhGv/NQAioqoypxp4=;
  b=l+ra5/9TV/RWVHsCoOt0m/g1o6BZb4YzLhg/75HRf8ziCi+JT47P15G7
   XqHXYLh9Da75vTQE5r9YXs6v4GTN6OOYH/sugQqloVqVvb+RWGxvF/yJe
   4bofH6y7aiasMiBb95AYg2RJv1QMFcMody4IbZcY4JMHF01avUOc+GZRE
   CIsA8ALciFKN8wfKx71sIBcvZQ8AreWESL/jLSqDbt0dAVnexyBww6RUK
   qd9R5n+jXxywf4yHXl0CuncojLDIW9rWJckRz1sTe+NQE1/JX5rFPOHGS
   9ZdadoNDcIJtrHmaaeTxO+O8X89PAx7Ku7TTIhlcSIJwa4RptyVnmzFAn
   A==;
X-CSE-ConnectionGUID: QUhaXoj5Qhe19X7qS3aw9w==
X-CSE-MsgGUID: Pl9kwDmaTsqsE5LHcW4kIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4852857"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4852857"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 18:20:47 -0800
X-CSE-ConnectionGUID: KRtKahU1RHScrRhFV+/czA==
X-CSE-MsgGUID: 9ji/c9NESNWRQ1RAIzNnGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13592464"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 18:20:46 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 18:20:45 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 18:20:45 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.66) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 18:20:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OlXbb/no7vxB8hlCtPWstoA3UI8oQxzGznLJKmmld0YaQZADXC0sZ7i1aC+RuSjxqQBe1T7y8GTrU59AP77y1JDzfQKKYZKMuWk4rKhOSkDwh3nULYUrsmba8/TZV4KSNwI5WWYGUqMjm1Kgx3HPspBKV7Vc979RkMgLvC7TFMfM8VrpravYaCegYhp07LCk+wxTzVE8JR8kcvNRdyhwFYMVqxaW8Rh454+8BueK0/IN6iYXEh08p0KN4bzWBhwzNXomYTLjeQOteHu3tYvahVE2V2lB1xAWR8KzpHy5v5jMV44j6LCZwoKeCIJ2JOZ+arQtVqEe+U3s+VRGJGqfsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TZJOk/xcNXMV+GjPs/RoEL4GJtBhGv/NQAioqoypxp4=;
 b=XghbSadvR50Z91cpjQJ5wMbtLHzoFxHHNh2cPmMEWi3WXDc7tBjrf+GkyYSQHLPk1f5nPLnXkCSpXLchUx3gSvTued97hz1qUMgibYH3bJlxObk/R+ln5zrlH30GhilDBNLuCfLuKmvlGbzWUAjKBzKwau4GWmwq4oMGFNMUTINB7x2YWbZfbuwZK49k9RkghoR89//vVKbsSpNc9pg5+Xyo/YJBrk2YinGMN+DN4BMG6R9qSSX3wWvuO5CqTXk3U6B0ipHwnV7xE66xX8HE0zTotGiT9u66Jj1utJfHpy8hm5Lq8uUm5PI5ovZP/6aBEovreDfliEJ3OZeMoZ03qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by DS0PR11MB8084.namprd11.prod.outlook.com (2603:10b6:8:158::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:20:42 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:20:42 +0000
Date: Mon, 30 Nov 2026 18:20:30 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Anisa Su <anisa.su887@gmail.com>
CC: <linux-cxl@vger.kernel.org>, <nvdimm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Dave Jiang <dave.jiang@intel.com>, "Jonathan
 Cameron" <jic23@kernel.org>, Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny
	<iweiny@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, Fan Ni
	<nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>, Benjamin Cheatham
	<benjamin.cheatham@amd.com>, Gregory Price <gourry@gourry.net>, Richard Cheng
	<icheng@nvidia.com>, Anisa Su <anisa.su@samsung.com>
Subject: Re: [PATCH v1 00/14] DCD CXL Series: Dynamic Capacity extent handling
Message-ID: <aw4u7uT-0QW8DHob@aschofie-mobl2.lan>
References: <20261104230445.66625-1-anisa.su@samsung.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104230445.66625-1-anisa.su@samsung.com>
X-ClientProxiedBy: MW4PR04CA0289.namprd04.prod.outlook.com
 (2603:10b6:303:89::24) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|DS0PR11MB8084:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a142e61-5555-4186-fae0-08df4f51b2d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|22082099003|18002099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: NWI8nmaKvakYEWY46P8wU9wNKkDoEgis/jCmEkwg/W1F0GEvUEeE/KNTt9cEEMEoVKSgCFq8iPOKzMAXNo6gV9Z+gtoLBh8ck3E02TwblZ7YMxCSANIAwqfNY8T7CP3/rSBZOS2/3O/9UkL4vhI1Yzi0OVr0LH0h9F4rI8RiiPE6Uo7Dsz6orWvBESO/GAoLelziE9nJKzHEqm7+Ll3HHXDrrmKpLC2B6fIom1d6gLBpHyZ5Rz8o+gXEWWOvCY4YX9EBWrISEwwGCUgxJ8OnXVHxBB7B6XYCQSoKQCF6dysqps4jLRxYkYChHxaYY2IfQxsW7Iwba3ovQEfEshk1WHv1Cz4JHEP5UmtvjInxYrH9PDMoG/lleE+f3mxoyLglbT97Kw+9FgUI/VcBcqDmkoLkoOeU0jRP1EBKgJKRA/1QSALDQsMRKviN5KLu3s27NRQ71oDULP0pHjnKPWMNKGdbQYYV6ul7DfYBnmcmP8aWkUfFzuIbzqSY9fK6t9p7VUA7mjUs4MfXNltr+3uJ5I9CAL7mRw8kcP8oHiUvwHIMl7lS6uMauZteEWivVM1YZZy/0XIpYFfvtcolabmsKrDnaYeOnMcuMli0ZUhKqTVG61uMG8+cgVsTRhQDGBWTMrXUW1cTLtK1wfyHniqGH6SjYbFSlOOR4FoEFJXvsJM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(22082099003)(18002099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UVW3KEqYvBjbNNDZ6XBYEqbIL1bbfnEL+Jnbjr9doxOgt8tFw5cbP7TjOoEs?=
 =?us-ascii?Q?HtuyHGMaoql3LXt+bGMo9DSFnsUddvoRf2W5ftROhOBRxRmxnoS2yNbVp8eZ?=
 =?us-ascii?Q?6LS4YzJlphE3MpsU/MHUq93v7cc5AQhGZeGRueOA2nHZ1a4HjKy9iUDyKjhs?=
 =?us-ascii?Q?5tuI90QeoebPs6Awwg4i06812bIGGVgt/t/bd73uWHWUs6pQ3mCVfvxUzK2q?=
 =?us-ascii?Q?ASTgt37F0+0J3hSRb9kxsnbzTSY794JbclNJDnsn8PZROfvKiTUWkCrve7xy?=
 =?us-ascii?Q?7haLIfRLJU64Ch7ZO6QcGwzirPNB3Sd2KqdAdgusWK+gTu1SMXr4MvMuOQon?=
 =?us-ascii?Q?BM6OuLOcpRRlCovNCpVaPH9OgZl8ZOCZpacfvdCoKfF8xDHAEIY750i9YLIA?=
 =?us-ascii?Q?KG8wyVGTM1fYRS2lvXFgQHHZnqNE6/2PPqLl4kLCq51YpWaQVKYnX/y1rn5y?=
 =?us-ascii?Q?jNWAIWoUsDsYi25oJTZ9qEy8mLt3zgja7P6zpPZkIubxu4+LvwFDTsx9b5mX?=
 =?us-ascii?Q?pDS46sH0ikJQPFCjH8AN5/LzL7MJQNvAHGzYYFjemBlNunLvJWB6ZYa2nV7z?=
 =?us-ascii?Q?0ZtxcHHjDDO7tC7/QVbPRCw+77lV+6+KhI6k2xJhZZ/35Q+H+i1+gskgQT+N?=
 =?us-ascii?Q?G0uwsFYlUAitUDSpC0uo0TVxDUOoP/cUb4MG/eKy4pu/N8sjA8fIPIS/E/7T?=
 =?us-ascii?Q?DP3Y3PA7IwP9xKNrjDU+ra1337j7VeK7hAd0wtE9K2JQxpOUH/HFVzXndFYB?=
 =?us-ascii?Q?bsSA2tYmMxjW/Az4lofOLkaaUPIDX5c0HUlAHidKhg4hcl0tivUubfJ6mtK8?=
 =?us-ascii?Q?1BarfKoYGXby9pEjykk/G2Q2jW2GU3vrhXOCMP2pXFwAClwJ7JUvcupM4NFm?=
 =?us-ascii?Q?Z0XnygYFkRvLDQjDBVZhr1c+iHIcXbOdnA2at9JxTobm9Tb+FzYzL0f01vWY?=
 =?us-ascii?Q?lLVkZVTK+/O5M8q0+tyIMYCggmVxbM7t3PTHmsj3VGoTUS+1C+26DzTmNrNi?=
 =?us-ascii?Q?qGd1ZU6cTtpcZ7KsoxZmnS4vyrDaDEcNkpT7gGOajgTqP1Gd/V14VLn+fjoN?=
 =?us-ascii?Q?JAACUoMljsAoJHmzPf2vUk/bjitATUf5sbXeJBl2CYvRcDXP3z8qVQuKl+vL?=
 =?us-ascii?Q?gpHwsqaYHWwwbk/G85QVi8i5jJPHse3iepVDgck+OEZJuY28C2bbfUpSEw+m?=
 =?us-ascii?Q?RxbN+cCUUcyBwgPW6m3CWX45Fff3sP4Kevlb2ZewuZCQYeByxqunXWfFpj8e?=
 =?us-ascii?Q?PpK97MQ93HzsbAXzEWqd9BeqIk/FSWpyb7j1sLFzvy+WiwurN+93Qr6Ff8Wu?=
 =?us-ascii?Q?jFX9uWuSkeeRckV4jCI2v6kgVgB7eXUhEMwvKwJi5zqSP6rLmyG3xxKxLt+f?=
 =?us-ascii?Q?/IFVqVXSrhBtnEo/wfuV6OJ9OeP+FRqmFvfukc0D6wdLRXuwjgs2UadgqFw9?=
 =?us-ascii?Q?x6drN17m77y8qo06V/n+TQRsHkhhXlp0TY2aybZVBb+4zmZaNX9cqT1IdYvW?=
 =?us-ascii?Q?7yqe1mNfBuv7z0j3BO5qcaihVatW+h2bzRmPVZlMUSNGj8nBhqRWUZkJazje?=
 =?us-ascii?Q?Pbq4Gj5Qx0JemZQdaIsZBksDKjKWzJbXz6ksH6RdAFNmFamRZ22vV+JLP/Xj?=
 =?us-ascii?Q?twHjUI0qK1Sqh+e4LZnKIcOb0Nxx1dgFPMgLb7BSgFWXvr9Yl5uBjTc7RRnc?=
 =?us-ascii?Q?R3Dp41epeJZ+EdjWZhv489LnaJL1lcd2GFypUoL9RAgxGJxYuXW9nvonYRpl?=
 =?us-ascii?Q?Lm+Elm7CNCvbmq1oix6Mk3IMOvYm8Yc=3D?=
X-Exchange-RoutingPolicyChecked: EcRIb7zqsU5x0Bl2x9r/lmPj7ImQPSe0hJW7zO9H5uTvxu7RUyTaZN8hrOHagOGKXhooP7FdYJvP13yQsDkskI84BJqCr1EWM6sdnw9m4eLwUq++vVgWI3nq8ijfd1dVAXvWaUxSYNuw4wnhDr4pHwo7xVsHwdA2rrguK/3j+GVYRXarkrAZz0hm7eThr5dW1GmVeh/m6jtv6C7hU5uvinKVon3KU3r48qFpjcvMAJrsv6SzEEBGtl1/XQ7fjP7aX4mFvOqqJSTEZSvl7lG1OLNuwG9UItPGJSmkwb4CYhw2fxtT5QYObq2JnOt7nXQ71l/GgELGZ/qTm4RMAHvfXA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a142e61-5555-4186-fae0-08df4f51b2d4
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:20:42.3961
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vxdDeLAhWJZW47q3m4Vk0MAuWRR3j0aMYEo4ut0VjYsMAUMjZOzGslVIxA6pdgKSidlC5SB+407BM3ZZ27oIeoREqabJyGvBi3lHzUQrJK8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8084
X-OriginatorOrg: intel.com

On Thu, Nov 05, 2026 at 08:02:24AM +0900, Anisa Su wrote:

snip to chat about testing only:

> Testing
> =======
> Build: every patch of the series builds drivers/cxl and drivers/dax
> with CONFIG_CXL_REGION=y and =n.
> 
> NDCTL cxl_test:
> - no regressions
> - cxl-dcd.sh also passing although ndctl set is not posted with this series and
> the tools/testing changes for mock DC regions is in the follow-up series

Hi Anisa,

The hardware testing here is great to see. A real DCD driven by a fabric
manager over MCTP, covering a multi-extent chain, a repeated tag, an
untagged extent on a shareable partition, unbind, an Add with no dax
driver bound, and recovery after a reboot. 

In addition to that I'd like to get something the CI can run. I get that
nothing runs today without cxl-test changes, and some of the unit test
depends on DAX, which is the next third of these patch sets.

Here are a couple of options that work w DCD still disabled for real devices:

cxl_test mocking:
We could move the DC parts of the cxl_test mock into this series, with DCD
enabled for mock memdevs only, so the add, release and recovery paths run
against the mock and a test can check the tag_groupX.Y, untagged and
extentX.Y devices and the responses the mock receives. This can exercise
questions raised in this review: a tag spanning two regions, an Add response
that fails, like an Add before the dax driver binds, a release during region
teardown, and recovered extents that cross a decoder. (plus a few more)

kunit tests:
The kunit patches queued for 7.5 already adds a stub mailbox, which makes
a quick* add for: Add and Release responses split across payloads with the
More flag, extent list paging and generation retry, and the group
checks, and a zero-length extent.

* quick may be unfair, but it's based on my recent experience using
ai assistance for the cxl kunit series. Also I'd be willing to help out
with any of these piece, cxl-test, cxl-dcd.sh, or kunit cases.


-- Alison

