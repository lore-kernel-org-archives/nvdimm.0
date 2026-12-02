Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236056;
	b=rwzf5AJLfJBbbWFSPA/uvSGLTmaSRr002/9Y8QYVnGOc1KsN86OpCi/vJs48Msqzu9GO
	 Z4p+rkVncT1kIzGSFixFvLg3TMcEZCz7LmAJBcusSstTadD5t5C/TZs1y53ZTCKeQ5AvG
	 8n4E+9fU5U1EDZB+JH3vTi72gIXZp94A5dDQDhbB2iME7t/m1MAtIkXIhb8878xhfSQ4Y
	 2Gw5hHxFB3cL343h6uRdE+Lbi72mReAjeJEvtHcE3YGIPZ/4KPDHLAK+c/YTtPi4Jevcg
	 6OwpIu7DSiMALw937YpMdL6VJwuxYv+2T5Gb5PeeRjHTzbtAI1XeWygHqHIrfCB4d2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236056;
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
	bh=635s5B+sZxju80OMTGhXOIG0lun3a12Pvyz442R2cBE=;
	b=UdWmPIjQtODfO2fzU1gYCNEq3ZUYCSCyLwXRbtG3XNnlc6LHM/CLAFH6XKkbpXmqEwpL
	 4Jngg2Xt+yinARyisEfZMHHGrX8/9NA4akNl+LlAHV7KhBCg51IrNukbwObVj5RfDTuVV
	 i9SWLFz51RQYH6aqFeTmG7KyxgAAr7hNt12LU6C6RGfBsnKIR9NyT2jFBcmkf2YTeKUR5
	 EP0mXsEZdup+04ijhOQqUyfk+IhhiTT6RHMIh26zeaWr/9JWRBkJwVbg+x0Q/wANMHsq3
	 V7AHUJ8Y4ldhJ0A10MOKn296kaiwKcAoStDEKfPBCwmHYmOQCO61PeDSwZtLBEVvQtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=By2wmHDR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.65
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010065.outbound.protection.outlook.com [52.101.56.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD6C606A696;
	Wed,  2 Dec 2026 18:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD6C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=By2wmHDR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GoN1w9Ne+9KTkmm8zx+/8ugBBXwfxgDqMsKB4oH+XmAG5nmbP4TT/fjxjWyJB0Sw7jVL/v8O7myUz1RWjxzMkRN6DdV2KbNlvrsP32TRnpa4pIYrnl5A+XZxVxZbc7lRJS0Gx5ZdopPWfs1K92KpMZzVf/Rak7tU40+0ZIJJ0ik8ziMBPrM1+TG+OBkwKBVAfYD1o5P4kJXytQWlUIfBT3KfTYPleJ3B9Un7G376Xb8ea+7Qkqp9IvZNk8kejcX5uEX+Ko2j880EPEpoaYocvf/ATMpYDwcz1lnkd4H4quEyviAK8SIECuoPKvi9pjT8JN5y4puH4o4Z+9ll7wCwLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=635s5B+sZxju80OMTGhXOIG0lun3a12Pvyz442R2cBE=;
 b=pno85kr6aophhvLaxHkO8zV/f+YrUYU410CMXNVxLh7eXM0CK6xsoyTew4uuq6/p5a2e+aP/sXbF2cSwNAR2bMaKEUlG+ANZDgdOU6Hh5SHUDeEZ78eASJtJMep1Whw0IeDTZ3YKN8o17+XBrIWdBtnQPaYARBpjr4UDpK5T/xbDA0dM9bzCuEkJ8FBEeuLUr70j4viJIVntPWuA+FzQys/J5Wiq5kQ7dmACVsT/1+T1LKcXDLgwkAYdBQ/YV3p7cLEgqKcHXTJbySqVCAzXvA07dGhA6LM9vjXWAoUzfUwsE7zd011NPk3YSVImZnaDgniBRo1QUvMSJJVGJap6Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=635s5B+sZxju80OMTGhXOIG0lun3a12Pvyz442R2cBE=;
 b=By2wmHDRv65gBq5o+lQLBTymJO9wz2tvLJrXDExYYaIy3anz4najbqcsgrNVbhugANQTlZxTUdqXSbcok56vLDePa6+oyGx6TWgRB1WrbrYZ1TfQnCZ8HPvCBBnyePN++Zs5YLkp03B0cjOQcgO4APZRk9BmiJv+hSj9vyHmKutYyeBaH2IrVoU0NbVsF2YCY715BIOxcDPntUHVM4J1YwGmzxTKnK8TZe7UV0HpHxcyFJBFyVO+x3vGt6H5FED692Jt1otWxT8icnCAusy72vgdioVMM4yKllX2cfmq98YkqCHa+KaN1vB7FhYohnuBMdo5yrVK2U76kueyuOO0dw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DM4PR12MB5770.namprd12.prod.outlook.com (2603:10b6:8:61::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 18:27:25 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 18:27:25 +0000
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
Subject: [PATCH 3/5] bpf: Let kernel code import pages into an arena
Date: Wed,  2 Dec 2026 19:23:15 +0100
Message-ID: <20261202182648.2239421-4-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202182648.2239421-1-arighi@nvidia.com>
References: <20261202182648.2239421-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA9PR11CA0011.namprd11.prod.outlook.com
 (2603:10b6:806:6e::16) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DM4PR12MB5770:EE_
X-MS-Office365-Filtering-Correlation-Id: 22a97bab-8c95-4dbb-b2f6-08df50a1e9aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261102130727099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	750Yc94gPcg7PR1AMRT5cmPF/Rt2vH5atTOpS5ptwTfnY+mbQHx4Mzjiejt54lbIxpgOzQme+I79cVp0Apv1uWWLdOwB/8pTF0qAGzkzEl7OH5VBjxoZu05/7eHhxIzlMEfw4q0P/lxN0hftaLuaDCCg4iHDoe6VkX8Cp3eqDRSyt/Mdl348w18mig7u84Ep5JLAU/lCQcDtCWHl47wUV3F1KXf4fQW4WXPGxmEFy0HKQIX4g0UFCDoamfenRcbpCbYDkVhxXEGSnChIW0SCjsJzhwditNxje3bdjQUdrX5itEK/pQfhiwOL+XmkakS+MJ5PjpNgh2GVWymgJ6/uLZzy6w+5GUJ6SmCpE6eIyoqu4Bh4hq/MUMpw59MPvvefMcdr81uGNtiCysvkrUVEj84b5cQx2jEwz4I5SkygqJTnCdqDySD+bId3IOQ5FkYG3NpmSphYJfJYekYMBByUi+eMRdGYPNZRFxTxVhP+G9FHvB0+dSeVWPoHZs3aG2GySQWjG/VSomYsQxiUkXWzyC77L1aMP5xlbVvDD8kE3ZVAgCb7mHN4KAe4s25fAujqFGJvAP+pU0/dY6um/VRW2P65qoaIPKLZwnggerOBSxuXFad2a+EYdR+HITtRBuWe/ic69HsLicn6iiPrEtoFedY9Zwrh0jsZZm/38wKqXPg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102130727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cygR8WY6pOYhIQpF4KcBf07aTeXEK2NKNjAwNCsvnMPq9VaKllz4EKQ7G+LU?=
 =?us-ascii?Q?1YTlBVfRumzZ6q87fJ9Ocxtd6siL9Mfl1+q5nFX5Zluqf7GjHcm2UGLpvHhV?=
 =?us-ascii?Q?f6GJ4dyqxQhjGOmgWYVSK0/Jxq+cTX0WJx2Jx+r0YgnEfUODwJCbezOMEz8U?=
 =?us-ascii?Q?uuN+V9yPAI8QeNjdYGJx8ZczUirslQUZlyViYcJnVztFbslwkBoOVQtoD879?=
 =?us-ascii?Q?lA2Ugsne2cNj03imcYRtg85Njsl6851CYL/mB5hwE3FjUDbRxdemgdUyeBRv?=
 =?us-ascii?Q?cTG7yVUu66GXSiZHxANc4ThwqA1UFrOK7yxhO9MB4EkXPTmblXhsiAiJ0o5j?=
 =?us-ascii?Q?MV6yBgOowNuVAsPH+Y+EFPkQULfe2mZas7MFaExzOdF/QlnROlFXaKXnv6SG?=
 =?us-ascii?Q?UpBhGxmgrBT/qA3UkP1St4HN8Icf2cv250CMUhsQZ6Xgjd8rj+m+tThi6Dxb?=
 =?us-ascii?Q?8aYuj8N+9jIIwJ30FHpJ3kJRm7tkwLTSVwbWJb3ku3RPBXbl4cZ4q0C3z20E?=
 =?us-ascii?Q?6MqP6Rmf0qfmlBbIHQOYxPMZvBGhUJTXYxeO4/W4gmaNO5CnCs7EqaokZWeD?=
 =?us-ascii?Q?VyHL/FdRGnTUI3+wkF5YhikE0vTmioKJLm1zRY6VeWtiJj1pFU1cf9tQ1t4s?=
 =?us-ascii?Q?4z6YpH6mbdjVjXmnWDBgVp0q4PMn0UQYYZ192ghbYLEopmrRCAmgZNMKXFVJ?=
 =?us-ascii?Q?9Jj+JVFf5zkRiMloFGfPvUeSllLOiW5oWB+D9zAJM/nxPL4udirFzxev0uUY?=
 =?us-ascii?Q?IeOcaIeWD7cjivndptDJF+1QUEMFE6nUFZxspsqIWBDXijQMNLBr9wC6Ccfs?=
 =?us-ascii?Q?HBqz4LU1Z73fJwQU2c5Qh5yNdkSwZt6h/2zti1DYqMxHgwhwqCp3FmFdplOz?=
 =?us-ascii?Q?yEi5ZBwxwOTzYe5tvXKeQhQCnSIfTnWuVxuvOtmoc4EaPRiPLxw09Dla5GYU?=
 =?us-ascii?Q?fgDRGQq749T81ayYzYAgU2iVmR0d2L/WC9FTEU6CQDQyPxWMpwiZ1sz97cpL?=
 =?us-ascii?Q?uboZ6hF/w58/xIiO++tRcPJ6dtyenlk56mobs4tzmqypXLAs8nXqKgecMzgd?=
 =?us-ascii?Q?TwKp1bD2YoZ5iHjhEL5Qq7CAYehiuipuHb4DgzP5NvMRqC5RRzl9mq122PVD?=
 =?us-ascii?Q?jPQ76tS6joMrvw4u0eQl/T7PnMJCRwel5X86SjGXH5hY6JtzSHkpahFDEL/p?=
 =?us-ascii?Q?afvEDXIU9weI15+/wjAHdMmzcGKjfB3hi0+H7c+sg9+YDRwBwVME48dIl09L?=
 =?us-ascii?Q?cbGLEO2YkdfLEwqlk9o2iIsJza/LBmO22Exys3fGE0O9AaKZh5bOnUzVWwFi?=
 =?us-ascii?Q?hN7NaPkdWCGhudQ7DLMwylRtycg3Ecxynai6YLYmNSekuY7I18mM+dhV1Pj8?=
 =?us-ascii?Q?0pEarZK3Rj1BvnTY+S2KophLtA/o1kF97exSmggJTD/jv8eLL7e/AU/gQKoN?=
 =?us-ascii?Q?CcNkMhY9LVoCHUF5nTGP3jw8/C65ovPSa0uzDlKlUxpJ9hPJ3hW5kS4i3i7E?=
 =?us-ascii?Q?zN2cEXzDuyMLXhvd5YqHoSmtie85rQfxqcWqS3zAy2mqtl3U6eYFTx7mqg+Z?=
 =?us-ascii?Q?rCZyk0y5XYAw61fM+n2QYijcbudPYBNsRsmpaMfslXlExhEVepFP7ux6tiMF?=
 =?us-ascii?Q?KjnXoxOPk3wBfOwayBljYBJoyLF7FEsaFYbbimLUgBRnRxHy+LiiVgyiMgmF?=
 =?us-ascii?Q?SJShi60ef2gtsS577LKn6uUIejMbQLTZ+LGKNndpB6goapny?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22a97bab-8c95-4dbb-b2f6-08df50a1e9aa
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:27:25.2263
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4hcoo3gp8LhH3PH6BXSOSQVDA7yTpB+tNF3FdkRMLFajR0NENQBXMgqFWk5Zh/GZmTbK18nYJsh2QCOxwPFDgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5770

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
 include/linux/bpf.h | 21 ++++++++++
 kernel/bpf/arena.c  | 96 ++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 115 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 0fef8e2f43cc0..28872d5c854e4 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -787,6 +787,27 @@ static inline void *bpf_arena_alloc_pages_sleepable(void *p__map, void *addr__ig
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
index 019261fb190d4..4c3a28d33546a 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -1108,7 +1108,7 @@ static void zap_pages(struct bpf_arena *arena, long uaddr, long page_cnt)
  * from vmalloc area and from all user space vma-s, so that nobody can
  * populate it while stale TLB entries or user ptes are still around.
  */
-static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
+static int __arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 {
 	u64 full_uaddr = clear_lo32(arena->user_vm_start) + uaddr;
 	long kaddr = bpf_arena_get_kern_vm_start(arena) + uaddr;
@@ -1124,7 +1124,7 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	int ret;
 
 	/* An overlapping free must not release the range before this one is done */
-	guard(mutex)(&arena->zap_mutex);
+	lockdep_assert_held(&arena->zap_mutex);
 
 	ret = raw_res_spin_lock_irqsave(&arena->spinlock, flags);
 	if (ret)
@@ -1199,6 +1199,12 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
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
@@ -1603,6 +1609,92 @@ static void arena_free_irq(struct irq_work *iw)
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
+ * Context: process context, may sleep.
+ * Return: 0 if the pages were released here, -ENOENT if they were already.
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

