Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072517;
	b=1Ixe1TGuXEY6w232tE2IDBQwSdQFrgz6CXFalVI1UN5m/M3z+L6TdSERaNASTO1UKd71
	 dOypvWsykaCWllOd8N9M7Eucaqqvr+VE5ONX+nUTXt2okUudGzJ+KFjoL7pWWKxqIwTiy
	 bEIstRKG4tHrvDMw0MyUrOUFHXnNffwHueWeuB3bwPr490LjW+Ql6gIZzcALA8BrLrppp
	 kEJvpLyly83HwzvLVCdWgshpAKCslToTWKXXVxodydQ4U7/lGxr7x2xk5u3tgmbyKNP7V
	 qZJ3NDQetWblmN6JST9CsIo9iTmcc/Q9rIBj/+fnsACAveCbFOxcgzDPl8rKoiQQdAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072517;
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
	bh=+kT9J9QACT+TNOMPqic4/gAnuqU9zh+GrFrgUll0xYo=;
	b=jLyz/qgbwJDDfZxSf4m8XnvGgOhVe74dk4s5LEAhKC7sChITm1rHCsg+kcF7Ys248z0w
	 Pg3J7HfWlbT4GChkuws2IeH9PYxSHtOYdlsEKKsxdI+zsrkXyOyYz2oKTaBnU2G8Mu5PD
	 xYMk9HApWsKY0YiVr1ruEyq8uWdxqvBct0c0hjX9adte4TjHscTQ/cYP6dJIsziknmRjG
	 xs1iyHnx1wxzWsQ902mhn+GAmpJNVGB6VMGYuab15OdEX5rKNxY2Js5PT0PRPQnKyXCqW
	 /WsudOMfY5vpYIE+LIdC+DnC1lg9teZnhHEUQiD/G2tWWUf0i4cZs9R1yNzcPuGrCcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Az7BAkDz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F526606A31A
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 21:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F526606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Az7BAkDz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796072517; x=1827608517;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=+kT9J9QACT+TNOMPqic4/gAnuqU9zh+GrFrgUll0xYo=;
  b=Az7BAkDz0g/K2FquqnfnJWL2wb20uOfnFYsb71eaQoITwn9TfkKMMhj0
   gIrNc9sT9wntsiablr2KpRe7UMDlqtgsxi6OeWIPOsMkYdAdGLG1KvgPH
   bCNiikp0qCiLqa3pa46J0SITRKEV1S7vPabf/UeB9wJSstz9L5sb/5p6S
   uQSaiNWTpL3knzAQ1fOMFisPgCYpV3tnhNEIV51voM2tZiw9xQ+J2uWNz
   qXQC5jalTwNhQiOP5IuJhsWtsKGzMb/SHeVI/aYabgPTUwmOJU9IUuUbc
   MYG+ouAZUM2DoF3k7H11nCsRJPiA2zfMjfbbWb7d+uH4WpsBcVV99Abgp
   g==;
X-CSE-ConnectionGUID: OfEFNZA0QyeOAh3jA4y3sA==
X-CSE-MsgGUID: 5IPE9L0qS3eJ3Fcge57UzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4829460"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4829460"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:01:56 -0800
X-CSE-ConnectionGUID: MpzppEDnQv6O5xTHyQnI1g==
X-CSE-MsgGUID: UxodYp0wR1OstVucSX5zpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13642157"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:01:56 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:01:54 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 13:01:54 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.27) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:01:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kqaU5dQnmC2p6/+EMYg6JGagU5iOlIn3zvnYKntbK7NBzXOYEpBAVujyHJ66bC02nCGG4Y7W0+fnAWiY0Wol4GRFhdfT4GdhFxPnoWQg19ejMG5OsOLTIc+TTo+QO4UbKydi505SOt7blxfWx+a0m9Yp253eTSl9H7yoSMvl+3/XP6X1yUjCWA6sMi5jK5KEFsjobK4QePeauvvkTrtCaBTV++W92Pis2mc70XtKVTwjZvWvsf659ShWi79exXWegqU6+uCE3DMQIPwLIDyuy8EZHil5GbCuZ3EpzqyBtIxuoQBYLRoUnpWkgumz1jx1+VFMTStNbE1HVfp2EhAvng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+kT9J9QACT+TNOMPqic4/gAnuqU9zh+GrFrgUll0xYo=;
 b=B0cwPGsQoKRkFNFQUdwrdn8zQWqpGVpo+rT72N24JCQqrqiGl1CYEBCkBggjXw621zBYbBobgYBbBpGy0d4HVQTeUftf+o1S7UGK/dP4aygq0tK8VDuRrSVC7N9nFGaLMxzOyYfv2HzC/maNupIM98g+oY0VQxhC2Twz5mdOzvhOtpX7aZTiGS8T12BrGEL3y4L6TVZGWfIKmC2sMk3xi6ajCKhzMV/suhs2PeNkNhLyQYbGjXg//IsddDP1KAJmPHx8MyTsTWli4m3Kp+ccu8gXY9oolaDGX40jS6v+m8QPSI3WQr/N0rswFJbKYUoIuaV5VzYq0D4F8iEUvuBU+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by SA3PR11MB9463.namprd11.prod.outlook.com (2603:10b6:806:45e::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 21:01:50 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 21:01:50 +0000
Date: Mon, 30 Nov 2026 13:01:40 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Anisa Su <anisa.su887@gmail.com>
CC: <linux-cxl@vger.kernel.org>, <nvdimm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Dave Jiang <dave.jiang@intel.com>, "Jonathan
 Cameron" <jic23@kernel.org>, Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny
	<iweiny@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, Fan Ni
	<nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>, Benjamin Cheatham
	<benjamin.cheatham@amd.com>, Gregory Price <gourry@gourry.net>, Richard Cheng
	<icheng@nvidia.com>, Anisa Su <anisa.su@samsung.com>
Subject: Re: [PATCH v1 10/14] cxl/extent: Enforce cross-region tag uniqueness
Message-ID: <aw3kND2j37PJowuI@aschofie-mobl2.lan>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-11-anisa.su@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261104230445.66625-11-anisa.su@samsung.com>
X-ClientProxiedBy: MW4PR03CA0311.namprd03.prod.outlook.com
 (2603:10b6:303:dd::16) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|SA3PR11MB9463:EE_
X-MS-Office365-Filtering-Correlation-Id: 4582c418-45b0-48d5-26da-08df4f25274e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: E8dQLZcp+YyC6gppN6uYpzVsaiuh2T2y2qOVTjnfHDMZ8jSiWPVurgi856ktlUbaLYp8CKn945rD2qx6OElmnOD/BNkIAgBpb8mNJVZIHXlXA2QRJ/ccZmgekus6rPD5iAUydd7yXLPIjDE8aQSv69mKhsLQ/dOsUXseVQPGgq3XEVlmRALYFoAGW5qW3Oz+4OzZwk0aGyZMgSo+65czc5UTRHPn5za6oRYxBL9jvRdpFN5peSBkJtqVWUZbiYPc+Zr+9j9EXTFYT0NA19NWzDgrCgxrxQE154z4CtRWMZXG3EvIr4HSwsrjIuwM5INdvLDQdivJUsag2yZRYHawBDlqmvl9GLM78HSviDIvbKF4AZHNYqVmLIOZPbv5F86QfQ+Did7ar8NqpTtyXf0BQejc6tpe4DSjuc0s9wR5sEdtpvGVYusRC8lzbfZtmDeRUVvnqggGpRsmqk1+kWgXnKKvDOn7Ds9cRoMFScllGU8Shpqpjm27tFFPa6pEcx77I43022JRa0pP7QN9S36LTOPJmxIsPdpNiYJHvdaM2A10l7D2iOLeoKuQ2Klgorq0Ze00dGvzAEeN2y52+vdJEEnXHhosj6fyhA9fCPPEurPUdPGTTAOvQjppfw95IXQJZ+ftBA8Uree6xMXg3SaIl139nl0x3QPZhoOHQ9tWuWQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TzFDbFg0TUd1ZkdlZ2U0a1pLZVpjZHJrQjVRaGhybkt0eHRRb3BvekM2N0dH?=
 =?utf-8?B?SVlwYWRPWldiNjN5cmRxbm95TmllcFlqWTlZL2p0dys0OUNpM0tpbmhnK0ZU?=
 =?utf-8?B?RGFlaHVoK3VlWVJYZHo4akRQSzY1NENlczdkWUhJdFRlRHhmK0gzQVQ5RjRw?=
 =?utf-8?B?U2hBOFhvWDdHclBDV3UrTDBldDJsYXMybms1QVhWbFJkbjlnVGNYN05vVytJ?=
 =?utf-8?B?ZU5BK2lDcGdqODBhYXgxTEZBYmVxQ21hczF3empVMXc3WVdPZlJEZ0tIZlF3?=
 =?utf-8?B?cW53cTVIUjdRb1ZSdEtIcXBKUzRNSExmSWxvQys1QzhvVXdiVzVtOHVnOVhP?=
 =?utf-8?B?amNHSVUzQlB0bWpEVWtMV2RLRGxjbE9TRFZmcUFvU05qWEtDeU1YamNYd1I0?=
 =?utf-8?B?cnpzUkNoeXM1NjNRTjc3V2sxQ0R6WFhCZW1iMzR3aXRqK1crSFMvbUFXWjR5?=
 =?utf-8?B?dkI1L3ZrMkpWK0dvcDB6a0hGVTkreVQzbzFBVjVDenFxUEU3WlVxelcxYk5S?=
 =?utf-8?B?Zy9qL1pPckp6MURsbDE2enhqR1Z3TlVJLzBuZjZaMnU0bk1vcjF0eHJ3RFdt?=
 =?utf-8?B?bjI3S0UvVkJBVGFSdGNjYVlIRHVQcVZMYnhGbmc5cmNldVVVc0V1ZW1CcTRr?=
 =?utf-8?B?aVJsTG9VbUMvbXBZMUVSYjd4cXVjRUozTncrV0JKaDFDV29hQ0NkSlpYZXpP?=
 =?utf-8?B?ejB6eS9Gb3BvOStndEVZSHAvQ1ozc2pxMWxVYm1TU3BpVzNzRk5YRzVmQlhp?=
 =?utf-8?B?OUIvRUxwVTd3QnVwUktCMm1ZRmVRdXJqS2FiOTRDZEQrS0tTTzc4eGRRR2du?=
 =?utf-8?B?SGd1Y3pKS1VVeFFsUkEvZjc3WUFpcGdKSEoyVUxQZ2ZxK2FwWjJtNk81MFk0?=
 =?utf-8?B?YmpxelRjZktJdkdPMk83RUwyNXhwOTlDVzZkV2k5N1JXRFBEV2VWYnphY1Nv?=
 =?utf-8?B?WkdGRE4wQ3VicGRSOHBNaHNSOUNmbXlWS2c0cklXaTR4Vy9QamJKTU1KbHFt?=
 =?utf-8?B?enlxMVlESXFIZjZuWFdmclpQUjJkSGltWGdibFZHNTE5emhSZkE3M1A1czdn?=
 =?utf-8?B?WXg5TkVpOGRhLzI2MFBicFNVVmtMR3VXWkNOSk1jRjFWemttT05Gbmd4aTk2?=
 =?utf-8?B?N0hvWjdHSnk1YTcwYXNFZndsSVpWQ2hJOVNhY01CQzdpWjBYVFhvOXZPcEdx?=
 =?utf-8?B?NEVuRWNZVC9ndFMwY2w4TEZHOGFidEJzbTMxRDYrb2hQaHE3WjdiSG9taEor?=
 =?utf-8?B?c2JWclArNWdWWmhqVU5QRTdUN1c1MjNndFlTSE8vckJZRVBwa1NxVi9xZmQ1?=
 =?utf-8?B?Qzlka2s4c1hTOXN4em5rMm9mZkt5bFdFQi82Vk9vQVlQWG53dlA4MkxFYnJ4?=
 =?utf-8?B?VDR4TTRqcmlCUTZTR1pHcldzU2hOeW5zRjdiT3hXcVhBdGtCdnMzUWhpeU9i?=
 =?utf-8?B?TER3ZE5vekhmcjFyMGFhUkhFdXlJZ05pc3FpVE9SK09pTWhDVXFOTGRjcXNN?=
 =?utf-8?B?eXZXTUtycW5kR2lITjI1UmRMMXlOT1JSNGFrYkltU2hhSFJxSCtpS3NvWitH?=
 =?utf-8?B?NnlZZmlPNUUzQTN0cTRwTHpaamlsSVBLQzdMWjJUQzd3WnlJUkNUcVZxaDV3?=
 =?utf-8?B?aDBWUHhsZWU3T2k4b2lIZXBzWS9Fc0lpaXFYc3NmOVM1WWNFTDlmWDRIRjRq?=
 =?utf-8?B?UEFxSit3NUNGZktsY1EvNXRyVjJjdEx2SG5XYTNmSmJlOWJ0djR1UEdGNUM1?=
 =?utf-8?B?dlNTOEdlclhvb0lGNDdaam94TGpaSU00QlZES2cyNjdsZHVZNEJVUHdpSllG?=
 =?utf-8?B?Nnp4dytSSTMwTU9ZYXRQTDd6U2s3dDAwUDJJYm1Pc21Tb1RLQXEzcU5rL2VI?=
 =?utf-8?B?WWtVZm9nejByN2syQzA0dlZGZTZNUUpBTkZaSzNiWUNpTXl5N1BUdkhEeVZ4?=
 =?utf-8?B?ZUpFNWVPeG5MVTJGMll4Mm5VSmVZSmViMlA3K0ppOENCdm9qdWo5WHVUUi8w?=
 =?utf-8?B?NlhTU1dVSVVMVGgzY3BuK0I5UGo2Q0tTaVoyME8rb0FkbzBTeHJzbFJ6Q0Jr?=
 =?utf-8?B?WWJpMlh5ckZzQjBreXhqcnE2Wm5Ga1U5ZTI2ckliYmJ5QjZBVTlDQy91K0Zv?=
 =?utf-8?B?RkYxOGNUZVE2SG92Wkpab01Qc1p5UGdtNEdrRHVKa2sybkdmbzEyeDhIdUJl?=
 =?utf-8?B?VVJaMUtXZG1LL3lDRVJ4NWdFc0VydFJEOW51T3VDZFViNEI2RG5VbGdPOGI1?=
 =?utf-8?B?dThBc3RFVVQxQW9iK09oSzUwWnJKaXRpMEdYakVzd1VFVUlpMDNLWlF0Z2w3?=
 =?utf-8?B?ZXFLUXZHVGNPZXJOZUd4WkhwMEl3cGR6WGdWNC9WWWdYYkREMGFJNzRuL25m?=
 =?utf-8?Q?GT5aI5VK/Y6RTyrg=3D?=
X-Exchange-RoutingPolicyChecked: OTUuZr92OqXHkc5IaMdiaLuud7nqbN+BhxsBqjpC429dxyIHMIuJj5lJV5GkNnQVzHHH0J95ooh82V0eNUK6VWOr7QGNktMp/Qhuab4P9dpsrWOnXC2FO/jNV6it5yae51kz/fcNmcK2kl6iX31QSiNc2BVBlEBoRLs9aIOhrrFcjrgBPdENMoxlNSseHoV9m29JOrBJRKe/wC0saHHMOacmFf/fqpJUyROJudXvbGQhdHixDvFfZ8Swfa+DU09cSn72Mf8xw0GqwInFlC7KN8VEm0U/0rdnqPsoDMh15zQRzE6e9PjdxM3So3hT5IqydhDz8dWQycOLhmef+JsfJw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4582c418-45b0-48d5-26da-08df4f25274e
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:01:50.5431
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p+FGJ0Q355xWYWkEn9l1nLhNuW6tp9uIpqaxGjGqrsgyabDHzEob9ZGo55WQflecAUrt5bjETVkQhunVHi79TNJ2PEZuFfDmLLDprSNfYtQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB9463
X-OriginatorOrg: intel.com

On Thu, Nov 05, 2026 at 08:02:34AM +0900, Anisa Su wrote:
> A tag uuid identifies one allocation across all regions and memdevs,
> but nothing checks a new group's tag against the allocations already
> live on the host: cxlr_add_extent() only compares it with the chain
> group being assembled.  The orchestrator owns tag allocation and is
> responsible for global uniqueness, but if a firmware bug or other issue
> causes a repeated tag, the kernel should also reject it.
> 
> Add a host-wide list of live tag groups with non-null uuids.  Null uuids
> are skipped because untagged extents are not associated with a single
> logical allocation.
> 
> Check the list during tag group validation and return -EEXIST if the tag
> is already live on the host via cxl_tag_already_committed().  New tags
> are inserted to the list via cxl_tag_register(), which inserts atomically
> under cxl_tag_lock.

"is already live on the host via cxl_tag_already_committed()" reads as
if the tag were live via that function.  Maybe better as ...

  Reject a group during validation if its tag is already live on the
  host.  Register a tag when its group is allocated.

snip

> diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> index 334a97ab583d..4a59db823af4 100644
> --- a/drivers/cxl/core/extent.c
> +++ b/drivers/cxl/core/extent.c
> @@ -6,6 +6,54 @@
>  
>  #include "core.h"
>  
> +/*
> + * Host-wide list of live tag groups with non-null uuids: a tag uuid
> + * identifies exactly one allocation across all regions and memdevs.
> + * The orchestrator owns tag allocation; this rejects a repeated tag
> + * from a firmware bug or other issue.  Untagged (null uuid) extents are
> + * not tracked: they are not associated with a single allocation.
> + */
> +static DEFINE_MUTEX(cxl_tag_lock);
> +static LIST_HEAD(cxl_tag_groups);
> +
> +static int cxl_tag_register(struct cxl_dc_tag_group *grp)
> +{
> +	struct cxl_dc_tag_group *g;

Everywhere else in extent.c a struct cxl_dc_tag_group pointer is called
@group. Can cxl_tag_register() and cxl_tag_unregister() use @group too?


> +
> +	if (uuid_is_null(&grp->uuid))
> +		return 0;
> +
> +	guard(mutex)(&cxl_tag_lock);
> +	list_for_each_entry(g, &cxl_tag_groups, registry_node)
> +		if (uuid_equal(&g->uuid, &grp->uuid))
> +			return -EBUSY;
> +	list_add_tail(&grp->registry_node, &cxl_tag_groups);
> +	return 0;
> +}
> +
> +static void cxl_tag_unregister(struct cxl_dc_tag_group *grp)
> +{
> +	if (uuid_is_null(&grp->uuid))
> +		return;
> +
> +	guard(mutex)(&cxl_tag_lock);
> +	list_del(&grp->registry_node);
> +}
> +
> +bool cxl_tag_already_committed(const uuid_t *tag)
> +{
> +	struct cxl_dc_tag_group *g;
> +
> +	if (uuid_is_null(tag))
> +		return false;
> +
> +	guard(mutex)(&cxl_tag_lock);
> +	list_for_each_entry(g, &cxl_tag_groups, registry_node)
> +		if (uuid_equal(&g->uuid, tag))
> +			return true;
> +	return false;
> +}


already_commited not really true. The list also holds groups still
being assembled. Wondering if this check is needed, because 
cxl_tag_register() arleady refuses dup tag under same lock.


> +
>  static struct cxl_dc_tag_group *to_dc_tag_group(struct device *dev)
>  {
>  	return container_of(dev, struct cxl_dc_tag_group, dev);
> @@ -15,6 +63,7 @@ static void dc_tag_group_release(struct device *dev)
>  {
>  	struct cxl_dc_tag_group *group = to_dc_tag_group(dev);
>  
> +	cxl_tag_unregister(group);
>  	xa_destroy(&group->dc_extents);


Should the tag be unregistered when the group is torn down, rather than
when its memory is freed? Thinking about deferred release in Patch 6.

snip
> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
snip

> @@ -1640,6 +1640,22 @@ static int cxl_validate_group(struct cxl_memdev_state *mds, const uuid_t *tag,
>  	struct device *dev = mds->cxlds.dev;
>  	struct cxl_extent_list_node *pos;
>  
> +	/*
> +	 * Cross-More-chain uniqueness.  A non-null tag seen in this group must
> +	 * not already correspond to a committed tag group anywhere on this
> +	 * host.  More=0 was supposed to close that allocation, and tag uuids
> +	 * must be unique across all regions and memdevs (the orchestrator owns
> +	 * assignment per spec).  Either constraint failing — same chain
> +	 * redelivered, or two distinct allocations colliding on the same uuid —
> +	 * is a firmware/orchestrator bug; reject the whole group.
> +	 */
> +	if (cxl_tag_already_committed(tag)) {
> +		dev_warn_ratelimited(dev,
> +				     "Tag %pUb: dropping group, tag already committed (firmware/orchestrator bug)\n",
> +				     tag);
> +		return -EEXIST;
> +	}

Does spec require a tag to be unique across all memdevs of a host?
Where is that section? If it's not 'per spec', let's say so.


> +
>  	/* Sequence-number integrity */
>  	if (cxl_check_group_seq(dev, tag, group, shareable))
>  		return -EINVAL;
> diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
> index f7d7749d704c..79f5773f8f81 100644
> --- a/drivers/cxl/cxl.h
> +++ b/drivers/cxl/cxl.h
> @@ -642,6 +642,8 @@ struct cxl_dax_region {
>   *		allocations.
>   * @nr_extents: live count of dc_extents in the group; the group is freed
>   *		when the last dc_extent device is released.
> + * @registry_node: anchor in the host-wide non-null-tag registry that
> + *		enforces tag uuid uniqueness across all regions and memdevs.
>   */
>  struct cxl_dc_tag_group {
>  	struct device dev;
> @@ -649,6 +651,7 @@ struct cxl_dc_tag_group {
>  	uuid_t uuid;
>  	struct xarray dc_extents;
>  	unsigned int nr_extents;
> +	struct list_head registry_node;
>  };
>  
>  bool is_dc_extent(struct device *dev);
> -- 
> 2.43.0
> 
