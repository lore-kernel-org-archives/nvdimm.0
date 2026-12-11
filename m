Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796955682;
	b=U5AZnWDZjkm+tzlHg/8dHLDoiXSY4d5u/NuaBt2lyOsT3MIfNrDbEkoFdDO1s3zA7leJ
	 5uIJ2Xg4MifYfJ7lhGPwY6ZIYWf0XxOxChnQyiXtmQBuxvssfd/16hdaUXXA81iSzP07E
	 xFy7Js2dGepWaUPITz0ml6vJuXuQNCUr+qb5iJB8bSciTds3dstrPme2nPsGA7cA5T//4
	 Oo36qeNfTe3Oyp4Y+l4x7t2YREUQTo01m6Y07OorqJm1BGdAgb6YaH32QTKMfcP4Emk6I
	 8tpNeZZplwdzWA10TUoCZR71vIEDUifGqL3zOPwRinouCotNnMdUBrHr0jTPQJ2yDLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955682;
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
	bh=KnlV+2t1FFyam3AbEBvDAYCXVpV163B9/dPcEoxxyD0=;
	b=piqCmVYpB+Mk4T9AYczGAXlXI/4RRP0oXGICBN2wGgiTcoN6Qo81QBGW1vvpSx0bosiF
	 pF3NdZcJb2ZDGYuQHCOIHaiuYG2KGsRMFwhLx+09PwPrSyniijAWgnIDDCfA8RScq4Rlu
	 WhzgDtjEyHnHofBGScZ4wl0d9soe3CtdklYtL+wnlO79wNWzG+BZjxddnx1cOo128Eemw
	 awRJcwobOKx+AALNrbaR0vDDouQ+AZUCXsFZlFWlT6VdFnCLzIemKZ/E4NB/sS5cgGvuq
	 XPI2exRTdYHLnehM2RgWBtgOhwM5WAfbtSHiSkxaPbS3aLtlJvOUfWGel5h/n28zYKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="VCTDmGn/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2C2606A31A
	for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 02:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VCTDmGn/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796955682; x=1828491682;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=KnlV+2t1FFyam3AbEBvDAYCXVpV163B9/dPcEoxxyD0=;
  b=VCTDmGn/WgghlpBjoNAxvoiNzrIkX862T/yUBWgPvsq7cuQYeQbyLcgi
   YO+QcLYpTi9ZEVocIwDczYA23XCOCGmsFkOqI1+yPcYThG1/aLXZdGjd8
   scPvUlf599KBkm1B+arC6pMx/k+7uvEcHqXQP3V/GTOIT5plkA4thof69
   FiGkp6iOqBkXUKdV9r9XIzjsTAJUaK/Uc6Q3pCYIb8pj7bG00fd+m8GpY
   3+YZY/NQTWy0r7VSWA/+RUjt06vmo68KfkLBAi7QlDwm7s2kaaCnhtA3y
   t8AUeRyQlHqa6se8P1EAkJ5B6i0AoJcIhCmJ68p4FuOOs4RGHUeTEPmPF
   g==;
X-CSE-ConnectionGUID: dI22CPXdRRyNhietYIj3qQ==
X-CSE-MsgGUID: qLy23EGUSvGhJbDNTdwbUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5992523"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5992523"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:21:21 -0800
X-CSE-ConnectionGUID: V/NCRF2GTNqPUH+1+ZjU/Q==
X-CSE-MsgGUID: lFV3E/d7RPqocsEmtKf3Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15540460"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:21:20 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 18:21:19 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 18:21:19 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.18)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 18:21:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kK492L/loUxqc+JdxA+8omrpLwIVCVyAb0qhQCf0hjeDIP+3SCOseLEwWJJTGzvqQhcNpSEz6zUlkM1RXmEZdbp7qjcz/LV+zce6Ib3A2QkigA6h85UVqLcmE+6NbUr/y3V1Fu00fQBmt0/4qfMx3rRga6IYwWNF+qXkjieUTp3RF5GE9iQd/cBNXlWm0i51Q5OxrI6IYFeIcXG+xcZv6L7PMiNm5DGK+13QaHbE45Lxvt4sDFODp4L8Rj/yHI6TorHAjBH1TxePJ2jgM8D5kap5TJVq5nyafZD8s+pNWogXDOIWohwo4XfGgEKjQRZMEjdU9oaYTO8hFlxakJm4Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KnlV+2t1FFyam3AbEBvDAYCXVpV163B9/dPcEoxxyD0=;
 b=LOVrTSLVdSAvO0dgnx/eg9XnagZUsAG/kF4cv6liGgb1LzHHbEM6ctlDrrB+hooWndPwF4dHJbw8HpDcNWO9MtGvAKJismEJWP1VL8e9/nh3fNJElq60yN3BU0+AhUEqf4KGOu1pZPPDn0rS3Vf1hq4xtFph5k1ixLKC0F0HExCWNoWGNgeA3mK/hTOgx1+rcu3lkObIK5xZbouprZoflR3SoAIyB4xLSW3aZmN/Ngi9Fc9G+BmRR3BeW1wUst1Eu/NDGSw/foB4aJf1PCYu2U1/3Au0qxbbgUh3tC3dMUcU+l7iQ7pCfPoLzye2LSJrcBsNX+zGI/ot7qAcOAfTjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by LV8PR11MB8485.namprd11.prod.outlook.com (2603:10b6:408:1e6::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 02:21:05 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 02:21:05 +0000
Date: Thu, 10 Dec 2026 18:21:01 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Guixiong Wei <weiguixiong@bytedance.com>
CC: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, <nvdimm@lists.linux.dev>,
	<linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH] dax/bus: avoid deadlock when reading mapping attributes
Message-ID: <axteDU9TzBawwPey@aschofie-mobl2.lan>
References: <20261030050639.3462-2-weiguixiong@bytedance.com>
 <axDSOfkSmZk6QBl8@aschofie-mobl2.lan>
 <451788d5e97cba38274e663d2b7952c593e959be.e19995c7.8d63.48de.b345.af14b396801b@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <451788d5e97cba38274e663d2b7952c593e959be.e19995c7.8d63.48de.b345.af14b396801b@bytedance.com>
X-ClientProxiedBy: MW4PR04CA0124.namprd04.prod.outlook.com
 (2603:10b6:303:84::9) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|LV8PR11MB8485:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a0fabe9-992b-4fac-216c-08df572d68ca
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261021123027099003|261028144727099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: lyeHfLWfRkULDEIpRecB2KCyD78FQn1dDjAZiyJsk4wc2Z3JdsOF4v9vsErvRVVt7JX8lbSAPZCHGK8RIbFmfzoMUylCpEgY8vNgg3NG2z/586cBK491vkfvj5/StT8iuXXKDL1iKPQp1gn5kYraf2vDAEJIw69FbANgi6F0p33D1+1njqm2CDRMIFcUV0tosWcnF5dcevvDIuu2GDmXQtcLBs+4Fb55vpAsepBngmeVXYEQqbLyNuSTMPeX4/dmn3sihLyP4rYmjtLoM5s9F6opQNNy61NCFhZVXuPLcnnpg5yGHcpUe4THjj1RGBkjpFxG/+A8+tDWUbghsOu9jTp8oZxAr/GTAEmmhqcVZMhyf1SufVzymBjGNahI10xxdHJV2GDki5CZFheWjRYHqy4wIjjUIXN4COQUvgBeg/eDaCZgLQr/F8tdkfDOCDB5yp994/NMyP9D4+9v0ZHoKVF4xXyvFEqoaU6ZZGk8EiTIVGttONYWYwnPjJ/IeSGTzFOBsFAtS9XA2OiHYA+tyj3lA0YL6Cn2wSDZkurcvN2M8mTb1tr0YpnmN/BOlAHOv00z0HhGp+eUGAfXXllR+MzmNsDF2jw2YIS74yfqaQXQv2qiSmWFLxyGeAyIz8erp4tiaEAQw9r+JhEALbGYIIZV4RMsz7IoisJyIDUp9ew=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L3A3dGNRSG9rbjdlU0lmd2NVRDd1Smd0NEdoc05jSFZXdWNuY3hScDRTWmN2?=
 =?utf-8?B?cEpmSGh0ejZVOEtNNVlaNmRrVU5kdjlYNmNtTTU1STBUQzdneXB2cVJIUGIx?=
 =?utf-8?B?cHJTWXJjcUlTL1kvRHlGRjhyL2REOGVhUlpZb2UwMWNCM3pONk1WVk51Y25s?=
 =?utf-8?B?K1JaTzBBWVVHS3VTSmlQM2YyMW5qVGEvWnMwKzljQzRKa3JqVHpDaFYrVTE0?=
 =?utf-8?B?bXJrQW9HZ3hKV0t1dldMZFFMMk1ORVNQRHh1SEdLR0NQMERGZmNOaUJoK3FJ?=
 =?utf-8?B?WEh4SDRnUXZncWRUMmRuQ1RGU2lGKzRzdDBYZzFqUlp0UXpYNGJjQ1pQdGhN?=
 =?utf-8?B?Q3ppMGtCRW9RS0htWU9yNkJMMUF1QXZXdEJITVBLU3JtSTFiZ0JvTFZ4Vk55?=
 =?utf-8?B?TFlLMC9kQ1NmRXRjS05hRlBoeDBqUlhyK0poUGhxMFVHT0pHdzJBblVxY1Ro?=
 =?utf-8?B?QXZUaW1YZmNCeVZYNHZ3aEpVVzFrR0hNaGx1QmYyYnkranlIeHFtczJXWFdq?=
 =?utf-8?B?dm1MWndrTVZxWFVSamQwTGMweWFQZExFb0RzWnNpK2g3cHBvbnpIRksyWUt0?=
 =?utf-8?B?RnVuUjUvWmxPeVBqSk4rU1dpTStSMzAxS3hQZ0hTNmZYYkhyOHYxdHQydm92?=
 =?utf-8?B?SUJ5ZWR0VmUyYkVaa1lVODFRT1ByUExWcENmTXJYRFFKQTlUdlVTcCtUSFpK?=
 =?utf-8?B?NlBFM0ZSK2htZ3lGZUNXd2tTdDRKdjF0Nm15L0F2UktjMG9hYmFmdlcwamU3?=
 =?utf-8?B?MnQrS2dmVU1RWTNhb0h0dnQ0RFY0RkFmSTkxMlUzZEljNWNPbDRPOTZGa2cr?=
 =?utf-8?B?aDFibzlPN2w3VFRxV0JRT1NmRmFqVTJKV1Vqb1VmenJ2N04wRW9qQjY1b2Y3?=
 =?utf-8?B?YytNQjVNMC9WVFF0ZDQwTEp1NCtyNXhIZmZjaGtVRWJqd00wN2FFTDl0aXdT?=
 =?utf-8?B?b1JhbDcwSjN5Q1pZVlNaejdCN3MzQ0xPSnNGVmRLQnNIYWNCSUh1azVnUzhw?=
 =?utf-8?B?STg0RVVTQXhPVW44YUJmRHJ2UXMzcHFCLzlWbkNmKzN6c0dWY1NXTUM5WGhl?=
 =?utf-8?B?RDFaTlFDb1FyeHJWT1JzTmE0d3h6SC9yOTVmVjBJL25TaldzWlVFOU0wZUJT?=
 =?utf-8?B?N2RVdm40WU1Pc3ppa2dLZzV6amE2cWtzUXpxenh3Y1JoNkVsbG5kdm1IQWlO?=
 =?utf-8?B?V09hcnVudTR5Wm02TEZYblNZVmdQb0xxSjA4SzdNS2VHTFRmY3lHWE5pbXZ0?=
 =?utf-8?B?Z1lheXE2L2FRaDNpcXR3SHVuN2tvYTI1b3UwMVNJUlhOazMrZ0JXZGd3eFA3?=
 =?utf-8?B?aXJnVGsrT3pVR3RPcDU3UlFwMlA4U2cyR0RkZ3I2eWE4MlIyMmtuc2U1c0tx?=
 =?utf-8?B?aVBzYm51aHNRWUthMzFIUkNEK1FrRnlTV09lSmhCT0tJVmVTeG1ybS9pR2FM?=
 =?utf-8?B?SU5zU1dxS3luSWFweEQzZEtNTnJGOHhhRWVhV1FtRUJJUktMK0NGTWNReVQ3?=
 =?utf-8?B?ODh2ekZTWjAzNEFGNVFZRWt6a1ByKy9wa014aUlxT2NxSForc3FEaFJBSzF1?=
 =?utf-8?B?S0VlNytrNHM1YUNlSzJNc3E3Q0kydmozTGxVejFxdkxYUlhvV1VGWENnOElX?=
 =?utf-8?B?amY3d2RORElLamlybkg5VkhUMUxZdXkwR0kvZ3BKaEo3ZjduQWo4SGpFdGcz?=
 =?utf-8?B?RVcyTDVLcitpT3lJNktsL2pHNUFaQjRtVFdheHRNRXNqZDB3MGVhU3pqa1hE?=
 =?utf-8?B?K3YxclR3U3I2SUdyb3dUQW56V3FLd3ZGQnp2NkladE1tbklJNVliYzIrbVFU?=
 =?utf-8?B?aENPR3pzK0kwY29SQ0NxVDR3cE9HbEhtRkpBNzV3bDl6UzhtZ2F0aGlHWUJF?=
 =?utf-8?B?YWYzRDFwcFJCZDlzUnB0MHpPN2ZPQXRkY2VTUWRtSDJ5UlNMVkYxOUhzR2ZF?=
 =?utf-8?B?SDJEY09oZjZNR2ZzclFIRzZwUjNETU05Sk5xMFVxczNKSTYwbmY4MGthUFhj?=
 =?utf-8?B?L2dFRGhuNUgvWUdaQzYyRFBCVGFqS2ZudnlEbjdrS2E3VEtmYVpweTUvU2xT?=
 =?utf-8?B?MFQ4Rmk4VlRGc3FPZkt3Ylc2K1lIYmg4akR3bXdha21rdm55ekp6NVY5cXBk?=
 =?utf-8?B?c04raGJLbm5FOUYyQzk3Mnd5M1YxOU4vUis2dkY2WHJuVVdMUDlJNnlYMTRo?=
 =?utf-8?B?WHRDVHFYWjFuc3pUMFkxMVJqR2p3bWlvNDlSam1iS0dBR2J6Z2VVZkZoemEy?=
 =?utf-8?B?ZU1GVGRKQzdua1pDK2lDNStPdUlic3FQUVVMNGdzaDJQcWlLZHBRajhNZXc5?=
 =?utf-8?B?SnNZdTd0RXVGQlFHcFpzclR2RVpjQjB4UHNyMnR3YjBlRGxscXBXSFNXVzVL?=
 =?utf-8?Q?gqMGyIhGG9NLgQbs=3D?=
X-Exchange-RoutingPolicyChecked: L3MoWLIe37jP4Hp9XU2c1kjEzdhI6IuUO8VTlrdyQ3HSCuCX1BhYOQcxXSVyWh3BNZDEW5kiu89iQgd6xTkNiZUMVhJbXxQ7ly7bOD2tny3koRqMTUHvzr7NXhG5sjcLqP108MZy1qjdQCel73XNUC8td6XWkLQju7hMOdiq/Nnr/m4Z21f4pLlg3GaTFlsLyLxNEQFAWbKQzSODNlVphnJDyNFZKTiiSYzeLmk2GYBFUqoUCDcFmUULyMBgMNII4w5xPHWFtarJMGmAjbqZr4SgkYQtjP/5zG2z9zKoPj5ljJoblLNFfBR5TfjmGfbPE2oxjaId+fE0eg0lIo+/Ig==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a0fabe9-992b-4fac-216c-08df572d68ca
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 02:21:05.5474
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cKKGe4oz3uLPA/n6Le4o1ntl/u9YaR50qvV++5Zw2vX4gWVsWd7hYkrK2FVxRzKXSH9muEabv1sI9fwsiUFkcqJpxNrw/oZxFW3UkHy1M8o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8485
X-OriginatorOrg: intel.com

On Sun, Dec 06, 2026 at 11:02:39PM +0800, Guixiong Wei wrote:
> 
> > From: "Alison Schofield"<alison.schofield@intel.com>
> > Date:  Thu, Dec 3, 2026, 10:22
> > Subject:  Re: [PATCH] dax/bus: avoid deadlock when reading mapping attributes
> > To: "Guixiong Wei"<weiguixiong@bytedance.com>
> > Cc: "Dan Williams"<djbw@kernel.org>, "Vishal Verma"<vishal.l.verma@intel.com>, "Dave Jiang"<dave.jiang@intel.com>, <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
> > On Fri, Oct 30, 2026 at 01:06:40PM +0800, Guixiong Wei wrote:
> > > Reading a mapping's start, end, or page_offset attribute takes
> > > dax_region_rwsem while holding a kernfs active reference. When
> > > size_store() shrinks a device, it holds the rwsem while unregistering
> > > mappings. Unregistration waits in kernfs_drain() for active references
> > > to be released, so a concurrent attribute read can deadlock:
> > > 
> > >   Reader                         size_store()
> > >   kernfs_get_active()
> > >                                  down_write(dax_region_rwsem)
> > >                                  device_unregister(mapping)
> > >                                  kernfs_drain()
> > >   down_write(dax_region_rwsem)
> > > 
> > > Setting range_id to -1 before unregistering does not break the cycle
> > > because get_dax_range() checks it only after acquiring the rwsem.
> > > 
> > > Use down_write_trylock() and restart the read on contention. Returning
> > > from the show callback allows kernfs to drop the active reference, so
> > > mapping unregistration can finish. Keep active protection throughout
> > > the callback to preserve the existing teardown synchronization.
> > > 
> > > The same inversion existed with the region device lock before it was
> > > replaced by dax_region_rwsem, so the problem dates back to the
> > > introduction of mapping devices.
> > 
> > Hi Guixiong,
> > 
> > Thanks for tracking this down. The change breaks the deadlock you describe,
> > but I’d like to see a revision before taking it. IIUC the trylock and
> > syscall restart can spin whenever the global dax_region_rwsem is contended,
> > even during ordinary reads of unrelated mappings. AIO and io_uring can also
> > turn the restart into -EINTR, so contention that previously caused a read
> > to wait can now appear as an error.
> 
> Agreed. I will drop the trylock and restart_syscall().
> > 
> > Please look at the approach in 79c61899b5ee ("net-sysfs: remove rtnl_trylock
> > from device attributes")? It uses `sysfs_break_active_protection()` so the
> > callback can wait for the lock without blocking attribute removal. Would
> > that work here with the lifetime of the mapping device and its parent, and
> > the range_id check under the rwsem? If the callback needs to retain active
> > protection, please explain what it protects. Does get_dax_range() need the
> > write side of the rwsem?
> Yes. get_device() on the mapping while the kernfs active reference is
> still held, then break that reference, then take dax_region_rwsem for
> read. The read side is enough. range_id is checked under the rwsem,
> and the range fields are copied out before it is dropped. range_id < 0
> returns -ENXIO, the existing error from get_dax_range().
> 
> The extra device reference keeps the mapping, and the mapping's
> reference to its parent dev_dax, alive across put_device() in
> unregister_dax_mapping(). That reference is dropped after the rwsem.
> The callback does not need to keep the kernfs active reference.
> 
> > 
> > There also seesm to be another instance of the same lock inversion-
> > unregister_dev_dax() holds the rwsem across device_del() and that can drain
> > a size, mapping, or align store that is itself waiting for the rwsem. Could
> > you confirm that path and say whether it can use the same fix or should be
> > handled in a follow-up?
> Confirmed. device_del() drains those stores while dax_region_rwsem is
> held, and the stores are waiting for that rwsem. The same sequence
> applies there: pin the dev_dax, break active protection, then take
> the rwsem. I would handle that as a follow-up. Please say if you want
> it in this patch.

Hi Guixiong,

Please include the unregister_dev_dax() case in v2. Since both paths hit the
same lock inversion and use the same fix, I’d prefer to review them together.

Please describe both paths in the commit log and explain how the size, mapping,
and align stores handle the device being removed before they acquire dax_region_rwsem.

If that turns out to require a different fix or a separate change in behavior,
got ahead and split it into its own patch in the same series.

Thanks,
Alison








> 
> > 
> > Please include how you reproduced the hang and tested the fix.
> 
>   daxctl reconfigure-device --mode=devdax --force dax0.0
>   daxctl disable-device dax0.0
>   daxctl reconfigure-device dax0.0 -s 1G
> 
> Readers looped on mapping0/{start,end,page_offset}, which is what
> daxctl list -M reads. size_store() returns -EBUSY while device_dax is
> bound, so the device was disabled first. This then hung:
> 
>   daxctl reconfigure-device dax0.0 -s 0
> 
>   daxctl:  size_store -> devm_release_action -> device_unregister
>            -> kernfs_drain
>   readers: start_show / end_show / pgoff_show -> device lock
> 
> Thanks,
> Guixiong
