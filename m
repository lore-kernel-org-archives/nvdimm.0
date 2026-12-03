Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796258645;
	b=FPAHp0A72gOksP8EzTkiv7l0omgEl3kNl72kpq9u2FcYQW9jIhIQRcRekEwVID873qpQ
	 4DWfU9iNQP/5AN1O6y3vJy+yq+OZki6iNSuxF59KMP83L6yfZc3cBvbgdZ6hOOanUM9gi
	 HFkSg+p1yJkJjBESCtldmE1l30vAGA5QCVE4sFpsijc/VtX/KIaJ6U2CnnjQdoJeKMTV/
	 M/H+UMVl4wqK2F8wL2jgUWiLgNvohAaHz1xTCjIPUEaI2XFUA61L8ZRqVu2gYOBVnzcDG
	 lKs3t3HeRgS+A5kwPiAwvpTl4+KCPQgf/iHxCD5JdTWyCx0A6tK7JRKl1xmCqdtb7Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258645;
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
	bh=lpqRmy3Ztp1C9E3TdO1UHc5zdzJxuG8LK3fJUwOgZvU=;
	b=oGwc8v2/97Fl+uwYXATRs91wqELAdG7PBtI7xdFqt+RZ7QzTeYyEZ01WprosEG8Rt3dd
	 EIAlOvLJMftTIwnLgC8Gu+VRbxJnZMxnekI63Iy3nWBDXoEymlZCqHZYb+5S3EMSWgddx
	 GHvoqqia3mYM/9EJ6YwJ+RLoA1lmcLDbGUwPg52fb7K845Py5obHKFUbul6Te2lTMcloX
	 fBQP+H369xv0N2yeAoa1YnaxC84+VIMhYuQrDH2O+gSrVfpaoJduquSAAq8IC2C1dbc6E
	 6PBbmvWVplRAV5px4znR9Z0KGIJyExVR0wM1pMKyG8bGY9wl3NcExjqnzqZp1MDKaxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UAv07Zsz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.21
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013021.outbound.protection.outlook.com [40.93.201.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748C7606A32D
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 00:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UAv07Zsz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yjJhUv+O4lGLXhi23O7GnhlR6oG4PGsTJcnNXX8fTXd2hK48lYnEYffF5gZhcb6vwLpy8YlBBqjhTrMn/tJb9D2csER4tRCjhtQHnaICgcaH8FCs9z4shH1Ii5WHz4s0OfEr4HmMWRwxiAduK1tdKU+/Y58foGtW5TR3RHibkvBPkLkOpVyNPr61EJYmVaWmXtYJAjbckvhy5CGslMjsSt+a7OEqtCGP0AujQ0FMrnpHYxnwJOhwkRCA+SFNkF8OXQu8tc5LWMhfp19q5Y2BBytM/YqhA4jl9oFgBC6TScfdDVIwqWM7lfYn+pAXgXjMtAnOSQBkVIMrEih768k80w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lpqRmy3Ztp1C9E3TdO1UHc5zdzJxuG8LK3fJUwOgZvU=;
 b=yygvbmy0SNW6inp9Su/1llVKGnYIMAVapM/LT6BY6fkbAz221XID3p+RLn+ah8LL2Ki6SkUMiKxmMuLyZ9S4xfh5LcgG5KFJXjiqiQeIalWEiYcXz7NIMRYeSJi8ocSY+ITI/hAZ7jwW5AhG1njnxWpXV4xRFJ3MIXjnZ/rVjtAAeBD8zql3eQk3GtrJM8I1W2RAfId2TepkM1QEUBASVE3XqOTSCkfWdkjwklRV3d9ZTrZkURe5kESIhLZtrCDPBKil38PBWdcyNK6uTJ6VwbE4p21VEtkxMeroKbgpWDLRxxxvkOzJ06FDSgwBuS8PyHQPg+mY1FX5jhqfq4Humg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lpqRmy3Ztp1C9E3TdO1UHc5zdzJxuG8LK3fJUwOgZvU=;
 b=UAv07ZszOWrHunriSSL1zetg2qpmMCHBjKY+hr3kqHXiKzPCAol8M77Ol2WZoxA7fDGbkeXiBoDiSMIxQTeFQhCCJRhFWR9xGzCrOLq4ZB+46YuhiWy4NZMmaFsg8JxKwvqZq027NkzSrRVhwsRFW2/d21t1M3i/ggfZNmhFLRBQjihQAGZpUdKUKY5Pqh8AiuDO+A6sXPCt3Z+YoXHPDKwBA4RP2k6d89FzcNj62qJxyoy5aWHwPwM96RUmaBnVF5WljQeb4ViNU7283JPpmEE+lP7Ugos7FUP7sKhI6tkoToOKviMjmcPDjlT6o245a0JnLx2dYdEbj2gGJhWO7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by BY1PR12MB8447.namprd12.prod.outlook.com
 (2603:10b6:a03:525::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 00:43:56 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 00:43:55 +0000
Date: Thu, 3 Dec 2026 11:43:50 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Amit Prasad <amit@modal.com>
Cc: djbw@kernel.org, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	jack@suse.cz, willy@infradead.org, djwong@kernel.org, 
	alison.schofield@intel.com, nvdimm@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] fsdax: check the mapped length for all
 dax_iomap_direct_access() callers
Message-ID: <axC4nR6158JWFbQ6@nvdebian.thelocal>
References: <20261201174324.5991-1-amit@modal.com>
 <20261201174324.5991-2-amit@modal.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201174324.5991-2-amit@modal.com>
X-ClientProxiedBy: SY6PR01CA0106.ausprd01.prod.outlook.com
 (2603:10c6:10:111::21) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|BY1PR12MB8447:EE_
X-MS-Office365-Filtering-Correlation-Id: 0be3e7da-6cb6-443d-46ae-08df50d682b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|261102123227099003|56012099006|261021123027099003|261022113327099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|10063799003|22082099003|18002099003|5023799004|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	e7Uxg5yrIiiLE3QnWO1xBQqiaPE9frBj8kB33BjFP7Dgs/B1yAm/btWgAZPhNDJjLLFZ97U7PiZ6N2b68SNi6W9+A6536UNu9K8oO5dln5QsjcL5EtSswfqbd5V4IwX+/7krZDWteQ/F/Rh++tufr6Moy5WP78fOzBEwt+UWsymmYeFDUhJRGyDViUaAGorsFO5xsCuPBmKdFQ2HvCydqss3HioejfMdZLjbn8J1qVRtZqoBiXlLPtVRWJHftb3VAe5O7It4kpFY6mineQt0GjNCiy+Wn1wQYOJz07ZKGoalF2729X7LGV4fQLCA8AbsWXjuzZGE9h7qRuvVueW3kIae9ZlwFxTV6duPfOAiEzZzvdV6daZszU3o4z7CU/9xwJvxbI+ZdwfeEcTU72VFTNHCja5huXFMs3BMGTDEAe6yieS3jms2be842NvfC66a1YqJLo8UvWLqZTyXm5PO4bp6F+kQLyt+JwVE506br52OxNf8G+T4ZalaDtFs89+TUoghxIyw47cLbgdwvEptCpWCLEsuh4KzR3ynUcKr570VQrZ8aUX9u7mjPWJbhvkAYoKB035ZENaUJt4MfGkzKj4f3oX8TpnzZwIIb1EOfFY9qzkay7UuhVr8tm9kJYG0EknEd1FCFlX6tdnOzvw9BBO13DxSCAqxjN7Lk3eWAr0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261022113327099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(10063799003)(22082099003)(18002099003)(5023799004)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fmHKjxy1AGvBoCZngsqY1oJ0yeqnpDhpc0+/25uopqWHiiguErAn9P6MULTF?=
 =?us-ascii?Q?m3ZUk4N0hFP3wp12QpPoUXC26fGYcksvUfRdNlFQ4CCqllPxJc0Ue8g6TY9a?=
 =?us-ascii?Q?HNBqNQFG0A7831yNtqPNTJKjw+FE/4Pg++GO/Z4oJlmWkm9WCzifOTMHiwmF?=
 =?us-ascii?Q?H6gHYucpJ+wDpvXlg3iL4A6+PqIkXJ1UsNMLXepjzWuLvBUVPdhJZVVOM2sD?=
 =?us-ascii?Q?eeaTgB2URHK5reVNiafJbpc0bydx1izL1gg8YMfbVCuxm6vEcdvHpjGjtxW1?=
 =?us-ascii?Q?YG2HkvPsvf0F1rU2iew9bL0umGCIQO22AWorVduaHEq4EPw+nFLICU4mwC7Z?=
 =?us-ascii?Q?QhUGEj0kFfULXfK4GK1c8fLk7qpp78YLcFUYnegl3dnRIxTeuLtl5wRwb93K?=
 =?us-ascii?Q?/uLSInmb6+o2Ncd0qIp+xAmpKOCVxncdkSLu0bOfRzonZQv37UGs9SyJy8eD?=
 =?us-ascii?Q?779LDjb1tRAeSMBAwb+1VFoLWM0zMHphAlU1tjwPb2uuqToKI94moMIgfJPV?=
 =?us-ascii?Q?UhADL++EHA0Dc3Sp/36DJuO5iqhUZoNR7i/f15affA3EHtmD2rvKlrkJdHcz?=
 =?us-ascii?Q?ZzL3ArpfxuErwS8pLlvkn43FmMad7aoKAJKcOlbO5ONlVRIgAlUI9hMKgA2B?=
 =?us-ascii?Q?hGWBzEr5HuJ9ESOPlBfaof5tN8bz4SsUdTGtUCPN8D7kJjf0d586IIBTiSbK?=
 =?us-ascii?Q?PWOtKL4YAk5AmdBZ7A3HQL93eXaAjpJ7hp83pGJqmIm9vfqs7sdI25FnBLBl?=
 =?us-ascii?Q?v08rqmSKv5yF4CR1k5HsCUk32Da1gGbwxpOqDPi8kAqk8G6W6tV9xzf19dln?=
 =?us-ascii?Q?ld/vur64ac8DLTKyGzilmUmuxRhE8hGVIomhQXQDLLnrEsTXXt5SMzGn4OZZ?=
 =?us-ascii?Q?RlyOQWNol0TlJ7AwwGBRfy8iq9GKx8wNV5xO0WwkTVhxTUGVOXa+VetetyQB?=
 =?us-ascii?Q?AK8TDydDHD53HJgN439u8LCBqyMzv3z3j1TrSXlt+IuE8F67q6+af/qXaIWK?=
 =?us-ascii?Q?qB3nWly+0Y//BJh4NujAxJr+jDC4zpwI9m6A9s4ah/nWOyPrYu3PNRM8+vuq?=
 =?us-ascii?Q?ROzVIWaVc8hot3jMT93vRldRrGy1mmheXW5y/L7McV96ONlarwBGi6vSmFvM?=
 =?us-ascii?Q?93CLP8DJ8rZx+vLjeR/t9NWvSXdmYi8kL+QxYpp1CZilpqFIYOXTfq23CQXz?=
 =?us-ascii?Q?4g1Y7/EPV2jCdjCOrxCp61s2oFSkW5sALOVeIQ+HYCOVW/5dUHPCm11OROxB?=
 =?us-ascii?Q?iwPcBTb/6EygNn76ysMds2IEI6sT8OycAmAeNHEFecho3x4jY9/DJbA/xIQn?=
 =?us-ascii?Q?ebjqzX5iwPWm9xmh78a9rnT3ZiwWvAfT76CL35VHUyjaetx8N/6qz4sS5No+?=
 =?us-ascii?Q?geDtn/g76V9JT/1FRy/PGPtiFlhwbqZORuXWMiRJSEolSMB6Fj1/1N4FL6g3?=
 =?us-ascii?Q?YFXkQ6bGn51Gw08sYzs7m5wLtgbhbUwqtCu2jr5TYqPwgarGJs55wkwAcWsL?=
 =?us-ascii?Q?1GU3RDHJgWCzSE2eojHVXlqDQRhJYY9UN8FOTyE2ppW5tbyJ++u/saF2krvA?=
 =?us-ascii?Q?jyJrt+tITGElbxbfwBYLhk6/nhA55BTlRwgy9I0lvsM1ShVKNLB1WK5X7EcB?=
 =?us-ascii?Q?psHd9fdKmV4lPwWPpKZKvRY+vgVgL2sBl2jXyiX1dJqdFZtJKf9jZSjv40X8?=
 =?us-ascii?Q?gLifioMJQb+Nsre2TaQYmfHPWYTlffLKKy9uE0MoLIUgtLsYEtrEIO887l8y?=
 =?us-ascii?Q?iuAWPhzdjA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0be3e7da-6cb6-443d-46ae-08df50d682b8
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:43:55.9016
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oKrqIRHbYuNdh4suWFfqVK/BXyafBWGPMoxAExkFcULeseaSRfM2TA8gqdwA+4zmtIqZL2FodCOrq8CHseARXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR12MB8447

On 2026-12-02 at 04:43 +1100, Amit Prasad <amit@modal.com> wrote...
> dax_direct_access() may map fewer pages than asked for, e.g. when a
> device-mapper target ends the range early. dax_iomap_direct_access()
> checks the length only for callers that also ask for a pfn, so the
> dax_iomap_copy_around(), dax_unshare_iter(), and
> dax_range_compare_iter() methods may use memory outside the device's
> returned range. Additionally, dax_iomap_iter() passes
> dax_iomap_copy_around() the remaining length of the write instead of the
> length the device mapped.
> 
> Thus, unshare, dedupe, and copy-on-write writes which cross these
> boundaries can read/write to out-of-range data and corrupt it.
> 
> Check the length in dax_iomap_direct_access() for every caller, and
> limit the length that dax_iomap_iter() passes to dax_iomap_copy_around()
> to the mapped range, so that these out-of-range operations fail with an
> error instead.

This does have a user visible side-effect - specifically a PMD sized
copy-on-write fault could now cause an application to crash with SIGBUS rather
than silently corrupting data.

Obviously that's a far better outcome, and it goes away once the second patch is
applied, but would be worth calling out in the commit message as only this patch
has been CC'd to stable.

Otherwise looks good.

> Authored with the use of an AI coding assistant (Claude Opus 5.5).

Just a nit for future - I don't think this is required as responsibility for the
patch lies with the author regardless of the tools used to generate it.

> Fixes: e28cd3e50f30 ("fsdax: output address in dax_iomap_pfn() and rename it")
> Fixes: ff17b8df224b ("fsdax: introduce dax_iomap_cow_copy()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Amit Prasad <amit@modal.com>
> ---
>  fs/dax.c | 17 ++++++++++-------
>  1 file changed, 10 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef..0bb029e6a1eb 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c
> @@ -1281,11 +1281,13 @@ static int dax_iomap_direct_access(const struct iomap *iomap, loff_t pos,
>  		rc = length;
>  		goto out;
>  	}
> -	if (!pfnp)
> -		goto out_check_addr;
>  	rc = -EINVAL;
>  	if (PFN_PHYS(length) < size)
>  		goto out;
> +	if (!pfnp) {
> +		rc = 0;
> +		goto out_check_addr;
> +	}
>  	if (*pfnp & (PHYS_PFN(size)-1))
>  		goto out;
>  
> @@ -1688,18 +1690,19 @@ static int dax_iomap_iter(struct iomap_iter *iomi, struct iov_iter *iter)
>  			break;
>  		}
>  
> +		map_len = PFN_PHYS(map_len);
> +		map_len -= offset;
> +		if (map_len > end - pos)
> +			map_len = end - pos;
> +
>  		if (cow) {
> -			ret = dax_iomap_copy_around(pos, length, PAGE_SIZE,
> +			ret = dax_iomap_copy_around(pos, map_len, PAGE_SIZE,
>  						    srcmap, kaddr);
>  			if (ret)
>  				break;
>  		}
>  
> -		map_len = PFN_PHYS(map_len);
>  		kaddr += offset;
> -		map_len -= offset;
> -		if (map_len > end - pos)
> -			map_len = end - pos;
>  
>  		if (recovery)
>  			xfer = dax_recovery_write(dax_dev, pgoff, kaddr,
> -- 
> 2.54.0
> 
> 
