Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465225;
	b=OXieMrojcihUNOj6V3wFVsfvhk+aavT+50F1/ECYhBVmuGqPGDZoKb/TvB3wDHAK9y5O
	 HYib6u//CBEb/JRSfdp2kVtAkdHqa9AZOSJc2NOmksSVnel45hYBZDaagr54Hl7wkRwL4
	 5rzQoDNGS2F37KrHVPNyBSX77h+rhRpRn0c6L1yn8a++LVyn+6mmYxwH89LPpLdIC0VMz
	 JVK6RsbViDgJ6GK3KmirIJ1gbe9OebCKB3u1DAmrGszcDpUCYckKpI0CsSMMUFeywYn9X
	 CaS10/z46HdQAhaW0q1q7QdgPrwk7JfAitL6w1owF0yUDoCpZxcHv8MrVC75MvBkJaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465225;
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
	bh=iL62ucyIpCW0/HuxrwpwCsxyzRHdCLi746SqXt0YH+Q=;
	b=vMfuX23cPSLfpJJddXGcOx9Wa9bf3YniHpwUhEQQPZVbpLHMu6/NCSzgOmt2VgMd82h+
	 T+fmQ8znA7MfMGf/udASZKWmIbv4RoFX7rNCqAbVANJbU8lQbigUNfHuU4l/QP0cWwapp
	 CBM6LZgxJYLxCaDuElni/1908UsfRWd+Y7KBB6PYhfKmijExPgpz+rGwdO6LtDKXJSRJA
	 HVdw96f4ArCQGwUafDdE2FGn+8IT/5BhEcdU36NYH4W+jhgH+l/pYa47x09pGknPYu95R
	 qz6mksKTlYjKBl+tFNoYnY6swh1LEI3XCcU2iyjbsNQJxsFUYt3gz8+QMfILeyoFYpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=txYw2ZJw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.48
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012048.outbound.protection.outlook.com [52.101.53.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EAC606A32F;
	Sat,  5 Dec 2026 10:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25EAC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=txYw2ZJw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GaDkIn7IljCvv7FgoV9msZvKgrbmJ+Z5yEz+Tm4pJAF9rFqB73eP4IbgHcJVbis1JyFVYx94X+44lwYMh27Q//3osiWMFS70m9DrW17JxROVMkItgOxmNHBTOzLUGvb5/gWzYOF4ejRVDt9FvGCibDJAVsxQBvdrN9lK9yVArDOEX265EnpkaFBJ8NHg5/RK1r/U3TV/ae/9943/d02axoTtklkW9S8klFduiH526mS595PfVdnDpaEWRWQ5NI7j6PBfklVHCxykC4HfvUc8Pwxm3Re5suBpf/dOxhqLR9Gv6SSk51nLZTNitvidoUEzjJJttqHy3TGaOt8D0QF+Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iL62ucyIpCW0/HuxrwpwCsxyzRHdCLi746SqXt0YH+Q=;
 b=vomfm03FnvaKSZaoeF87GpDjbtT32db4VAgxMiE+GBNmI1OltsCCbhQqO243x4FkoxV4i+1MBTPCn7uYVghNkU6H9NAE7FMXQaz6OsQA2vk2mhf7CgtrP5WlcxRR0ZjQsbCfyfNcLnoG2csi98804MAcLpBNt/smhEaC5gUCRw20Fh3VXeqGdNeBpJ12wLdPWztHgv5iUF9yvxbyqr873+UDdg+dx/rLC5PMlxkFE3NGWvI0t3JIBPPFYuakDLebGldL9kn6Y+XwwKh1DkftaiRCw56G2EOqowMgMsAxQp9Gu1UZA5i8k7y8uSJAZhT3guwtM/GcirnoriqDCeHqkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iL62ucyIpCW0/HuxrwpwCsxyzRHdCLi746SqXt0YH+Q=;
 b=txYw2ZJw6qgxXyE5B3wyFad8+Tb40UhAUUG7vdCYZt/oqS3Omfk0MQrWz9qUwXfsj324dFFRMhaTHXHT4BzXBSydVr1JPA9FoiyxA4pplm44g2bIy3O4ymeMTvhm+QiJtfMSod8fM4w2uH+itivu/96OWFx8rpDn36uhc6j6kP5LftFdmcZXc9LqJUOyn3IwLudaSMxpo6vkGesJaxBygKIvCAvr2QQIX9y3fhF7HI5WthushuGyC3B2PFvALHYl+hg6TZHgHPneGiJnqtQXlkm7+G6MdFYPuQ4Bm/DS9t6nvWi6XbClIG0H0Lzi4Ct0NaCNepeIQqwoKtzYpMxq3g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CY5PR12MB6083.namprd12.prod.outlook.com (2603:10b6:930:29::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 10:07:00 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 10:07:00 +0000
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
Subject: [PATCH 3/6] bpf: Let kernel code import pages into an arena
Date: Sat,  5 Dec 2026 11:03:59 +0100
Message-ID: <20261205100518.687948-4-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205100518.687948-1-arighi@nvidia.com>
References: <20261205100518.687948-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0016.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::13) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6d6b03ac-5391-4471-e868-08df52b78093
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|18002099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|10067099003|261102123227099003|261102130727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	jIVM6MGRQ0FGg6pL66I1me7T7Erk/pRfncaahvjHWUNw+T1Itqk9ClY6+8S5jMvQ9C1S26Nl34zA2cggViUCs27wIDZhU+r5QKmgp+MKqE5p5SukT7hTgbtwajecC8ESUqqgQXMLMMOe6fJUmx4pykl9hJOVAHZH6bbP/Vq+7tbe3HgYU4l4OiTCdf7zUZt60wo/ilL0lSEijFgGBHu8SMNXD3rfvDueyS3uFKKgRmTT91UTzUvP0djR4O11raaTvA+hIdlnMj+LAEjfL0HByzdoC9vyhxBv76TaUvgujLmJRBm4Zv5e8lZhl4ohE5ARRXnq2eZoMdWxpVhk9zrQf0zpzVpIJonpmJKm5ZfS4o4aP5//j17hX6pkqFlxS7HeWo7VWMsuBfIUfABO8GIznv5K2Rj2xUg7UxY/6XXqTGCcPgRPpuEJqPvME3aiW/uGhAU+Itr4ozfIeKnKsVfdXE92trJcIzxS/McEemShZN0WfLceSPvZBHfmJM1Sc4KSxK8uLYvI92ADMkBgR5rHX4XvWy4E8QdrK+UMm3oHc+LJrj4X5NgHgnvga4jiyJTcpPnZanoNzEZ2jzS4DwexSVhkuS0OatMbGCXm/pM5ruNoG7IxOcs142pQZ8/td/EKpuHANdlGXD5Z7NTl2lneG2QntH+Xwme7YIoBKlWoEpo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003)(261102123227099003)(261102130727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?He6H1u+xwYam5r4ksYBDWT4q6IzslLFCzM9L4Uhvum38JuXkWQ7IA9VwvgVY?=
 =?us-ascii?Q?Tvltk9YRXO2U2fanvictAICmY46gruxfgO62krav2viDyK7uSrpwpl4yLe+U?=
 =?us-ascii?Q?qqndm/p0Cj7rhIuJV8BJG0Qjk7NWfjh1YJS6DMoymFXEhtHZx/DXRjQnJiTd?=
 =?us-ascii?Q?3JOY7EVS5TaxvOZr8lViW1++b0HCcYKSt7jF53oJf6kWFbsWrBVX1vpbyfLZ?=
 =?us-ascii?Q?ZeJzxnDimaSFzjnpr2Mg9/k3HGBVMVV4KpX9AvUzYsh9tZWQY0bW9LawU38s?=
 =?us-ascii?Q?mkiecokwgLo76gVBBD6bV2NAgySERIAlj8+WjiubjyiIdIISUBgNFjMxEg14?=
 =?us-ascii?Q?0n11LENbaBx84ZQc4JRmcxN0E8HChRNVmA+OuPDiZ7zNiiZqhqO/3a9jm2cO?=
 =?us-ascii?Q?ZxUcwc1Vn0YbkuHSZIi9wPffuHZ3BVIp9DAd9XTwev1uOBGrb56SaKqc+uu7?=
 =?us-ascii?Q?3vU4t9tBQmNe0bd3JIovtftoyGVinlIdeoaPK4qhh/HMceNrYVpM9olb7RAd?=
 =?us-ascii?Q?wn9R/SN9YmzFIJxCtYy2YmhoRyMEEcSE0LDNEs9gdka/0YC8BYXJ9WsQf/0i?=
 =?us-ascii?Q?RiZSbxSFQrDPn1+VHo0FePhuPH06mvFNEauqPzzP1VAkFvlqC5Ml40gxqzuj?=
 =?us-ascii?Q?eVKjJaeFPIDrFI2zg0OIr5tImSphYxA+imREiFxPdnVDPomDRIMJNS2L1L+B?=
 =?us-ascii?Q?gM/GCHXcrZQIwWLwU3qUIJSoQEgLRyV3xcydfx1aS/4YOVCxz+r12os98XeA?=
 =?us-ascii?Q?FVQvAf9bC2Jtkyz7iQ2YmrRUreziPtUNfnDvRiLEF5FMn8zaCKA+RoGH3yE6?=
 =?us-ascii?Q?z7lEDrF+NGF7wNSSq9kLKEyC9I05oyfXNg2QXTKH9uHZESmRQpsqT/0ULDTv?=
 =?us-ascii?Q?T0ax5RkzqLCN4UicVolvcciNMCot73mhktPRe83RZCQoqJ5zZbIkUij6EQ9F?=
 =?us-ascii?Q?P8PiKdVt5+yMoe6ckYOkQHud3rPffAEDNRHYu+27YAoDFUAMD38iEaCcYF3E?=
 =?us-ascii?Q?Hr2y/mk5x6OlpGFevPuyhdvHY5SMcp4VuLbbEo1JmaNDOGiOBOZkJjoV05Wz?=
 =?us-ascii?Q?FpNwRdVChCV6DGTMbZCySiT/mmgZy0OUzuCb0tNYkkGbiJ+X7Pq8nt9zwogC?=
 =?us-ascii?Q?rF0wGD9V1EhP1XmkDMIFwh67i9GZs101LoFTFUDgpQ7Vqz8kQ0NyzQhmuRk1?=
 =?us-ascii?Q?RtDj4U7SlrofoBW1GGtlECSdxfhRA00QRiUdKMjkC8W/wLyIFvATAGnBsI3Y?=
 =?us-ascii?Q?3D7bxzuuAUeOkQP22O45kzvhpVQnyYuZhAG2CC7qo4EziIThX1iW0QcSsC94?=
 =?us-ascii?Q?+yBoXijIk78scULWvrW1bN1ZASCXNX2l7hdi6mOvZZ4mpF2qJMPHCFHGdixR?=
 =?us-ascii?Q?jQZccypAhntBeqhZS5Xba+0rqp4xzsDbR+TqCr6E3IslDVEv6xy0HJ7BwJEY?=
 =?us-ascii?Q?qdhicNUeKtxAgEG3Vjusmd5/RDgDIppM3A4uFejcTdLlmjts74NZQ9Oymp3H?=
 =?us-ascii?Q?oNEE9oTBpgwDd+2Uj7dz0QCtnUqH5FLhSm/eNUvCdFylv5NtewSE0O1CoRpN?=
 =?us-ascii?Q?H6+864oyeTk0ySRtYoz3ejl7MDro0FfojJyQOjasQrbA5m+gmH9WByO8OXDl?=
 =?us-ascii?Q?sayUCZV787ggAdjssfMRP9wPHLVNMiYhQnjbfzlaQWPVBYvZrnkMovrQDj6Q?=
 =?us-ascii?Q?vMQtC2hrknA3XulOYG5KASDdiWUtsXFSJTeIgcNl6q2i8uA+AvZ1uRD0CVPF?=
 =?us-ascii?Q?mMr/UmfzlQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d6b03ac-5391-4471-e868-08df52b78093
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:07:00.1896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YGec1cyEaXzNCaPrJcFNJ2Xi5xXbZPk6G4fwYyGjt8sdk2LBERfSHICgKEo4nIwKgzqS7g1bGQCWiM59QzkfUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6083

A paravirt transport, such as pvsched, can share guest memory with the
host without a file: the guest registers ordinary pages with a device,
and the host driver pins them. Such a driver needs to map the pages into
an arena, and to revoke them synchronously when the guest detaches or
the VM goes away, without waiting for BPF programs to free them.

Add a kernel API around the imports of the arena:

  int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,
                              struct page **pages, u32 page_cnt,
                              void (*release)(struct page **pages,
                                              u32 page_cnt, void *priv),
                              void *priv);
  int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr,
                                void *priv);

The pages are mapped like the ones of a memfd and stay the caller's:
the arena calls release once it no longer maps them, whether
bpf_arena_unmap_ext_pages() revoked them, a BPF program freed them or
the arena was destroyed. bpf_arena_unmap_ext_pages() returns after the
release, so the caller can free the pages then. BPF accesses to revoked
pages fault like the ones to free arena pages.

Suggested-by: Vineeth Pillai <vineethrp@google.com>
Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 include/linux/bpf.h |  21 +++++++++
 kernel/bpf/arena.c  | 109 +++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 128 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 4f8d419fd824e..53521e65fc2f6 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -789,6 +789,27 @@ static inline void *bpf_arena_alloc_pages_sleepable(void *p__map, void *addr__ig
 }
 #endif
 
+#if defined(CONFIG_BPF_SYSCALL) && defined(CONFIG_MMU) && defined(CONFIG_64BIT)
+int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr, struct page **pages, u32 page_cnt,
+			    void (*release)(struct page **pages, u32 page_cnt, void *priv),
+			    void *priv);
+int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv);
+#else
+static inline int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr, struct page **pages,
+					  u32 page_cnt,
+					  void (*release)(struct page **pages, u32 page_cnt,
+							  void *priv),
+					  void *priv)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
 extern const struct bpf_map_ops bpf_map_offload_ops;
 
 /* bpf_type_flag contains a set of flags that are applicable to the values of
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 2de13091750f3..35704ae12e69b 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -1101,7 +1101,7 @@ static void zap_pages(struct bpf_arena *arena, long uaddr, long page_cnt)
  * from vmalloc area and from all user space vma-s, so that nobody can
  * populate it while stale TLB entries or user ptes are still around.
  */
-static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
+static int __arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 {
 	u64 full_uaddr = clear_lo32(arena->user_vm_start) + uaddr;
 	long kaddr = bpf_arena_get_kern_vm_start(arena) + uaddr;
@@ -1117,7 +1117,7 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	int ret;
 
 	/* An overlapping free must not release the range before this one is done */
-	guard(mutex)(&arena->zap_mutex);
+	lockdep_assert_held(&arena->zap_mutex);
 
 	ret = raw_res_spin_lock_irqsave(&arena->spinlock, flags);
 	if (ret)
@@ -1194,6 +1194,12 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	return 0;
 }
 
+static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
+{
+	guard(mutex)(&arena->zap_mutex);
+	return __arena_free_range(arena, uaddr, page_cnt);
+}
+
 static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt, bool sleepable)
 {
 	/* The first mmap() may be setting the user range right now */
@@ -1599,6 +1605,105 @@ static void arena_free_irq(struct irq_work *iw)
 	schedule_work(&arena->free_work);
 }
 
+/**
+ * bpf_arena_map_ext_pages - map pages that a kernel supplier keeps into an arena
+ * @map: the arena, which the caller holds a reference to
+ * @addr: page-aligned arena address where the pages are mapped, as BPF
+ *        programs see it
+ * @pages: the pages, kept by the caller until @release
+ * @page_cnt: number of pages
+ * @release: called once the pages are no longer mapped
+ * @priv: passed to @release, identifies the pages for bpf_arena_unmap_ext_pages()
+ *
+ * Map @pages at @addr, which must be free, for a supplier such as a
+ * paravirt transport. They are imported like the pages of a memfd, see
+ * bpf_arena_import_memfd(), until bpf_arena_unmap_ext_pages() revokes them,
+ * bpf_arena_free_pages() frees any of them or the arena is destroyed. Then
+ * the arena unmaps them and calls @release, which may sleep: BPF programs
+ * no longer access them. They write the pages through a kernel mapping,
+ * which doesn't mark them dirty.
+ *
+ * @release runs under a mutex of the arena: it must not take a lock that is
+ * held across bpf_arena_unmap_ext_pages().
+ *
+ * Context: process context, may sleep.
+ * Return: 0 on success, negative error code otherwise.
+ */
+int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr, struct page **pages, u32 page_cnt,
+			    void (*release)(struct page **pages, u32 page_cnt, void *priv),
+			    void *priv)
+{
+	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
+
+	if (map->map_type != BPF_MAP_TYPE_ARENA || !page_cnt || !release)
+		return -EINVAL;
+	return arena_map_ext_pages(arena, addr, pages, page_cnt, release, priv);
+}
+EXPORT_SYMBOL_GPL(bpf_arena_map_ext_pages);
+
+/**
+ * bpf_arena_unmap_ext_pages - revoke pages mapped by bpf_arena_map_ext_pages()
+ * @map: the arena, which the caller holds a reference to
+ * @addr: the address the pages were mapped at
+ * @priv: the @priv they were mapped with
+ *
+ * Unmap the pages and call their release callback before returning, unless
+ * the arena released them already. Either way, BPF programs no longer access
+ * them when this returns: their accesses there fault like the ones to a free
+ * page of the arena.
+ *
+ * A bpf_arena_free_pages() of the pages that a BPF program called before this
+ * is complete when this returns, also if the arena deferred it. One that runs
+ * concurrently or later may free whatever is allocated at @addr next: the
+ * caller and the BPF programs have to agree on who releases the pages.
+ *
+ * Context: process context, may sleep.
+ * Return: 0 if the pages were released here, -ENOENT if they were already,
+ * -EINVAL if @map is not an arena or @addr is not page-aligned.
+ */
+int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv)
+{
+	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
+	struct mem_cgroup *new_memcg, *old_memcg;
+	struct arena_import *imp;
+	long pgoff, page_cnt = 0;
+	unsigned long flags;
+
+	if (map->map_type != BPF_MAP_TYPE_ARENA || (addr & ~PAGE_MASK))
+		return -EINVAL;
+	/* Pages were mapped: the user range is set */
+	if (!READ_ONCE(arena->user_vm_start))
+		return -ENOENT;
+	pgoff = compute_pgoff(arena, addr);
+
+	/*
+	 * Complete the deferred frees: one of these pages would otherwise run
+	 * after the range is free again, and free what is allocated there next
+	 */
+	irq_work_sync(&arena->free_irq);
+	flush_work(&arena->free_work);
+
+	/* A concurrent free releases the pages before this finds them gone */
+	guard(mutex)(&arena->zap_mutex);
+
+	/* No other rqspinlock is held, so this one can only time out */
+	while (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
+		cond_resched();
+	imp = arena_find_import(arena, pgoff);
+	if (imp && IMPORT_START(imp) == pgoff && imp->priv == priv)
+		page_cnt = imp->page_cnt;
+	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	if (!page_cnt)
+		return -ENOENT;
+
+	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
+	while (__arena_free_range(arena, (u32)addr, page_cnt))
+		cond_resched();
+	bpf_map_memcg_exit(old_memcg, new_memcg);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(bpf_arena_unmap_ext_pages);
+
 __bpf_kfunc_start_defs();
 
 __bpf_kfunc void *bpf_arena_alloc_pages(void *p__map, void *addr__ign, u32 page_cnt,
-- 
2.56.1

