Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264523;
	b=0o+fApCvC0ISdq5tJPUkPg+V+bDGrQGKIzv5bmNvYfD31Ta+Wrq6BJp8cFdQJtu6f3u9
	 LQrioRsRn4jTH8OeZhTRFweT7wwH2HlJvjzd9CS9rY2EUg0vxavJb++1aTrhtNbyuKGIf
	 1NLLFnUmvicAiVAOgMax//PvpsmacFzLvELC1KPOABT7BO2F4IfyF9VzGMAyir17jQDYK
	 3uly7BraOsGDhQd8cwKn20Q0s+S8aUL5QZvz+5n4jaeeiUY9EotDS6RJ5JuhMNm9bOozY
	 yxhCzS2BiNB5vDG8RJ1G8UvCb9GQldh3+lh8gfI4JN4r2sTLBttiLG4rO3gIlIPCX4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264523;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=sIIzY4wLoyLGduAyBI8SZbsofZh9E/G+s6S7W+8nljk=;
	b=3plF+uxu7ZkurT/oUYrjjGmgdIsdyet36brYD013xpXqH+jSCDUvjSLB87WHXJF2ySV1
	 QDr1RXMvH2ECmAoUdaJLZrfzwvLkOD43NVq60KmT0tp9mdujzhFErrve4boLHB95sEohg
	 caocskovxETSLf+Z46J1oOoHqbv3M7WyWShq1qowYiMErmV9ETZyS/5yx6J4zCcuJIsAg
	 r+D8auvYADs9ai/9cxB/SIW/OqMcCtfrjxUJrbMwEhkfsxca3mvDPL3aGPleCncPaiYPX
	 JpXkF071vNfBjWbC6iiNYk7p52sM8Y4oBqZ6t1aYzLKu1VeHMh5vlry56fkBU8FsGrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nLDhrukH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAD2606A330
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 02:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAD2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nLDhrukH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796264523; x=1827800523;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=sIIzY4wLoyLGduAyBI8SZbsofZh9E/G+s6S7W+8nljk=;
  b=nLDhrukHDFcq7Np53HGYVDjynIjn6eMDR5NEofrR38EahKXlV3WKBvGE
   1UdwtVs232lnz574PB1X2kzE0Bfx2acUdEKWLYLET0ec3h6yKOEAYu3ol
   bouCSW4H5EkuTLdSNnfI28pBj822IULm2dtcUsrQT91YWR+cjUE8c+2gC
   lReJChEEfGDTgAKjXkK+41L5AYCHYUHoZb3V7Q3kXDszzyQjP6HdtmqyG
   aOdGIdGXp0pt4JuwMmn3i7uv9RPyfEcJqzytbOS7qoxeYH7o6pmg2tfWT
   dnSJVZpicmBsT8Rz9snLCuKl0WvbucBAJC9rgT4uDvoDpb5NatciDZvbe
   g==;
X-CSE-ConnectionGUID: PKXJNn6KQXi3FSdR0yeTxg==
X-CSE-MsgGUID: jGp28gJBQeCAuQxKS7QlZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5105265"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5105265"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:21:57 -0800
X-CSE-ConnectionGUID: uw7v5/31RkiJ5SYZOEIQZg==
X-CSE-MsgGUID: h8LrQ5NHR9uezMEP1Wv5hQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5163926"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:21:58 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:21:56 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 18:21:56 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.35)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:21:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eYiij9MqRzVLPwUyFOI+VMN6W66ghw3pQxQnYr56Y47drg3etTkBZT4JwrNLuA/00H7bm6zmKNkHKfvNGqBv2V3Q7kSzqXMEhYGTzyl/lfqREK+/RKae2L0A5NeNuJF36k461my0sPLSuGa2Jnx/D4M8SYx8yS9xmyKp3igL1eTiE+7j2tYVKPZ+lVkkFzSUwAvwH0BP9Hic7FlhxT1CMgfugwaNNMYFvyhE6//xVO19OX0wJgA35zljOse/qr0zg6Rbls+5vW2tsPt6ZD8G7gYRbySSW1Ju20rrgNTc8vqNJ/AJPK/dHXZsDkG0dCEQfDL+Acx32cMF0Mjic/mYLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sIIzY4wLoyLGduAyBI8SZbsofZh9E/G+s6S7W+8nljk=;
 b=vIqkDJACjjQ+nkhcRk8vU4Yo5qk2Dk9wWalSjeTWbzRlcR8bLRsU+BEKqU1MfJmtmKJu2oHuvrb/Em/pDJcws+hT5GSzfm584QTHWGEvnc2G14+d5uu7lMW2BeSyRgR1t9Fq9j9GtSQcRK0D1ug/bQUGMKiDbCDbcuumb45cp/v6cGDfNYsFxQ3prdcKAacg28jo2BAp4MIjiZk7DgDO4ji1ZojKrZOn3meFiY/wAHCC5m8LuQ4SoOKtzqLkTk+2UieBJl323M9QXfGeFrs3ozSfFPXgGOohSAUHrl1MF5jsQNG6oeFShVSIPFwf0RxgvDX3m4yj89/F6WNeK2uG0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by SA1PR11MB9683.namprd11.prod.outlook.com (2603:10b6:806:4df::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 02:21:49 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:21:49 +0000
Date: Wed, 2 Dec 2026 18:21:45 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Guixiong Wei <weiguixiong@bytedance.com>
CC: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, <nvdimm@lists.linux.dev>,
	<linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH] dax/bus: avoid deadlock when reading mapping attributes
Message-ID: <axDSOfkSmZk6QBl8@aschofie-mobl2.lan>
References: <20261030050639.3462-2-weiguixiong@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261030050639.3462-2-weiguixiong@bytedance.com>
X-ClientProxiedBy: MW4PR03CA0030.namprd03.prod.outlook.com
 (2603:10b6:303:8f::35) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|SA1PR11MB9683:EE_
X-MS-Office365-Filtering-Correlation-Id: e821f993-e2ba-4195-598e-08df50e42f45
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ecSv91ck1mmGrLvdTcgKxtR7B9X8mBfnWc/psjbuHrSferCdelF38fM7lDjG7z8uZgNhczTetzrXEZALiXiZgcgUzGGoPpY4rygPr6lYknuEcwLjAL4q4v3+Cetm0t6yHlGM3lEBCvtIjVQU+LZnUCRdgtBbTA6dI2QGcTGygDyiVGwapNP1HYCYMdO02rzElSbmzfl3D1s27sLm+zJe4M/UfYwya2mR0CeIsbCI1InpFHHxdrBXRDPAymCC5vtfEEmaP65gHeitn46gThfYpwyf3tltTaWhEjsl5jYvQAtDEFXpArUkrdHOtJIkhZMeq+XXHiUrw7Z+HdhX3w4n8rC0Z93LZw1+fK49BhVWlr7uz9pdYXCfm4UqDJMrQttdiB5Ij5AS90RtgD7UNASmVFeL8msbTYtKpsT1SiLN/V3DZzq1/It2tn/Q/ttIjzqbXa3Mcr2YAQFv0rgKEQfdFjsRRKK4cfoMy4n//mlLIayCyaclFx37SMDdCfz7gdMvs/TDTiRz+Ja5JgyMZbUbb1DOs/+LvdlaJ1Hny/Ttj2aI6omBI5b/EhxQSeoSIcjbSfyiSPT5k/LpBYpOsuXx9JO9iVx3J3QGbr9rZ/D8aIWqej5FV+JF2cyNT6GoCDrn9IAQ1NgmZ9q0VpgFFp36EpVHvf2Mbwze7S1OcCxIowQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z3lCajBzNWtSNE8wbXlySkFCUENueWpvSDYvek0zaWZoalYvZnRoWWVId0Mw?=
 =?utf-8?B?NjBUb2V5L01vTzJyR1lkczRPenRkS0x0bGMvS3hLdXBsSWpLN2FpY25TQUYr?=
 =?utf-8?B?RUlCOUxhaTdKenkwYjIzOG4yTlhSN2hzTHVyWk9ocG02OG84M3dxWGwwTm8r?=
 =?utf-8?B?WEdBU3oyMjlwZU9WNlVYbFdTYnlhcTRqNzkzV3loTmhteHZnaWQvRFR2ZG1N?=
 =?utf-8?B?dFNON1hacks0ck1NSEFiZW1qOFpzSFVpSXFwNFhoQXVUL09sRURlL3Rwd04v?=
 =?utf-8?B?SVU0aG5zaENKVTRZZG90elZjVTR1c2NkeGQwdEpsVElja083aFl3NEwxdllk?=
 =?utf-8?B?cnVZZlNYdGV6cUVTN3NYUTYxekw1dHA5ME9oanl2Ui9pNmdBaTNKUURtdGxB?=
 =?utf-8?B?VTd4TnR4OWxvQ3Jqa3NyWWF4cTJacjYrWjNpbWdWeWhQM2p2cXdjMUFLb0Vo?=
 =?utf-8?B?bVUxOVlRZlFtYVhid1U5c2hNODVvdVNBbWZ3S2VmWUdXUnJGcmVwWHdDSDR0?=
 =?utf-8?B?dFlLdDFOblM1UTVpc2o1ZXNMaTRYNUhuV1dKQXJscXJES0F6RnFzMW5lQ3Fh?=
 =?utf-8?B?TlhmWG9SWmRPR3JyYk5CWWJ0dTJmNldvRjE0QjdiR0luWUxFRVpIdncrSEhV?=
 =?utf-8?B?U3haaGlYVGcxTjZURGlGUkc3VUVsRVFMWUlFRXFwZG1CNEo3TGptOGpFSWRK?=
 =?utf-8?B?QWg3QUY3cTI5SFNpeHBTZXhiczZGakxRWmRnd1IzZjZPemE1TE1QVmxOcFZU?=
 =?utf-8?B?dGlvS2d5dDJueFgxYlc2TjMxT1IrTCtVbC9rWVRNR2lvN2VOcXhKWWdDUWNq?=
 =?utf-8?B?V3B4dDMySXZpMkJYeTZXUjJNNkpOSHB2L295eHdyVGtrQU9KNUZLcDNoVmxR?=
 =?utf-8?B?SUExMW9jNmhSSXNla2ExYVFFYUZNcVpFVGpJeGp0Si9xMFFRSm9TRUR3UjZ4?=
 =?utf-8?B?blk0b3hxM0hEUnNibTMrYXVZWGZONlJPaTZhUEtuVTBaK0ozY2x0WHVkWlFM?=
 =?utf-8?B?TkJBK3k1R3daQmVwRmtqVlNIeFl4a2ViU3EvV2I0NXYzajhiREE4b0lnVEdF?=
 =?utf-8?B?SWlZalQyTFBMVDluaEU5YlNVYlBrZHMrRUxabkhHMmRwOC9ibnVDb0ZucDY0?=
 =?utf-8?B?WENyYjVyVG85RnJQa3dOOTlUOTdOZjdBRzZma0ZhK294TXNKMHdtNjZGeEtw?=
 =?utf-8?B?Rk9lcGVFNGZLWEQrT0dFempKaU9zQzhiR0RiZXBwVDF0WTVrVFNMTXNHTVcy?=
 =?utf-8?B?MEh2V0x0b3BzOElVQUl5T1FxTktNM1ZDOEpYUm1TM0RQMGIyUG95bHZnY3JM?=
 =?utf-8?B?YUR1Y3FCcmxEVysvN1ZOSFY0bXVMa1cvdklvVzNPa3NJMGZpZ1JaRDQwbERT?=
 =?utf-8?B?eTNNQXBET1NIeEFpclluWlZSNno1c21MejJIRWx5WTc5ZnkvYkF3a05OWU5R?=
 =?utf-8?B?VU9UYmd6cTJ3Zm9lcW5uckw1MWJKbUZsV3pENEZnVEs1RVpjWkRDdzc5Titw?=
 =?utf-8?B?eGZkekdLY1RybGlvSXg5ckRsQ0lhTmRoZ2R0bU5pVVFwYVRnRmk2L3pVRGs3?=
 =?utf-8?B?TU04K29TSjA2ZC9UNDJScmpDRWZ4QnhLRlhNeWUrV3FQZlAzRjdOV2IybU9O?=
 =?utf-8?B?VE9VdXZPNmN4dkVDdXlzM0gvQ3B3NGFlbkxlZ2Z2VVFxR1AyakdHMHNMbERN?=
 =?utf-8?B?c3RteFNROEdrdFRZY1NvMGYvNDNBbDV1Zms4YUN1MXhxMjdEQVErMlYzalAx?=
 =?utf-8?B?SWpld0pUVVFJdC9FY0tZbTZZaUFmQ2lWYlYzOXBrMW56SW1Fcmt0YWN2T1Uz?=
 =?utf-8?B?NDc5SmluY3pMMmFLZ2FndVFxb3FEQkJQb1FNLzc4cE42V3RKU1d5NDhvaDNV?=
 =?utf-8?B?ZHArQURlYnhnMjhDUUZ0bmdZZXRZdTlUaVRuSmNIYm95N3k1U3V2NVRMZzlw?=
 =?utf-8?B?b1RyNDJZTkJ5UWhYa3FIUVBwV3lya0JSa1pmUHROM2FRaUZ5cmViVVhUMGcx?=
 =?utf-8?B?dDRzZlhPbE9hUHJsSGFObjlmV0RWREVPSVVaeldWSkpHbFl0SU5jRE9zQmRX?=
 =?utf-8?B?eGI5UkEzc21paWdmVWJPRThzd0w5Y0l6VHZKQTZiejRzSXE4R1VEK1lLSmdZ?=
 =?utf-8?B?SCtRdWpYeUx6Z3FSYm8wVWFha2dtTEJCZStPMDh6TFJXWVhaR0dJSS85MkF2?=
 =?utf-8?B?dXVZeTdkTWZvUDhGVFZsajkvdHpRWWVsQ2xkdHVmVDhTY25tdEQzc3RiWGdh?=
 =?utf-8?B?c0tKQnhtNHV2TUZWaE52cC8yRXUvZjhOZVJqZUs5bHM4bVoxbGUwOWRURmlB?=
 =?utf-8?B?cG1BRFhIc2RlMEZpR0cxc2FzRHlXK09rVmY1UXR1bFVqeDVNRWpnNjZBZU43?=
 =?utf-8?Q?J3TIkb+6HtOR+pt8=3D?=
X-Exchange-RoutingPolicyChecked: RmqGwLxu40d6zp4CUK1Wuz5eQbU4YL3hM74B7DW3bN3HZhqsndWy1nDaRoZsqZWEiSz8kXP5BgU3pFujJG2wYj2/RvX3T5yzQCj/XJtyQHA50As3cw54CtVkVfzpn13v0e3XIDuODfPboc9p87F2TzZLglKi5hb2l41Eb1C6z6Tzeg3QQPMWOD8DJVO0xWXaR3YtUphf0iXANS0OrTeoMZTEceUG2gIUcvoW+ijioRMVBzh/eaiCcn+lNFyVU7TEnGqTl84gAzD+jinw95mY/PkFBjL5ZwUafUexPDjF0YI9P2x3NbCsDp3X1eyq58/fF8YpYbeTHw8J+l2SwbKX0w==
X-MS-Exchange-CrossTenant-Network-Message-Id: e821f993-e2ba-4195-598e-08df50e42f45
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:21:48.8854
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oLCpvXkom4tttauuSuF4kBJA2UdBm8eofyDeKSaUWr0FYsqo+/jhyRdgXWd5SfqOgXbMgoMc7O64o9B/o4IaeXGcqgYBfxQ/LvW8wiKnssI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9683
X-OriginatorOrg: intel.com

On Fri, Oct 30, 2026 at 01:06:40PM +0800, Guixiong Wei wrote:
> Reading a mapping's start, end, or page_offset attribute takes
> dax_region_rwsem while holding a kernfs active reference. When
> size_store() shrinks a device, it holds the rwsem while unregistering
> mappings. Unregistration waits in kernfs_drain() for active references
> to be released, so a concurrent attribute read can deadlock:
> 
>   Reader                         size_store()
>   kernfs_get_active()
>                                  down_write(dax_region_rwsem)
>                                  device_unregister(mapping)
>                                  kernfs_drain()
>   down_write(dax_region_rwsem)
> 
> Setting range_id to -1 before unregistering does not break the cycle
> because get_dax_range() checks it only after acquiring the rwsem.
> 
> Use down_write_trylock() and restart the read on contention. Returning
> from the show callback allows kernfs to drop the active reference, so
> mapping unregistration can finish. Keep active protection throughout
> the callback to preserve the existing teardown synchronization.
> 
> The same inversion existed with the region device lock before it was
> replaced by dax_region_rwsem, so the problem dates back to the
> introduction of mapping devices.

Hi Guixiong,

Thanks for tracking this down. The change breaks the deadlock you describe,
but I’d like to see a revision before taking it. IIUC the trylock and
syscall restart can spin whenever the global dax_region_rwsem is contended,
even during ordinary reads of unrelated mappings. AIO and io_uring can also
turn the restart into -EINTR, so contention that previously caused a read
to wait can now appear as an error.

Please look at the approach in 79c61899b5ee ("net-sysfs: remove rtnl_trylock
from device attributes")? It uses `sysfs_break_active_protection()` so the
callback can wait for the lock without blocking attribute removal. Would
that work here with the lifetime of the mapping device and its parent, and
the range_id check under the rwsem? If the callback needs to retain active
protection, please explain what it protects. Does get_dax_range() need the
write side of the rwsem?

There also seesm to be another instance of the same lock inversion-
unregister_dev_dax() holds the rwsem across device_del() and that can drain
a size, mapping, or align store that is itself waiting for the rwsem. Could
you confirm that path and say whether it can use the same fix or should be
handled in a follow-up?

Please include how you reproduced the hang and tested the fix.

-- Alison



> 
> Fixes: 0b07ce872a9e ("device-dax: introduce 'mapping' devices")
> Cc: stable@vger.kernel.org # 5.10+
> Signed-off-by: Guixiong Wei <weiguixiong@bytedance.com>
> ---
>  drivers/dax/bus.c | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
> index e40c25401cf06..823d60353fc83 100644
> --- a/drivers/dax/bus.c
> +++ b/drivers/dax/bus.c
> @@ -3,6 +3,7 @@
>  #include <linux/memremap.h>
>  #include <linux/device.h>
>  #include <linux/mutex.h>
> +#include <linux/sched/signal.h>
>  #include <linux/list.h>
>  #include <linux/slab.h>
>  #include <linux/dax.h>
> @@ -719,14 +720,17 @@ static struct dev_dax_range *get_dax_range(struct device *dev)
>  {
>  	struct dax_mapping *mapping = to_dax_mapping(dev);
>  	struct dev_dax *dev_dax = to_dev_dax(dev->parent);
> -	int rc;
>  
> -	rc = down_write_killable(&dax_region_rwsem);
> -	if (rc)
> -		return NULL;
> +	/*
> +	 * Mapping removal drains this attribute with dax_region_rwsem held.
> +	 * Restart the read on contention to release the kernfs active
> +	 * reference without waiting for the rwsem.
> +	 */
> +	if (!down_write_trylock(&dax_region_rwsem))
> +		return ERR_PTR(restart_syscall());
>  	if (mapping->range_id < 0) {
>  		up_write(&dax_region_rwsem);
> -		return NULL;
> +		return ERR_PTR(-ENXIO);
>  	}
>  
>  	return &dev_dax->ranges[mapping->range_id];
> @@ -744,8 +748,8 @@ static ssize_t start_show(struct device *dev,
>  	ssize_t rc;
>  
>  	dax_range = get_dax_range(dev);
> -	if (!dax_range)
> -		return -ENXIO;
> +	if (IS_ERR(dax_range))
> +		return PTR_ERR(dax_range);
>  	rc = sysfs_emit(buf, "%#llx\n", dax_range->range.start);
>  	put_dax_range();
>  
> @@ -760,8 +764,8 @@ static ssize_t end_show(struct device *dev,
>  	ssize_t rc;
>  
>  	dax_range = get_dax_range(dev);
> -	if (!dax_range)
> -		return -ENXIO;
> +	if (IS_ERR(dax_range))
> +		return PTR_ERR(dax_range);
>  	rc = sysfs_emit(buf, "%#llx\n", dax_range->range.end);
>  	put_dax_range();
>  
> @@ -776,8 +780,8 @@ static ssize_t pgoff_show(struct device *dev,
>  	ssize_t rc;
>  
>  	dax_range = get_dax_range(dev);
> -	if (!dax_range)
> -		return -ENXIO;
> +	if (IS_ERR(dax_range))
> +		return PTR_ERR(dax_range);
>  	rc = sysfs_emit(buf, "%#lx\n", dax_range->pgoff);
>  	put_dax_range();
>  
> -- 
> 2.55.0
> 
