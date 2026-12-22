Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.64.237.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928639;
	b=mcJItw+iI89NzwGtoFsBBkuZkKSHIJ4pbuFugTnFpO4lSfld6mnuh9+lRrkles5buQmV
	 0APtBuYH84DbnS/+43Y4wlyZDKL/0/rINOI6ekT0uaMeKD4VZ0CjqZLQEAjNimg3/vPQ+
	 qhqTEPg2uwTxFteRlXjnDTUWbbdi5MwapBfu53V4tZrhkpcqf+G0L9MgTdtFA+8iiBygS
	 RRcEimwMdc3Z1Nwu71pduU4U8shw4FwQKMkrbbgbLXZOuaWpDFlZp9CqME7e/KaKP9iff
	 EAUUFlz3fLAFDihhkCq7GIMYLBmcgBv6j5jJbmMyWk58ZQOpjdIRN2ylLC7J7TX8a6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928639;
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
	bh=P6sz01lJ879kUJNlrmUOH2IUVck+0UyiSSJfUBxJaF8=;
	b=eH1cRXIGy6dNZJMwJ6wGovRWFYimk4k7SwUgWzpvIFXcsqL1IjDsfdnypoYK3lZ37Zp9
	 ldydwH4C/MpP4H+G3A773lxRB6xR5RVUWyzN8T4fBGf0Ul7C6z2Sp8kaZqFT8UHPnJc5/
	 rkvZMP4Adci9bWchZaaNUnxRLKp5c8IsLJMQYK0WXx6uQxb6qJ9VNYKPwjLu6zGKiXbpV
	 sxl8uN3kie+NH1XGe8/HjHQr9oQqPfioBirrEoWwiHrN72+1pexJGfCw0ljWC1KS6pQew
	 m8JGhIvtn8xlgDSjyHZFbbMYPANvQ4rQH62p78MJBjyl8urNQXYBthyMkYGkKRFuJ2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=Kyf6ppv9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.64.237.68
Received: from fra-out-009.esa.eu-central-1.outbound.mail-perimeter.amazon.com (fra-out-009.esa.eu-central-1.outbound.mail-perimeter.amazon.com [3.64.237.68])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4020A606A333;
	Tue, 22 Dec 2026 08:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4020A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=Kyf6ppv9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797928635; x=1829464635;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=P6sz01lJ879kUJNlrmUOH2IUVck+0UyiSSJfUBxJaF8=;
  b=Kyf6ppv98ha9HoTI0KNfsdSreK+R2lVq3CmYTQBDNgpQLZkVV9eEmfM6
   nfg9McGjQ8cjHf6UqJ/kXjl9Gu/IpSULYZNwoUIO5v+Es3Oir9wyAAPQ5
   /rqcABHsJtGF27IVlnfsRrvJeWRUbrHfxnDgAk9rTfGERgkx7Tk+ldlM+
   3Vfszgkj+UwtYMBZzpJrQW0t6/gc0VEcTSm2bcSMrjkleWc+ti1YSzr0r
   TPP0UgJrOsntj9QaSWPEYYSugkIgGIUpZB2Coh+ti5cbauEVPYqhAZqZG
   SeSCI+NsxyP+9dX5/EoYsTWnAMIv5Yg5cq65h8kurH8jpgGDQDj72TNEx
   w==;
X-CSE-ConnectionGUID: KAHueubgTiy4CQfvGUAmPA==
X-CSE-MsgGUID: 02ghOfW9QXaYS2xCfE8azw==
X-IronPort-AV: E=Sophos;i="6.29,119,1794873600"; 
   d="scan'208";a="25020214"
Received: from ip-10-6-11-83.eu-central-1.compute.internal (HELO smtpout.naws.eu-central-1.prod.farcaster.email.amazon.dev) ([10.6.11.83])
  by internal-fra-out-009.esa.eu-central-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:37:10 +0000
Received: from EX19MTAEUB001.ant.amazon.com [54.240.197.226:17511]
 by smtpin.naws.eu-central-1.prod.farcaster.email.amazon.dev [10.0.6.1:2525] with esmtp (Farcaster)
 id 224427f3-d650-4cac-ac6e-179438969671; Tue, 22 Dec 2026 08:37:10 +0000 (UTC)
X-Farcaster-Flow-ID: 224427f3-d650-4cac-ac6e-179438969671
Received: from EX19EXOEUA001.ant.amazon.com (10.252.50.110) by
 EX19MTAEUB001.ant.amazon.com (10.252.51.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 08:37:08 +0000
Received: from FR6P281CU001.outbound.protection.outlook.com (10.252.51.94) by
 EX19EXOEUA001.ant.amazon.com (10.252.50.110) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Tue, 22 Dec 2026 08:37:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YgG+5WEWhmyr7hIH2NazgGhjvKL+R5Nd3iS/+enhFsKPYEph0Mxlf1VbMIbfUQGJfZuMnTFtbyEWbCzshZffOIX/T+duKSzMmAG0rN/FJV0R8fRKJEpsxTEGo4oFyIHQubh70KpJv41cOm0W60Ssyx/aQ3Qa1Tbros9fiDeqDwvaqmL9cBymN5ACVzfFt8YVxG2CYmeTUbIaBJheT8ga+S7Dlf8Fs9+FWhkCF9LvBr/aoNFMoqZ7+5AjtKNWleORyyISujZnATP6TU/t2w/VarOkr4+Kr2DILNRkl0hW0Ffog/ocHzpppnrmZLvkABwAElBai1v8t0oEz6muX2irEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P6sz01lJ879kUJNlrmUOH2IUVck+0UyiSSJfUBxJaF8=;
 b=IO5jVAcVkc6s/E5hju43MZ7YTT1pRxBt5Tpt5FDBxMT6GNvqVxSmxTHABZEJxLsYhULqARbu8aWZ/d2zvLKQBiaXuRcDVKg6kihvvat3c2lOg04Blp933FFLeHCTaswZa0/5bxCSPzerWoXbmtGUKZ0y5BW3uxK3Z9DKGHMkLB5ZrdTL5JLVGezOK2VHqroh/OEn9LeO2CWCElpKIFOVSj+/Smuvtp42ItlyvlQ5ljCvK/Gp5aZseJ8hkrYcf3FfeFBvoCZ83NJg+WM+BjBTw3odF619yVhqbZjZEI+2xX46f1MP1R0Kfyuq/n2IDkajIUfJzHR16ul39yS9gHFalw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.de; dmarc=pass action=none header.from=amazon.de;
 dkim=pass header.d=amazon.de; arc=none
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:20d::13) by FR2P281MB3247.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:62::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:35:06 +0000
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d]) by FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:35:06 +0000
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
Thread-Index: AQHdke9YFtochdZbK0CLoWCeDM53hw==
Date: Tue, 22 Dec 2026 08:35:06 +0000
Message-ID: <21826db3-e3a8-4fe6-bc87-a6b336f7bd25@amazon.de>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <OS3PR01MB10251716E797CDB6D391C33DFE75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <2cfc89b9-a1cb-415e-9c0a-914fa142f081@amazon.com>
 <OS3PR01MB102519DDDA4F1757086445F91E75B2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
In-Reply-To: <OS3PR01MB102519DDDA4F1757086445F91E75B2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FRVP281MB744463:EE_|FR2P281MB3247:EE_
x-ms-office365-filtering-correlation-id: b6e33eaa-ff4e-42f9-1c42-08df60067b87
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|10067099003|13003099007|6133799003|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261022075727099003|261021135927099003|261022105027099003|261009223027099003|261026140227099003|4143699003|5023799004|11063799006|56012099006|38070700021|22082099003|18002099003;
x-microsoft-antispam-message-info: 40lXCGVHQt0cDDZCkT63/5KC/MCU7gMzOjzqAPQ5FmD+kJvoymVhbsnDK2/F81MH4aLonEXGSn/qdap85a7c8kL/1abL4WILReSdMy/JUJGGE3B+ExiS8IqA10APNAPrQvWs+QJA+0r1J1ftNdE3PaPWpmQ444STcM+5dsGCaV0sdM9OVyYe3ZZD+q7lkPsNbZh/fsz02WfVcC31NXBVfRV01qpn00HlRx3vVdUU6+0s5y1P4tW/7cnsRIM2ybFLo6FGStkvE2+UDshOTcuyOqNh3M4SAP74VSG1g179eCr79eHX22NpDnUbTfRjzjOY539ER5LoqOkSzvbe2qMuBO2KmC2pQGAz8Dd8+EW85mtsUTnUhNtwxeEd03HIjcnzoWZGABKhCRXO5ms4MyRWuPp5TZ2jTafo4anlPQ/prbD80ouLj9oUSGLJZo6YPqSymHmIdgmGDiEfrbbGa5P0DWu+3n3Hq+BUiLTCNsTzx1RfztisOtfrRFtfxe2JKufnFsA/ZxKTFLvHosf0PYSasaFK59XqfzzoJKwrF9H8SspvA9qGeeL/dMXWP3RZYu+5FIgTVIU2dd0VBtfslHc5K85+fhGYGNkdMiqAFUqThMuw1gQd2f11ZsAEsYtMd9vfFEvgBEe4MF7k695s9VJnWYagdPfVYjO2JBSpJYo6bvuz9mtIEFJqGiHpdVCqvUh2
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(10067099003)(13003099007)(6133799003)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261021135927099003)(261022105027099003)(261009223027099003)(261026140227099003)(4143699003)(5023799004)(11063799006)(56012099006)(38070700021)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OHFqRnJlclRFc0ZwNGQ5b0U5ZFFZUVlldkdveXV5eWNkb1hEK2JrU3VEVUYv?=
 =?utf-8?B?VHdleEpRVXdsQjlPZzMyRFBWT0xLUGN4UFN3T3NVZFFXNFNNNVQvNUxBTjF1?=
 =?utf-8?B?UUpSekFoRjM0YW55UExwRmdzUGNJVk1GQTFpMVMwNU1sL2Ryd2drM3J3TkFv?=
 =?utf-8?B?em80TW1NL1dxZlMyTkhpOXFBNzNRSUlBY0ZDbWU2aWpLQTZ2YUZRV1d3U0Ez?=
 =?utf-8?B?NEpkRXVOYk85cDE4bjZOcVZ2UjRYT2hlUG1ueEx5eGgxU2VyZWZ1d3JSYlVu?=
 =?utf-8?B?TC9KMGJGZGZKMUhSbXUwWU1nVEpMa3J0T05PSWN5NmpibmFFeDErUlJRUlVL?=
 =?utf-8?B?cjc0SUJhbHVqU0M4N3dMdENlek5rQWZYSUVuT0k5anZiTVpHYlE2Tm5SeERt?=
 =?utf-8?B?TW1tcS8zNmZreWpsa2RRMjc4M2tHbEprNlNSTFp2Ty8vdW5KNUV6Q3FweCsw?=
 =?utf-8?B?OTFyT3lIN2UzV25tS1J6R1FpZG9QWVRWMG5YMUZUWVdGVjVjdjdiSm9PUlI0?=
 =?utf-8?B?b3E0aXpiQkYvSHlMSTRaN3hscHZkNHF4K0JmMWxTVU5SRS9sdlhzNnV1TzNR?=
 =?utf-8?B?cFFvTEd4aW5zdkR2SVNJNGZKbFlDSEdvTHJ5c2g2R01ubzRLSW81d2NGaytG?=
 =?utf-8?B?RUlwb0gxRUVRS2QxVVJ1V3NibUhOMEt2RDZqS3IrV2dUdS9JVUdQZTFwanNW?=
 =?utf-8?B?ajlYWHNobHppM0lIUkZJVlJYWEkvQUNsQmhQenFBaVd4L2dick82dW1PUGhx?=
 =?utf-8?B?TmZHT3BFaCtXY0dzYk10VUtNQkpsU1ZpLzBlQnpzelA2ZEt0UVFrcXBHYVBP?=
 =?utf-8?B?OC9UVlRrT3RvZ0hyWVE5VEpsbjZBbmZoWUlxTFZ0Y0NobVRQVUlXWmJmblV2?=
 =?utf-8?B?YjY3VjB5WWttYTNYSWR3dnJPdWZVQXlMdW96ZXRmaHJEVkpRclVMTkNGTXZn?=
 =?utf-8?B?QnpEWnRqNzRIZHRFMFNQLzZaelJZK0M4SWswSncxTVpGaTV0MU5vYk5CMjV4?=
 =?utf-8?B?QzE2L1BjVGJnSWwwY0Q5Q3dtRnptWWIxaEFBV2w0UitFbU1ldlgxRVhGMHRp?=
 =?utf-8?B?aDVSNTVmZFROelRhaEhLTTgzTnpGYW9RSStreEp4a2VlaGVNUUUzREJpTFR2?=
 =?utf-8?B?Zlg0bTh6dkZiWThjYytReFBxTjhBbXdEN1R2YnlCUERkSG5PM1RuSW5oM2Q0?=
 =?utf-8?B?UjlDMUZpUE11cExrNXViTk83RnRsaXFPYkkrMTFGa09tSWRWWE9tS2xNYlZv?=
 =?utf-8?B?Z2pReENKdDlhNnI0dUh3Zk1GTWo2R3RYaG96QWtud3Y0NURQWVNadHV1SGRD?=
 =?utf-8?B?QjJPdTJJd2JlcWtlUzZRVUI1bHNLMitYY2MwbEs1VGpQc3YzNGtnUnJFUlEw?=
 =?utf-8?B?dkNmdUZjUTdPLzByZ0YwRU5oM2xyTEZTMUx4SnBkNURzUVZFZlVoNmJ1U21y?=
 =?utf-8?B?Y3NPR0E1Z1RpYmV3cUcxZTA3RWZqWEN3NVVtQVY0aXBzUm9TMDFLWTZ2aGtI?=
 =?utf-8?B?SWpFRW5JUG8wVjJrSVVOWHhBTVZBRjRYUzhKMU8yVGdwZXJkbmFVSC9DZktP?=
 =?utf-8?B?N1VkMlo0N2ozaTIzVzBydWxpRlNIRXdxRW5QeGpGb3Z6ci9Sd3JkTmF4MWhP?=
 =?utf-8?B?ejlSdWxrSHBURkxTSzRhdUk2VlZ1RXoxbEtTTml3V0h3bEt2cGppMGtSVldN?=
 =?utf-8?B?dTlSZC9JN1hjY0orYUtzSHJaVnBpUGZYTVZpVC9EQThMQ0RkNGlXM2V3WWdm?=
 =?utf-8?B?cFVtc3FTeWRVZTIzVlgvQ0pOWllVbmlSSzNzMnBZRkxQYWRNTWhhc2lUV2Vn?=
 =?utf-8?B?eVp4aElqbDBYaFA4anJaWjZYT0huRUluZ0dFSm5iZlhJZXhydWxYYjVqMjZC?=
 =?utf-8?B?d0lvZktrR3E4elMxQzEya3Y2bjE1bHdGSzBwSjBoaFNWR0lpZzlmODBQTHdJ?=
 =?utf-8?B?Tld1d0dGbGwwMzdQTmV1T2RlT0JKaTNyZC9DOEZQb2NXTHV2ZGc1ai9HUHA1?=
 =?utf-8?B?L2g0S25BcFRrYitHaWgzNzNEZ1R5NGpkbUVxYUJoWUdjUVVKcDNUWW1CK1FI?=
 =?utf-8?B?ZFR6ODhWT3NiUVNFQThhNjlPNVlOaXMyTUFKZlkwNUcySitBaC9tdy8yUmNU?=
 =?utf-8?B?dzIxd0lzNjQ2dmZGcitzZDMzZ0JreG9iYi9LUU1ONThwQ0pPeW9jNHFXU0V2?=
 =?utf-8?B?MmlHZHJUZ0dBVWMyWlczbVAvaG5qNW42U3lVK0labEV2RG5WdUJ1WHJON2c4?=
 =?utf-8?B?aXp6NWFwdzNrV3BxNThrMVlmMms3K2JjVHZXS3RFSHUwRkVkQzRkd0tDKzVB?=
 =?utf-8?Q?O9K57nY11N1puEXW7q?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C0DC2EB350E3A54C81BC965C094817F1@DEUP281.PROD.OUTLOOK.COM>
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
X-Exchange-RoutingPolicyChecked: k/2N07HB5i12up8Fhputsw3eTtj5QzOhiriXXYSmb9rbI5WHQCODF/JtMD5tAXLCF9r+ryLQdzXKCfUgW/Mbzwe3bJcz9/7BqApmbhrcMt/Dh0dl8owNpa7Xzi+otcvsc7perWt6uUdm3b9pZiC7i/hSDEICiOvGQAQvIDXwO6df0HpPOxdEBcefTZXGILmHcZbf4o7uRXdwXvr5ONerEAbwNABnTd9AFc/D4VomKtOql9RkTg2NGJpQE1d2x2XipOds0dfUaL7dIXrXZC16TPp+o+5wzUBAQEJ+lTXCg5q1Nl6LY1/3ZX7f3ma7eJm2x+JvM/6Beh5lQNxaTORJwA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b6e33eaa-ff4e-42f9-1c42-08df60067b87
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 08:35:06.7493
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: u8AJVE9qeyXGIkyrfijh3tg4hYByXWfDQfAxMVStLM+h/WAjwGrRnTuCI/iY+y2U
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR2P281MB3247
X-OriginatorOrg: amazon.de

DQpPbiAxOS4xMi4yNiAwNTo0NywgSmlhbWluZyBGYW4gd3JvdGU6DQo+PiBIaSBKaWFtaW5nLA0K
Pj4NCj4+IE9uIDE4LjEyLjI2IDE1OjUzLCBKaWFtaW5nIEZhbiB3cm90ZToNCj4+Pj4gVmlydGlv
IGRyaXZlcnMgdXNlIGd1ZXN0IG1lbW9yeSB0byBiYWNrIHZpcnRxdWV1ZXMgYW5kIHRoZWlyIGJ1
ZmZlcnMuDQo+Pj4+IFRoYXQgbWVhbnMgYSBWTU0gbmVlZHMgdG8gYmUgYWJsZSB0byBtYXAgZ3Vl
c3QgbWVtb3J5LiBUaGF0IGlzIG9rIGluIHRoZQ0KPj4+PiBub3JtYWwgdmlydCBjYXNlLiBJdCBn
ZXRzIGlja3kgd2l0aCBjb25maWRlbnRpYWwgY29tcHV0aW5nICh3aGVyZSB3ZSB1c2UNCj4+Pj4g
c3dpb3RsYiBhcyB3b3JrYXJvdW5kKSBhbmQgaXQgZGVmZWF0cyB0aGUgcHVycG9zZSBvZiBpc29s
YXRlZCB2aG9zdC11c2VyDQo+Pj4+IGJhY2tpbmcgZGV2aWNlcywgYmVjYXVzZSB0aGV5IGVuZCB1
cCB3aXRoIGZ1bGwgUkFNIGFjY2VzcyB0byB0aGUgZ3Vlc3QuDQo+Pj4+DQo+Pj4+IFNvIGluc3Rl
YWQsIHRoaXMgc2VyaWVzIHByb3Bvc2VzIGFuIGV4dGVuc2lvbiB0byB2aXJ0aW8gd2hpY2ggYWxs
b3dzIGl0DQo+Pj4+IHRvIGdpdmUgZWFjaCB2aXJ0aW8gZGV2aWNlIGl0cyBvd24gZGVkaWNhdGVk
IG1lbW9yeSByZWdpb24gdG8gY29tbXVuaWNhdGUNCj4+Pj4gd2l0aCB0aGUgaG9zdCwgY2FsbGVk
IERNQiAoRGV2aWNlIE1lbW9yeSBCdWZmZXIpLiBBIHRydXN0ZWQgaHlwZXJ2aXNvcg0KPj4+PiBj
YW4gZm9yY2UgRE1CIHRvIGJlIHByZXNlbnQsIHdoaWNoIHRoZW4gZW5hYmxlcyBzYWZlciwgbW9y
ZSBpc29sYXRlZCBhbmQNCj4+Pj4gcmVzaWxpZW50IGNvbW11bmljYXRpb24gYmV0d2VlbiBndWVz
dCBhbmQgaG9zdC4NCj4+Pj4NCj4+Pj4gV2l0aCBETUIsIHRoZSBkZXZpY2UgcHJvdmlkZXMgYSBz
aGFyZWQgbWVtb3J5IHJlZ2lvbiB0aGF0IGJvdGggcGFydGllcw0KPj4+PiBhZ3JlZSBpcyB0aGUg
ZnVsbCBtZW1vcnkgbWFwIGJvdGggaGF2ZSBhY2Nlc3MgdG8uIEFsbCBtZW1vcnkgb2Zmc2V0cw0K
Pj4+PiB0aGF0IHByZXZpb3VzbHkgd291bGQgaGF2ZSBiZWVuIGludG8gZ3Vlc3QgUkFNLCBhcmUg
dGhlbiBvZmZzZXRzIGludG8NCj4+Pj4gdGhpcyBzaGFyZWQgbWVtb3J5IGJ1ZmZlciByZWdpb24u
IE9uZSBuaWNlIHByb3BlcnR5IG9mIHRoaXMgaXMgdGhhdCBpdA0KPj4+PiBpcyBhIGdlbmVyaWMg
bWVjaGFuaXNtIGluIHRoZSB2aXJ0aW8gdHJhbnNwb3J0IGxheWVyLCBzbyBoaWdoZXIgbGV2ZWwN
Cj4+Pj4gZHJpdmVycyB3b3JrIHVubW9kaWZpZWQuDQo+Pj4+DQo+Pj4+IFRoZSBvbmUgZXhjZXB0
aW9uIGlzIHZpcnRpby1ncHUsIHdoaWNoIGF0dGFjaGVzIGd1ZXN0IHBhZ2VzIHRvIGEgcmVzb3Vy
Y2UNCj4+Pj4gYXMgaXRzIGJhY2tpbmcuIHY2IG9mIHRoZSBzcGVjaWZpY2F0aW9uIHJlcXVpcmVz
IHRoYXQgbWVtb3J5IHRvIGxpZSBpbg0KPj4+PiB0aGUgcmVnaW9uLCBzbyBwYXRjaCAxMSBoYXMg
dGhlIGRyaXZlciBkZWNsaW5lIHRoZSBmZWF0dXJlLg0KPj4+Pg0KPj4+PiBTd2lvdGxiIGNvdWxk
IGJlIHVzZWQgaW5zdGVhZCB0byBjcmVhdGUgaW5kaXZpZHVhbCBwb29scy4gQnV0IHRoYXQNCj4+
Pj4gYXBwcm9hY2ggaGFzIG11bHRpcGxlIGRvd25zaWRlczoNCj4+Pj4NCj4+Pj4gMS4gU3dpb3Rs
YiBpcyBhbiBPUyBwcmltaXRpdmUgd2hpY2ggaXMgbm90IGF2YWlsYWJsZSBpbiBhbGwgT3BlcmF0
aW5nDQo+Pj4+IFN5c3RlbXMuIERNQiBob3dldmVyIGxpdmVzIGluIHRoZSB2aXJ0aW8gdHJhbnNw
b3J0IGxheWVyLCB3aGljaCBtZWFucyB3ZQ0KPj4+PiBjYW4gYWRkIHN1cHBvcnQgZm9yIGl0IGlu
IGFueSBPUyBpbmRlcGVuZGVudCBvZiBnZW5lcmljIGxheWVycy4gVGhpcw0KPj4+PiBoZWxwcyB3
aXRoIFdpbmRvd3Mgc3VwcG9ydC4NCj4+Pj4NCj4+Pj4gMi4gV2UgbXVuZ2UgRE1BIHNwYWNlIHRv
Z2V0aGVyLiBETUIgcHJvdmlkZXMgYSBzZXBhcmF0ZSBETUEgc3BhY2UgcGVyDQo+Pj4+IHZpcnRp
byBkZXZpY2UuIFRoaXMgbWVhbnMgd2UgY2FuIGZvciBleGFtcGxlIGltcGxlbWVudCBhIGRldmlj
ZSBpbg0KPj4+PiB2aG9zdC11c2VyIGFuZCBnaXZlIHRoZSBpbXBsZW1lbnRpbmcgcHJvY2VzcyBv
bmx5IHZpc2liaWxpdHkgdG8gdGhlIERNQg0KPj4+PiByZWdpb24sIG5vdCBhbGwgb2YgZ3Vlc3Qg
bWVtb3J5LiBUaGF0IHJlZHVjZXMgdGhlIGV4cG9zdXJlIHRoZQ0KPj4+PiB2aG9zdC11c2VyIHBy
b3ZpZGVyIGhhcywgaW1wcm92aW5nIHNlY3VyaXR5Lg0KPj4+Pg0KPj4+PiAzLiBEZXZpY2VzIGNh
biBvcHQtaW4uIEEgaHlwZXJ2aXNvciBjYW4gY2hvb3NlIHRvIHVzZSBzdGFuZGFyZCB2aXJ0aW8N
Cj4+Pj4gc2VtYW50aWNzIGZvciBzZWxmLWltcGxlbWVudGVkIGRldmljZXMgKGUuZy4gTlNNKSwg
d2hpbGUgcmVxdWlyaW5nIERNQg0KPj4+PiBmb3IgZGV2aWNlcyBpbXBsZW1lbnRlZCBieSBsZXNz
IHRydXN0d29ydGh5IHByb3ZpZGVycy4gVGhlDQo+Pj4+IG5vbi10cnVzdHdvcnRoeSBkZXZpY2Vz
IGRvIG5vdCBnZXQgYW55IHZpc2liaWxpdHkgaW50byB0aGUgdHJ1c3R3b3J0aHkNCj4+Pj4gb25l
cywgZXZlbiB3aXRoIERNQiBpbiBwbGFjZSBmb3IgYm90aC4NCj4+Pj4NCj4+Pj4gQW5vdGhlciBv
cHRpb24gaXMgdmlydGlvLWlvbW11LiBUbyByZXN0cmljdCBETUEgdmlzaWJpbGl0eSwgdmlydGlv
LWlvbW11DQo+Pj4+IGFsbG93cyB0aGUgZ3Vlc3QgdG8gb3BlbiBzcGVjaWZpYyB3aW5kb3dzIGlu
dG8gZ3Vlc3QgbWVtb3J5IHRvIHRoZQ0KPj4+PiBkZXZpY2UsIGJ1dCBpdCBjb21lcyB3aXRoIGl0
cyBvd24gYmFnIG9mIHByb2JsZW1zLCBzdWNoIGFzIGR5bmFtaWMNCj4+Pj4gYWxsb2NhdGlvbnMg
YW5kIGNvbXBsaWNhdGVkIGRldmljZSA8LT4gaW9tbXUgY29ubmVjdGlvbnMgdGhhdCBuZWVkIHRv
IGJlDQo+Pj4+IHJlcHJlc2VudGVkIHJlbGlhYmx5Lg0KPj4+Pg0KPj4+PiA9PSBMaW1pdGF0aW9u
cyA9PQ0KPj4+Pg0KPj4+PiAgICAgLSBPbmx5IFBDSSBpcyB3aXJlZCB1cC4NCj4+Pj4gICAgIC0g
RmVhdHVyZSBiaXQgNDQgYW5kIHRoZSB0d28gcmVnaXN0ZXJzIGF0IG9mZnNldHMgMHg0MCBhbmQg
MHg0MiBvZiB0aGUNCj4+Pj4gICAgICAgUENJIGNvbW1vbiBjb25maWd1cmF0aW9uIGFyZSBwcm92
aXNpb25hbDogdGhlIE9BU0lTIHRlY2huaWNhbA0KPj4+PiAgICAgICBjb21taXR0ZWUgaGFzIHRo
ZSBzcGVjaWZpY2F0aW9uIGFuZCBoYXMgYWxsb2NhdGVkIG5vbmUgb2YgdGhlbS4NCj4+Pj4NCj4+
Pj4gICAgIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3ZpcnRpby1jb21tZW50LzIwMjYxMTA5MTQz
NDUxLjYwNTU4LTEtamFzcHdpc2VAYW1hem9uLmNvLnVrLw0KPj4+Pg0KPj4+PiA9PSBUZXN0aW5n
ID09DQo+Pj4+DQo+Pj4+IFRoaXMgd2FzIHJ1biBhZ2FpbnN0IGRldmljZXMgdGhhdCBvZmZlciBE
TUIgYW5kIG5vdA0KPj4+PiBWSVJUSU9fRl9BQ0NFU1NfUExBVEZPUk0sIHdpdGggYSAxNiBNaUIg
cmVnaW9uIG9uIGVhY2ggZGV2aWNlLiBBIGtlcm5lbA0KPj4+PiB3aXRob3V0IHBhdGNoIDEyIGZp
bmRzIHRoZSByZWdpb24gYW5kIHRoZW4gaGFuZ3Mgd2l0aCBub3RoaW5nIGluIHRoZSBsb2c7DQo+
Pj4+IHdpdGggaXQsIDE1MzYgTWlCIG9mIE9fRElSRUNUIGJsb2NrIHJlYWRzIGFuZCAxNjAgTWlC
IG9mIFRDUCB0cmFmZmljDQo+Pj4+IGJldHdlZW4gdHdvIHZpcnRpby1uZXQgZGV2aWNlcyBnbyB0
aHJvdWdoIHRoZSByZWdpb25zIHdpdGggbm8gYWxsb2NhdGlvbg0KPj4+PiBmYWlsdXJlLg0KPj4+
Pg0KPj4+PiBXaXRoIHBhdGNoIDExIHJldmVydGVkLCB2aXJ0aW8tZ3B1IGFjY2VwdHMgdGhlIGZl
YXR1cmUgb24gc3VjaCBhIGRldmljZQ0KPj4+PiBhbmQgdGhlIGRldmljZSB0aGVuIGZhaWxzIGV2
ZXJ5IHJlc291cmNlIGNvbW1hbmQ7IHdpdGggaXQsIHRoZSBkcml2ZXINCj4+Pj4gZGVjbGluZXMg
dGhlIGZlYXR1cmUuDQo+Pj4+DQo+Pj4+IFBhdGNoZXMgMSB0byA1IGRvIG5vdCBuZWVkIHRoZSBy
ZXN0IG9mIHRoZSBzZXJpZXMuIFBhdGNoIDEgbWFrZXMNCj4+Pj4gdmlydGlvLXBjaSByZXBvcnQg
dGhlIGNhcGFiaWxpdHkgbGVuZ3RoIGl0IGFjdHVhbGx5IG1hcHBlZCwgYW5kIHBhdGNoZXMgMg0K
Pj4+PiB0byA1IHJlbW92ZSBhbiBBUEkgbm8gZHJpdmVyIGNhbGxzIGFuZCBhIHN0YWxlIHdvcmtl
ZCBleGFtcGxlIGluIGEgdmRwYQ0KPj4+PiBjb21tZW50LiBQYXRjaCAxIGFuZCBwYXRjaCA1IGNh
cnJ5IEZpeGVzOjsgcGF0Y2ggNSdzIGFyZSBvbGRlciB0aGFuIHRoaXMNCj4+Pj4gc2VyaWVzLCBh
IGZhaWxlZCBtYXBwaW5nIGFycml2aW5nIGZyb20gYSBwYWNrZWQgcmluZyBhcyAtRUlPLCB3aGlj
aCBmYWlscw0KPj4+PiBhbiBJL08gdGhhdCBvbiBhIHNwbGl0IHJpbmcgaXMgb25seSBiYWNrLXBy
ZXNzdXJlLg0KPj4+Pg0KPj4+PiBUaGlzIHNlcmllcyB3YXMgd3JpdHRlbiB3aXRoIGFuIEFJIGNv
ZGluZyBhc3Npc3RhbnQsIHdoaWNoIGRyYWZ0ZWQgdGhlDQo+Pj4+IGNvZGUsIHRoZSBjaGFuZ2Vs
b2dzIGFuZCB0aGlzIGNvdmVyIGxldHRlci4gQWxsIG9mIGl0IHdhcyByZXZpZXdlZCBhbmQNCj4+
Pj4gcmV3b3JrZWQsIGFuZCBldmVyeSBjb21taXQgY2FycmllcyBhbiBBc3Npc3RlZC1ieTogdHJh
aWxlci4NCj4+Pj4NCj4+Pj4gSmFzcGVyDQo+Pj4+DQo+Pj4+IHYyOiBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9hbGwvMjAyNjA4MTgyMTE0MjUuOTEwMDktMS1ncmFmQGFtYXpvbi5jb20vDQo+Pj4+
IHYxOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjA4MDkxODIwMTAuMzI5MzEtMS1n
cmFmQGFtYXpvbi5jb20vDQo+Pj4+DQo+Pj4+IHYyIC0+IHYzOg0KPj4+Pg0KPj4+PiAgICAgLSBB
ZGQgQWNrZWQtYnkgb24gcGF0Y2hlcyAyIHRvIDUgKEV1Z2VuaW8pDQo+Pj4+ICAgICAtIERyb3Ag
dGhlIEZpeGVzOiBmcm9tIHRoZSB2ZHBhIGNvbW1lbnQgcGF0Y2ggKEV1Z2VuaW8pDQo+Pj4+ICAg
ICAtIFJlcG9ydCB0aGUgY2FwYWJpbGl0eSBsZW5ndGggYWN0dWFsbHkgbWFwcGVkIChTYXNoaWtv
KQ0KPj4+PiAgICAgLSBEZWNsaW5lIFZJUlRJT19GX0RNQiBpbiB2aXJ0aW8tZ3B1DQo+Pj4+ICAg
ICAtIFVwZGF0ZSBjb21tZW50cyBhbmQgbWVzc2FnZXMgdG8gdjYgb2YgdGhlIHNwZWNpZmljYXRp
b24NCj4+Pj4gICAgIC0gUmV0aXRsZSB0aGUgRE1BIHF1aXJrIHBhdGNoLCB2NiBtYWtpbmcgdGhl
IHR3byBmZWF0dXJlcyBpbmRlcGVuZGVudA0KPj4+PiAgICAgLSBSZXNldCB0aGUgaGlnaC13YXRl
ciBtYXJrIHRvIHplcm8sIGFzIHN3aW90bGIgZG9lcyAoU2FzaGlrbykNCj4+Pj4gICAgIC0gU2tp
cCByZW1vdmluZyBkbWIvIG9uY2UgdGhlIGRldmljZSdzIGRlYnVnZnMgZGlyZWN0b3J5IGlzIGdv
bmUNCj4+Pj4NCj4+Pj4gdjEgLT4gdjI6DQo+Pj4+DQo+Pj4+ICAgICAtIFJlbW92ZSB0aGUgdW51
c2VkIG1hcCBzeW5jIEFQSSAoTWljaGFlbCkNCj4+Pj4gICAgIC0gRHJvcCB0aGUgc3luYyBvcGVy
YXRpb25zIGZyb20gdmlydGlvX21hcF9vcHMgKE1pY2hhZWwpDQo+Pj4+ICAgICAtIERyb3AgdGhl
IHN0YWxlIG1hc2sgZXhwYW5zaW9uIGluc3RlYWQgb2YgY29ycmVjdGluZyBpdCAoTWljaGFlbCkN
Cj4+Pj4gICAgIC0gVHJlYXQgVklSVElPX0ZfRE1CIGFzIGltcGx5aW5nIFZJUlRJT19GX0FDQ0VT
U19QTEFURk9STQ0KPj4+PiAgICAgLSBSZWFkIHRoZSByZWdpb24ncyBtZW1vcnkgdHlwZSBhbmQg
YWNjZXB0IG9ubHkgYSBjb2hlcmVudCBvbmUNCj4+Pj4gICAgIC0gUmV3cml0ZSB0aGUgcmVnaW9u
IGFsbG9jYXRvciBvdmVyIGdlbl9wb29sDQo+Pj4+ICAgICAtIFJldHVybiAtRU5PTUVNIGluc3Rl
YWQgb2YgLUVJTyBmcm9tIGEgZmFpbGVkIHBhY2tlZCByaW5nIG1hcHBpbmcNCj4+Pj4gICAgIC0g
RHJvcCB0aGUgcGF0Y2ggdmFsaWRhdGluZyBwcmVtYXBwZWQgYWRkcmVzc2VzIHRocm91Z2ggdGhl
IG1hcA0KPj4+PiAgICAgLSBEcm9wIHRoZSBwYXRjaCByZXBvcnRpbmcgYSBib3VuZGVkIHBvb2wn
cyBleGhhdXN0aW9uIGFzIC1FTk9TUEMNCj4+Pj4gICAgIC0gRHJvcCB0aGUgcmFuZ2Ugd2l0aGhl
bGQgZm9yIGEgdmlydHF1ZXVlJ3MgZmlyc3QgZGVzY3JpcHRvciBjaGFpbg0KPj4+PiAgICAgLSBE
cm9wIHRoZSAucnN0IGFuZCBkZXNjcmliZSB0aGUgcmVnaW9uIGluIHRoZSBoZWFkZXJzIGluc3Rl
YWQNCj4+PiBUaGUgdjEgY292ZXIgbGV0dGVyIHJlcG9ydGVkIGEgbGl2ZWxvY2sgYW5kIHN0YXJ2
YXRpb24gd2l0aG91dCB0aGVzZSB0d28gcGF0Y2hlcy4NCj4+PiBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9hbGwvMjAyNjA4MDkxODIwMTAuMzI5MzEtMS1ncmFmQGFtYXpvbi5jb20vDQo+Pj4NCj4+
PiBCdXQgaXQgc2VlbXMgdGhlc2UgdHdvIHBhdGNoZXMgd2VyZSBkcm9wcGVkPw0KPj4+DQo+Pj4g
c28sIHdoYXQgcHJldmVudHMgdGhhdCBmcm9tIGhhcHBlbmluZyBpbiB2Mz8NCj4+DQo+PiBUaGVz
ZSBmaXhlcyB3ZXJlIG9ubHkgbmVjZXNzYXJ5IHdoZW4gdGhlIERNQiByZWdpb24gd2FzIHNpemVk
IHRvbyBzbWFsbCwNCj4+IGJ1dCB3ZSB0aGVuIHRyeSB0byBwcmVmaWxsIG1vcmUgdGFyZ2V0IGJ1
ZmZlcnMgaW5zaWRlIHRoYXQgcmVnaW9uIHRoYW4NCj4+IGl0IGNhbiBob2xkLiBUaGUgbmV0IGVm
ZmVjdCBpcyAiZGV2aWNlIGlzIG5vdCBmdW5jdGlvbmFsIiwgd2l0aCBvcg0KPj4gd2l0aG91dCB0
aGUgcGF0Y2hlcy4gU2luY2UgdGhleSBvbmx5IGNoYW5nZWQgdGhlIGZhaWx1cmUgbW9kZSwgd2UN
Cj4+IGRyb3BwZWQgdGhlIHBhdGNoZXMuIChzZWUgdGhlICJEcm9wIHRoZSAuLi4iIGxpbmVzIGFi
b3ZlIG9uIHYxIC0+IHYyKS4gSQ0KPj4gZXhwZWN0IHlvdSBzaG91bGQgc2VlIHRoZSBzYW1lIHR5
cGUgb2YgYmVoYXZpb3Igd2l0aCBhIHRvbyBzbWFsbCBzaXplZA0KPj4gU1dJT1RMQiB3aXRob3V0
IERNQi4NCj4+DQo+PiBUaGVyZSBhcmUgcHJvYmFibHkgd2F5cyB0byBoYW5kbGUgdGhpcyBjYXNl
IG1vcmUgZ3JhY2VmdWxseS4gQnV0IEkgYWxzbw0KPj4gZG9uJ3Qga25vdyBpZiB0aGlzIGlzIGEg
cmVhbCB3b3JsZCBwcm9ibGVtPw0KPiBNYXliZSB3ZSBzaG91bGQgZG8gdGhpcyB0aGUgb3RoZXIg
d2F5IGFyb3VuZC4NCj4NCj4gU2hvdWxkbid0IHRoZSBkcml2ZXIgYWRqdXN0IHRoZSBudW1iZXIg
b2YgUlggYnVmZmVycyB0byBmaXQgdGhlIERNQiwgcmF0aGVyIHRoYW4gZXhwZWN0IHRoZSBkZXZp
Y2UgdG8gZ3Vlc3M/DQo+DQo+IEFuZCwgSSB3b25kZXIgaWYgRE1CIGNhbiByZWFsbHkgbWFrZSB0
aGlzIGNvbXBsZXRlbHkgdHJhbnNwYXJlbnQgdG8gdGhlIGRyaXZlcnMuDQoNCg0KVGhlIHNpemlu
ZyBvZiBSWCBidWZmZXJzIHRvZGF5IGRlcGVuZHMgb24gUkFNIHNpemUuIFdpdGggRE1CLCBidXQg
YWxzbyANCndpdGggU1dJT1RMQiBvciBhbnkgb3RoZXIgbWVjaGFuaXNtIHRoYXQgcmVzdHJpY3Rz
IHRoZSBzaXplIG9mIERNQSdhYmxlIA0KbWVtb3J5LCB0aGF0IG1hdGggc2ltcGx5IGRvZXMgbm90
IHdvcmssIHllcy4NCg0KU28gSSBhZ3JlZSAtIG1heWJlIHRoZSBhY3R1YWwgc29sdXRpb24gdG8g
YWxsIG9mIHRoaXMgaXMgdG8gaGF2ZSB0aGUgDQpuZXR3b3JrIGRyaXZlciAodmlydGlvLW5ldCBp
biB0aGlzIGNhc2UpIGV4cG9zZSBhbiBvcHRpb25hbCBwcm9wZXJ0eSB0byANCnRoZSB1bmRlcmx5
aW5nIG5ldHdvcmsgc3RhY2sgdGhhdCBpbmRpY2F0ZXMgdGhlIGFtb3VudCBvZiBtZW1vcnkgaXQg
aGFzIA0KbGVmdCB0byBmaWxsLiBBbmQgdGhlbiB0aGUgUlggYnVmZmVyIHByZS1hbGxvY2F0b3Ig
Y2FuIGNvbnN1bWUgdGhhdC4NCg0KV291bGQgeW91IGJlIGludGVyZXN0ZWQgdG8gdHJ5IGFuZCBi
dWlsZCBzdWNoIGxvZ2ljPyBHaXZlbiB0aGF0IGl0J3MgDQpyZWFsbHkgb25seSBhbiBhY3R1YWwg
cHJvYmxlbSB3aGVuIHRoZSBidWZmZXIgcmVnaW9uIGlzIHNpemVkIHRvbyBzbWFsbCwgDQpJJ2Qg
Y29uc2lkZXIgaXQgYSBuaWNlLXRvLWhhdmUgcGllY2Ugb2YgaW5mcmFzdHJ1Y3R1cmUgdGhhdCBt
YWtlcyBMaW51eCANCm1vcmUgcmVzaWxpZW50LiBJdCdzIGEgYml0IGxpa2UgY2FzZXMgd2hlcmUg
eW91IHByb3ZpZGUgdG9vIGxpdHRsZSBSQU0gDQp0byB5b3VyIFZNIGFuZCBpdCBkb2Vzbid0IHdv
cmsuDQoNCg0KQWxleA0K
