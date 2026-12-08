Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796749248;
	b=NUP2vDPkgOf0JSGAwVrnQpi77bQ1C7i6BbQjdAtp+f42bh4Dz6x3HzBW5wAM4+jUWdxx
	 2QPYHc4BbqXjwqhiMdxBG9dz4qbAXN2+Gzwsxk9t+4n9Bd8lxzxy59lcdXIH0s6upre/o
	 dLi0xQurmyNYJWg3aC7SiPuiKoOms8WYOIVAKPAX4cF5mOSR/fTbWStqVNXzYnDhMJI30
	 SI8jM6bBuImSZfaYESpyvpJcKiyOQIOsX78LlgG5+lO2h1jArMfNCViJxE5IKVciP+DzA
	 ouyJh/2flX+eeKBVKzxEe5ByKC9vF6kQZ41LdrRuPFi29wjkCj2MyyFT6+2jfDL5bSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749248;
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
	bh=Tg0btpxEbAAriNMTFauAZAwrVX7jxSsvYeSZFRWbTcg=;
	b=WtjfX39Wswv1VSJ0Smk7ScG65x2TzT4zu+CnxaY+NZs4wdPzuiyjFivUow9GptDNo9YK
	 asGrzsYGgbPpa38tzP+DZJv2HCj4o9YaAFDFltQKNZRr/FajMKUnMYBG+4Egg2y8Yiqoq
	 OpvmZwtvlNys6kzGH995AOoWiBHbsbVbsimAAEOlpdzyyvoHyzsOKUyi+gg6v1CrYcV4d
	 LbmLaXvGIoOVT/QE/CoCbsRznEga59g4CAYpDg1jHMPE9pqPt6rih8QTbR0R46Brez3vz
	 bPn3ZMKNKY6Bp5wURFms/xdVjQiR+XV1Ey3Kv2B5qGxAKRlKMYnFXrUgbnv9Np9VaKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D0oVVRIQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.22
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013022.outbound.protection.outlook.com [40.107.201.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217ED606A335;
	Tue,  8 Dec 2026 17:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217ED606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D0oVVRIQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ojBZHLRvBmqE6WLifcn2UEQd57aVBqf84o+oGnMNTCuIthW3XQKhwrY/o1CxOJUmjR3QvIOZYHgfR4UCywiZOud8pCrz6ivDEIcwhyjZiix9XOEcmrvcbhHrGch31QOZul2bFViYq8V9AMkXVC2w9Dvj3QLaS/dCWFcStmH9JiLqHouR5NlAPjjqUy02NrgUG/WS72X2i1ojlTog6Z76OHnOY2YJ4Ngm3l7ElE5HLHq/KrsuCP2xn4ta6BJ6yHeolRArEGljPzDTBv/yfAHl+4M+UyV5cRtwOHBtT+rUpxJGnIW5e6GoN3Nvzvkfeq8nGWqysxXXk/i8Odr/XiaKbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tg0btpxEbAAriNMTFauAZAwrVX7jxSsvYeSZFRWbTcg=;
 b=mRo79befZgxl2NIu3J1byj1HPxUMdm82FVnXw1B2fTXSr/sJc5DPgiU6QMZhZnvSMmpMDyoQNXjSI8UZo36IddjvE3gLW+RiIcby8CYcdmSofIvLJWeGRFo1/VlvwoZSSJciJxtdnQGX9viB6VCJuKbNUh5VVaZu2xVcSrCMzXIeVNbCUL17OQa1XOWAv4eVfM5sj4ulxImDuU2Dw70s+lrXKz2TZ7ETqHWfltkd961r9898c8b2A+Io6fabnLwU5K4qB9tXOe43frsd4OlruJLDL3XCEdWvb3ytHOI+hQ6VHOrK1L4otT3ShWTiMEN/qhfBun4E+08/DDITEJlrQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tg0btpxEbAAriNMTFauAZAwrVX7jxSsvYeSZFRWbTcg=;
 b=D0oVVRIQgmzgrtqehrsqreeM5xgDcZ7T/KHYYTu8tti1+Ojrv2iXUwJPGFa4U/jCSKn6pTe9XkhMKg1/GW5AwKridyzcw4BJWj2cm+tBeNjfYP/p2he2I7LBMP9HPhTvkc5HR9gHyf6QpLvFIWE35Mo2WW5K2zXjGqv7LiCbY6PvG/7F7N5LHNWs/GO1sEP2UhH4Joza2PmjfQ8U9xAaFZHlxacfkx3Zi3wjvgff7vXg4NDMnjAln8xKX8gm27q+ilIQtaeICP8tNzNVesFq4T2bEiJSwjZJ8jEzdIeWKeqg9V4ZtbKTmWw4vmb87ZJQe7Hm6lB8Ea1EYmh3YKNKwA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DS6PR12MB460083.namprd12.prod.outlook.com (2603:10b6:8:4d3::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:00:41 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:00:41 +0000
Date: Tue, 8 Dec 2026 18:00:31 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Josh Don <joshdon@google.com>,
	Vineeth Pillai <vineethrp@google.com>,
	Peilin Ye <yepeilin@google.com>, Zhi Wang <zhiw@nvidia.com>,
	Lee Trager <ltrager@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Himadri Chhaya-Shailesh <himadrics@protonmail.com>,
	NchangRoy <royfru44@gmail.com>, bpf@vger.kernel.org,
	sched-ext@lists.linux.dev, nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] dax: Declare inode_dax() in linux/dax.h
Message-ID: <axg3r9ciU6GGj-F9@gpd4>
References: <20261205100518.687948-1-arighi@nvidia.com>
 <20261205100518.687948-2-arighi@nvidia.com>
 <axfGwRV48W3VwOer@infradead.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axfGwRV48W3VwOer@infradead.org>
X-ClientProxiedBy: MI1P293CA0015.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:2::14) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DS6PR12MB460083:EE_
X-MS-Office365-Filtering-Correlation-Id: 866be755-4152-45b6-8302-08df554ccaa0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|5023799004|4143699003|22082099003|18002099003|261028144727099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yaAFWnmyukFJwRfxE9rhktlhHUmqP825Ot/xJeEydLlPM2Q0Vu9FGCL4B1vdNQRpAt0ZZ2baY+/2Ezsl5LiymI30LztzLI2FAs7+Er7ZxNHEW6LDFJ3DvwkMse/JlPO5dg69JU147FK+7NX44iyN6VbGlVR5hFyAU6i7aGswM01uBigmvjyA3E/7B0jDmMJUmf5+6HDX2mLWagTHMkfgj8cQ/abxIDRCq/9lNsSb1g/nMMTq1pQNf1/PfDbD19dxWP0KidT1qUcIEQu0qLB8tMnPtz+pPdoNIvrlAW7KM+KW7nkPmqKQ02Xra2Cb863mS+umrwmtqL7FtCJ4+iiWhPHVKYO28k8M8Bzz8fLXBBC88tBTHSF8Qw2iWYB701gyxYghPvEGgiijn7rXoLp3dJSS1A8lasf/cvs89AKXSR613bvT0+mnmdy8pra3dHZvywwCJLLeCcggPEocdzjl+07QCWeWkqYubY5QjnTHKHaxjtxzj2Eg5bNV2/dE0kfnpHR8zn8yCzBovbOaISvzXE82GqLqXqWLSsQ9BUmr1iAhheNajl5YEQGgtFqdPQMU7aZc2QMJX4wQCZTMHQKdsaLE5yWY9Nd5AeB5DEsAgCu32Bb7WNIg/vhkUJjXMt9I9Coq5coTz3yFNmHVqoi3vWFyCV/tFSYpv9RCnfxt3d4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(5023799004)(4143699003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ovn263mc2l0bjraCEUExCv7jOm91o565gmZ0dudipSD7fY4Yrxos9Nc6J6Bw?=
 =?us-ascii?Q?dDpPgx0CRhMUVKdwxukcTTcsjcYGdgWUIQF3RpPz4ZG3F0dw+FCrFWvc5nGf?=
 =?us-ascii?Q?S0W19KU0JpR+wu+sIF7WsbjN3D/4mjfAbVzPwcjJZXVbaFvLANnFlXF0nQ+u?=
 =?us-ascii?Q?Xn8s1z6D6yZPm2Uy7v89lWeqngNuD2lYUXTkwrBnntXIjSDG/PjQh6TdRIsL?=
 =?us-ascii?Q?29ruiP6PbgA4mvXLoK0R6oLUWnSxXG1nl4WgmRh7ocDQ5NWJgeHsMnGkqAX2?=
 =?us-ascii?Q?liSh+B3NoiDTOR+kGSeot3sjgEc/xfgI+hjwX1Vy70xa0MuwN8ybNiPt5Sje?=
 =?us-ascii?Q?TKmINGiGWWLjxoykzMu517vwjQ4mCTIzsZfgjflX82La6zf4j0XoayWsmxWr?=
 =?us-ascii?Q?I24TRC/Cl9cvLguumCoWtWh4RR07yVVsBG20D7HgnJW4ZDjj7ISVr8ecLkJj?=
 =?us-ascii?Q?ET5pg99iHKXVlp7AmrMAmVMwfnmM9t1UGf/hL3qWyTKpeYhVbIv/GxEPSmHL?=
 =?us-ascii?Q?EgCmmAc1t1LZXHWeRkVB4wfdsUBrJXezebGrKcARTbsNWoW3tqUr3Cu+X7AN?=
 =?us-ascii?Q?8rO8Gw+BEnU8vQrA2rPG/k1srZGEKR2bYpZg+oC4uhHPJ0ej/I2fWkquE87k?=
 =?us-ascii?Q?wWeWfK2VLzAviKvLISTm/6MrjM7t4B6P2kMPWeRM8fhWme4C3c/Gx8QHIz+v?=
 =?us-ascii?Q?8QRn0FL4woHtGt9SwFFcQDr7lVCOWmwfIHYDzEWfrM3UCy/WjhKa5siso7lo?=
 =?us-ascii?Q?0Y5je9Nam1CkK+xX3RLWUbuef9SQDOd2IwqJwCwJdJtBareWse4ehBJYBQBp?=
 =?us-ascii?Q?egnb+AsqGkmu8/Pq9yd+9eT6PQhALTiESNgRMh+pkvmXzkgDMiN5R6OSysil?=
 =?us-ascii?Q?Xp34UXpmz7TOCEBpLnPbv/WD1SCva/IQEB5Ki+GRYxfcczDTGVNTdiK9ucTV?=
 =?us-ascii?Q?opwLFpn/74OTEvGJq/pDkv78czOh9srvnFPiCTmdnwzcwv1EkmL2CEaAmRI5?=
 =?us-ascii?Q?bZ4L8arX9t4ZW7J2ZyODx4W2EnV6Msg98plxFUphw5tXJCfmr8johZQtG4nC?=
 =?us-ascii?Q?w/4lwSBt2Ds3lX9E/bS3takcTjkj67YJNYzuu6A+lu2MMzzJI/lpoh2Rkz+U?=
 =?us-ascii?Q?mGlVeNVC2vM8xDxyn7aXr7nTLJrFNMHVcrMlPshzQxtHsLBqbVQL8t1CAMHl?=
 =?us-ascii?Q?hYP5aD8RMeoSvRv9J/6afEcSuDJMBMwt0xV0Maeo9GwCGWijOc0shQ2ThH5C?=
 =?us-ascii?Q?Ynbg6bujeDlzUjsPw8xgKWwsCiDqPsf6ZQnMJPOehh9rW1P8MX/WbMa5xcGU?=
 =?us-ascii?Q?0i/Oy8xWgCltgYsC2ZrTsThmuSD6KiqATVBLX8dPpvLM2CWgNuw+brIv/dgT?=
 =?us-ascii?Q?8vITyj1Z7PHBatT1WeGX8vYYzDVDCpVkfZUkqKan+eaKRXSKHhRlfexNLX6h?=
 =?us-ascii?Q?58mEowxDfBxMDzufllqBTcdn61F0a44iU2XVK7w+dVSO+4FbKGhHn4Bh/DfL?=
 =?us-ascii?Q?1FbDnS/r5qDdVliYfHz85dCJasR0wNtDSQx7e39XR/yoFYFtQYeN/QICPVix?=
 =?us-ascii?Q?FDQWuHcpivVLe65+TAcc63B6227O+uEqq765xum95mktvhJ3Svv6KemGec1q?=
 =?us-ascii?Q?0WL6LrBKp1INb5pVPcPOglKzHTXZT7HHYqf9NJLk46W71kmpUiO619Kjxd6A?=
 =?us-ascii?Q?pXWw/8hMTMfkM3vKYpfN+kqTDv1H/Vx22DTkGK/IXYKAcpjm?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 866be755-4152-45b6-8302-08df554ccaa0
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:00:41.8406
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: deTxzXQ0Wu6gQP6pyWsgyfmaDM0+uYzqF1umAsbHD6yy/b4zpbGcq7vW8RTrp0DuFXlH8kEocBwJU5fdeYS+NA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB460083

Hi Christoph,

On Tue, Dec 08, 2026 at 12:58:41AM -0800, Christoph Hellwig wrote:
> On Sat, Dec 05, 2026 at 11:03:57AM +0100, Andrea Righi wrote:
> > inode_dax() is exported, but it's declared only in the private header of
> > the dax drivers, so code outside of drivers/dax can't use it to find the
> > dax_device of a device-dax file.
> 
> Yes, and that's very much intentional.  Entities other than the DAX core
> and DAX drivers have absolutely no business looking into it.
> 
> And no, ebpf maps have absolutely no business knowing about DAX
> whatsoever.
> 

Fair enough. Basically what I need is a way for a BPF program in a guest
to access memory shared with the host and device-dax just happens to be
what the guest gets from virtio-pmem / NVDIMM today, but BPF doesn't
really need to know what kind of memory it is.

So, how about dropping this patch and turning bpf_arena_import_dax()
(patch 4/6) into a generic kfunc that maps into the arena the pages
backing a user address of the calling task?

It'd just pin the pages with pin_user_pages_fast(FOLL_LONGTERM), like
io_uring registered buffers or RDMA memory regions do, without any
DAX-specific code: no check on the type of the mapping, no inode_dax() /
dax_alive(), no dax SRCU. GUP decides what can be pinned long term and
the guest just mmaps /dev/daxX.Y from user space and passes the address
to the kfunc.

The only thing that goes away is the dax_alive() check, so unbinding the
device while the pages are imported would behave like with any other
long-term pin of device-dax pages (io_uring, RDMA).

Would that be acceptable?

Thanks,
-Andrea
