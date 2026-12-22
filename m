Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.74.81.189
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797980640;
	b=canYyfWT0abPLWEk6wS2hgmY0ClbU/VaeterX1t66l87ZZhyf5uEmplzIwCnPCYvg4Pu
	 67gXqw3yOvDRQKXWblwxxfv/s2Iwot/EhNjVDVzcnr5iMJ9iRl5CTOVnaGQD7whA5zaPl
	 DXnOwzS96w3jubVjkHiYVcJ52FGYzDwr2X8uMkJQ+JpFQF4yg3SDu6kLjWUw4mU/992kk
	 S/ULwf9nUk1nkKXH3fFaV+nslM69Gmgp3XJAyTwvcpBNna32Ow9sJsF1lzIJ3NeWkWMiW
	 mkV+nks9yTLkxLeVCMv9Ddtp3BzbM6G+JcR9U/DdhEr0RnTBph3SQKpicGk6Qv+k7UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980640;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=KMxgXD9vfCox8kyySrt4lyHHnn7D5oDqQh0z/KkvLKs=;
	b=O40D8UctRqUhZfMNugtrRrqdhbb5L9/GuKFAeHLD96ddQ2L2FVHsq/DDfrCI1zfRa2Jq
	 thmYZI/wwk6zI+u8Yl8KdItjTODb7rvNfI/jgP1mA7/O82yWyiQ/CxeNMDVRQiNdLngg2
	 acXdao9fO8EQ96ZO3yJg+0mk9SPO9Elbv98kWMWgJCCF4L8XOJLzeIPCBp2H4pR+w6B2p
	 EHNifnt9M4I5vb6WxuxiMk8gyvI9vY9fmN1HpkK/JrdGbf7pHTQ6oYa6YZEaaLGz59cCy
	 uIrvez4uXsSekh6rKEP1XVrZrfAwuHTAejpPni2Spau0Qd3nV4NOrUZJrQ9gCpNVnqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=UGFBg7AB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.74.81.189
Received: from fra-out-004.esa.eu-central-1.outbound.mail-perimeter.amazon.com (fra-out-004.esa.eu-central-1.outbound.mail-perimeter.amazon.com [3.74.81.189])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CB1606A31A;
	Tue, 22 Dec 2026 23:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=UGFBg7AB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797980639; x=1829516639;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=KMxgXD9vfCox8kyySrt4lyHHnn7D5oDqQh0z/KkvLKs=;
  b=UGFBg7ABGdYUMUEiRrJogE91Z+iIUeJMxFdpSHnBgpPKqLyHIVbwJu/k
   YEx9kshb442c3XS/rjZCPRyWcye+lIPOpFEmiYqyC36VbzJIXvdeVeqj6
   oyePoiOtNMZ8yrsuk+FvLJIdiGc4YD3ekK+FeQYv0xv1G6nu1gjFDdI/9
   1Ryy6r0SD4nGXEECpMWwx/xiDF80OXjwilMerJSUIBvntjY4ta2XYgeQT
   qg4gLqND0IE6QXnCG3moVov5Kox4GTnfVi1P+TPQBDvHUX3gxkQzfLg3r
   1koeO+rmh+o/i9CqHDcQZwRyRDwTx+mTfHR78NaSyQc1jL/XzRawmgc/A
   w==;
X-CSE-ConnectionGUID: s0cViV35S36xjSoecPB0HQ==
X-CSE-MsgGUID: npy/s3iCTuaA2YsRq2SOzw==
X-IronPort-AV: E=Sophos;i="6.29,121,1794873600"; 
   d="scan'208";a="25136285"
Received: from ip-10-6-3-216.eu-central-1.compute.internal (HELO smtpout.naws.eu-central-1.prod.farcaster.email.amazon.dev) ([10.6.3.216])
  by internal-fra-out-004.esa.eu-central-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:03:55 +0000
Received: from EX19MTAEUA001.ant.amazon.com [54.240.197.233:29167]
 by smtpin.naws.eu-central-1.prod.farcaster.email.amazon.dev [10.0.28.237:2525] with esmtp (Farcaster)
 id df7f8303-bcb5-499f-879c-6f4d9f17897d; Tue, 22 Dec 2026 23:03:54 +0000 (UTC)
X-Farcaster-Flow-ID: df7f8303-bcb5-499f-879c-6f4d9f17897d
Received: from EX19EXOEUC002.ant.amazon.com (10.252.51.145) by
 EX19MTAEUA001.ant.amazon.com (10.252.50.192) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 23:03:54 +0000
Received: from FR6P281CU001.outbound.protection.outlook.com (10.252.50.44) by
 EX19EXOEUC002.ant.amazon.com (10.252.51.145) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Tue, 22 Dec 2026 23:03:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x8Ufh/XaXoFctPgB3i6bkkdir6YfFcBCAp1cSyi7EFrXeXlHAdOSnY+1PDL1wU3+GLW4TJCDqZ/BF+mk828g7VRC3lVPVwVloByyK3g7VnqsgYztcdnMwTrJgVjQ2g+pBsbcErh51iiuMkm70pBNBgOpxnDArzENi5WjreTTNNvl1zeMTptl3xQAKQg6X+xkww1UIzq2/3iUwF1fdYERAGt7gKIY1DRlwzJezPIGyIzGQbqFDp+90qFgmIsUuzBbxz9EWMI7RY/C6x9N0fhzBJkbOdH86xJOAR1qhI82TdrY2eb/d8dKdC7ubnOnnheK5y9y/Vph2+5+lbC5Y1fd1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KMxgXD9vfCox8kyySrt4lyHHnn7D5oDqQh0z/KkvLKs=;
 b=Ub20tGz2JO8beNo1bEAaGBZJ51V75k2zj+qdHCCIleuB9TgAPCmKyXcSGX6YwYFB1SsshFV0+PzjUCxQTBS+aXfCCFWm8GuNSQ6Adpd4hPgbphPKWYv8H08kM8XFQKqr+wjmsuU3BItVoZI0lDDI3k+L75IyOt2zHWnv52SjalfNJtL7eVc6GujsdTQcw24RxvSB40MkiHpe3veXtxm80KJcyY7ICzwQ/az+BDoCBLah+lR4mNTpRmjXXZTSG08pE2C8MHX0lWL5dlWa4By3E488MBd65N/Z1VyLQYCRQzGciJaoFkOVWEzcozgqPXzB3tCpCqVZKJpNhB33q/hNdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.de; dmarc=pass action=none header.from=amazon.de;
 dkim=pass header.d=amazon.de; arc=none
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:20d::13) by FRVP281MB228547.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:20f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 23:03:52 +0000
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d]) by FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d%6]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 23:03:52 +0000
From: "Graf (AWS), Alexander" <graf@amazon.de>
To: Jiaming Fan <fan.jiaming@hotmail.com>
CC: "Wise, Jasper" <jaspwise@amazon.co.uk>, "mst@redhat.com" <mst@redhat.com>,
	"jasowangio@gmail.com" <jasowangio@gmail.com>, "eperezma@redhat.com"
	<eperezma@redhat.com>, "xuanzhuo@linux.alibaba.com"
	<xuanzhuo@linux.alibaba.com>, "virtualization@lists.linux.dev"
	<virtualization@lists.linux.dev>, "nh-open-source@amazon.com"
	<nh-open-source@amazon.com>, "stefanha@redhat.com" <stefanha@redhat.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>, "parav@nvidia.com"
	<parav@nvidia.com>, "pasic@linux.ibm.com" <pasic@linux.ibm.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"airlied@redhat.com" <airlied@redhat.com>, "kraxel@redhat.com"
	<kraxel@redhat.com>, "dmitry.osipenko@collabora.com"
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
Thread-Index: AQHdkmi2ycpXsvSUHUKkYYHy6bbSFQ==
Date: Tue, 22 Dec 2026 23:03:52 +0000
Message-ID: <40be8809-4248-43ce-8a88-2a5395baa8fb@amazon.de>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <OS3PR01MB10251716E797CDB6D391C33DFE75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <2cfc89b9-a1cb-415e-9c0a-914fa142f081@amazon.com>
 <OS3PR01MB102519DDDA4F1757086445F91E75B2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <21826db3-e3a8-4fe6-bc87-a6b336f7bd25@amazon.de>
 <OS3PR01MB1025187B814F1FDDAF5D696EDE758A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
In-Reply-To: <OS3PR01MB1025187B814F1FDDAF5D696EDE758A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FRVP281MB744463:EE_|FRVP281MB228547:EE_
x-ms-office365-filtering-correlation-id: af34c693-bd42-4b34-b1df-08df607fd8ba
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|366016|376014|23010399003|1800799024|10067099003|13003099007|6133799003|261026121527099003|261102123227099003|261021121427099003|261022113327099003|261028144727099003|261022105027099003|261021135927099003|261009223027099003|261022075727099003|261026140227099003|4143699003|5023799004|56012099006|11063799006|38070700021|18002099003|22082099003;
x-microsoft-antispam-message-info: Puuh5oqn6YOsqtac0hox4aL3fjJWIUGKXuCbD/d6ORD9SQVXpqjljYweqt77a049FSEmqdot9jcrgLiPy4YlxiyfEAY3wm3MtMp9+XD2V3Iqy/btVJ0sD3mW8OG4IU8GnIrlhBv0YQ96j9G3vFT20VXDC4Xk5fBptqQmytQvdt+mdcQ34u3vVs8J0yW1G5BKD58Lq4ZDFFGXE5GWw/OAmbbo5WS9u25wSP89baznnm9trRsesleowqrj6VNLrLvn89QO3QCTY3mH8upYQEEmBg5j29u3/5nv8pZQmy+D0Qxkh2TO1H583rk2zAPbD+XTSZmV8Kh07IgT6SQAalsodKnEcOjWM4oZMjotU0s990ro+qQbCMDsmBYUkSefRa+ynH1A+MxLM17CgB98LrxDPQgxrRh43lI+15RZUf2nR9smRpi43MFx8T5NaFd3WsU71j5VUT0U3HO18Geb7EAqu1meLGHtnSid4Rm3WECxXIZLyYdfdFP7qmJzI4b4mK8xdvTj4UCS9IVMIhCwRxr02OwNuK/FzyOJzuww1NTUlCBqzRiL+n7gBolaUjmqZqo2tgCk1dNXqdq5HNrbY0iMUmEz9yDTOVAULNz5wuUYAYbpKc9nEUZ4KB6knl1mK4j40jQas2TpWUcsaZuyuL23Ufrom0KSD1JNj8ajpbLOZB4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(376014)(23010399003)(1800799024)(10067099003)(13003099007)(6133799003)(261026121527099003)(261102123227099003)(261021121427099003)(261022113327099003)(261028144727099003)(261022105027099003)(261021135927099003)(261009223027099003)(261022075727099003)(261026140227099003)(4143699003)(5023799004)(56012099006)(11063799006)(38070700021)(18002099003)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?a3hZNmxhMWY4THB3TDBOWnFPNW4vV2lDcy9oeERhemZRUjJlUzB6b3BiNzZp?=
 =?utf-8?B?UnE2ODluOG9jakNnVXJmMSt4QVNTRmIxMlpVSWMxb2IxazR3WWtkTGxNMHp6?=
 =?utf-8?B?Zi9DV3lWZlpSZ0NqcFVodzlFOWNyT0hOdTFobk5yZis2UE4wbFViUlg2Vzdr?=
 =?utf-8?B?K01DaTlmN2hPZDF0bEFYd1VCNDduSmxGaWpWK1JTRlErSkdGZDhBMWE4NEQx?=
 =?utf-8?B?VHNSeThrVVByQjhXWUtDVm5lNlNQbFVEeWRQUXJXUGhtckJ4bnpvazQ0Vm0z?=
 =?utf-8?B?dzIrRmpraXVuc1BEcGpmc1pjOW80S0hHdHp2Y2o2cG5JTkdiT2V4Zi9qWkN3?=
 =?utf-8?B?WnRvWlBFQ0FIQ1BHVGgyaVpQOUVaQUllV3pHQk50WGJHRHUzWUJaK0FxUGFQ?=
 =?utf-8?B?cE1IL2Vab0VNVGdDQVkvYnhEOEJHR2sydnR1WWIvSHNvNW80bm1oMUxmRm9l?=
 =?utf-8?B?NWdpb0NGU0liVjZGTmsxOWdIR3lCb2hBSDFnUlZ2L2xucWxJTjNhMS9wUFA1?=
 =?utf-8?B?TG1ZbXlqQWtub2xKck5MdUJobGswMFR3eW9KWTFjSC9jMHI0YU82MUF0a212?=
 =?utf-8?B?TllVd2JDTW8rUHdDUTJVbUk2V21YbFdOaDlrTWJtaG1qVDRWWGprdHRpMnlG?=
 =?utf-8?B?VUU0ZkRQQk1YbWZ0b0Q3U2cybzBkdDRpMSthcVFwYmcrWnZESWtRVytHNWMx?=
 =?utf-8?B?OWl6ZFhqMzVpVk83VVZRQVBBUkFaaHFKVVlHYk5HUHFjbC9qZFYvbFJBR0JD?=
 =?utf-8?B?VkxJTDloOTlCUTBvT1RwMUVLY25oV1JtQTRlNFEzbW5SZW9TR21iaE1WOTkz?=
 =?utf-8?B?MVZJOW5YQVRSY0t0U0pnM3Ryd1g1Z3J2bVAvRTdHVExaTEh4Y2VaQ3JoaVUv?=
 =?utf-8?B?MWVrVGk3ZUhDbyt4aE5maXNlVy84TmFwRDZoUTNmWkdVOHBmSm1sWCtZNVJi?=
 =?utf-8?B?M2d2dzVXWCtsTys2QnJEVGMxNEIzRTk1ZU5Xck9mSUVaV2FJRDZIN2JRMGtr?=
 =?utf-8?B?NFgwbEF2TGRvcG9Vbk52ZmtOeHlRR3RmRVNmcjgrRGxsQjM2MzVpck95Uzlp?=
 =?utf-8?B?dUsvU29zM1Zlb2xQTlNDbytlZVFDOGhyYnpTVDlVMEJUZk5STElqZEJvNlRl?=
 =?utf-8?B?eWpFQ1doZThzdFV0SWZocWZEVVRGeWo2LzhYVVo0eFRZRGNnV09hMkhVL3cv?=
 =?utf-8?B?RmViR0dHYzd2WHF4eE0vUTNTOTJUQXdHNFIzLzBMaW9JTlRqbTRQMDQ1V1Vk?=
 =?utf-8?B?Nk9tNzlmS3hhaC9FeEtnMW9PdE1udDIvK2IraVEwWmJXWGEzeFROZmYyS0ov?=
 =?utf-8?B?UlpoOXcyV0RadEpXYWRxOGxpWmFmNDY1VnFkMS9ZTDgzYm1uSVc4b2U4cXps?=
 =?utf-8?B?L0VLdUdPVzdnQlU3VGxoTlJycENUbGMyZDIvUFB1WE1nUEdlZnBNRTdrbFha?=
 =?utf-8?B?VllyMTdsdm82RjJKcTZyZGJXMVRIZHJVS25xUkRQNVRIRTl1WUpVWWVtMGdD?=
 =?utf-8?B?UDdNSFNtZVk4anZsNko4OEhEN0lxM3g3MGxBMCtTd2JzVXB4MnBxS3N4NXEz?=
 =?utf-8?B?ek5xL0E0NXZkQ3JKZDhzNnF4c2ZtNFhGOHhUUHZtbmYvQytvQS9vL095eFhK?=
 =?utf-8?B?Y2NKQmh2d3dhSGpkTUFQSGVYdytEa3ROeFdya0JacjUxV3lzT2dzamNvOWVQ?=
 =?utf-8?B?UUMxaE5GUTNPcmJwZ0h2RDJ3NHFvbUFyNGwyU3N5d1ZvTVV5aXdSNE8yZ0s1?=
 =?utf-8?B?V0g3ME5UZndqc2cxREhzWDJVSWRFenRUdCtwaEtQVWNDMXlnSGFFMkVsMHZa?=
 =?utf-8?B?b0tvRVQxUG4wVk5Yby81aWJheUVIWVQ5bnMwTmk1cWE3MjBuekliMStiN0Rs?=
 =?utf-8?B?NTRyeFFXb2pNMEZZeTQva25SNk1UOXQ5ZDBxN1NldUVieUJVTU9JNUJGbFNR?=
 =?utf-8?B?RWN5WjRjaFNwSkp5dDhKRkxsU1RQVUVNekpHQXU0UGUya0tsa2tvQTVIMDBy?=
 =?utf-8?B?TEpCci9WRjI3VTRsVGxRMGhHcmN0RndUQ2dBWlVpT0tQWjdKY3pWSnNKRXNs?=
 =?utf-8?B?NTJBSkhWNWJ3UUgvVk5rUlFnNmdGTC9Eem02Zmt1aytLRnZqcGNkV2dZV3ZM?=
 =?utf-8?B?Nmk2N294UU9Ta2xEN3U1UjV4OHRidk1tQ21UcGE4MXB4UDlWZmdCZjN4ek1H?=
 =?utf-8?B?ZEpnT0lXT0VjTWJkYmVSZWF3MU1yUVo5YUlnTk85OXUvZE1VMkVqSFVJK25t?=
 =?utf-8?B?blVqcDEyMS90SzhDM3lUeTdFeHU2NWloZGpRT09Zc05CUDFuS0R1a293T2VH?=
 =?utf-8?Q?DjHLq7mHzLPhTOz40r?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3B8FF9DDC73025469EB6C4CE7AA8A854@DEUP281.PROD.OUTLOOK.COM>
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
X-Exchange-RoutingPolicyChecked: RRWrnjYYcQkxYSRM+XT2jtfnVzZABDkuzUjVxxRjbdaEI0B07cCk2840Q4tSTo7+FTW2if71TtHR+P0sp8vUgJyGd6WzY99qP3LSBj8MEX5AvuGUnnfjOabn6ezDhGCxKFC/mmRY3Cyz6D3X9lOMj97bzEI5cKEMjELoDeXHLAIx7W12YpkWCFMz4xnercx6p3NDR/7E12A4gXc6JMWxtUmT2vpWnkr0W1GARR6LNalxuHXfrUc6avyNeFwq/exI3cvZ8WNSg+rrez5ICn+pOwie6VDnXZzJKbpVMBsyL6trHJz3if7ZjOUmhb4UQBUkZYcEEduBaY5nEhtzNbBzZw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: af34c693-bd42-4b34-b1df-08df607fd8ba
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 23:03:52.2835
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: S5ATg3MVjaWd2oVo+4uTs0tX8/xQ2QNH3xtj5+XFhCCUEs1xfQ8MNe8H1j9jeLv4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRVP281MB228547
X-OriginatorOrg: amazon.de

DQpPbiAyMi4xMi4yNiAxNjo0NiwgSmlhbWluZyBGYW4gd3JvdGU6DQo+PiBPbiAxOS4xMi4yNiAw
NTo0NywgSmlhbWluZyBGYW4gd3JvdGU6DQo+Pj4+IEhpIEppYW1pbmcsDQo+Pj4+DQo+Pj4+IE9u
IDE4LjEyLjI2IDE1OjUzLCBKaWFtaW5nIEZhbiB3cm90ZToNCj4+Pj4+PiBWaXJ0aW8gZHJpdmVy
cyB1c2UgZ3Vlc3QgbWVtb3J5IHRvIGJhY2sgdmlydHF1ZXVlcyBhbmQgdGhlaXIgYnVmZmVycy4N
Cj4+Pj4+PiBUaGF0IG1lYW5zIGEgVk1NIG5lZWRzIHRvIGJlIGFibGUgdG8gbWFwIGd1ZXN0IG1l
bW9yeS4gVGhhdCBpcyBvayBpbiB0aGUNCj4+Pj4+PiBub3JtYWwgdmlydCBjYXNlLiBJdCBnZXRz
IGlja3kgd2l0aCBjb25maWRlbnRpYWwgY29tcHV0aW5nICh3aGVyZSB3ZSB1c2UNCj4+Pj4+PiBz
d2lvdGxiIGFzIHdvcmthcm91bmQpIGFuZCBpdCBkZWZlYXRzIHRoZSBwdXJwb3NlIG9mIGlzb2xh
dGVkIHZob3N0LXVzZXINCj4+Pj4+PiBiYWNraW5nIGRldmljZXMsIGJlY2F1c2UgdGhleSBlbmQg
dXAgd2l0aCBmdWxsIFJBTSBhY2Nlc3MgdG8gdGhlIGd1ZXN0Lg0KPj4+Pj4+DQo+Pj4+Pj4gU28g
aW5zdGVhZCwgdGhpcyBzZXJpZXMgcHJvcG9zZXMgYW4gZXh0ZW5zaW9uIHRvIHZpcnRpbyB3aGlj
aCBhbGxvd3MgaXQNCj4+Pj4+PiB0byBnaXZlIGVhY2ggdmlydGlvIGRldmljZSBpdHMgb3duIGRl
ZGljYXRlZCBtZW1vcnkgcmVnaW9uIHRvIGNvbW11bmljYXRlDQo+Pj4+Pj4gd2l0aCB0aGUgaG9z
dCwgY2FsbGVkIERNQiAoRGV2aWNlIE1lbW9yeSBCdWZmZXIpLiBBIHRydXN0ZWQgaHlwZXJ2aXNv
cg0KPj4+Pj4+IGNhbiBmb3JjZSBETUIgdG8gYmUgcHJlc2VudCwgd2hpY2ggdGhlbiBlbmFibGVz
IHNhZmVyLCBtb3JlIGlzb2xhdGVkIGFuZA0KPj4+Pj4+IHJlc2lsaWVudCBjb21tdW5pY2F0aW9u
IGJldHdlZW4gZ3Vlc3QgYW5kIGhvc3QuDQo+Pj4+Pj4NCj4+Pj4+PiBXaXRoIERNQiwgdGhlIGRl
dmljZSBwcm92aWRlcyBhIHNoYXJlZCBtZW1vcnkgcmVnaW9uIHRoYXQgYm90aCBwYXJ0aWVzDQo+
Pj4+Pj4gYWdyZWUgaXMgdGhlIGZ1bGwgbWVtb3J5IG1hcCBib3RoIGhhdmUgYWNjZXNzIHRvLiBB
bGwgbWVtb3J5IG9mZnNldHMNCj4+Pj4+PiB0aGF0IHByZXZpb3VzbHkgd291bGQgaGF2ZSBiZWVu
IGludG8gZ3Vlc3QgUkFNLCBhcmUgdGhlbiBvZmZzZXRzIGludG8NCj4+Pj4+PiB0aGlzIHNoYXJl
ZCBtZW1vcnkgYnVmZmVyIHJlZ2lvbi4gT25lIG5pY2UgcHJvcGVydHkgb2YgdGhpcyBpcyB0aGF0
IGl0DQo+Pj4+Pj4gaXMgYSBnZW5lcmljIG1lY2hhbmlzbSBpbiB0aGUgdmlydGlvIHRyYW5zcG9y
dCBsYXllciwgc28gaGlnaGVyIGxldmVsDQo+Pj4+Pj4gZHJpdmVycyB3b3JrIHVubW9kaWZpZWQu
DQo+Pj4+Pj4NCj4+Pj4+PiBUaGUgb25lIGV4Y2VwdGlvbiBpcyB2aXJ0aW8tZ3B1LCB3aGljaCBh
dHRhY2hlcyBndWVzdCBwYWdlcyB0byBhIHJlc291cmNlDQo+Pj4+Pj4gYXMgaXRzIGJhY2tpbmcu
IHY2IG9mIHRoZSBzcGVjaWZpY2F0aW9uIHJlcXVpcmVzIHRoYXQgbWVtb3J5IHRvIGxpZSBpbg0K
Pj4+Pj4+IHRoZSByZWdpb24sIHNvIHBhdGNoIDExIGhhcyB0aGUgZHJpdmVyIGRlY2xpbmUgdGhl
IGZlYXR1cmUuDQo+Pj4+Pj4NCj4+Pj4+PiBTd2lvdGxiIGNvdWxkIGJlIHVzZWQgaW5zdGVhZCB0
byBjcmVhdGUgaW5kaXZpZHVhbCBwb29scy4gQnV0IHRoYXQNCj4+Pj4+PiBhcHByb2FjaCBoYXMg
bXVsdGlwbGUgZG93bnNpZGVzOg0KPj4+Pj4+DQo+Pj4+Pj4gMS4gU3dpb3RsYiBpcyBhbiBPUyBw
cmltaXRpdmUgd2hpY2ggaXMgbm90IGF2YWlsYWJsZSBpbiBhbGwgT3BlcmF0aW5nDQo+Pj4+Pj4g
U3lzdGVtcy4gRE1CIGhvd2V2ZXIgbGl2ZXMgaW4gdGhlIHZpcnRpbyB0cmFuc3BvcnQgbGF5ZXIs
IHdoaWNoIG1lYW5zIHdlDQo+Pj4+Pj4gY2FuIGFkZCBzdXBwb3J0IGZvciBpdCBpbiBhbnkgT1Mg
aW5kZXBlbmRlbnQgb2YgZ2VuZXJpYyBsYXllcnMuIFRoaXMNCj4+Pj4+PiBoZWxwcyB3aXRoIFdp
bmRvd3Mgc3VwcG9ydC4NCj4+Pj4+Pg0KPj4+Pj4+IDIuIFdlIG11bmdlIERNQSBzcGFjZSB0b2dl
dGhlci4gRE1CIHByb3ZpZGVzIGEgc2VwYXJhdGUgRE1BIHNwYWNlIHBlcg0KPj4+Pj4+IHZpcnRp
byBkZXZpY2UuIFRoaXMgbWVhbnMgd2UgY2FuIGZvciBleGFtcGxlIGltcGxlbWVudCBhIGRldmlj
ZSBpbg0KPj4+Pj4+IHZob3N0LXVzZXIgYW5kIGdpdmUgdGhlIGltcGxlbWVudGluZyBwcm9jZXNz
IG9ubHkgdmlzaWJpbGl0eSB0byB0aGUgRE1CDQo+Pj4+Pj4gcmVnaW9uLCBub3QgYWxsIG9mIGd1
ZXN0IG1lbW9yeS4gVGhhdCByZWR1Y2VzIHRoZSBleHBvc3VyZSB0aGUNCj4+Pj4+PiB2aG9zdC11
c2VyIHByb3ZpZGVyIGhhcywgaW1wcm92aW5nIHNlY3VyaXR5Lg0KPj4+Pj4+DQo+Pj4+Pj4gMy4g
RGV2aWNlcyBjYW4gb3B0LWluLiBBIGh5cGVydmlzb3IgY2FuIGNob29zZSB0byB1c2Ugc3RhbmRh
cmQgdmlydGlvDQo+Pj4+Pj4gc2VtYW50aWNzIGZvciBzZWxmLWltcGxlbWVudGVkIGRldmljZXMg
KGUuZy4gTlNNKSwgd2hpbGUgcmVxdWlyaW5nIERNQg0KPj4+Pj4+IGZvciBkZXZpY2VzIGltcGxl
bWVudGVkIGJ5IGxlc3MgdHJ1c3R3b3J0aHkgcHJvdmlkZXJzLiBUaGUNCj4+Pj4+PiBub24tdHJ1
c3R3b3J0aHkgZGV2aWNlcyBkbyBub3QgZ2V0IGFueSB2aXNpYmlsaXR5IGludG8gdGhlIHRydXN0
d29ydGh5DQo+Pj4+Pj4gb25lcywgZXZlbiB3aXRoIERNQiBpbiBwbGFjZSBmb3IgYm90aC4NCj4+
Pj4+Pg0KPj4+Pj4+IEFub3RoZXIgb3B0aW9uIGlzIHZpcnRpby1pb21tdS4gVG8gcmVzdHJpY3Qg
RE1BIHZpc2liaWxpdHksIHZpcnRpby1pb21tdQ0KPj4+Pj4+IGFsbG93cyB0aGUgZ3Vlc3QgdG8g
b3BlbiBzcGVjaWZpYyB3aW5kb3dzIGludG8gZ3Vlc3QgbWVtb3J5IHRvIHRoZQ0KPj4+Pj4+IGRl
dmljZSwgYnV0IGl0IGNvbWVzIHdpdGggaXRzIG93biBiYWcgb2YgcHJvYmxlbXMsIHN1Y2ggYXMg
ZHluYW1pYw0KPj4+Pj4+IGFsbG9jYXRpb25zIGFuZCBjb21wbGljYXRlZCBkZXZpY2UgPC0+IGlv
bW11IGNvbm5lY3Rpb25zIHRoYXQgbmVlZCB0byBiZQ0KPj4+Pj4+IHJlcHJlc2VudGVkIHJlbGlh
Ymx5Lg0KPj4+Pj4+DQo+Pj4+Pj4gPT0gTGltaXRhdGlvbnMgPT0NCj4+Pj4+Pg0KPj4+Pj4+ICAg
ICAgLSBPbmx5IFBDSSBpcyB3aXJlZCB1cC4NCj4+Pj4+PiAgICAgIC0gRmVhdHVyZSBiaXQgNDQg
YW5kIHRoZSB0d28gcmVnaXN0ZXJzIGF0IG9mZnNldHMgMHg0MCBhbmQgMHg0MiBvZiB0aGUNCj4+
Pj4+PiAgICAgICAgUENJIGNvbW1vbiBjb25maWd1cmF0aW9uIGFyZSBwcm92aXNpb25hbDogdGhl
IE9BU0lTIHRlY2huaWNhbA0KPj4+Pj4+ICAgICAgICBjb21taXR0ZWUgaGFzIHRoZSBzcGVjaWZp
Y2F0aW9uIGFuZCBoYXMgYWxsb2NhdGVkIG5vbmUgb2YgdGhlbS4NCj4+Pj4+Pg0KPj4+Pj4+ICAg
ICAgaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvdmlydGlvLWNvbW1lbnQvMjAyNjExMDkxNDM0NTEu
NjA1NTgtMS1qYXNwd2lzZUBhbWF6b24uY28udWsvDQo+Pj4+Pj4NCj4+Pj4+PiA9PSBUZXN0aW5n
ID09DQo+Pj4+Pj4NCj4+Pj4+PiBUaGlzIHdhcyBydW4gYWdhaW5zdCBkZXZpY2VzIHRoYXQgb2Zm
ZXIgRE1CIGFuZCBub3QNCj4+Pj4+PiBWSVJUSU9fRl9BQ0NFU1NfUExBVEZPUk0sIHdpdGggYSAx
NiBNaUIgcmVnaW9uIG9uIGVhY2ggZGV2aWNlLiBBIGtlcm5lbA0KPj4+Pj4+IHdpdGhvdXQgcGF0
Y2ggMTIgZmluZHMgdGhlIHJlZ2lvbiBhbmQgdGhlbiBoYW5ncyB3aXRoIG5vdGhpbmcgaW4gdGhl
IGxvZzsNCj4+Pj4+PiB3aXRoIGl0LCAxNTM2IE1pQiBvZiBPX0RJUkVDVCBibG9jayByZWFkcyBh
bmQgMTYwIE1pQiBvZiBUQ1AgdHJhZmZpYw0KPj4+Pj4+IGJldHdlZW4gdHdvIHZpcnRpby1uZXQg
ZGV2aWNlcyBnbyB0aHJvdWdoIHRoZSByZWdpb25zIHdpdGggbm8gYWxsb2NhdGlvbg0KPj4+Pj4+
IGZhaWx1cmUuDQo+Pj4+Pj4NCj4+Pj4+PiBXaXRoIHBhdGNoIDExIHJldmVydGVkLCB2aXJ0aW8t
Z3B1IGFjY2VwdHMgdGhlIGZlYXR1cmUgb24gc3VjaCBhIGRldmljZQ0KPj4+Pj4+IGFuZCB0aGUg
ZGV2aWNlIHRoZW4gZmFpbHMgZXZlcnkgcmVzb3VyY2UgY29tbWFuZDsgd2l0aCBpdCwgdGhlIGRy
aXZlcg0KPj4+Pj4+IGRlY2xpbmVzIHRoZSBmZWF0dXJlLg0KPj4+Pj4+DQo+Pj4+Pj4gUGF0Y2hl
cyAxIHRvIDUgZG8gbm90IG5lZWQgdGhlIHJlc3Qgb2YgdGhlIHNlcmllcy4gUGF0Y2ggMSBtYWtl
cw0KPj4+Pj4+IHZpcnRpby1wY2kgcmVwb3J0IHRoZSBjYXBhYmlsaXR5IGxlbmd0aCBpdCBhY3R1
YWxseSBtYXBwZWQsIGFuZCBwYXRjaGVzIDINCj4+Pj4+PiB0byA1IHJlbW92ZSBhbiBBUEkgbm8g
ZHJpdmVyIGNhbGxzIGFuZCBhIHN0YWxlIHdvcmtlZCBleGFtcGxlIGluIGEgdmRwYQ0KPj4+Pj4+
IGNvbW1lbnQuIFBhdGNoIDEgYW5kIHBhdGNoIDUgY2FycnkgRml4ZXM6OyBwYXRjaCA1J3MgYXJl
IG9sZGVyIHRoYW4gdGhpcw0KPj4+Pj4+IHNlcmllcywgYSBmYWlsZWQgbWFwcGluZyBhcnJpdmlu
ZyBmcm9tIGEgcGFja2VkIHJpbmcgYXMgLUVJTywgd2hpY2ggZmFpbHMNCj4+Pj4+PiBhbiBJL08g
dGhhdCBvbiBhIHNwbGl0IHJpbmcgaXMgb25seSBiYWNrLXByZXNzdXJlLg0KPj4+Pj4+DQo+Pj4+
Pj4gVGhpcyBzZXJpZXMgd2FzIHdyaXR0ZW4gd2l0aCBhbiBBSSBjb2RpbmcgYXNzaXN0YW50LCB3
aGljaCBkcmFmdGVkIHRoZQ0KPj4+Pj4+IGNvZGUsIHRoZSBjaGFuZ2Vsb2dzIGFuZCB0aGlzIGNv
dmVyIGxldHRlci4gQWxsIG9mIGl0IHdhcyByZXZpZXdlZCBhbmQNCj4+Pj4+PiByZXdvcmtlZCwg
YW5kIGV2ZXJ5IGNvbW1pdCBjYXJyaWVzIGFuIEFzc2lzdGVkLWJ5OiB0cmFpbGVyLg0KPj4+Pj4+
DQo+Pj4+Pj4gSmFzcGVyDQo+Pj4+Pj4NCj4+Pj4+PiB2MjogaHR0cHM6Ly9sb3JlLmtlcm5lbC5v
cmcvYWxsLzIwMjYwODE4MjExNDI1LjkxMDA5LTEtZ3JhZkBhbWF6b24uY29tLw0KPj4+Pj4+IHYx
OiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjA4MDkxODIwMTAuMzI5MzEtMS1ncmFm
QGFtYXpvbi5jb20vDQo+Pj4+Pj4NCj4+Pj4+PiB2MiAtPiB2MzoNCj4+Pj4+Pg0KPj4+Pj4+ICAg
ICAgLSBBZGQgQWNrZWQtYnkgb24gcGF0Y2hlcyAyIHRvIDUgKEV1Z2VuaW8pDQo+Pj4+Pj4gICAg
ICAtIERyb3AgdGhlIEZpeGVzOiBmcm9tIHRoZSB2ZHBhIGNvbW1lbnQgcGF0Y2ggKEV1Z2VuaW8p
DQo+Pj4+Pj4gICAgICAtIFJlcG9ydCB0aGUgY2FwYWJpbGl0eSBsZW5ndGggYWN0dWFsbHkgbWFw
cGVkIChTYXNoaWtvKQ0KPj4+Pj4+ICAgICAgLSBEZWNsaW5lIFZJUlRJT19GX0RNQiBpbiB2aXJ0
aW8tZ3B1DQo+Pj4+Pj4gICAgICAtIFVwZGF0ZSBjb21tZW50cyBhbmQgbWVzc2FnZXMgdG8gdjYg
b2YgdGhlIHNwZWNpZmljYXRpb24NCj4+Pj4+PiAgICAgIC0gUmV0aXRsZSB0aGUgRE1BIHF1aXJr
IHBhdGNoLCB2NiBtYWtpbmcgdGhlIHR3byBmZWF0dXJlcyBpbmRlcGVuZGVudA0KPj4+Pj4+ICAg
ICAgLSBSZXNldCB0aGUgaGlnaC13YXRlciBtYXJrIHRvIHplcm8sIGFzIHN3aW90bGIgZG9lcyAo
U2FzaGlrbykNCj4+Pj4+PiAgICAgIC0gU2tpcCByZW1vdmluZyBkbWIvIG9uY2UgdGhlIGRldmlj
ZSdzIGRlYnVnZnMgZGlyZWN0b3J5IGlzIGdvbmUNCj4+Pj4+Pg0KPj4+Pj4+IHYxIC0+IHYyOg0K
Pj4+Pj4+DQo+Pj4+Pj4gICAgICAtIFJlbW92ZSB0aGUgdW51c2VkIG1hcCBzeW5jIEFQSSAoTWlj
aGFlbCkNCj4+Pj4+PiAgICAgIC0gRHJvcCB0aGUgc3luYyBvcGVyYXRpb25zIGZyb20gdmlydGlv
X21hcF9vcHMgKE1pY2hhZWwpDQo+Pj4+Pj4gICAgICAtIERyb3AgdGhlIHN0YWxlIG1hc2sgZXhw
YW5zaW9uIGluc3RlYWQgb2YgY29ycmVjdGluZyBpdCAoTWljaGFlbCkNCj4+Pj4+PiAgICAgIC0g
VHJlYXQgVklSVElPX0ZfRE1CIGFzIGltcGx5aW5nIFZJUlRJT19GX0FDQ0VTU19QTEFURk9STQ0K
Pj4+Pj4+ICAgICAgLSBSZWFkIHRoZSByZWdpb24ncyBtZW1vcnkgdHlwZSBhbmQgYWNjZXB0IG9u
bHkgYSBjb2hlcmVudCBvbmUNCj4+Pj4+PiAgICAgIC0gUmV3cml0ZSB0aGUgcmVnaW9uIGFsbG9j
YXRvciBvdmVyIGdlbl9wb29sDQo+Pj4+Pj4gICAgICAtIFJldHVybiAtRU5PTUVNIGluc3RlYWQg
b2YgLUVJTyBmcm9tIGEgZmFpbGVkIHBhY2tlZCByaW5nIG1hcHBpbmcNCj4+Pj4+PiAgICAgIC0g
RHJvcCB0aGUgcGF0Y2ggdmFsaWRhdGluZyBwcmVtYXBwZWQgYWRkcmVzc2VzIHRocm91Z2ggdGhl
IG1hcA0KPj4+Pj4+ICAgICAgLSBEcm9wIHRoZSBwYXRjaCByZXBvcnRpbmcgYSBib3VuZGVkIHBv
b2wncyBleGhhdXN0aW9uIGFzIC1FTk9TUEMNCj4+Pj4+PiAgICAgIC0gRHJvcCB0aGUgcmFuZ2Ug
d2l0aGhlbGQgZm9yIGEgdmlydHF1ZXVlJ3MgZmlyc3QgZGVzY3JpcHRvciBjaGFpbg0KPj4+Pj4+
ICAgICAgLSBEcm9wIHRoZSAucnN0IGFuZCBkZXNjcmliZSB0aGUgcmVnaW9uIGluIHRoZSBoZWFk
ZXJzIGluc3RlYWQNCj4+Pj4+IFRoZSB2MSBjb3ZlciBsZXR0ZXIgcmVwb3J0ZWQgYSBsaXZlbG9j
ayBhbmQgc3RhcnZhdGlvbiB3aXRob3V0IHRoZXNlIHR3byBwYXRjaGVzLg0KPj4+Pj4gaHR0cHM6
Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYwODA5MTgyMDEwLjMyOTMxLTEtZ3JhZkBhbWF6b24u
Y29tLw0KPj4+Pj4NCj4+Pj4+IEJ1dCBpdCBzZWVtcyB0aGVzZSB0d28gcGF0Y2hlcyB3ZXJlIGRy
b3BwZWQ/DQo+Pj4+Pg0KPj4+Pj4gc28sIHdoYXQgcHJldmVudHMgdGhhdCBmcm9tIGhhcHBlbmlu
ZyBpbiB2Mz8NCj4+Pj4gVGhlc2UgZml4ZXMgd2VyZSBvbmx5IG5lY2Vzc2FyeSB3aGVuIHRoZSBE
TUIgcmVnaW9uIHdhcyBzaXplZCB0b28gc21hbGwsDQo+Pj4+IGJ1dCB3ZSB0aGVuIHRyeSB0byBw
cmVmaWxsIG1vcmUgdGFyZ2V0IGJ1ZmZlcnMgaW5zaWRlIHRoYXQgcmVnaW9uIHRoYW4NCj4+Pj4g
aXQgY2FuIGhvbGQuIFRoZSBuZXQgZWZmZWN0IGlzICJkZXZpY2UgaXMgbm90IGZ1bmN0aW9uYWwi
LCB3aXRoIG9yDQo+Pj4+IHdpdGhvdXQgdGhlIHBhdGNoZXMuIFNpbmNlIHRoZXkgb25seSBjaGFu
Z2VkIHRoZSBmYWlsdXJlIG1vZGUsIHdlDQo+Pj4+IGRyb3BwZWQgdGhlIHBhdGNoZXMuIChzZWUg
dGhlICJEcm9wIHRoZSAuLi4iIGxpbmVzIGFib3ZlIG9uIHYxIC0+IHYyKS4gSQ0KPj4+PiBleHBl
Y3QgeW91IHNob3VsZCBzZWUgdGhlIHNhbWUgdHlwZSBvZiBiZWhhdmlvciB3aXRoIGEgdG9vIHNt
YWxsIHNpemVkDQo+Pj4+IFNXSU9UTEIgd2l0aG91dCBETUIuDQo+Pj4+DQo+Pj4+IFRoZXJlIGFy
ZSBwcm9iYWJseSB3YXlzIHRvIGhhbmRsZSB0aGlzIGNhc2UgbW9yZSBncmFjZWZ1bGx5LiBCdXQg
SSBhbHNvDQo+Pj4+IGRvbid0IGtub3cgaWYgdGhpcyBpcyBhIHJlYWwgd29ybGQgcHJvYmxlbT8N
Cj4+PiBNYXliZSB3ZSBzaG91bGQgZG8gdGhpcyB0aGUgb3RoZXIgd2F5IGFyb3VuZC4NCj4+Pg0K
Pj4+IFNob3VsZG4ndCB0aGUgZHJpdmVyIGFkanVzdCB0aGUgbnVtYmVyIG9mIFJYIGJ1ZmZlcnMg
dG8gZml0IHRoZSBETUIsIHJhdGhlciB0aGFuIGV4cGVjdCB0aGUgZGV2aWNlIHRvIGd1ZXNzPw0K
Pj4+DQo+Pj4gQW5kLCBJIHdvbmRlciBpZiBETUIgY2FuIHJlYWxseSBtYWtlIHRoaXMgY29tcGxl
dGVseSB0cmFuc3BhcmVudCB0byB0aGUgZHJpdmVycy4NCj4+DQo+PiBUaGUgc2l6aW5nIG9mIFJY
IGJ1ZmZlcnMgdG9kYXkgZGVwZW5kcyBvbiBSQU0gc2l6ZS4NCj4gU29ycnksIEkgaGF2ZSBub3Qg
Zm91bmQgdGhlIGxvZ2ljIHVzZWQgdG8gY2FsY3VsYXRlIHRoZSBSWCBwcmUtYWxsb2NhdGlvbiBz
aXplIGJhc2VkIG9uIHRoZSBSQU0uDQo+DQo+IGhhdmUgSSBtaXNzZWQgc29tZXRoaW5nPw0KDQoN
CkhtLCB5b3UncmUgcmlnaHQuIEkgcmVtZW1iZXJlZCB0aGUgc29ja2V0IGJ1ZmZlciBsaW1pdHMg
KHRjcF9tZW0sIA0KdGNwX3JtZW0pLCBidXQgdGhvc2Ugb25seSBraWNrIGluIGFmdGVyIGEgcGFj
a2V0IHdhc8KgcmVjZWl2ZWQsIG5vdCBmb3IgDQp0aGUgcHJlZmlsbC4NCg0KDQo+DQo+PiBXaXRo
IERNQiwgYnV0IGFsc28NCj4+IHdpdGggU1dJT1RMQiBvciBhbnkgb3RoZXIgbWVjaGFuaXNtIHRo
YXQgcmVzdHJpY3RzIHRoZSBzaXplIG9mIERNQSdhYmxlDQo+PiBtZW1vcnksIHRoYXQgbWF0aCBz
aW1wbHkgZG9lcyBub3Qgd29yaywgeWVzLg0KPj4NCj4+IFNvIEkgYWdyZWUgLSBtYXliZSB0aGUg
YWN0dWFsIHNvbHV0aW9uIHRvIGFsbCBvZiB0aGlzIGlzIHRvIGhhdmUgdGhlDQo+PiBuZXR3b3Jr
IGRyaXZlciAodmlydGlvLW5ldCBpbiB0aGlzIGNhc2UpIGV4cG9zZSBhbiBvcHRpb25hbCBwcm9w
ZXJ0eSB0bw0KPj4gdGhlIHVuZGVybHlpbmcgbmV0d29yayBzdGFjayB0aGF0IGluZGljYXRlcyB0
aGUgYW1vdW50IG9mIG1lbW9yeSBpdCBoYXMNCj4+IGxlZnQgdG8gZmlsbC4gQW5kIHRoZW4gdGhl
IFJYIGJ1ZmZlciBwcmUtYWxsb2NhdG9yIGNhbiBjb25zdW1lIHRoYXQuDQo+IEknbSBub3Qgc3Vy
ZSB0aGlzIGJlbG9uZ3MgaW4gdGhlIGBuZXR3b3JrIHN0YWNrYCB0aG91Z2guDQo+DQo+IERNQiBp
cyBhIGdlbmVyaWMgcHJvYmxlbSwgbm90IGp1c3QgYSBuZXQgb25lDQo+DQo+IEFuZCBsaW1pdGVk
IERNQSBtZW1vcnkgaXMgYWxzbyBub3Qgc3BlY2lmaWMgdG8gbmV0d29ya2luZywgcmlnaHQ/DQoN
Cg0KWWVzLCB0aGUgdmlydGlvIHByZWZpbGwgaXMgdmlydGlvIGRyaXZlciBzcGVjaWZpYyBhbmQg
aGVuY2UgZXJlY3RpbmcgDQpsaW1pdHMgb24gaXQgcHJvYmFibHkgYmVsb25ncyBhcyBjb21tb24g
aG9vayBpbnRvIHRoZSB2aXJ0aW8gY29yZSwgc28gDQp0aGF0IHZpcnRpbyBkcml2ZXJzIGNhbiBs
aW1pdCB0aGVpciBwcmVmaWxsLg0KDQpJJ20gbm90IHN1cmUgaG93IHdlIHdvdWxkIGlkZW50aWZ5
IHRoZSBzaXplIHdpdGggc3dpb3RsYi4gQXQgbGVhc3Qgbm90IA0KY2xlYW5seS4gRm9yIERNQiwg
aXQncyBmYWlybHkgc3RyYWlnaHQgZm9yd2FyZC4NCg0KDQo+DQo+PiBXb3VsZCB5b3UgYmUgaW50
ZXJlc3RlZCB0byB0cnkgYW5kIGJ1aWxkIHN1Y2ggbG9naWM/DQo+IFN1cmUsIEknZCBiZSBoYXBw
eSB0byBsb29rIGludG8gdGhpcy4NCg0KDQpDb29sISBQbGVhc2UgQ0MgbWUgd2hlbiB5b3Ugc3Vi
bWl0IDopDQoNCg0KPg0KPj4gR2l2ZW4gdGhhdCBpdCdzDQo+PiByZWFsbHkgb25seSBhbiBhY3R1
YWwgcHJvYmxlbSB3aGVuIHRoZSBidWZmZXIgcmVnaW9uIGlzIHNpemVkIHRvbyBzbWFsbCwNCj4+
IEknZCBjb25zaWRlciBpdCBhIG5pY2UtdG8taGF2ZSBwaWVjZSBvZiBpbmZyYXN0cnVjdHVyZSB0
aGF0IG1ha2VzIExpbnV4DQo+PiBtb3JlIHJlc2lsaWVudC4gSXQncyBhIGJpdCBsaWtlIGNhc2Vz
IHdoZXJlIHlvdSBwcm92aWRlIHRvbyBsaXR0bGUgUkFNDQo+PiB0byB5b3VyIFZNIGFuZCBpdCBk
b2Vzbid0IHdvcmsuDQo+IEkgYWdyZWUgdGhhdCdzIGFuIGFjdHVhbCBwcm9ibGVtIHdoZW4gdGhl
IGJ1ZmZlciByZWdpb24gaXMgc2l6ZWQgdG9vIHNtYWxsLg0KPg0KPiAgIEFuIHVuZGVyc2l6ZWQg
RE1CIGxlYXZpbmcgdGhlIGRldmljZSB1bnVzYWJsZSBpcyB1bmRlcnN0YW5kYWJsZSwgdGhhdCdz
IGluZGVlZCBhIGNvbmZpZ3VyYXRpb24gaXNzdWUuDQo+DQo+IEhvd2V2ZXIsIGZhaWx1cmUgdG8g
YnJpbmcgdXAgYSBkZXZpY2UgYW5kIGNvbnRpbnVvdXNseSBjb25zdW1pbmcgQ1BVIHdpdGhvdXQg
bWFraW5nIHByb2dyZXNzIGFyZSB0d28gZGlmZmVyZW50IGZhaWx1cmUgbW9kZXMuDQo+DQo+IFNv
LCBJcyB0aGUgbGl2ZWxvY2sgZGVzY3JpYmVkIGluIHRoZSB2MSBjb3ZlciBsZXR0ZXIgc3RpbGwg
cG9zc2libGUgd2l0aCB2Mz8NCg0KDQpZZXMsIGl0IGlzLiBXaGVuIHRoZSByZWdpb24gY2FuIG5v
dCBob2xkIHRoZSBSWCBidWZmZXJzLCB0aGUgbWFwcGluZyANCmZhaWxzIHdpdGggLUVOT01FTSwg
dHJ5X2ZpbGxfcmVjdigpIGFza3MgZm9yIGEgcmV0cnkgYW5kIE5BUEkgcG9sbHMgDQphZ2FpbiBy
aWdodCBhd2F5LiBUaGF0IGNvbnRpbnVlcyB1bnRpbCB0aGUgcmVmaWxsIHN1Y2NlZWRzLCB3aGlj
aCB3aXRoIGEgDQp0b28gc21hbGwgcmVnaW9uIG1heSBiZSBuZXZlci4NCg0KQXMgd2UgaXRlcmF0
ZWQgYWJvdmUsIHRoaXMgaXMgbm90IGEgRE1CIHNwZWNpZmljIHByb2JsZW0uIFlvdSBnZXQgdGhl
IA0Kc2FtZSB3aXRoIFNXSU9UTEIuIEkgc3Bhd25lZCBhIFZNIHdpdGggdmlydGlvLW5ldCBvbiBh
IDEwMjQgZW50cnkgUlggDQpxdWV1ZSBhbmQgYSAxIE1pQiBTV0lPVExCIChzd2lvdGxiPTUxMixm
b3JjZSkuIEl0IHNwZW5kcyAxMDAlIG9mIG9uZSBDUFUgDQppbiBORVRfUlggYXMgc29vbiBhcyB0
aGUgaW50ZXJmYWNlIGlzIHVwLCB3aXRob3V0IHJlY2VpdmluZyBhIHNpbmdsZSBwYWNrZXQuDQoN
Cg0KQWxleA0K
