Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796074302;
	b=OT3jjyrqXOelrSVzeTepVT92me823cLEx6Ebd8/vsa7S073Nh84jcqXTTsN6YGhlRMEm
	 Ih/TB8MVB768vVjYOerhrHzTLbzjJfK6Nq/c7v+4ZUXRQa6zGxwisxcNd+26KtWhVVGth
	 bE7Unjvwzdjqi5AwsqQpaA7QS69ZYrB8ZXzHB41e22Pzkrskz3crJNZvb95lSje26MjBj
	 eDfdaC542Glcqr7RKWdYK/F849SnVJMXwmQkbDFNCRo/D8TEO8o2P9dl555nchtPoE7pq
	 +/1hWkVqWHpqf5ZcgtWhvZJM5INg8TmvukHIzOOSXasqBKxWNhvqD0MP9bpCHMBCbTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074302;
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
	bh=9sQLijNJC+NhN761qN+vEGT6EVEYnU9uLNUCQeQjCCw=;
	b=oblhJ3lE3VWJbanHDx9Vlse+u0/nJn+BPR50nMvNmAOOxpowgLcN7ct49ZSX0GJiHNib
	 UoC5Klq6tAnAnWsV2cAA+N9TyqdpFtwOEGLQCf/whfjNtc+TqTwPEcXpDbAuP+NEn67ci
	 kclWIQV/BhHiDuI3PYMQ4hct61fE4JB8v5/x9U1/XwrrhMF0hMRKskfkW3ip231jVz//Y
	 Go66F2avCyYmdRHU72X14q5yzqlO+nzv4oXmkfOsxJNhSi4IFMPvdljr7DDwzdPKr/wzK
	 aYYyUQ1tpwLtPowZLKSII1YUBZ9o22tLHOs2KhgUcGIupt+9l5LlnEZQvcFt5q6QR6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=go4CdNP9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBB6606A320
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 21:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBB6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=go4CdNP9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796074301; x=1827610301;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=9sQLijNJC+NhN761qN+vEGT6EVEYnU9uLNUCQeQjCCw=;
  b=go4CdNP9VBxjRQxlqTFyZ6CsL2xJGXRsYBt8xSKS0NY5DGZ2OmY3KPJ3
   49elJq3ILLWrX1wbyNVZvYQhJd6n1q435t7cCNX4aMY7gYzFPf6KM2oNu
   wBpYb7alkJAaJsMIiOsC84I+BAzlPTkv761H8hHkaMFvQP4sSjq8cRX7T
   A4E94QQ0+YTVV5cW5bAjaollJ4WiS/IE1kygeu0ea5/dB4wDfFlY2xF5/
   +VM9Gj9GueDRDlA4dOJE3fP/85XnZ8FhAJIgKHFveAQ+Qk/KJMAVZNhxS
   waemAtRmiwkS1koKb6iXE3GIHYEXjwyrfZKn3224EC/dNxV4Hg3Xtcm6/
   A==;
X-CSE-ConnectionGUID: TSO4OgGcRz6ecdYmmNGqkA==
X-CSE-MsgGUID: H8SyS5mlSPqxQElaBe+MJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4814895"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4814895"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:31:40 -0800
X-CSE-ConnectionGUID: J5rIBJH9QMSqh5gxhVVxzw==
X-CSE-MsgGUID: wjk5g4K7TzurMOqto4augA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13344821"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:31:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:31:39 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 13:31:39 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.53) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:31:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E1IzfktvzKAwPxF9uscHpdng7mOEoQmVj+XXtmG+KxaOUNFE1fnJM/vt3JU7kIroMv8eN6Unw4bMdi67Se5l+JICpEXPDuYRNvyweYS0zjmb5AaNDSw3m9l1MwWKfmo6X2iBCbP5f2udVq884BeC/D30niIqwbKvDEDBtShEVl0p2/K5cfr7v99AizqWQRCO8pyof86kVM1YBpCiAPbOhSoc4jAg3c8YoPc0IqFeN76deOQtUVBgWTuU52ijocmS2KYd8im/t3IQ0iDtd3NlYy5j2yk7uREuKSxsEIzukGumaAxRkbEO2XKYZKzv3ZpVWsI0maWmoZO3HqIKo6Krtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9sQLijNJC+NhN761qN+vEGT6EVEYnU9uLNUCQeQjCCw=;
 b=wRv6YovnAB6viHwft1x0xAxcB5llvIolxxgGkLTmSpmOVzs/UtKLrUeVzTkT0NZK+20UKMrzC+gC54PaR/3nAV8/d4Fggqn2WgvJABKav0V/x6kDKYLtguk2R8qE9fKx4CxcUfJEWk9D6iL1teU9FyT11R1HDoSbDQmdqMANMNP5uu2CyK306oNkHs1V9bYgBB8YijmcRLWamp6wwAJTA9caukmA2OJuEhQHhiycZYKW+ezK/jdCVXlXukGi9ZH/Bwbz4SIHfdRAwu4N8fFQXmCPglJaITZRH4OtmLJoIBMVRQQ3lYV30oY4W0KYtUnts0vKQ/wYURZD55/3OFrN2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by PH7PR11MB7480.namprd11.prod.outlook.com (2603:10b6:510:268::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.10; Mon, 30 Nov
 2026 21:31:35 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 21:31:35 +0000
Date: Mon, 30 Nov 2026 13:31:24 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Anisa Su <anisa.su887@gmail.com>
CC: <linux-cxl@vger.kernel.org>, <nvdimm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Dave Jiang <dave.jiang@intel.com>, "Jonathan
 Cameron" <jic23@kernel.org>, Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny
	<iweiny@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, Fan Ni
	<nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>, Benjamin Cheatham
	<benjamin.cheatham@amd.com>, Gregory Price <gourry@gourry.net>, Richard Cheng
	<icheng@nvidia.com>, Anisa Su <anisa.su@samsung.com>
Subject: Re: [PATCH v1 11/14] cxl/extent: Handle DC Release Capacity events
Message-ID: <aw3rLA_9Edd97CxL@aschofie-mobl2.lan>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-12-anisa.su@samsung.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104230445.66625-12-anisa.su@samsung.com>
X-ClientProxiedBy: MW4PR03CA0268.namprd03.prod.outlook.com
 (2603:10b6:303:b4::33) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|PH7PR11MB7480:EE_
X-MS-Office365-Filtering-Correlation-Id: b03e3e67-a864-4cb3-29e5-08df4f294eee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7416014|23010399003|3023799007|10067099003|261026140227099003|261028144727099003|261026121527099003|4143699003|11063799006|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|56012099006|5023799004|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: y3u3jZOPIiDx1hont4n7i/9lPjm06XyL8LWANt5Q+dMsmeMvm2vMs38uJ+WTElUU+uw8NYld/6RHTgiIrz/+8qyCzTMS3WWWD8DAecnud8qDLwH9GALCti665Hzbt+xRhVG+vR1U0KoC2+upg1y2PxvfadTe3cNlTTxaIGONgDjtecAYellfyrW+sFoJ5pTcfnhmQDvyO/+xT3KCHG3oRD9jAR8dzMJjNnqVEx8jCXixclH26IOvVjmCyAxzXZlGd3xDJtDTxu8nEwyVJwm1+c7ETHyv1lN8yt0YdhdgYli6a6A9N6sYCwFBijBDz/ECDQsKgGvmlX3HMRKd7Sd5yVIJGRzb1PJDOCv7nnp5xY2PHGIMjkxlFW0QFjbdR99FAZ7asUACY/DP2puxNXYWD5NS28YqNeE4fRFzhbvbHG0cAL1wzT1fsVHz1MFD3W5Z7ZzZ3GCHRM4wrxseJwmjcdQy2ol7dDAPb+ZIDo7+EwduSNBpp/reJbu8npxo28AFuIlAAF6/IoUddwmbizxwcEa7NEuJtyTiuzjQ4TJ9jtkIWAnMCFlzTrCloeZzzmEymSyaFuOH4yOlaN9kHYQSdsg0jPjJQoRKtSaIbV40tKr9gqrPWchWZ2coV9zJWjH/osO21GCaQ7UQg/tyZmQH/5jicuPtlAxGHBdWbu6p1rs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(7416014)(23010399003)(3023799007)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(4143699003)(11063799006)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(56012099006)(5023799004)(6133799003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lAqgl6AfjmN5oAQPrrwGFioWNrwLaJB4uzuhVIapVWYTgRBUga54lvhtV3F2?=
 =?us-ascii?Q?L6rWVsWN+Gk/M3eloFlAnm+jWw1ozTrNX0IvLJ2Qg0FLGn/pwfMaAnVdkIuD?=
 =?us-ascii?Q?GWkpGv0/ZkwmlX1HMQFOad49dwZlTQQ1UwZqLeAyz3sCXPypYBaFAv5fOVSe?=
 =?us-ascii?Q?bVx2hdyvfg18bljHoDwT5BlMkfjOVxhj62hA0CTK4uyXBC5ZlbXd9pbbeQhM?=
 =?us-ascii?Q?uTfQby6sLW25ni6TviKA8R8Nm6DoaYYo0Eb7r5RDg1ju2nwPOcY7bjjmjwsK?=
 =?us-ascii?Q?mQVqapMHkbizj/tnyEB4+Ohs2FXhOChhIybg9M/ygFbZzwlR5XM7lbpWOdoE?=
 =?us-ascii?Q?33d630gCv+Pla4fyWc7jqLrYFlzQlelktkk/9LjolsKWfkqN6PTmDQFDEhOY?=
 =?us-ascii?Q?COIYXTz/l3fyE1x/e9rlUZjwDLcocNXxaIxdj27WkuLsT8Go1J174BmhWxiL?=
 =?us-ascii?Q?3a32ITKAGhnpiGwgg8BKbSZH/T8CwxIl+UN6g0my/DSrbBdIZLWmos6bWppX?=
 =?us-ascii?Q?nijtx1fyBWpif2twkVpGwllhSLMoEXaPK10G7UGGT7Vgg5jSfsVVAecuf0xQ?=
 =?us-ascii?Q?SoPuDNOGXWqjrFBrT7VBKJ8dTKSpJno1jqmLTH2Cgcau6XXKt92A0fmsbPj1?=
 =?us-ascii?Q?GAMSjAbOlHRhnG0mOCzy0gXF+U8sKQN3KApKmL9yzbJZWIDM1CYljyHqPsEO?=
 =?us-ascii?Q?6orr/HzLADyYYbSBryz/IGvLMVgCvNF/YkISAs/8lOJGoXBAul19XTZQF0JY?=
 =?us-ascii?Q?BswPMtT8+sbUx+lEn8pviMYAXTgWu2F4ABDFcZj166G0/r/EsRUTrDNSx0z4?=
 =?us-ascii?Q?TIfENEMBFa5fx1q0YQ4Umi8u/bReyX0DGuQDD3E7nKY9qm8+GrvnoeEfdy6Q?=
 =?us-ascii?Q?qc1bVgY4LDFInUk1DRKQpX6uCKXX0dt75z7vP99URYUok4tdu4fpW+ffueWs?=
 =?us-ascii?Q?rbGrCHqPfqwp6DtFuzUQVhwOgDNl/i9+PE818vds2QRG1hzVHcKw1Chrx0aK?=
 =?us-ascii?Q?1hE4qcDcEDVT7bwFpGMt90mAuJhNZkZv4xdhScz74AF1dQVE+KTY3KGLMU4F?=
 =?us-ascii?Q?QR4VeJ+X8HiMw8L2cxyU7JzlRNDZrhpQWEzns+Dm70AGtGC6Re44GY1U1JnS?=
 =?us-ascii?Q?+roHoBCIkZKnSEwi2zPKjl1rlYvDIQp7IoZU0xkf8ZC9E0n+W/YSYzXncO/e?=
 =?us-ascii?Q?DQrbSiS+09EXxlizsrFUCpLVnszK73NwWrWAPRaTx7j7REPV8NjwD4EzVaA1?=
 =?us-ascii?Q?p7IZzPT3dzoXxYCIlRAI842UBoxqgrpJus/jP9hMyH1e0+gA0BmLdOhTXiFD?=
 =?us-ascii?Q?mhfQyAQxufGL1/olnx0nvKiWMXpJcYVbD+zmTO5T29Q6D5srRqkG1ypztZtj?=
 =?us-ascii?Q?9dxWlwy8/KsYHUHxnwyEwkktHzK6ZoFiNq0gQbgJYXJuTdEGJ+DDXNxhW7aD?=
 =?us-ascii?Q?UFXQJlGeBuqUlepPW9xFSjFEtirY2iacIR3td82NggNwTgmergrv0COXXLQa?=
 =?us-ascii?Q?9iHWNyW8Rx0fRgkiMWUyeGfh1hNlT7ChYIBclGKhh6gVmn4pPclxKxgHblO/?=
 =?us-ascii?Q?QcAytBS5y6S80BI2gqReKXFSbsA9KdE36pDhfkH93NLdc0p3hcomDjA71qJ2?=
 =?us-ascii?Q?SZdICYFK5By8h2cirSHbpxvi0KuI98xIBWiSyeRV3fq61VSF11abXxqh0IKk?=
 =?us-ascii?Q?2a6swb4BJWOj8hajynyDinWHHALYlmo0vxc+JiJmPY9odV+QUydYXM86WapE?=
 =?us-ascii?Q?b+LzBJYPCcxAKPLKrTf0X4/vMQ/T4ZE=3D?=
X-Exchange-RoutingPolicyChecked: G/PPRiOWfWL7M2Hm3AakYjFFcH1n9OqngIC9m6/0yBn4yYzvpyHcgyhZPmUINiq52+2IowEj3KveBbePFCYcUF+LRjcCakM86aRpcj7KQ+FxAAhnk9ootrQdrJusJ6bM9iuAsPID9MI0FB+cD2SmtW7iBfZ6o4P+dQBvqdTl+qhenvdSy2u9VU5jJRZe2U5bk2EeIplUnBGg6BNGL9kjxzTm4Nk5RX38bcL+w3qhVgcC91wc4nET9BdEXMnN5m8h5um2x5N2b8Bm9ao2ksO+QlwiLdIHBnVsqku9MX1Yy5TA5GwHHC43Sl7l30CQ+wvrMsrnuz/jQ2kWWsyYRSFpiw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b03e3e67-a864-4cb3-29e5-08df4f294eee
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:31:35.2331
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7PW2PM3pyT7q1WcDcuxyBhH3DOCFlLOuVAvQxviOhsXnuLUlfmo7MsHaYoxE+UdXPJHZe4joYaOtPONJYEFO8vwn3k1p8uhhcQ0ZLjPqfvs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7480
X-OriginatorOrg: intel.com

On Thu, Nov 05, 2026 at 08:02:35AM +0900, Anisa Su wrote:
> From: Ira Weiny <iweiny@kernel.org>
> 
> Replace the ack-all stub for Release Capacity chains with the real
> teardown.
> 
> Similar to add capacity events, Release Capacity records arrive as a
> More-chain and are staged in mds->dc_chain until the chain closes;
> a chain whose closing record never arrives is dropped by the 20s
> watchdog without a response.
> 
> A tag group is one logical allocation, so a well-behaved fabric manager
> is expected to release all members of a tag group together.  However,
> CXL r4.0 Section 8.2.10.9.9.4 permits the host to issue an "unsolicited
> release" of extents not corresponding to any event.  So as a generous
> policy, the kernel releases all members of a tag group upon receiving a
> Release Capacity record containing any member of the group.
> 
> Extents are matched to what the host owns by DPA range and tag.  An
> extent not matching any host-owned extent is acknowledged for release
> so the device knows the host is not using it.  An extent that overlaps
> owned capacity without matching any host-owned extent by tag and DPA is
> left out of the response so the device keeps the capacity for the host
> and must retry.

Should this also mention that an extent is left ouf of the response
when the cache invalidation fails and if -EBUSY (dax_region's unbind
already owns teardown).

snip
> diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
snip

> +int cxl_resolve_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
> +		       struct cxl_region **cxlrp,
> +		       struct cxl_dc_tag_group **groupp)
> +{
> +	u64 start_dpa = le64_to_cpu(extent->start_dpa);
> +	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
> +	struct cxl_endpoint_decoder *cxled;
> +	struct cxl_dax_region *cxlr_dax;
> +	struct dc_extent *dc_extent;
> +	struct cxl_region *cxlr;
> +	struct range dpa_range;
> +	unsigned long idx;
> +	uuid_t tag;
> +
> +	*cxlrp = NULL;
> +	*groupp = NULL;
> +
> +	dpa_range = (struct range) {
> +		.start = start_dpa,
> +		.end = start_dpa + le64_to_cpu(extent->length) - 1,
> +	};


Same as Sashiko here wrt a release record w length 0 or a wrapped end.


> +
> +	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
> +	if (!cxlr)
> +		return -ENXIO;
> +
> +	cxlr_dax = cxlr->cxlr_dax;
> +	if (!cxlr_dax)
> +		return -ENXIO;


Same as Sashiko and Richard here wrt releases acknowledged while the
region is being torn down.


> +
> +	import_uuid(&tag, extent->uuid);
> +
> +	/* RCU keeps entries live during the walk; teardown happens later. */


Is above comment accurate? The group is freed w kfree() so does RCU keep
dc_extent->group live?  (I think) same as a Sashiko raised issue.


> +	scoped_guard(rcu) {
> +		xa_for_each(&cxlr_dax->dc_extents, idx, dc_extent) {
> +			if (dc_extent->cxled != cxled)
> +				continue;


Can this lookup miss an extent whose tag group belongs to another
region? W the 2-regino tag group raised in Patch 6, every member is
stored in the first regions dc_extents.


> +			if (!range_overlaps(&dc_extent->dpa_range, &dpa_range))
> +				continue;
> +			if (!range_contains(&dc_extent->dpa_range, &dpa_range))
> +				return -EINVAL;
> +			if (!uuid_equal(&dc_extent->group->uuid, &tag))
> +				return -EINVAL;
> +			*cxlrp = cxlr;
> +			*groupp = dc_extent->group;
> +			return 0;
> +		}
> +	}
> +	return -ENXIO;
> +}
> +
> +/**
> + * cxl_release_tag_group() - tear a tag group down for a device release
> + * @cxlr: region owning the group
> + * @group: the group to release
> + *
> + * The caller acknowledges the group to the device as a whole; the group is
> + * dropped without a Release DC of its own.
> + *
> + * Return: 0 when the group is gone, negative when the caller must leave it
> + * intact and let the device retry.
> + */
> +int cxl_release_tag_group(struct cxl_region *cxlr,
> +			  struct cxl_dc_tag_group *group)
> +{
> +	int rc;
> +
> +	/*
> +	 * Invalidate CPU caches for the region before releasing the capacity
> +	 * back to the device so it cannot reassign the range while stale
> +	 * cached data lingers.  On failure do not release: leave the tag
> +	 * group intact and let the device retry.
> +	 */
> +	rc = cxl_region_invalidate_memregion(cxlr);
> +	if (rc)
> +		return rc;


On a host without cache invalidation support, like a guest without
CONFIG_CXL_REGION_INVALIDATION_TEST, this always fails, so every
device-initiated release is held forever and each Release Capacity chain
WARNs. Teardown on the same host releases anyway, as raised on patch 6.

What is the policy we want here?

> +
> +	/*
> +	 * An unbinding dax region has already collected the group's devres
> +	 * teardown; let that finish the release rather than race it.
> +	 */
> +	if (!rm_tag_group(group))
> +		return -EBUSY;
> +	return 0;
> +}
> +
>  /* The group's device may already be visible: readers walk the xarray under RCU */
>  static void cleanup_pending_dc_extent(struct dc_extent *dc_extent)
>  {
> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index 0fa501f5800c..c3236fe9e7c5 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c
> @@ -1747,6 +1747,109 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
>  				    pending, total_accepted);
>  }
>  
> +/*
> + * Tear @group down and queue every member on @acks.  Members are queued
> + * before rm_tag_group() frees them; on failure nothing is queued and the
> + * group stays intact for the device to retry.  Returns the number queued.
> + */
> +static int cxl_release_group(struct cxl_region *cxlr,
> +			     struct cxl_dc_tag_group *group,
> +			     struct list_head *acks)


Tidying up needed here. We've got several release group functions now
that are not so crisp in what they actually do:

memdev_release_group()   sends a Release DC for the group
                         (maybe cxl_send_group_release())
cxl_release_group()      tears the group down and queues its extents
                         for the chain's Release DC
                         (maybe cxl_queue_group_release())
cxl_release_tag_group()  flushes caches, then tears the group down
                         (maybe cxl_flush_rm_tag_group())
rm_tag_group()           only tears the group down
                         (maybe cxl_rm_tag_group())


> +{
> +	LIST_HEAD(members);
> +	int cnt, rc;
> +
> +	cnt = stage_group_release(group, &members);
> +	if (cnt < 0)
> +		return cnt;
> +
> +	rc = cxl_release_tag_group(cxlr, group);
> +	if (rc) {
> +		drop_extent_group(&members);
> +		return rc;
> +	}
> +
> +	list_splice_tail(&members, acks);
> +	return cnt;
> +}
> +
> +/*
> + * Flush a staged Release chain.
> + *
> + * A tag group is one logical allocation: naming any extent of a group
> + * releases the whole group, and members the chain did not name go back as
> + * an unsolicited release (CXL r4.0 9.13.3).  Each extent is decided on its
> + * own, so a group that refuses teardown, or an extent that overlaps owned
> + * capacity without naming an owned extent, is held for the device to retry
> + * while the rest proceed.  Extents the host is not tracking at all (no
> + * region, no dax region, or nothing owned in range) hold no capacity here
> + * and are acknowledged as named.
> + *
> + * Everything released is acknowledged together in the Release DC response
> + * once the chain is flushed (split across More-chained commands when the
> + * list outgrows the mailbox payload), so a sharable tag is always returned
> + * whole (CXL r4.0 8.2.10.9.9.4).
> + */
> +static int cxl_rm_pending(struct cxl_memdev_state *mds)
> +{
> +	struct list_head *pending = &mds->dc_chain.pending_extents;
> +	struct device *dev = mds->cxlds.dev;
> +	struct cxl_extent_list_node *pos, *tmp;
> +	LIST_HEAD(acks);
> +	int cnt = 0, rc;
> +
> +	/* cxl_resolve_extent() -> cxl_dpa_to_region() walks every decoder's dpa_res */
> +	guard(rwsem_read)(&cxl_rwsem.region);
> +	guard(rwsem_read)(&cxl_rwsem.dpa);
> +
> +	/* Untracked first, before a teardown below makes a sibling look untracked */
> +	list_for_each_entry_safe(pos, tmp, pending, list) {
> +		struct cxl_dc_tag_group *group;
> +		struct cxl_region *cxlr;
> +
> +		if (cxl_resolve_extent(mds, pos->extent, &cxlr, &group) != -ENXIO)
> +			continue;
> +		list_move_tail(&pos->list, &acks);
> +		cnt++;
> +	}


Should the owned groups get a Release DC of their own? That way a bad
untracked entry can only cuase its own cmd to be rejected.

snip to end
