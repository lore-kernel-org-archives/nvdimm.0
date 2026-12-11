Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796956445;
	b=NEB94sB2Vfv9Hpb+m04a1APx7NBZuutxDJtG0sVndANO5d+G22wOVtMP12Rm/Rv+cqCf
	 ppID1ipLJvQHAm+QlZZr0MiKj1SVIni3h7b3t/Eu54KW4rUcexhmQNY0YxVbCvg3JRxnJ
	 BTcNuMpb3z5UtBbRymciZSD3JYO6MfaW74BctDto25XXd2YS6orYqJNPYXqcgPDQ3Nsns
	 wktKlgSiiva3dA76Mm9wjmrx739Qdt5FC6WsAJhQSEQX+yp4H9oWwia6T91YhiIumblvZ
	 s1xKNPmvR5Gk6NLjG9YggLZNKqji4ebTgiI8XMtgoUgXj6aSJtiocbxPQzMfml10ddw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956445;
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
	bh=pqq+mun9XmuHtLxqJl2WOtAqiB/atjScBOHFlG4EJyw=;
	b=5ZxynTc+2hjlrePUvhyEYndgNFYiKdaC+5CTTR1lfhLTXQOUYHYlGJls9s9aoSli/gux
	 INCYQ77/meD0P28veTS7Age7vBhgAvfaj+UM7soWN/G8ug8RKfdNS471KP2fsMpP6ETh5
	 l0+p3XJ/vZ0XDGlbx4h19JPCJlKwm+ik+RoNBXxUKnXkbEnE3TzjGJ9I2YOm3r+zOqWm3
	 v2vOCVQZ80b0Q1A8ZcBwO7lX15isuwHtABgAJx5d+26c8r66dFgy6cjkz1U7z4UjX5btS
	 YqFMyVmzaD1t0DRZrd3e7yejsSyxqcfqZupcIPuRiWKTXEysNFLybeakCeelYwk8nNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L4UoNWzk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8815F606A31D
	for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 02:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8815F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L4UoNWzk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796956445; x=1828492445;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=uYS9rUi8Lt3HT5sj0/PyOX22sLlvmck9rQf+JiyYegU=;
  b=L4UoNWzkEazszY5WreE2N5TCI9cQ/gpaY4qbIkPfV9L7/7HPaf1X86v4
   o0tFgmZnLQ8fP/WGxkbrWxGBWaB4j6uSpaKdOmdKcFTNVdvb3Qp2nFNmt
   9h79+qQ/NYKfZWIWqvZd06kbUB9VhmDhepwiEYLvdhkmvYoMO+ZW6p80o
   5jK6aqqpFq9LjW7U1SO5Hv0k2UkbpCiYg9/nqb6VSeufTlgMd1UgyHyR1
   jgC1aI7ccB0Jdg+R2pQQPdoDJSD/6LWFzlRSS4zOvXi6W0ixYGQSkmp+R
   TnrmQB6XCWva/ztJT3B+IS5BlaOZW41W93e8E9n4pdOd3phmXtb+3C9tG
   w==;
X-CSE-ConnectionGUID: CsFKaTnoT9Gsd8jqMBfp4A==
X-CSE-MsgGUID: iMOsFQwsQeyBeLYg+kzoZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="413696"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="413696"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:34:04 -0800
X-CSE-ConnectionGUID: xsuRtoDrSl6b5N2gP+8ZnQ==
X-CSE-MsgGUID: i+Cn0MbpQGqDXzPGemkvUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15761393"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:34:03 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 18:34:02 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 18:34:02 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.16) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 18:34:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GXN/6tNh35B4HG3vf6oD2bKzcQRAaqanRTGGlq2MN1i6rqY1FlGnt+VDLQMLCxYHQ4kcAE/12hXaT2FJxDBuvD1GnNxmyTA0zOx2atCk3UDEnGpXi1gFglqymRIZD3a4ugVfEnntHLO4+i9gJxEa6aOhW/3yZZZQ0SzGGTWi4cwut8/PJddeJub2GwSBz0/xcTYbXEKWSrwuDX7zVGBYZ4FZxxo5FZjiYktbI7gSE7ClBzP84mnC5TVigNGl6JQWbNYz2BBxrd09WwB0MNC/HiiZqWVOOEq6O1T7PqMucgHwWaWrX6JwVF7Qn2iZvVLy8bQFfiIep4glIG68d/zP8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pqq+mun9XmuHtLxqJl2WOtAqiB/atjScBOHFlG4EJyw=;
 b=yUwjRD/MhOINQNYiXV9K7eYe2wEgjmx1NesiL/sxtUUjNfCONBlqQl6rZXy97A4u7VbwLcnSm3Iu+KLvAjlzvTAAMn4JaQ+vbzJpuwI+GAM9fthPu8owxVQlQurMALneebXOgK5XobCoj0Pgds6HOjWKf37nWjDlQxvBtn0FQ7iTCHP0+4WS1uTttWWwXkbpoOAbytOx+yCHU5m6fLc0gxzNgD9DU0K+qdyFcp55mqHULUsXD8lPkvWOxzvrOiCrfrLqoLnZ+LgyePV/B0wWD/G4bXmKFqKUwjczEmbnAb9G2B668xZVHNWqPiaabP5lGzPcL++dP1iIHZpTNEo++w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by IA4PR11MB9443.namprd11.prod.outlook.com (2603:10b6:208:55e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 11 Dec
 2026 02:33:55 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 02:33:55 +0000
Date: Thu, 10 Dec 2026 18:33:44 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Yi Lu <cod2643377464@163.com>
CC: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Yi Lu <amatri@whu.edu.cn>, Jing Chen
	<chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>, Ruichao Liang
	<ruichao.liang@ntu.edu.sg>, Ira Weiny <iweiny@kernel.org>,
	<nvdimm@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] nvdimm: Free cpumask event attribute on PMU teardown
Message-ID: <axthCLVK3tjG44le@aschofie-mobl2.lan>
References: <20261209032904.411-1-cod2643377464@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209032904.411-1-cod2643377464@163.com>
X-ClientProxiedBy: MW4PR04CA0221.namprd04.prod.outlook.com
 (2603:10b6:303:87::16) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|IA4PR11MB9443:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c92ebd8-a605-4f55-409d-08df572f3374
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|6133799003|261009223027099003|18002099003|22082099003|261022105027099003|261022075727099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261026140227099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: p7yMyV1KX1BoB5oMQv4EdGYXmpvZ3t/JWoPY367VwwLFOkcCy7qA9mV05bMx8etFcDK5ldowjTsm1V9dqG76wQf3i+k42B5uIkfhDrHznJLJcmMO9EpLyKBrWCNs/Pg3P0DIRHagexZegnsYayhFNuouBDnALK6YH7W72Dxw9iT5o1+RT4hFa5bTJsNM4SYlGoQNgwkJfGjif3VtOuG2YUea4obm3/RTRgNFm2nmYmoMBLCc79pswkfVTn/ASSbk0JJIm/ycSdjIWBYq0x0btRlzbMzkf56aCGv1lQj+QrVeOyKcLkrjcArO5l+owPvLX7kXSHwx9MxSdrut3e0+t6xvpAzFLCovjO/YrB8++RdbqjvSMMVtkCCocnNV4YmUW6EvjIIVZV/95UPshvN0m8Obr3H2gUSW+8uvBj+r6J8aiB2M+09pDU+GIbSS4nSyht3r+2eU85Niq/DxuNS1oHqbUE/VXMluF9cGruN6qRAHcmXUQFD6dSYkcj/33Dx/b0ukoPC4812rN/tBPTghmWBBYuYfNp/8q+ddsOI66oJmQFP+ZM7sPoj/z4H88u26FXpTRhLz/0782z/4QHn7EQfugRs36HzvmcXE0AQowOLXZV2dNoqaVCCek5qSKFQ8
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7vmD0ZJbrJBHrVqGxNFBm3f4AeeWDOHQerT2W60hfFdBgVSwPpRRDvyirktx?=
 =?us-ascii?Q?Ioa0oWY2aeBdl7Suos55OaEQfAz3BDIdtC2MSkO+a0DG2CJSUN/qu2/5/k0A?=
 =?us-ascii?Q?EMxmT8K6FIkg9pVfSrFJD6D2KPi0xp7XY1wz4a4MkE8pKIt+qnaBHbltMD+z?=
 =?us-ascii?Q?CbkOacgqd3lT1H0f1bCvHJFOKTfZp5PKrL2zN8dyPtVLyOiAZM15+cpdOPD5?=
 =?us-ascii?Q?jcwrGQeia6Zyt744D5r/kGcS+xHwiYv54t/Ec7/LmI51bsyImElyW0OallcN?=
 =?us-ascii?Q?YZHA1kEiUobVFS2vPkKWpHoB+/O3FWkY0n9DbdMie6J5wh4WmJyNutOYq6JK?=
 =?us-ascii?Q?eZgekA6mJRG3f7vwB8tZOISlJklHmuPOtuzHe5OJ1qxi8SU7rFmx/HOjL1O2?=
 =?us-ascii?Q?MRmISumClT1qPmtgDeonlgtEeZqeoRMzqqO2nEomVS6xHy0smHtDSw7nzS7O?=
 =?us-ascii?Q?JUw8Libey7wZLIw6EPb6dRC4cv2pJ4KQCBwZAr6mxaDwuC3Lfq78Hh9HS1l4?=
 =?us-ascii?Q?oGaTOLkYcSIx/mAIwNIytQLGw95IZud4NTvH0iYHD5YYROljH+w0l2OrQF4M?=
 =?us-ascii?Q?nZ3UKFFJBgON6Vv+OYalM3B9KC4m3A1VPLXP9Eu7IdyrnQSpuaf8ipqBZ7gS?=
 =?us-ascii?Q?a7TXvEstz9CpyU6XEkP11uiRBumhQr/bjdLzlqGjI6RPejwnCGg6ucPFdH39?=
 =?us-ascii?Q?qr+K3fupIxZdq8jO48FNyyRz2clIoyAc4euPRoR8/IJA2fIFFQpF+WPB9YNj?=
 =?us-ascii?Q?2uf80tOSPTLBi7L+be4GSzB45w+AbwVDJ0fPdIAqaN9Wmu2HX5lx2sWgyHtB?=
 =?us-ascii?Q?sSVq8+XHBA3gvBbVco0Sh/NRSyLFnfuuK0hOHDP8sJtrct8k7NBsO5LtK/lf?=
 =?us-ascii?Q?yEDOK7KfnxMJEBhYXNX2Mz8+rvF+o97U/NrdeU3C/1zyJ8bCVhITVF7nk9ny?=
 =?us-ascii?Q?00VS4+yfx18E+GamntN0FLduig1Bh22S4qAsPoXgohAJmZr0KVqn/D/LHJz9?=
 =?us-ascii?Q?MpNBMbTzdpproqjC5WDSLhHwAZOvpB0hiCXtnuP63JlJjdpTC1PWaV5wmIXG?=
 =?us-ascii?Q?fivvR5CX15xUy3Jvc7u6Sqe8TJ6FrhT/XtyBsELFXJTkctysKfez9AdJRpka?=
 =?us-ascii?Q?KK7icVzPmd0K8tdhprIVwFNwp5dJrUQxm2immXrDPQ8ClzVH/lblrwIq7nuX?=
 =?us-ascii?Q?YD7hq5aq8Uv1G0U3nNHLQKl8pyBN1GMaavrt2+yPUW0PBTZYWQ1S8dGBmp7t?=
 =?us-ascii?Q?+km9k2oUI8a2qmiWpVemtQOpbslTJvQmLLUj5ch+3JvTbhoNg7iXO82QZ5Wp?=
 =?us-ascii?Q?6QlQdEOnybZdHNEDacKIPO/tRKRO2AQlTkaOmFqRLgnvtbxktTR29SfjTp+a?=
 =?us-ascii?Q?XcYfxswLfGGPo5DYaG/0kUiqtPfoPINeIiGKmZeYkgnYk04Llz/OMfvQi6Gm?=
 =?us-ascii?Q?hLJEB/Md37AbsM58QkHVSlk2bD/PWl+AP7ReKCRnuywKnrzeN/mwoFpPUKC3?=
 =?us-ascii?Q?wMTRhVuJEE9JLSHFf91FgXfmblSUxbkprlePquulcLJiCoqu4C6beoRplVt7?=
 =?us-ascii?Q?auqrl7f2I95ULYqmY8TlbGn+rKM27EdHTXorgNCmCBt9EfsiCom0+oDaetIS?=
 =?us-ascii?Q?6edqY4wd8TJdnQ4m6qGuSlC9UBlrsm03bD0EGRyPAQu7K7sDpilAn2fgNZ0D?=
 =?us-ascii?Q?W56X8sk6V1/9T/qaTCKymPgQ6YwDk/EFL6gy+u7vZfcA8et53eR4Pdjn8ev8?=
 =?us-ascii?Q?WgLdVfqizT6if08CahlWBQHHLZhzYzI=3D?=
X-Exchange-RoutingPolicyChecked: OjXizOHBsIyM9wJQQTXuiFjFOATq2XKZw8Inp4tprb0NSb0dmSdSaVaSV0n+8nVSCCalgxkpOX/EomHENXReII69YOHed4dNL5qPSpSDcbE7Bbb3B61285sYv2Fd5LapV1LQAWD2IHxkcWJ08we8WVGirOfNigQfIwIsd31eHs8tv6gvC4x6UfkZL+2L0Mbk3tbbZLZMUKn5eScAAJZkemWqIBk8vNda73Cmr4TngZNFu/cLqvygK1RyHDz7YH/s0a1JFvxFDGuQy2idpd+3nLlx4vRwwPDVMXbtOo+EwOcCq5kvA3LjaWZWjPEaRuPi3LJvyayuX/4BWF8IbOkNZw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c92ebd8-a605-4f55-409d-08df572f3374
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 02:33:55.0422
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hvBB08geB59jItQPrablF9Kf8xW8sOFD70EImr+4E7cHjTOHeTbhaGeY2nUHVRY9YxpDDoPFQ5LAiWttjzFtMtrzSloQ/CImkTH+86rgBq0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9443
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 11:29:04AM +0800, Yi Lu wrote:
> From: Yi Lu <amatri@whu.edu.cn>
> 
> create_cpumask_attr_group() dynamically allocates three objects: a
> struct perf_pmu_events_attr for the "cpumask" attribute (stored only via
> attrs_group[0]), the attribute pointer array, and the attribute_group.
> However, nvdimm_pmu_free_hotplug_memory() only frees the pointer array
> and the attribute_group, leaking the struct perf_pmu_events_attr on
> every NVDIMM PMU unregistration and on perf_pmu_register() failure.
> 
> Recover the struct perf_pmu_events_attr pointer from attrs[0] via
> container_of() (matching nvdimm_events_sysfs_show()) and free it during
> teardown. Both callers invoke nvdimm_pmu_free_hotplug_memory() only
> after create_cpumask_attr_group() has succeeded, so attrs[0] is always
> valid when cpumask_group is non-NULL.
> 
> Found by static analysis and compile-tested with CONFIG_LIBNVDIMM=y and
> CONFIG_PERF_EVENTS=y.

Hi Yi Lu,

Thanks for tracking down the leak. For v2, can you make the cpumask attribute,
its attribute array, and its group, all static?

The attribute describes the sysfs file and its callback. The value still comes
from the individual PMU. nvdimm_pmu_cpumask_show() gets that PMU through
dev_get_drvdata(dev), so each device can have its own cpumask file while sharing
the same attribute definition.

The format and events groups in nd_perf.c already work this way. Perf core also
shares a static DEVICE_ATTR_RO(cpumask) across the PMUs that expose its cpumask
file. 

Dan suggested using static attributes during the original NVDIMM PMU review here:
https://lore.kernel.org/all/CAPcyv4jSL2cDxGiXEtyyce3eNEE_QUnnMjuLXb3iCwO8_7a7LQ@mail.gmail.com/

With a static group, you can remove create_cpumask_attr_group(), the error path
for that call, and the corresponding frees. That fixes the leak on both paths
you identified, so please keep the Fixes: tag and stable Cc.

-- Alison



> 
> Fixes: 0fab1ba6ad6b ("drivers/nvdimm: Add perf interface to expose nvdimm performance stats")
> Cc: stable@vger.kernel.org
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>
> ---
>  drivers/nvdimm/nd_perf.c | 15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/nvdimm/nd_perf.c b/drivers/nvdimm/nd_perf.c
> index 9e497ca..e3a986e 100644
> --- a/drivers/nvdimm/nd_perf.c
> +++ b/drivers/nvdimm/nd_perf.c
> @@ -262,12 +262,21 @@ static int nvdimm_pmu_cpu_hotplug_init(struct nvdimm_pmu *nd_pmu)
>  
>  static void nvdimm_pmu_free_hotplug_memory(struct nvdimm_pmu *nd_pmu)
>  {
> +	const struct attribute_group *cpumask_group;
> +	struct perf_pmu_events_attr *pmu_events_attr;
> +
>  	cpuhp_state_remove_instance_nocalls(nd_pmu->cpuhp_state, &nd_pmu->node);
>  	cpuhp_remove_multi_state(nd_pmu->cpuhp_state);
>  
> -	if (nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR])
> -		kfree(nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR]->attrs);
> -	kfree(nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR]);
> +	cpumask_group = nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR];
> +	if (cpumask_group) {
> +		pmu_events_attr = container_of(cpumask_group->attrs[0],
> +					       struct perf_pmu_events_attr,
> +					       attr.attr);
> +		kfree(pmu_events_attr);
> +		kfree(cpumask_group->attrs);
> +	}
> +	kfree(cpumask_group);
>  }
>  
>  int register_nvdimm_pmu(struct nvdimm_pmu *nd_pmu, struct platform_device *pdev)
> -- 
> 2.43.0
> 
