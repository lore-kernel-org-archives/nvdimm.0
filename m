Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796080527;
	b=ZLmHyBpZdCqQvrQxJaCXUmRp1CQ6m3wjQPlCoGwdaJQS0SawqaztBBhOVqylk5pFu/Ni
	 dbjRLNKuYR0+70JCfJAub51xP9Zpv2D+J6R3A2QuPOGqQ1LV1GWiE51qdgq3CDvZ6nCqU
	 dlHUypvmshFXYxzQWX/V1ixgbWIUgDhimO07LSXkfFpPK6DhGX+1RrqJIDlFgxgghOTyU
	 JyitvnMwtkiC4iRqJpCmX4vqiU4AUJdzpOCd0l5fxYuJs25zrhdIGVQD6B2dEiBSAi2xB
	 hZK5INNUx86RBA9WWacIB6B573A3JPshczhtzZ/X2+otmMyetY3x5bJ/0WXXEZ2TyQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080527;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=L7cPotJNxNVbRM1XhRXQiWg7ICsCUzeEkFJq9N7WneA=;
	b=hkNvK9rFUtFLTEhwN/mq0nkB+5DL/8Imm+0IP7+mhQb14G7gfLCZDMpXNf3DZYDEfLxV
	 pROgKqohtnR8iMzSZpra/vFrRf2Xkuq0/j2dqiHoQ0YwaT1Te31n9GY7hiANK5AHj9Pk3
	 HY6lUfUKm8TT7+8/sLzhhVWeGWwuQEhJg870w22nPmmLCXqIqEeUmknP8jxtdi85Xk77I
	 A3tz+7nJktPvgaL0RArxXdEUvu9YlU6N7NMMCSGFuRKl2HrvTEBJjSvJOI5wjkksThY7Z
	 iycOc8sp9/2w8VSKETsC8BAcpC9S7EAzQRshEN9YPrdcvuNJFux0vgEaoH/AFTImF2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O5XwQkjw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BF4606A327
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 23:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BF4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O5XwQkjw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796080526; x=1827616526;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=L7cPotJNxNVbRM1XhRXQiWg7ICsCUzeEkFJq9N7WneA=;
  b=O5XwQkjwD6IWdPkRXWcwQhG1uVSL06ni5OBTnCxIYY69rpgaFZVFIMnE
   O7NyByZvq41dNf8Bn/y5qlrSClaDRC6sHWEFCUd7zYfe002CDd3wofST+
   z8MyYktz11fOxZD6sZoq3OIR5NR8FY3RMTtVLpTYgFQKxJb7wKsjzJEBU
   yGMsPlRWnsyiE4LdGMtaHYNFmis7cd/YN5qc00ui7XoH1pTnL+wMsU9Z9
   H2n4CaI/Nga13cBS1afpIQ47KuTSMuX9AqxY+cJYIhCkv11QK8prthTgp
   CLv7vqAvkek/yjaPavLMoLJaTtn0aImNQmnTKut0iKf5ZGqUpnR8XydfP
   Q==;
X-CSE-ConnectionGUID: uYDPihA0Qf2bkZIFMhUYsQ==
X-CSE-MsgGUID: ZiZAYv2GS5aCdvSphuge/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4924460"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4924460"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:15:26 -0800
X-CSE-ConnectionGUID: e/ix6kHFRjyg6Rizm1pDcg==
X-CSE-MsgGUID: 50ZwtWJ5SAa8XaEtAqwUUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="15066882"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:15:25 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:15:24 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 15:15:24 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.2) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:15:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l8qRXeaLTPXHGmjjD/R/8nPCvfQ1T6WDQA8uSWOQOgC8baFyyIIlTUPiqdmEy2i9Gh+tP3qdDYbpdYGCEHXdl55csTmy5U58gWZg9+PHdDtqRrY/2qc1Kk4hAG5HiYsXexAPi4RQ1X+jnScRMFVvb6YMKvX3q/HER+LFtJYFxKHeZ3M9y9AeTRNUqrqju67V6lGTXEIcgzov3+83jJv5c1dFK+7tClOVfWW54u6grdqhvtNbzxvV/D6sKUYnfQOjPr3OGuLSN7jVpATKFUZohYp8ypZT7e/T2KqS63Mj2HM6+D15QBXLw+86/vzyuxQrrH2zca1WpuSp4wK9CYG86g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L7cPotJNxNVbRM1XhRXQiWg7ICsCUzeEkFJq9N7WneA=;
 b=FVTYLM4TmRj4bHWQnynyGBDsj0hC5qa+OAT8K7KEkjnOajrX3kUnYJ85jGCwbN42E140CLDH+PUCEeNQtftxTTa4WULes8Eas3tzZUZ13qcODd6/I06JEXAqU9AzM+Er9N9ZWGzxFso4rUF8OYnZ/Iu1GM5Oz2WHIfXTuFOqIbk1gOhHB0YxmL9HxmZs5cEQF4wNLeMQ53Ja8jKanMjfb4s5PLT2Zg7mf81sm/9aDAtv9oIUg9v77rPNJUCuSw6TaAKg+8VRVkmAEotBQtvHATpFHyIe+gWXyHHJyFAYstGi/oTMWGr0sKYcw5ulGW02cF3SHp45dszhD7FjVi0GDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB5162.namprd11.prod.outlook.com (2603:10b6:806:114::22)
 by LV2PR11MB379463.namprd11.prod.outlook.com (2603:10b6:408:3b3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 23:15:17 +0000
Received: from SA2PR11MB5162.namprd11.prod.outlook.com
 ([fe80::70e1:28f7:f440:ff0c]) by SA2PR11MB5162.namprd11.prod.outlook.com
 ([fe80::70e1:28f7:f440:ff0c%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 23:15:17 +0000
From: "Verma, Vishal L" <vishal.l.verma@intel.com>
To: "Jiang, Dave" <dave.jiang@intel.com>, "Schofield, Alison"
	<alison.schofield@intel.com>, "bvanassche@acm.org" <bvanassche@acm.org>
CC: "dan.j.williams@intel.com" <dan.j.williams@intel.com>,
	"linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>,
	"nvdimm@lists.linux.dev" <nvdimm@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] dax/bus: Fix size_store() error path locking
Thread-Topic: [PATCH] dax/bus: Fix size_store() error path locking
Thread-Index: AQHdgFmjg8g0kOtCDUqNy2oIASZaSrdHQJqA
Date: Mon, 30 Nov 2026 23:15:17 +0000
Message-ID: <4752f2a175fe307d5b1e01c51c9582775dda363b.camel@intel.com>
References: <1c8cdb292623bfb846b1b8c7256a1002f7eedd6b.1795994997.git.bvanassche@acm.org>
In-Reply-To: <1c8cdb292623bfb846b1b8c7256a1002f7eedd6b.1795994997.git.bvanassche@acm.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB5162:EE_|LV2PR11MB379463:EE_
x-ms-office365-filtering-correlation-id: ea135bda-1fba-4044-5423-08df4f37cc1f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|6133799003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: BXEfsyC2fiNSlfzpL0OuSOnf5PcGKvSREXUU5Tm7NKsYCtbFx4904z8Ey+aGy6ToANzynpeE5CKPgzPtRWI+jm9NYJ/agWb/8d/RLG2L2QQ4MTlFwKwu1CozyrstWtkrtDvJ6L5kaqDexmljD6DjyZ2ztH4RItyQHPbTK+uy/w+bjalA/zwUWWf5x0ye+Bg3YbRilprbZ6J1FEwvEF6nHP53jiPMaH77Je0F6QwYG7q4cccXcsIzPHWCUf8KefVaibkArBih2zL7ceo7xtcQuXV1qKUJ+foReVLz1ff0f9RbfXeQbmmlPoXRxBLlCyab6CdZQY9joSfMGeYj9GkOYm0l5kyxLMN05osm/aVn5a+8Qjql6oBKQhGZQ06VNiFXjz1V4HbLyUUdqImOIDf8dJJiPNiKalgc3wU6zcOjlqYpSmLX7lVH3uFckvl5U7KsizntRSiHeDpB6pYwgrhlX3uOJkkzloDr/mNqR2EKxhHt67RPs9HZhYszQgpqglMn4tJltVJlhHSLcMHT/nZ/wQV5WkDN60uC3griAoYc8xI3jmzEG9m119JOE5lt0eVfTorPBJXxKTCQTCQRu0wlDcd/QmQnqWGVF7FJm7Y5JawonfSfl3LEgaTTZBwkmufbMMpvSnjQBBqgzq/Umjg3bdEhXzHyyrQn0OMahl3YprQ+cM5LTFCNvE+bpQQg8IUBFbkkN9tWsf5WSph9DwLmS84KxeRjXMqy/AZyRTMutNY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB5162.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(6133799003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UWxUS1ZUNk1zalY5SlFmRU0zL3NydHhBazRYbXc1WEhZVnZadFRnVk4xa2Rm?=
 =?utf-8?B?QmFHLy9jOVZFZS80NWRRbHg0bmhIRWNUTVduemk5ZGdGL3B3ckVzMkR6ZWdO?=
 =?utf-8?B?OHhEa3FrU1I3Ty9vN0hlZ2Q5VitxNFJQUXBYUVlaNlFudjJNS0ZpcnBEMVdW?=
 =?utf-8?B?WGZTRHo3Z1l5bjVmOUsvN0RrejQxSGM3UU95cndwSmlrMU5TUVpoTktiS0ln?=
 =?utf-8?B?eURpWXFJRUlxb2VRQ1FrWThWazc2WWE1dmJMcTI1dUxkeUF4WndMR2M0dDhF?=
 =?utf-8?B?TnFQSWQyVDZZbUxwNTdwMGpiNHloZnpIM1REV2E1eUowUWdvYkFvbHdSd3kw?=
 =?utf-8?B?Uk5jbTVYeUg2N1RlUGFtcUIvbEVBVE02a3UzbFo3ajlSeTBRb1Z2TGhiSmpP?=
 =?utf-8?B?Ry9RY2g2NDFkNXJYOTIxQWllQjdMWERnOHZMaXZLelR5QjkyL0l5Mnkrd3ZU?=
 =?utf-8?B?dC81NWRacTUyMUI2OVZsb3lvRlBMKzhKOFBTQWpFQjUxamFzeE9tdHo1R3Nr?=
 =?utf-8?B?dDNjMDViQTlIbmw3eGdrOVN4eTVRR0dFQnpCNnFkOWQ2eTdSWDE3WHU1Mno3?=
 =?utf-8?B?cGVEWkNHU2pYWWNyOVgzQkJGRm9GZW93dHFTRkpjVVNLcWR2dkhuYXFZMnBx?=
 =?utf-8?B?TFBFaUZnSjloUmhOeDFWZTlXcDY5L1NXMGNISExxdEpwUVJDTXZjeExmZDA1?=
 =?utf-8?B?Slh4djgrNGdCalV4OVQzUGg1UjNCdGErS1VrYWJOcHFUNW5odXFnZUlUQ05E?=
 =?utf-8?B?RGQ5cHlGN1lUbG45SFBVbFBueGFLU2h3eWZ2SzR5L2dQUmFXdUNwZWFXRTFM?=
 =?utf-8?B?VUVoZXdHUTNRMEJOSG5UdGI1S0k4Sk9od2pFbGZnc3h0YlhtaXhMc2Y4a2Jn?=
 =?utf-8?B?N1RRcjJ3RTEvaHRUVFpzQS9Wc2lhMGY5NndCSEFXL04reTF2ZWlBYnBjRVNG?=
 =?utf-8?B?S09rTnVMbDhRamJNQmp6ZExJUGtPOHQyNFdxdVdkcGxqY1VLVmkwbENoelZy?=
 =?utf-8?B?dlZ5M2pMRENjMmluMTl1dUxHMHhXOVZoQitCYnREbmt3NEdpSXJaREp1YjhH?=
 =?utf-8?B?VDZ3TFhqY2dsNk11SjhaQXhWaWRmaVcvdGlHanluUGZMelBTVitEQk0xUVhV?=
 =?utf-8?B?SkJtUEJmNXU1dEg3ZUtZQU1pWHlVc0NHUS9JOHo3eW5hV20wb2dNQTZJWDZW?=
 =?utf-8?B?dFFCMklaQjNsSno2a2RocVFPRUFUcm4wTU1ieGhBajZHN3pqZFU5eHRhMENV?=
 =?utf-8?B?ODA2MkxKUDlkQ05zOUJIWGpYQ3I0UzJxNGZScDRCUEdIb3B3SkhNSHRrSStM?=
 =?utf-8?B?NjJjVG1hZ25tc1d1QjRJSmFDYmdDVWVuZUV6S2p2cVJkNG5Kb28zTWVObDJI?=
 =?utf-8?B?QWdQdlBnOE5tdEtQRXNWV3BNQ2NBaElrVlI3Ymo2d29xWm8yTG1RQjdGRk85?=
 =?utf-8?B?ZERmMEJqN2xPNzVzUEN3czVyanVjeUhTNTdEdGhTZlBES0xpYTlrTzRlM2E5?=
 =?utf-8?B?QkZ5dTZjNlhsbFMxRFNMdGU0TnlGQzh2eE4xYnNRVlhramtoWDR2YVZrOVZ6?=
 =?utf-8?B?VzdWUXVqbDlGcm5tcGQwOGgwRUNETkFkTDk4NVZUV2VSaG9RK1F2WU5NazM1?=
 =?utf-8?B?MHZmT010VGhWOTUwZXNFS3pteDlSSkRJUjhwbFNWVUIxWTN4L1NxQzN2eHBM?=
 =?utf-8?B?NmMweThxTGRsWVJFN0dhNmdaZHdIQitjQmFUL2U4cC81bFVYMW1nNFg0R0pp?=
 =?utf-8?B?bEJ2SzdUWC81eG11VDJ4eWNnSVJEY29wL2k5cUd0ZGJ4NUwyWXVkSDFhZVFk?=
 =?utf-8?B?MmtUb2hXK1cvNmlrQkYzWVVaN0tHUVQzWnV2N3A4SFBsTnl2NmkzNnhOeW5r?=
 =?utf-8?B?QlVUNm5uckxtckhjcUV6SzdHZ1I4THBqTDFPc3VDalRTVHd0OExHR2hiNDdw?=
 =?utf-8?B?aGdHeEpOWTlwaEJoaVBmZ1JncEZmbmpLSEhLNTllai9UaFdOTjUyakNhMG85?=
 =?utf-8?B?M1VqVExCNWxOQnNsYVJGK2xiaUt3dGhMUVJJTGlreXh0V0EzWFJQWDRENHRH?=
 =?utf-8?B?anVWaGN4cXdvMjVpa0k3L3RsZ3VWeW10aXNQTGxDbUwzY1NhVGE1SUowN3hD?=
 =?utf-8?B?ZTA1YmVQOGEvTHJBdXhkSkM0MGoxWGZ1cDJXUmVXclB6bTVzTHFtQ0Q0anhW?=
 =?utf-8?B?aHRWK3c3NE1CSzRlcGQyZVZsYXdWK0JGcDh2MW4ydnc3bjVKN21jeWxhS00r?=
 =?utf-8?B?TjhDVUV1eGIwWDZhRXdsSlFVZmdla1E1UXdEL1JKM2s2WGV4SHRNcmZNRWhH?=
 =?utf-8?B?VXBiS2h2RmhnY0I2b0FpMSsxUmI2VXRKeVVyQ1Z1a0I0TGp1T1M0NnJrVnRn?=
 =?utf-8?Q?Ifof4DmnnVNELwN8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <21A19D20C66FE548B67E48CAA665CD9C@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: h8QOO3s4FcoXTAuDMbc78HO9EX+CkmzL1WyNx0GsCOrvUOXIzgLsrk3L74saiw2d62crciZUaR1Dec3cWnUC0ARPjXUUNgSM9jdOAlEVSyALFsZzE6ru1fUTaw1jZ4254WTxnHETjrHxR+XiVeBqvfN8iMBJh0bf/fxdpbPbLSaio7wEucSbEQkOj8f7xaGomDFz29dCrWzrdHvi9Q0G+Zdlp5WEhTVacu8xw1w6u9wUp/6tUbtn75YwNq6lRvP9OAKEhr3rneKWtJADgJOdttiOL4bfwikJsrx3NrQsSOJddlv0GUMIpIjw8E9hdeRQNA+hPYrUlPH/Y5AogtTcng==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB5162.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea135bda-1fba-4044-5423-08df4f37cc1f
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 23:15:17.5726
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 40XEgLYxmKNX2IqlMU94x09YSiReTcnY7gifo9LjRQau5huJvZNpN1O4DKItIyeGMwVpHHsor7+qEV+Ukd8n+1XiVKJwbWNSIyY44aVdMXA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB379463
X-OriginatorOrg: intel.com

T24gU3VuLCAyMDI2LTExLTI5IGF0IDE1OjI5IC0wODAwLCBCYXJ0IFZhbiBBc3NjaGUgd3JvdGU6
DQo+IElmIGRvd25fd3JpdGVfa2lsbGFibGUoJmRheF9kZXZfcndzZW0pIGZhaWxzLCBzaXplX3N0
b3JlKCkganVtcHMgdG8gdGhlDQo+IGVycl9kZXYgbGFiZWwgYW5kIGNhbGxzIHVwX3dyaXRlKCZk
YXhfZGV2X3J3c2VtKSBvbiBhIHJ3c2VtIGl0IGRvZXMgbm90DQo+IGhvbGQuIEp1bXAgdG8gZXJy
X3JlZ2lvbiBpbnN0ZWFkIHN1Y2ggdGhhdCBvbmx5IGRheF9yZWdpb25fcndzZW0gaXMNCj4gcmVs
ZWFzZWQgb24gdGhhdCBlcnJvciBwYXRoLiBUaGlzIGxvY2tpbmcgYnVnIHdhcyBkZXRlY3RlZCBi
eSB0aGUgQ2xhbmcNCj4gdGhyZWFkLXNhZmV0eSBhbmFseXplci4NCj4gDQo+IENjOiBEYW4gV2ls
bGlhbXMgPGRhbi5qLndpbGxpYW1zQGludGVsLmNvbT4NCj4gQ2M6IFZpc2hhbCBWZXJtYSA8dmlz
aGFsLmwudmVybWFAaW50ZWwuY29tPg0KPiBDYzogRGF2ZSBKaWFuZyA8ZGF2ZS5qaWFuZ0BpbnRl
bC5jb20+DQo+IENjOiBBbGlzb24gU2Nob2ZpZWxkIDxhbGlzb24uc2Nob2ZpZWxkQGludGVsLmNv
bT4NCj4gQ2M6IG52ZGltbUBsaXN0cy5saW51eC5kZXYNCj4gQ2M6IGxpbnV4LWN4bEB2Z2VyLmtl
cm5lbC5vcmcNCj4gRml4ZXM6IGMwNWFlOWQ4NWI0NyAoImRheC9idXMuYzogcmVwbGFjZSBkcml2
ZXItY29yZSBsb2NrIHVzYWdlIGJ5IGEgbG9jYWwgcndzZW0iKQ0KPiBTaWduZWQtb2ZmLWJ5OiBC
YXJ0IFZhbiBBc3NjaGUgPGJ2YW5hc3NjaGVAYWNtLm9yZz4NCg0KUmV2aWV3ZWQtYnk6IFZpc2hh
bCBWZXJtYSA8dmlzaGFsLmwudmVybWFAaW50ZWwuY29tPg0KDQo+IC0tLQ0KPiDCoGRyaXZlcnMv
ZGF4L2J1cy5jIHwgMyArLS0NCj4gwqAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDIg
ZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9kYXgvYnVzLmMgYi9kcml2
ZXJzL2RheC9idXMuYw0KPiBpbmRleCBlNDBjMjU0MDFjZjAuLmZjODNiZTVkNjY2MyAxMDA2NDQN
Cj4gLS0tIGEvZHJpdmVycy9kYXgvYnVzLmMNCj4gKysrIGIvZHJpdmVycy9kYXgvYnVzLmMNCj4g
QEAgLTExMjksMTEgKzExMjksMTAgQEAgc3RhdGljIHNzaXplX3Qgc2l6ZV9zdG9yZShzdHJ1Y3Qg
ZGV2aWNlICpkZXYsIHN0cnVjdCBkZXZpY2VfYXR0cmlidXRlICphdHRyLA0KPiDCoAl9DQo+IMKg
CXJjID0gZG93bl93cml0ZV9raWxsYWJsZSgmZGF4X2Rldl9yd3NlbSk7DQo+IMKgCWlmIChyYykN
Cj4gLQkJZ290byBlcnJfZGV2Ow0KPiArCQlnb3RvIGVycl9yZWdpb247DQo+IMKgDQo+IMKgCXJj
ID0gZGV2X2RheF9yZXNpemUoZGF4X3JlZ2lvbiwgZGV2X2RheCwgdmFsKTsNCj4gwqANCj4gLWVy
cl9kZXY6DQo+IMKgCXVwX3dyaXRlKCZkYXhfZGV2X3J3c2VtKTsNCj4gwqBlcnJfcmVnaW9uOg0K
PiDCoAl1cF93cml0ZSgmZGF4X3JlZ2lvbl9yd3NlbSk7DQoNCg==
