Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797655655;
	b=AJfKOirxc0TPc76xrEgwkN3flrqWoKeAceJ3gAbhN2FZ/ZtF2ZCdYNe4MxCxL4RwAO13
	 MKsfu+1hE2Fmy/fd2mnuQczF0S3uH9CwBzwwF+4oUZECIsEJDsY/h6mSBbXo5YgySJc5d
	 GVg7t+JQiqC6FEvjg2dlWwSOKeHhMPq1CBfj0Pzy6kjIJBI1+yGF1wbdBYi0O8eEcOsNS
	 ortL2WcDZPNm19Fd3q9EABhhmrEOCL/HKMQLVKBigbL2vkWkTd1lw4sbooi8ybtC9w+/s
	 R9lRsU9+d5CNYfawXanoe48VYRlSN0bwPXkde3AoK26GOy+hGVgUHqf6xsKrf0vZEXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655655;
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
	bh=L1Skn+nhNSDHxAMSMp+9ylwOEMutaiG96ZfsfTdrTdQ=;
	b=r6PYs6Q1ikPmpyzSDzfeScKwIWhdRW3IuUZruXONCAISd4PW+P8Z077XmoUfPEvcsQV1
	 svHuReA+ZuysPkxAvHh3SdDBjmeijYcN2CWtsL+6fn1mQ6TRAZAcWD/1NimqnluR9Udfd
	 1O/O8wvcEiFleOpVhn40J4QK3m+W4Mvl6kpN2QhxHMIe/ov8cZu3qmGslIaC/k4uxBffV
	 OBnJzC48k79Uvc8xC5a5Db04yC/D+uKqe7yn7J0zBRzcx3wgLH8N9jdbiaqW0hdEtVd1p
	 I5y98cRyUmS3+f7+X/KfV3eYMkvN+UazlDlsrclALM410Q4vBiwPJhgu9F4fvVwwv0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=u2YTWKpo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.18
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010018.outbound.protection.outlook.com [52.103.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B17606A332;
	Sat, 19 Dec 2026 04:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B17606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=u2YTWKpo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rt3NDLRnPFROt+UfAwia1D+m3rKdgdOtC6WtFeAg8R7X/fzaOCI17tgz0hcJtK4YUZqj49N1hQR9GJ6v6gcuFLto0SHzZmuxP4z4+fhVxYMW/OiYc/QKQ+T7PAqSBPKtNEKuRqBCrYC89/XwOhgXXzQf2arngDwhwuwrhnoGTGI2vujjP2oTnxw8vg+HuEsy9VHk2lYcu48ywFErH8NZq+X/JNaThFE6y0aGAWSr6pUYjfCzw9PSnqOisoroU8me8pEopISpjfWfiz9BJurXCYXoR8yS/nzNYNRdrjR1Uaq6Mpi1kpOwaePVZOwS++E1FL8wsH1qimPv0Vq3LGIAhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L1Skn+nhNSDHxAMSMp+9ylwOEMutaiG96ZfsfTdrTdQ=;
 b=sIRqLkgtwmvWrCCmJ92NFDdeuELIwyoioNyZBX7JhEjlUOHeMw607AyL1B2LGnYH7RVFxs1lrk36seRqoGolnmoZDcbJfmJ21xVxZJAOtaYr5DMR0SAMv/WpxaX+dhUqkO/Mq8CoNYjN5tivPCS57gXd9wuxYX64XOCt7jUPCrge5nnJPT06zdTDjoiMCEngEeLcETedfrR4tea+sj/an4Ijsv0hpuMnKkD+HHsG/1ej05ckjiheNcH8Z2rym9dUZJODXSF3qGZp2arAJ/Xnktfvlcqx6CwXHYvA1raBcIo/cyRat3Patn1n87wm1eNO9atWFr0Fux4LUJfto41oAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L1Skn+nhNSDHxAMSMp+9ylwOEMutaiG96ZfsfTdrTdQ=;
 b=u2YTWKpowQGj0eJBkC1PFIE3HMpwKrOs75XMqeIGcphVN7u4euxHgHoaIXnoPg0u+cecl3w8RIyTY1VAqneQFrFFHV4zwkgfM8Nw6Wts6wU1idihlzxSNUpfJK6DT3/yxuR7vWNlM8lU+U03NdM6Z0tCpM1IXZKK28sGjomQ2gFj87laSdi+VHPeJzIqiAEaU0PpVqWz+dvQjshDqKiibaCCgDtxIDhR3Y4SA37pm+pN+zbbcnkAKc426SCnAYzYBe8MZ1GstaBfs549nrJggBxLSwaFtR1KzzM9ppipjllIWtjuThGmtCKpCwkQqjlGfFQbxzpzmyNojm7M42Bl5Q==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYRPR01MB16230.jpnprd01.prod.outlook.com (2603:1096:405:2e7::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sat, 19 Dec
 2026 04:47:24 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0731.010; Sat, 19 Dec 2026
 04:47:24 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH v3 00/14] virtio: support devices that own their virtqueue
	 memory
Message-ID:
 <OS3PR01MB102519DDDA4F1757086445F91E75B2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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
Date: Sat, 19 Dec 2026 04:47:18 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SE2P216CA0060.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:115::11) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <43a45dbc-d93c-4cec-93d6-c23af90046a3@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYRPR01MB16230:EE_
X-MS-Office365-Filtering-Correlation-Id: 2230279b-08df-4307-730a-08df5d8b2cf7
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|6090799003|41001999006|19110799012|5072599009|51005399006|15080799012|23021999003|22091999003|25031999004|24021099003|55001999006|24121999003|8060799015|25010399006|56899033|3412199025|4302099013|440099028|12091999003|10035399007|40105399003|1602099012|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?ZXNBUllqdGNlK3owdkVSVjJwYWRvc3A5MXNUVWFiUnl4Y2F5eWpQL0hKWUpy?=
 =?utf-8?B?MVVsL1pkZFRFbFN0T3JpVzB1SWNzbXZITG5qOGNXSlYzZ0NpMklkYy9yVlQw?=
 =?utf-8?B?NEY3MjZXWWkvREtTbml1aGd3dG5lZXB2cEJ0d05RajBDVjhKNENsQ2MrVm5H?=
 =?utf-8?B?UCs3U09CZUJERWR3cXFnM2xjalU4dzJtclBtcG9WNk1laktUMVJUQVBIL3Z1?=
 =?utf-8?B?cmhZbzRsZy8zZGRXaVJseTA1enBoZGNQVUwzZjlBUzQ0LzFWT045QStJRnFH?=
 =?utf-8?B?M3o5VmFYMFNSRjJRZ0FWN1hYbHQvakp4dTBMS1hvNEpac3ZQa3IvdFI3aWto?=
 =?utf-8?B?ZG9BWmw5aHVhUUp4SjVFWDNDRFBNdFZZSkVRa0RqOHB6REZ3Y1pSeUhEZ016?=
 =?utf-8?B?NWp4OFFuWWQxSmVLS0Y3NFZtNzBQV2ZNRVFlRk5vV1l4dEQ3S2R4dzNJQUJP?=
 =?utf-8?B?dDBSZTNxM0FGUjNhSmJBbGxyUUVTVVZldk9OUGVsTFBpdmdZNFZZbm5nR1N6?=
 =?utf-8?B?UmdQTlhPemh6Y1Nscm9nWUx0V0dLZUllaEJ0cnR3UXFCcE9UeUF3NkR4bVBY?=
 =?utf-8?B?a3ZyY3I0MDdGbHg4TDJ0OURhTzA4RVVuTWtmUzQzcnZ6N0xsWHVjbk0yc2x5?=
 =?utf-8?B?dTE5TlJ1MUMvQkVKTkpBUUhCeDVJdjU2MjZEamRvZjdsMi9DN2h3WVZzQWtH?=
 =?utf-8?B?YnFsaDFlc3J5V2RMeCtqT1V5dzhVa29DeStaSWNWUllNblRpMDJoRHRnTnpT?=
 =?utf-8?B?QlBZdWFTKzdnUTg5SllRcW1RRi8zQmdWSmNJWlBhTzdzbjBPVGx5MWNBUzZL?=
 =?utf-8?B?TGFhbkNyRzhscmRRZ3FJV2pzdmlBSGtzQjdoQUxzTDVid1h0aEk5eGdncGhi?=
 =?utf-8?B?YWVadm85bzFJbkpUTHJnd05WcnlGWmcwbjlRTTVJa0R0a0k0NXhRRkVZSm8w?=
 =?utf-8?B?a0Z4MTE5UDN6YnRWVkhKZGM4WjJrTDdqWTZuNTlSeTdEOUNkTUd0TnZyU1ZP?=
 =?utf-8?B?UHVpYXJMNUxUYU84L3lETmpkVms0WWVJTTI2dVZXekJFNDJmNk53Q0ZaOUJB?=
 =?utf-8?B?NVBUNEJkazRTQ1ZtUEFrVEo2TllPaStrckRQR29vYzU3YWVVa2Z5YkJ1aVhv?=
 =?utf-8?B?WWZKb2ZUOVlWNmNrdTh2aVZKelJMc3M1Wk12UFpGNE9QdExmTTFocjBYbEtS?=
 =?utf-8?B?RFBOLzRVSC94dnB0SCtPM0dRUlViY0IxNytoOUhqNUpzeTFsMFpSbCtMYUJ0?=
 =?utf-8?B?dVpkTjFtcTE1ODVOcnY3TTZ4cE05T0RyWTdoV3NnUVYvb3J6TCsybnN5QWVx?=
 =?utf-8?B?N2w2b0o4RHRtd0Y5dTZDUkNMS3dCblp4RkF0YVB0MDNtdTJDUGhReE1TbzdD?=
 =?utf-8?B?WnQxRnZNWnYvNi9IejRaNTIrMm9aM2UvVEdzU0JqVVJ2WW5oazJnV0NISnRw?=
 =?utf-8?B?dEFwRHpmQ3YvT1dDUjc2UDhTQ3FUK1VYSGZydHBaWnFTVmtyZW1sL2N4NEY3?=
 =?utf-8?B?UDQydnBRZzRMdFFNa0txSU1QdTA2bjVtUnErakpIdFplTHkwQitqcHllK3oy?=
 =?utf-8?B?NW1CZWVSbUwvVlVBR0ErQWJQS2lXa3RuRnM0UmpjZk1sTWpKVlBsQ05HL0dk?=
 =?utf-8?Q?C36sXY2EOKJSYjlsF8AQe3kz8ZDQVzSJaO3F0nrFHCp0=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K1MwQ1dGVm5LSHdGMlB4eWl1djMxK3hBTWE2TldFMnoxZGRhTldEREZiVVl5?=
 =?utf-8?B?c1dIaDRtdDZEOHJnYS94ZXFNa25YQ2RFSGJFb1ZsR0toTnNsUjFreGhZd0gr?=
 =?utf-8?B?aUE3QXZzRnYyMWdyV1dlNlJEcTllVG5HM1J1WG9iQzUyU3hpbEd3NGx6UUVT?=
 =?utf-8?B?dEVUR3RoQVowQUVmclBMYXV5ckdxUlhveUtrbndLS1A4ZU5DSy8xSDZnMkhu?=
 =?utf-8?B?U0ZyQjUwZzV6T3hLTlBmenAvYjdKTVlwOG42bitjVG81LzdkWTNyV295dlpy?=
 =?utf-8?B?WEd4VXpiZW9hQVMrRXc2WXBsNVBhZmFaS0RlV2pLZTMwRmkrdTMrV00xTW5p?=
 =?utf-8?B?UG5KMTNSQTJmODAzVENMejlXdHREQS8yaEJwbzZsRFIvZGk2ak1GM0h2N2c3?=
 =?utf-8?B?NmlvRUhZMS9LMkRacmx6UFFNamdtZWFnOFlvUWtRcjJSS1RQRVBCR2hUTmFK?=
 =?utf-8?B?SXUxRzBOZFpFMkczNzJzTTdxMG9zY0FTMzZrM1A3SnFxdUtkZ2VyeEg0L1Jy?=
 =?utf-8?B?a21DR3A2dUtwcDZoWVk2TFVjbkhqaUNTNHhEY3h6d2t1b28raHNWRjdhdFJj?=
 =?utf-8?B?YS9tVjhwVHo0c1Zmb09KSUk5Sk5XSmEvNmxuRS9aWGpwMHM0NytYa2JBdFVw?=
 =?utf-8?B?dy9DcDNxZFBHYWU1UkU1WnNlOVhCajlpV3RZSFlzNVlMS3dKM0xnbHdtdU5U?=
 =?utf-8?B?WFlzTENlZThrY1Rab1ZjKzJnUDExaWYyOUx3S3ByQ09ISUt1VHIvalNyRlVT?=
 =?utf-8?B?eDlIUlJqZk90dDFQcVRmUWV0anplU2tlZ2dUV1IrdVphc21XL1NzaGFocFhP?=
 =?utf-8?B?VENkSFRQdjc5UVp2d0swR0RPSEtsUkgwNThOUnZTMWJ3TEkwZkt3amVtRitT?=
 =?utf-8?B?MlkyQmE1Q3VSOUZsSFNXUVpVdGdFUGhKY2wyTHBDc2l6bHdEQjBjQXBzTWVn?=
 =?utf-8?B?dzR3ZmM2MXk0VmtpN2ptWFg2ZE5xYzlhMUdRVGV0dUk5QTZxN3RsYjJpbGRl?=
 =?utf-8?B?ZDhDTkh0ZVJhc2UxS3B2bUNnenl4Qmp4Vk80b0M4YnltZTdXTVRuQkg1a0R2?=
 =?utf-8?B?ekxZUWFiRjFVZWFqcHlOdmVWWlo1cDh5TlBIVTBveGVubFJpZFdxV1lPQ1Ew?=
 =?utf-8?B?MzlQODJsck15cGlDNzMyZXJVYUptQUdUa095LzdTR25JaWtid21NQ1NZbGpD?=
 =?utf-8?B?K2NRNFRvbWpCdmM5dEdUMHpuNGJ1aVFoT1dpSFZDaEpBSkluaENVV0p2N1pP?=
 =?utf-8?B?S245ZFlHTmxzL1hpUy95a1BFRm42SnJjVC9uZm9xUHVZb1ZhR3BLRTErWVo3?=
 =?utf-8?B?S3JQb1RoREZubnMzUWFhYXFrUlNZNHp3akRoUHdaR0ZvM090R3kzaVc5Wkh3?=
 =?utf-8?B?YWl5ZkwvQnJkRjBtS2tKd3h5YktyMC9NMUJhdFZHVzh5eXFTV25GWTQ5cGg4?=
 =?utf-8?B?ZmdrVlk4aFIveWFyL0ZQN29aZVRQdXpIYXA3aU9neWJOcE05Q1ZsRXI1Tlph?=
 =?utf-8?B?Q3pnUXY5UGYwbGhwQXpFbmVuakZWQVhJOXpBUVFZYm5ZUTVST1NYZ3FJdGNK?=
 =?utf-8?B?S1JqRXpEdXpYd1dEdWZ3cm5Rbm1STjBQNnBiNytEblVXWkY3S3huK2dtM0tS?=
 =?utf-8?B?c0pXb3NtVDRQL21obEkzOG1NeFNHODRQRDVHM2Z6WVU5aTNNc2xHV1FrZFZu?=
 =?utf-8?B?bFJFYU9LdDF5UnRKbk1BWVMxMi9PRk9ydjVoUDhOTG9CVGNSV0xLRmNlaENM?=
 =?utf-8?B?Z3lGUTdMc3FvY0lOUmFOdUFnd01IVGIzT2d3RFZyRnFuMmVRejNqWHhuYWpN?=
 =?utf-8?B?LysyM0daTEF5aUg3NGxpRjFsb0gvUm52Wk0xWkVUNTBvNHBWa0YyNFFGR3M4?=
 =?utf-8?B?VmFnOExsMWtvQkUrNGtSVVZUOUxRU0ZObGM0T21jVTZFNFE9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 2230279b-08df-4307-730a-08df5d8b2cf7
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 04:47:24.7853
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16230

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
>
> There are probably ways to handle this case more gracefully. But I also
> don't know if this is a real world problem?
Maybe we should do this the other way around.

Shouldn't the driver adjust the number of RX buffers to fit the DMB, rather=
 than expect the device to guess?

And, I wonder if DMB can really make this completely transparent to the dri=
vers.
> Alex
