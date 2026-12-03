Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796267343;
	b=LFPl1Hz5TRaQIiJiJ5q7s3ImeC+4h1fOKcRYZvkYQi9AigFCtjlMUhxQ+opxCIU9rcOz
	 7nidEz8bQ9m95A9RffwAOHFW1/nP2ycg1KsJ7ugdSsU9kXn40W7biPVuW3aeeyls0m0J9
	 ucJpfuHEb6X4GaDAuMuB19sTlWiS2aVlcqR/uJ5EdENMWxoPoWI9YnNhG4TIUtpCdNQx7
	 G8FEp3nRxZKYtD5RdiNMgWQtxB+I3BaJ7icy8hOnnEa2mSin/I3FFjDDJB4jS0uA1Z1SV
	 JXRaloxrae1s3SZ6DeS3YqleKQPQWrmBgjfVpd8GmLb8pmt1aUICBPD7UaLoMA0wY9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267343;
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
	bh=6EuukB02AF6tLi2xrVwb/1NaF+j6T8XydIuycXeLuFo=;
	b=5ZVxc9H/uDtHtwHMXvTl/QO0+ORpq0aqv6I8Qre4CV6CJbyMgq0vp1tmz8TuCVPdpIk+
	 fp8X6ZLSy/1i8GyEet95IxlUYO3J2nPvQlIdUyGA6vXBiCLDoi8CI+XFhANj05IBzfGxZ
	 BBVPRYpg5LJz1YTE8CXW42Q9lk5nuLAqJYu2fZYnSEzL9poTraw0qPiC+XggpDbhikGYK
	 jVmLSyoTzR0ndEO1EVniRsckDMSfCpLro8p6jBcEQqNzSJMeOPgC377LG4Jo4jGx8eioc
	 KZbiTZa6/Jefqky6TeFyS5U6DkGyZyqj9VWc0ny+HlO2SlezH50iHjTYGrWb1yOH3nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AigKv7jH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170D8606A68F
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 03:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170D8606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AigKv7jH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796267343; x=1827803343;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=6EuukB02AF6tLi2xrVwb/1NaF+j6T8XydIuycXeLuFo=;
  b=AigKv7jHI2y3quwSSd0uvsp56dozmt7PavUZggjvIOiJZmDSpFrGr6EQ
   5jtVnoPJ10riS3T7Gj3tuuZeYGSYuzA5noPPfbsFSyi8PPsa6BoOg1ige
   75nyrEt+h44l7PobQK554UD3HEKo7MV7TdfyoY9lfZgVU9Riqa8kAam3E
   m+GYkQ4Uu9Opr6z3UoQcvKpVvXrt0vs0kfxQMJuGqpdFBDhqt75pme/5N
   oe7g798CFlTi2n5vc2CQU2I1eXfsWWRiXetzlkWkRyCavjJEk2fDFkcjV
   vYk34zd8S+lxODihjwPZ8ClYn1LL3XhQ3yNjcCw1KMvtv6a+QwJ/ghuXC
   w==;
X-CSE-ConnectionGUID: rSasiT3TRcWVmhL3uEd08Q==
X-CSE-MsgGUID: q4y44VWQQg6VHg7Gp1FdZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5229152"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5229152"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 19:09:03 -0800
X-CSE-ConnectionGUID: iMZKgvTLTJCYSeOUgmgLbw==
X-CSE-MsgGUID: nFOoHD1kRwm4PHJCUKZ+Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13516059"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 19:09:02 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:09:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:09:01 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.6) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:09:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XDsjpZLMrHTvb4e+TqhKNFgZrKedAzlnmRlG7ENBo9iLqN6TLvhfg5gG3mlg+DV3pt2CIIYzSW6Tdtn/b50krzMWyZ8HHid5ogNzYeJF4TnNd9H3Mpz65JS5ZTOJKkXnK7vcPicwgHoqs9TbooGIuxTeiwQ1741ZU4d+hxuplPkIzCStRYZHRMxQUZFHQPgklj5GZsKODNIgsCmFr8FWCfom8ajVTzFSKKLIaDG7etHRZeJwg3p7SDjtFb3OZZEz9FBV8e964xzUtK+arru7TdRVqkep6TcAlzSOvQI723tWqGEylTppzNtrnb5iIlb/d2Nvrn1VECh1zO1vNYJMEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6EuukB02AF6tLi2xrVwb/1NaF+j6T8XydIuycXeLuFo=;
 b=kA7n0zE/yIdVfV9R4eMc6F9a6gSEiJqDbZJuTl6oRRFaAdQLO51u6B4Yte0Ao/PQEgB2mC5j9q706APhdC6ijmipCjDW779rD2EJpqYe+taTOAKwsN3ioB8wL23dQGc9wLA4TzQeXMu05K3vL6koa6v/ScV72LkB9inxkWb24R260GrP5nBZpl+/FzA4bbHVUrLTqx+2vD2T5v4xtgPhk5I65MRgGhaffdeNVp0wgDDlhFgYDtTsa/pzwL9OtkJisDzNeyCiy/+DfOeh35THVEd3jkCDu3K09euOR+kz5R0OaG9Qj320sO4f7WfGTQYQdm77rwCgO34G75CueXEjrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA4PR11MB8891.namprd11.prod.outlook.com (2603:10b6:208:56d::20)
 by IA0PR11MB7881.namprd11.prod.outlook.com (2603:10b6:208:40b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Thu, 3 Dec
 2026 03:08:56 +0000
Received: from IA4PR11MB8891.namprd11.prod.outlook.com
 ([fe80::1128:c90e:54:e8f1]) by IA4PR11MB8891.namprd11.prod.outlook.com
 ([fe80::1128:c90e:54:e8f1%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:08:56 +0000
Date: Wed, 2 Dec 2026 19:08:46 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: YeeLi <seven.yi.lee@gmail.com>
CC: <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>
Subject: Re: [ndctl PATCH] cxl/filter: reject trailing characters in
 identifiers
Message-ID: <axDdPlR-tdbBPURK@aschofie-mobl2.lan>
References: <20261123024325.2321309-1-seven.yi.lee@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123024325.2321309-1-seven.yi.lee@gmail.com>
X-ClientProxiedBy: MW4PR04CA0066.namprd04.prod.outlook.com
 (2603:10b6:303:6b::11) To IA4PR11MB8891.namprd11.prod.outlook.com
 (2603:10b6:208:56d::20)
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
X-MS-TrafficTypeDiagnostic: IA4PR11MB8891:EE_|IA0PR11MB7881:EE_
X-MS-Office365-Filtering-Correlation-Id: 4dd2f480-362e-4b92-0771-08df50eac46d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|11063799006|10067099003|5023799004|56012099006|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261028144727099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: GXT1fEI78vjzvQNfHn46eAvFNiqGjA9AAB8YDBxrIwx2w6ZpzJGrWkIB9IWs9RmDbhNNnpnH9UDyjySyx5ZRiFQpldMJz0DJBD7XE86zM3r8AaURuGVTVrOjvjF1ujGN36yb/nsLhtQDJiSe/B38oSRNyARmQjwqx5HY8NXDWf9sEiQFP7lLsquZT+z7t1qjpjR5trVo1N1G4DmutiWRb2mQnKg22BARUnSn/BMZpOSm0kaGOMjIb7pLvK5SwNjoPs3gP5Elw3soYKf7lYYjGE5LbITDVvFdjPfj3BDK3OtnNmpfPDYmTzEuDJrzTyn9PKTCRiBhpvUiGB4xIeBKKpUbyXU8Zrru6ew6Ty1a+y2UVZeFpqfcIZU11ffVm09OGNscUkEX3phcPzs3zp0hPWkhZw36awpMBoZLnCQBoeu3+sxz5wCVP8EYpz6hi19wllvJfb+cTTQWj1Iz3xWwgUo511HxzANfJPLk8gM+XRXcxwBV2m7IHRXLC3XvhoPdbNkOdkW5IgEv10qJI23QxP5kLQNKAyFiq2fMzIUfD6z2ezwIvMm3fwa5gF43FWpYN/aTwiM5O77kd8YbKG7VrxsIkBNgJVL6RtIujFHyW5pNrIWDQrX87Ocrbo3fTnjYzlwG2DgDu9L4Pgr1169KUAAK5FVjYZKp7Kyd3e/U/+o=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR11MB8891.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(11063799006)(10067099003)(5023799004)(56012099006)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1U3I5avibX81IPxoSmS2G3H4ix2sKEpyxpq4U9ms0wDvuaDsNky82dJ0Y1U+?=
 =?us-ascii?Q?6TZ+mFhzcekCNLDB6z93sISzMMQ96e3pLGXyW+gqv7P4YQ/Lndo04liT9Ghy?=
 =?us-ascii?Q?kroZTOxfb+01aBtjRrK4knYeSmrGN4VAdPW6zIKwFvbb+dSGpv4zOyqIHJag?=
 =?us-ascii?Q?th18j+zu72RZi74kl06IQazfoVgIhW5txGGJHP5pjWrLm68Kv980zD0gAfg9?=
 =?us-ascii?Q?qG4Ib1XyFXSfW1EoplyVwTN237a+qFuAkqSlPt9wDzGVW9v/HJQ8JfFZ6UsT?=
 =?us-ascii?Q?iiuMx3NWLxu0wxpLSBv7v0HYJuB+4h9m8AEc6/nnMHw4/GJhbgrQbnV5SVBY?=
 =?us-ascii?Q?+g9GRruQ8mmqhQgJxZ1I7tuowDXm0eH5DyoQj1rD1l1H32dxsa8x/fWLUyt9?=
 =?us-ascii?Q?ODZ0mDlrNEUUWNg6g28Dazl/gyeQ3d2BGSwfuyr3cKXB0vDDLh2wGIFcRwYs?=
 =?us-ascii?Q?CLg65dPXwPRME5PV2nPhx8gEnaNGucmXpfxG1FwuiI6UVAHGUHTQKiARVsg+?=
 =?us-ascii?Q?D1B7hKmyGn/i3HWMh+ZzA0zdbKG4hEoGZSJyD91S9y2B7I49CqP6skday3kT?=
 =?us-ascii?Q?9KIBrqZIwrBT9Pt1cpIiaVLK1EzfHpgvwOU9uzp3RJD/S4Wy5mtDklHMHCil?=
 =?us-ascii?Q?iap4TJLgsUd0cfuaF32N2lNCY55t0BgrdllzV23A5tD3dNvDB0+lQ3v4/YoH?=
 =?us-ascii?Q?gnLNNnQHG2DTD+/Lsi1XQFP8rCPrqo+3GqhQx1rrseqdVMMDDRnYMcBeQMIV?=
 =?us-ascii?Q?+TnOJHfnUgwWPPyocZjWWtzepbaS2j+L4R6mM4ewSKsAFz/2kWVaT3XBHYa2?=
 =?us-ascii?Q?sTOvGM3GL57gK+M4ldWofA9SClPhVc4NJQAFA1+IF9acQVweUD7OnVQ+scns?=
 =?us-ascii?Q?vAkMl1CTYrdME8SU9Nt4b+uDlIz2L7vlAgkGwnyf7cST+nciGUtZMLQexP8i?=
 =?us-ascii?Q?clmJvRajKfMtlzOqwJq3lDc1v8XFujNm9RTnCbVSZFLlxvRAWLz1xD9H5ndo?=
 =?us-ascii?Q?S2nroZuTeFK5elfDDjLYEms9y1WvyIJRAFp6vudw1RhrETB686T8N0pZrBW5?=
 =?us-ascii?Q?LmQ7M5u7lRDltxOY+75UZYuXKB2fMduJYqKl6PU/aqC3w18/wV/qPAQuEL0T?=
 =?us-ascii?Q?nSyBbdV7UgHACsrdhZfiUoT7nuRozLJcJqWBVYOSwetYcFsu4ckh5O5vpIgX?=
 =?us-ascii?Q?1K9Nfblas/IpmZ/5rYune1NgPfCSkoFAT2PScLhmD+vQaxCD87AHRqi4crOt?=
 =?us-ascii?Q?cNi1X3kyza1KtOeJSEXaQ7ffGJmHxyDraRp0JxxUHEBNCufNk0gACakNdaGx?=
 =?us-ascii?Q?7xEMK2f+9DQmCSKBeTGWV0jRw75b64OtOFdAQQrl1VjCmZWyXTQDWKEkok32?=
 =?us-ascii?Q?outdxWGxasOZgknNuOwlQzCdpPG/M3yzCu/k1i6sO7UNFCtdJo1u1a42B3Ad?=
 =?us-ascii?Q?SRmbCLkCBeb4n9NGBOdzCywvg0ChVY+w5Bh42CTD4o30Sk5urLlvKoLDBoq1?=
 =?us-ascii?Q?OcIualZ11ADbjsHWCGyjCQ/yoFXh5mTO9NWv5L+thRtPR1Sxyb6rkmelUMdJ?=
 =?us-ascii?Q?mJPM/o7Quv/E3WT3wQipOtvYGaJojECTSdhB28HHrisaIgMH98JQ1twlMAl1?=
 =?us-ascii?Q?HAgWpArI7QLSlZzWc2ZiRTre1efht4qbPAq9b7BU+B+i76Qlkc4tck42fnj2?=
 =?us-ascii?Q?VNN1AyjwEEBJWuQ6jjc9jYYvdomS5Z8jpqHIjJjIf8PY/35N3Q4p+w4+ekzi?=
 =?us-ascii?Q?Le3CeilBY1sWrqUmU/QpKUD3GlSY0Js=3D?=
X-Exchange-RoutingPolicyChecked: jEFN+3KBpsCNuh2MEwRmNhXffhSoVIfTNb/nfhixdjEpJFTi205uVbzZNcTaJAJ07aNvHAz0lJ2Iu9m+y8WHt9cdlAfNiR44U09FUpO0oJux6ISAMSNISE/t17w7Hc7Z1d6ZtHk9UtwCjrtam6xGL7Rx7iycjanidC32HZYWDt4OwoNFdyVjn1ECftQpA/uA9wz+6OjiAl4DE/6ba3j3vz1yy9FyY+qTNAELi4YtrN99m88DJ7kf7ZS/tOuEkc1dSYg00Z5rtlLlZhGQDIP0WN0V0QtEey8aHusUKFSu9rQI9aWHiPa9MzkfvuexvHGccpfW1k+/Bm0w7tChi+Gomg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4dd2f480-362e-4b92-0771-08df50eac46d
X-MS-Exchange-CrossTenant-AuthSource: IA4PR11MB8891.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:08:56.1237
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iIyTh88w5S4jPoeVV/SUISyZMqnGW4MXMGMfFxNsc0LrIHUQm1O0M9fA23Fm8Jjg+f66RNtBMfZSOasHCrr3SVLjnh5J3+GjQ/JP+lgzAYI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7881
X-OriginatorOrg: intel.com

On Mon, Nov 23, 2026 at 10:43:25AM +0800, YeeLi wrote:
> From: yeeli <seven.yi.lee@gmail.com>
> 
> The CXL filter helpers parse identifiers with sscanf("%d") and
> prefixed variants such as "mem%d".  These conversions stop at the
> first non-digit, so a malformed identifier such as "0abc" or
> "mem0abc" still matches object 0.
> 
Hi Yeeli,

Thanks for catching this! Tightening the numeric match makes sense.
Please preserve the existing list behavior when revising. The
details are below.

> Reproduce on a system with CXL memdevs and regions:
> 
>     cxl list -M -m 0abc        # matches mem0
>     cxl list -R -r region0abc  # matches region0
> 
> A typo in a destructive command such as
> "cxl disable-memdev -m mem0abc" can therefore operate on mem0
> instead of failing.

Please use "cxl disable-memdev mem0abc". The identifiers are positional
for disable-memdev. With this patch, the command reports
"no memdev matches mem0abc" and still exits 0. Please describe the
change as leaving mem0 alone and keep the exit status clear.

Please also describe the impact on valid PCI host identifiers. For
example, "cxl list -M -m 0000:35:00.0" can also select mem0 because
the numeric conversion reads the leading zeros as ID 0. The same
extra match can affect disable-memdev when given that host identifier.
For port filters, a BDF can similarly match root0 and pull in its
descendants in the default ancestry mode. The stricter numeric
match leaves the intended host-name match in place.

> 
> Require the whole token to be consumed by adding a trailing %c and
> checking that the conversion returns only the expected fields.
> 
> Tested by building cxl locally and on the target test system.  Valid
> forms (numeric ids, devnames, host names, "all" and lists) still
> match, while "0abc", "mem0abc", "region0abc", "0x0" and "0.0" now
> match nothing.  The same matrix passes for the memdev, bus, port,
> endpoint, decoder and region filters.


Please say which inputs you tested against which filters. For decoders,
"0.0" is valid and still matches decoder0.0, and "0abc" already failed
to match. Please include a decoder-specific trailing-character case
such as "decoder0.0abc". Please also verify that a PCI host selector
matches its intended device without also selecting ID 0 by number.

> 
> AI disclosure: the analysis, reproducer and initial fix were produced
> with an AI coding assistant (DeepSeek V4.1 Flash, OpenCode).  The
> submitter reviewed and verified the change and added the sign-off.
> 
> Signed-off-by: yeeli <seven.yi.lee@gmail.com>
> ---
>  cxl/filter.c | 30 ++++++++++++++++++------------
>  1 file changed, 18 insertions(+), 12 deletions(-)
> 
> diff --git a/cxl/filter.c b/cxl/filter.c
> index 5d634d3..bff4409 100644
> --- a/cxl/filter.c
> +++ b/cxl/filter.c
> @@ -53,6 +53,7 @@ struct cxl_endpoint *util_cxl_endpoint_filter(struct cxl_endpoint *endpoint,
>  	char *ident, *save;
>  	const char *arg;
>  	int endpoint_id;
> +	char c;
>  
>  	if (!__ident)
>  		return endpoint;
> @@ -66,8 +67,8 @@ struct cxl_endpoint *util_cxl_endpoint_filter(struct cxl_endpoint *endpoint,
>  		if (strcmp(arg, "all") == 0)
>  			break;
>  
> -		if ((sscanf(arg, "%d", &endpoint_id) == 1 ||
> -		     sscanf(arg, "endpoint%d", &endpoint_id) == 1) &&
> +		if ((sscanf(arg, "%d%c", &endpoint_id, &c) == 1 ||
> +		     sscanf(arg, "endpoint%d%c", &endpoint_id, &c) == 1) &&
>  		    cxl_endpoint_get_id(endpoint) == endpoint_id)
>  			break;
>  
> @@ -90,6 +91,7 @@ static struct cxl_port *__util_cxl_port_filter(struct cxl_port *port,
>  	char *ident, *save;
>  	const char *arg;
>  	int port_id;
> +	char c;
>  
>  	if (!__ident)
>  		return port;
> @@ -112,8 +114,8 @@ static struct cxl_port *__util_cxl_port_filter(struct cxl_port *port,
>  		if (strcmp(arg, "endpoint") == 0 && cxl_port_is_endpoint(port))
>  			break;
>  
> -		if ((sscanf(arg, "%d", &port_id) == 1 ||
> -		     sscanf(arg, "port%d", &port_id) == 1) &&
> +		if ((sscanf(arg, "%d%c", &port_id, &c) == 1 ||
> +		     sscanf(arg, "port%d%c", &port_id, &c) == 1) &&
>  		    cxl_port_get_id(port) == port_id)
>  			break;

Please handle commas and spaces as list separators before tightening the
match. For "mem0, mem1", which_sep() chooses space, leaving "mem0," and
"mem1". The old numeric conversion happened to accept "mem0,", so both
memdevs were selected. With this change, list shows only mem1 and
disable-memdev acts only on mem1. The action path reports an unmatched
selector only if the whole argument matches nothing, so users get no
indication that mem0 was skipped.

Please preserve both matches in this revision and check the other filters
that use the same separator logic. Include comma-only, space-only, and
comma-plus-space lists in the test results. A read-only list check can
verify that both devices are selected.

-- Alison




>  
> @@ -213,6 +215,7 @@ struct cxl_bus *util_cxl_bus_filter(struct cxl_bus *bus, const char *__ident)
>  	char *ident, *save;
>  	const char *arg;
>  	int bus_id;
> +	char c;
>  
>  	if (!__ident)
>  		return bus;
> @@ -226,8 +229,8 @@ struct cxl_bus *util_cxl_bus_filter(struct cxl_bus *bus, const char *__ident)
>  		if (strcmp(arg, "all") == 0)
>  			break;
>  
> -		if ((sscanf(arg, "%d", &bus_id) == 1 ||
> -		     sscanf(arg, "root%d", &bus_id) == 1) &&
> +		if ((sscanf(arg, "%d%c", &bus_id, &c) == 1 ||
> +		     sscanf(arg, "root%d%c", &bus_id, &c) == 1) &&
>  		    cxl_bus_get_id(bus) == bus_id)
>  			break;
>  
> @@ -334,6 +337,7 @@ struct cxl_memdev *util_cxl_memdev_filter(struct cxl_memdev *memdev,
>  	char *ident, *save;
>  	const char *name;
>  	int memdev_id;
> +	char c;
>  
>  	if (!__ident)
>  		return util_cxl_memdev_serial_filter(memdev, serials);
> @@ -347,8 +351,8 @@ struct cxl_memdev *util_cxl_memdev_filter(struct cxl_memdev *memdev,
>  		if (strcmp(name, "all") == 0)
>  			break;
>  
> -		if ((sscanf(name, "%d", &memdev_id) == 1 ||
> -		     sscanf(name, "mem%d", &memdev_id) == 1) &&
> +		if ((sscanf(name, "%d%c", &memdev_id, &c) == 1 ||
> +		     sscanf(name, "mem%d%c", &memdev_id, &c) == 1) &&
>  		    cxl_memdev_get_id(memdev) == memdev_id)
>  			break;
>  
> @@ -432,6 +436,7 @@ struct cxl_decoder *util_cxl_decoder_filter(struct cxl_decoder *decoder,
>  	int pid, did;
>  	char *ident, *save;
>  	const char *name;
> +	char c;
>  
>  	if (!__ident)
>  		return decoder;
> @@ -452,8 +457,8 @@ struct cxl_decoder *util_cxl_decoder_filter(struct cxl_decoder *decoder,
>  		if (strcmp(name, "endpoint") == 0 && cxl_port_is_endpoint(port))
>  			break;
>  
> -		if ((sscanf(name, "%d.%d", &pid, &did) == 2 ||
> -		     sscanf(name, "decoder%d.%d", &pid, &did) == 2) &&
> +		if ((sscanf(name, "%d.%d%c", &pid, &did, &c) == 2 ||
> +		     sscanf(name, "decoder%d.%d%c", &pid, &did, &c) == 2) &&
>  		    cxl_port_get_id(port) == pid &&
>  		    cxl_decoder_get_id(decoder) == did)
>  			break;
> @@ -668,6 +673,7 @@ struct cxl_region *util_cxl_region_filter(struct cxl_region *region,
>  	char *ident, *save;
>  	const char *name;
>  	int id;
> +	char c;
>  
>  	if (!__ident)
>  		return region;
> @@ -681,8 +687,8 @@ struct cxl_region *util_cxl_region_filter(struct cxl_region *region,
>  		if (strcmp(name, "all") == 0)
>  			break;
>  
> -		if ((sscanf(name, "%d", &id) == 1 ||
> -		     sscanf(name, "region%d", &id) == 1) &&
> +		if ((sscanf(name, "%d%c", &id, &c) == 1 ||
> +		     sscanf(name, "region%d%c", &id, &c) == 1) &&
>  		    cxl_region_get_id(region) == id)
>  			break;
>  
> -- 
> 2.34.1
> 
> 
