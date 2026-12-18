Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797605605;
	b=QBoIQ+f1tTjDty3OQQOc1TIOWfvQMEDTs1fL3I9O+Ohl4ufZ18WXuvxAo208tSDrd4fp
	 gQ5+TvzO7TZKWxw2muQMYhMWdpODAAKEPf1qugxZycwrjVv7EtvOFut8n4ejzlnSQkgt3
	 GYW4iyGlrTMkBW7LqO5/485OIVf6pXFP4IlxKLV/NzvsoVl87VjpaJO5zAlMPqZfRkV8O
	 ddlx68of6RerBDWwRKcEkI4kVZhFmVrDSUfPEZWXVmRPOM3EWfzXAFYRqsZ3UdpNNyB22
	 C+QKBInMM/CS9uLIqQfFFPXnOjJYag79nslAVXGypLjmPmw/PXfAM+DUsgmNoBWX+Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605605;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Tk0J4RAmHuWVsYXP3Y/s3ZlwPdE6ZJ9D98p3fMwrKHw=;
	b=1SFUR/oHKra+aeC9BtvQvHrUVcH/9rqtbnwrCBRqDuMnwrlZBWwvjOlMJFzOrTyc0Zfu
	 WeSg36zpQ/ge1PSWwfjwxgTQmjuxYkmS7DQ2bv6gCggKLZdHFSZPPqyJ7CQLcP7kpPYAy
	 tKJdHO7FW3Z9LNa6qRoEbtP+QIayXBuiGLpo3H+4uINyCTORNa2+abBQtTZHgCCczhKDj
	 0RrTYeuu8OmML1YfdRDVspCMx/BDVAln9/XwWxFNHrxFZHP9FwZOhWSTA3i3Glbrf5rLE
	 BdRUtEi86MSiLfhWTxjpB79Fq7E+7DfzjgihzrOCbTalW4yVAFtOMpWLM4A8EUGxRWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=tvzjY6Yz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011030.outbound.protection.outlook.com [52.103.66.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8FB606A337;
	Fri, 18 Dec 2026 14:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8FB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=tvzjY6Yz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wG1Ww8h9fkypkZxXsBJTlc9KWEHafp5H+zlBk3eJwMiw0zmd1Fn83+E28W7fjZkG+01KGRcqrrtgjWFKwIlhBoIbUfJem2KtOtONvjagelgFLPtt25l12Q1URnBb4Zs4pLKb4HZpt+5LdFbDfp/mSEC9ra1JTaKcvEyaPy1nbhATvFH6FwwklTz9fqN9X7+nQiAGHBpvn1as1/yYDkzfGBtpK+yWhjVgNMYMcY4KQwBD7gU0v5xJtJXLt6+RP19Np78qvjbmktn2lhl8TXTQjg+1wRgUcKax1wNWmr4ADKaPJVvPSAQW7eTCtto183rBZSsgOCAWxJ/fK3W3j0h2Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tk0J4RAmHuWVsYXP3Y/s3ZlwPdE6ZJ9D98p3fMwrKHw=;
 b=evn0qwKRzrnBApxODxI49cMizaAc98o0sqfLrlOETGB8GBSnA4w2821n+FOgQEQqgDXVcWFGdFKcGJLW83drhkbL+g6S5rqVciXpaXcCtDuTslEXffpiw1x4zAPUyeNrdJKjgOCHtganp+DbuZHzTuxQlh7PSnZGHmmqw5adZoeN/T0C3KUbm3raZxxfWPP0zKPXCI+emCLmeWooLV7ZY9FuDd6v55lr9uMp5PHs1TVM/49MHPdhL/8o/Zx/nrbSkfN8fxUu4EXyBp+oPmvq/ZOsFCAVYpyn1KJxjjgtIJSVCKE3moGyjkDs+pU9u74E3MbFJj5/zCs0uPTPRoZLGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tk0J4RAmHuWVsYXP3Y/s3ZlwPdE6ZJ9D98p3fMwrKHw=;
 b=tvzjY6YzYh2kV0luZDDipJG7v41+rXpPM72G8cNF1d1nbyFNVnIophKFJJbQqxO5HeuILYVuqgo+ROb7Gzi8L7Kgr9UD2YXtOYkTbt+Cx3dnquW4T+vnAW71MvkZM8T971HLRDFumMDkAiJAcnp4pf1jauLNnUQkcyKiN1tlO2wFi90vCKepVRC1aRKboZUjF5MqEXBYacWHn5MwuogE0xc4myFXa9Tr/E1Esotr/yjfzBsWfl5iKAIht6b1CAu5qyuFqwPyHaCyE94xU6GS14mu0M/22x3fJp75MOGduHqDWcKRbL9Z0401GCBJtRucIO0DlShtAhWm1gkSeH9wzw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYWPR01MB7425.jpnprd01.prod.outlook.com (2603:1096:400:c6::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 14:53:14 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 14:53:14 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH v3 00/14] virtio: support devices that own their virtqueue
	 memory
Message-ID:
 <OS3PR01MB10251716E797CDB6D391C33DFE75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <jaspwise@amazon.co.uk>
Cc: <mst@redhat.com>, <jasowangio@gmail.com>, 
	<eperezma@redhat.com>, <xuanzhuo@linux.alibaba.com>, 
	<virtualization@lists.linux.dev>, <graf@amazon.com>, 
	<nh-open-source@amazon.com>, <stefanha@redhat.com>, 
	<pbonzini@redhat.com>, <parav@nvidia.com>, 
	<pasic@linux.ibm.com>, <linux-kernel@vger.kernel.org>, 
	<airlied@redhat.com>, <kraxel@redhat.com>, 
	<dmitry.osipenko@collabora.com>, <gurchetansingh@chromium.org>, 
	<olvaffe@gmail.com>, <maarten.lankhorst@linux.intel.com>, 
	<mripard@kernel.org>, <tzimmermann@suse.de>, 
	<simona@ffwll.ch>, <dri-devel@lists.freedesktop.org>, 
	<axboe@kernel.dk>, <linux-block@vger.kernel.org>, 
	<pankaj.gupta.linux@gmail.com>, <nvdimm@lists.linux.dev>, 
	<rusty@rustcorp.com.au>
In-Reply-To: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
Date: Fri, 18 Dec 2026 14:53:05 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0048.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::14) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <2284e4f8-8fce-4885-a793-ad3996f6f969@milk.local>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYWPR01MB7425:EE_
X-MS-Office365-Filtering-Correlation-Id: d3b1b384-96c5-4d3d-5ed3-08df5d16a476
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|6090799003|5072599009|41001999006|23021999003|24121999003|25031999004|22091999003|19110799012|8060799015|25010399006|24021099003|16041099003|15080799012|55001999006|4140399003|56899033|10035399007|440099028|4302099013|3412199025|1602099012|53005399003|41105399003|40105399003|12091999003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?RFRqSzFMWEJ1S3lJT2FKQWhHYWxXaWxxZmorTFN1cmd6a0ZBMDR3MlVJSDV1?=
 =?utf-8?B?eFUwTjd1NjVzcGZtbnM5N2FpZG5KSld3TmRYK25zVlUyRzFWaTZKUEovV3ht?=
 =?utf-8?B?VjI2cW5KMlVWSmpIRzI1bUNId3I4cWR0NnlNZUdkRVR1NExGYmRkeGpJaW1n?=
 =?utf-8?B?dnYrYXdvdFhYMWtCQkI5a08vRWhGUFViVU1veFl2Qy9xTTZwazRjclRSMVo0?=
 =?utf-8?B?VEhjV1pralBNWDZaeUNrank5NDNleE9DazBWL290a2JqVUp4SUFNT0VncFhX?=
 =?utf-8?B?blVmMVRpeXdWTEFXdGtYNjJEQjhqY3FUU0JyQ2sxNDNMaXptYnJDNFRVU29W?=
 =?utf-8?B?dXdKV096ODBIQUkxUTBhOWtyMjM2Z0l6eStHM3QrTEZZcE1lSGF2UWxZV2hR?=
 =?utf-8?B?emFMV0x3QWFjRFAxNlh2bU4xbDdydEVIM1hSZVJuUEIvdE1qVGtrY3B6YTRU?=
 =?utf-8?B?OGtDU1RyYWxsRnZ1VGUyOXhFUkdlV21LR2tGaHpZZUtqSDVxZGdrU3B2SkNq?=
 =?utf-8?B?RzhQYTExTWxQdzhvSTFsSnFhYjJTbTg0UDR4MEFGb2lCWkFILzdEbUZmeHdH?=
 =?utf-8?B?UFhsZWRnNGpwYjRKTnhOSkdsQjNSNEJWQlIrdktIVVF2cTV4bURQRVdYU3o0?=
 =?utf-8?B?dWFnRUpiU2ZuLzJ0dHFNQno0SGJQSndTaml3Uzk0VnQ3eFFKZU5kNUgyRzdk?=
 =?utf-8?B?T2lFMUJqMXlXbmpYNGdjMk16M2s1SkE0dlphR0NBK0RUNTJwcllCdFc1Y01G?=
 =?utf-8?B?c3RpRFNaVkJQQmZ1K3RPeWVyeHovYUlJMHg5MzhFeTF3ZlR3V3hFYWhmenB2?=
 =?utf-8?B?Zzl4M0lqMGIrV0cxMmpjV1pLMHBaTjJxbURlVS9BMk9KU0NCcndmblZXMGJJ?=
 =?utf-8?B?M3J0akNUWFM5Z3RLb0xVNHBRTlNuTi9DWEd1U2ZKYTBkTTNlbkJHVk96MjN6?=
 =?utf-8?B?cngwVXlwcHNuNGhJNzQyZk9xUHpDYlUxVy9LVVN5bVBuL2c4NlVsdzJaR3VK?=
 =?utf-8?B?YUdSTGZtV0dnWnpvakVMaVVyZUVxSFlPUUlYK0llNkZYdlBLRDdib0QvOU01?=
 =?utf-8?B?TEg3MTdIRDhZdTJiZmNRa2c4TmtnVEh6R2Q1V25nQWVzdVFENW5mdWRUWmRu?=
 =?utf-8?B?Ty9SMW1pVXY0Q1g2UDFyb1hWb3pUVnpLZXRURnkxQW9kOWhKL0Y2UTBmRTZU?=
 =?utf-8?B?STlWNWk1WmF4SkVPcDhmdTQwTksrakl1dHZETkg3eXhBaHN5WDExUFFBYTl5?=
 =?utf-8?B?YWtTTjlzVkR3Q09Fc2FBQjRMQjErSDFacWw5WkNTTHZYR2grc0NlSlg1WVVM?=
 =?utf-8?B?K0ZWMEtUM256SkZ5SWVxSFZDT3d2eVhHYmUxVnZQTEMwZkRpWEo0VGRvcUox?=
 =?utf-8?B?Zkg2NTgwamR0N2R6MXZ1R3VSRmxoSis3RkF1Z1hxcDBsTmtTZHVnTjVjbWNI?=
 =?utf-8?B?QU41Wmh6ODErWncrdWtmclEySS9CMFFkQmY4ay9xQ2xxQVlkc0tuODJ2T1Jq?=
 =?utf-8?B?S1dlS3M5VkpJc05VdzVYbmVudGJDT2h6c254ZmU2S0Y1Y2dkQjRRdHFqODlu?=
 =?utf-8?B?Q0l5WnF4blZEemx6U3orSmQxdVlrcC9YbVhGbGZFbWQ1cmpUY3FVdW5Mc2xT?=
 =?utf-8?B?enJ0eTVWYWw1NzJNNmxvS3NHUUxHYlVqc1huT2RZc1ZHcjlzUG11NTNkYVpi?=
 =?utf-8?Q?g9BCryoSp8yl2yHWAtKh?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QWliTC9xZnc3Q2FFWndpYzJtbDdGcHNndWp2Q2x3Y1BHQ2tNOXJmcy9iSUQw?=
 =?utf-8?B?cmhKRWs2OGgyR2ZkZnJpVTJLSmF6Z0d6ajVkTUNwM3ZZVHlaRFlvSkZvOEF5?=
 =?utf-8?B?UmlZMVlIcnV3WkRTQlEwQkZjUFpPelV6aGFmTlJNRHdqSHZtaUZlVldnU1Rt?=
 =?utf-8?B?d1V3YTRZeGc1SWxGQ3hDT2NvNFlwYmxDT2FiNUlvREpFcVZONmpYS1ViU3Rx?=
 =?utf-8?B?anBRSlp4ZldIRXhDT2xKUzJyT0J6TFFCUHRsdHZiUTBOTlRTdkgyZG02bS83?=
 =?utf-8?B?aHZJSGNPUlZqR1lBOWg4Y016Wk1nTFprbnh5cVY3eVhsLzhpR0U0VDc3S0ps?=
 =?utf-8?B?S1JHY3dFU0xoN29QcmNKNnhSV0xxUk8rcFplQ1dzdUhNZG9lMGxUckIwaGVH?=
 =?utf-8?B?c3dneC9GOExwRjh6c1EzNENYNCticllScEttVFBRWVJLdEFST1RxNVFkOEdz?=
 =?utf-8?B?cE1kMTlUMHBmMllTVXlUYXNJeWtVNEZPeGtPNllZUFh0clNOU3JpRzFDamlk?=
 =?utf-8?B?Nmh3T1FYblJNNWhPTnE2ditPbVEwSGxZc3dLY0JhbFVkN3NpWC8wNERYcUJj?=
 =?utf-8?B?WmR3REVocUVHTjNMOG1GNElUUHhKRzJ0aDRiaGNHU2MrOG93bTVjKy94RHZU?=
 =?utf-8?B?elBJWXhraUZNc1JTVGJuaTFWWHdmYmZmdVgrOHpjUnNRdVFIRkVUZm5lZElS?=
 =?utf-8?B?Wm1RYlZvTC9LRHBuOVF0VXlkd0V5bCsvSEFhWVR0Mks4YzRWMXp1amRidVg4?=
 =?utf-8?B?bUdPWDhJZ0xlVk1uN3VneWxDdzh2aXlrRGZoZkxNQW4xUWxSVXZtM3NMZ0Ir?=
 =?utf-8?B?V1pUYlRYT0Z0a3Y3dk40dy9RTTV0L1N5QzZ1dkxsNkV3MHBLODV2UllpdWd3?=
 =?utf-8?B?OXRGakd5VjUzZDB2UExvN0dxZ1hRVkpCM2ltYjBBaDJ1SURiNnpnUm91UXFS?=
 =?utf-8?B?dGtpVmwydE9LMEkwSUtSTUFaMmxmSjZ5dU5hOGQ2WmpOdE05OGdLUFZpTlp3?=
 =?utf-8?B?VnpqRGxENlBzT0RlWlU2R0FlSGRTb0d2a1NpdndlZzJ4emdSOEN0ZENqaThi?=
 =?utf-8?B?WXpwMG9hc016dHRxS01hM1JHc0ROKzk0RXU3Q2ZYL0FCNUdPWFpUdEFDVElp?=
 =?utf-8?B?L2Y2dzNaN1QzZFdEdTdJMGQzbFhobjB1a2lJWEU2OCs3cXNSQzl1L1kyR0tI?=
 =?utf-8?B?ZXpaQmdLeHJNM1B4ZHErS01JcDVNMkdQaEs5cHFaRzNuZ09QZmdBTUdNQmRR?=
 =?utf-8?B?end6d0QzNlpvQjlGRm81U1BVRnZCYzEyaEJBWGg4aFllL2JEWWhNUnZFUzdE?=
 =?utf-8?B?SGp1WGlCTTk0OGkzdWJtcmNGSGlUOUxBZzNRTkZVNTk1dHJOQWRjaW1nWGxr?=
 =?utf-8?B?cE1pd2ptVW56UXhhRDJHUXZuRTl6WlFHNVJPejJZY0E0clV1Q2JmK2RrNGxp?=
 =?utf-8?B?U1R5QVlveUhWRHBCM0JoN2h5c0I2QzI4UWZ4aGpOeFZVa3NTb2VQdXBMOTJH?=
 =?utf-8?B?OTBYajE0V1RRRVREYkRkY3JESFk5V2pNVzgzUkNYeFRNcFVLWDNITWRlS1Bv?=
 =?utf-8?B?UW1LcGlwS09pZldKQXdzWHBWOTA2RW84dmVyR0ZSS3NlekZOVUo5WXZCMHJB?=
 =?utf-8?B?RVZyQ1FsWnlBWlFCb2hMWnBlMHMvRzJieGF0U3RLWU5QZWQwWlAyQkk5Unli?=
 =?utf-8?B?ZVdtNFNhbEtDSW5KTXQ0NEt0VjA3eVVQY3FLRU9wb0pFdGZnZHVkZ0s2UFdV?=
 =?utf-8?B?eDZVdnUvKzM5Q3JrWDhNcEpLZE9UdlFSemZRRzZCWTVyYks4V0VQeEdweHBJ?=
 =?utf-8?B?dk9UaEcvOXBpV1B3TXBoRmZvQmI5YXQ3VTRHTHJiQ1phN2Z3Tk0rQndyeklv?=
 =?utf-8?B?ZGNWS3BBWEZTdmx1TWFER295OFAxK3dQcmZmZFVsTU9NSnc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: d3b1b384-96c5-4d3d-5ed3-08df5d16a476
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:53:14.4287
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB7425

> Virtio drivers use guest memory to back virtqueues and their buffers.
> That means a VMM needs to be able to map guest memory. That is ok in the
> normal virt case. It gets icky with confidential computing (where we use
> swiotlb as workaround) and it defeats the purpose of isolated vhost-user
> backing devices, because they end up with full RAM access to the guest.
>
> So instead, this series proposes an extension to virtio which allows it
> to give each virtio device its own dedicated memory region to communicate
> with the host, called DMB (Device Memory Buffer). A trusted hypervisor
> can force DMB to be present, which then enables safer, more isolated and
> resilient communication between guest and host.
>
> With DMB, the device provides a shared memory region that both parties
> agree is the full memory map both have access to. All memory offsets
> that previously would have been into guest RAM, are then offsets into
> this shared memory buffer region. One nice property of this is that it
> is a generic mechanism in the virtio transport layer, so higher level
> drivers work unmodified.
>
> The one exception is virtio-gpu, which attaches guest pages to a resource
> as its backing. v6 of the specification requires that memory to lie in
> the region, so patch 11 has the driver decline the feature.
>
> Swiotlb could be used instead to create individual pools. But that
> approach has multiple downsides:
>
> 1. Swiotlb is an OS primitive which is not available in all Operating
> Systems. DMB however lives in the virtio transport layer, which means we
> can add support for it in any OS independent of generic layers. This
> helps with Windows support.
>
> 2. We munge DMA space together. DMB provides a separate DMA space per
> virtio device. This means we can for example implement a device in
> vhost-user and give the implementing process only visibility to the DMB
> region, not all of guest memory. That reduces the exposure the
> vhost-user provider has, improving security.
>
> 3. Devices can opt-in. A hypervisor can choose to use standard virtio
> semantics for self-implemented devices (e.g. NSM), while requiring DMB
> for devices implemented by less trustworthy providers. The
> non-trustworthy devices do not get any visibility into the trustworthy
> ones, even with DMB in place for both.
>
> Another option is virtio-iommu. To restrict DMA visibility, virtio-iommu
> allows the guest to open specific windows into guest memory to the
> device, but it comes with its own bag of problems, such as dynamic
> allocations and complicated device <-> iommu connections that need to be
> represented reliably.
>
> =3D=3D Limitations =3D=3D
>
>   - Only PCI is wired up.
>   - Feature bit 44 and the two registers at offsets 0x40 and 0x42 of the
>     PCI common configuration are provisional: the OASIS technical
>     committee has the specification and has allocated none of them.
>
>   https://lore.kernel.org/virtio-comment/20261109143451.60558-1-jaspwise@=
amazon.co.uk/
>
> =3D=3D Testing =3D=3D
>
> This was run against devices that offer DMB and not
> VIRTIO_F_ACCESS_PLATFORM, with a 16 MiB region on each device. A kernel
> without patch 12 finds the region and then hangs with nothing in the log;
> with it, 1536 MiB of O_DIRECT block reads and 160 MiB of TCP traffic
> between two virtio-net devices go through the regions with no allocation
> failure.
>
> With patch 11 reverted, virtio-gpu accepts the feature on such a device
> and the device then fails every resource command; with it, the driver
> declines the feature.
>
> Patches 1 to 5 do not need the rest of the series. Patch 1 makes
> virtio-pci report the capability length it actually mapped, and patches 2
> to 5 remove an API no driver calls and a stale worked example in a vdpa
> comment. Patch 1 and patch 5 carry Fixes:; patch 5's are older than this
> series, a failed mapping arriving from a packed ring as -EIO, which fails
> an I/O that on a split ring is only back-pressure.
>
> This series was written with an AI coding assistant, which drafted the
> code, the changelogs and this cover letter. All of it was reviewed and
> reworked, and every commit carries an Assisted-by: trailer.
>
> Jasper
>
> v2: https://lore.kernel.org/all/20260818211425.91009-1-graf@amazon.com/
> v1: https://lore.kernel.org/all/20260809182010.32931-1-graf@amazon.com/
>
> v2 -> v3:
>
>   - Add Acked-by on patches 2 to 5 (Eugenio)
>   - Drop the Fixes: from the vdpa comment patch (Eugenio)
>   - Report the capability length actually mapped (Sashiko)
>   - Decline VIRTIO_F_DMB in virtio-gpu
>   - Update comments and messages to v6 of the specification
>   - Retitle the DMA quirk patch, v6 making the two features independent
>   - Reset the high-water mark to zero, as swiotlb does (Sashiko)
>   - Skip removing dmb/ once the device's debugfs directory is gone
>
> v1 -> v2:
>
>   - Remove the unused map sync API (Michael)
>   - Drop the sync operations from virtio_map_ops (Michael)
>   - Drop the stale mask expansion instead of correcting it (Michael)
>   - Treat VIRTIO_F_DMB as implying VIRTIO_F_ACCESS_PLATFORM
>   - Read the region's memory type and accept only a coherent one
>   - Rewrite the region allocator over gen_pool
>   - Return -ENOMEM instead of -EIO from a failed packed ring mapping
>   - Drop the patch validating premapped addresses through the map
>   - Drop the patch reporting a bounded pool's exhaustion as -ENOSPC
>   - Drop the range withheld for a virtqueue's first descriptor chain
>   - Drop the .rst and describe the region in the headers instead

The v1 cover letter reported a livelock and starvation without these two pa=
tches.
https://lore.kernel.org/all/20260809182010.32931-1-graf@amazon.com/

But it seems these two patches were dropped?

so, what prevents that from happening in v3?

>
> Alexander Graf (12):
>   virtio_ring: remove the unused map sync API
>   virtio: drop the sync operations from virtio_map_ops
>   vdpa: drop the VIRTIO_DEVICE_F_MASK example value
>   virtio_ring: return -ENOMEM when a packed ring mapping fails
>   virtio: add the VIRTIO_F_DMB feature bit
>   virtio_pci: read the device memory buffer registers
>   virtio_pci: create virtqueues with the device's mapping token
>   virtio: add a device memory buffer region allocator
>   virtio: locate the device memory buffer after feature negotiation
>   virtio: do not apply the DMA quirk to a VIRTIO_F_DMB device
>   virtio_pci: support VIRTIO_F_DMB
>   virtio: expose device memory buffer occupancy over debugfs
>
> Jasper Wise (2):
>   virtio_pci: report the length actually mapped for a capability
>   drm/virtio: decline VIRTIO_F_DMB
>
>  drivers/gpu/drm/virtio/virtgpu_drv.c   |  15 +
>  drivers/vdpa/vdpa.c                    |   7 +-
>  drivers/vdpa/vdpa_user/iova_domain.c   |  20 -
>  drivers/vdpa/vdpa_user/iova_domain.h   |   8 -
>  drivers/vdpa/vdpa_user/vduse_dev.c     |  40 -
>  drivers/virtio/Kconfig                 |  17 +
>  drivers/virtio/Makefile                |   3 +-
>  drivers/virtio/virtio.c                |  25 +-
>  drivers/virtio/virtio_debug.c          |   1 +
>  drivers/virtio/virtio_dmb.c            | 965 +++++++++++++++++++++++++
>  drivers/virtio/virtio_dmb.h            |  28 +
>  drivers/virtio/virtio_pci_modern.c     |  76 +-
>  drivers/virtio/virtio_pci_modern_dev.c |  59 +-
>  drivers/virtio/virtio_ring.c           |  93 +--
>  include/linux/virtio.h                 |  11 +-
>  include/linux/virtio_config.h          |  41 +-
>  include/linux/virtio_pci_modern.h      |   2 +
>  include/uapi/linux/virtio_config.h     |  27 +-
>  include/uapi/linux/virtio_pci.h        |  20 +
>  tools/virtio/linux/dma-mapping.h       |   7 -
>  20 files changed, 1253 insertions(+), 212 deletions(-)
>  create mode 100644 drivers/virtio/virtio_dmb.c
>  create mode 100644 drivers/virtio/virtio_dmb.h
>
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> --
> 2.50.1
>
>
