Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276025;
	b=D5ZU6+dcuvfWf9H1y91DGe1o5Odmi+80xXXb9mHmVDXL9jfNZcSbfW0LJ4sEDmxIg+O0
	 RlF+3KwmRr1ixRrORe3cjWX1cn5/2RTLJ8RxQ3qypfna0oBi8XiAfA6/EmztlALAJUQLn
	 nW0E72Crs4wWSxEJfp6HRkPFq7fgzHvzdkEQMj0Pjb6+NzvzdkPOwG3MkUH7bNFJ3MOEX
	 o2x6axfNbQ7QsmN2S/mwEFHxp/tAb0CyE6wu/mlWuLwD5yrJ//g3ThcyXSHj15gwYMHIF
	 FT6zV7oV8GFflwh0UVRAoGA6rR7KqZgafIZRSVauqyNAwbjUFBk6mhuy1NO9ligMZJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276025;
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
	bh=mmL1QIRbzZxwhLXsVVBU/nw7rKyBDQ/qYqb1OdRtc8w=;
	b=d4diBfWtE6m2XVzz4pqf5GYJ4DYZdSg6W0r3SruM460aE5goAFUfqPpi/b4uZyiECnmf
	 J4WMOvh5dZHcfryCG+EeiHA6BgP2iV8ymV/Q+wdNCwy+eEF83yVc5ibAE60eY6EmS9Dbf
	 2vnft9XTEuLyFd6s7zR8ck5+1o58SB1xMVz7T0RQ9OFarf60L0WV1tjgO3X5ctzNw72OO
	 pO+a2iLKZN3RQ1IeXljBl7BED1uzSkYrWzaTvL8Ka+DH51KzzP8zFLFTd4W+2l16aNaGn
	 t0U/oIxpYMxV7bkEkPR/OzO+A7UJcZLTftmg2tveSs64sIy49XKvDIeY75xqwMUcJrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nB+CWNtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.56
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013056.outbound.protection.outlook.com [40.93.201.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2217606A338
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 05:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2217606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nB+CWNtT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gAm88Lkk6wzK/7W4HOFgbVs2d/a56A+1B4+q4rxwF2YQwY+WTLRMcmwFCIObh/60JObdE43bEOg55m2krQj0+zK7BEo01lpb3N/y7hSoikcdsHCNLXiYHo/uozu6dDZ3Y49fQG3Z8LLgQH9U56Ef1jeDT31tJRekk3YHIy+gNkD+BzflBJpq6mLujL8n2KgzVUbWb61/4DQTjoM+VubZwsszF3tYqYrkmt6X2qobP/hz1FpvkEZS2N7nSG5ZOednWbv1EOfZQKa2v/9G3DjxBW7UxKF0PRtpQcukUQQ/niKAFBhUne2yv1QbTTOUvkr2aDOJIctQERXaeEnh2y9Taw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mmL1QIRbzZxwhLXsVVBU/nw7rKyBDQ/qYqb1OdRtc8w=;
 b=GLJH04uFcSwdAMj4dfEgNpZw5d6nAtLQjXnnshXlcIUht1ume2q60YDluFpMC3K0voBzqjbeSihzS9jz0n09hxAK/n0VMtRTNZWnN4NO+SV+ym4j5i8gweBJ4CydXDGcuDHwtkygDPLLdt6qsO2l75yd82VwFsyKICwVGQD1zAyvzvfJvIGfQks9Gqjltc9DunLBBFkkAbBKiMeEFXKPxphY/j/C7X4Ju9EMiIUF7m0HhxP5FWQtcpOh1p/mWtJdKFQoBMVfDgoC2Evg35u9fTd1ISeENx+zM8aRok2MF4TZ/fjlF74JZLnMb+OYS0H7JqbzcPNw8n742DBP07/D4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mmL1QIRbzZxwhLXsVVBU/nw7rKyBDQ/qYqb1OdRtc8w=;
 b=nB+CWNtT03GiizJA3KvO1WCCvFY091L5wySkS7AXlN+c0kdb4HWnCUwShO2aC49Ym0VzIIUAOmJ0X40Fq98vk+Oe/9iRkzekFoB6dguZIcORMdsR9iqwVqHXiawPL6ldtsIKO2w/r1OkFTaDs4B9r6VdaffBAi4g4RkQYU7K0LOvaEPVwGmNcxHZvUMJBajXRSOlNP9B9yHQ/hF1c7R7XeAnP/VD/2zk9M4Ojh+discipYH2nOUz7r8BGdjlLpXe2OFBLVoqqXymZzHOGKz+VQ3vkCkecAGHTmNPnn9AWWKM2sRbm+cu/RdfHSszBfL0jlfVChLdPr4ygwz1rrvMdg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by LV3PR12MB9214.namprd12.prod.outlook.com
 (2603:10b6:408:1a4::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 05:33:41 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 05:33:41 +0000
Date: Thu, 3 Dec 2026 16:33:36 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Amit Prasad <amit@modal.com>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, 
	willy@infradead.org, djwong@kernel.org, alison.schofield@intel.com, 
	nvdimm@lists.linux.dev, linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] fsdax: check the mapped length for all
 dax_iomap_direct_access() callers
Message-ID: <axD-_N6r53QY2k3m@nvdebian.thelocal>
References: <20261203022139.1022927-1-amit@modal.com>
 <20261203022139.1022927-2-amit@modal.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203022139.1022927-2-amit@modal.com>
X-ClientProxiedBy: SY5PR01CA0003.ausprd01.prod.outlook.com
 (2603:10c6:10:1fa::16) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 2d8e8018-6d47-4e9f-3f2a-08df50fefd41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|261022075727099003|10067099003|56012099006|261022105027099003|11063799006|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261022113327099003|261026140227099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	0gHcwUBoWYTAZPIAhwjjNADwrWAtcWw7aWYXH/BauX05QNGmXbu59SYAW6fMwT/TioVeHrRdL3MsI0oIZUGVdoe3wXdZMWW1oMCH8fyobvelNFnK51vnP7DA67/UWHiPn4xG2uOF6qXa/0w5P5B//eB5zdVJK5Ag8ITgRx0FyRBrmdcCxyvJKfTfMBa4Oo/4YQzmfy9kaSx37PEZ527vGSnXpQG0d/oeCXxoySnZ+8/1EtvSJ25dAkK7ok8jZkJifaL8ASdWGPrkdo4teQmBLliyaTVvqb2a4Ec3uvAAitoyFiZjn1euBDhSp2iKgRiZjCB5SQ+v+4zODOuPMaCwHUeldXimehji+aclhvx4+or9y67yBAN5voG8HMHWXUzha2ZgLfSPiMC0DWcMYaEzajetQafsdMacCoYqiBJ9O/3GNennY4Flg6JFHlHPKjWQUYTCM8ZVj8ctcgSmvRqqQwHpoJ9ALCvQuCV3QuFU9ib1IU+xws18I8zChe/YexBhUfSgSkQUYHXi+Q0JcMTIJ9OXydLqzVpEJiOO4uhJ++4J7TEgeGgYjhvwdba7P1IkdusrZKGLzQaJyJ7C+Te1xJz33VJcvJRPSxJG9Y/lzLmhJlx3ddBCSaBN7pjixe/yGji06LgolXshabSLfjj0bmjyekzNMJTvODEOcM8O+bQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(261022075727099003)(10067099003)(56012099006)(261022105027099003)(11063799006)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022113327099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kn5HFKHe39fnSJLSv1yVVkce3HjqREn5ekq/Lp9yGMEQyZr3XvJEFTKi0Irl?=
 =?us-ascii?Q?0cLicfZpaUDgVPbDdkSQq2CiCM55hfitTi3Bdv9cWoC9pBdc3ERUoQC+ZqL6?=
 =?us-ascii?Q?Sk9qg1XrrRa/fgLxTUR8drgb28YGfiPiDc0+yDBWGKVUHRsBxJs9oN4QcwFB?=
 =?us-ascii?Q?7xiT8ydmeL2kGw79O5OZIZoPpna3gYlJMuMn5UqTL3uIUnc5ULHObUvmDlrj?=
 =?us-ascii?Q?sMZ5Ye0gq1AgmqwZU7seN+snYVvpQTFPgsml6JiooCF0DfVn3EG57oxMLPmq?=
 =?us-ascii?Q?DGiMdF9kIwcEXkVIq3ADeT7IIyswMBdgAmQYzTjG2Dn3oP/tS5h0qFtcthZH?=
 =?us-ascii?Q?w8kE86u4pP9UJ2ekXC61qOVH6cAHNz+TR3ancCVgNoaoFcp2jnHmYxAObqdb?=
 =?us-ascii?Q?yRrTi8aZLlcKJGHBuAj/JjB/w/TOLcr88QALEnQ1eaFXwJDab0G95iFSjEO9?=
 =?us-ascii?Q?Yx1HY84XuXLyLFxwbpvBT7dXNR+TrK1Qo0SATyi71VbYJXl88j+FPymuBuON?=
 =?us-ascii?Q?bo+UwnRC0bkne+EkTPUTxHv8gKViwe1CFnnf24Y/aQBtd1q+guJCIcwG9tg8?=
 =?us-ascii?Q?W9xpDv5jetYRB2Wq8qO4Tt/ygxw+3VguYaeR8tydFgpYHGqCFCVsrVRVPkbE?=
 =?us-ascii?Q?rdKYBMGGpw0Uy2KfjS4jRgp4FI01fiOTBf+aYxNnfu2lgtENk1UwI0izRwgu?=
 =?us-ascii?Q?1z4Xw9i1adPRAd1xv3urTEvQVu6hGp9olSQk3pELfWFJEeJXiZd1c6u+T/0x?=
 =?us-ascii?Q?PLvnVqq0OeU79JksxGgA90yuE8BlfdlqVbU9MNX+oR2COGvUVRznN+0p4Mq6?=
 =?us-ascii?Q?kOnEeAldOeg0lWA1250pigKXxwZoToKzbK6iH9lJS36ZpCy5+HXuL98LQ2/0?=
 =?us-ascii?Q?b2vFLd+2gy4WVyJzF9STAdAtGSaXaKXKIsa6VrQI+gbBFh0q/n15YD1oY557?=
 =?us-ascii?Q?6ajmdnIGN2AyBULiGgNZLpGe3uRJCAm26pt8nhlK4uedbeEj0Y8T3fXTjN3z?=
 =?us-ascii?Q?W+0cQLTdklWW6dSWBGQKT2QKSn3xLMeotLvpRPb6Ug+AlMpiJG/fbbB5WPbp?=
 =?us-ascii?Q?9C3Q4/da50fRKz5mCn8pztaw3eFFGqD/B7QmMbpAeqxL8NhXAOafXfx3yoxJ?=
 =?us-ascii?Q?5X5vNlMmqfbDSgAD6pfp69i7cPhRlgIZVnhh6nBWMypyzlAQzhu5aSoA6LXZ?=
 =?us-ascii?Q?ExB7Ts23GcoZAnFNREPFwSz73FWac+zpzuiRnWExAmPr1Ix/tdU0ECAtFg0U?=
 =?us-ascii?Q?cpU4j2ilS/LZ16CfX285F6UYD+s/A4JeoE5Zgsg/KatTsN5MZI7XxMYrtVUx?=
 =?us-ascii?Q?Qd6NWLT22oKv3PCt9lVBtNJXdSKYBSerq62BxSI/nZEMpp4UkV/ZeLMmQOSo?=
 =?us-ascii?Q?7W6HyXuaWFBhIaOly1rpo+sQx8wiJbkwrb12IyD+ew9InJ03WNOJW5Pl2UKq?=
 =?us-ascii?Q?XYYEacNQ7f1gj2GkZQr8UQXrNL9F+Qc1ty2fvRPBIiRZB+/WA7xG++zIZkjn?=
 =?us-ascii?Q?STdPzomBGVkguZEVqp8iMvl8zmTXJJs6Mi0Vk7FcYTYzjZKnMNh76gq2INqm?=
 =?us-ascii?Q?VuKAudn9VAWexKkCqcaxsdvf+H/tK26mROhC+JPRcqmX0XVgs/9xkQKvqvXC?=
 =?us-ascii?Q?Jji49ZaP/PKR+LSakQ3XzS5nTsgT00ea50WRPjjX0if97fEkbAZDa5DpkyKt?=
 =?us-ascii?Q?KlGV+6cNxdxUAVyMMDvoRNFlEfL5r2jrRxjkWCr2hv4bwaR2/U4xYa1HRcJS?=
 =?us-ascii?Q?zO21s1Xc/Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d8e8018-6d47-4e9f-3f2a-08df50fefd41
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:33:41.1460
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UAzrGaNtNPRNEApflU0YXlCr0Vy6rBVsqktrcqmP30ZqJa7zVnS1S6Uq0Wnit8S5VLUi6uLdVeM0FtljdWmglA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9214

On 2026-12-03 at 13:21 +1100, Amit Prasad <amit@modal.com> wrote...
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
> 
> A PMD-sized copy-on-write fault with a short source now fails with
> SIGBUS instead of silently copying out-of-range data.

Acked-by: Alistair Popple <apopple@nvidia.com>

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
