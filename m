Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236067;
	b=RiX5DbsB5H1OIKNyrtO5mhgGL+UGfomMmnXXUkOxfF2MKdm+PAKzNvEGGFxznMoXZOp7
	 pcxaj2lmkaOqfvepJbD02w+YfimegCH37uaSgux68C3NXUb/2MJDP+TNzy/sFOCeYi47Z
	 viDgx4lPZ/HnZ0PWJ5WyX2WBh4zJyFRewCv2W7wqfJqFJ44ocoRQ4Qie7Y37S15Lk4E89
	 6tGsm2PP7MrvLV0dDN7TH128Q937DNXjH6KrIH9J7ZV6/2QyGyDswuy+nQVMDzHTGbocE
	 nyTxwMQldT+tj+if3eXq56zrC8ye/rdK9p78t5lK3dlRQ21yGMBbgJ20H7eATUGiFIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236067;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=pTdouLfInZTn/FaNhAiP4HW/lqsGjnrgrppoh1LW8lA=;
	b=Y7hqbjINkH0W+7XJGILv/e+uq8q3a3wlOOz+dls3r8UpSrmN9pS2+fexrfkLfL08ypuq
	 JMMOfvl6pXBeu7GL546wtbhCiWzwNf8OEVsDtWH8NjiYlx2dEguijYq0GGWIPUa7TbNpB
	 /1m+A8RIPZcDUsYUyIDcrgnv+9m8AdMXUqR9lXKJRm8IIEW/Ohm4N/0hOSEHvpCHlNDvQ
	 eaLoPpxS331DKUg/jBtSRYvxAQU1tA0Dx0acBmsd7nUq8Y+myPKBk4yEGsCNkmKP+hM4Y
	 Vy+IXtOFTgTo8RgUO9JHq1yHmsq9CVDnNS8uY30L3QXfl803b6wW5gXQdPsyUG64dYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VUGcvu8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013048.outbound.protection.outlook.com [40.93.196.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B80A606A336;
	Wed,  2 Dec 2026 18:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B80A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VUGcvu8B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AAC/00a3A4oycjcyo99z6h1Wws6q7eN4/ogaalSegBRH66SQoyOJuPWKxTJIkcmy2lpIoMSH65zydwuCS3q853uzQGxFp9fsZ/KLhbRmqT8fPF2GW3wl37wP/cIFW0RM05yPS6EO5CnXIbgdvgLuVgnZudyhpjo0R38+R8oSUmrpuIYazKqxTraok0mKkjlL8P+rurBNAlsk8Oio7jFY1IXG3m+1+Sx2pb6eMRpcpX3YjI328fPFsbl3FkbinSO503FE2q5oBxwgkXbrz7kZMk4qDOYPFa5XV5kOad2BtHMttna0I/VqBpqzo0A2+qgueJeWo7FMYi+l3q9DO/dVYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pTdouLfInZTn/FaNhAiP4HW/lqsGjnrgrppoh1LW8lA=;
 b=ymie6mNljw+bhof5ibfhBekTuhKsMK0kA+8lvJEMqaC60ofTh6ijpzNCG1YV0tVpiSBey5lzxCVLv1I4aZejL3T05G4wJ2ZVXvkwxSZcVo4K2lwGGdwoCQHSYqImsuSWjjAVcll2ZqZ+g+1brqnrdy0Lz6jc5Jq2C7F7xhDCZJHS0cXOnPq0PzQ7sxL65Fs2z9xGiMtqIi9A6ul825rwiktkqZWSeFL580XphQBsyG7LNDmyWblqkLRN9paTsECV3NlDMjH2fHi9F8dd/3lJCzH8eHFPo4thz7plQZM8qmmahUJGgMJNtUOI+jqBwjhwdF6ZzMkLluMEqhGNPXMa9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pTdouLfInZTn/FaNhAiP4HW/lqsGjnrgrppoh1LW8lA=;
 b=VUGcvu8BMSMjAIj4i9DVoa5oLWzeEKy7hRCVUGEeKaClyu0h0ZC2vgZ5l8fmVO/qoDicYAqxTT6Xm5BpcivWJEg0ltfqh+xHy49Msjba5saVmzFpf6UBghGVlgLitge5OArNThXQZqfYjvnLukjd/XKYti3y+qvjlUf2lQGD2KoVmx7KAzQmSOtZ7tcorTtJmjTG5MPqV7xdHMMJlbtZYpzjyXZvmfYF44r81o5wZRA8wQf3k8Hja8sqOUFtzDf0QZRwtNuzDtQxas9HxNS/dWMEkkrb3OnWdlSlvAXyGQGJsZMeGQqKkNNR6E6fixgevlO/r6XaE1DCplXxpPShSw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DM4PR12MB6086.namprd12.prod.outlook.com (2603:10b6:8:b2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:27:38 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 18:27:36 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Josh Don <joshdon@google.com>,
	Vineeth Pillai <vineethrp@google.com>,
	Peilin Ye <yepeilin@google.com>,
	Zhi Wang <zhiw@nvidia.com>,
	Lee Trager <ltrager@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Himadri Chhaya-Shailesh <himadrics@protonmail.com>,
	NchangRoy <royfru44@gmail.com>,
	bpf@vger.kernel.org,
	sched-ext@lists.linux.dev,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/5] bpf: Allow importing device-dax pages into an arena
Date: Wed,  2 Dec 2026 19:23:16 +0100
Message-ID: <20261202182648.2239421-5-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202182648.2239421-1-arighi@nvidia.com>
References: <20261202182648.2239421-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI0P293CA0010.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:44::12) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DM4PR12MB6086:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a81552c-54e0-4e0d-b071-08df50a1f042
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261022075727099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261026121527099003|261022115727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	sXcldz4BfkWNi8B7Zhu+om8WtYtKxl0VuhXIbjNAEo9pFwwLFuTofIxNLr0vxuz1GxbPYQ69Ynl/NjmAwERaJIKIjkoYgZo0ip4oAkWjMsjOMCSW/2Gl1ByazuSm2lcYyt4NZAsN3KCeKdD0Dsrd32wZ/L8Ck6Pg015L6DMz/QJmzuwYIK1Ja415SHzR9WIpF2Jw/3hCw1BnTX7SRXOcawIRfzOa22GtAt9kDkmumz0P3tv93OrWM51R1ZCZ3KU0h+vkF20uF83EZXm6tZ8GalfjurQ4twuyDyFh20FNsGVG5WL1rOi4uBAc/N5ayKpqHVbX0zgBaA4IanA51HSNgcJU/ctGFeb+CW4u/rV/mrbz+qjcsrht8t2ninLcYjkcy/wNzPwuchlIWsWLW6aJHhrN5nVE7IwyA/qtL+LVfoeTene15w9aS+nZaVoZ1LJLoRq39NRuFrkMrmx02J/FJa2C1mFsvSF0sf4CuFaKgAVv1MQObXjlLapmwodVzZ5hjJhqX0/CEWYlsyM1l9w/uOIzM6dUGqIoC0q9Gyn8sv5WWeAWRVg4vsjgdJSeKmJue3JJ1NuqDt+K9KIqEKTBvVreyDvlQjGZ1LlZ87qlmmrAD3OskYTW/L8Ce+b+jLXRaQAw6q/afkatBk/n6m7MMhINcWdtnfg1Vz1nggLulq0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022115727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fpT0zs8AzSLmTfAEIlLo4JmdgGnBurbDTlWqMrC5h3Hg60qhFqEsizB5GOe9?=
 =?us-ascii?Q?a7p1ilLlAhhEl1Nhkn8Bvfwga43jBFlSMDt/Hv8yOErtnKXsfEPXV3jgGNQt?=
 =?us-ascii?Q?MFWCC+G5wHKWjz7ovj+27RbI/RAvbn92rSgdA2djmeiDyScHLAmfscZ72bT0?=
 =?us-ascii?Q?ctzmb0Tap7rhJmpapOT9RbzzuBM+vm6M2frR1c4SyOz59qf6ovcZSd396rNq?=
 =?us-ascii?Q?oScWB/xNn1czGNsd2GJOzOBKua1m4m70lk9gdFRPevBIlcq7vfB+jnHjcnCE?=
 =?us-ascii?Q?m//orfbAuyLtiwId5QPAfz5HYmer6KBJRE7qrtl+VZojwDeM7hPGT2hDktL2?=
 =?us-ascii?Q?VgCb+z6yWO9DvjF1s+Jah68VurpTNUnFUJ90yb/e3o7c2hqroZXuv6JDzEkG?=
 =?us-ascii?Q?PWlEYBcoIX9EU0rklQEtD6j1EWnueREseKI/gNrcuWRCY8q+LyTwxn9N242Y?=
 =?us-ascii?Q?ENHCLwmA/784FMFxkae/oaYzSAEqqbdFcTEUZILkI+p1Sg2cDJ3diZGI6Oa6?=
 =?us-ascii?Q?UUMC5dKGNtwTxQzQw2PAd+F+o3gRa/ZEmgDfrFAGs9mzmM8nAkB0VI7RMs7L?=
 =?us-ascii?Q?rflFIikSgo4/QztIyDvmXfgwujaeGO0SdRQOKZ0f7n1lKbaIh8tIx2wfOrcu?=
 =?us-ascii?Q?p+WCZ/h8vQZaCgPIt9BPGUUGdcwX2kCAJYvPLqgTC43B2lireDrHohNDY23P?=
 =?us-ascii?Q?ZXG9ilOKdBMQMGqJ+sbA11ZriDxB9/yKk531e0WyOkeO1jTKOm8DkNS7IPMB?=
 =?us-ascii?Q?Y1NKRe1gNtEFNH+FtXjSyBKf5/wlLcwhXOvFG38nOKAKiNHDg4hoWU92OUyy?=
 =?us-ascii?Q?itA4iC4ALGRTrMNg4BfIdNgImgwwrydRScknNGs6fUybwYA5fy0z947EyzVx?=
 =?us-ascii?Q?elGtFJh2cOgHzTHzSEA1wRjGBMKIHt7V++OLajUQFgUvzes/NJwkQGMMSf2g?=
 =?us-ascii?Q?eHEzuLVfadXTOLyuNh532FoOd+tefxu7YUqChrZu38TRsWhBibfRR9gDWruW?=
 =?us-ascii?Q?ouIKBMECxhuzEc0vXWNYloh0wPPYs9jmnfohm2CCkk3F7s443WVJpeH6IT00?=
 =?us-ascii?Q?ESOgEExulG62DxZy4AR3sVVjM1+iqnSr+jm+ny0ivCOQLu1WlArQYrkuWn9P?=
 =?us-ascii?Q?MyJznJtt0acnELZNeaGLKiMewLjVu8Pr4Xr600U9NseXVJVR/wSOzWjFK9Iq?=
 =?us-ascii?Q?bl+SiAcEPdxILEXyUL6mzM820ceBspDK2YV5smuPDOBILrPxqD4U3SpHRlmE?=
 =?us-ascii?Q?ud+bfG1e2/u12JPglcwMGo+wGO3gvZp4jTwkN3hA10LYyd5/t+oZwAqCj9N7?=
 =?us-ascii?Q?u1HYaslBosdGS3s3dMk/lJHxijMXU9HUdX+Sa89BDYmSqLyt1UEmWoT5MFiz?=
 =?us-ascii?Q?8Aoh4Px92gOxFJBtljpQkpxR/F3qILVhcrjRt5xvPIdyYjOnDIgV8G8dmn9P?=
 =?us-ascii?Q?6SHLbjkRqxw3d6UcAxkZ333adXtwZ49wrq8K0lVpaucjt2r4n34Qm+RP0LXk?=
 =?us-ascii?Q?mKFBdWxAPgaB6dDW3u2R9pa1yG/IzhJddlvht8KonpgzDv8W0FLm+TYZ3iKf?=
 =?us-ascii?Q?z0TKLpV7qvHasfFs51F9LX5xiO/uu+r1bCFSGjeUQhCq3LSvDFWbQLmCE3Ig?=
 =?us-ascii?Q?4VTkJEbCz6R3bNGGPJNjKnsr4VCwDnXDmp6WJ09MiPD3Wud84QfeEaR58TK4?=
 =?us-ascii?Q?0PyO3pmRKae/34LBpjt7Q4k6uYaBX6WFAioalXtk7Sm5Ojd/?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a81552c-54e0-4e0d-b071-08df50a1f042
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:27:36.2029
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V4vtiLd3ODCbE4YjVR+ADghgbkr2CaaZe5WNJqB0ot6j840072sXp5F5GU0VsSftbBr81ddwUkVjAF79qXNmew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6086

bpf_arena_import_memfd() covers the host side of a host/guest shared
arena: the host imports a memfd and hands the same file to the VMM. The
guest has no such file. The host memory can be exposed to the guest as
a virtio-pmem or NVDIMM device, which the guest turns into a device-dax
device, /dev/daxX.Y.

Add a sleepable kfunc for syscall programs that imports the device-dax
pages mapped at an address of the calling task:

  int bpf_arena_import_dax(void *map, void __arena *addr,
                           u32 page_cnt, u64 src);

The pages are pinned with pin_user_pages(FOLL_LONGTERM) and mapped like
memfd imports. Only a device-dax mapping is accepted, checked under
mmap_lock together with the pin.

A pin doesn't keep the dev_pagemap alive, so the import holds a reference
on it until the pages are released. Unbinding the device blocks until
then: the dax core doesn't notify its users, so the pages can't be
revoked.

To not race with an unbind before it takes that reference, the import
pins the pages under the dax SRCU and checks that the device is alive,
like the device-dax fault path. This needs the dax core built in,
otherwise the kfunc returns -EOPNOTSUPP.

Like bpf_arena_import_memfd(), the kfunc fails in async callbacks and is
marked KF_PERFMON.

This works with QEMU and Firecracker today, without changes to the VMM.
It may be deprecated once a paravirt transport, such as pvsched, can
supply guest pages through bpf_arena_map_ext_pages().

Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 kernel/bpf/arena.c | 139 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 139 insertions(+)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 4c3a28d33546a..5faac67e54095 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -7,7 +7,10 @@
 #include <linux/file.h>
 #include <linux/interval_tree_generic.h>
 #include <linux/irq_work.h>
+#include <linux/magic.h>
 #include <linux/memfd.h>
+#include <linux/dax.h>
+#include <linux/memremap.h>
 #include "linux/filter.h"
 #include <linux/llist.h>
 #include <linux/mman.h>
@@ -1583,6 +1586,102 @@ static int arena_import_memfd(struct bpf_arena *arena, long uaddr, u32 page_cnt,
 	return arena_import_file(arena, uaddr, page_cnt, fd_file(f), off);
 }
 
+/*
+ * A device-dax file maps the inode of its dax_device, which lives on the dax
+ * pseudo filesystem, whatever CONFIG_FS_DAX says (S_DAX is 0 without it).
+ */
+static bool vma_is_devdax(struct vm_area_struct *vma)
+{
+	struct file *file = vma->vm_file;
+
+	return file && file->f_mapping->host->i_sb->s_magic == DAXFS_MAGIC;
+}
+
+static void arena_release_dax_pages(struct page **pages, u32 page_cnt, void *priv)
+{
+	unpin_user_pages_dirty_lock(pages, page_cnt, true);
+	/* After the pins: the memmap of the pages goes away with it */
+	put_dev_pagemap(priv);
+	kvfree(pages);
+}
+
+/*
+ * Import the device-dax pages mapped at [src, src + page_cnt * PAGE_SIZE) in
+ * the calling task. Only device-dax is accepted: other drivers hand out
+ * MEMORY_DEVICE_GENERIC pages too (e.g. Xen grants).
+ */
+static int arena_import_dax(struct bpf_arena *arena, long uaddr, u32 page_cnt, u64 src)
+{
+	struct mm_struct *mm = current->mm;
+	struct dev_pagemap *pgmap = NULL;
+	struct vm_area_struct *vma;
+	long i, pinned = 0;
+	struct page **pages;
+	int ret = -EINVAL;
+	int id;
+
+	/* The dax SRCU, below, can't be reached from here if the dax core is a module */
+	if (!IS_BUILTIN(CONFIG_DAX))
+		return -EOPNOTSUPP;
+	/* Kernel code may run the program without an address space */
+	src = untagged_addr(src);
+	if (!mm || (src & ~PAGE_MASK))
+		return -EINVAL;
+
+	pages = kvmalloc_array(page_cnt, sizeof(*pages), GFP_KERNEL_ACCOUNT);
+	if (!pages)
+		return -ENOMEM;
+
+	mmap_read_lock(mm);
+	/*
+	 * A pin doesn't keep the memmap of device pages: an unbind can free it
+	 * until a dev_pagemap reference is held. It kills the dax device first,
+	 * then waits for the readers of the dax SRCU: the memmap stays if the
+	 * device is alive here, as in the fault path. Pages that are mapped
+	 * already are pinned without a fault, so check it here too.
+	 */
+	id = dax_read_lock();
+	vma = vma_lookup(mm, src);
+	if (!vma || !vma_is_devdax(vma) ||
+	    ((unsigned long)page_cnt << PAGE_SHIFT) > vma->vm_end - src)
+		goto out_unlock;
+	if (!dax_alive(inode_dax(vma->vm_file->f_mapping->host))) {
+		ret = -ENXIO;
+		goto out_unlock;
+	}
+	pinned = pin_user_pages(src, page_cnt, FOLL_WRITE | FOLL_LONGTERM, pages);
+	if (pinned < 0)
+		ret = pinned;
+	else if (pinned == page_cnt && is_zone_device_page(pages[0]))
+		pgmap = get_dev_pagemap(page_to_pfn(pages[0]));
+	if (pgmap && pgmap->type == MEMORY_DEVICE_GENERIC) {
+		ret = 0;
+		/* All of the pages are on the device of the mapping */
+		for (i = 1; i < pinned; i++)
+			if (!is_zone_device_page(pages[i]) || page_pgmap(pages[i]) != pgmap)
+				ret = -EINVAL;
+	}
+	/* Still under the lock: there may be no dev_pagemap reference */
+	if (ret && pinned > 0) {
+		unpin_user_pages(pages, pinned);
+		pinned = 0;
+	}
+out_unlock:
+	dax_read_unlock(id);
+	mmap_read_unlock(mm);
+
+	if (!ret)
+		ret = arena_map_ext_pages(arena, uaddr, pages, page_cnt, arena_release_dax_pages,
+					  pgmap);
+	if (ret) {
+		if (pinned > 0)
+			unpin_user_pages(pages, pinned);
+		put_dev_pagemap(pgmap);
+		kvfree(pages);
+	}
+	return ret;
+}
+
 static void arena_free_worker(struct work_struct *work)
 {
 	struct bpf_arena *arena = container_of(work, struct bpf_arena, free_work);
@@ -1810,6 +1909,45 @@ __bpf_kfunc int bpf_arena_import_memfd(void *p__map, void *addr__ign, u32 page_c
 		return -EINVAL;
 	return arena_import_memfd(arena, (long)addr__ign, page_cnt, fd, off);
 }
+
+/**
+ * bpf_arena_import_dax - map device-dax pages of the calling task into an arena
+ * @p__map: the arena
+ * @addr__ign: page-aligned arena address where the pages are mapped
+ * @page_cnt: number of pages to import
+ * @src: page-aligned address of a writable device-dax mapping in the calling task
+ *
+ * Pin the pages backing @src and map them at @addr__ign, like
+ * bpf_arena_import_memfd() does with the pages of a file. The whole range must
+ * be in one mapping of a device-dax device, e.g. the /dev/daxX.Y that a guest
+ * gets from a virtio-pmem or NVDIMM device backed by host memory, which the
+ * host imports by file. User space keeps accessing the pages through @src.
+ *
+ * Imported pages keep the device in use: unbinding or removing it blocks until
+ * the arena releases them, for as long as a map fd or a bpffs pin keeps the
+ * arena alive.
+ *
+ * BPF programs have no machine check recovery: on a real NVDIMM, the supplier
+ * has to keep bad pages out of the arena.
+ *
+ * The kfunc uses the address space of the current task, so it fails in async
+ * callbacks, which may run in another one.
+ *
+ * Return: 0 on success, -EPERM in an async callback, -EOPNOTSUPP if the dax core
+ * is a module, negative error code otherwise.
+ */
+__bpf_kfunc int bpf_arena_import_dax(void *p__map, void *addr__ign, u32 page_cnt, u64 src)
+{
+	struct bpf_map *map = p__map;
+	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
+
+	/* Only the task that runs the program can import pages */
+	if (bpf_in_async_cb())
+		return -EPERM;
+	if (map->map_type != BPF_MAP_TYPE_ARENA || !page_cnt || page_cnt > map->max_entries)
+		return -EINVAL;
+	return arena_import_dax(arena, (long)addr__ign, page_cnt, src);
+}
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(arena_kfuncs)
@@ -1826,6 +1964,7 @@ static const struct btf_kfunc_id_set common_kfunc_set = {
 
 BTF_KFUNCS_START(arena_syscall_kfuncs)
 BTF_ID_FLAGS(func, bpf_arena_import_memfd, KF_ARENA_ARG2 | KF_SLEEPABLE | KF_PERFMON)
+BTF_ID_FLAGS(func, bpf_arena_import_dax, KF_ARENA_ARG2 | KF_SLEEPABLE | KF_PERFMON)
 BTF_KFUNCS_END(arena_syscall_kfuncs)
 
 static const struct btf_kfunc_id_set syscall_kfunc_set = {
-- 
2.56.1

