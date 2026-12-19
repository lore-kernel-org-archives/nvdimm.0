Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.75.33.185
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797638960;
	b=upW6wY82u2Xb/OesklFBlSOfjCQo8pPJogYx2y/Zd4b4eNpXQbYbgt/syNLwbr0ERst9
	 E9Q10KYNbZi2GzdNSBtkNsycm7ezea6CCwXeU1UAqmSYXdG/80Y2bNhko6/6Tniomksgc
	 gS6/5NTb+soz8St+g1uL+GMq6Y4YVqngJ+ywBGSUUJDFCvFXhIbFXGqaFwO/XfGAC6dkM
	 +0lOebf2zv1z0MkyMql6k6+6pyEyXMrZc2nA2tYPRx2jPyb8KeP7+IbuW+ORvn0G9lrRS
	 MVjwIOz5XAcO+gSAS7dVHYp4W0fXsBzjVpoleImR062KhRv9RoRC7ivAXiamRjV5WVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638960;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=gSl5LjcEizccqQUrBvW9FYkT4uVtrwccJHlagfG3t5E=;
	b=FbR0yWItYzTvvJyBIzD/WmV8G/6PMXPqqwEdBNQgboCtMziF9kUo2iDYL/islG3dZQZu
	 ON4oppCXFOd9T8ffMqu72U7HnGODA65Rx4nd1vvYtfgaaOuXwy6MiR+6QkogbTmDjreln
	 CFSsaPv4auNsrBNZtOwwH4XamBWRvUwCWSmtltrHdZTDdm/CZZbm0WU7cDko6j/lCGio9
	 kr1qruYK8zaG2TmQ7hkqBfDzitr00vSPi0j5odm8vLJV2Vka3mB7DNpDNDUWMX6AgYAZ6
	 POFvk6uxKgam+0RLcJrP8oHSq+CXr3Zs29yMRNm+fHae2GbIW/nKwkZ8K/L3UvW7S9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=g1Hq+lOq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.75.33.185
Received: from fra-out-007.esa.eu-central-1.outbound.mail-perimeter.amazon.com (fra-out-007.esa.eu-central-1.outbound.mail-perimeter.amazon.com [3.75.33.185])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC6E606A32D;
	Sat, 19 Dec 2026 00:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC6E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=g1Hq+lOq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797638957; x=1829174957;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=gSl5LjcEizccqQUrBvW9FYkT4uVtrwccJHlagfG3t5E=;
  b=g1Hq+lOq6eGE85ic8ZMZL4IGBxhvSEGFPpuOaKieakMUjWrvnAAbYjli
   m1WURkWteQ5Kg8d9F+zPxUOO/Lt/yNsjuzz/vKfrS5ApLYaXSletL34zj
   2Tddxpj2aq3w0hUrUwz3FVXyWllZ2Vpi82QZTssiFoIQfZbY3jIGqiC0D
   34gNak9Ih4y2E7WLsRn+oFPLU6Swo8tjb8m/4DzKBMMsZ9IDqU3ghT8jR
   8lNR4smgLkf2NfP00/KvIGUjpdIla4pptDnWar+SBzzf4csTVZK1C+JfR
   Lqui+/C+V0wL0Q54fZPA4A9xujo/JjfHWJQ8ZLrjyBYXB2rSZHbR7hp2/
   g==;
X-CSE-ConnectionGUID: 4bgHfn9cS4mhiYjmaOgSLw==
X-CSE-MsgGUID: c/FwTHAlTNeLTZQhf/GHpA==
X-IronPort-AV: E=Sophos;i="6.29,114,1794873600"; 
   d="scan'208";a="24964754"
Received: from ip-10-6-3-216.eu-central-1.compute.internal (HELO smtpout.naws.eu-central-1.prod.farcaster.email.amazon.dev) ([10.6.3.216])
  by internal-fra-out-007.esa.eu-central-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 00:09:13 +0000
Received: from EX19MTAEUA001.ant.amazon.com [54.240.197.233:12243]
 by smtpin.naws.eu-central-1.prod.farcaster.email.amazon.dev [10.0.9.222:2525] with esmtp (Farcaster)
 id 9dd789b6-c002-44c7-8210-46cd354f82b2; Sat, 19 Dec 2026 00:09:12 +0000 (UTC)
X-Farcaster-Flow-ID: 9dd789b6-c002-44c7-8210-46cd354f82b2
Received: from EX19EXOEUC002.ant.amazon.com (10.252.51.145) by
 EX19MTAEUA001.ant.amazon.com (10.252.50.50) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 19 Dec 2026 00:09:12 +0000
Received: from EX19EXOEUB001.ant.amazon.com (10.252.51.80) by
 EX19EXOEUC002.ant.amazon.com (10.252.51.145) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 19 Dec 2026 00:09:11 +0000
Received: from FR5P281CU006.outbound.protection.outlook.com (10.252.51.199) by
 EX19EXOEUB001.ant.amazon.com (10.252.51.80) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Sat, 19 Dec 2026 00:09:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JQWGM6VK+Q2sLt6y3k2FA5zeV+C8MOYv1LqJ5DN3+iqKkiPTthlOcAtT4NfZBStoFLcZaKUdvOvBcg3eK8yBSmk83yiwuHalt+LY9t9Jj21waNtzWUJRzPs2CnIrWLQrzl2OOIBshhEC5llxY6EsQ24sdb6SuPpn0OEEcIlVE2n5UqGHtVr0vs9k6nxJTS+Mmk+x6hhsZBj1FcLe8mNFxdcJkzo9rTE/BJP5wDTMZYfkNhPeA9+Z69Lp5gYbexsDmsGo6KALVYeQZUpEagNLmleQUYHusXNMS2x/x4Yy+bvUqAF0j/uzHvL0A99NbjquI41EsT8N2r3ri1qiDLKBIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gSl5LjcEizccqQUrBvW9FYkT4uVtrwccJHlagfG3t5E=;
 b=IEPK896wmdJLiHO+bo4tuNUEy5qgn9Sa/W2F0ZsnvCxSBxjC0LKRQGl1YhbKe50aExRKWtlMgpkdSZQvx91UvRY1vnKq/SNtdHjFKF+EEO8moX5XuwM2MxFLB7h7K3+zitt7mug2/Khf4uVRbqKf7bABO+RLXDncHg49eMVXEQijOkMNcAN7ImjEVz2yvfefbmSdTfT2z2cO0BKyZIaPkgxXpOG/+4hj7dU3KvCutgPKOcdtCDRgfkVozkNrJtYRNb06bNLCinpVQOIKj1GD9y8X+2zdkIr21znAc0VDDwo8+fUsVd4MiWIQY6kXMY1mNTcLOiLySjCG0w/EITcJPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.de; dmarc=pass action=none header.from=amazon.de;
 dkim=pass header.d=amazon.de; arc=none
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:20d::13) by FR3PPF4041D3BB2.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d18:2::134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 00:09:08 +0000
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d]) by FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d%6]) with mapi id 15.21.0731.010; Sat, 19 Dec 2026
 00:09:07 +0000
From: "Graf (AWS), Alexander" <graf@amazon.de>
To: Jiaming Fan <fan.jiaming@hotmail.com>, "Wise, Jasper"
	<jaspwise@amazon.co.uk>
CC: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com"
	<jasowangio@gmail.com>, "eperezma@redhat.com" <eperezma@redhat.com>,
	"xuanzhuo@linux.alibaba.com" <xuanzhuo@linux.alibaba.com>,
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
	"nh-open-source@amazon.com" <nh-open-source@amazon.com>,
	"stefanha@redhat.com" <stefanha@redhat.com>, "pbonzini@redhat.com"
	<pbonzini@redhat.com>, "parav@nvidia.com" <parav@nvidia.com>,
	"pasic@linux.ibm.com" <pasic@linux.ibm.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "airlied@redhat.com" <airlied@redhat.com>,
	"kraxel@redhat.com" <kraxel@redhat.com>, "dmitry.osipenko@collabora.com"
	<dmitry.osipenko@collabora.com>, "gurchetansingh@chromium.org"
	<gurchetansingh@chromium.org>, "olvaffe@gmail.com" <olvaffe@gmail.com>,
	"maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
	"mripard@kernel.org" <mripard@kernel.org>, "tzimmermann@suse.de"
	<tzimmermann@suse.de>, "simona@ffwll.ch" <simona@ffwll.ch>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
	"axboe@kernel.dk" <axboe@kernel.dk>, "linux-block@vger.kernel.org"
	<linux-block@vger.kernel.org>, "pankaj.gupta.linux@gmail.com"
	<pankaj.gupta.linux@gmail.com>, "nvdimm@lists.linux.dev"
	<nvdimm@lists.linux.dev>, "rusty@rustcorp.com.au" <rusty@rustcorp.com.au>
Subject: Re: [PATCH v3 00/14] virtio: support devices that own their virtqueue
 memory
Thread-Topic: [PATCH v3 00/14] virtio: support devices that own their
 virtqueue memory
Thread-Index: AQHdj00qawxJPGBC9Ui1yoD1b8gIDA==
Date: Sat, 19 Dec 2026 00:09:07 +0000
Message-ID: <2cfc89b9-a1cb-415e-9c0a-914fa142f081@amazon.com>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <OS3PR01MB10251716E797CDB6D391C33DFE75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
In-Reply-To: <OS3PR01MB10251716E797CDB6D391C33DFE75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FRVP281MB744463:EE_|FR3PPF4041D3BB2:EE_
x-ms-office365-filtering-correlation-id: 8605cbff-0594-4356-e9ed-08df5d644cf1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|56012099006|5023799004|4143699003|11063799006|261009223027099003|6133799003|13003099007|38070700021|22082099003|18002099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021135927099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: ljAAc3LwdJKA/v/pc/9dpF24Yk8pNiUa7OEaF10F93c4GsfvLwi59iyIz8CXn9gg66kEvEn1PU8wikt5aIWtJ06sAUfhOOEwroKUnyL3tjeaOSQ+hDvcmHkbtTbYXt5rQJ0RCm+/xtA1SqETUgmvW1Pe78rNgTBbR3byVCi3ZIMyeB0vNB7zDbpkq2dTZSHSVPOLjpB+RaH01fCR6daZ/S4YhOeKy2QtiISlmevGa+jBizTUOhGes9sCbSv2aQrSd0dxKsxxnGCXAl5Hc+3UC69pttLH5MupFoSRAdaD3Xn7N3ZZHuzxwu+TH/XDkyVB+njjQ5+jEwXIeHj/WDQXFBO29uPlOk38nKH0UzA0DtVEEOl2bxzBE0CJvYtUGdEmLGUYsZyXLRFfySPEmZrJHxZPodFLI1nU8MN1pIJIM6hgCqnw3AQvHbhGLoxS7Mumexh44ko7kILoZxDHl5Tz5cC0KxPCRkaFbUrYjnHr3ijYwk1/ssyWUDo8TJLJ75fWwh087Ys6kXRgKenjd4KLu5aHtuwq4NsygmK2VxH6lwhovftG/DEL8lDKQ1Y+wmQmPa1HhwL/pK4q4UstMn07MOCrJQ+yBDD1oQK24bo7taODuL0ZMACvmWuhvNpKkSN7H2p/IeCQhSB3s9IjR6KLI9mwBIYRBprTAdiQzPQfNzc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(56012099006)(5023799004)(4143699003)(11063799006)(261009223027099003)(6133799003)(13003099007)(38070700021)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021135927099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N1lmWGh2a2xCOWtoOXJ4MjRKRHBhQnFLSmJ2T0J1c09NM3N5L0E4L3huYnhG?=
 =?utf-8?B?a1N1UkFibFZ0M1JuKzRqenplK2dRczA1SmNkcFovTFJteTRkbnMrY3phZEwy?=
 =?utf-8?B?WlFNTE92amJTMTFYNVF2UzBOMFl1WWJXRHVvdis4SndFT1VhQUNKQ2hLNm44?=
 =?utf-8?B?Wm9UWjJucGgrOXg5LzBnMUxRQUxmQ1Q5ZTVKUFFVNTdlYVZWdVR3TkxTK3Bx?=
 =?utf-8?B?TmJUd3BNWkdQbGVMZ29tM2hZMnhwM1kvdUw2ZnpvTTdieHUvVTE2SHB4cER2?=
 =?utf-8?B?eHFiYnlhZ2dlbTJ1ZWFDMGhiU0t6dWVUbVRaOVpSSGhKYmsySm1kdEtHRUts?=
 =?utf-8?B?QllYRUttRHVPYTR0MVg0S2xUYlFja0hGcDdqL3RkWEV3bHpZb0RHYnFVUmRp?=
 =?utf-8?B?K1FMQTVGcVpQdUhpRVZPV09XbFJEeTJGTVZjRExpRWhGSlZ1ejRuVHZqTjda?=
 =?utf-8?B?Mndic01XYVpvVk5ibHo1L1BxQWpNOFpYQ21WaFRjQ1RYbTRobU53cE1mWnkx?=
 =?utf-8?B?TmdQVUU5anZhUU5LYzRES2Jkakt0MEd6L2I2SFRjdDNmOUE3aFpSUTBCNzB3?=
 =?utf-8?B?TExHNkxEdVZmdmVaS2JNWUN4SXY4NTdaSmFqZWhLNHBrVXY4cUNFM0RjWCsx?=
 =?utf-8?B?Yi85b1dsR1ZtVjR5VHNQU1pPdFQvU3hhdWp2bmRPUFh4NnhzUkFJeWR3bmlQ?=
 =?utf-8?B?TVZvS1BUOVpGbUZTckxJZnBDd01Va1ZWN1ZoL3NQRkp4TFkvU2I5OGxaM01z?=
 =?utf-8?B?UHFGWC9lVzY4WVZxeVMwWHVFTzU4OHlEcC9vQk5DMU44Q05pK0hIdTRiVHFF?=
 =?utf-8?B?WDFOdENHZktiSEZmdEp6Zml3WTNBanJ2ekpXeUQxTVcwOEZ4aTl6MDFleENn?=
 =?utf-8?B?QnROQ2p4eUYwK1FELzlTb1FaL2JhMm15cXZpVWNpU2JYSGxsM2dsdjEySDcy?=
 =?utf-8?B?RGlBS2hhcDVvbjZwdUpCUlpib0luaTBwS0x5MWFOdE52UWdaQ2Y0TDJPWUhL?=
 =?utf-8?B?QVYwbGluZE5LbEJ1ZFFRb2xWT1VRVkFGeSs3N3kwc3lRanB2eFNFdmZkTkcx?=
 =?utf-8?B?aU53SkZqSmNMYmlJUkR5dnhyYjVrWE5JMEhscFZXS0FQVm5tYjloUzVua3BU?=
 =?utf-8?B?eVorSjkrSWV1ME5OVW1EL3dQajJDZGtOMDkvTGMzMkhOQzRMWmZGTEZqNlUx?=
 =?utf-8?B?TFlwWU9NUFpvMnpHR0ZVTUgzRFFSK0tiQkUyaWdCUGQ1TzlET2l0VjFBRjVG?=
 =?utf-8?B?Ly9qN0dOaGM3V1pyOVhuNk9MaGUxQUJreEpMMUNwSVpiK0FjS2lnWHhYazln?=
 =?utf-8?B?WmZLb3NadFErMHJSTXFST1hxUko3NnlsaFVVMGZWbkNEYVhxQzNqMWtSWkJo?=
 =?utf-8?B?a3pCUms2aHU1b3ZDRnhldzAwVUFpdEF5VEpyNnpXWnhXRENmM29BT3cwTWJm?=
 =?utf-8?B?bEsxSFJlK1FVdUdSdTc0Wk9DaEF6MTY5Y0w1WE9lQXJ4ODVRWVJJSktKSlRP?=
 =?utf-8?B?bGNzZ0dOblduVlBOR0EzZDV2V0YrUzBGalVTQWFQVitvbW82MVdlM3pJMkRn?=
 =?utf-8?B?bmF4SEJUZWhUYWVLSFhjc3RJbXAwd1VzeXp6d09DN09SdlRLN256Y3dtdGxX?=
 =?utf-8?B?bmVHdWlENTNsZ25NYWoxS0xFWDNYdGwzUUE2c1B0cHRjOEJzb0RLdDZOaGJC?=
 =?utf-8?B?bE90dno2bXd2TndXeEZQNnpsMzlFZ1dtMEhHU1pjc3dES1VWOUgrNXNoa3lZ?=
 =?utf-8?B?SVhuMzczbUlvQTBJcDJjTVl5RjRObGhITVdoVk1IakczdzU0WEFwTWF2RTJW?=
 =?utf-8?B?QkpWQWFlMGdsL3pnSkNOS29wSGk1dEdZS25GMWpqb29aQk42MTJFTGZBZkZ1?=
 =?utf-8?B?UzhGZFMvTGIySkFlaW9ZdFArdTBqL3hGREU2NmNTSnk2MTJ4bUwvVFJtVFZt?=
 =?utf-8?B?M3duOVEvVDl3MVd1eFdHc2FqV3ZlUzZ0K1hCSFZ5UVJCeHdURFArMmdRVnhJ?=
 =?utf-8?B?TDBya0laeVFkMGxkTFFZamc1VkFuZlFVQVVPYkExd3gyclUyY056bjVqNy9v?=
 =?utf-8?B?ZFlSbVhXU3diRmZ3NlpRaUJtZXpHSCtXc2trTEFjdlVsUUdSN0k4aG5kNE4x?=
 =?utf-8?B?Z1NBNUg5ZDFMK0p2RmRhUW5nUUEwb0ZxU0E1cS9MQ3QxSDBDZFhUMDlXM25W?=
 =?utf-8?B?MDIvTm5DZEhoUkNubk9XWGhDRmxjVVBaMnlVKzhQaEtCRlZEaDBSejZTUHRC?=
 =?utf-8?B?cGNUNi9oWjN4K0IvUjJQUkhiRUZkM0VrZjJoL2dsNXRPYVJHaC80bDI5YzZN?=
 =?utf-8?Q?D09vmukmyu/j+mtpYe?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2D01D412598FC04F9543972AC2243513@DEUP281.PROD.OUTLOOK.COM>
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
X-Exchange-RoutingPolicyChecked: S6CmfnDY1pP1ZpOb/EkE7hO1b63E0zi6qfaBswNxViqagTdFjLNXJwLsRrGMPIsxhYNv4MLyE8FECFdCp4HYtcstEPMVO8DOE0C0qQ9w50FwWT3X9xcP2H4yMVwOkz7jDWofnb6J+ylNMQHQLIhLBKVCJYs+LpKOl33tGu5uAeTi0yNOukSYBdvsq9bpiYbLQqJVwsB4fuSevRXaVNJVa9nGmzTDCzgqu5ADSgTD32ukrgNw6aP5Ed/37L5u79U0A0OC/OCWVvDOZDHQ6exAn3M0yHnob/mrL+cvz6KA0fHif1s0NA1vdji0InUdmk0N4gPOpi4C3dCelFs8/9brxA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 8605cbff-0594-4356-e9ed-08df5d644cf1
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 00:09:07.8843
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wPzEOdWI07WZIAtPMTE7nAmi5faBwtAOsu0VwAe1pmUj5BZ/1LBYkmGsHYpvNpJ/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR3PPF4041D3BB2
X-OriginatorOrg: amazon.de

SGkgSmlhbWluZywNCg0KT24gMTguMTIuMjYgMTU6NTMsIEppYW1pbmcgRmFuIHdyb3RlOg0KPj4g
VmlydGlvIGRyaXZlcnMgdXNlIGd1ZXN0IG1lbW9yeSB0byBiYWNrIHZpcnRxdWV1ZXMgYW5kIHRo
ZWlyIGJ1ZmZlcnMuDQo+PiBUaGF0IG1lYW5zIGEgVk1NIG5lZWRzIHRvIGJlIGFibGUgdG8gbWFw
IGd1ZXN0IG1lbW9yeS4gVGhhdCBpcyBvayBpbiB0aGUNCj4+IG5vcm1hbCB2aXJ0IGNhc2UuIEl0
IGdldHMgaWNreSB3aXRoIGNvbmZpZGVudGlhbCBjb21wdXRpbmcgKHdoZXJlIHdlIHVzZQ0KPj4g
c3dpb3RsYiBhcyB3b3JrYXJvdW5kKSBhbmQgaXQgZGVmZWF0cyB0aGUgcHVycG9zZSBvZiBpc29s
YXRlZCB2aG9zdC11c2VyDQo+PiBiYWNraW5nIGRldmljZXMsIGJlY2F1c2UgdGhleSBlbmQgdXAg
d2l0aCBmdWxsIFJBTSBhY2Nlc3MgdG8gdGhlIGd1ZXN0Lg0KPj4NCj4+IFNvIGluc3RlYWQsIHRo
aXMgc2VyaWVzIHByb3Bvc2VzIGFuIGV4dGVuc2lvbiB0byB2aXJ0aW8gd2hpY2ggYWxsb3dzIGl0
DQo+PiB0byBnaXZlIGVhY2ggdmlydGlvIGRldmljZSBpdHMgb3duIGRlZGljYXRlZCBtZW1vcnkg
cmVnaW9uIHRvIGNvbW11bmljYXRlDQo+PiB3aXRoIHRoZSBob3N0LCBjYWxsZWQgRE1CIChEZXZp
Y2UgTWVtb3J5IEJ1ZmZlcikuIEEgdHJ1c3RlZCBoeXBlcnZpc29yDQo+PiBjYW4gZm9yY2UgRE1C
IHRvIGJlIHByZXNlbnQsIHdoaWNoIHRoZW4gZW5hYmxlcyBzYWZlciwgbW9yZSBpc29sYXRlZCBh
bmQNCj4+IHJlc2lsaWVudCBjb21tdW5pY2F0aW9uIGJldHdlZW4gZ3Vlc3QgYW5kIGhvc3QuDQo+
Pg0KPj4gV2l0aCBETUIsIHRoZSBkZXZpY2UgcHJvdmlkZXMgYSBzaGFyZWQgbWVtb3J5IHJlZ2lv
biB0aGF0IGJvdGggcGFydGllcw0KPj4gYWdyZWUgaXMgdGhlIGZ1bGwgbWVtb3J5IG1hcCBib3Ro
IGhhdmUgYWNjZXNzIHRvLiBBbGwgbWVtb3J5IG9mZnNldHMNCj4+IHRoYXQgcHJldmlvdXNseSB3
b3VsZCBoYXZlIGJlZW4gaW50byBndWVzdCBSQU0sIGFyZSB0aGVuIG9mZnNldHMgaW50bw0KPj4g
dGhpcyBzaGFyZWQgbWVtb3J5IGJ1ZmZlciByZWdpb24uIE9uZSBuaWNlIHByb3BlcnR5IG9mIHRo
aXMgaXMgdGhhdCBpdA0KPj4gaXMgYSBnZW5lcmljIG1lY2hhbmlzbSBpbiB0aGUgdmlydGlvIHRy
YW5zcG9ydCBsYXllciwgc28gaGlnaGVyIGxldmVsDQo+PiBkcml2ZXJzIHdvcmsgdW5tb2RpZmll
ZC4NCj4+DQo+PiBUaGUgb25lIGV4Y2VwdGlvbiBpcyB2aXJ0aW8tZ3B1LCB3aGljaCBhdHRhY2hl
cyBndWVzdCBwYWdlcyB0byBhIHJlc291cmNlDQo+PiBhcyBpdHMgYmFja2luZy4gdjYgb2YgdGhl
IHNwZWNpZmljYXRpb24gcmVxdWlyZXMgdGhhdCBtZW1vcnkgdG8gbGllIGluDQo+PiB0aGUgcmVn
aW9uLCBzbyBwYXRjaCAxMSBoYXMgdGhlIGRyaXZlciBkZWNsaW5lIHRoZSBmZWF0dXJlLg0KPj4N
Cj4+IFN3aW90bGIgY291bGQgYmUgdXNlZCBpbnN0ZWFkIHRvIGNyZWF0ZSBpbmRpdmlkdWFsIHBv
b2xzLiBCdXQgdGhhdA0KPj4gYXBwcm9hY2ggaGFzIG11bHRpcGxlIGRvd25zaWRlczoNCj4+DQo+
PiAxLiBTd2lvdGxiIGlzIGFuIE9TIHByaW1pdGl2ZSB3aGljaCBpcyBub3QgYXZhaWxhYmxlIGlu
IGFsbCBPcGVyYXRpbmcNCj4+IFN5c3RlbXMuIERNQiBob3dldmVyIGxpdmVzIGluIHRoZSB2aXJ0
aW8gdHJhbnNwb3J0IGxheWVyLCB3aGljaCBtZWFucyB3ZQ0KPj4gY2FuIGFkZCBzdXBwb3J0IGZv
ciBpdCBpbiBhbnkgT1MgaW5kZXBlbmRlbnQgb2YgZ2VuZXJpYyBsYXllcnMuIFRoaXMNCj4+IGhl
bHBzIHdpdGggV2luZG93cyBzdXBwb3J0Lg0KPj4NCj4+IDIuIFdlIG11bmdlIERNQSBzcGFjZSB0
b2dldGhlci4gRE1CIHByb3ZpZGVzIGEgc2VwYXJhdGUgRE1BIHNwYWNlIHBlcg0KPj4gdmlydGlv
IGRldmljZS4gVGhpcyBtZWFucyB3ZSBjYW4gZm9yIGV4YW1wbGUgaW1wbGVtZW50IGEgZGV2aWNl
IGluDQo+PiB2aG9zdC11c2VyIGFuZCBnaXZlIHRoZSBpbXBsZW1lbnRpbmcgcHJvY2VzcyBvbmx5
IHZpc2liaWxpdHkgdG8gdGhlIERNQg0KPj4gcmVnaW9uLCBub3QgYWxsIG9mIGd1ZXN0IG1lbW9y
eS4gVGhhdCByZWR1Y2VzIHRoZSBleHBvc3VyZSB0aGUNCj4+IHZob3N0LXVzZXIgcHJvdmlkZXIg
aGFzLCBpbXByb3Zpbmcgc2VjdXJpdHkuDQo+Pg0KPj4gMy4gRGV2aWNlcyBjYW4gb3B0LWluLiBB
IGh5cGVydmlzb3IgY2FuIGNob29zZSB0byB1c2Ugc3RhbmRhcmQgdmlydGlvDQo+PiBzZW1hbnRp
Y3MgZm9yIHNlbGYtaW1wbGVtZW50ZWQgZGV2aWNlcyAoZS5nLiBOU00pLCB3aGlsZSByZXF1aXJp
bmcgRE1CDQo+PiBmb3IgZGV2aWNlcyBpbXBsZW1lbnRlZCBieSBsZXNzIHRydXN0d29ydGh5IHBy
b3ZpZGVycy4gVGhlDQo+PiBub24tdHJ1c3R3b3J0aHkgZGV2aWNlcyBkbyBub3QgZ2V0IGFueSB2
aXNpYmlsaXR5IGludG8gdGhlIHRydXN0d29ydGh5DQo+PiBvbmVzLCBldmVuIHdpdGggRE1CIGlu
IHBsYWNlIGZvciBib3RoLg0KPj4NCj4+IEFub3RoZXIgb3B0aW9uIGlzIHZpcnRpby1pb21tdS4g
VG8gcmVzdHJpY3QgRE1BIHZpc2liaWxpdHksIHZpcnRpby1pb21tdQ0KPj4gYWxsb3dzIHRoZSBn
dWVzdCB0byBvcGVuIHNwZWNpZmljIHdpbmRvd3MgaW50byBndWVzdCBtZW1vcnkgdG8gdGhlDQo+
PiBkZXZpY2UsIGJ1dCBpdCBjb21lcyB3aXRoIGl0cyBvd24gYmFnIG9mIHByb2JsZW1zLCBzdWNo
IGFzIGR5bmFtaWMNCj4+IGFsbG9jYXRpb25zIGFuZCBjb21wbGljYXRlZCBkZXZpY2UgPC0+IGlv
bW11IGNvbm5lY3Rpb25zIHRoYXQgbmVlZCB0byBiZQ0KPj4gcmVwcmVzZW50ZWQgcmVsaWFibHku
DQo+Pg0KPj4gPT0gTGltaXRhdGlvbnMgPT0NCj4+DQo+PiAgICAtIE9ubHkgUENJIGlzIHdpcmVk
IHVwLg0KPj4gICAgLSBGZWF0dXJlIGJpdCA0NCBhbmQgdGhlIHR3byByZWdpc3RlcnMgYXQgb2Zm
c2V0cyAweDQwIGFuZCAweDQyIG9mIHRoZQ0KPj4gICAgICBQQ0kgY29tbW9uIGNvbmZpZ3VyYXRp
b24gYXJlIHByb3Zpc2lvbmFsOiB0aGUgT0FTSVMgdGVjaG5pY2FsDQo+PiAgICAgIGNvbW1pdHRl
ZSBoYXMgdGhlIHNwZWNpZmljYXRpb24gYW5kIGhhcyBhbGxvY2F0ZWQgbm9uZSBvZiB0aGVtLg0K
Pj4NCj4+ICAgIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3ZpcnRpby1jb21tZW50LzIwMjYxMTA5
MTQzNDUxLjYwNTU4LTEtamFzcHdpc2VAYW1hem9uLmNvLnVrLw0KPj4NCj4+ID09IFRlc3Rpbmcg
PT0NCj4+DQo+PiBUaGlzIHdhcyBydW4gYWdhaW5zdCBkZXZpY2VzIHRoYXQgb2ZmZXIgRE1CIGFu
ZCBub3QNCj4+IFZJUlRJT19GX0FDQ0VTU19QTEFURk9STSwgd2l0aCBhIDE2IE1pQiByZWdpb24g
b24gZWFjaCBkZXZpY2UuIEEga2VybmVsDQo+PiB3aXRob3V0IHBhdGNoIDEyIGZpbmRzIHRoZSBy
ZWdpb24gYW5kIHRoZW4gaGFuZ3Mgd2l0aCBub3RoaW5nIGluIHRoZSBsb2c7DQo+PiB3aXRoIGl0
LCAxNTM2IE1pQiBvZiBPX0RJUkVDVCBibG9jayByZWFkcyBhbmQgMTYwIE1pQiBvZiBUQ1AgdHJh
ZmZpYw0KPj4gYmV0d2VlbiB0d28gdmlydGlvLW5ldCBkZXZpY2VzIGdvIHRocm91Z2ggdGhlIHJl
Z2lvbnMgd2l0aCBubyBhbGxvY2F0aW9uDQo+PiBmYWlsdXJlLg0KPj4NCj4+IFdpdGggcGF0Y2gg
MTEgcmV2ZXJ0ZWQsIHZpcnRpby1ncHUgYWNjZXB0cyB0aGUgZmVhdHVyZSBvbiBzdWNoIGEgZGV2
aWNlDQo+PiBhbmQgdGhlIGRldmljZSB0aGVuIGZhaWxzIGV2ZXJ5IHJlc291cmNlIGNvbW1hbmQ7
IHdpdGggaXQsIHRoZSBkcml2ZXINCj4+IGRlY2xpbmVzIHRoZSBmZWF0dXJlLg0KPj4NCj4+IFBh
dGNoZXMgMSB0byA1IGRvIG5vdCBuZWVkIHRoZSByZXN0IG9mIHRoZSBzZXJpZXMuIFBhdGNoIDEg
bWFrZXMNCj4+IHZpcnRpby1wY2kgcmVwb3J0IHRoZSBjYXBhYmlsaXR5IGxlbmd0aCBpdCBhY3R1
YWxseSBtYXBwZWQsIGFuZCBwYXRjaGVzIDINCj4+IHRvIDUgcmVtb3ZlIGFuIEFQSSBubyBkcml2
ZXIgY2FsbHMgYW5kIGEgc3RhbGUgd29ya2VkIGV4YW1wbGUgaW4gYSB2ZHBhDQo+PiBjb21tZW50
LiBQYXRjaCAxIGFuZCBwYXRjaCA1IGNhcnJ5IEZpeGVzOjsgcGF0Y2ggNSdzIGFyZSBvbGRlciB0
aGFuIHRoaXMNCj4+IHNlcmllcywgYSBmYWlsZWQgbWFwcGluZyBhcnJpdmluZyBmcm9tIGEgcGFj
a2VkIHJpbmcgYXMgLUVJTywgd2hpY2ggZmFpbHMNCj4+IGFuIEkvTyB0aGF0IG9uIGEgc3BsaXQg
cmluZyBpcyBvbmx5IGJhY2stcHJlc3N1cmUuDQo+Pg0KPj4gVGhpcyBzZXJpZXMgd2FzIHdyaXR0
ZW4gd2l0aCBhbiBBSSBjb2RpbmcgYXNzaXN0YW50LCB3aGljaCBkcmFmdGVkIHRoZQ0KPj4gY29k
ZSwgdGhlIGNoYW5nZWxvZ3MgYW5kIHRoaXMgY292ZXIgbGV0dGVyLiBBbGwgb2YgaXQgd2FzIHJl
dmlld2VkIGFuZA0KPj4gcmV3b3JrZWQsIGFuZCBldmVyeSBjb21taXQgY2FycmllcyBhbiBBc3Np
c3RlZC1ieTogdHJhaWxlci4NCj4+DQo+PiBKYXNwZXINCj4+DQo+PiB2MjogaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvYWxsLzIwMjYwODE4MjExNDI1LjkxMDA5LTEtZ3JhZkBhbWF6b24uY29tLw0K
Pj4gdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MDgwOTE4MjAxMC4zMjkzMS0x
LWdyYWZAYW1hem9uLmNvbS8NCj4+DQo+PiB2MiAtPiB2MzoNCj4+DQo+PiAgICAtIEFkZCBBY2tl
ZC1ieSBvbiBwYXRjaGVzIDIgdG8gNSAoRXVnZW5pbykNCj4+ICAgIC0gRHJvcCB0aGUgRml4ZXM6
IGZyb20gdGhlIHZkcGEgY29tbWVudCBwYXRjaCAoRXVnZW5pbykNCj4+ICAgIC0gUmVwb3J0IHRo
ZSBjYXBhYmlsaXR5IGxlbmd0aCBhY3R1YWxseSBtYXBwZWQgKFNhc2hpa28pDQo+PiAgICAtIERl
Y2xpbmUgVklSVElPX0ZfRE1CIGluIHZpcnRpby1ncHUNCj4+ICAgIC0gVXBkYXRlIGNvbW1lbnRz
IGFuZCBtZXNzYWdlcyB0byB2NiBvZiB0aGUgc3BlY2lmaWNhdGlvbg0KPj4gICAgLSBSZXRpdGxl
IHRoZSBETUEgcXVpcmsgcGF0Y2gsIHY2IG1ha2luZyB0aGUgdHdvIGZlYXR1cmVzIGluZGVwZW5k
ZW50DQo+PiAgICAtIFJlc2V0IHRoZSBoaWdoLXdhdGVyIG1hcmsgdG8gemVybywgYXMgc3dpb3Rs
YiBkb2VzIChTYXNoaWtvKQ0KPj4gICAgLSBTa2lwIHJlbW92aW5nIGRtYi8gb25jZSB0aGUgZGV2
aWNlJ3MgZGVidWdmcyBkaXJlY3RvcnkgaXMgZ29uZQ0KPj4NCj4+IHYxIC0+IHYyOg0KPj4NCj4+
ICAgIC0gUmVtb3ZlIHRoZSB1bnVzZWQgbWFwIHN5bmMgQVBJIChNaWNoYWVsKQ0KPj4gICAgLSBE
cm9wIHRoZSBzeW5jIG9wZXJhdGlvbnMgZnJvbSB2aXJ0aW9fbWFwX29wcyAoTWljaGFlbCkNCj4+
ICAgIC0gRHJvcCB0aGUgc3RhbGUgbWFzayBleHBhbnNpb24gaW5zdGVhZCBvZiBjb3JyZWN0aW5n
IGl0IChNaWNoYWVsKQ0KPj4gICAgLSBUcmVhdCBWSVJUSU9fRl9ETUIgYXMgaW1wbHlpbmcgVklS
VElPX0ZfQUNDRVNTX1BMQVRGT1JNDQo+PiAgICAtIFJlYWQgdGhlIHJlZ2lvbidzIG1lbW9yeSB0
eXBlIGFuZCBhY2NlcHQgb25seSBhIGNvaGVyZW50IG9uZQ0KPj4gICAgLSBSZXdyaXRlIHRoZSBy
ZWdpb24gYWxsb2NhdG9yIG92ZXIgZ2VuX3Bvb2wNCj4+ICAgIC0gUmV0dXJuIC1FTk9NRU0gaW5z
dGVhZCBvZiAtRUlPIGZyb20gYSBmYWlsZWQgcGFja2VkIHJpbmcgbWFwcGluZw0KPj4gICAgLSBE
cm9wIHRoZSBwYXRjaCB2YWxpZGF0aW5nIHByZW1hcHBlZCBhZGRyZXNzZXMgdGhyb3VnaCB0aGUg
bWFwDQo+PiAgICAtIERyb3AgdGhlIHBhdGNoIHJlcG9ydGluZyBhIGJvdW5kZWQgcG9vbCdzIGV4
aGF1c3Rpb24gYXMgLUVOT1NQQw0KPj4gICAgLSBEcm9wIHRoZSByYW5nZSB3aXRoaGVsZCBmb3Ig
YSB2aXJ0cXVldWUncyBmaXJzdCBkZXNjcmlwdG9yIGNoYWluDQo+PiAgICAtIERyb3AgdGhlIC5y
c3QgYW5kIGRlc2NyaWJlIHRoZSByZWdpb24gaW4gdGhlIGhlYWRlcnMgaW5zdGVhZA0KPiBUaGUg
djEgY292ZXIgbGV0dGVyIHJlcG9ydGVkIGEgbGl2ZWxvY2sgYW5kIHN0YXJ2YXRpb24gd2l0aG91
dCB0aGVzZSB0d28gcGF0Y2hlcy4NCj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYw
ODA5MTgyMDEwLjMyOTMxLTEtZ3JhZkBhbWF6b24uY29tLw0KPg0KPiBCdXQgaXQgc2VlbXMgdGhl
c2UgdHdvIHBhdGNoZXMgd2VyZSBkcm9wcGVkPw0KPg0KPiBzbywgd2hhdCBwcmV2ZW50cyB0aGF0
IGZyb20gaGFwcGVuaW5nIGluIHYzPw0KDQoNClRoZXNlIGZpeGVzIHdlcmUgb25seSBuZWNlc3Nh
cnkgd2hlbiB0aGUgRE1CIHJlZ2lvbiB3YXMgc2l6ZWQgdG9vIHNtYWxsLCANCmJ1dCB3ZSB0aGVu
IHRyeSB0byBwcmVmaWxsIG1vcmUgdGFyZ2V0IGJ1ZmZlcnMgaW5zaWRlIHRoYXQgcmVnaW9uIHRo
YW4gDQppdCBjYW4gaG9sZC4gVGhlIG5ldCBlZmZlY3QgaXMgImRldmljZSBpcyBub3QgZnVuY3Rp
b25hbCIsIHdpdGggb3IgDQp3aXRob3V0IHRoZSBwYXRjaGVzLiBTaW5jZSB0aGV5IG9ubHkgY2hh
bmdlZCB0aGUgZmFpbHVyZSBtb2RlLCB3ZSANCmRyb3BwZWQgdGhlIHBhdGNoZXMuIChzZWUgdGhl
ICJEcm9wIHRoZSAuLi4iIGxpbmVzIGFib3ZlIG9uIHYxIC0+IHYyKS4gSSANCmV4cGVjdCB5b3Ug
c2hvdWxkIHNlZSB0aGUgc2FtZSB0eXBlIG9mIGJlaGF2aW9yIHdpdGggYSB0b28gc21hbGwgc2l6
ZWQgDQpTV0lPVExCIHdpdGhvdXQgRE1CLg0KDQpUaGVyZSBhcmUgcHJvYmFibHkgd2F5cyB0byBo
YW5kbGUgdGhpcyBjYXNlIG1vcmUgZ3JhY2VmdWxseS4gQnV0IEkgYWxzbyANCmRvbid0IGtub3cg
aWYgdGhpcyBpcyBhIHJlYWwgd29ybGQgcHJvYmxlbT8NCg0KQWxleA0K
