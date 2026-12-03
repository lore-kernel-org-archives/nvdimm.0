Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796258971;
	b=mekcAtfJHOL6FoA8YdA8NE1IECfmsfRseOXOBVamkuLuCdviIGsbjLs1bbxILPaDQyLO
	 cMi/FoVmCYUqgKjpsSd3kiuTjyk6N9Z6qIHZxLD4TcEM2Q+L2exJvF9G31d8vixpbghLX
	 HBdn62/jqsJQap3Za1VWOSmp0XiSuRP5axNX3wxO/dkHdWmmZtB5MIxG2emSRKc5flxdG
	 qWJfads4ouDbW7nG7Gq/pQ0qpB8iQTgdpF+tshxeIUAmAgFxWOaAH2AAKiS6m7RwpJfJn
	 USAaqGZ8+4PEXt8+9/Zv0HicGcewLnodyQqaZgnKvWsFQqWec01Ylf5E9IxJkSAor1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258971;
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
	bh=HGP/OfXHQFqUfOBJXyi3qyCmO6Sj2Lj/oumO7LgiDYY=;
	b=dl/5wccGX9FyqIJ6bjH0F0gVwfkRKWCyZ1l1J/3/eH/0kZP6m48llNMCOxeOiWXlDJKH
	 cTtPgM6/EhUALrcvOpHX/77IgvzTA6BUenwzrRE+9udWmzI+RsIoW2RA3HS8xYb9EuOOj
	 4JSQYo89id9F7d0ZpKgUHfY+wk9ZtelOKoTJu0ycpkSYma1a0dpv/1WUCY1yY+8hB0NIz
	 OTAHp1+36yya1dx+4vvw5ha0q/OReGVrUPhUOm7hZhfYS31G9zQ+K0OumBZ/JCT1dod5g
	 YdOewLmQQF7vO6q15sW6wD5XIz0Clctdf5Ld2CJEBzHpoAzpSk65Xe6Piu+VOujiP4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c9JdVRcF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.39
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012039.outbound.protection.outlook.com [40.107.200.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F6B606A330
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 00:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F6B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c9JdVRcF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ePbcckvOJDSG/0YMydRO+cex4nMTU5D+fXEoR3ZGglNuck4vmcnZZXSnP5VeSGdzcmvjPu9NIxT1BTQAARnR7Vaz2lKs/f9E2QgnizNj6FoZZ9Pmixt6gS+AlHaRXW+1QwefwJqj7HVdflgqwL/NbDvrCvmRXkTMgU+C4R+q4oOePSpc+/EVmpyoVkRRJgtL8A0hJSyXecwhxZFgSq19XBJnxhX1R+Wwjg82KE7WdZP1msDGMe5nCNqnsOZqsiwyedGyZHH1kqT/KiDddu7Dx3DPkpyafOb+wbJxPZyXW6SZS+NKPCFhQqRuoRkONVSHdwhNlwHjZRQAg10QUZHwNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HGP/OfXHQFqUfOBJXyi3qyCmO6Sj2Lj/oumO7LgiDYY=;
 b=JHKjP0LukP6F9RdrBMJ7nFEDCwFkv2+KBRzBmcJEd9d44fR2TqSpAnRmok5Zgk4WpS4VDHC5pvcA+Einwyt3slQfWZEB2q+2ZVbW8elwPSlhexnyNZD5d9MXHTFWVKD4PlfBHesMe03pWl943F40hrhlh+hugR6F1wuW4ujnivRxrdKdiIVxyolk2VsMw6E4nrf/FzsbkaHuuIckMw9URLEGhrO6HGbg37zeV8nEjbG9aFy4MgpLslXbMOrwdgCCAOgi8fpT+7EQsHYCJNySECE9UvQrEh+5NZ3QS8s/gu7SrAPX0QUtjgOA6iegXoWOIRDlIHrPW67xTF7aQBFJHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HGP/OfXHQFqUfOBJXyi3qyCmO6Sj2Lj/oumO7LgiDYY=;
 b=c9JdVRcFawzWrbbWK5lwqb/pPX22iZJaQvIutk3NKxZ0MpHlyQWegWgzSgyWkQOuvv+rplNcHkzL2t3irR3uhISg8krolVBVwF1pG/0LoKCUlrjsfF/xbGBX62r4We1fulphMxNfWkl+fZXW6epAx/ZeMT26j9wojyHygRAXlLJanpTN3/a9vd0CijreTVoMFIPM7+nwj/TGD18YzxwzyOwXG55UlYIGi8JWykslotmynmHGSYvp87xtsxpnzzz11NiiskA9MJ6qxeXXEqt8zutE2HhNa30MXYZVs8rYO76f0soB9lXdtrvc6cpLC+BK2/75t5Sr7DD7uNo0gvfmZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6796.namprd12.prod.outlook.com
 (2603:10b6:510:1c7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 00:49:22 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 00:49:22 +0000
Date: Thu, 3 Dec 2026 11:49:17 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Amit Prasad <amit@modal.com>
Cc: djbw@kernel.org, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	jack@suse.cz, willy@infradead.org, djwong@kernel.org, 
	alison.schofield@intel.com, nvdimm@lists.linux.dev, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 2/2] fsdax: iterate over short dax_direct_access() ranges
Message-ID: <axC8T4fYEFGr8vmA@nvdebian.thelocal>
References: <20261201174324.5991-1-amit@modal.com>
 <20261201174324.5991-3-amit@modal.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201174324.5991-3-amit@modal.com>
X-ClientProxiedBy: SY5P282CA0106.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:20b::9) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|PH8PR12MB6796:EE_
X-MS-Office365-Filtering-Correlation-Id: 5af406e9-9d50-41b0-e332-08df50d7457e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|56012099006|261026140227099003|10067099003|5023799004|261021121427099003|11063799006|261022075727099003|261009223027099003|261102123227099003|261022113327099003|261022105027099003|261021123027099003|261028144727099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	bsrfUSAurSrxE6afzlPKj0tkkiCCJOTsDj7Ii4TM1gv9ZYuXxdXGI0NKL7od+ggbKgcuA9V30ShaI2dFML1hX24TQu87mHfibFQ2/oSxxDkUT/tQGy9EpM/omSU1+Nif1eCtGWb2+DUXIA61avw8dOiZ13DftXdfjFxGxjYOVl+DTWgJVMHvNsCMCMKHDU+BAZoycTOS9NW24lneXZVpBDFI9KEeUjes8FkLyHqIB3kqqByUAOJaXXmCQRHY0GlW88qu50Ioye/aQvqnR/cfprRZ/eOi6gUFv9xQJqoXIIFweiT2fMc17hY7moHSYvN6XNGdPpa6D40/fIYlKQCfthLsd3Rh13Xx+M/cmphxV+DCRPbUpMFJ6QxO1ikLLlEUmW1DacEjz74bCpoTPS/ULPScS967fzbbH7AJ3eGBKoFaIAX+KbTKH5jCwTnaQv2KbaraQVvdiUuOTJDxKL1R512PJcDZhCXv+70H/B4MaRvJ6s08ZnnvTgoemLRgKkmQyqm4KrWd3Ht61CFfKUt0EfgEv7eq5zq+F8nkDtnp8T7vbMB7xXp7dhHbRDdohjvRlOVFc2hWuiIM0BRtfgG2oXfC3uJ2Havm7biUcCjUbWkb2nsNkRpuqNHivaTvauyHHuiqzfjnTTyw7aC5fTyXNi6r00R00H1qXix8biqyG88=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(56012099006)(261026140227099003)(10067099003)(5023799004)(261021121427099003)(11063799006)(261022075727099003)(261009223027099003)(261102123227099003)(261022113327099003)(261022105027099003)(261021123027099003)(261028144727099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bUK4K1SQnN8kcmi6BXR/TtQA5E6Tre3/LGka3sqjBB3O67MszntUVlr2iMex?=
 =?us-ascii?Q?ja1gH+ICZEZM2XHT4wGvJfREh1Fl+dh6LbrhGX9pXEs3MWLdY+VJbcnlDZlu?=
 =?us-ascii?Q?zTOtLSPTixtGEeM3nc6XtJAeWvYwwK5FY83RuBRSz/8qCNxaBxJmXROoS0P5?=
 =?us-ascii?Q?gPz1uDl/MPfOlIpmMdBkftarRDuMlAJe4qNVlOFszAtNSwkFLfTWMwHgV8hd?=
 =?us-ascii?Q?oka1YkWYbuyuOqkDGpmeIPm/o08l5+3Ks7OAtvnJYKZR+tHh3JFVspUAxP13?=
 =?us-ascii?Q?0V4UQyblm8YvzHjxsQr6nfRn4KAIxAOfEwingFKWNCD62qhQuSkQFKkp0VDY?=
 =?us-ascii?Q?5H5iYiPlMXmIUOQYnJMbeAdbyuB/GniYLsU9Rw+vVQ0qHkEUzCsBkSow2YM/?=
 =?us-ascii?Q?IpIK78JIcm8SDwt9TLzgmlfgKJ8qg7M5Rrr5LMncIX9UHDlFid6/Qk8KRLOg?=
 =?us-ascii?Q?QT0yZkDLdQc5QtW/QajOxkqyy8kTMSCetInhzbn9xaDY00ZNthgBc189cJMz?=
 =?us-ascii?Q?7EyWJZQZnCMYIx8edLx0RtalYjQ0IZywQdmuI9B87rWXFTue+6IcaoHFSYIt?=
 =?us-ascii?Q?CTlm1oBWaYt2HMtu09NilMitBvl7pLKzTkngQsR9GwWUoFVSzV39p1p5qQpY?=
 =?us-ascii?Q?jYF2rYFdKOj8ccWFc67ql8n+b/FquGkzWiBZU4rf9tUn1zNBLw0fpTj4em/2?=
 =?us-ascii?Q?iDkHlQOBFlRjv7XQHCIYra5Zhblry72SfKVdJ6GpEGi8TDyLhaLnM/GbAN2/?=
 =?us-ascii?Q?TEXjH5fzCI71pQX4ZFLXM+UqvSg+ciDlybjYlds1xEhBGsB1KHYhV44LfEpa?=
 =?us-ascii?Q?7fD/M9TNomgCgM3cA3wZhG4udXLok72AeEcarU0+cxfQyS2FuZ7Gk6mbn0bt?=
 =?us-ascii?Q?wBTpVSfwi9GCHbJYw/wVHTzfBx5B1nXjRqK0qBNT43Yokh7qjHv5YNjo8upd?=
 =?us-ascii?Q?jV04BR5z8veRBvjJfdo74EtgU3ofxSNX5iIXhmKIokNzYdDCLEmq/vvTpXiu?=
 =?us-ascii?Q?mgMEPvOs+hd+Jl4gQT24Wt3bStm4GMVdzg6dmkmQJvhf0mO9JWTHNzeb+HqA?=
 =?us-ascii?Q?ybq+ShCD0sZUrRq9S0YR85A4Oxzn7ucOlSGN4W/8CanVd7h/XY0D4Esj/VtI?=
 =?us-ascii?Q?AM2g5p6BLkLT/vXy5Rlx6Le0MXgq6M62chiKyd68NSG2b75B9oMOc/EbRONs?=
 =?us-ascii?Q?hzPCvfXF9MAkPSZm1SM3oUA05w3nPMFQobNnE9AmSvRh03kjy4E6DZAydVFM?=
 =?us-ascii?Q?gG2w+TlFqA2eC5q5LbUN2Lr7PL98PesfGcDwUOr53ZZkj404dCEMqGTy61h2?=
 =?us-ascii?Q?N9/TY9RLKGt6IrZaTOjjCP68/2D4vmm6BPdKN9UPNV2oHOxE9RGgZfexaNlK?=
 =?us-ascii?Q?TE7uaFUMyNCIxItPgYmg8eD6JbXu/LYgEtUksnO1KTxzOVVoM/+/uRDhxGOL?=
 =?us-ascii?Q?IHOjrP7+v/7F9+SJphjmXyjMbTqMF7rogfl3FsRDwEF/dMwjWp8Lrbd1S0gx?=
 =?us-ascii?Q?kUVGxD4ainp4eyKqFhYwiNAGRevdyduGxH5DSSJKFW4Hkgte4ShyxbuPzaJ2?=
 =?us-ascii?Q?+jNBLFk+R6M1m++oi1cB3kCeYOHJUlSmL17YckNv0q9Zq612zzCfPvwKQnv1?=
 =?us-ascii?Q?8Oy/DZQPpM71YLg3/tT8lVr/0H3ObwGQNZpnIlwUXWZq+urs42VlL0Tgmeod?=
 =?us-ascii?Q?LiiA+EEQ/MXtUeh6WT+MgYz1X1UkocjD217pRa9LtMMcTzUyA6eLLGHFWaG+?=
 =?us-ascii?Q?xyIVIZhNLQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5af406e9-9d50-41b0-e332-08df50d7457e
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:49:22.6241
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s9lbw4gbcrg6N1knPCBYEwpL6rP6wtjL5dJObtXhxHDMGx1XPLCREEMD2xX0gfmPafJ1zFNpkcNZQP993gb2cw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6796

On 2026-12-02 at 04:43 +1100, Amit Prasad <amit@modal.com> wrote...
> After the previous patch, unshare, copy-on-write writes and dedupe fail
> with an error when their range crosses a point where the device ends a
> mapped range. Handle such ranges iteratively in pieces instead.

Looks good, and agree this is probably too complex for stable.

Acked-by: Alistair Popple <apopple@nvidia.com>

> Add dax_iomap_kaddr(), which maps a byte range of an iomap and returns
> the number of bytes mapped. Use it in a new helper,
> dax_iomap_copy_from(), which copies the copy-on-write source for
> dax_iomap_copy_around() one mapped range at a time. In each step,
> unshare and compare now handle only as many bytes as both the source and
> the destination map; the iomap iterator continues with the rest.
> 
> Authored with the use of an AI coding assistant (Claude Opus 5.5).
> 
> Signed-off-by: Amit Prasad <amit@modal.com>
> ---
>  fs/dax.c | 101 +++++++++++++++++++++++++++++++++++++++++--------------
>  1 file changed, 75 insertions(+), 26 deletions(-)
> 
> diff --git a/fs/dax.c b/fs/dax.c
> index 0bb029e6a1eb..6da37f952e6a 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c
> @@ -1303,6 +1303,57 @@ static int dax_iomap_direct_access(const struct iomap *iomap, loff_t pos,
>  	return rc;
>  }
>  
> +/*
> + * Map @size bytes at @pos of @iomap at *@kaddr, under dax_read_lock().  Return
> + * how many of those bytes are mapped, which may be fewer than @size.
> + */
> +static long dax_iomap_kaddr(const struct iomap *iomap, loff_t pos, size_t size,
> +		void **kaddr)
> +{
> +	size_t off = offset_in_page(pos);
> +	long nr = dax_direct_access(iomap->dax_dev, dax_iomap_pgoff(iomap, pos),
> +			PHYS_PFN(ALIGN(off + size, PAGE_SIZE)), DAX_ACCESS,
> +			kaddr, NULL);
> +
> +	if (nr < 0)
> +		return nr;
> +	*kaddr += off;
> +	return min_t(size_t, PFN_PHYS(nr) - off, size);
> +}
> +
> +/*
> + * Copy @len bytes at @pos of @srcmap to @dst.
> + *
> + * One dax_direct_access() call can map fewer bytes than asked for, because
> + * the device may end the range early.  So copy in as many steps as it takes to
> + * cover @len.
> + */
> +static int dax_iomap_copy_from(const struct iomap *srcmap, loff_t pos,
> +		void *dst, size_t len)
> +{
> +	int id = dax_read_lock();
> +	int ret = 0;
> +
> +	while (len) {
> +		void *saddr;
> +		long n = dax_iomap_kaddr(srcmap, pos, len, &saddr);
> +
> +		if (n < 0) {
> +			ret = dax_mem2blk_err(n);
> +			break;
> +		}
> +		if (copy_mc_to_kernel(dst, saddr, n)) {
> +			ret = -EIO;
> +			break;
> +		}
> +		pos += n;
> +		dst += n;
> +		len -= n;
> +	}
> +	dax_read_unlock(id);
> +	return ret;
> +}
> +
>  /**
>   * dax_iomap_copy_around - Prepare for an unaligned write to a shared/cow page
>   * by copying the data before and after the range to be written.
> @@ -1332,20 +1383,13 @@ static int dax_iomap_copy_around(loff_t pos, uint64_t length, size_t align_size,
>  	/* zero the edges if srcmap is a HOLE or IOMAP_UNWRITTEN */
>  	bool zero_edge = srcmap->flags & IOMAP_F_SHARED ||
>  			 srcmap->type == IOMAP_UNWRITTEN;
> -	void *saddr = NULL;
>  	int ret = 0;
>  
> -	if (!zero_edge) {
> -		ret = dax_iomap_direct_access(srcmap, pos, size, &saddr, NULL);
> -		if (ret)
> -			return dax_mem2blk_err(ret);
> -	}
> -
>  	if (copy_all) {
>  		if (zero_edge)
>  			memset(daddr, 0, size);
>  		else
> -			ret = copy_mc_to_kernel(daddr, saddr, length);
> +			ret = dax_iomap_copy_from(srcmap, pos, daddr, length);
>  		goto out;
>  	}
>  
> @@ -1354,9 +1398,10 @@ static int dax_iomap_copy_around(loff_t pos, uint64_t length, size_t align_size,
>  		if (zero_edge)
>  			memset(daddr, 0, head_off);
>  		else {
> -			ret = copy_mc_to_kernel(daddr, saddr, head_off);
> +			ret = dax_iomap_copy_from(srcmap, pos - head_off, daddr,
> +						  head_off);
>  			if (ret)
> -				return -EIO;
> +				return ret;
>  		}
>  	}
>  
> @@ -1368,16 +1413,16 @@ static int dax_iomap_copy_around(loff_t pos, uint64_t length, size_t align_size,
>  		if (zero_edge)
>  			memset(daddr + tail_off, 0, tail_len);
>  		else {
> -			ret = copy_mc_to_kernel(daddr + tail_off,
> -						saddr + tail_off, tail_len);
> +			ret = dax_iomap_copy_from(srcmap, end, daddr + tail_off,
> +						  tail_len);
>  			if (ret)
> -				return -EIO;
> +				return ret;
>  		}
>  	}
>  out:
>  	if (zero_edge)
>  		dax_flush(srcmap->dax_dev, daddr, size);
> -	return ret ? -EIO : 0;
> +	return ret;
>  }
>  
>  /*
> @@ -1443,6 +1488,7 @@ static int dax_unshare_iter(struct iomap_iter *iter)
>  	u32 mod;
>  	int id = 0;
>  	s64 ret;
> +	u64 len;
>  	void *daddr = NULL, *saddr = NULL;
>  
>  	if (!iomap_want_unshare_iter(iter))
> @@ -1468,21 +1514,25 @@ static int dax_unshare_iter(struct iomap_iter *iter)
>  				      (copy_pos + copy_len - 1) >> PAGE_SHIFT);
>  
>  	id = dax_read_lock();
> -	ret = dax_iomap_direct_access(iomap, copy_pos, copy_len, &daddr, NULL);
> +	ret = dax_iomap_kaddr(iomap, copy_pos, copy_len, &daddr);
>  	if (ret < 0)
>  		goto out_unlock;
>  
> -	ret = dax_iomap_direct_access(srcmap, copy_pos, copy_len, &saddr, NULL);
> +	/* Copy what both devices map; the iterator maps the rest. */
> +	ret = dax_iomap_kaddr(srcmap, copy_pos, ret, &saddr);
>  	if (ret < 0)
>  		goto out_unlock;
>  
> -	if (copy_mc_to_kernel(daddr, saddr, copy_len) != 0)
> +	len = ret;
> +	if (copy_mc_to_kernel(daddr, saddr, len) != 0)
>  		ret = -EIO;
>  
>  out_unlock:
>  	dax_read_unlock(id);
>  	if (ret < 0)
>  		return dax_mem2blk_err(ret);
> +	if (len < copy_len)
> +		return iomap_iter_advance(iter, copy_pos + len - iter->pos);
>  	return iomap_iter_advance_full(iter);
>  }
>  
> @@ -2194,7 +2244,7 @@ static int dax_range_compare_iter(struct iomap_iter *it_src,
>  	const struct iomap *dmap = &it_dest->iomap;
>  	loff_t pos1 = it_src->pos, pos2 = it_dest->pos;
>  	void *saddr, *daddr;
> -	size_t size1, size2;
> +	long n;
>  	int id, ret;
>  
>  	len = min(len, min(smap->length, dmap->length));
> @@ -2210,18 +2260,17 @@ static int dax_range_compare_iter(struct iomap_iter *it_src,
>  	}
>  
>  	id = dax_read_lock();
> -	size1 = ALIGN(len + offset_in_page(pos1), PAGE_SIZE);
> -	ret = dax_iomap_direct_access(smap, pos1, size1, &saddr, NULL);
> -	if (ret < 0)
> +	n = dax_iomap_kaddr(smap, pos1, len, &saddr);
> +	if (n < 0)
>  		goto out_unlock;
>  
> -	size2 = ALIGN(len + offset_in_page(pos2), PAGE_SIZE);
> -	ret = dax_iomap_direct_access(dmap, pos2, size2, &daddr, NULL);
> -	if (ret < 0)
> +	/* Compare what both devices map; the iterators map the rest. */
> +	n = dax_iomap_kaddr(dmap, pos2, n, &daddr);
> +	if (n < 0)
>  		goto out_unlock;
>  
> -	*same = !memcmp(saddr + offset_in_page(pos1),
> -			daddr + offset_in_page(pos2), len);
> +	len = n;
> +	*same = !memcmp(saddr, daddr, len);
>  	if (!*same)
>  		len = 0;
>  	dax_read_unlock(id);
> -- 
> 2.54.0
> 
> 
