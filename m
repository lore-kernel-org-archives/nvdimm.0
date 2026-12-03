Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796261657;
	b=IEDVwCRaAd2Dxjt/mRs7M+Or8fLdvpkE1PenjHjQLZsFLweWeg6+O5acTJe14pq0n26R
	 3Zx5vYYSxZ5tLJE38EdoN5wjiA0bt97qinaL675FXlxRGbjIGRV1rozUsrcn5Q7oFjdx1
	 iMC3qC37jZ2Zi8z8fdS+teNEfrF8At5yJxHli5HJt+LqOq7HamPIOszqSvEMUduD6I3By
	 UbsJMztN7/jdLKybb+0yIcSTGfjXABK5RIJHnI6MKUpnWJR5/D3SCBVnbk2TL3K0OHWuG
	 TSOjl0CY1Pplx7KzKLn/vI7QvdcmjamVHFqKJBqfDKRmzZiuEB4PBfgXmCeQkKdGmcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261657;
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
	bh=VwJIjoqjQXE68huoE9ZxFnb1x6kspyNJd6pbQoPO2gQ=;
	b=jcIt2xjOfVUT5Gt4WMeC/jHf7h83kYznxhZ4r3HHPWKprLvgxbH7uz66rk+RSo6883f5
	 1cedb6cmldeETCY7JU9pAMhgxLFGWOjNJfSffEE81YobBNIUPeJvAJHadrNH/PyrPZFPq
	 Z2ayUruRWHA4KjAiqPcZzGPGOkqmiQ/wNqEAH4xVLCwwSCN3DmO8lOmFYimP9ejSbzN74
	 5B6oZ0n/4FFsb9K3KRjXd+3ScYhf9rlfCLBqKbN+SjcoPvNdWnxFYebOdDNtaNAmyTVjv
	 p0YxqCn4mqFERJ6xtDr0ENi7CP7SQOaIvfK781XbqeahGvkhJ6ziBAA8ZsWNPGbhEOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XjEEBI8u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15C9606A338
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 01:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15C9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XjEEBI8u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796261657; x=1827797657;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=VwJIjoqjQXE68huoE9ZxFnb1x6kspyNJd6pbQoPO2gQ=;
  b=XjEEBI8umyb4AnuUS6g56kFc46KSK28mXJeAY/LNqKZH2p/8JN/VsnyA
   gFR+Q0eAOay6qgq8+uUxdS23s4FQZ65LXRu4lTPZU+k2fgHjM8wiHs4Gb
   pW37yWbi9FzySgLUtaOY3ZZ0cfX/DRrXBiADDW3blpNoomTEcIQ+qVDtY
   hsO0CtqL62Nc7zaumpri/QDjoiiksIT9sG96y2RCx4DU5l3/Q/9L5ohdz
   6dxQpAJik8h0jthhBtYaOIntxjmPSzalkS308iar8nm8IUDrS0GDG09rO
   Z173zxXEq90hvhS4JSsvB+SyVW0Jba6jMBwaEan7v9w8bs62nJmw/AOSv
   g==;
X-CSE-ConnectionGUID: HdMiqlIzTy2S5+kiynQ2Og==
X-CSE-MsgGUID: 88Gi5WrASAaqComAoh9S6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5115811"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5115811"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 17:34:16 -0800
X-CSE-ConnectionGUID: S+B+/n+7Su2++JaKFHFXBw==
X-CSE-MsgGUID: DtlD6jyLS22GQHQGQOThaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13879522"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 17:34:16 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:34:15 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 17:34:15 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.37) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:34:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jXvgzOVsVGeF2h12Z7QlWbznVyNrxfrsPCZIZZGHRA2uEQbrEzeqixSjOKr6aakjbt0W8d++NsXP+fdmtODgqBqM2hQz3co3Ll1teTRV5R1j8rdT958RBrljSOHTRKdlYhKMRUKy2i0eUdNvFUsawChSD9IiIdT0OdOoQ6XXeO68Tr0k0EgNoe+CtZPRxJ3D+IM3GLqqfQXA0u3+2FHuhft20eFqMCYhLi8qnHFVZX7suD0GiN6DDlFp7cs8qimnOldU8w3Gn9qL37rVNR49nAV04SAl5LA3Tx9w85Gld+LiPMqTf010McE7wOSmj3UNiYDrjJXlOcGpi/tPyQJfiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VwJIjoqjQXE68huoE9ZxFnb1x6kspyNJd6pbQoPO2gQ=;
 b=cljEA9g15iPCeDE/YxnjNNAn6UP0NYIX08AnykJ5wjOfWDrD/rz7ppo5vATVsr2nKHnAhT9hoKx9gJy9S6EelfW1n2c7llo0zlEUmxKfpBunLmRSm/CCVHJNt7b2V5t8TtD8W/tLLw/Bp5To5szYOnxTj8DcGhOvwpCy+NC6bAi5XV3T5BNlViFlUH9Kn9t5rzbzeQFKoskt45xqtzoRnIf+vDUx6+OQ/h92Jkl60rmL752OjTr8Lu5cPgKHE9PqryiaHmO12RZqMwv2tEkYykaYU7mzvfsTQRoZEhkMo6JZxPO24hvchZIB0Si0zLLQU4JJLH3hb2HWt2zfoZAECg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by CYXPR11MB8756.namprd11.prod.outlook.com (2603:10b6:930:d6::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 01:34:12 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 01:34:12 +0000
Date: Wed, 2 Dec 2026 17:34:07 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
CC: <hemanth.selam@gmail.com>, Dan Williams <djbw@kernel.org>, Vishal Verma
	<vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, Ira Weiny
	<iweiny@kernel.org>, <linux-kernel@vger.kernel.org>,
	<kernel-janitors@vger.kernel.org>, <nvdimm@lists.linux.dev>
Subject: Re: [PATCH v2] nvdimm/pmem: Propagate devm_init_badblocks() error
 code
Message-ID: <axDHDxBT6e8Lqm_H@aschofie-mobl2.lan>
References: <a24a19c429dd734c83c563f9b3c5fb5514cd7de0.1792784093.git.christophe.jaillet@wanadoo.fr>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a24a19c429dd734c83c563f9b3c5fb5514cd7de0.1792784093.git.christophe.jaillet@wanadoo.fr>
X-ClientProxiedBy: MW4PR04CA0254.namprd04.prod.outlook.com
 (2603:10b6:303:88::19) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|CYXPR11MB8756:EE_
X-MS-Office365-Filtering-Correlation-Id: 002a61aa-056c-499f-3ba4-08df50dd8899
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|10067099003|56012099006|261022105027099003|261028144727099003|261026140227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: RJjVMj5W3ATjeB3pmRozyTL54EcMuUYkoTzwbuMvx0u+KIzN6Zy5HBYJvSi/RYeEsCpncblGPYUASYP0TfUJLgVWpU14bXDuVzstUvSJ8uHcW3sff2VCpSFqv+hEs7fZIOfIadFCaZzahxAIzhqaNJu+zOP3WjJwOoGhxv0cquLTtvJRuuDmUfwDcacIoC0KAhIhKHjur0f/71stRVn8pYrjSBeMfRyW7d+CXwLiF3sj1OMrb9tBt39xs3VWXqNX4RBtOdaL/7JlCN4Nh9J+frr7LYBZQp32QYCbqA7iuIsceJ9QQJ8OINCPEMiQkY1joS/jSK21TspETDi5kAJP3ihtw1Ozf8M8gpVLKMH/C9UTUtfrwx452ACmk7xHOR0ebZnnpl3vBKUy0dhhBpKHEmD0hP3PrSnCm5IsXmIp+90jammB8LWFo8ye9NoupyV+mB3KpYbT5F4/2g+wJ/u6IfQB63NMDHeU4EAnsj2pFvGe7lr9//hxKEHcXT20zHtp29PeasMH3eNE0+hoM5MH6SOUCYY219XmvZaFAUmZeK75Ggl13AoEYU9wHfbItDlGwD1GWVdh65utr0REW0NjgNapdYP/wmFl7ARkPXsNd3706W1Td9L3CwbJaYGWppHt
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZUpERXFzaFV1blZMS09IZElwTWFWajFxQlRtYnRyaFNlcTJpaVAxK3pDMmlP?=
 =?utf-8?B?UmFEaUkzU2JTeXNZQkZaYUNzUzhudUVWNnhMaXVlZWNoY3ljM1loRmJqRW9l?=
 =?utf-8?B?blpHc2JSSDVkYkc0WktYM2psdFhlbHhoMnlpSGJtdUpiT2NnYzd3MGw3TWVj?=
 =?utf-8?B?aWY3L1dpajBYWDRHVzNyTElaN0NQd3luZmZWYzFITjNsOWtWeWVENEE0aWZC?=
 =?utf-8?B?MHlZQ0xuL20yaFZSanArMHphUGFoVzVwZWRtWXhoT2V1L0I1MCtLSnFaOWVh?=
 =?utf-8?B?SGkvcE1FQ2JMdFUxVDJjSDY3a0VGUUR0SUF3SnM0SUphMklqeVk4elI4MGgv?=
 =?utf-8?B?MlZhbFVjbHFlMHY5OSt5VCtRU1NRTmhwWVREbXpUeGNNZHI1bTJRT0xzRGJE?=
 =?utf-8?B?dzhmcDFQN1J3YTZhSGk1bEV4ejZDR05Pb1RKSkhzWU1xS3Vab3cxYU5TemFT?=
 =?utf-8?B?VjBBcnNQM3ZHNEtTVndobGllazRGUXB1UVNrUjJCT0g2eXFXME40dExSSDNt?=
 =?utf-8?B?L2tkWmxqZmNDWmZyVEx1MjhNbTNSRURqb2daRkFPTEl2bGVXQ1hDeUJSMnlN?=
 =?utf-8?B?NG85ZmdUV2VFTHk1akczRkNpVjMxTHBXZXVZQyszMzFmWWpjQnhVN3hSNmtK?=
 =?utf-8?B?Mk5lblhoaTNTYS9MNEV6NHFpdGZzZVlzUlNRMUlRQkRGa2ZzMmxRcFZJcDdU?=
 =?utf-8?B?N2U3SDh4azhuc00vaXNhWTlGdlBZaWhTVkt4SU9rWnNaRENWNmJ1RnFBajNs?=
 =?utf-8?B?M2VlVk8vd2tXMVBOaEF2ZnNVY200SHlpUnlRTnhEWWp1ZG8vSTREU3FFYytp?=
 =?utf-8?B?TytYNmNOSG1LdHN4bmFMaTVxOWticldNYnlybHR1TUNyaWRMVXVQcXRteXJV?=
 =?utf-8?B?OFk4R1AvUTh6NTFzMjI1YktJR1FpaUROUXlmd2J0UDNUVmdZTkZXelUxUjJC?=
 =?utf-8?B?bG5LNkFqb1NUUmdyejAxbnAzOFBPcmdReDNxbk4xRWFXeEIwY2dkWHk3Tlcv?=
 =?utf-8?B?WmdHVXQyY01sb05iT0tFemN4N092czJ4RnluMzhwaDFDRkNkSlZSWlAzaDZ6?=
 =?utf-8?B?SU5KNmpIdFgxSGFWSlpacE1sNkpWeURSTkEwZWhZdDVkV1N5dm5mbTFScEpT?=
 =?utf-8?B?dkM5bEN3eUFoWVMyUGY4MGhOSnM0TzJGdUREaVR4a29wNXRWOEMzbTNpc1R6?=
 =?utf-8?B?bzZpSmp6d3BDVkcrYW5WbFRiUVQ5NTc1ejZkL0w2d3dqeFdrQlVTYUlBbERi?=
 =?utf-8?B?WTAzWFRYanhrS3hRbitIV2I5YndrOWFSZ29CQUFJelpEbkFSdnBkaE9tSGc0?=
 =?utf-8?B?TG5aa2Rab0NaNVYzM3RPcW90RUFDaGEzZ3k2clN4WlErZGphb25EbFUxRnlm?=
 =?utf-8?B?cURTVjd3djg0ZFlXU3ZnVFhhTk84dENOb2VrWm5JSnZXZzRvTHBTY0UwQWNK?=
 =?utf-8?B?REJoOEYvdzY0dkl0a1BodzNOTXYra1BhNVVrbHMrbVNyVFNucUxhM29jdldC?=
 =?utf-8?B?Yi9jMFdnOEJXejNsWVZsRTBsZ1pmdGxETXBJTk13Ukh3Qmk1blZjcVY3aTU0?=
 =?utf-8?B?R2UwUmtaU1BSTzFHT2dBbDRNUmw1c2VIRytIV2drOGFTb2dLNEttdDh6T0RB?=
 =?utf-8?B?clJrWVgwQ1NGbFd3RGFCbStKeC9pSExIejFRNXYrNVU0eGtnVkRGdVFpZUgx?=
 =?utf-8?B?S3J6YjlBMmRjakJHT2EyOUFTaVZSRXhUNmczNlVUc1FEQUdtSWwzbWFVNWZk?=
 =?utf-8?B?eGFQZjRtWEJMbHdQVEJ6Yk1VRmp0Ykhka24yU3VzRG5LcEcvay9vMmpFaEJU?=
 =?utf-8?B?d3ZKakJldEVVREh6ampLWXRISExmN1VDamZMdEwwbnBUT0o5VjBTOEFkZnpz?=
 =?utf-8?B?WUhXd2pqSHhFQXJrQTRhaHBQTE41NFNHbzZadENkQ0VoR3BTVUNDQ3VDN2hJ?=
 =?utf-8?B?V210eU9TODZWL2dJK2xHZGJQR2IyME1kS09NRHVuUlQrNnljVTQ1MW9zNDY2?=
 =?utf-8?B?QjF4YU9nMGlmRVlBTVo3VXFCYmdOazFYQmpiMEdLd0ZSRkR3aHQxaCtaekpm?=
 =?utf-8?B?MTFRbmNhNEJMdHZIUVVuZzBvM0treFlaTXFWeFY3dzhZc05rVzJQQVROaW9T?=
 =?utf-8?B?NU5iM01PN1QvWi9OYXErL2hOM2NYb1ppQmlDejdpcVB3SUU0djI0Qi9jWTN1?=
 =?utf-8?B?RnBFdkdCN2xzaHhmL0daa0lzbkEvMXcraTZDeEhKYVZBbGhHb0tYT2MzUzRr?=
 =?utf-8?B?d1Y4R24vL0taK1doQjBldzM1K3JQS3Jtc24rc1JIU0c1aUQrQVhsZFdPNVRx?=
 =?utf-8?B?bnBId3I4Z3Y0NGFBZlNRSm9OL1pKeDFLVXBoVlZ0dTd2MndTMjNWOStpNVV6?=
 =?utf-8?Q?OJYpZuACxacw2RhM=3D?=
X-Exchange-RoutingPolicyChecked: TrLyG19zMzjdk1zP9SVvJ+CGo7LBe79nOp9brOJruBrnCSKKhxpUtlRlvrQnBeZ+Gjb0lSlCU22erxsqURMis0qeUuXhgLFiv0p0tVlvgX+TStzPjVKrFJkl3g7UZsJmDRxR1sqe8ho2vtTWW0zLhcAm8cayvAK3xBgFHVgFR4JdC/C1hxtxhzGUcPE9b3pT4Q1gji8788FLNZ20gM8c78fYqu3duvCO9MqxMqSfSqyIMSBGDExcW1wjeRWcx33NEkPMu/ox+w7XYosDYUmYniwxR9GOJYVAHdyl2EaZjyqQEJKGVLkCqctxrXnSa2mx+RCuSNdOS2VeTwLW8gRYuA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 002a61aa-056c-499f-3ba4-08df50dd8899
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:34:12.4432
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rO4Ybj/WVuHjp75DaPQtzaV1ZJrV1DqSoJ4jUOyKWI0SW/5npvFR75lsfnFX+RI55hgOEIwA9k3d0dUXVbpu6fDd/a1MvEOJWfH4KnnzmIA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR11MB8756
X-OriginatorOrg: intel.com

On Fri, Oct 23, 2026 at 09:35:40PM +0200, Christophe JAILLET wrote:
> Propagate errors from devm_init_badblocks() instead of hard-coding a
> -ENOMEM.
> 
> This change is a no-op. The sanity check in devm_init_badblocks() can't
> fail, so -EINVAL can't be returned. And __badblocks_init() can only return
> 0 or -ENOMEM.
> 
> However, propagating the error code is cleaner and more future proof.

Thanks, Christophe. I’m taking the patch with a small commit message edit.
I dropped “cleaner and more future proof” because the cleanup is straight-
forward to describe: pmem_attach_disk() can use the helper’s return value
directly. -ENOMEM is still the only error this call can return today.

Applied to libnvdimm-for-next:
https://git.kernel.org/nvdimm/nvdimm/c/3860f1f60537

