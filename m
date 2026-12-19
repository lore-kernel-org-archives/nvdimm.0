Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797653865;
	b=m+9KhoSbyqt1X4rUZiEMp3l3cMZz2NCevPeSExqcYmK5IJtxZkYGwtS4I9Ev9vyPR0Lc
	 2twJSF8MliwMD5iZCBZ4a2SdpayoglL7i6SLB9RxPqc0VEmHrBVlJHcyEWjn5MjYtkH4+
	 3O8Thwa2bFQpLS3/4jrmZylprtwKhGvwb0M2B1gHlA+h4B1YWqPMK0ZLS66u1SkLaKCMg
	 4cE483zZBOwNaHhu/0A+aaveRZ6uL6S6URfrtT3lsfCtJR5vszhEaAzgoW7oQCbIgqlxm
	 IO2Dztj+6pAkvyBsjjTNLpw7c69fDeD+eThFyJOi/AR8THasTfkn7irEOfEJW+7mxlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653865;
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
	bh=qL2EQBe5zfCtgCNRPOb9ruRfCcPT8eUAI8FhiYJdq10=;
	b=b/koTcXm6oMaoOB/Gtq7HP82pGqZCeCgpDpP5o08khc3mZozd1ZF+GST4vGRlOMIkJ5I
	 KmsesMYCFm9EU0HfVioe0H+WetvPKHgNmjvBmXgdXJwEdKOddx3b4Gsm6q5HayhRVlS5W
	 mk7HwdvHibmR/mnUOxcu7DWqhVUboHQFPpASiCyT1phqBGXJlFzoiNL/o4EbChSIplqTk
	 fiRGoWReI+l+/l1BxNuP6Lx9gkl3Y+7LkdYYcIf8hm9MDxT74EQ0ZMafpZu2qq6anLTMW
	 R+ItOybHRLMp0HrY5CdevW5Q0VTS13x4tmI0zhEUWIKqJ3O00gZgyNm+joVGV8VPU7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="FBS/t/pi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.10
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011010.outbound.protection.outlook.com [52.103.66.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5849606A338;
	Sat, 19 Dec 2026 04:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5849606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=FBS/t/pi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MATUqGhyBvjA+8mpeNcUQhgoe9GvgrLRFrXwPcTbVmKuIpXe2f7BEB8RiJFiECJ2cofHIn7XhJG0qVEZ3XpFwRgE6We5aav2SWJ1kTn57NqMu2prH4NviCskcZrEvPGKk8KMXgaTqr0kZnmq0bzeN+gPMA2uZQBATWWjl1z+pOFQWULOoxK2RQi9Mf7p8z6CAJ8YzfJGGkKHkNImqsF73QLA0pcgbvZcS+WOBVA2zAQfQ8acpI4Z7XsE8A4aTPPpJ4/YQtVq2x/QvsavJIWHDKlPQNy8MG876rBA9ExUdt58ok9HwtCb4EUvh9OernMbIiljhd2EDU0bcmZgst3RKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qL2EQBe5zfCtgCNRPOb9ruRfCcPT8eUAI8FhiYJdq10=;
 b=iG3LDDk99fxC6+4JPp2OXZ+w1HsdR8UN01/z5qiU09nD5LiCm9GiWQOEoRvRuImrB/5y641NABk7Y1z/SnuL0K7yMxvA23sg8DyDMZrjAtqErgZzXHOC81FqDrhQOuTDjgjbami8P4dXYJET6BmJZS4JbAb6kYs9Pv9azItGZfrJWYF4YNorikEfTAig6mgFSFgGX0Yu25suPCnkt4UsBCwZmvUOMXvKUySGQINDnOSdNXnWu8rtXzVuN2lFWfwgqOrmGnKlIryRX5+OG4bVkzCRcEqS48apTobWc3ef2uHJK8J++IXh7tcSGubdd5WXXpvj2mm4LRbCspIDu8zATw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qL2EQBe5zfCtgCNRPOb9ruRfCcPT8eUAI8FhiYJdq10=;
 b=FBS/t/piMRVCsaUq6oyQv4C35P5WBgrJiQtPL4/6p2kROhhGJQMkRaOn8kS9VNSwa0p7d6cd1ozslFxqDiz4Q21Er3qkqrShjU1tGdu32QW+0cjkBFpZe7v+fVNzRRxud5fwQEraKtzKPBPga50fKxma4nuaQkYMR4EzNCaxbcCRe17RQziTG5MPXDGZFe9ZvyKa0BnAsH5k9InlAIyum61kiKEKYpG/WF2VjQ7tR8m9JUhkPx1wm9aEUKpZ08Ai3ILj/wx3j77cs617DsCEPyBtmsYUsvECbOnatqkch3RkbJjgF/HrS67Qc9XXKD/yy2UT7NKUL9c2QhEY1xxKJA==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY5PR01MB18371.jpnprd01.prod.outlook.com (2603:1096:405:3e3::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Sat, 19 Dec
 2026 04:17:34 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0731.010; Sat, 19 Dec 2026
 04:17:34 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH v3 00/14] virtio: support devices that own their virtqueue
	 memory
Message-ID:
 <OS3PR01MB10251222A3F95BD099CA23FB6E75B2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <graf@amazon.de>
Cc: <fan.jiaming@hotmail.com>, <jaspwise@amazon.co.uk>, 
	<mst@redhat.com>, <jasowangio@gmail.com>, 
	<eperezma@redhat.com>, <xuanzhuo@linux.alibaba.com>, 
	<virtualization@lists.linux.dev>, <nh-open-source@amazon.com>, 
	<stefanha@redhat.com>, <pbonzini@redhat.com>, 
	<parav@nvidia.com>, <pasic@linux.ibm.com>, 
	<linux-kernel@vger.kernel.org>, <airlied@redhat.com>, 
	<kraxel@redhat.com>, <dmitry.osipenko@collabora.com>, 
	<gurchetansingh@chromium.org>, <olvaffe@gmail.com>, 
	<maarten.lankhorst@linux.intel.com>, <mripard@kernel.org>, 
	<tzimmermann@suse.de>, <simona@ffwll.ch>, 
	<dri-devel@lists.freedesktop.org>, <axboe@kernel.dk>, 
	<linux-block@vger.kernel.org>, <pankaj.gupta.linux@gmail.com>, 
	<nvdimm@lists.linux.dev>, <rusty@rustcorp.com.au>
In-Reply-To: <2cfc89b9-a1cb-415e-9c0a-914fa142f081@amazon.com>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
	<OS3PR01MB10251716E797CDB6D391C33DFE75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<2cfc89b9-a1cb-415e-9c0a-914fa142f081@amazon.com>
Date: Sat, 19 Dec 2026 04:17:28 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0002.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::11) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <2efe4348-9051-4341-890d-c1942daa7e35@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY5PR01MB18371:EE_
X-MS-Office365-Filtering-Correlation-Id: ebeca9de-46ec-4e03-08d3-08df5d8701dc
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|55001999006|51005399006|24021099003|25010399006|8060799015|19110799012|6090799003|15080799012|5072599009|41001999006|22091999003|25031999004|24121999003|23021999003|12091999003|40105399003|1602099012|10035399007|56899033|440099028|3412199025|4302099013|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?cTh2cFZtTjFvSjhlSndOdUtKbGQvN2x3NFJiYXJXV3pvV0MrNXAvaXRORTNk?=
 =?utf-8?B?MmNBYTlNS1V6YzQ2Wng1cVVvSU9CV25CbXlaWk5JLzljMEVmRjZQNHZKditE?=
 =?utf-8?B?WFVkNVhyVHEySDFCaVRwSms5SWdMRUNZM0ZRY0Q2ZDJrSE1XamJacS9ON0dQ?=
 =?utf-8?B?K1A4M3RyaFR3SWxQQkZ1UTFWWWNKUTgzZklFVzNQcjI2cUFuajJ2MWxVT3Mz?=
 =?utf-8?B?cWZiM3h1MmVIeTdOckxOMk1lSXhrM2s1eldreGJMOEF3WUk1TXhlRXBaMS9S?=
 =?utf-8?B?eHNpcy9COEhPb3VnRDA2V3hNL283SUFoejdoSVlHeVY0TXN2V0IyazdUa2Ro?=
 =?utf-8?B?MVpvbXhRUGZ6d3RpNTU1YXhHNVNpZFNaWkxtUEZTZDdKczMrUkR4ZmplTmE4?=
 =?utf-8?B?WFFMM2t1TXFHaWg5aEhBVEhIU3dIYzdYMVJ6cU14U1ZWMkVydUtOWTFxbWZU?=
 =?utf-8?B?aDBVUzAxRmJTaHhLcFBJdXBpakZDQSt2c2hBV3pJaXFGd2w4Qk5XVFUvdjNB?=
 =?utf-8?B?bWd0bEZRcGs4UGFyNUNiZUpMSjhuYWhnaU05Z3B5dVU4bzRHckdzNUF0dFU3?=
 =?utf-8?B?SFBqTkdkWWlFZnMzQlg1U1E4QWZ6dGRXeFZuZTM1S2FiK1NjR3hNbXA2WDJR?=
 =?utf-8?B?M1ZhMWRiVmR1Y2hUYXBkcGNkVzc2T05Qc25NcDZCaWttYmZhRGxQTVZZUEJo?=
 =?utf-8?B?UVo1RHVQUXN6Zk56bWE3VFVYMzZxMWZzN0kwMHJISlhPaFQvZXUzNlRaRHE3?=
 =?utf-8?B?cmdxUStXTEdKaXJuSERHNGFqV1FDK1kvc2dYSjM0WW52SWEva0MramhDYjlY?=
 =?utf-8?B?Q1Btb1YreEZWN3Q4dHVpZFdML083d0c4MElPTlAvSWw3UE1PaFNhdzFZd2gr?=
 =?utf-8?B?bnBCd0xra0pVT0VXSk4wVEFISzltUDJadjI1Zng3ZHpMMzByS1REYk1HTmRj?=
 =?utf-8?B?bzNtNWVVQXhhV3ZGYXZIUzdqY0lzVHVnbS8xUFJKc1B4dllrWGhyNkJvcWxQ?=
 =?utf-8?B?bzZ6eUw3Q3Z1blRIYjlZTFI0L2NoY05vSnpMVHUyR1IzODBveDN1bmVxZW9J?=
 =?utf-8?B?dDRLZE9PU2IzalZKa2N0MG9hdEpibFF6cjFPY2pWQ0tRbnU5clo4bitVTmpp?=
 =?utf-8?B?S1F1RXpzallLdFBkeWFzaHQvcTBoeXFUK1JMVEVWaWZpRW5Oa3JNZWVxczRT?=
 =?utf-8?B?Q0RabndkcnNPVzM4U3pHUndwbzZ0VFAxenloZVRha2lQR1VXQlFteUZCd2tm?=
 =?utf-8?B?STk0SkU0REY5SHVOaTB2a0tnRFAweHYvazZHVmR6OVd3OGNDbjhTczd6dUNF?=
 =?utf-8?B?Q1pTem42RzdIdDZuSUgrWFJsb1N0bFh2eVdNU3lvc3lVOXNHd0NIQVV1UmxB?=
 =?utf-8?B?NWIyTXB5SDk3MmxQOEFsZUpRSkFNcWRQMjNSb3FEaThGRTFJY2lwRG1ZQldZ?=
 =?utf-8?B?ZVJVbUwvaHFNQVh1TElmcUVXbTVrUno3VFdQTTc3UytoLzZBNU1KMmJ6QnVw?=
 =?utf-8?B?N254MW8vanVRcUZlQUR1QzZrRC9xU3Q3dEphd1BERVBzVWhkTHZJdFNMR2dQ?=
 =?utf-8?B?RlpablYrUlUrODJhdTNTdkRxRE9QUHhDQ25USXpnd3BmazVpMzFEV0dDMXF2?=
 =?utf-8?Q?dl0LcEGRXx+ICHwUr+rShc8ORlaJotJYCzFvVp37CoJI=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cnJ5RzNyWllUYTVtVklzQTl1ay9Bdlh0TlR6dVZVNTRCcFUyV3VZd21OZ25h?=
 =?utf-8?B?bDdLMytDZktFbTk1bFhPQ0djWWZLajB1WTg4dVk2Y0lVZjhUQldKTnhHWWlD?=
 =?utf-8?B?Q29GR2tvNUZtOXdiVW0ydFBVOWJXY0UzQmU4dWphM1k0WTNjSjJOWjVEN1gv?=
 =?utf-8?B?WFNudWxBNmpDb0VNekpMU3BrWVVNdlBKQUMrVHFYYTNzNEpjeWZ1ZU1IM1gz?=
 =?utf-8?B?ZEtkQjlBMmtzcG5hZEVCTmJ5SUFBeW8zL01aZHdwRFVtbUpqS1pMVHJzLzdI?=
 =?utf-8?B?ZFdFOXY5WHBWdGFGRktWMUdZMnlWNzh6WjRhdTZCbW1xT1NTNGtxR0Yyekw1?=
 =?utf-8?B?RldDclNPN0ZNd0NValZ1OXNBcjY5OXhOSHVKZ0g0c1RuK2ZZVFRWT29mOFZ6?=
 =?utf-8?B?WWNFN3BBWkMzSC9JZkpaTlYzdzVIRmtHNHlsRGp5S1hhRFhWbHkyTU96U29m?=
 =?utf-8?B?Q2pLUUlmTEdPRWdYT0dwVjM0My9Lai9EOWxJWURjai9EK1J5eXhLOURzY013?=
 =?utf-8?B?V1QwT1V0UmZHdGt0ckJpR2MvNmdFTE9FVktQNU83c2hCNUlwTTBPdW5HMDdz?=
 =?utf-8?B?MzBWMGpoVGwzUWw1d21vTERTcC9KSWxHZkdHMGJ5eXIxTENlcHVSU0M4VmxE?=
 =?utf-8?B?cnhOMkhLOEVtaWNJcU5Ocy9GeDYzOWVtdFJMaTV5NHI4Rm5hUzFENWVZY0Jj?=
 =?utf-8?B?NFR4YlRGdTdwWkJKY2xDRk5xVlRTV0FVbEptOFdPc05NYllqSHptelJYRWVy?=
 =?utf-8?B?c3duU3NoeEpIZnRaV0E1cXMwa0dYQVFIM1BZLzR2OENmNjBEWU8zQnpjTWI4?=
 =?utf-8?B?S1lhbm1VcmpibDNMVkZGT2UyRWpaMFJDbHFSYVpQNE5Xak5neXpGSVJ6c1lv?=
 =?utf-8?B?M3lYQmJOYWEyaVdGQndPY1ZtazJWYTZWVFFLT3Flc1ZzRm1BeGUxb0xXUmJr?=
 =?utf-8?B?aTB6NXNKN1Q5bFMzcDJnZEoyQ1BYcEsyeHhoYWZmRHFER2tHaVk5SXRIZmJt?=
 =?utf-8?B?Y040UnpEcHJmZ0R0eFpxSmozNWNOMkpKN3UrdWZuS0FnVGFZMVgxMS95RTUv?=
 =?utf-8?B?RTdtZE1pUW1KOTNaL3djRmUzUXd1YnhZcXlZQ0JZZU9kTkhjWURwcGJhWHM2?=
 =?utf-8?B?cGUxOUxBeXJRTldYSHhYVGdzd0xHdEZLTG40d3dHcVlsRlpTNnRPRnZGdmVy?=
 =?utf-8?B?RjdHUTYyZHcvTFZzdTZCcmVXaHl1d0xTdnhWTVRKMzUyVmFRd1lhYUxMdUxr?=
 =?utf-8?B?RWt2NWkxc2RJREdCaURPOC82UmoxRWoxWVI0S2k5NjNBbllsenR3SGRHcnYw?=
 =?utf-8?B?b21SVy9rWitiTGE5OTlGK3JTcVlmUng2ek9DS3pYdGZaalNCdGJpVmI0b3hI?=
 =?utf-8?B?aGtuWThZTXk2QkJQdUlDQTNxTTlXd21pZ2NaWDFmdno3QmVubkEyaEIvSXdT?=
 =?utf-8?B?YW9jT0NycmNCa05yd3FxcUhGbUFqY0FsQSsxaDhaUXJvemFPdkpqcitlSzFq?=
 =?utf-8?B?TVYrcVZ0ZllTWm45SHRyUFRJUjhkN1d6cGtlbVY5eWFndWJETm1FRWRqUWRU?=
 =?utf-8?B?MVR4QVh2Sk1JaDRoZHlKaWYzYnlWcUtxSmpNTWdyN0w4a3Y1dmNVS3NqaG13?=
 =?utf-8?B?QVo3c3k2ajVOcW1SZmprZjBWYTdxeHZHbkFQWHFVT1puQWtZenorL3R1c2l1?=
 =?utf-8?B?WXJGbzFKMEd3ZTUxanlnR2ZVemtXeWF1UEQzV3hteDdyRTZGM3ZoOWtXVnBY?=
 =?utf-8?B?VEptMTR0NFZHZ1F6TW83alpaLzhVdDR6bGVMRlNJSURsSFpFRVU4N25OZm83?=
 =?utf-8?B?WkdIR2hQcWs2dU1NeWd0ZWhPQTMxUTA1b3M5eEo0aGI4L2wrMVNZckdCYlBV?=
 =?utf-8?B?bTZ4aSt5QVRrNmVFbzJpZy92dW9qZnlSY29PeHIrNVNpd2c9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: ebeca9de-46ec-4e03-08d3-08df5d8701dc
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 04:17:34.4924
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB18371

> Hi Jiaming,
>
> On 18.12.26 15:53, Jiaming Fan wrote:
> >> Virtio drivers use guest memory to back virtqueues and their buffers.
> >> That means a VMM needs to be able to map guest memory. That is ok in t=
he
> >> normal virt case. It gets icky with confidential computing (where we u=
se
> >> swiotlb as workaround) and it defeats the purpose of isolated vhost-us=
er
> >> backing devices, because they end up with full RAM access to the guest=
.
> >>
> >> So instead, this series proposes an extension to virtio which allows i=
t
> >> to give each virtio device its own dedicated memory region to communic=
ate
> >> with the host, called DMB (Device Memory Buffer). A trusted hypervisor
> >> can force DMB to be present, which then enables safer, more isolated a=
nd
> >> resilient communication between guest and host.
> >>
> >> With DMB, the device provides a shared memory region that both parties
> >> agree is the full memory map both have access to. All memory offsets
> >> that previously would have been into guest RAM, are then offsets into
> >> this shared memory buffer region. One nice property of this is that it
> >> is a generic mechanism in the virtio transport layer, so higher level
> >> drivers work unmodified.
> >>
> >> The one exception is virtio-gpu, which attaches guest pages to a resou=
rce
> >> as its backing. v6 of the specification requires that memory to lie in
> >> the region, so patch 11 has the driver decline the feature.
> >>
> >> Swiotlb could be used instead to create individual pools. But that
> >> approach has multiple downsides:
> >>
> >> 1. Swiotlb is an OS primitive which is not available in all Operating
> >> Systems. DMB however lives in the virtio transport layer, which means =
we
> >> can add support for it in any OS independent of generic layers. This
> >> helps with Windows support.
> >>
> >> 2. We munge DMA space together. DMB provides a separate DMA space per
> >> virtio device. This means we can for example implement a device in
> >> vhost-user and give the implementing process only visibility to the DM=
B
> >> region, not all of guest memory. That reduces the exposure the
> >> vhost-user provider has, improving security.
> >>
> >> 3. Devices can opt-in. A hypervisor can choose to use standard virtio
> >> semantics for self-implemented devices (e.g. NSM), while requiring DMB
> >> for devices implemented by less trustworthy providers. The
> >> non-trustworthy devices do not get any visibility into the trustworthy
> >> ones, even with DMB in place for both.
> >>
> >> Another option is virtio-iommu. To restrict DMA visibility, virtio-iom=
mu
> >> allows the guest to open specific windows into guest memory to the
> >> device, but it comes with its own bag of problems, such as dynamic
> >> allocations and complicated device <-> iommu connections that need to =
be
> >> represented reliably.
> >>
> >> =3D=3D Limitations =3D=3D
> >>
> >>    - Only PCI is wired up.
> >>    - Feature bit 44 and the two registers at offsets 0x40 and 0x42 of =
the
> >>      PCI common configuration are provisional: the OASIS technical
> >>      committee has the specification and has allocated none of them.
> >>
> >>    https://lore.kernel.org/virtio-comment/20261109143451.60558-1-jaspw=
ise@amazon.co.uk/
> >>
> >> =3D=3D Testing =3D=3D
> >>
> >> This was run against devices that offer DMB and not
> >> VIRTIO_F_ACCESS_PLATFORM, with a 16 MiB region on each device. A kerne=
l
> >> without patch 12 finds the region and then hangs with nothing in the l=
og;
> >> with it, 1536 MiB of O_DIRECT block reads and 160 MiB of TCP traffic
> >> between two virtio-net devices go through the regions with no allocati=
on
> >> failure.
> >>
> >> With patch 11 reverted, virtio-gpu accepts the feature on such a devic=
e
> >> and the device then fails every resource command; with it, the driver
> >> declines the feature.
> >>
> >> Patches 1 to 5 do not need the rest of the series. Patch 1 makes
> >> virtio-pci report the capability length it actually mapped, and patche=
s 2
> >> to 5 remove an API no driver calls and a stale worked example in a vdp=
a
> >> comment. Patch 1 and patch 5 carry Fixes:; patch 5's are older than th=
is
> >> series, a failed mapping arriving from a packed ring as -EIO, which fa=
ils
> >> an I/O that on a split ring is only back-pressure.
> >>
> >> This series was written with an AI coding assistant, which drafted the
> >> code, the changelogs and this cover letter. All of it was reviewed and
> >> reworked, and every commit carries an Assisted-by: trailer.
> >>
> >> Jasper
> >>
> >> v2: https://lore.kernel.org/all/20260818211425.91009-1-graf@amazon.com=
/
> >> v1: https://lore.kernel.org/all/20260809182010.32931-1-graf@amazon.com=
/
> >>
> >> v2 -> v3:
> >>
> >>    - Add Acked-by on patches 2 to 5 (Eugenio)
> >>    - Drop the Fixes: from the vdpa comment patch (Eugenio)
> >>    - Report the capability length actually mapped (Sashiko)
> >>    - Decline VIRTIO_F_DMB in virtio-gpu
> >>    - Update comments and messages to v6 of the specification
> >>    - Retitle the DMA quirk patch, v6 making the two features independe=
nt
> >>    - Reset the high-water mark to zero, as swiotlb does (Sashiko)
> >>    - Skip removing dmb/ once the device's debugfs directory is gone
> >>
> >> v1 -> v2:
> >>
> >>    - Remove the unused map sync API (Michael)
> >>    - Drop the sync operations from virtio_map_ops (Michael)
> >>    - Drop the stale mask expansion instead of correcting it (Michael)
> >>    - Treat VIRTIO_F_DMB as implying VIRTIO_F_ACCESS_PLATFORM
> >>    - Read the region's memory type and accept only a coherent one
> >>    - Rewrite the region allocator over gen_pool
> >>    - Return -ENOMEM instead of -EIO from a failed packed ring mapping
> >>    - Drop the patch validating premapped addresses through the map
> >>    - Drop the patch reporting a bounded pool's exhaustion as -ENOSPC
> >>    - Drop the range withheld for a virtqueue's first descriptor chain
> >>    - Drop the .rst and describe the region in the headers instead
> > The v1 cover letter reported a livelock and starvation without these tw=
o patches.
> > https://lore.kernel.org/all/20260809182010.32931-1-graf@amazon.com/
> >
> > But it seems these two patches were dropped?
> >
> > so, what prevents that from happening in v3?
>
>
> These fixes were only necessary when the DMB region was sized too small,
> but we then try to prefill more target buffers inside that region than
> it can hold. The net effect is "device is not functional", with or
> without the patches. Since they only changed the failure mode, we
> dropped the patches. (see the "Drop the ..." lines above on v1 -> v2). I
> expect you should see the same type of behavior with a too small sized
> SWIOTLB without DMB.

Ah, I see. I agree that the patches don't solve the underlying problem.

DMB adds another reason for allocation failures, but virtio-net still retri=
es as before.

> There are probably ways to handle this case more gracefully. But I also
> don't know if this is a real world problem?

Maybe whether this is a real problem depends on the capacity of the DMB?

So, how is the device supposed to know how much memory the driver needs?

It seems this was discussed in V1, but it looks like it=E2=80=99s been remo=
ved in V2

The device determines the DMB capacity, but memory requirements depend on t=
he guest driver=EF=BC=8Cnot device

> Alex
