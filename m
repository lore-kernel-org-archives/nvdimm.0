Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465223;
	b=ZG9vXoTlTAYOkgaf3ERVfLH8EKEzrflv9cnV/9XMxm4DfUUIR6V3fRKFfqXsCk3ZUbCa
	 pkFPUs+o2jhunuQbmRqEFS6AbtdCoNdX7d7wkeOt1vCmQcYyyYbOf5rzDvmy4S4bZvLGv
	 eKYSw6ANOczQ9RBCu2ODkBZc6jTdxd0h6Hi6ioIhfs/uj0kP8xVIzZfuO0EcfR7TmMhrJ
	 TNp3quXvqTX2CxxX+DHpf540DoSVLzXlontE03ns38/uFZNM48lB/LEC6Wz8sKmPbUDGZ
	 HZjJRepAVecT4heHVTrgo/yNw39Ntxfii7qPWTluIqgISwlVn+D+ynmc+FeyUSQ6eog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465223;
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
	bh=vsmzdLXsJTzlFD++x+A+muDLnLjik503DplvgN1s1VE=;
	b=aa+fXSgbqdFx8/3WEV9f51ULYWMycfrnl9AAAN2ybn+JaZS/2cOME6KNp3Q77hMZ4p6S
	 cEk0/D9dvO/zzPVHh+iLjKEWzfZ1Rkndo/OxOVUozCRhAqOw4Yk6Oiyb/T+nxI0QhSkcZ
	 Z9D12ry5YXabotfUUoL+hr7x+AzdvLHL1eS88G7lWOBwAG+Iw1USFnPj60Zwzzz/1xwdD
	 o+dT8defqFrIlOT8IMeSvWwMxO2cyVmyaG4BDHGWf7BCbvvgC+8jI/YjxrxsSSu30Axn0
	 TXizNCGregyl0pLZQOR8obmr2Cvi6/pd6H4eGTHOspzEiwK4zJ+uiJq1yklLVmlmXpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Wr0sYmqM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.49
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010049.outbound.protection.outlook.com [52.101.193.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C0D606A330;
	Sat,  5 Dec 2026 10:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C0D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Wr0sYmqM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PnMXoYEawevfTYiZQ3zU+0GVZDm7aqD71hdWisfEovVE6dspl5N1FU6Re4MYKcXPiqimqI3Ey+YSF00cAUChNnbZ9ociz9yGJ6ar/sKruenzc/c414gr3FkNE5uGLEShAccPx7ewvleothOh0HywYpNHNhD7vszT7quSJsBchc9Mzf3sntyLDxTGDxmSMFMJPeI0Cx8Y20RkNi52eyLNgZAOVyujyW2H0NYyjr3+cNIX/UpF2bq+/mKOSgTrrNxHHe3Qv3BpyLfDtoIOC5dvVBr5GGpe8+vaG5fvUOKnjk0QPER1W0JbHr7gicj+Da+QwIv7iws+wolkh1d3vJP4vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vsmzdLXsJTzlFD++x+A+muDLnLjik503DplvgN1s1VE=;
 b=HjB1liQOkkMtTgT23dpSp51hFI6ygTOLsHDYOKexbwztabG4Z3IpuM0RtF+JPg6xnst77I83oyh5kNPZU7ZUT2OwS+u+SkopCWHBKg1BVns8dBW7mh3rv/CGtv6t4olQtyWmh55xXMzkOp6scB4s6lMimQw+qe7Dvk7MtHBU4rcnn46NHwaG7zJx+n+AZm8Z5jVkpVtOWzptUMQ/o+K+n72RW+2MRTrU87Sis4KD3xQru1JC7V5pBuqgc44++GVC3FzPZjIgkTBk08VbZbqAcjJE5XkVrQDrmRkciEDpP2ZfrRu5gxImtwZiDznRJluH3BaTR7tzD2VznXPhU1dxmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vsmzdLXsJTzlFD++x+A+muDLnLjik503DplvgN1s1VE=;
 b=Wr0sYmqM6ryivPgDOfxpeJZvHlRFBhrMbb0XlkggUV06ynVuo0AqeWY/Tdnki3lAvVSij4xWtUdRkfMx/zS0VizFSniLp5JmU5urAdmfTN1b/zHEII6Eurq2LeAShFo+h/d+3AfJVbdx0xRCMDaYjA3U/uiPpMVIJzZ5qdsVL+fFoBqIyJaQqYBLFhfT+BHPoIHadVfApBiO2RRWfpgr9+5ca/LjUzU8e0d4tQ31nJH8QVlUc0oGS2EpWDfrZ1tQlQ7TAj6fWOsnxXBC3z1B4ZOuRlm/aCeghMTs8H9L0a4H4OuMCoOzQ/x5rENYQBYc7in91kjbYhlvHFrXpY9qkQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CY5PR12MB6083.namprd12.prod.outlook.com (2603:10b6:930:29::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 10:06:55 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 10:06:55 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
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
Subject: [PATCH 2/6] bpf: Allow importing memfd pages into an arena
Date: Sat,  5 Dec 2026 11:03:58 +0100
Message-ID: <20261205100518.687948-3-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205100518.687948-1-arighi@nvidia.com>
References: <20261205100518.687948-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR07CA0017.namprd07.prod.outlook.com
 (2603:10b6:a03:414::38) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CY5PR12MB6083:EE_
X-MS-Office365-Filtering-Correlation-Id: a27750d7-ba76-4d6e-d628-08df52b77daf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|18002099003|261022113327099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|10067099003|261102123227099003|261009223027099003|11063799006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Rm3tyJW8xGXTqkuddieQxVQ7qSKd8QaRm0a1heR7u9pomvUfUuhL8Ta8oAt7S3wDzB8kD7zICtK4DdN9DYhhBBMNgfNJsKz0TxVZGMmLgBBZmcWeZlriU2WEL6fgFJIf+TN6GR8iZscncP50hD+5ykXmYLaNKmHkzDBlRwIcBVhohl4ZdfzTJnrYhpZTP5kqIgkmDIjjglW4/GxRctGMxoTZEY8c8pPnKIY9IU6CgbEPJUgpixG7MMY5ZL3vKtyvpHaiCCTrSrUW5B08UAnR96hjg7z+GFm/wo/TCDJwYIQ+UuHlPU8/+esZ6qnDv9noA+bADKz1L6jR43WGZc4i6h4GF1QrMrSAJWLLNs/Hot4viVusGqSmY8UglGEBnLyCIw1cSHhJtwnIF/nAwkNZ2hUpKT/ntLa0DMr7UaISOOqcnQbYQOXaNs/KoVsdzW1eBl1RJySDw4OqxtUGYn3qggklzjiDTbyE0EKrPPIQ4/DrE3DxQzmpFESoud1I0O5ouCPAJ1dHotXjkNgdbQnXbPIHL4yeYrcF7PzPkNpbgqyu17aDQXuS6MgDpbA0Y2uRgs6It7gDnf2dC+Y3SSqIkRv+YNIaN+aszrD/LhjoW4pD9zdAzDJcUmNjUPuIeL8ZfNLyp/lRIAwmPCWdlQrf+/YX6e0MAwifh3iK54YQVNM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(18002099003)(261022113327099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lVC6uGZ88zEU98kqa8GlpDHC2X+VHsLott4LYWL3+RwvowRDEwiJgrhc81ij?=
 =?us-ascii?Q?+E46Qhu+lEhIwZX7su7cFW6tsCyFIqCQBRmV1Fi9IeZ5ppHpdQ4d013N9s7t?=
 =?us-ascii?Q?Ea6ghRTOIqgxcPkXPNKaOzhLky0mfxjCamrk1NWE/u+dlPW4UWPCDNBJHPXK?=
 =?us-ascii?Q?6G8kILwHatAkZi4vAXLEYWJfBoOeSR05kZC5y2jFqp6+H/jqpcsrQR76unBv?=
 =?us-ascii?Q?aoPqQmpQshLiXYRZNeQRs30QSUTJaBl9gxRW7VcMqSA8VL2Z+E2JGjpcJFP5?=
 =?us-ascii?Q?hEnA0RKgXq+flqZHKmbAx1yx/I8zepRfiNYHP0CJtm0nlg0aWhxbmS9Xqn89?=
 =?us-ascii?Q?F73nNXV9iYUoKyWxSEOw5VJJrH0H+zPGJV2Sk7WS4MQmCurec/qvua85yOYG?=
 =?us-ascii?Q?jG751CuWl3iNBRmmD7t2trNlrYV86DfJSjGgO101+zgE+3WvStc9IYZHYXgu?=
 =?us-ascii?Q?AcANBmEGLEAg6y5VQk2f3rogCmO8Aw+IZkqSP+71N4OLdrmzu17puJpbzBGf?=
 =?us-ascii?Q?HB5p8CJ3uMEdlNe5mHqNTAN7QLhxnGMdsMfl36sUOYGLvN0X30X35OmAH/9Z?=
 =?us-ascii?Q?uti6JyRS96Z4sAxAqoiFw6YDJTf0bceJ+yE/khNv87OFctr38UVsrmb9mYHj?=
 =?us-ascii?Q?MvxtlMJsfyZrKm2Llud0AqD7KVjY923rAXMDUqpx+gF4Mzbk5sYoH37krt/t?=
 =?us-ascii?Q?iBJVayc1ORaXjrFmH/vX9dEix5tiAbm3haMaGWa821atUTom8NSPv/YLQHBk?=
 =?us-ascii?Q?+PCiglaM5hVQZa6yrq0hcPj1TLcSbKNcFkS2cfxPKqNsNK8qrLtrjGlSgB22?=
 =?us-ascii?Q?GQOnaHML+1F7HGT7snqLQ5fOeat4VEYG0qZwLYl4nbh04MZGVPMl3Acyqf8U?=
 =?us-ascii?Q?TT8nHLkYET6NiBlNKIl0D3BeKpkBcG3AToccF9hJeD/wgiLKM2nFJBkAN4ef?=
 =?us-ascii?Q?YAYPTbj6FijMGePJtIGjhsSFuo+9yxincsPiBi3F6U0WZsfvwzPAfSKP5nz5?=
 =?us-ascii?Q?QVDuNTOxbvTc3n4ZOXzJAcMLsQJ5nJn15G87dNAuGk+FZRoahGnJ0Jq79Hrj?=
 =?us-ascii?Q?i6zla6dKk6ceVsakzL0A3yKevClWUYGJJALOXQUfDn7xekANALuLbyBNTB2h?=
 =?us-ascii?Q?FRknpGZoaGIeko5c3Ta+hklPQf3K0W5v0fKRcJVzmF9Iu9LLG5/+wQ/ftbvp?=
 =?us-ascii?Q?yCT4WU9HyTW2Mf/uy5Iu4hzGoKqfedXjGxBHAunwekVfLJmnMD8BRyj6bbel?=
 =?us-ascii?Q?ClPDDZP/wypqj8p6gy8yoR0pUntn8N8MQQvjJiBH0OALD+I5MeMQaMuHISyF?=
 =?us-ascii?Q?0BmX+KAWl8fItPAXPwZI4qx/peF4JzXyA/pp2LsmGP1ntO5LMnTrHzA8GzbF?=
 =?us-ascii?Q?fjyTW9FiWpcUh4vQsHWL1oVgFCpn2PaIMqhJuAgv4nIdJdDSaJBWAUSY3k4A?=
 =?us-ascii?Q?9fgOoaCNBn10L7OH2C1NnJXg9xqL0RRjgaSLi7WWfiQt9KyP7ZI5HDrFokP0?=
 =?us-ascii?Q?yXVwPQSDuP73jNk3WS00VMsnkt1ltDQIue/gA5CyX1y89A0dgIpGqsiB4YJx?=
 =?us-ascii?Q?whmdCA8Iw76iEYKqmOQiFq8/sLeTArSn9Uz/SN/qbpYHJ7ImmU8NH8c6NnUv?=
 =?us-ascii?Q?4DmXY8BSK4cLw/AbRADqY6Z/zQPdyFlPPCk3oqkK0H5msY5IyEGBCg68KwgV?=
 =?us-ascii?Q?aVN/Iqd4/JtcENI/ig9rAbc2lhDpZmWuCeQHa+iPHd6dZh9D8iAMIipYKjkm?=
 =?us-ascii?Q?ko6/fuXpPQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a27750d7-ba76-4d6e-d628-08df52b77daf
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:06:55.3447
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G4wiAyO2587VEM1Vv/Bvh99yy4vUutETCMSq5/bVr8on6+BqJH6tXvy76nNU5a202GwX1jr66h3xLzXmR0izyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6083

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
 kernel/bpf/arena.c | 376 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 361 insertions(+), 15 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 8d6e067aee890..2de13091750f3 100644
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
@@ -332,6 +370,31 @@ static int apply_range_set_scratch_cb(pte_t *pte, unsigned long addr, void *data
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
+/* Like arena_find_import(), the caller flushes the TLB after */
+static void arena_unmap_import(struct bpf_arena *arena, struct arena_import *imp)
+{
+	apply_to_existing_page_range(&init_mm, bpf_arena_get_kern_vm_start(arena) + imp->uaddr,
+				     imp->page_cnt << PAGE_SHIFT, apply_range_clear_ext_cb, NULL);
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
@@ -383,6 +446,7 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 		arena->user_vm_end = arena->user_vm_start + vm_range;
 
 	INIT_LIST_HEAD(&arena->vma_list);
+	arena->imports = RB_ROOT_CACHED;
 	init_llist_head(&arena->free_spans);
 	init_irq_work(&arena->free_irq, arena_free_irq);
 	INIT_WORK(&arena->free_work, arena_free_worker);
@@ -451,6 +515,20 @@ static void arena_map_destroy(struct work_struct *work)
 {
 	struct bpf_arena *arena = container_of(to_rcu_work(work), struct bpf_arena,
 					     destroy_work);
+	u64 kern_vm_start = bpf_arena_get_kern_vm_start(arena);
+	struct arena_import *imp, *tmp;
+	LIST_HEAD(imports);
+
+	/* Imported pages go back to their supplier, after a single TLB flush */
+	while ((imp = arena_import_it_iter_first(&arena->imports, 0, LONG_MAX))) {
+		arena_import_it_remove(imp, &arena->imports);
+		arena_unmap_import(arena, imp);
+		list_add(&imp->head, &imports);
+	}
+	if (!list_empty(&imports))
+		flush_tlb_kernel_range(kern_vm_start, kern_vm_start + SZ_4G);
+	list_for_each_entry_safe(imp, tmp, &imports, head)
+		arena_release_import(imp);
 
 	/*
 	 * free_vm_area() calls remove_vm_area() that calls free_unmap_vmap_area().
@@ -577,7 +655,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	struct mem_cgroup *new_memcg, *old_memcg;
 	LLIST_HEAD(pages);
 	struct page *page, *new_page = NULL;
-	struct apply_range_data data;
+	struct apply_range_data data = {};
 	vm_fault_t fault_ret;
 	long kbase, kaddr;
 	unsigned long flags;
@@ -613,6 +691,15 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 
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
@@ -861,7 +948,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	long page_cnt_max = (arena->user_vm_end - arena->user_vm_start) >> PAGE_SHIFT;
 	u64 kern_vm_start = bpf_arena_get_kern_vm_start(arena);
 	struct mem_cgroup *new_memcg, *old_memcg;
-	struct apply_range_data data;
+	struct apply_range_data data = {};
 	LLIST_HEAD(pages);
 	long mapped = 0;
 	unsigned long flags;
@@ -1019,9 +1106,12 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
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
@@ -1042,6 +1132,15 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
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
@@ -1057,11 +1156,18 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 		unlock_page(page);
 	}
 
-	/* ensure no stale TLB entries */
-	flush_tlb_kernel_range(kaddr, kaddr + (page_cnt * PAGE_SIZE));
+	/*
+	 * ensure no stale TLB entries: the range and the imports it overlaps are
+	 * contiguous, flush them at once
+	 */
+	flush_tlb_kernel_range(kaddr - ((pgoff - first) << PAGE_SHIFT),
+			       kaddr + ((last - pgoff + 1) << PAGE_SHIFT));
 
-	if (page_cnt > 1)
-		/* bulk zap if multiple pages being freed */
+	if (page_cnt > 1 && !llist_empty(&free_pages))
+		/*
+		 * bulk zap if multiple pages being freed, user space never maps
+		 * the imported ones through the arena
+		 */
 		zap_pages(arena, full_uaddr, page_cnt);
 
 	llist_for_each_safe(pos, t, __llist_del_all(&free_pages)) {
@@ -1079,8 +1185,12 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	/* The callers hold no other rqspinlock, so this one can only time out */
 	while (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
 		cond_resched();
-	range_tree_set(&arena->rt, pgoff, page_cnt);
+	/* Set them at once, so that the imports need no more nodes than the range alone */
+	range_tree_set(&arena->rt, first, last - first + 1);
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+
+	list_for_each_entry_safe(imp, tmp, &imports, head)
+		arena_release_import(imp);
 	return 0;
 }
 
@@ -1282,6 +1392,187 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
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
+	imp = bpf_map_kzalloc(&arena->map, sizeof(*imp), GFP_KERNEL);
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
+	pages = bpf_map_kvcalloc(&arena->map, page_cnt, sizeof(*pages), GFP_KERNEL);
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
@@ -1379,6 +1670,51 @@ __bpf_kfunc int bpf_arena_reserve_pages(void *p__map, void *ptr__ign, u32 page_c
 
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
+ * allocated, as a write to the file would, and stay in the file, also when the
+ * import fails.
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
@@ -1393,9 +1729,19 @@ static const struct btf_kfunc_id_set common_kfunc_set = {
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

