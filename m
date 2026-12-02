Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236065;
	b=j+S6xKWwxleJOa5OXKG2IKEaxyXHeecmf+MFn+8m+2qsF5tkQtlktIi1qHzV7okoTUym
	 J54FEshLqYHscY0fJzDLxnbs7P1bV2meWmJyscHt8YBLtBTOt0AufSjoUrHw8bkCfWWcS
	 fCACgTmHVjx4/Ptk/1UehNH6YmmgYcvsUXb8TqJs6H84FDBLY80kIz1h39rnYqFIRQdzF
	 EVKR139CXTckliAO9LA0CNAlrb265ezwn1e9q/fsaFhEJRj5hbMGGuImKj1jObw9HO8Zl
	 901GdHMafrWawis9a5HpwwWE4pvgTv7/H2qoO4enY2logS03aguvPcxCeZ7ji99MTuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236065;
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
	bh=XD1dYdR4e81EU9LbYqKDLywK7vdfL4JzjDfrD5+44Ec=;
	b=ptYHzbYOLhYT/aPYAyN0P023h6UY0mqhEhOAAFvhBXYuaRijR/4VQHFuuJ448IXxVDAi
	 HyV+52II7U2SQ+UKmyrEf9EKZN6nH5ThoJCi+PediXXk9gjVEuQEUFixR8XrFRKI2s10O
	 PXxV7CcTL8CxiqHLzccAtJ49LL2L2AuWmJLjKazRb1D3pkKZBkGitNugPk758uyY9mkCU
	 LIhBBHfHc1pJGZEuGCb8H/VZfdYJrMe786dIEhR4Sn1SLw+kPmz1mgZ/k+o7Tvj9Hl2LX
	 pNtEhGHd3m/nnHWiH/Ve3ZdDn9LwZLTscd3+sTG0CqeKOoiSIM1yfNU9UpFZwBIe5dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z25sTziz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013048.outbound.protection.outlook.com [40.93.196.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9ECF606A6B3;
	Wed,  2 Dec 2026 18:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9ECF606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z25sTziz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GjlZpzMyvVCBJzmMWpfOfG49gJ0eTBBwjfbXAjMVdoJcDq43GOJ5hLH/wwZh6aPSI/ebZ3STJzDkEPIiINEwHzptsALmMbdqyvcD/zPyuoxX8Muy5V8XoFxR9psolH7qjO553hecSzitPQKGOVbaG/8ftHtr/otkLSkDlBJQn2rp2zc/3r4/R1rFic1AlcZn6Bk7Kj9DSiIDylgP0XCWTAXU6Sw8ZT9MbuDLIgyRws1c+SVCPzXrPCvcxXqsyX3jCcqGeuKtujmA9o2WsN8VIDrr/cikXRlRqr85LNdleyHvDmnTYbliU4j1Iz6/kzPXqs9gLCeoGNlr2GME5j7GbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XD1dYdR4e81EU9LbYqKDLywK7vdfL4JzjDfrD5+44Ec=;
 b=ZoohWwpE39lM4sXhx4L4PQUsUNhS6n4LY3s4m3QFqk3BptHiNiGbdSMFDMDx/40pc8+697RiAyVXgASSA74hMPHMdxO5qloWmVaeAuVhZ4UansaQrZJvUP0rocb64zdjM6uisRZbXE8dhbqul5kK7lNrW/zeWfVqEKT5MBli5vsXJlKKbWA/jy5gmh/HNNZsNe1iuC1hNvCtXO0g8+BN57FC8b+XRApFIjm8FJB0Dp4+kLL38/y0PiDzJOhNNL5zBnPBF2HSlM+8nuqMRVNPyl0bOKojjys/VbQvnFxN87Z9h/+OzzQXDktATql93NRMfYlGer4y0Pyg6BpNknmsMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XD1dYdR4e81EU9LbYqKDLywK7vdfL4JzjDfrD5+44Ec=;
 b=Z25sTzizQGxnXZ/5xOPc6aV+uELruIRb1vv0179ucCBxMtcvlf6yY0gsHPnSexONMgfk3NcA4WhI6qiC91M/wxrnZkzsrBeE6PMern7XhNb7eCsGWoT1z3r37cY9Xnt4NdH8DfmFj4huGZFvE4OaNnOEH4Io7RAdszXJDJDtpl/Y4ETQ7IFDJOrNZ0pB1xVfHW2hX7ofX6XA6ACf3VNgPzvNTss3cSDNxpYoSxvX6SSC/lXEAso7MmZZFSj+e8Gs3pVM38dDMtUd6MXCztyWw6cSYot0Xkym9GP8SLFd+RfQvceurPnyxCzo5xmIG3cChgbAqCozihwPiv1CvpzwZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DM4PR12MB6086.namprd12.prod.outlook.com (2603:10b6:8:b2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:27:21 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 18:27:20 +0000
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
Subject: [PATCH 2/5] bpf: Allow importing memfd pages into an arena
Date: Wed,  2 Dec 2026 19:23:14 +0100
Message-ID: <20261202182648.2239421-3-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202182648.2239421-1-arighi@nvidia.com>
References: <20261202182648.2239421-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1PEPF00000D63.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::495) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 22c74236-f4f1-4222-eba7-08df50a1e6ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|5023799004|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261022113327099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	fZ7BKGkL1cujc9LguyFGcTXR7wXSvadxm3sbHgF7VaD2QaJeyTtsWrSy/YU1iq0Z74xN2f/87091Y8wsEiPcI6EeZtIhTplUyumScxPnVo0mfafPqldZTpKe4yEpMe+SB5Oh34aXfOOzwUeSG7ZqNilKWsl/oSQWaquKU6u7+oBpXBwPXBZ9aAllv79GYCvCGpmSONDk7Cat9YdGZw5wfbXgWE5EeDaaZsmui9o6ty3rM3KQ45muNU9L+cJ9wz8sTqRQ5RYByfodKTUpWvVdg8mIsNtrRF7PFEgqkfSPxpqwaWZq2aQ9GQ1kCGPvBg7cIsGxFZSl3lCymsg0owep5XEtfEKk2ZjQ29uD0musALEVqNuLYEC4b2FAIj8l0MbAE5XRxpnS/O56v2ItgCBlWNYBgZFtzD0Q4ZclZDH/laRPnSnhU5MllTjd/t6/4T3P9u8gOb4qjvttnZnEZ7qe4FF3H6E04C4wQNTegNYN1AXp69D1Xd069dlme5x4JLfH3mgMauELywnjaVzRQZ2Lmlb77EzeFh5h+GLRuRA07ihpUKzjbq3p+TX2uK/SGGCWBzcRej9JyDyA/XqZB1gbYVGK4DrDyLyJwsp2ven+tmdMLAUuPvT98Pbp6Q7ICi57UXK01NSi4Iwg1CaOMZ79nPFwi09o2rgM79Hvj03G+R8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261022113327099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/1EdH2QU1Y7ssZgcQokBpQUxYf96J4wANIPyMpjk8npuQikb8QomX/6FXLzA?=
 =?us-ascii?Q?1WyCQDQ+gYa4mntNtDs0ygvi/Z81zR/UqP3aBkn2QXzmjhfvFKuAFBR98x4t?=
 =?us-ascii?Q?yf30yqShHVyzZVB9Sg3dlsPDOK+Ka4oj46TrZ8S0DkITnE4F93UmQmK3ZTI/?=
 =?us-ascii?Q?2h++Ti3hnK9PfHQKhFStCh57VDrW/erGodwJj01Rw06jiiNY3QlqgbwYCYRI?=
 =?us-ascii?Q?Wqtn/MOXtywRgMvuUBW/55NdMk6E3wQik8Y/We/ej978js3TMX0LK8LiO92L?=
 =?us-ascii?Q?nYdJ7tw3TScdVSW0j12KHHSYkTaDpqHv+YTv3gDsaJSPCwY9qwbbFHCxrpp7?=
 =?us-ascii?Q?ygw0/jqHv/hmU3rhwxMNDt0QGFibgVfq/iY2UajTUvtjKOyd/u5fYgqyk3mE?=
 =?us-ascii?Q?cnUtLlKpFkq7KxIJwavglxF6qUCi0fSdlRexPTb2gFhLoiI2gSjXPUHgfCQT?=
 =?us-ascii?Q?M011urCh5FeQn60fXGScBs/I34mDvvOhb/8+38C3AAyXhtKIyNEPRsGySf7h?=
 =?us-ascii?Q?6ECftyE5h+9Ie2udYMeiWXBs4foLVhhad4nmKGCiElSNv6CrpSnZHEyP/ini?=
 =?us-ascii?Q?ENAymb0rwo/wzV0utEwpBvZclCnXtlXY69Q6khPGzVfpD5iD6NxjDLMMkZ6N?=
 =?us-ascii?Q?et+qq1fMczXlVf3to3QkdRr3Dh6PQidWZypejEPBdjo+fcb3V/LIO9JDRdiV?=
 =?us-ascii?Q?bHTeV1db9dDd+jTtYNIuUaABHJJvch+Fs8zrluR/gzopeV/s9tyj46e1wn7v?=
 =?us-ascii?Q?35vfG1gfKcVUaewkB/NZ3OYA5mKoM/hTu2UrdYbHqfpLdx203BMa9Z2Y0mVp?=
 =?us-ascii?Q?ubbbTNjm9FMisQgandgnDT/Aopf7q3LyWPVekxyN5Z/H2znMbOnQTskMhHZ7?=
 =?us-ascii?Q?UQlEpoDkELpuTxIoQg/ac/EfG49IOdYkMJp5fBv5QKwN51CD0D8ov6tYguY4?=
 =?us-ascii?Q?8KpScga5o7okxKDg6WRP/405yokxmYezX3aTUaDXwQr7dDGK4rS79m2jQnFC?=
 =?us-ascii?Q?C3TeBZUFid6DjEyRlH0eTjNZ13D5xMj84MFT9QrerNC4SpyY2SMUxk4iTAht?=
 =?us-ascii?Q?r8dr6YFs3MjYKbV0AfuhLklSRe2o/fPKcMDrOIV+BAZKCGHEW3W0m7PxycZp?=
 =?us-ascii?Q?uDoh2hcf0jXtHTv268iPL6J60EGJe2zNWxwQxHUi8IOsMbs7qMnfLjFBh+oh?=
 =?us-ascii?Q?9yYbbHGtEb2eWkibKq427wE2RXCMld2MqPkqsGAGjHVOVtiHnSnHNgthAnI/?=
 =?us-ascii?Q?RVYN7Rkef7AVoKKlU2ZYUGUUeobI/ZJNLvdnYTir22wuoQlb6bZ7lgAbFg9x?=
 =?us-ascii?Q?GUYw4qvzKJyr5Fb5FajCr7Rc1bs9azUyVwz8gVboq96Ag05h4bwyyKJmMXfz?=
 =?us-ascii?Q?mda8LAJVFdfkwHDRRBboF60uhXnitvCdaX0iv9JCogKj+212bbawzZhK2zWz?=
 =?us-ascii?Q?S//nxb8Rhs9DN7g4fNNM4Jlj2deAzj5K6so66SQyWwouawO9uvOYJNso+MTO?=
 =?us-ascii?Q?oSiH9j582XN7c2sqV8gm5jYEXo1z+dz6MzOYip181YLcXxWn0wm/kCifvq3d?=
 =?us-ascii?Q?dk4G7C2Fj2Sv3e9Ebv8K5TRaaXH8WJFePxyLI0dXjvJ/ywe7fmpn/EXwrMS8?=
 =?us-ascii?Q?bmd4hw4VtTYNiFt2aT/nGiVZfVWkJvAFu7NDn+NOqQyf7fqi1eG4HFI9UIpQ?=
 =?us-ascii?Q?uLbz8zLyRf+fFsmUzpdZcmVgm0JTaZbjxsVoh58XYcNsyIvo?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22c74236-f4f1-4222-eba7-08df50a1e6ec
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:27:20.6475
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wsBq12YtsYwKFusQh8LKrCXaV2Wyq5KSyBPzuQPXRl6lYWN9yZzq3GJWqKzTv9alZpGcXLwZ83KqUA59nW/nwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6086

An arena can only map pages it allocated itself, so its memory can be
shared only with the BPF programs and the user space that map the arena.

Teach the arena to map pages that it didn't allocate and add a sleepable
kfunc for syscall programs that imports the pages of a memfd, or of any
file on tmpfs or hugetlbfs:

  int bpf_arena_import_memfd(void *map, void __arena *addr,
                             u32 page_cnt, int fd, u64 off);

The folios are pinned with memfd_pin_folios(), like udmabuf does, and
mapped at addr. Whatever maps the file then sees the same pages as the
BPF programs, for example a VMM that maps it into a guest.

Each import is kept in an interval tree with its pages, which belong to
the file, not to the arena:
 - bpf_arena_free_pages() over any of them releases the whole import:
   the pages are unmapped and unpinned, the data stays in the file,
 - they are released when the arena is destroyed,
 - they are not counted in the arena memory usage,
 - the arena mapping raises SIGBUS on them (SIGSEGV with
   BPF_F_SEGV_ON_FAULT): user space accesses them by mapping the file.

The arena gives the pages back through a release callback of the
import, which unpins them and drops the file here, so that other
suppliers can import pages the same way.

The file must be open for reading and writing and the LSMs must allow a
shared mapping of it. It must not be append-only or sealed against
writes.

F_SEAL_SHRINK is not required, unlike udmabuf: a file on tmpfs, such as
a VMM memory backend, can't be sealed. If the supplier shrinks the file
or punches a hole in the imported range, the arena keeps the pages it
pinned, which are no longer the file's.

While its pages are imported, the file can't be executed, as when it's
open for writing.

The pins aren't charged to locked_vm: like the rest of BPF memory, the
pages are accounted to a memory cgroup, the one of the supplier that
allocated them (hugetlbfs pages come from the hugetlb pool). Pinning
keeps them from being swapped out until the arena releases them. The
pages of any holes in the range are allocated by the import, as a write
to the file would, charged to the memory cgroup of the current task,
and stay in the file after the release.

Like the other arena kfuncs, it's marked KF_PERFMON: only a program
with CAP_BPF and CAP_PERFMON, or a BPF token that grants them, can
import pages.

The kfunc looks up the fd in the current task, so it fails in async
callbacks: a bpf_task_work one would look it up in another task.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 kernel/bpf/arena.c | 372 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 361 insertions(+), 11 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 1c118f3da5a4b..019261fb190d4 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -4,7 +4,10 @@
 #include <linux/btf.h>
 #include <linux/cacheflush.h>
 #include <linux/err.h>
+#include <linux/file.h>
+#include <linux/interval_tree_generic.h>
 #include <linux/irq_work.h>
+#include <linux/memfd.h>
 #include "linux/filter.h"
 #include <linux/llist.h>
 #include <linux/mman.h>
@@ -14,6 +17,7 @@
 #include <linux/printk.h>
 #include <linux/ratelimit.h>
 #include <linux/rbtree_latch.h>
+#include <linux/security.h>
 #include <asm/tlbflush.h>
 #include "range_tree.h"
 
@@ -64,7 +68,9 @@ struct bpf_arena {
 	struct vm_struct *kern_vm;
 	struct page *scratch_page;
 	struct range_tree rt;
-	/* protects rt and nr_pages */
+	/* pages the arena didn't allocate, see struct arena_import */
+	struct rb_root_cached imports;
+	/* protects rt, imports and nr_pages */
 	rqspinlock_t spinlock;
 	/* number of pages currently populated in the arena */
 	u64 nr_pages;
@@ -114,6 +120,29 @@ struct arena_free_span {
 	u32 page_cnt;
 };
 
+/*
+ * Pages mapped by one import, which belong to its supplier. They are released
+ * together, when the arena frees any of them or is destroyed.
+ */
+struct arena_import {
+	struct rb_node rb;
+	long subtree_last;
+	/* on a list while being released */
+	struct list_head head;
+	struct page **pages;
+	/* gives the pages back to the supplier once they are unmapped */
+	void (*release)(struct page **pages, u32 page_cnt, void *priv);
+	void *priv;
+	long pgoff;
+	long page_cnt;
+	u32 uaddr;	/* lower 32 bits of the user address */
+};
+
+#define IMPORT_START(imp)	((imp)->pgoff)
+#define IMPORT_LAST(imp)	((imp)->pgoff + (imp)->page_cnt - 1)
+INTERVAL_TREE_DEFINE(struct arena_import, rb, long, subtree_last, IMPORT_START, IMPORT_LAST,
+		     static inline __maybe_unused, arena_import_it)
+
 u64 bpf_arena_get_kern_vm_start(struct bpf_arena *arena)
 {
 	return arena ? (u64) (long) arena->kern_vm->addr + GUARD_SZ / 2 : 0;
@@ -210,6 +239,8 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
 struct apply_range_data {
 	struct bpf_arena *arena;
 	struct llist_head *pages;
+	/* imported pages, they can't be linked through pcp_llist */
+	struct page **ext_pages;
 	int i;
 	bool can_flush;	/* the caller can flush TLB of all cpus after it drops the lock */
 	bool flush;
@@ -223,17 +254,21 @@ struct clear_range_data {
 static int apply_range_set_cb(pte_t *pte, unsigned long addr, void *data)
 {
 	struct apply_range_data *d = data;
-	struct llist_node *node;
+	struct llist_node *node = NULL;
 	struct page *page;
 	pte_t pteval;
 
 	if (!data)
 		return 0;
 
-	node = READ_ONCE(d->pages->first);
-	if (WARN_ON_ONCE(!node))
-		return -EINVAL;
-	page = llist_entry(node, struct page, pcp_llist);
+	if (d->ext_pages) {
+		page = d->ext_pages[d->i];
+	} else {
+		node = READ_ONCE(d->pages->first);
+		if (WARN_ON_ONCE(!node))
+			return -EINVAL;
+		page = llist_entry(node, struct page, pcp_llist);
+	}
 	/* paranoia, similar to vmap_pages_pte_range() */
 	if (WARN_ON_ONCE(!pfn_valid(page_to_pfn(page))))
 		return -EINVAL;
@@ -272,8 +307,11 @@ static int apply_range_set_cb(pte_t *pte, unsigned long addr, void *data)
 		return -EBUSY;
 	set_pte_at(&init_mm, addr, pte, pteval);
 #endif
-	WARN_ON_ONCE(llist_del_first(d->pages) != node);
 	d->i++;
+	/* Imported pages are accounted to their supplier */
+	if (!node)
+		return 0;
+	WARN_ON_ONCE(llist_del_first(d->pages) != node);
 	WRITE_ONCE(d->arena->nr_pages, d->arena->nr_pages + 1);
 	return 0;
 }
@@ -332,6 +370,43 @@ static int apply_range_set_scratch_cb(pte_t *pte, unsigned long addr, void *data
 	return 0;
 }
 
+static int apply_range_clear_ext_cb(pte_t *pte, unsigned long addr, void *data)
+{
+	ptep_get_and_clear(&init_mm, addr, pte);
+	return 0;
+}
+
+/* Under arena->spinlock, or when nothing else can use the arena anymore */
+static struct arena_import *arena_find_import(struct bpf_arena *arena, long pgoff)
+{
+	return arena_import_it_iter_first(&arena->imports, pgoff, pgoff);
+}
+
+static u64 arena_import_kaddr(struct bpf_arena *arena, struct arena_import *imp)
+{
+	return bpf_arena_get_kern_vm_start(arena) + imp->uaddr;
+}
+
+/* Like arena_find_import(), the caller flushes the TLB after */
+static void arena_unmap_import(struct bpf_arena *arena, struct arena_import *imp)
+{
+	apply_to_existing_page_range(&init_mm, arena_import_kaddr(arena, imp),
+				     imp->page_cnt << PAGE_SHIFT, apply_range_clear_ext_cb, NULL);
+}
+
+static void arena_flush_import(struct bpf_arena *arena, struct arena_import *imp)
+{
+	u64 kaddr = arena_import_kaddr(arena, imp);
+
+	flush_tlb_kernel_range(kaddr, kaddr + (imp->page_cnt << PAGE_SHIFT));
+}
+
+static void arena_release_import(struct arena_import *imp)
+{
+	imp->release(imp->pages, imp->page_cnt, imp->priv);
+	kfree(imp);
+}
+
 static int populate_pgtable_except_pte(struct bpf_arena *arena)
 {
 	/* Populate intermediates for the recovery range (4 GiB + upper half-guard). */
@@ -383,6 +458,7 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 		arena->user_vm_end = arena->user_vm_start + vm_range;
 
 	INIT_LIST_HEAD(&arena->vma_list);
+	arena->imports = RB_ROOT_CACHED;
 	init_llist_head(&arena->free_spans);
 	init_irq_work(&arena->free_irq, arena_free_irq);
 	INIT_WORK(&arena->free_work, arena_free_worker);
@@ -451,6 +527,15 @@ static void arena_map_destroy(struct work_struct *work)
 {
 	struct bpf_arena *arena = container_of(to_rcu_work(work), struct bpf_arena,
 					     destroy_work);
+	struct arena_import *imp;
+
+	/* Imported pages go back to their supplier */
+	while ((imp = arena_import_it_iter_first(&arena->imports, 0, LONG_MAX))) {
+		arena_import_it_remove(imp, &arena->imports);
+		arena_unmap_import(arena, imp);
+		arena_flush_import(arena, imp);
+		arena_release_import(imp);
+	}
 
 	/*
 	 * free_vm_area() calls remove_vm_area() that calls free_unmap_vmap_area().
@@ -577,7 +662,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	struct mem_cgroup *new_memcg, *old_memcg;
 	LLIST_HEAD(pages);
 	struct page *page, *new_page = NULL;
-	struct apply_range_data data;
+	struct apply_range_data data = {};
 	vm_fault_t fault_ret;
 	long kbase, kaddr;
 	unsigned long flags;
@@ -613,6 +698,15 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 
 	page = vmalloc_to_page((void *)kaddr);
 	if (page) {
+		/*
+		 * Not the arena's: user space maps the file or the device the
+		 * pages come from
+		 */
+		if (arena_find_import(arena, vmf->pgoff)) {
+			fault_ret = (arena->map.map_flags & BPF_F_SEGV_ON_FAULT)
+				    ? VM_FAULT_SIGSEGV : VM_FAULT_SIGBUS;
+			goto out_err_locked;
+		}
 		if (page == arena->scratch_page) {
 			/* BPF triggered scratch here; don't lazy-alloc over it */
 			fault_ret = (arena->map.map_flags & BPF_F_SEGV_ON_FAULT)
@@ -861,7 +955,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	long page_cnt_max = (arena->user_vm_end - arena->user_vm_start) >> PAGE_SHIFT;
 	u64 kern_vm_start = bpf_arena_get_kern_vm_start(arena);
 	struct mem_cgroup *new_memcg, *old_memcg;
-	struct apply_range_data data;
+	struct apply_range_data data = {};
 	LLIST_HEAD(pages);
 	long mapped = 0;
 	unsigned long flags;
@@ -1019,9 +1113,12 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	u64 full_uaddr = clear_lo32(arena->user_vm_start) + uaddr;
 	long kaddr = bpf_arena_get_kern_vm_start(arena) + uaddr;
 	long pgoff = compute_pgoff(arena, uaddr);
+	long first = pgoff, last = pgoff + page_cnt - 1;
+	struct arena_import *imp, *tmp;
 	struct clear_range_data cdata;
 	struct llist_node *pos, *t;
 	LLIST_HEAD(free_pages);
+	LIST_HEAD(imports);
 	unsigned long flags;
 	struct page *page;
 	int ret;
@@ -1042,6 +1139,15 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 		return 0;
 	}
 
+	/* Imports are released whole, also the ones that are only partly in the range */
+	while ((imp = arena_import_it_iter_first(&arena->imports, pgoff, pgoff + page_cnt - 1))) {
+		first = min(first, IMPORT_START(imp));
+		last = max(last, IMPORT_LAST(imp));
+		arena_import_it_remove(imp, &arena->imports);
+		arena_unmap_import(arena, imp);
+		list_add(&imp->head, &imports);
+	}
+
 	cdata.arena = arena;
 	cdata.free_pages = &free_pages;
 	/* clear ptes and collect struct pages */
@@ -1059,6 +1165,8 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 
 	/* ensure no stale TLB entries */
 	flush_tlb_kernel_range(kaddr, kaddr + (page_cnt * PAGE_SIZE));
+	list_for_each_entry(imp, &imports, head)
+		arena_flush_import(arena, imp);
 
 	if (page_cnt > 1)
 		/* bulk zap if multiple pages being freed */
@@ -1079,8 +1187,15 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	/* The callers hold no other rqspinlock, so this one can only time out */
 	while (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
 		cond_resched();
-	range_tree_set(&arena->rt, pgoff, page_cnt);
+	/*
+	 * The range and the imports it overlaps are contiguous: set them at once,
+	 * so that the imports need no more range tree nodes than the range alone
+	 */
+	range_tree_set(&arena->rt, first, last - first + 1);
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+
+	list_for_each_entry_safe(imp, tmp, &imports, head)
+		arena_release_import(imp);
 	return 0;
 }
 
@@ -1281,6 +1396,187 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
 	return ret;
 }
 
+/*
+ * Map @page_cnt pages that the arena didn't allocate at @uaddr, which must be
+ * free. On success the arena keeps @pages until it calls @release, from
+ * process context, see struct arena_import.
+ */
+static int arena_map_ext_pages(struct bpf_arena *arena, long uaddr, struct page **pages,
+			       long page_cnt,
+			       void (*release)(struct page **pages, u32 page_cnt, void *priv),
+			       void *priv)
+{
+	/* The first mmap() may be setting the user range: a non-zero start is final */
+	u64 user_vm_start = READ_ONCE(arena->user_vm_start);
+	struct apply_range_data data = {
+		.arena = arena,
+		.ext_pages = pages,
+		.can_flush = true,
+	};
+	struct mem_cgroup *new_memcg, *old_memcg;
+	long page_cnt_max, pgoff, kaddr;
+	struct arena_import *imp;
+	unsigned long flags;
+	int ret;
+
+	if (!user_vm_start)
+		return -EINVAL;
+	page_cnt_max = ((long)READ_ONCE(arena->user_vm_end) - (long)user_vm_start) >> PAGE_SHIFT;
+	if (!uaddr || (uaddr & ~PAGE_MASK) || page_cnt > page_cnt_max)
+		return -EINVAL;
+	pgoff = (u32)(uaddr - (u32)user_vm_start) >> PAGE_SHIFT;
+	if (pgoff > page_cnt_max - page_cnt)
+		return -EINVAL;
+	kaddr = bpf_arena_get_kern_vm_start(arena) + (u32)uaddr;
+
+	imp = kmalloc_obj(*imp, GFP_KERNEL_ACCOUNT);
+	if (!imp)
+		return -ENOMEM;
+	imp->pages = pages;
+	imp->release = release;
+	imp->priv = priv;
+	imp->pgoff = pgoff;
+	imp->page_cnt = page_cnt;
+	imp->uaddr = (u32)uaddr;
+
+	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
+	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags)) {
+		ret = -EBUSY;
+		goto out;
+	}
+	ret = is_range_tree_set(&arena->rt, pgoff, page_cnt) ? -EBUSY :
+	      range_tree_clear(&arena->rt, pgoff, page_cnt);
+	if (!ret) {
+		/* The page tables are there, and a free range has at most the scratch page */
+		WARN_ON_ONCE(apply_to_page_range(&init_mm, kaddr, page_cnt << PAGE_SHIFT,
+						 apply_range_set_cb, &data));
+		flush_vmap_cache(kaddr, page_cnt << PAGE_SHIFT);
+		arena_import_it_insert(imp, &arena->imports);
+	}
+	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	if (data.flush)
+		flush_tlb_kernel_range(kaddr, kaddr + (page_cnt << PAGE_SHIFT));
+out:
+	bpf_map_memcg_exit(old_memcg, new_memcg);
+	if (ret)
+		kfree(imp);
+	return ret;
+}
+
+static void arena_release_file_pages(struct page **pages, u32 page_cnt, void *priv)
+{
+	struct file *file = priv;
+
+	/* BPF programs write through the kernel mapping, which doesn't track dirty */
+	unpin_user_pages_dirty_lock(pages, page_cnt, true);
+	kvfree(pages);
+	put_write_access(file_inode(file));
+	fput(file);
+}
+
+/*
+ * Import the pages of a memfd or of a file on tmpfs or hugetlbfs. Every file
+ * there has seals: one that isn't a memfd reports F_SEAL_SEAL alone. Other
+ * files have none and can't be imported.
+ */
+static int arena_import_file(struct bpf_arena *arena, long uaddr, u32 page_cnt,
+			     struct file *file, u64 off)
+{
+	long i, nr_folios, first, cnt = 0;
+	struct folio **folios;
+	struct page **pages;
+	pgoff_t folio_off;
+	int seals, ret;
+
+	/*
+	 * Like a writable open: exec of the file fails with -ETXTBSY until the
+	 * pages are released, and a file being executed can't be imported.
+	 * Keeping the file open isn't enough, a memfd holds no write access.
+	 */
+	ret = get_write_access(file_inode(file));
+	if (ret)
+		return ret;
+
+	folios = kvmalloc_array(page_cnt, sizeof(*folios), GFP_KERNEL_ACCOUNT);
+	pages = kvmalloc_array(page_cnt, sizeof(*pages), GFP_KERNEL_ACCOUNT);
+	if (!folios || !pages) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	/*
+	 * Adding F_SEAL_WRITE takes the inode lock and fails while pages are
+	 * pinned: hold it until they are, like udmabuf
+	 */
+	inode_lock_shared(file_inode(file));
+	seals = memfd_get_seals(file);
+	if (seals < 0)
+		nr_folios = -EINVAL;
+	else if ((seals & (F_SEAL_WRITE | F_SEAL_FUTURE_WRITE)) || IS_APPEND(file_inode(file)))
+		nr_folios = -EPERM;
+	else
+		nr_folios = memfd_pin_folios(file, off,
+					     off + ((u64)page_cnt << PAGE_SHIFT) - 1,
+					     folios, page_cnt, &folio_off);
+	inode_unlock_shared(file_inode(file));
+	if (nr_folios <= 0) {
+		ret = nr_folios ?: -EINVAL;
+		goto out;
+	}
+
+	/* One pin per page, like pin_user_pages() */
+	for (i = 0; i < nr_folios; i++, folio_off = 0) {
+		first = cnt;
+		for (; folio_off < folio_size(folios[i]) && cnt < page_cnt;
+		     folio_off += PAGE_SIZE)
+			pages[cnt++] = folio_page(folios[i], folio_off >> PAGE_SHIFT);
+		if (cnt - first > 1 && folio_add_pins(folios[i], cnt - first - 1)) {
+			unpin_folios(folios + i, nr_folios - i);
+			cnt = first;
+			ret = -ENOMEM;
+			goto out;
+		}
+	}
+
+	if (cnt != page_cnt) {
+		ret = -EINVAL;
+		goto out;
+	}
+	/* The arena can release the pages as soon as they are mapped */
+	get_file(file);
+	ret = arena_map_ext_pages(arena, uaddr, pages, page_cnt, arena_release_file_pages, file);
+	if (ret)
+		fput(file);
+out:
+	if (ret) {
+		unpin_user_pages(pages, cnt);
+		kvfree(pages);
+		put_write_access(file_inode(file));
+	}
+	kvfree(folios);
+	return ret;
+}
+
+static int arena_import_memfd(struct bpf_arena *arena, long uaddr, u32 page_cnt, int fd,
+			      u64 off)
+{
+	int ret;
+
+	if (off & ~PAGE_MASK)
+		return -EINVAL;
+
+	CLASS(fd, f)(fd);
+	if (fd_empty(f))
+		return -EBADF;
+	/* BPF programs read and write it like a shared mapping, which needs the same */
+	if ((fd_file(f)->f_mode & (FMODE_READ | FMODE_WRITE)) != (FMODE_READ | FMODE_WRITE))
+		return -EPERM;
+	ret = security_mmap_file(fd_file(f), PROT_READ | PROT_WRITE, MAP_SHARED);
+	if (ret)
+		return ret;
+	return arena_import_file(arena, uaddr, page_cnt, fd_file(f), off);
+}
+
 static void arena_free_worker(struct work_struct *work)
 {
 	struct bpf_arena *arena = container_of(work, struct bpf_arena, free_work);
@@ -1378,6 +1674,50 @@ __bpf_kfunc int bpf_arena_reserve_pages(void *p__map, void *ptr__ign, u32 page_c
 
 	return arena_reserve_pages(arena, (long)ptr__ign, page_cnt);
 }
+
+/**
+ * bpf_arena_import_memfd - map the pages of a memfd into an arena
+ * @p__map: the arena
+ * @addr__ign: page-aligned arena address where the pages are mapped
+ * @page_cnt: number of pages to import
+ * @fd: memfd, or file on tmpfs or hugetlbfs, open for reading and writing
+ * @off: page-aligned offset in the file
+ *
+ * Pin the pages of @fd at @off and map them at @addr__ign, which must be free.
+ * They stay until bpf_arena_free_pages() frees any of them, which releases the
+ * whole import, or until the arena is destroyed. Their content stays in the
+ * file. User space accesses them by mapping @fd: the arena mapping raises
+ * SIGBUS (SIGSEGV with BPF_F_SEGV_ON_FAULT) at their addresses. The first page
+ * of an arena that starts on a 4GB boundary can't be imported: its address
+ * reaches the kfunc as NULL.
+ *
+ * @fd is looked up in the current task, so the kfunc fails in async callbacks,
+ * which may run in another one. The pages of any holes in the range are
+ * allocated, as a write to the file would, and stay in the file.
+ *
+ * F_SEAL_SHRINK is not required, a file on tmpfs can't be sealed. The supplier
+ * must not shrink the file below the imported range or punch holes in it: the
+ * arena would keep the pages it pinned, which are no longer the file's.
+ *
+ * While its pages are imported, the file can't be executed, as when it's open
+ * for writing, and a file being executed can't be imported.
+ *
+ * Return: 0 on success, -EPERM in an async callback, negative error code
+ * otherwise.
+ */
+__bpf_kfunc int bpf_arena_import_memfd(void *p__map, void *addr__ign, u32 page_cnt,
+				       int fd, u64 off)
+{
+	struct bpf_map *map = p__map;
+	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
+
+	/* Only the task that runs the program can import pages */
+	if (bpf_in_async_cb())
+		return -EPERM;
+	if (map->map_type != BPF_MAP_TYPE_ARENA || !page_cnt || page_cnt > map->max_entries)
+		return -EINVAL;
+	return arena_import_memfd(arena, (long)addr__ign, page_cnt, fd, off);
+}
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(arena_kfuncs)
@@ -1392,9 +1732,19 @@ static const struct btf_kfunc_id_set common_kfunc_set = {
 	.set   = &arena_kfuncs,
 };
 
+BTF_KFUNCS_START(arena_syscall_kfuncs)
+BTF_ID_FLAGS(func, bpf_arena_import_memfd, KF_ARENA_ARG2 | KF_SLEEPABLE | KF_PERFMON)
+BTF_KFUNCS_END(arena_syscall_kfuncs)
+
+static const struct btf_kfunc_id_set syscall_kfunc_set = {
+	.owner = THIS_MODULE,
+	.set   = &arena_syscall_kfuncs,
+};
+
 static int __init kfunc_init(void)
 {
-	return register_btf_kfunc_id_set(BPF_PROG_TYPE_UNSPEC, &common_kfunc_set);
+	return register_btf_kfunc_id_set(BPF_PROG_TYPE_UNSPEC, &common_kfunc_set) ?:
+	       register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL, &syscall_kfunc_set);
 }
 late_initcall(kfunc_init);
 
-- 
2.56.1

