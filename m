Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069607;
	b=0FmuoXETjM6iXH0Nhwewnvmnq1WB007gk9lVHHf6O/0QkWKQ99V5u5SJU8xk1GsLZtqG
	 5fWWb/UBy2NKPp0Z6OqwHtyyNIfVFbBqGdOixaCEn5k4FTuxCLi1rZHiCYIDSnZYiBtrN
	 DK/8xKuccNWV7lyOFiz7Rh0HFdRiqWgQTQAv6B1TmKT5XSWd5SYxRCV7KyLBhNwd4vR3x
	 YRkIl26cXoCIBHd0wvaUPu9amLFJLYGhMGiDldRXcwHKOgnGw9G78KEa27aIjFLuRYK07
	 krys8IdAqDbL1h71ideQoDa0qCp3oBd/OMcXmFWCS5FDwejoxvr/CyIjNPkkwjgoLoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069607;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=Pgz7u1uOgJ/JC1mnqK6yOGctHbsPf+XYWccDIOYUhlQ=;
	b=lyyuFn1nQpmWDweorfgci3vJRvtFt4+nF5Xd42pHZ4q+GToVF6NhsUD53rXBA0WbPrgw
	 QA4ea1akM9t5HwNb4Exk7JDWbz3xV0Wvlj1J8mfHgflQvueZYTKaC2F0O3/y9VhXaqfYJ
	 JRp92eKjkil6mZfTol23O/YUOCCkCgp5TADmZyaxCGGGGaU7fH0PLs8zKtzzhf5ru8043
	 mHmlOhVoD7aWtrZlyZdeE/xxhhOIYD7OcuQtIhHz4SBH2TapY0zXE3xSh+cXIh9o2Ihds
	 TCO3qWS4LkX/WjSrVk+mg6aA7wToBbcKfVKf+K2rfKyl+RQBWD4jFDTWD0WxrBcwngg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eSG3cQCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43873606A320
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 20:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43873606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eSG3cQCa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796069607; x=1827605607;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=Pgz7u1uOgJ/JC1mnqK6yOGctHbsPf+XYWccDIOYUhlQ=;
  b=eSG3cQCakj2ePCGv7k4ZrfwpLyymzrxD0ZvIj2kwydLJQ6o2c/Zjx+VR
   pQfsopwF/dZRnbrb1Gh+FkasXDet1yxA9B3Y3rKtINRK2gT9U6xBC8Nka
   Rxu/Pe5Y2QIK7YmIcpivt11RblkNlvLplg/B6gKcEFSfvKZhrrshRxGJ1
   pbm1dnVafcqjjNA1locwMMm2VGF+496O0GIIBxARMgA+rSDCr3jSdyPCk
   Ev7XfoGbkqI9BHRX8f5IaqFBXYivaSDE0pu45vJ18qcAyxcKhqzbprw7n
   0fn8zl5rAlNFMTxy01TfX6i0RT7F+18c5sRWJ/JT9oeeh/wYvhxnLiPd8
   w==;
X-CSE-ConnectionGUID: /dD/muuQTNiZn1vFGVqgvQ==
X-CSE-MsgGUID: sFJcrDRZRMyXV7NKt+Lw3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4809579"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4809579"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:13:26 -0800
X-CSE-ConnectionGUID: VSQHrwOuQA6uopNCyvJF+Q==
X-CSE-MsgGUID: ObtjRluHTim60nciNHfp7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13199051"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:13:26 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 12:13:24 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 12:13:24 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.2) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 12:13:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QhIUi38XR5Lyx6ksDYfSDo71FKOjRi2DC91PUgCd9QnpcCOZdR1bY3xZVzGJbqpKvtojhApqj4z0YgPEE6qYfUNkZviTjz3dySFJyU2Ac2dN+ZlgvyN7mOlJv+T1VHRM5lKXv52spy7JZx0PdBFqBylRzfwCFjXrEQ3F29kuXSTIBPY0vh68enFy5p9MkXuoIZ8dZwltz5jBaecNmeB4i6+Ho0yL1O+c0syHIgS4Q6HiC/e1vx/CY5sf9EeR2vIAfhkPcVtz0age58bD+KdROmFuk+KTzKJBnIuyJjMS2LlI0XFSuWghZecQLq8rYihWPBAehc0kFJsL0z4oadUWZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pgz7u1uOgJ/JC1mnqK6yOGctHbsPf+XYWccDIOYUhlQ=;
 b=Ge9uuGWe03el8FNbSzcBzjBkeSq+xOKDzybTatUaXYG7KP3jbDiknRMRg8agJuY7NAGlGNsyqBAFy0I0QW79nKpbXb9CjOdZOlz+qAfPcNQOY4WVzOGhulAoiDma11YW8osg3FOHnWqFjG48ePNcpo+7oAaFOHQMAUW8FD05FDKyRekBYgkxl5AZpeJ3QVi4ELqxubOurzlN1WRaCcN72TYszLl2Oox05QhI4p7SS8DeM6ZO/9Bj48hug/nI2heLRkvoMA1x9lzI9IhAz1k/W3R6VcOKTt4YvNccGgz0DCSPuDfTZJ88ZCvTuxFdXx2z7W1XUbLQYoh4TWuboj8uyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by PH8PR11MB9950.namprd11.prod.outlook.com (2603:10b6:510:3d7::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 20:13:21 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:13:21 +0000
Date: Mon, 30 Nov 2026 12:13:11 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Anisa Su <anisa.su887@gmail.com>
CC: <linux-cxl@vger.kernel.org>, <nvdimm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Dave Jiang <dave.jiang@intel.com>, "Jonathan
 Cameron" <jic23@kernel.org>, Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny
	<iweiny@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, Fan Ni
	<nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>, Benjamin Cheatham
	<benjamin.cheatham@amd.com>, Gregory Price <gourry@gourry.net>, Richard Cheng
	<icheng@nvidia.com>, Anisa Su <anisa.su@samsung.com>
Subject: Re: [PATCH v1 08/14] cxl/extent: Validate DC extent partition
Message-ID: <aw3Y1zVAP3Ay_ucb@aschofie-mobl2.lan>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-9-anisa.su@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261104230445.66625-9-anisa.su@samsung.com>
X-ClientProxiedBy: MW4PR04CA0365.namprd04.prod.outlook.com
 (2603:10b6:303:81::10) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|PH8PR11MB9950:EE_
X-MS-Office365-Filtering-Correlation-Id: 45c4a248-d71f-4010-307d-08df4f1e616d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|4143699003|261009223027099003|18002099003|22082099003|11063799006|10067099003|56012099006|261102123227099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: GVPMLOu8FgeH7Muc5osb4JRN+2cgmSs6hk4aBOdLe5w/xvFaiIyiAYG457gW/L9WW1a2JqSxzyZAIkM4MkX0xoVNpXZ5x14rGOby7PxQdUK9NbhpUR0xE4jnGiMRfEAo2iV8m48dDCHUllNfO1DOzRWwfwZwZNDLZP0WKxxm+WUF2PGPyMM/M4MsMExrginp8DuMAJ1rxAhW030HN2a43PEVeqv9ipqskRNpxoLPYuVqkHIsCAjFsmsprN1bOBE2ekwQNQxPtVm+Vcj3BGf/FwS5/+OKnuRBBNh4GVQgaL5Q6V5yMGVbq8PJqLScp2h3Cf1wG1pfHX4ajrjrVrb2lUvfP5Pwhi97I+VCzhkcDouui+LKlM6qOMpH5EQfzBwHk2+JQX1JZEOwNM8dpC09KM/tt1Cd4O37y7KuOD/YEsKyZ+5n9xPTocsIztJHDgeeX1WXPYrA4QuFOSFDdc0/vBnnROE+Tj9jBeIvoe7RLwNBThTfYDFdlVs1Ldr4pBDsPLK6AePgSwK9YpbmGVms7d5LirvdAs+FD/I6ftGZuToythCf9xnPaLLi7oRFdwCcBzNqdR1e6ADO+TBVav13IggCVhGPnK402nd45nLMiHjW96SZQQTqv+igh7AY66bJwirgBaoHZuX9SAJ6BYwOmuhLkU+4KIQ8v28Op8fYnAA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(261009223027099003)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261102123227099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WWNJUUVyc3FYM2R4UzZjKzU1YVNpd211K01NSWRRYXU1WDQwb2UwdHVLUDZJ?=
 =?utf-8?B?THQyT0gzMWxJUWd3d3J0a0YzMWgwRzhuWVVFVmRpZmF6OCsxTkRLN3JZM1Zn?=
 =?utf-8?B?RXlYeUtreHpSdXVFTWorNTRBdmU4NEVFNXdFU1psb1ZUQVgzQklkVnZUL2VO?=
 =?utf-8?B?bFIzaDZlWEYxU2lqTkFzVFlWY0Y0QjA0a1lWc0xHRGQ5Uzdrakw4akJTcHV2?=
 =?utf-8?B?aWpSd2w2YVFLOFZ4T2doamhDR1JSN3E1Qkx1cHQra3Z4QWxkbkREYk5mcWNw?=
 =?utf-8?B?N1hRMmkwenovdmV5Tk91Si9RekRSeEF2MU5LclhXc0pQbnFzRGVtT25QZjRS?=
 =?utf-8?B?WGJCUWRNdldRQkdlOHVTMU5qQmtiZ3dtb0hJMVJ2K3hTYjZMaFVxbWtPLzd4?=
 =?utf-8?B?TXBOUTZQSlJUbXVpS0ZwYm8wZGFJQ291YnRxd2l2TUhPYlBPUkxvUTJBbWZp?=
 =?utf-8?B?ak5OcElIL2cyS1kwWmYrb2xqVDhERXRaSnhvc0w4VEV4dWJjZmEwYllrYXZp?=
 =?utf-8?B?MSsrbHoyME1OaFlZRDJMbnRZNE82MkVJTlFHK3huSmJDZDNRd2hMMXhFSFdt?=
 =?utf-8?B?elFESU9lOXZIMEYzQnduQXdYakhIa2lwQ3F3UndvOVhhNG1EQmRQbExGa3Z3?=
 =?utf-8?B?NC9lMkZJeEllOEFsUy9QNnZJWHVsNjhrM2pUWHhyMDYzQlQyYjhSbjJLVkgw?=
 =?utf-8?B?TFN1ZkRqYWc1elM5RTBsMlk5YmhNWEtrNkFwWno0enZ2L00yYTFFNkdqZUQ5?=
 =?utf-8?B?WWxNVi9QMGRiNklyRDM2bXAvVGIrL3JLU0l6dzJFSHVZMVdrbzNwWXlrcndL?=
 =?utf-8?B?RGl1aGRTVVB5R09oUVNaYUdLY1Y3ekd6d1JHM1IzbDZDWTRTZkpZVHR4TFE3?=
 =?utf-8?B?ZG5ncER4TVpBQzNLVEJ2MEQ5bVpZTndtKzBudXJMSXg4Rk5IaC9la2VSMHVS?=
 =?utf-8?B?clAvNWxRbXhvVkJpZldkWDAxTU5paUNEYXgxYzZsQTUrRGxuN2lQTk02aWty?=
 =?utf-8?B?aVhiUUgveHJEYWpWYVVEd3JSUHB4TU9ucm5PODRFTk1lNUhCRW13MmJXZE9K?=
 =?utf-8?B?RXpmcWR6U2lPYk5rTWVzS2dCd210MS9NOEVtZlRQWjMzSlAxaVVMS3hmRisx?=
 =?utf-8?B?ektOYTlVTEpYSEo0aWUrZHBkMW1EYnYzd0pLdFUyTVV5ZTJMbkRMbXJUenBR?=
 =?utf-8?B?MW5aZ0piMkZGUzBrVEJzQ21hOVhnVjQ2eWIvUWF3eGJpQ3AzRHlCSmE3Umh2?=
 =?utf-8?B?aUtQSVM1NVBSaE1yU1B3MjcyUjFvMGRCSGxvOEF6Vm1NSVJtYUFzVDlBZnF3?=
 =?utf-8?B?MHZFdnM4THhhMlFhamcrN3o0U1hqNFdYcFBEWnhxRjBMWElOU0k4SGgrMjV1?=
 =?utf-8?B?d3Q0ZjhjcnpGY2U2L2N0aWV6OWM3RHh6ckpOczhHNVdySFZCQkJoVm00UDZ4?=
 =?utf-8?B?STBoTGRwMnZsZjlZM3k0M2FLcmw4N2NCa3Z1ckNyV3I1eXJyc3A4eGdIUjRJ?=
 =?utf-8?B?U1Bzc1dWWnJQY3kxd09vMUxnNGo0bUpYNEh6b2c0UkpMdS9VRjZiYTBVVTVF?=
 =?utf-8?B?cFVCOFFQR2xDZkpQM1BrL0tNVjhRdlQwNGUvN1Y5K1oyQ3NSL2lha1lIMDRV?=
 =?utf-8?B?cUovajR4OFhOajlhdnFGNUNJNkJoRmRFNzRQRmliTGM3dUdLN3dhVFZWWGEz?=
 =?utf-8?B?ZlU1M2JJR0MyUVhFWGdZYS85SWcyby9KVnBWTWNtLzdNeTVBNFR0SUl0b050?=
 =?utf-8?B?QXFkWTl1MkxsbWR5aDlsS3JIb2lKSk8zSDVyd2NOQ3dKcVVZM0ZlcnI0blUx?=
 =?utf-8?B?Yi8xbmVzckFFRW5lV2RYMjJzVUZZazVlWGZaUnMvZDRVS0oxcllyTis2aXk2?=
 =?utf-8?B?RFVScW1ka3ZIdDVtV1lWZlY1T2cvSGloRlYyQTdMZ3p0dUs3Y0wzbHNtQzFH?=
 =?utf-8?B?Qks4WFU2Um9iQnhjb3FXVG43VUxMczJNVzRiSXFaaUIvR3VaTENTeStJNDZz?=
 =?utf-8?B?M0xuMUJPSGgvc21IWHg1RHRKRlFRMmtRUXZLQWI5QWE4R0hkM05sMjdlRFhy?=
 =?utf-8?B?QzBTM1E3d1dXYW1ETlE4UDFFRXVuRWo4Q2x0a216OTVLeWlnU3dNT1dBc0Yy?=
 =?utf-8?B?am0xZWVPUnlSejRteS9vcXp4eUh6NGRRbTdLb0ZUdEhNSlFDZUhNN29kd1l1?=
 =?utf-8?B?aDhEcTJ6UXpacGJLcFhjS3ZJNlpZMUlOcTN1NUFVZGQ2QVBzOHloRFNjUGk5?=
 =?utf-8?B?OFRUSVl3VnVZYXNXV3dZU0tKZmIrckIxOEhrcjJnZkpSUW1wVFBsbERoVVlI?=
 =?utf-8?B?Z3NCdXZGQ0d6UnZMTzdyUzh1UzNFNUczRHkxVitjM0ZWZlpzdmprczdianJY?=
 =?utf-8?Q?EC4Gtzzef/F4US9I=3D?=
X-Exchange-RoutingPolicyChecked: Y0Cpy5pkM5BEylnsR7Sx6jdzc7/0Fz36wlwMHF9oKPn9A+8rwlseF6AlI9Qxxe2JCJzQvq0dwgnhjDdTKokoJaOYqS5aXuJI9XcUYJntNqnuB62UdeVnlNrQiXJ5jAt+Frp+IRDH2oslNcdEHWc1GAgH7avHT9eN+iNEMDt7sBYPhvB4M4nJOgLdC3BCZg06lYrA1OOHL1IWLAjSeNQkfSiu4UHIvSUrzVFBzCrZOVvRC6Bf+SMPQFDTppfX5Oi3YO4yZbR6MZ53tge8sNwDtoKfTHD0223tXcpKhsgDNEnwvmWvPctjKfChK4JN1nPpiLpkV0JY9EnuZ3n6MnHilQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 45c4a248-d71f-4010-307d-08df4f1e616d
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:13:21.4508
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9CQ2bfxQlLfOC6FTFvaOXK8lLgNBaswuspsCFuxoXZLedUGhLdoNqmfukcctS+vXwCAu/5U6Ik539lN6//idbg9gVNOZkztjEVpWT+L56hU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9950
X-OriginatorOrg: intel.com

On Thu, Nov 05, 2026 at 08:02:32AM +0900, Anisa Su wrote:
> From: Ira Weiny <iweiny@kernel.org>
> 
> Extend cxl_validate_extent() — the per-extent check of the add pipeline
> to check partition membership.
> 
> Resolves an extent's DPA to its containing DC partition.  Sharability is
> a property of the partition (part->shareable), taken from its CDAT DSMAS
> entry.
> 
> An extent from a sharable partition must carry a non-null tag, since hosts
> sharing the allocation key on that tag.  A null tag there is a device
> firmware bug; reject the extent.
> 
> A non-sharable extent must carry 0 in shared_extn_seq (CXL r4.0 Table
> 8-230); a non-zero value is rejected the same way.  The dense 0..n-1
> check for sharable groups follows in the next commit, once the whole
> tag group is collected.

"follows in the next commit" loses meaning after merged. Maybe: "The
dense 0..n-1 check for shareable groups needs the whole tag group, so it
is done at the group level."

> 
> Based on patches by John Groves.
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
>  drivers/cxl/core/core.h   | 12 +++++++
>  drivers/cxl/core/extent.c | 70 +++++++++++++++++++++++++++++++++++++++
>  2 files changed, 82 insertions(+)
> 

snip

> diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
snip

> +const struct cxl_dpa_partition *
> +cxl_extent_dc_partition(struct cxl_memdev_state *mds,
> +			struct cxl_extent *extent,
> +			struct range *ext_range)
> +{
> +	struct cxl_dev_state *cxlds = &mds->cxlds;
> +	struct device *dev = mds->cxlds.dev;


Since cxlds is right above, perhaps "struct device *dev = cxlds->dev;"


> +
> +	/*
> +	 * A device-side error could cause end < start, which range_contains()
> +	 * would treat as contained in any partition.
> +	 */
> +	if (ext_range->end < ext_range->start) {
> +		dev_err_ratelimited(dev,
> +				    "DC extent DPA %pra (%pU) has invalid length (firmware bug)\n",
> +				    ext_range, extent->uuid);
> +		return NULL;


start_dpa of 0 survives above length check and is rejected below.
Should it be rejected above as not a valid length?


> +	}
> +
> +	for (int i = 0; i < cxlds->nr_partitions; i++) {
> +		struct cxl_dpa_partition *part = &cxlds->part[i];
> +		struct range partition_range = {
> +			.start = part->res.start,
> +			.end = part->res.end,
> +		};
> +
> +		if (part->mode != CXL_PARTMODE_DYNAMIC_RAM)
> +			continue;
> +
> +		if (range_contains(&partition_range, ext_range))
> +			return part;
> +	}
> +
> +	dev_err_ratelimited(dev,
> +			    "DC extent DPA %pra (%pU) is not in a valid DC partition\n",
> +			    ext_range, extent->uuid);
> +	return NULL;
> +}
> +
>  /*
>   * Stage 1 of the add pipeline: pure, no allocation.  Resolve the extent
>   * to its region/endpoint decoder and ext_range, and verify the range
> @@ -133,6 +178,8 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
>  {
>  	u64 start_dpa = le64_to_cpu(extent->start_dpa);
>  	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
> +	struct device *dev = mds->cxlds.dev;
> +	const struct cxl_dpa_partition *part;
>  	struct cxl_endpoint_decoder *cxled;
>  	struct cxl_region *cxlr;
>  	struct range ext_range = (struct range) {
> @@ -140,6 +187,29 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
>  		.end = start_dpa + le64_to_cpu(extent->length) - 1,
>  	};
>  	struct range ed_range;
> +	uuid_t uuid;
> +
> +	import_uuid(&uuid, extent->uuid);
> +
> +	part = cxl_extent_dc_partition(mds, extent, &ext_range);
> +	if (!part)
> +		return -ENXIO;
> +	dev_dbg(dev, "DC extent DPA %pra (DCR:%pR)(%pU)\n", &ext_range,
> +		&part->res, &uuid);
> +
> +	if (part->shareable) {
> +		if (uuid_is_null(&uuid)) {


Is the partition lookup needed here?  The decoder containment check
below already implies it, since a region's decoder sits inside its
partition, and cxlds->part[cxled->part] gives the same part.


> +			dev_err_ratelimited(dev,
> +					    "DC extent DPA %pra: sharable-partition extent has null tag (firmware bug)\n",
> +					    &ext_range);
> +			return -ENXIO;
> +		}
> +	} else if (le16_to_cpu(extent->shared_extn_seq)) {
> +		dev_err_ratelimited(dev,
> +				    "DC extent DPA %pra (%pU): non-sharable partition but shared_extn_seq=%u (firmware bug)\n",
> +				    &ext_range, &uuid, le16_to_cpu(extent->shared_extn_seq));
> +		return -ENXIO;
> +	}
>  
>  	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
>  	if (!cxlr || !cxlr->cxlr_dax)
> -- 
> 2.43.0
> 
