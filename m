Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796275821;
	b=gxja0DIMaM+tR44nu6w3xSuQxmwe+QOzalxe0R1gMu1sc3PMQAvJvT26mVsJBKfteFQd
	 LtzqYYd6JPE/zkrplZXfg3nJhJIc7PTihKGgFRIxjUMi2e1KzxgWzWa2E12rwwhegMbOM
	 9ZJvFz5L4yseh4uwHEVsrjUfAeOF4Kb8RNNN55Q868dsQ6/3KD9gabDoqrHNSkllSoKdr
	 PtMLR9CjDhL5Otynwp6a3Drt729Oe3dsT9yIhGei6xi4hWE+Xme0lUbQ7ejHfKPB7wZ/H
	 mClv2gOrfQSLWtPbns2I3lVLWIw5x0k+ADAMLF1ZEhYFLjtXCie6OftnkEcfkwa2wBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275821;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2AXVdM9qdHxQFvmMgOzL9Q4n7QLQ+ljx6KEHL6b3QOs=;
	b=DXTL/R4s1oEuBT1Kmght8D+b1wUDUryzflGFzcW+2/zhILJ/2w42ZwhgVb3BJEDN024t
	 iqPg339LUbmEq460ZxaBlBUbdx9bqdiR5IT3Fsbc2oxOlEmPhRU5djXFIuHPZ1f+UjRkO
	 LlwBluPNkKBxFJ67AKbSKynK+qj4pUbtxvuy8T/UZ4OpBtmj3g+bQFjOYgaY8oMBFtyqZ
	 DAWwdGwvlyqFSsV2cIl0sl5aIrjQqljBLyGoL0oT8M+9lomSmB9oiP0tfIi25Z/MfH9di
	 7Gt79kE83MpT8h54NtlbOV/7/0FqN1MYpmTWo3rsx23zf4PFcvz462MnIHQMc0DxDbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dKAmLLyQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.1
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010001.outbound.protection.outlook.com [52.101.201.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4860D606A32D
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 05:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4860D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dKAmLLyQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JHWySJ0O/yx81B3DMCjnqaInvj3l3NfLH7ZfBpwqQO8BB+Kt949UTyriJGB+FxMyMZJAzu/z++81gwG1inhfuSfNDOuD+UN5Hltc9C1n179ZwlK41BVum341DpYDP+CI9ZqmB2huKfD11R2mej6G/gQYXF5Jr5Zdq4Il7uZLJV4BF5uP2wAyHueiyKuPLv1nVoHLzySstIzs+pRqntF8QqWi+qwPMCs7KFdK+m/vfCSnfeA1cJF39KNKAdTQ/LnPp2TXfn8JqVElueyngnCZj0GnBTT0vuuTsM5dZ/QmPtO5mr5izfHB6gxgqzt33z83yhyQqmF4l6qm6B7PWyw/RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2AXVdM9qdHxQFvmMgOzL9Q4n7QLQ+ljx6KEHL6b3QOs=;
 b=a7qm+rtJIUlC+xX43MHE+4Yc1nU+seGS0ITwxn6NFsGEqXRl4cz8Jjrj513O7JLIFgJ7JwECQu8zjBfMIX/T9QtEV8aRV1iWTGEqL9nZf8I15BPyVkkSVExFexBfhKczK9d/9uz+MFFxvroJLLVkmhRMrNIapUKQHa7eiyNHMr/Clzy5xiOsx5AFZrbxuhoHLoe2Fo0ytQbn5ZeUjBvs9xhiycMXhkVNHzCQPsK2J5ZsOcWqny5OsGRN8E1iO6nURmTvp+dtrp0uSjx6HISyk7wDpJshVsCTXCd7qEaBiEBdqEujS6aP/lKIRkTru8acTZWToRLF97IR6ndHNXO2Tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2AXVdM9qdHxQFvmMgOzL9Q4n7QLQ+ljx6KEHL6b3QOs=;
 b=dKAmLLyQ4CMiElXmtJFQ4T0oY/ZQkOn5NWoHdxcM1yolRv5l9Ed3/Ga67qck3ANI1472XLlAH08TIPLLk9yon/m9y2gVv6oXnBDReO17PW3cHYsAcKYHuf5J4ltcxtm65HvEzpJ3wsUOHrDaqR/YPGNdGt59YyG/7+1re74r9pbmpC5DjbOJloy/+UgpZRN1PSo9hVqafhCKKzoAyzvKJk9jwoLnc+dpmb/w2nyOXNbL9AYuUKLLKDkoYKZDG6LCgNra9gK8TF71s/mLrf7MaUHSDe/3FAG5Cpz1r1ps680AtjPk9pIUPAYTdfNX3usO3W8KLWJ2tYkix7D/oVE0bQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by LV3PR12MB9214.namprd12.prod.outlook.com
 (2603:10b6:408:1a4::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 05:30:17 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 05:30:17 +0000
Date: Thu, 3 Dec 2026 16:30:13 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Amit Prasad <amit@modal.com>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, 
	willy@infradead.org, djwong@kernel.org, alison.schofield@intel.com, 
	nvdimm@lists.linux.dev, linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] fsdax: check the mapped length for all
 dax_iomap_direct_access() callers
Message-ID: <axD8D6x5X4D9ErU7@nvdebian.thelocal>
References: <20261201174324.5991-1-amit@modal.com>
 <20261201174324.5991-2-amit@modal.com>
 <axC4nR6158JWFbQ6@nvdebian.thelocal>
 <CAOZ=hg7G4367_TH8anNZfWOV2=xdNQpEh4FnEN1OacsxZx52Ww@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOZ=hg7G4367_TH8anNZfWOV2=xdNQpEh4FnEN1OacsxZx52Ww@mail.gmail.com>
X-ClientProxiedBy: SY6PR01CA0005.ausprd01.prod.outlook.com
 (2603:10c6:10:e8::10) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|LV3PR12MB9214:EE_
X-MS-Office365-Filtering-Correlation-Id: fe262738-ae95-42e4-c3a7-08df50fe841a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|10067099003|56012099006|261022105027099003|11063799006|261009223027099003|261021121427099003|261102123227099003|261028144727099003|261022113327099003|261026121527099003|261026140227099003|10063799003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	0o8ybG4frEcFV4XWs0Cjp1WIM8gQdzRNzrK7NHyI3FjdItEl93MSjw3mSdhYcuGl9FBv0e2/DNhPe7luKlPH/D5dPbzws12prPczV7U3ajUpDw/5Kjyf5huPrWAikvTDta5OafblPMqW/ypkfCbL1YOMi0jvb5BjNi8kMWkO/0lBBMVPd6YMN3biN1ZP2CFVsgpIhIifKHexnP4tStJvK10X76X876PWxO3y8BwCVolNkmjvBPyvom5s2Slz1bwq7e4I1+GeyfAWe7zlWCnn4WZdFFlEdXG1uBCnqZDLoH40/48rKH0jhClqpgGqx1XIiLCUUQ6csm9gbKZVGXjtJzVLVFzBkFvEjlHsFVHdn0hcCLsImARjRmUfQOQ7Net2/k1W8YmKSA3N86lYXjJK2FLNQ/kIzIp4PT/4wsiNzW3eFfs9djfO5abGkYIWhTTDSB3d2keXRbO7QkQGRUGjRyu5LNaJg/0oc/1it36vGrbBEN/nkGMHfQEVNmhQR+qsN9Q4lLGX3HBcr/kdkyVgkOSyMl714waFbHj28aWDr0oL+at4Hp1qFfRyJsRt3XOEikuT4LqQiTEyfU4TwTx+g+2rFzAM9UqDWFykcEra967uZ0U9ocXSQneBbmM7IdwEL47FjyEcyGD3eYNu5fik44n6Trsvg63YU2+jRxpA+bE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(261022105027099003)(11063799006)(261009223027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022113327099003)(261026121527099003)(261026140227099003)(10063799003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LbK/4JibGdiDHuKySKoglChkSopFgb2mkjDM6gcmI37GVQFxFhAbE/4COQFT?=
 =?us-ascii?Q?Wj0GV8yKdfoxgPIGQ13Kf0qMcyJU1fgH7ggFZQH6FA2y+cVR4YoDP8fOx3ue?=
 =?us-ascii?Q?W8odR82ACBTF0ScamBYpMcFBSWovarucAMqRG5YC1bm7JnpA6oK19HkATSWp?=
 =?us-ascii?Q?E87Elk5sACzck+0hrQwpDnMlBpXUd7sLBKxNbBz7iWHP5fw6C80vRN786rjh?=
 =?us-ascii?Q?fWYGEmQUai/DY6T5ZNbnjCATE2YMj4iZ4gAK1yzjERmsFibbATmDoLdq8IEE?=
 =?us-ascii?Q?pMgRCWkBw8nzouXvhfLtu8kccdCcEP0eUUCZ4cocXnEuP7Pw6uL/X7WJW0Zw?=
 =?us-ascii?Q?+IwdWEtL9LMh2myp3rezT9Jx1DV1ZZpai2kybiatWCS5KHcbz2LEQ1AVOV5k?=
 =?us-ascii?Q?IkAtIOrlYmMkSRlHhZM0veJz0+3UzxJG7Sl29sLtjAAM8i7nvSoPQnP/tDJe?=
 =?us-ascii?Q?wBSs34Z7elG02DunoWV+V+OiI9uG8Q62+lgejvMqc1YtcQ+1fJBo6fPlCVRY?=
 =?us-ascii?Q?sgItCuueIUv17Ad5rcizfQZIBDS5nA6R7N4OwTIbd9RToDxKwuTpA91rz3Et?=
 =?us-ascii?Q?B7rZejUPEJclsMO0cWUhsKilzOAnfJKrVvHnCvc62O50Ubvl3yy0YXjZoDld?=
 =?us-ascii?Q?2uEzrDGqweTPdNiTxK9/Z6E6N0RVSzSY3SBkHxkmuedmMPMSupT08p7Xkimm?=
 =?us-ascii?Q?HYvmiMXRpLny8eoUJU4qV6zXoForI3NBghcqev3wZ/OaAoo4KVA1fpuNjhnr?=
 =?us-ascii?Q?+KdMiO6Yo5hv68HS1cpSo4PRH0lxLJ8HfMwlvZiCSVFkH0ejV7uVunikux8a?=
 =?us-ascii?Q?N3U3qn5KZwZN2hxgeoWFM3tJPE4aASSvVjemq/8VJ9YqteqFH3J9qf3nB2zY?=
 =?us-ascii?Q?b7ynhCatHoXVgVTGxaqNbuSyqd43HJfvTfQKoeZV34Z6b5utNTKlaGQFOc3u?=
 =?us-ascii?Q?xRCNMzNVp7356sqERNY0be+4+Iqh9e2zA+eZtQX3n0ODb14ZvX0tb/pzi0Qo?=
 =?us-ascii?Q?bbuMB0JLlON+mbCe73g/F0DaaBEenomeSJMCN7wWo4pbnoZamKHXRwmO3sMW?=
 =?us-ascii?Q?7/4ynSxNL2wZsyZSCeVhVJEx4maRch3IrZuxXV69MRGHRsnLRayijgcpaYzY?=
 =?us-ascii?Q?HEyAVXL2qSZNCY7yuQI+6UVzdS/VS1s7uWTUjoeS6LZY2ptcOqvYLpDTFhi7?=
 =?us-ascii?Q?cCxRyP5mKzhB2N1KyQuDK4jbRnnEr42WrO6pnCtUwZFCE1k7RmOvEYdIb07J?=
 =?us-ascii?Q?90vBDzyMEBZvosFwR3vdgmus+9m/yOklvqV59tdhLLsersTkpbP5IWvf0zvV?=
 =?us-ascii?Q?ndyfTqBlEII9jT6qPJl+928VbMqD55fCuciyoB4pjKX0PLwpYh3ySXC6Pd3u?=
 =?us-ascii?Q?pfGXCbl58VfIfXl74olBNJk8NYdZSP/rWED5exh00kr/5XGaCR15kyuotNpW?=
 =?us-ascii?Q?ko4mIqlPcA71T0AlmQp1n+NBc+RpmPzmUyTAhheyVm22JVTIrs5yvGbAVR0e?=
 =?us-ascii?Q?42JudwKpHfR2FTOHlfuPUWBI6oWdqOygH9Ypp3w5m8kf359V/IWesNOFYnAd?=
 =?us-ascii?Q?as9S7UakL6nnMcV88a4JQvfaTD1Nrj7VKJ/YBg4337qNgXi5vsG2o7TAsBHE?=
 =?us-ascii?Q?UpbN9jeJb7pSww2O9Kle5s/BGgIlSAcUIj7aeOy1AQB3ZOkRyEsaCjL9BNCc?=
 =?us-ascii?Q?4OzQT3+aF4xKQJJ2ee+Vf7timySNjBnnwBknHfLHylZ6eNZTIZz2BYPaiaHj?=
 =?us-ascii?Q?LjGOC5YRMg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe262738-ae95-42e4-c3a7-08df50fe841a
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:30:17.8920
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kShNuU3Ytj9/k/6dhbWuLtFN4N+BdWMMHnJfbEZs6E5TKmI6XYyqDWTlHDr7keR/JPN9A84LMgoKTC1khGF9TQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9214

On 2026-12-03 at 13:33 +1100, Amit Prasad <amit@modal.com> wrote...
> > This does have a user visible side-effect - specifically a PMD sized
> > copy-on-write fault could now cause an application to crash with SIGBUS rather
> > than silently corrupting data.
> 
> Thanks for the prompt review! I've updated the message and submitted a v2:
> 
> https://lore.kernel.org/nvdimm/20261203022139.1022927-1-amit@modal.com/
> 
> > Just a nit for future - I don't think this is required as responsibility for the
> > patch lies with the author regardless of the tools used to generate it.
> 
> Makes sense; I wasn't sure what the disclosure policies/standards are (this is
> the first patch I've submitted upstream). Updated!

Welcome! The policies are here:

https://docs.kernel.org/process/generated-content.html

And actually I should have re-read them before making that comment (it's been a
while) as it turns out my opinion doesn't match the recommendations there :)

 - Alistair

> Amit
