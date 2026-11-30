Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068726;
	b=e5sSCWfe5AtWrgTLvzekyCBQ3zxOrA7BB5L9mALtBQXZ1CMY3dMDOQD1FUAt0cx6AfRt
	 MaMsG2lSBcOnxkjDGH+WUQK52m6NJf+nr8EmndOrvFVAA6RwykddJd4ErkLH2Lpzcj+X7
	 x8S4WRYzbRBVp/2sZTsf5grtbgvMdC8QCJZXorHknOQlr6GsmufjUV23hrYfmD1vVBTMt
	 buCO7GpevbBbKQevLUCxDAkAsHFmE3CVA4MsLDClCMsiq3lLh2JeE3VwWashuoJ1uMIfI
	 CFvrOpMfYGF+IhAyrl+hU67BQKDmGMensD4MP/0t0w0Yexal90gpB7yy9g0OFYr8fNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068726;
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
	bh=BT2ds08kq9b1jPpIxh7InflTlWqlQx3qbQBFtzmpFkc=;
	b=kaHHgtsBPbxwvd+PzgYId9Ohvncd0U1XJP2NkMLSVkUEQ+U3otk3etSL97nqfVYz/UY1
	 bLLdv44mpWtVSqFJDg7kkPDx2eGmKJhxLybNXK8+8gTDMH5maS0rDpdCFrksH3LVuoHsh
	 3OjwIlT6nDcLnNR8rcgid9Kurkectpu/+he8GcYOmtV885vAiTG2Pg3z+9lS5QHt1zqHG
	 //4/1a3MQkhoF4n92a3Ht5NUrZt31+Aof9dBHuX+exTCeZji4aLlGU/URT+UDUR7Ir7Fd
	 P0XDKH7g8ai5d2e8ZuvjCzEln7ooqFx+24Iuq3StJxtpMLiUB6YnRBpMwqCAn5rVj6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tq7UU43p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C54606A325
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 19:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C54606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tq7UU43p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796068726; x=1827604726;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=BT2ds08kq9b1jPpIxh7InflTlWqlQx3qbQBFtzmpFkc=;
  b=Tq7UU43pUPPgX/Sqd1lSQ4Y8BjDY3mL47zptdUQkYii5/eAtE1Zk6zmp
   6Lp7LySI3+mL4L2yX/izXjWfFqjX/xjJOGEwiv6FHpgmV+3mk1h0jyign
   /l9ppaJSbZZczl6HOicLnIWcQD3nPbEQpiklxfJIVrwhGgeXnN3YzqmgR
   zKkuhCFiXfmOI/L7g0+U3z9yr6FeppCLK67LAHAVuOLkdEWRsGJ5jRsI/
   4mkYQ3enAYThQQFagyd73DyafWQjTL5nEKRMNzpr8fydFc8Vcmqiu+2FM
   FBeQndjNTI0qDSwOnr4wuMRn975jgQIhGsaBXt2d6k5vFgard9Nucc5rc
   g==;
X-CSE-ConnectionGUID: wXfTzCr+S3egoc2UFHRouA==
X-CSE-MsgGUID: fEq/XoIgQ/uDPGQaaBpPSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4823657"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4823657"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:58:45 -0800
X-CSE-ConnectionGUID: X4uzq+OGTbqX4PvVa+g1Ig==
X-CSE-MsgGUID: k1fsjjImQGmDhl7s+aVpLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12860627"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:58:45 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 11:58:44 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 11:58:44 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.25) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 11:58:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wEjaSyseOdVWns/yYGlDvXI2dvIqtfFOkzSKgFfes/VyYHKplybaCJytCshIGCeKk/ikJ3k+0HYgqSR6eMS1myUbkmXBQ1WTE8J8VuUYw4MH8bVHSQXS0KO1mBqKQCNy1usmaKEWTiEDx+aH0VEho5LlQsdI+HRLBm3aWwB/Gwz0SFRJJOiKxVvqlAy/J99Z/wMCqbwN5zEjiHYQaItyfRP2+sWLeqXgt194PiBcQYuzz2SacghPz2jNCih2bjnRE3JOby56H8u2sj2pYCb4ZTsfgvVNOeLESUNLW7Ei1LX6zuoE96QYR1fni87x1W/ReX+jVADSrsXivyIL17/gdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BT2ds08kq9b1jPpIxh7InflTlWqlQx3qbQBFtzmpFkc=;
 b=LCTAbg40BJQb+zHkv45uM5MhWxBR9gCLs/hxX2lGV8tNei2xFn/PSwwIwQMPZclziR+XlNxwNXHumKIU6Rq02WPS4ayIBnCyKdDkz9DSHM5AlSjTMruDWap6dt7uvwPKHGhNLLT+IlVv3kztspTGA1HJVjLYfE57sjyiGQANdaZtCsOyHf0eNp7y6vws+8dpgDgK9/35piUWMSZ0pdYYLfJ5rTXurEGt8H5KNg+Peak2lm1oXJlLqllfpMnBsRYtd57th0zG8pjzVv15JxxvlfBQFNpZDZc0FuTVO1UmpBopLwRHy5XMIMELR2jQSU5G7SULYDFJ+aAajcS4fDuZ5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by IA3PR11MB547882.namprd11.prod.outlook.com (2603:10b6:208:53e::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:58:42 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:58:41 +0000
Date: Mon, 30 Nov 2026 11:58:37 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Anisa Su <anisa.su887@gmail.com>
CC: <linux-cxl@vger.kernel.org>, <nvdimm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Dave Jiang <dave.jiang@intel.com>, "Jonathan
 Cameron" <jic23@kernel.org>, Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny
	<iweiny@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, Fan Ni
	<nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>, Benjamin Cheatham
	<benjamin.cheatham@amd.com>, Gregory Price <gourry@gourry.net>, Richard Cheng
	<icheng@nvidia.com>, Anisa Su <anisa.su@samsung.com>
Subject: Re: [PATCH v1 07/14] cxl/mem: Drop misaligned DCD extent groups
Message-ID: <aw3VbRx9lB6kHsNA@aschofie-mobl2.lan>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-8-anisa.su@samsung.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104230445.66625-8-anisa.su@samsung.com>
X-ClientProxiedBy: MW3PR05CA0004.namprd05.prod.outlook.com
 (2603:10b6:303:2b::9) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|IA3PR11MB547882:EE_
X-MS-Office365-Filtering-Correlation-Id: 6014773d-b19c-4714-9da9-08df4f1c54a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info: HSdHMFk3oOqmRKVH7cG1+cian9JeLLt9PQ4xygjARD/aOewhNyJziJ30141BXO0TzAP/SSQ37MV55R+zYW+xXGBYwHtTdIt/JCljxnv3r/VLkmy1LxwNPMULWqACuIE9JvneorCFwgZPLnlq/bdDqTueina1djoRtgbQD/sXTr0lIXQIAMIHTrTUUStDX80dG+HxvKht3wpHSLP8ElO4dpfw4RMb4iuHFVZ7W/Hw+fFhJUzihMhYEFb5R8IQFyAuFiLhugfh+CryWO/90nj9h1cyp5BS5IrBxxR03liX2PKfVy3SrFS0gu6J3xggSFE5n2qWNs/JeZ4IxPQ8yyx7iQi9feyfkjZjMgiojBLijuaenP02gUmtwt8u7ExItyjpd3cjTfnbOs7ltylC18JIFB9YvMlkJQE6LYGCDj9JqT+jLOu0Z0tX+qKDvE9tDzgrL17ndYh1bH3sTBYW4TZjrR7a+T1a9IunNLXXo1iT6gMWvF/Lrpbz2A0G219kq6f0eaEBV9Rub/Nn4nqnAuvKiuCzvJk80TWDxg8L09d+k1NR/GWSsAU63U0tricsIjBa7+1JyqD9dlxjAJ5WqrnOHdqnobR83+I4VymfETiH7UcVzHOiF9wR//ZI+5+OiG4yy6xkHNwWHeQKd35Q0BOJdDikqMQtiqK5u0E65lGt+QY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0OwOP7Tbrq5W/RIwQ/vniJmnlFPzevxa2Xgs/Xqu5Bdh+rKxgw8h0RgFIBMe?=
 =?us-ascii?Q?fLDWCX2Ob88GjsvYe6iDFWV6lr2AXmjhnTeGTgcols6qyeRGuK6I2gNH9QW6?=
 =?us-ascii?Q?m7TssTdmQ16tuf5pBihksLTkY/P4DEUrKztX1nKsHMmBVAgCE5/V4Q4rMdlx?=
 =?us-ascii?Q?MYAC3keperKkQdy/2As33z1U1KOwE03wFIwdWyw6nK6GjOegX78M3yj4cvE2?=
 =?us-ascii?Q?h6EYLuU6j8GSuYmehv7VJLiSuqlzyUNkKSGUww6lBlsdAc/Pu3n47dPx/JQr?=
 =?us-ascii?Q?S2ffQrt0vc8Cg4mtSa+p8zZym6zSfrzYxZPoOwng2UYg1xU826URBE74czCQ?=
 =?us-ascii?Q?d0qIczCcETuzcM8pagagRA5k1QOY5c2BcyfPxQEwrK7fuPWRIGwfApDH+tX7?=
 =?us-ascii?Q?+Qgeu3rABSyZ5j9+MpT7l+YYZ6mMuqnF+HYlTwFAmUWoTmIs8D3C7n4DWq6J?=
 =?us-ascii?Q?yKfsSit4LFdEMLeFvfsSnVcroyKcRRyX/uQgblr7x4mf7P+4naorFPC4suAc?=
 =?us-ascii?Q?4OFMmaAdNC35RoKIDEdSMlpuUXSNFqrQXmVOgXNOH+iquNNmgkKL9NacLa94?=
 =?us-ascii?Q?S0AunuhrpJFgTbdt/U4GdLZsmEnoR+iXG9wxwcolSfCYT4lSJAZ8W68jbvJD?=
 =?us-ascii?Q?ileghtSCC6GbaJZ3aB38YwzDX3Eyzzvr47rPJKMBr2R5sG9PdrzOsmenABcu?=
 =?us-ascii?Q?94H7DrsTnnMD0/XQROryuLy/Pl9mMOihPMYdWrUJJSGeqgcFn6WYCAVHBywj?=
 =?us-ascii?Q?Af9jhfIrx2a05WzIfJME0LhqR/ECNsvZ5+OsugydNK88npvVBU49gPK198pV?=
 =?us-ascii?Q?jwK4JBIeO9svo2Ve4QqK/AeVyuz1Kx6kvx+YMTcHMk/JQv3M+8WwBvRZqHtE?=
 =?us-ascii?Q?ewArD9s81odCZyeIOfJ7Rjw0aBmV4DYZhhqk5yZpNRBivzod2gFuIgxxxcVp?=
 =?us-ascii?Q?WPTFdcqnasY3Dz899Vq1HlLGzG/SO7cDBqoE0EQmURJTdjRP/FbdFrbMORGS?=
 =?us-ascii?Q?twKDRAZilZUgMAPtjVYy7skEyY9Nwa+Uo1WmSqdZsHjT41xEiFtdlZz15BDz?=
 =?us-ascii?Q?Cc+vTVnp6hIPznpwdUSeH1MzE+iSicNJtHlnq6fhjyq3qUPrhby5q+30dFin?=
 =?us-ascii?Q?JjhAxKeWeX+yeKc2epZpmBOCRnDuzt7mEVyypivcgVM2HNhp6oEJCnatw2c+?=
 =?us-ascii?Q?lLTnfxS5tgImVWGFp+E7RT+WTaLwz7Lh+O56xs9xYF7La2K3bEsW9FHPQl3W?=
 =?us-ascii?Q?7v4wgVPppivBA5tnI4H4CI91rZjMVyrzddCw+WFSKwAF7KR8qCpjrQYFaDN3?=
 =?us-ascii?Q?N4FJo8z8xS/d0Y0PjygZmobkp+KbyV/1+8M4zMb+yNUrMR0yJ2pFA7iymLQy?=
 =?us-ascii?Q?tKcvVXy5ZhoK0mcAL0+rm0/HKJp+Q4UWRrNyb+KZTpLnzt4AEb2/iMjUhjZK?=
 =?us-ascii?Q?9iEcsoPpcZkDUeLJdHnqJaSu2uEeNFv8qdQ3MphRivYgQdAmmly7Nk5pqNL+?=
 =?us-ascii?Q?2DXVt2Pr9163ukoqrzaCLBXfL6Jij1mmLsRproQ2SP4sIf43xxbgRCsdgLE0?=
 =?us-ascii?Q?1i9dUDwN5CvkoG0vwrCg+1pKz2fcAdzCV34pLarH6jcTUu0w3OoZweVKuP5j?=
 =?us-ascii?Q?MiLm9jUbKdmYd8y4EFxMcgr+1bTEyT1cE4uxbkFvqIQYyG2SWPjCVyKcIqBP?=
 =?us-ascii?Q?qdxuINQhO4bV38MMIIKDAPm/j/Pb9NwIE2483HTkpwFMgzanOzBKqpMZdrDP?=
 =?us-ascii?Q?FldPH+V+04IncK/N/JAozLYyo8WOt9w=3D?=
X-Exchange-RoutingPolicyChecked: FwjcH1wA/B7PPDkcqvmaxQuo3elCwVa7ybwrdnAdkfkJO5UxJRW/HS0Mo0+RfsViuSC6ZxjGaiRWXCaMdNtZ32+b7r9WfJcug7a9z5oazjnEz1mK0w+OukhiR2RdYbebX6ZrSsBpkvHHFj+GzHa0W+9bYROaa7WAXnHoOyh6BCECsXdcHQhXc6obwxVtI8oAbq8FelZoRGKxxShyqlLBfgpPMXVNFFJfFbyrqmUt3vGyDT/Sui3W0qhsvC4qcuPWd09PQwq0v7mXQLsnZkO0ebC8cIpbW6PLB++hVcXBYJh7rRtPjSfqXqGzKzhk91htvQnv5ZxnikmE1TZngTXZGw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6014773d-b19c-4714-9da9-08df4f1c54a0
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:58:41.1409
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dPbeSl25Jo4EE0nrFEY09PycZc9JiMpIBigDKINKX/UQY1/V0geKVgxFAjl0477RdULkHD3k2+L6IOeyEg/pG7Uk1/lZsuqjlTyvBJTOSUM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB547882
X-OriginatorOrg: intel.com

On Thu, Nov 05, 2026 at 08:02:31AM +0900, Anisa Su wrote:
> From: Ira Weiny <iweiny@kernel.org>
> 
> Add an alignment gate, cxl_validate_group(), that cxl_add_pending() runs
> before realizing a tag group: every extent in the group must have its
> start_dpa and length aligned to the dax region's mapping granularity.
> A misaligned extent makes the resulting dax device unusable, so drop
> the whole group rather than accept a partial allocation that would
> surface a broken dax_resource.
> 
> Based on patches by John Groves.

With one tiny cleanup below,

Reviewed-by: Alison Schofield <alison.schofield@intel.com>


> 
> Signed-off-by: Ira Weiny <iweiny@kernel.org>
> Co-developed-by: John Groves <John@Groves.net>
> Signed-off-by: John Groves <John@Groves.net>
> Co-developed-by: Anisa Su <anisa.su@samsung.com>
> Signed-off-by: Anisa Su <anisa.su@samsung.com>
> Tested-by: Wonjae Lee <wj28.lee@samsung.com>
> Tested-by: Junhee Park <jh9934.park@samsung.com>
> Tested-by: Heesoo Kim <habil.kim@samsung.com>
> ---
>  drivers/cxl/core/mbox.c | 46 +++++++++++++++++++++++++++++++++++++++++

snip

> @@ -1395,6 +1397,19 @@ static int stage_pending_extent(struct list_head *pending,
>  	return 0;
>  }
>  
> +/*
> + * Extents need to be aligned to dax region's mapping granularity.
> + * Use PMD_SIZE, since cxl_dax_region_probe() calls alloc_dax_region with

s/alloc_dax_region with/alloc_dax_region()

