Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797231170;
	b=MOK4Rw7pUjh2QQWV6LLEuoqtXImXXHI3Mb/poojwi3udMncNjZtXsZiEIDCUK89kAZbM
	 T+6bSqu9gbLJJv9C6H2otgJ/Bj1EdqfeJ7sq9qGcwbPXT9HsF2M8IwLd6SIwDfSRgIVs6
	 yaAPfDZw0WcRgBANj6j8JUds92qPZQ7AFTv1+LhOPQv6OCu7v8AoyQ249CfDVIDyd4Bow
	 zNB54vNgVbS+RDCAos++HaPUa7huJPa56+miRvqGJb7ttt64zmoruFu9vqt+OkiBe8z9c
	 IolUPtLGcv8pvlFPiDjCTGHIndQPF81baBt28k+apTvR8k1SdxZv8IfFkZkiF1LwBQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231170;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=S9DUfKhleGRRZfddNLbOHDPxY+1CRTKwN4dexu8bP0s=;
	b=0lRW76aDv1qSazZcZb84/JKzsLE2F3/wFIp6s1gvrLIWbW5fOwXO6IMgV/PSSupciP9z
	 jHP/ZtDTY5FrwqMbRcK8xXr1luvWpNH2+WGYc0WKIud6MNXI2rR7nY2o6qqZxzhyWQ3ky
	 syQwoMxLW6dkMP8IntUq4v4oXNMWRdSdl1NCq0snIRPSelxMXjQzVFltFAj9uInYzsOF0
	 kSTm70LnSVCoGy5z/KIsad4CbMUO97fvwLnI2Km372nNnulaOEH/glVEN4uuNqmm2bphg
	 tWfD4sOb9kxMdIj0rnem8jNJ78JfJ3BMfLxfhHG3x8FDLndVkVxY7aVlJsxWAjBoMoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ff3DjWMn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.2
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011002.outbound.protection.outlook.com [40.107.208.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D26606A31D;
	Mon, 14 Dec 2026 06:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ff3DjWMn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kiVl7DMpqY32qr0lfJrhXBzMmqOtvBzs3MFRDvmzxo0GNFKmCYThuwcDccgHXv+gH+zBsTQlgYXW9iAci2NfxpuUzGfqXB/ruu6rlj6Abb3qwFmWVCCCXsWTqD0NuyislJxLBgqbWTWOyGIuDwepZLRhDCPKf9ACrvkCCY02i8dy+HtSdWKBSIXY51xs41kMfZLebwynKCW6H3WfwkeJ0690spQh56jnaDJyafvxQhcUM2cOg95rmYXkak+kTO/UuA+XABO7rRgt0nw7oM38BERa6G7aBOYFhMxdiIcqmM7RvhCykJAJaXn7ooaaOPwn+7B2GW24sPVAFqfte4Amzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S9DUfKhleGRRZfddNLbOHDPxY+1CRTKwN4dexu8bP0s=;
 b=QwoO0rVGh05GY1zWLXNwUVGeZeE77oirHYtiMpUPbO7HgoqVycrtpnp0RxA6tdBVpxTVjSExmOp2UxjKIVMkEpxzKm0U7XV+up7rPwOvzo0n8CBMyo8ysA8BVXauQ69rdnCSZhoDfFZPa7wAbLqOavUlK4L7qtW5NoWO/TRhsO2FSW9V8rF9U/D3DvZOTkNY1zew0vR8MH7EqiXnL9wjIBFUYWmTl9M55oC49CXttAKNOCLY5ATI/SSa+83Ux8sDtHwbpyxKc5wC2JeYKPQsWXI2BxA4JmrSfhnRXPUO4pwengx/me3acS3l20kbijoM9LomvIYGU/96WzOsR03F8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S9DUfKhleGRRZfddNLbOHDPxY+1CRTKwN4dexu8bP0s=;
 b=Ff3DjWMnK0HbLgvaZ6yp9k7uLrEmEwhr/pGjBGV7tuTuuYv7/L+YCiAaxRKJ2LtlxOpyw8F8LE/BJZqJzu9ogeknNlv98Q2JdbA2fvCEHsG4kN2ZB2skhAbBIT8nrdHMl1L9sMZwT2H1kEf3nKBk2F585QvKnG54oZ3nwD8j4qmfaYjH50XsSI0fDZ4UvoW7iiDgE1TbewdTeS9u8IQke5TcL7D4573HmYcATbdoIHHYKxo89PyX2IAhmsGxxoWZHonZDRuDZJnTtlFUp8ly55LmW13XmOghe9pLbEtzrEuVUYLvXLq552rWG6wVpgexle7OxLFKjWI8B5eAeknf1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by CH3PR12MB8331.namprd12.prod.outlook.com
 (2603:10b6:610:12f::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 06:52:45 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 06:52:45 +0000
Date: Mon, 14 Dec 2026 17:52:39 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Amit Prasad <amit@modal.com>
Cc: sashiko-reviews@lists.linux.dev, nvdimm@lists.linux.dev
Subject: Re: [PATCH v2 1/2] fsdax: check the mapped length for all
 dax_iomap_direct_access() callers
Message-ID: <ax-QkV11-bHXryqT@nvdebian.thelocal>
References: <20261203022139.1022927-1-amit@modal.com>
 <20261203022139.1022927-2-amit@modal.com>
 <sashiko-outbox-247022@kernel.org>
 <CAOZ=hg6csukHEbzx7y+OxJE0owuDf3eK=AAvKahjD1Yw7jE4Ww@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOZ=hg6csukHEbzx7y+OxJE0owuDf3eK=AAvKahjD1Yw7jE4Ww@mail.gmail.com>
X-ClientProxiedBy: SY5PR01CA0053.ausprd01.prod.outlook.com
 (2603:10c6:10:1fc::8) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|CH3PR12MB8331:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d06435c-eb15-427f-be10-08df59aedbb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|261022075727099003|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261009223027099003|261022105027099003|261026140227099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HVmgeNAJIWA7O9aIf6pfWwDKFzjFXzG69pZbLNdUrMzWBdxxnDfKXkaXGv4YfXcTMSZ0m++t81k0qBBgWapFSs+FWZS66395zLTXO8woqTZphjyIoMqwIX8oDwftLatuUcZohaBG1mGTdDu991kxx6B6WWjKSUPVNK4Xzg9/3ZbrVOK37RYEF9l0zDdgZ6i6qNpPjMlztwAYXk4a/1QMu7fFuo+EQ4LPIwT5xzeRnoYyjNc604qpak3YIrA02fCmP3fClJ1hZrYVJR0m8i79jhQVBGuSBPnqPYBOcX5cMbe2QLneUZceiK1i984pqUxBiRbKH/hGHm2Zm4CuG5MIBX+Hkctq9tXCXJ7CFnC1g1q2uneL09DJIyqbUgSzArp7Lsyra4RxwErEOjw2VsowUv4mPKq+SVIjQ6RxyWko7Jdr6i/uUzbdzHqgBPXAFjqUlC0DigQKH4YzkOtjNROGaZJ2PwBWyeYywr6snJe3/mR5sL+r0h1GRcXGoI1ey5wauzD5XtuDw8YXrEcYV5DXTtLm9ZJjclrT0W1ZaiAtAscMrysXKshPXcTBShaecwiyAY72vGr2x5qPI5dXcu8/JiARrnqtb1ZdnxidL4mO8HjNKsO5ie8N6/HsqTd6aA6lIt6UU9v92UaG40cM34HtU5RD4Aqon4/VmByRFMYAi4Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(261022105027099003)(261026140227099003)(261022113327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NzRkV0Y1ZktGQ01QVmEzZE5lY2ExZ09yRFV4Nmc4VmRoRDc1VklTVEtPNHhT?=
 =?utf-8?B?T0g5K1lpWEZXZ3lYU1B0T3lrZWoxUzAveG96dzBlQmFGQXVSYURDOFNhajA1?=
 =?utf-8?B?dzJDV2ExYnF2N1YrSk9zMGdTckJlcjlwSXRoVHhsK052VGpJTEdhK1JzVzFu?=
 =?utf-8?B?N1V0NWNhT3JrTVhNaHl5SC9Ta2hYcGwzMXZxbUt4eVFQQnJrTlBtSFllMit0?=
 =?utf-8?B?TGFsaklIUzN1NDZnZjNFVUhGZU5MRW8zTFZ0ZlBTZWVFZnM0R0xvY0lYeWtY?=
 =?utf-8?B?Rk5jdHVJSWt2Vnozckk2Vm5oeXZ6U2xuQi8yWk1jYXpzK3B4dW1ZcHBEV1NF?=
 =?utf-8?B?VmU1RXdOai9xUmsyZlV3RE9mUklTdEZEUnpsNmRZMmFpbGVTWDdQbXR4V3ps?=
 =?utf-8?B?aDE1dWZRdldaK0k2V3pZRW1ZN01ScXNid1VzRG1tZFUzVmU0TW45SzU2aVFZ?=
 =?utf-8?B?V3RTVkZsRkdHeWZkVlNoVVhjdldScDNxOHRUdFgvaGJxY1VDRlpGUVNJV21h?=
 =?utf-8?B?RktFUVdrL0hwckdpZUZRcmRsdVdvSWdQam9zMUs1T1FrUE92bDVjSGp5cXFK?=
 =?utf-8?B?UzBzb3owOGZxZndiL29ESWR0cDkvdVFIKzYxZjYycHlCV0IxSER0Uk52QWdx?=
 =?utf-8?B?Z3B3U3llL3BhaWV3c2hvanplVTY3S0tXSlRoTEZUZ0JZU05vZXZqUUh1eHQ0?=
 =?utf-8?B?UGFkYi9MVGJvdEJnK05WT0FQRytnV2VUcDFLSUphbGpXR2ltR1dMdmdnMWJ0?=
 =?utf-8?B?NW9RekhkUElneUZwakNLU0drb0dyT2Jlc1dCZzFoNkNyMHdNdy9SZXpvMkF3?=
 =?utf-8?B?VWdlNFlLeC96QTZTTUptb1pra3piTktyZzFQYXFMVEM2bmIrT3hNb0NaRUpU?=
 =?utf-8?B?S2hIY2lrQy9NNmo2MUpWRkJEU1paMjdYSE03cDlrTC9HamhGWUZzM2J4Z3BY?=
 =?utf-8?B?R1lmcjN5dndNcXdsNEk1QWJQNG9WT2lLcFhvc3dqSnQwMXpucXVsT3c0WFNp?=
 =?utf-8?B?aGkwMUZCcVlqSzVMNVJwYjRQUkV4TTlnVzc4QnB1VlAyTzJkcEVJbENWc3Jx?=
 =?utf-8?B?aUFDRkZWS2FpeXV6K2ZLZU5KN1N4T1pMcFdDdHZHQVIxZ2N5VnFzelZzNWNL?=
 =?utf-8?B?cUdjYWtSd0E0RkFVaUw2aDJ0UU9FeGVnNXlZSUJESkVMOExuYmRkbjdNblps?=
 =?utf-8?B?T2ZSR2k1NnQ2eFdXMlBQQU95MnJySTM3SWpiNGRIS1BvRnVBc1lLRXB0YUpn?=
 =?utf-8?B?djZHcDFGR3FkVjkyRFB4TCtXUm9hL0FHMW5PdS9lbExiR0tkK3ErekE2Zmtx?=
 =?utf-8?B?NHMxNjg3VGQyQjlpakNPNFJpWHd3bDdmOElpS1hLbENsMzdERGNhTUp2YU53?=
 =?utf-8?B?UmlabUs3cGl5S2liNHYycFoxTUNhVVo4RVMySHQzRmlGKzB6OVVyNmhlTG40?=
 =?utf-8?B?aXhwQVRnYnp4alBlVUlsZGY5REZVd2d0Y0lNRFM5c01Wb0xxb3BwQk9MTjA4?=
 =?utf-8?B?K2REZkQxUERhMXBuSkhQNFlLbDJoODBJVFRqNlVQSFZuSEQ4UFg2TEV2ajB6?=
 =?utf-8?B?eFRWRGpCVEJlVnJ1LzYwRTVvNjR4ek1oWFBkSFNFQTI4QUFka1p0aVFBMjdp?=
 =?utf-8?B?LzUvU09WT3dEMHlhMmE3K0U5bGhMVGZRcHFIQVJZUjl2dUFrNmk0RXFCWHJ2?=
 =?utf-8?B?dlpHaHVnVndHSG00WFNURERSYU1QREkyc3NPMjdpOXZOOUE5TDdkOFU4U3hF?=
 =?utf-8?B?WnoxMzYwN3lVbmdzamdSbXU0bEE5WStPRmtBbVQyVlpaMk5OTnNrejI4N2w0?=
 =?utf-8?B?ekJDbW5kMG5kRjM3QXRQcDNqMUpWbmhWbk10WnpKR3c2enJoTFlYeEtwM0Ry?=
 =?utf-8?B?eVZPN2lPcmxrMlBVMXVqcE9DUytjbkRjTzRiRkd3RjBOeTRVMzVzOG5OV1V5?=
 =?utf-8?B?TjFHbEc0RkJOWnUybEs1UThBTTdpZ3dYMlVUcmxxU0s5MGJiZHRkUjJueUxx?=
 =?utf-8?B?bm9lUVZub1RpSExXZ2JpOTYvQ0tEUks0V291dWxoRnJ4OXZEVnFJQmhQQlkr?=
 =?utf-8?B?ZHBBYjg3aWhQaXkvR3F2ME96YkxKWU9keXVXc1FRbHFjZHFQQXJOWjh2b2RI?=
 =?utf-8?B?SkxmWld0a3hKOGRFY0h5a1BqK0FsRXhuUkE3R3VjTk55QWYxeXJJY0txUTJY?=
 =?utf-8?B?WTlXMXgydTBEUzJ4MmkxbTFZV0VjLzBWSGdINHcxWHNXOFJDS3NDWmhxcHVz?=
 =?utf-8?B?VDduM0JoYnMycU03RnJWTUIvVCtncXpueDhuV0JCT04rZXp2Z0lRekZnZUJm?=
 =?utf-8?B?V3FSTFlla2lyaElBMjJ6SWxoeEc4ZEc0T0tzUEM5TFRxUUwzOVhYZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d06435c-eb15-427f-be10-08df59aedbb9
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:52:45.7831
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OMrs+3syCFt7HdDIZpYLwIokfoeD+gHF2VcsXyc4HBTRwocfP6FBDgPnh1r7VZ4qQQ5sYcluM9iITOFLFhW3rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8331

On 2026-12-03 at 18:49 +1100, Amit Prasad <amit@modal.com> wrote...
> On Wed, Dec 2, 2026 at 9:41 PM <sashiko-bot@kernel.org> wrote:
> > [Severity: High]
> > Can a PMD-sized copy-on-write fault with a short source map commit an
> > uninitialized 2MB CoW extent into the inode data fork when
> > dax_iomap_copy_around() fails?
> >
> > In dax_fault_iter(), dax_insert_entry() associates the newly allocated
> > destination CoW PFN and installs it into mapping->i_pages before calling
> > dax_iomap_copy_around().  When srcmap maps less than PMD_SIZE (such as
> > across a device-mapper target boundary), dax_iomap_direct_access() now
> > returns -EINVAL, causing dax_iomap_copy_around() to fail with -EIO and
> > dax_fault_iter() to return VM_FAULT_SIGBUS without copying the source
> > data:
> >
> > fs/dax.c:dax_fault_iter() {
> >     ...
> >         *entry = dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
> >
> >         if (write && iomap->flags & IOMAP_F_SHARED) {
> >                 err = dax_iomap_copy_around(pos, size, size, srcmap, kaddr);
> >                 if (err)
> >                         return dax_fault_return(err);
> >         }
> >     ...
> > }
> >
> > Because dax_iomap_pmd_fault() advances the iomap iterator whenever the
> > return value is not VM_FAULT_FALLBACK, it advances iter by PMD_SIZE on
> > VM_FAULT_SIGBUS:
> >
> > fs/dax.c:dax_iomap_pmd_fault() {
> >     ...
> >                 ret = dax_fault_iter(vmf, &iter, pfnp, &xas, &entry, true);
> >                 if (ret != VM_FAULT_FALLBACK)
> >                         iter.status = iomap_iter_advance(&iter, PMD_SIZE);
> >     ...
> > }
> >
> > xfs_dax_write_iomap_end() then receives written == PMD_SIZE and calls
> > xfs_reflink_end_cow() instead of xfs_reflink_cancel_cow_range(),
> > remapping the uncopied CoW extent into the file and corrupting 2MB of
> > file data (while on a failed PTE CoW fault, written is 0 so
> > xfs_reflink_cancel_cow_range() frees the CoW block that dax_insert_entry()
> > already installed into mapping->i_pages).
> >
> > The follow-up commit "fsdax: iterate over short dax_direct_access()
> > ranges" updates dax_iomap_copy_around() to iterate over short srcmap
> > mappings, but this commit is tagged for stable and leaves the fault error
> > path in dax_fault_iter() and dax_iomap_pmd_fault() broken whenever
> > dax_iomap_copy_around() fails.
> >
> 
> I can reproduce, though the second patch I proposed resolves this.
>
> Alistair -- any opinion on cc-ing stable on that second patch? Alternatively,

My thoughts on that were it was somewhat too large/complex for stable, and that
returning the error is ok in the sense it is just making previously incorrect
behaviour obvious and is still a better outcome than data corruption.

> I suppose we could add a check like this in dax_fault_iter(): 
> +       /* Fall back if the source does not map a whole PMD. */
> +       if (pmd && write && iomap->flags & IOMAP_F_SHARED &&
> +           dax_iomap_direct_access(srcmap, pos, size, NULL, NULL))
> +               return VM_FAULT_FALLBACK;
> 
> i.e. if dax_iomap_direct_access() returns -EINVAL because of a partial PMD,
> then ask the caller to try again falling back to PTEs.

This still leaves a few cases unhandled. Specifically if the subsequent
dax_iomap_copy_around() returns a failure for some reason it leads to the
same problem sashiko reported as dax_fault_iter() returns something other than
VM_FAULT_FALLBACK.

Admitedly that is also a pre-existing problem, but as you can reproduce would
you mind testing the below fix instead which should be more suitable for stable.

Thanks!

---

diff --git a/fs/dax.c b/fs/dax.c
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1866,13 +1866,14 @@ static vm_fault_t dax_fault_iter(struct vm_fault *vmf,
        err = dax_iomap_direct_access(iomap, pos, size, &kaddr, &pfn);
        if (err)
                return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);

-       *entry = dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
-
        if (write && iomap->flags & IOMAP_F_SHARED) {
                err = dax_iomap_copy_around(pos, size, size, srcmap, kaddr);
                if (err)
-                       return dax_fault_return(err);
+                       return pmd ? VM_FAULT_FALLBACK :
+                                    dax_fault_return(err);
        }

+       *entry = dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
+
        folio = dax_to_folio(*entry);
