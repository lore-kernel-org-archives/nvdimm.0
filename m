Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796259479;
	b=Knat0U1BADx6iUYQ4oFyj2q6vPw/HaDFU+ce9TOVoOXA/4KIcOiCHVHoXFGGArjZBz+b
	 1YEJyGfmTPDbugE/+4PhRFj51paMz48xygI6fmxNJLgn63tB/nBw26v9BUmltncCnzrAZ
	 NIj7OuXzjz3DRvZMGhc60DanbPgKrg7PdYPySddHABPBgUwnIqIVq8grRM+v5RyJex9vK
	 E8HfwZDRG5OzV0K5JLG42f6WS3CmRn8vCQ2Fi3ULjsAJ8EMpmt57iL957Gwf/qnzAPCzQ
	 HX+RcoGpEQynGzhAjCh8EdH73CWNEufL1KkGNuADeYmM75nkLSiOfSf7B7a8FxFEpIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259479;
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
	bh=A+LbW48m68D0O4oVHzrWrvkalmuYuCe16FUBGyre5Ho=;
	b=XmIQCn/a6OjFmbS+99BJYKlNr6wNu8xTGPZ3T3lH9vCg1Jp4MaF7qEKWy+SFL9JDT24O
	 Xpu5L3rmHKhPe3BkCLPGGxkS/P6SCjn8zW31fpmiJCSTgoD7MFlafkwPglWEiKhnFkrgQ
	 vpa5/EI010WtoKcAr92nMJcp5K5eV1swcwX5GEyFdiCJkbvy+BufZTu9/YFhrsjdCLrkr
	 Tq5wNjXfhlAm5eNaIdIgFXo/tpYhvQC5ObZ2cYuCdU4mBOPzTHDu1UWdQcGjjjvHwFxHB
	 9iOz5KiObVtiRC97TVp/38Jdl1WOUQ7PVK075rACQk5t0G/OTva/Xpuix3I8Dj/N5Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oo5kYcYk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1763D606A32C
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 00:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1763D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oo5kYcYk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796259480; x=1827795480;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=A+LbW48m68D0O4oVHzrWrvkalmuYuCe16FUBGyre5Ho=;
  b=Oo5kYcYkau+50rr3IYMuMIDBAxGKxTdtKBP8R2d8L7XwBi1nDPA5dizn
   xOhUEijoR/JKc3sdobHQ/dp32XYfdYrOz019zjM0L4h7WQDfiOSvt0vLO
   6cgHauAmqrdqSXFCMRSPyn5XopQzbYGyga+ghVFruFWRHyXU+MhQgPFqC
   9UbjgaNNmQqfxeolciGdvmsNn+MwI42zGw4gTsZL0ELtMyQikFwQqqYit
   KwL8yFlEtwzPJCPZW+sLNya+3lmGSGbElfGkTm/c58c2tfibF9oOxYm2K
   lbifxH3IEuYVlsaYFfrIend+eCv4CBdmp2N99TZKBwlMPOesq8Wv9YnD4
   g==;
X-CSE-ConnectionGUID: 0kRobOBlQ72UKWnezO/w+Q==
X-CSE-MsgGUID: 8f/EB618S0WcWHGVlCp9eA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5172542"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5172542"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:57:59 -0800
X-CSE-ConnectionGUID: DA3pVgj+Rue5uVRAGIemQQ==
X-CSE-MsgGUID: YRwq8HOATMSRkxONef+NIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13705320"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:57:59 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:57:57 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 16:57:57 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.64) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:57:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f04ws0BhwE0n6QGJk/1FaLOUXVMeSttQ94dUxa+bUHjv0FMM4VYDBDzu0sAGgPYFMO6u19Y5OQSOIYdeq16w3QWwcbvyQGQ65u/S+8Gcjl/HqWar9MmgUZKRSGRHM432+jm9dQWFEBd2PcMOcMsyQGIwTCB58euaVv2vptq47jNI2KD+cT/yf7WbBqDEr8AUmvyd3xMD/JwolgoFDTDACaXggy3yBFHiFZGCXg2ZuttJOw9bxt6ek/BrJd52zvm6UN6MJi7FXccX81LlthBinNe2FhSs+Agcjoz5DutCuQ8NQAIVPGrGzdeCIZx88P2eBvNTii+mx9QzvLsXe7SP5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A+LbW48m68D0O4oVHzrWrvkalmuYuCe16FUBGyre5Ho=;
 b=kZ88EXS8Qpk9m7Yl3nr9HCkjqT8ZW2iXTM2FA/Wfaaj+94debFcmqeJvwnWE65OS/EpRHG8i+csxke2aYfOxcwKhPTf6CHEkC8qjcocrmidAh9btz/EZn7dkvHyewz2/Gr1szz+t5ECnRQLgyDHm7rpPh+b/KHensW/1FV04XVUn2lDxtV99YGv/IL9rTJwTEf/uTSsTff6/M0bnlM5RMqse2Rw6zFhGbImsAHShX+y8xiAt8UJTLWPP/Iv0bSw6MmZpxbh4Fd0AjRQt3zNuekNx0v8KQHfmy0q01ly3La0lQ+krp7Qp8WnyfSUwdJ41Qn2+dZMCEVRmfEB7O0APVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by CHBPR11MB796188.namprd11.prod.outlook.com (2603:10b6:610:40e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 00:57:55 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 00:57:55 +0000
Date: Wed, 2 Dec 2026 16:57:51 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Muchun Song <songmuchun@bytedance.com>
CC: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Andrew Morton <akpm@linux-foundation.org>,
	Joao Martins <joao.m.martins@oracle.com>, Ritesh Harjani
	<ritesh.list@gmail.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, "Muchun
 Song" <muchun.song@linux.dev>, <stable@vger.kernel.org>,
	<nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] dax/pmem: fix unaligned compound devmap initialization
Message-ID: <axC-j2KkdoNK_fYj@aschofie-mobl2.lan>
References: <20261107030126.90894-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261107030126.90894-1-songmuchun@bytedance.com>
X-ClientProxiedBy: SJ0PR03CA0386.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::31) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|CHBPR11MB796188:EE_
X-MS-Office365-Filtering-Correlation-Id: 4563e8c3-b8db-47f2-6b18-08df50d8773f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261102123227099003|261022105027099003|261021135927099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: inFGCY9zU+JlGXC3aAjaTewjDgWmqLBX8Yk6FBFiaVNlvnwBDA0idYjT2JrUfQfUFqY38KESr2E+KD0O4WW/VrMzHT8y59DzZsODP3gCapaHVir1FDsfhsQRISX75LVNlx9aGbMAq0BvGq/Ngo3YYlEYhxJM/X1Mb9NiMQ2OqwtqoDS10lBiEEh++HKU/N1hj3/m9aUa2SgkR/rF2S+FvF5Zozu3etQMnDvYsR/0HIkNUA7tr4XVSEvfrrxTaJ2tAIcG+QNoxagzAqmhQ5dAitct3IVA7oJmOT3S2HWb/nwe9JknTn0OYKZWOu06jIGInR8GkojkRtnZPAOj2Hj+F8jMWchtPY+VwKZtvIbNuwHHL9rwflexGDyZOM//33lvSBgSIM0eYl0J9S7ekD+LP7CtMFq9WfdGvBfJU8fmHSj0PNO3GK6P8kj0qn47L6Rrg3GXJwE5K0iaf3imq8h6k5nT+iJ7pzztZ4mL/yQPDlJYiuF6zY2LIi2DnUvRc7B7WH0kuSFi3vIOnjoY0U2mRWr/QCK2AxSRuiAETF0cdRO+FgQDhw5eMdRvnKQVAe9isX7LzmYlz3+zPrfdf1fHSsX4NFDbGmGTrmFZJy2nAsPIpfLEaVLZKEkh3+uMklje
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021135927099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KV2l5lrlScw0q7glsF1oijah3vCrR9uuchWFJT7DStCLon0jXP3TfdPuQrUv?=
 =?us-ascii?Q?bE5yBVDd0W0InUibOkLyRSDwcMCSnv6fPmyEEhF/7X4gln3B3RWJvWV8NL0j?=
 =?us-ascii?Q?Xck/TQLshgRpnzX187oLusA9LYqDoGZJFsEjGXdhzIPOCyrUhQtG/k7mcFPf?=
 =?us-ascii?Q?PpFdp1mvMvrA86AClvu/EvujbSgVEpnPdGiOpyY1h2R3cTy5EQisaijo1nDd?=
 =?us-ascii?Q?L2cgTXdJIxM4vueym+3WTIhhev5eBmid5V6MUaIDvIVXYXc737O92plHjNwb?=
 =?us-ascii?Q?iScsdzx9qS01XUIWnOBkIOHwdU3jzJrCbCZJIi8mB+DVyYrG/9CVTYbe4CW3?=
 =?us-ascii?Q?r4Y5/ew5ueGmotjM3JctCxP3jKUt7TzmpAqW1w2C/Bt0nyEpYiM8CRFa0pUz?=
 =?us-ascii?Q?wpZNUlWAGYCZwAO2pm1nXizItB8J4s6+WZh+rfanbjNjV/AYUuQFxtI7qv8g?=
 =?us-ascii?Q?X+lhjG/x8N1yk3wNYVBoo28z6Yf2lYDIxazLyQW21Q/IOmk5fBtl9s8E/TiF?=
 =?us-ascii?Q?UmCXePBkaFb7+gcl3mX91FDAtjzm24cqvZqRIJYG83ZiTeO4jJf07mEiZKX5?=
 =?us-ascii?Q?IvKp+69n/RNcclw5rw1yanQhoDFngfHjZmU7U0vGdc/Adsl68kUvkCELknfo?=
 =?us-ascii?Q?yOEj0Ayyp2CxdBAMBh2+QZh05J+rLAmt+rpwIaxvVseHgeIC8e5udJSWIR7Z?=
 =?us-ascii?Q?VKPTfW1qZQruBXc0yKgQ2fivhst6IaNBAWO4QotIuB94FbsbLgvC3cQlDpXX?=
 =?us-ascii?Q?ciBe6DHCV1KmLdSL5Jgi/ofQ7zi24xFpoaehJSztadaXIOFoFAh8IyInvVUw?=
 =?us-ascii?Q?w6Fv1Mr8VX/awAcm8LKtcRvW28dcoUTL2EQ/gWhE39UaRc18d4pklhjjZd1V?=
 =?us-ascii?Q?tPc6EZE0/NV4z/R+gPGw/xENsx/GcYNCLLjCVuFTpWabLuqd/+OLG21NY4XY?=
 =?us-ascii?Q?vpfAvCw2waBFyI4klBo5okJX0uktJ5Iwf3VZHOSmp8v0NqR43W7bV6gCfDNs?=
 =?us-ascii?Q?vCJ8rJtUDtDEvR/WnLu4v4WWBtm/bvm/j4R+6aF/TDNqd4jBppSTxvLjiQV+?=
 =?us-ascii?Q?FMc3B2rP+5sq8XmEshcLAr5qd/Aj0rdcZ2KxV6hDk6vWaRF0c5vL0on+QOl7?=
 =?us-ascii?Q?04+bUOoPToDnxotvpprJ5P+gDPPKwYx4gRdyd3LD5rBBNmNv5C+g9QR/XG+p?=
 =?us-ascii?Q?Dk2JsIrNizSNaqxcXaQU+xeLWMqMpwqxCKJ0YewRSqFbNgI0LZnfpaSHhUwa?=
 =?us-ascii?Q?DXGh+bnYJSODgqA5KxU1Svhei5VfE4FhWTHSNnPNuoH03Fa01DWzEOgO7IsM?=
 =?us-ascii?Q?aVOmk6tkJIRTKOVCagdg++lX9bDeie/4ekajxBQ6cxevd4xIMkHhHoLtVXAe?=
 =?us-ascii?Q?TYfov6TWnlDFJE/1c8fUvtBBAMkPe66HwxRKITHyf/7KkUaGy0KicYTX7BZf?=
 =?us-ascii?Q?xlY/qqiZNzvqfetFNR0GquafFXW616o91IpnvtA9wG+Tiaq+Uxv08ac1Epvs?=
 =?us-ascii?Q?ZlD8FCKBKlHSmN31t0XqohOx98E2Okn/GyikVzwJfkb+2rAKekCa1RN5lcaa?=
 =?us-ascii?Q?gCphtpuTruXpJJ+z5y0uy/1q2iysOaCg0JHgaFPVvHRrOvgjnc253IVw4ky1?=
 =?us-ascii?Q?kd/X16EphTQ/x4xzcLXh9Qt9Y8p6wk+Lw8z5vZGQkFhfr09JlnDaeGrBxIkL?=
 =?us-ascii?Q?tO8ZlLJcpM2leX+sfwJPjPhrgIUyE8ZCsghoBRhvCyK4SghgxhMLAWqgFLDn?=
 =?us-ascii?Q?+QGqK3Kilw=3D=3D?=
X-Exchange-RoutingPolicyChecked: LDqMcdzAYxaTQDNys3dxkIkT3mze47uwT2FgfAk6ZgIaUXf3yWg1gZqJX9GrjHmfDJVld6kXiHVge359jv+eznJG1ad6RsGebzTeBOJPCDUUgrdaVNxZgIclrrCf4hLkJkWpU2UDoRDEqQ25omM96kKtXHDhc7aMrQ+Iaf1P1s1wtMLql6jAD+V+P06bQp/Y5hTCop6/f8COliygJwtPsZIYkKCom3+ex6DTvkCPLNMZqm6V7Y1AHMJNHvv2VUC5f1V8cuoulwbEWD+9KU++A6SWJvwsfJaMRXvPmVSiDKiqIvbPWooTSYNK5nbWJMzRE1+FpjBqteOzeqqxjYlKRA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4563e8c3-b8db-47f2-6b18-08df50d8773f
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:57:55.5512
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GXS2JDuT4DIn92RgqBuXSRoi52IX4TYpAJHQ9dlGEWWfzO5FXNZl1iWIzl2U00bZzdyDNpSNCrm+w+7WI2NnPi4Uf2XRxOx45E4Gf013QUQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR11MB796188
X-OriginatorOrg: intel.com

On Sat, Nov 07, 2026 at 11:01:26AM +0800, Muchun Song wrote:
> Static pmem Device DAX namespaces reserve space for namespace metadata
> before the user-visible data range, and may also include padding needed
> to satisfy the Device DAX alignment. __dax_pmem_probe() adjusts the
> dax_region range to start at the data range, but the dev_pagemap range
> still starts at the beginning of the namespace.
> 
> That is not valid for compound devmap mappings whose memmap is stored in
> system RAM. Compound page initialization requires the start PFN to be
> naturally aligned to the compound page size, because the head and tail
> struct pages are initialized according to that geometry. If the pgmap
> starts before the aligned data range, memmap_init_zone_device() can build
> compound page metadata from an unaligned PFN.
> 
> The resulting struct page layout is inconsistent with the Device DAX
> mapping. A later mmap fault can then resolve the user-visible PFN through
> invalid compound page metadata and hit a kernel panic while inserting the
> DAX folio.
> 
> Fix this by rounding the pgmap start up to the Device DAX alignment for
> non-altmap mappings. This gives compound mappings the required naturally
> aligned start while retaining full-section vmemmap savings when the
> original start is already aligned. The altmap path remains unchanged
> because memmap_init_zone_device() skips the altmap reservation itself.


Thanks! Reviewed and applied to libnvdimm-for-next:
https://git.kernel.org/nvdimm/nvdimm/c/1f7a1d26280b

