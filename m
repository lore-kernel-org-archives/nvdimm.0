Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870236;
	b=d19BjaiGqNhUhYBxO8iAKnmzlwMIAcn2pw7wyXPJnMZmfO2lagdCyxvk3gxEo4w5taui
	 OKrFFfCG4YtSQGAtjm1gp6glgczbBDdpys1eGbwfNHG9XqLA4a12Kn0qgLSVa5g9VlnUq
	 Kbu9lsCuJYAXuAStS/d2FrFQF/YtqhGEP9388G3UGw3UQlJx49f91aKbWByuRBHdqH8a8
	 O9L36AHXxRFmRlbvh9ctERDaQN9Gxnj823tv2ghh9ufxcFa641hhJBI0V7pToMhNecro1
	 9kbI+tEOdhQ/qswCJenZOTEKLXJOIszI86iV8Bbf/vKYCc1NWxUuiAcx0GZn9ABbOTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870236;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=n5h3XquIIJgVB27DtrQxLnxQa2wSwmYGYyg8WpzevDM=;
	b=ok4vz64fqpBkou42AT0MapIwHFGOn0Kilw8Z5njDNkUrcByC3nYOonibAlDjTBLsBHTH
	 frf4gfBVIp32Wwx7/AphhQNgKtRemhyIX8+ctVDz1D3cVgegqwN18OUfZ9V5C+WIownVs
	 pwnAYUJsl1vyuBWoa1pfOPmxBxpjAFzfoD8pq0qhUZ/Sivgmw1GQYM4YidTGCoetfzJ4N
	 bmd+WsCFYzMPMxy3hVLigaLRdRe5WTjBs5FYqlr+vQTDSYvilTajMYoy0IgcvOT5IyDun
	 gRm8dhSCUJJ2s9lmUzOsZ35bOxasgxitsOeNmtaBIPhhpRx1sAeHeWWxB39PbKjWUPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xcena.com;
	spf=pass smtp.mailfrom=xcena.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.85
Received: from SLXP216CU001.outbound.protection.outlook.com (mail-koreacentralazon11021085.outbound.protection.outlook.com [40.107.42.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09636606A327
	for <nvdimm@lists.linux.dev>; Thu, 10 Dec 2026 02:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09636606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xcena.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xcena.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nQpuJyQ44XF6ZiNLgepHNNcDbDM7DiJ3Z0bsWKwG5Ln2lfBNDsTlxFHjgEe1I6mb73GatITL80hmixfU7eIijJLXMe3wV5rOZ3KPeO94K2PtMX/VJf9uD/f4BKDH0bykY/UeFo3iL1q12H43MO8zkATpdL4lLw++Msf2nkhw856Uq9XAbtFhHaoDY7bM2OlSQOj32lOLLWbZNVPsYd9Z0di7bx2I+ngGtxwLiQzKWRVdmSBraxXb4DAYrsZ3tp9F0QCionVLl35M9PoR8cGMn6E0MP1MUSy2OcbhKFgbECNS4p9hZy8i2aF5JqvJ3KoVDd6Rj4gdfXRWrPlEYndLnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n5h3XquIIJgVB27DtrQxLnxQa2wSwmYGYyg8WpzevDM=;
 b=dcZAcpKoZlyvEsqqv75GHCjOAtm4P4ttJMYBYtglOmaPmQjRqP+YU2EVWsqLnF3YFmYnoak2XYyLqKCs0yud6g4yDY/lOLx1N5ioxvxW0QfqrSZQbbKwGPHfxWEvonXaV47ysGQp40nJoaJ0L6ref6zSaEB8UHv1yzyy/pmHaxd55DC+lP2sNJJP5F81rz6ZSDjW87TKNU2Tuj93Ic8jijZ742vfBVToOyqbap3HZWy4+Nd94cTtnF3uEJvAKZ7kea4qsSOjFuzZd21S9fgDWMJ/mIaC+8houxkvH6HvP8U8OorFcrBeuw3yxVdKkofs0qtraLI7yiUqHIgn0pxm3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=xcena.com; dmarc=pass action=none header.from=xcena.com;
 dkim=pass header.d=xcena.com; arc=none
Received: from SE2P216MB328816.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:30a::12) by SEWP216MB229610.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:34d::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 02:37:12 +0000
Received: from SE2P216MB328816.KORP216.PROD.OUTLOOK.COM
 ([fe80::8e9f:b072:a6c2:d904]) by SE2P216MB328816.KORP216.PROD.OUTLOOK.COM
 ([fe80::8e9f:b072:a6c2:d904%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:37:12 +0000
From: =?utf-8?B?7LCo7KSA7Zi4?= <junho.cha@xcena.com>
To: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>, Vishal Verma
	<vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, Alison
 Schofield <alison.schofield@intel.com>
CC: "nvdimm@lists.linux.dev" <nvdimm@lists.linux.dev>,
	"linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH] dax/device: Fail open of a disabled device
Thread-Topic: [PATCH] dax/device: Fail open of a disabled device
Thread-Index: AQHdh4ghYEXoBkscyEGjEl4QHyL1krdVI4OAgABrJlA=
Date: Thu, 10 Dec 2026 02:37:12 +0000
Message-ID:
 <SE2P216MB3288164533992254CE15185C7DF6542@SE2P216MB328816.KORP216.PROD.OUTLOOK.COM>
References:
 <20261209-junhomax-fix-dax-open-disabled-device-v1-1-e00f57ea93b7@xcena.com>
 <4b107243-06bc-4173-875c-65d3d6387fbc@amd.com>
In-Reply-To: <4b107243-06bc-4173-875c-65d3d6387fbc@amd.com>
Accept-Language: ko-KR, en-US
Content-Language: ko-KR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=xcena.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SE2P216MB328816:EE_|SEWP216MB229610:EE_
x-ms-office365-filtering-correlation-id: d9e9333c-cdea-4b34-eda6-08df56667e9f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|42112799006|366016|23010399003|376014|38070700021|10067099003|261102123227099003|56012099006|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 0G85wvZeNj0wGy8h9Afo3cQtlATxwBu/g1WPC+xXiaGTixp5jw32etqDXPAg+R/dTJjCemlNZVDq9LM0S3pZGEzQhIn8SjN1NamlE2V5kMDREBsEbl5cwUN2BczB4O+X7xjg/1iKMoMfe3M4qoHiqROPrN3ei1Gbe6zMZDKuRu+67MsgXOndktTcwXe8zPlyqxfLQWuIJH1zPLQKmIMqbN/w6KnBHxoYVNEsHFipSsGq0jDZ7P24qKQSMNUxDLHdToD9aI2IzSAloecngZsuaMneHgJBK8vajeenhPUsZww8zhUxNONkf1HxRzCQA8GjS5uiGFYGydtn1tTvs+yJVXrYJQZUrEKnADLvx7jCFUHf+0xe3iHT2VsoHdCBYHN1x5tumduS4EDXHc2WIT/VJTauvhSZv16ljEsxooOvFTsOmCWLhu83U5v+89LBWEy9phyPs0QS/pas5WBjT/9FS6d0LwN7FmctsM0IUkZFzv3PObxDYWnzSMF44029LN7fE6JtwvFP4ecjUEnr24obSRzfIsEZV+BDXFWSfDYSK0AzsqARmJEuxXYUq/LxCrKfVM1BCzawzQ4NzA4HGbsAf69WuLQsu+mV3hI4p2yZ9xDBB+wPY5PA6SKDqkRW9+20MKUEp745sxN7XtlRTE8aRW+VMQjNp9QrGtFxkdUCJzuXmhGbPqAI/43kImZYWdszQi2gLyx7aTjgi8KwsuIo0OZ6e58TFlIgiFOMMcZHFh0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ko;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SE2P216MB328816.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(42112799006)(366016)(23010399003)(376014)(38070700021)(10067099003)(261102123227099003)(56012099006)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MVA0RDFjTUFxNUhXZDdHN2NiaGM1RVU1VGZwbmV4OVRLN0pEMTYwY2ZGdzNM?=
 =?utf-8?B?MkJrU0hpN25UNU84UTFkSDB6cWlhdnRpTlBISWUzWEN4eUswbnU5TzhuNGlt?=
 =?utf-8?B?UTd3dWp2Vm54bGRkT1Q0SXNhQkFoVU5xWXZ3Q1FvZ2Q4VCtRa1pUTDVUdml3?=
 =?utf-8?B?QlNleFNWWmswa1dudThQWWpwTmo2UE1CRnRLSFFNZ29XUnMxK01CSDJCOWM5?=
 =?utf-8?B?WjNZdjZ3NjYzTEcyOFJPNjljMnF3S3NIZ0NYcHNuUUNxdGo5dEZZU3IvbUJl?=
 =?utf-8?B?Q0kxUGhVY1EvSVk4OGVjcDZObW5oakd6a21aeGtqUlhjWXZwT2tMUksvTlE0?=
 =?utf-8?B?TlpaTFhkNkhCNWxmUmZyZ0o4Skw5U3hJa2ZxYVg0Uk12WG5IS1JoeTc0VGRW?=
 =?utf-8?B?NStDWm9TalhPdnVaMnJpVWRMb0ZLU0hMRFlnZG1LblFiQ3habWFSZFRsTnV3?=
 =?utf-8?B?cGpiemFiWTduR3c5azBSS09KeGVGUkNEcUFMQklESXJVZXUySTVCamFuTjE2?=
 =?utf-8?B?dnJZSU5GbzNNRFV3Z0lzMkdnbXhsTjBueVhRMUxya1lveFVTbXhlSlo5MFBJ?=
 =?utf-8?B?UE5TSWdXd21ZK0UzWXcrejh5ME44US9qeVE0WnhrTzJscmpsR2VRTFFuNGNv?=
 =?utf-8?B?Y2RnNTNMS01rTTJDcXNHeGpoV1J6SVd5ekNYYVFJVDBoQWNaSi9vV3N3OVNk?=
 =?utf-8?B?K0FwRVk5bUZqbnFLUEdiVU82S0VGOEVYMlhtTkNWZ05RL0xIUEpFdjJkbWNO?=
 =?utf-8?B?MzJkNkJCWWxvVTdDOHFWWXRkaHdkYUlpVnY4Tnh2NUFEc0FVdG15YldGdzNr?=
 =?utf-8?B?dXQyK2tkQVpESDlBYTczNGdhcTBvZ2NJOEVRcTQrZjFpM3E4QUl6dDBXV3V3?=
 =?utf-8?B?b3dnd1FFRFBMd0dORndVMmNBY1E0WjA0YkZ2aDA2SklldGdsNFZjRHJXMmVR?=
 =?utf-8?B?R2k3NlE0M1pHYnJBeFltS2RkNHFmLzlFTEtJZlFqL25acGtiVWhuVVowb3pm?=
 =?utf-8?B?M3hXS0VpNHRCQ3E3Ym5Ebm81M2dMVEZtYWdST2wwOEJZRkp2dFdCblJvVDlT?=
 =?utf-8?B?T205OTV4UGpTSytRSmZmTEE5RWxPL1Z4dzZ3eElERXlVeStyYkFTV1FzN3lX?=
 =?utf-8?B?MFNmNHRPN1BMVVJsWW9IcWpRYzZaS25iVXNUM0RzNkVyY1FrTlltd1pML2RC?=
 =?utf-8?B?RGhDc2RCcHEzRHNMMFJlanZpU2xZYkVlQVBZNGJwdEdodzlXbk5DWFdqK0JB?=
 =?utf-8?B?OStWUWhoM1liUHMxcktNNnlFZkVIcGxqekdSMHN1bXoyeU1nL1dlWnZXT05V?=
 =?utf-8?B?N1I4VnF0dmhEYUQycEZmdzV4ZGJhS0V4RXZwWTBuZVRXZk1CNk9EV0V1bHBC?=
 =?utf-8?B?WUZlOEU0ZURxRHJxSlVUTGpKdUczamppQ2JhNCtyKytxKzFVVG5QNFZhTHBy?=
 =?utf-8?B?WjU5azF3M25FcDBFRmhaWlZSSkhJa3AwcThzU3V4M090WjgrQ2MvZlE5K2ll?=
 =?utf-8?B?OC94ZXF4RzcwM2h4ZXVaQWZIU3VOWVYxdzVWd2pxSTBjdGNOQzJ1Nkg5c1A3?=
 =?utf-8?B?b0lwTmwwSWNidHpvczRrekRQa2tibnRyeGZnOTZOVExpZ0dTd2RiOU1BSTl2?=
 =?utf-8?B?VmVDNGhob3pKMWlUelpYcHJjbTc1UnBYVmIyamM4S0JiMng3WldrYnRUNHU1?=
 =?utf-8?B?SFZCODhxZkJMWTRXTDZzbXBuOXNsZkppOGhIOXk4ajdIZGZlK0QrYjBnZDUw?=
 =?utf-8?B?Q0oyVWRRV2ZlVUhYSDhmeEJzbzRTNjRaNWxvRVBrNTFmSHFYWW1hM1ZWWW5Q?=
 =?utf-8?B?VkNlZ2p6bEREcFRjOGcxUDB3SlJGN3luVXNBN1dhMDlTOWo3YUdENnNlcEZV?=
 =?utf-8?B?K3hSdERNdlR1UVJyalNDckV6akdhN0xJbDN6WkFScklpcHQ0MDZ0LzdnTnMx?=
 =?utf-8?B?YlNuL3poenZoZ1lrNHBrSXRSRkJmUXNOSndKS0pXU2lRZGVjTU9IZlBMN2pI?=
 =?utf-8?B?Zm5FY1Y2bkJFUmRDUm1lWWVSdElWOFN0c3VpYUUrYzBVNUJMVnJDaVR4RjJj?=
 =?utf-8?B?ZElmbGh3ckhDd3U0djBIZjRrK0VBY0hlS1AxL2hoRmNFZUI4N3JXU3hOVDR5?=
 =?utf-8?B?OE54N1NIcTkvRjB4bUpLRGNzd0dKVHNTR1FKbzNZRjVEemRweC85eXQxTU01?=
 =?utf-8?B?TVNuQ2RXK05xVzVVWkJKTFBHV3FUZUpTaUtYZGxRb1A1OEhncGdiZzZ4cTZX?=
 =?utf-8?B?U3NneUV0N2pmamUyL2o2UDJCU2EyWjh4dktYQTJ0cW9JS2xqVWJONXBmL2RB?=
 =?utf-8?Q?VDbgWxbcsEReg1WEYy?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: xcena.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SE2P216MB328816.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: d9e9333c-cdea-4b34-eda6-08df56667e9f
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 02:37:12.0639
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b6b27f63-aa52-4904-bb98-c040d01eb7f9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oxGI8fljVI+kfCo/K3MsVankDYUb4jgfOucD/QESjrqj+AMCoxpG6MyaIotDAEk4zYAgl5O/4R/4cxy1XkzMLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEWP216MB229610

T24gMTIvOS8yMDI2LCBDaGVhdGhhbSwgQmVuamFtaW4gd3JvdGU6DQo+IFdoeSBjYW4geW91IGRp
c2FibGUgdGhlIGRldmljZSB3aGlsZSB0aGVyZSdzIHN0aWxsIGFuIG9wZW4gZmQ/DQo+DQo+IEkg
dGhpbmsgdGhhdCdzIHByb2JhYmx5IG5vdCB0aGUgaW50ZW5kZWQgYmVoYXZpb3IsIGJ1dCBzb21l
b25lIGVsc2UNCj4gd2l0aCBtb3JlIERBWCBrbm93bGVkZ2UgY2FuIHByb2JhYmx5IHdlaWdoIGlu
IGhlcmUuIEFzc3VtaW5nIGl0IGlzbid0LA0KPiBJJ2QgbGlrZSB0byBzZWUgYSBmaXggdG8gcHJl
dmVudCBhbiBpbi11c2UgZGV2aWNlIGZyb20gYmVpbmcgZGlzYWJsZWQNCj4gaW5zdGVhZC4NCg0K
SGkgQmVuLA0KDQpUaGFua3MgZm9yIGxvb2tpbmcgYXQgdGhpcy4NCg0KSW4gbXkgdGVzdCwgImRh
eGN0bCBkaXNhYmxlLWRldmljZSBkYXgwLjAiIHVuYm91bmQgZGV2aWNlX2RheCB3aGlsZQ0KYW5v
dGhlciBwcm9jZXNzIHN0aWxsIGhhZCAvZGV2L2RheDAuMCBvcGVuLiBraWxsX2Rldl9kYXgoKSBj
YWxscw0Ka2lsbF9kYXgoKSwgd2hpY2ggY2xlYXJzIERBWERFVl9BTElWRSwgYW5kIHRoZW4gdW5t
YXBfbWFwcGluZ19yYW5nZSgpIG9uDQp0aGUgZGF4IGlub2RlJ3MgbWFwcGluZyAoYWRkZWQgaW4g
OWRjMWU0OTI3YmZhKS4gRm9yIHRoZSBleGlzdGluZyBmZCwNCl9fY2hlY2tfdm1hKCkgcmV0dXJu
cyAtRU5YSU8gd2hlbiBkYXhfYWxpdmUoKSBpcyBmYWxzZSwgc28gbW1hcCgpIGZhaWxzDQphbmQg
ZmF1bHRzIHJldHVybiBWTV9GQVVMVF9TSUdCVVMuIG5kY3RsJ3MgdGVzdC9kZXZpY2UtZGF4LmMg
YWxzbyBrZWVwcw0KYW4gZmQgYW5kIGEgbWFwcGluZyBhY3Jvc3MgYSBmb3JjZWQgbmFtZXNwYWNl
IHJlY29uZmlndXJhdGlvbiBhbmQNCmV4cGVjdHMgU0lHQlVTIG9uIHRoZSBuZXh0IGFjY2Vzcy4N
Cg0KQSBuZXcgb3BlbiBpcyBub3QgY292ZXJlZCBieSB0aGF0LiBJdCBjYW4gc3RpbGwgcmVhY2gg
ZGF4X29wZW4oKSB0aHJvdWdoDQp0aGUgY2FjaGVkIGlub2RlLT5pX2NkZXYgaW4gY2hyZGV2X29w
ZW4oKSwgYW5kIGRheF9vcGVuKCkgc3RvcmVzIHRoZQ0KTlVMTCBmcm9tIGRheF9nZXRfcHJpdmF0
ZSgpIGluIHByaXZhdGVfZGF0YS4gSW4gbXkgdW5wYXRjaGVkIHRlc3QsIHRoZQ0KbmV3IG9wZW4g
c3VjY2VlZGVkIGFuZCB0aGUgZm9sbG93aW5nIG1tYXAoKSBvb3BzZWQgaW4gX19jaGVja192bWEo
KS4NClRoaXMgcGF0Y2ggcmVqZWN0cyB0aGF0IG9wZW4gd2l0aCAtRU5YSU8uDQoNCldoZXRoZXIg
YW4gaW4tdXNlIGRldmljZSBzaG91bGQgYmUgZGlzYWJsZWQgYXQgYWxsIGlzIGEgZmFpciBxdWVz
dGlvbiwNCmJ1dCBJIHRoaW5rIGl0IGlzIHNlcGFyYXRlIGZyb20gdGhpcyBmaXguIEknZCBhcHBy
ZWNpYXRlIHRoZSBEQVgNCm1haW50YWluZXJzJyB2aWV3Lg0KDQpUaGFua3MsDQpKdW5obw0K
