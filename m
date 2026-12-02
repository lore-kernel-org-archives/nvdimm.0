Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236093;
	b=4ciYlu4ZpWwJ6OuHHBPQjOKdpXQ1ACELq/u8ToETmxe+jgH8JvMdGBqb/prKisHOu9PA
	 pcm/0YG2y2oyS74A7+Qn3jt+zFuqXc4ZJUHV4lPWWLaUdRz69r9OxzMDWawqRQaVFvuzY
	 ildjnkswEN7ocK8ZXP8LAlndOpmcu0Ha5mlQVjHP3e65si5hizqcWZY2STy2Fb+nPWBOM
	 bAAA9ILrsPo8gUBAOt750D1LU0owftrOqXf/Xc2SXCd0l1oHzekHgF0vAk3Q9HFku9ZNF
	 1M5P8jc7AITwzPf6r8QTJiLAyL/v/AWxRSNIqM+6Fi6rNIsAuPGQ5at+/C4vkldEtYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236093;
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
	bh=7rX+8dOWBCCHSvSR2YRPt4UC5SKtq3tMxxpLcrdw3/E=;
	b=DxYXj4+YZEHIYCKIdzTipEsNGqP3tmS0tbrS4mB+88KSALX6KrAj5cHfcjIRb9j26+4O
	 cKGkdTmr/E2cFRpR5sonOfrUTQP7Q0kVvo2/zHJZs+v1zRmHqLlqQ4KPyAhmwSYDMlBkC
	 wx76qKvRp/PhhDA6IR8/TCVNYrTd79kHyXVqOvHowip905VKlJcTV2YrA/5K6Ej0HKHST
	 Q7cAn3Yce2vJOLMNQaU55oweBMB7kbT5oMfElStkpyuUxeT4qe3q2XLF2NpdndyX+tQnq
	 S4uO0zpwfJ8WSmae3gXvqhRX4CHcMM5ck5BxDhD+P9TvP7Q/BLd1B5ggbM8Ud4LbhqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tmUQk5oT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.10
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010010.outbound.protection.outlook.com [52.101.85.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBD6606A6AC;
	Wed,  2 Dec 2026 18:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBD6606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tmUQk5oT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xa5mD01MxRuCqoWJKEk0bTqtoWo9T6u5T+KFN1AW5BlHd3iODw27LYf4FgOH6sG5LvFi/yUim2K2h4fqCir1IYxWi8OgmW4ugWqrcnyS5c9H8ipu/kkZt5XaCDvr1Y59iSDW4jz9a4OMH+3rXfCRa7F4lH3jkyiksuJWXJ39wUDbsJc4YOuIQyUSOcdjjMEp6EYpwzQbEUL5lIZpfy8/DR4RuQFVGqtLBXZ9W4WTAUvHlH2A34gZpz1zdcA+HslnYiT+hXxeIBueSO58WAm6J9wjxZTOxMF1bH3ryBi/eCKiTbvKRd0vFfrFy/tiSMShrXHSoPpph0BPYPH1mUtBIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7rX+8dOWBCCHSvSR2YRPt4UC5SKtq3tMxxpLcrdw3/E=;
 b=qbwwrJtMZ9s2UkSTxGq+ppSWybkSaDfua6O/XntPqlZpFaukwfALh8i2NMXF8FKQ5Y4RvX2Q1Z2+dCnAEFv/UZui9n52p2iCKMCBXg59yUWEwi9XS/A+OL1/9DwfnkJee4Ou9jnL7yHUBDt/sWtbUtrB35R7jFJdpVa6fsKxx5GRAKgOOnwKdDKyMEi0dAhRhK58w1TNj7gyXdnizky4FgZHqnbyOabLzmT5+BRTMA+I+980oeTWzMKY5M5uWRoFgi/gYwRd7PbcVBDhRBxKw5rhTeGRFI8+v9/KSRzh6Hpc/WKgKWJLndm3BBu5h8YPfWxa+6kETbRg3NprO3VXrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7rX+8dOWBCCHSvSR2YRPt4UC5SKtq3tMxxpLcrdw3/E=;
 b=tmUQk5oTB4534H+zi+e8VXEnzNe2g6edJLQxKsYQwnGE9CHsW5QBR0eRtdZrQyk7gggfhTQUjvRF0gOGlYiq+jqKLa+jUXfxul9AT8t02hZ54V1lrIDltN+JQfP7t3qkxHgdlXnnXBj61Q3dYQi5pUqWrRGvV9iA80XS6zPVV021k7CliKdUueMEulg1Mwzg1935p7ThDQinBQGFGNjKY0Wyq35dRKFr7SItxesu3Wqn4aAfvXM4q4kcYwi1KMZQx/w2THjITUb9C67VuG5MnCtpzaecEPE8VkSYQfsqyHt+M3uzKz/kRLxkncoMpOmwwT1WqKxF9xfLZb3lz1OVYg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DM4PR12MB6086.namprd12.prod.outlook.com (2603:10b6:8:b2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:27:50 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 18:27:50 +0000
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
Subject: [PATCH 5/5] selftests/bpf: Test importing pages into an arena
Date: Wed,  2 Dec 2026 19:23:17 +0100
Message-ID: <20261202182648.2239421-6-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202182648.2239421-1-arighi@nvidia.com>
References: <20261202182648.2239421-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZR2P278CA0042.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:47::13) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a589d518-53f8-4674-076f-08df50a1f7ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|5023799004|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022113327099003|261022075727099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261026121527099003|261022115727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	E5IWIa41GyttsecrnKxPDiAe3lxABxU0BBGZAOiZQ/N7EgFWGNXj5XpyYbl0wn8P7i4V4vilhsiJVFCOj2wn6LT8C9w0dG3dQI21HXFD20gHsX8Zgi/eyzes2/LET85M2pUFCov95EgMyhajURdBnQnlkZq49HTVT5ULScf7qskN4a42gh2jPseKHBo+YGAOAft5u6eu7sJQdW7YSYslL9oKeSH7sMeFG5GrWpOrfvrJMJ2A10i/ky9pXdGwdlQN80Ja0e9L37FUTc/wTLZRmp+/2bHjgv55Wvr4VP8wN97NYuNRCV57PDD77XLpv+EVFssvF3ZD+iWU1WhjZN4RJDYq3KIGOYQq/bVcWZAStWcShlTce9ha/y6BBpCu9pJOKwO8dcNIIr/DMXCjcv5f/9FOVlBaAnGH/VUBD4jq4pdwTWxutKFcNRUT0vGPjxnmp3uUgUYrd+cETMlrU8kwwk0IED7rm9IP0aVPqw6tg7+uxLXYSJwGz/rUXvwNSpgo4nI1CNTGzX0uRNkPT0FeQR3TLbC5/HFp7OISr1Cuva2yIdBEEE/Oj1xijX4mMZWmj1RwbvcJ32tDDzze3ZjF+odVS5u5PDDi45laz9SWDURoVqqViJDl67LZg8zEgqVoBnbvjXf12sNf2EIGwD4Xw8Cd4O+dSOGxXudIWqeVoCk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022113327099003)(261022075727099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022115727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DUSCTkyNVstBc1VVfTkiPSkRseh/WLWtH7Cj4+kFu580TdKJhe9ZCtNvk621?=
 =?us-ascii?Q?2Bsi6mbRcNEoatjH1guzPy912qjGS7vhZJUMz5Wyy0XS3kh9/ongffkrlRD8?=
 =?us-ascii?Q?HIUoo59xPr9cMbUkmE8QdFQ6J4f1/cb3dohaAo6l1q+r1RrtF/36hBYEEiUi?=
 =?us-ascii?Q?khoA2b0KbgIrsQy1G24VsmV8ByqVayJ8ag6sDFlon048VuYxcqxBBWhjdEF6?=
 =?us-ascii?Q?c4LVPJhjrAxSCI/d53g9u0Xz3lum2YHSGUmAo5/ms4KbsQ5HJrDwC/L0Fas7?=
 =?us-ascii?Q?IoZLiDIfRhNnPCBpnRFQteqLK12tRh4QIVrKg327LZ8kO3/icVDh7v9HqoWD?=
 =?us-ascii?Q?i60Sg9OOX4VTRZCmVSSfFISXNBWV8lAzWhHhjAsqb5NOsW3+LnczY6Mbgbvt?=
 =?us-ascii?Q?X0iFN9QnfM8BBPIKyW9qiIgmPSM6HaZFL0wrwVr8M/JfK9bTCw0G2/bwQZA7?=
 =?us-ascii?Q?kUaiaRq4Dqay9Fc7OBLvnwAkOUjZ1xThVlUHOZcyBqYpOWQAm/V4x/jf3AMT?=
 =?us-ascii?Q?fJf9pLWnRkAcndFvRK2klRrlDliMUOBu5xarNR4taXlSvdRC6KFbmqq5pN/G?=
 =?us-ascii?Q?gYCoF1q4sVB2IqLSqAjGXt4pZLxhHwOlNpVh4hZeyPdQWCXkn0QYrYQdURaL?=
 =?us-ascii?Q?gMwyBPFW/xEAYm33mYc5fnAbQpAgb8aFXArkJvtCIjv9LDVG5TS1TlplQyyw?=
 =?us-ascii?Q?Yj5BrkdheSuX3My3bke3vzV37IXCeKVfJlfJ7p8hg5RQ1oiJIA+KGMS0B200?=
 =?us-ascii?Q?iPDfuce9PduN0EmMQyacSzNpk9FYH00zSJch3+T7aorwKGup+8P8bVgp6aPu?=
 =?us-ascii?Q?o+7y8Y6yLiTLxSTyM9VfJtt1ZPBRRmTsZCNbjqYK7D3K5H6sO5KioeUSW1Bo?=
 =?us-ascii?Q?SKvIoc3Zp4HEAwkNkLYFi8xrBsDrZoXZV0NM6OobNhNzp1pv/Jv02MWCAuYn?=
 =?us-ascii?Q?3ZRL7bF4FR/uss69T0ZyNEhFE5gwuo0H+PbOINm9XLtuFkbouz1zdNq9kuOs?=
 =?us-ascii?Q?MZXBxsN4WtE+1vzIihorV0RSd2MvGzyTX5ONGt1BIo/pQhyCyRPwAMcUXzqL?=
 =?us-ascii?Q?w5eFXq0El21ZYAzuhVebE6zXFWkxNun4nzCKyu24FisIkJJSglt5apjfICG2?=
 =?us-ascii?Q?4pKBhQ3LMyXoRWt+mv5NAkJcpOdK/hBx06kqVbshTBTUQqwW9krLVzCgIF3S?=
 =?us-ascii?Q?GGNuiiC/g3NA/rQReLOwtoVYopEFQ2KVwmCCyJ6AalBnfMNQxnyIhigBWokh?=
 =?us-ascii?Q?TRR9oeajCtmwbjQkrJp4yYV8xOYhpY75HGHov73xskvDKbi5nRqYGTdINure?=
 =?us-ascii?Q?rrrAs2cZfpUedk8esYvbM69CAGb498QIemHxu04huWVDyYbfGnquCZoh4IiP?=
 =?us-ascii?Q?u13Hy+2eFTfdjOYiGLhNeOnk/oQWjWkNQeRTQ/poDcEwsLix84ujc3mVRodY?=
 =?us-ascii?Q?HG6hdhmQwofQtm3Ia9h6xvJ+dnxyURsBCUUkItBFqLl6+Sa6kO/ePtb/5QMz?=
 =?us-ascii?Q?Emc47YQRemA4hTnIRASD4Afaw7SZRB6Goj7WKjWsGTBiX288048D6I3FiNFy?=
 =?us-ascii?Q?H/3jIvJl3sJMNUqYXUYmk7eLFqGBN1Jkve3yEjoUrt7p7Hb44X6mOD3reUmn?=
 =?us-ascii?Q?uIzWIMhObnDG6rtgVE/ysRBCCAlJR35h7as8gjHG7phcBtIqWm75geyqLLut?=
 =?us-ascii?Q?30uSu/BwboaSPKY7RoWdIDXq4FD3Qc6BNVIBW4QuiyD46HWA?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a589d518-53f8-4674-076f-08df50a1f7ae
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:27:50.1473
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vEVFYBxZ6rFV1gbfWnL+EJiB/k/Yo104iQqRUvbepPv2PKz+oVExeMDCIWCGWjpPQTImVdU/mAOVe8UnUbL7HQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6086

Check that pages imported with bpf_arena_import_memfd() are shared
between BPF programs and user space mapping the memfd, that they outlive
the arena, that freeing any of them releases the whole import while
their data stays in the memfd, that invalid or overlapping imports are
rejected, and that user space faults on them through the arena mapping.

Also check that bpf_arena_import_dax() rejects anything but a device-dax
mapping. Importing device-dax pages needs a device-dax device.

Add kfuncs to bpf_testmod that import pages of the module with
bpf_arena_map_ext_pages(), like a paravirt transport would, and revoke
them with bpf_arena_unmap_ext_pages(). Check that BPF programs see the
pages, that only the start of the import revokes it, that the pages are
released by the time the revoke returns and BPF reads zero there, and
that a BPF free releases them first.

Check that the import kfuncs fail when a bpf_task_work callback calls
them.

Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 .../selftests/bpf/prog_tests/arena_import.c   | 553 ++++++++++++++++++
 .../selftests/bpf/progs/arena_import.c        | 170 ++++++
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  90 +++
 .../bpf/test_kmods/bpf_testmod_kfunc.h        |   3 +
 4 files changed, 816 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/arena_import.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_import.c

diff --git a/tools/testing/selftests/bpf/prog_tests/arena_import.c b/tools/testing/selftests/bpf/prog_tests/arena_import.c
new file mode 100644
index 0000000000000..95d7371fd8532
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/arena_import.c
@@ -0,0 +1,553 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 NVIDIA Corporation */
+
+#include <test_progs.h>
+#include <fcntl.h>
+#include <signal.h>
+#include <stdatomic.h>
+#include <sys/mman.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "arena_import.skel.h"
+
+#define MEMFD_PAGES	4
+
+#ifndef F_SEAL_FUTURE_WRITE
+#define F_SEAL_FUTURE_WRITE	0x0010
+#endif
+
+static long ps;
+
+static int run(struct bpf_program *prog)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	int err;
+
+	err = bpf_prog_test_run_opts(bpf_program__fd(prog), &opts);
+	if (!ASSERT_OK(err, bpf_program__name(prog)))
+		return -1;
+	return opts.retval;
+}
+
+static int do_import(struct arena_import *skel, int fd, long fd_off, __u32 pg, __u32 cnt)
+{
+	skel->bss->fd = fd;
+	skel->bss->fd_off = fd_off;
+	skel->bss->pg = pg;
+	skel->bss->page_cnt = cnt;
+	skel->bss->ret = 1;
+	if (run(skel->progs.op_import))
+		return 1;
+	return skel->bss->ret;
+}
+
+static int do_import_dax(struct arena_import *skel, void *src, __u32 pg, __u32 cnt)
+{
+	skel->bss->src = (unsigned long)src;
+	skel->bss->pg = pg;
+	skel->bss->page_cnt = cnt;
+	skel->bss->ret = 1;
+	if (run(skel->progs.op_import_dax))
+		return 1;
+	return skel->bss->ret;
+}
+
+static int do_ext(struct arena_import *skel, struct bpf_program *prog, __u32 pg, __u32 cnt)
+{
+	skel->bss->pg = pg;
+	skel->bss->page_cnt = cnt;
+	skel->bss->ret = 1;
+	if (run(prog))
+		return 1;
+	return skel->bss->ret;
+}
+
+static int do_alloc(struct arena_import *skel, __u32 pg, __u32 cnt)
+{
+	skel->bss->pg = pg;
+	skel->bss->page_cnt = cnt;
+	skel->bss->ret = 1;
+	if (run(skel->progs.op_alloc))
+		return 1;
+	return skel->bss->ret;
+}
+
+static void do_free(struct arena_import *skel, __u32 pg, __u32 cnt)
+{
+	skel->bss->pg = pg;
+	skel->bss->page_cnt = cnt;
+	run(skel->progs.op_free);
+}
+
+static void do_write(struct arena_import *skel, __u32 pg, __u64 val)
+{
+	skel->bss->pg = pg;
+	skel->bss->val = val;
+	run(skel->progs.op_write);
+}
+
+static __u64 do_read(struct arena_import *skel, __u32 pg)
+{
+	skel->bss->pg = pg;
+	skel->bss->val = 0;
+	run(skel->progs.op_read);
+	return skel->bss->val;
+}
+
+static int make_memfd(unsigned int seals)
+{
+	int fd;
+
+	fd = memfd_create("arena_import", MFD_ALLOW_SEALING);
+	if (fd < 0 && errno == ENOSYS) {
+		printf("%s:SKIP:no memfd_create()\n", __func__);
+		test__skip();
+		return -1;
+	}
+	if (!ASSERT_OK_FD(fd, "memfd_create"))
+		return -1;
+	if (!ASSERT_OK(ftruncate(fd, MEMFD_PAGES * ps), "ftruncate"))
+		goto err;
+	if (seals && !ASSERT_OK(fcntl(fd, F_ADD_SEALS, seals), "add_seals"))
+		goto err;
+	return fd;
+err:
+	close(fd);
+	return -1;
+}
+
+static struct arena_import *open_skel(void)
+{
+	struct arena_import *skel;
+	size_t sz;
+
+	skel = arena_import__open_and_load();
+	if (!skel && errno == EOPNOTSUPP) {
+		printf("%s:SKIP:no arena support\n", __func__);
+		test__skip();
+		return NULL;
+	}
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return NULL;
+	if (skel->rodata->skip) {
+		printf("%s:SKIP:the compiler lacks arena address space casts\n", __func__);
+		test__skip();
+		arena_import__destroy(skel);
+		return NULL;
+	}
+	skel->bss->base = bpf_map__initial_value(skel->maps.arena, &sz);
+	if (!ASSERT_OK_PTR(skel->bss->base, "arena_base")) {
+		arena_import__destroy(skel);
+		return NULL;
+	}
+	skel->bss->page_size = ps;
+	return skel;
+}
+
+/* Imported pages are not allocated by the arena and must not be counted */
+static long map_memlock(int map_fd)
+{
+	char path[64], line[128];
+	long memlock = -1;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/fdinfo/%d", map_fd);
+	f = fopen(path, "r");
+	if (!ASSERT_OK_PTR(f, "open_fdinfo"))
+		return -1;
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "memlock:\t%ld", &memlock) == 1)
+			break;
+	}
+	fclose(f);
+	return memlock;
+}
+
+/* Data written on either side is visible on the other one */
+static void test_share(void)
+{
+	struct arena_import *skel;
+	__u64 *shm = MAP_FAILED;
+	__u64 val;
+	int fd, i;
+
+	fd = make_memfd(F_SEAL_SHRINK);
+	if (fd < 0)
+		return;
+	skel = open_skel();
+	if (!skel)
+		goto out;
+
+	/* Import memfd pages 1-2 at test pages 2-3, see page_addr() */
+	if (!ASSERT_OK(do_import(skel, fd, ps, 2, 2), "import"))
+		goto out;
+	ASSERT_EQ(map_memlock(bpf_map__fd(skel->maps.arena)), 0, "memlock");
+
+	shm = mmap(NULL, MEMFD_PAGES * ps, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
+	if (!ASSERT_NEQ(shm, MAP_FAILED, "mmap_memfd"))
+		goto out;
+
+	do_write(skel, 2, 0xcafe);
+	do_write(skel, 3, 0xbeef);
+	ASSERT_EQ(shm[ps / sizeof(*shm)], 0xcafe, "bpf_to_user_pg2");
+	ASSERT_EQ(shm[2 * ps / sizeof(*shm)], 0xbeef, "bpf_to_user_pg3");
+
+	shm[ps / sizeof(*shm)] = 0xf00d;
+	ASSERT_EQ(do_read(skel, 2), 0xf00d, "user_to_bpf");
+
+	/* Pages outside of the imported range are not shared */
+	if (!ASSERT_OK(do_alloc(skel, 0, 1), "alloc"))
+		goto out;
+	do_write(skel, 0, 0xdead);
+	ASSERT_EQ(do_read(skel, 0), 0xdead, "allocated");
+	ASSERT_EQ(shm[0], 0, "not_shared");
+
+	/*
+	 * The data outlives the arena. The arena releases the pages after an
+	 * RCU grace period: sealing the memfd against writes fails while they
+	 * are pinned, so wait until it works (no writable mapping either).
+	 */
+	arena_import__destroy(skel);
+	skel = NULL;
+	munmap(shm, MEMFD_PAGES * ps);
+	shm = MAP_FAILED;
+	for (i = 0; i < 500 && fcntl(fd, F_ADD_SEALS, F_SEAL_WRITE); i++)
+		usleep(10000);
+	if (ASSERT_LT(i, 500, "released") &&
+	    ASSERT_EQ(pread(fd, &val, sizeof(val), 2 * ps), sizeof(val), "pread"))
+		ASSERT_EQ(val, 0xbeef, "after_destroy");
+out:
+	if (shm != MAP_FAILED)
+		munmap(shm, MEMFD_PAGES * ps);
+	arena_import__destroy(skel);
+	close(fd);
+}
+
+/* Freeing any imported page releases the whole import, the data stays in the memfd */
+static void test_free(void)
+{
+	struct arena_import *skel;
+	__u64 *shm = MAP_FAILED;
+	int fd;
+
+	fd = make_memfd(F_SEAL_SHRINK);
+	if (fd < 0)
+		return;
+	skel = open_skel();
+	if (!skel)
+		goto out;
+
+	shm = mmap(NULL, MEMFD_PAGES * ps, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
+	if (!ASSERT_NEQ(shm, MAP_FAILED, "mmap_memfd"))
+		goto out;
+
+	/* Allocated page 0, memfd pages 0-1 imported at 1-2, allocated page 3 */
+	if (!ASSERT_OK(do_alloc(skel, 0, 1), "alloc_pg0") ||
+	    !ASSERT_OK(do_import(skel, fd, 0, 1, 2), "import") ||
+	    !ASSERT_OK(do_alloc(skel, 3, 1), "alloc_pg3"))
+		goto out;
+	do_write(skel, 0, 0x1);
+	do_write(skel, 1, 0x1234);
+	do_write(skel, 2, 0x5678);
+	do_write(skel, 3, 0x3);
+
+	/* Page 2 only: pages 1-2 go away, 0 and 3 stay */
+	do_free(skel, 2, 1);
+	ASSERT_EQ(do_read(skel, 1), 0, "pg1_unmapped");
+	ASSERT_EQ(do_read(skel, 2), 0, "pg2_unmapped");
+	ASSERT_EQ(do_read(skel, 0), 0x1, "pg0_kept");
+	ASSERT_EQ(do_read(skel, 3), 0x3, "pg3_kept");
+	ASSERT_EQ(shm[0], 0x1234, "memfd_kept");
+
+	/* The range can be imported again */
+	if (!ASSERT_OK(do_import(skel, fd, 0, 1, 2), "reimport"))
+		goto out;
+	ASSERT_EQ(do_read(skel, 2), 0x5678, "reimported");
+
+	/* Across allocated and imported pages, then the whole arena is free */
+	do_free(skel, 0, 4);
+	ASSERT_EQ(map_memlock(bpf_map__fd(skel->maps.arena)), 0, "memlock");
+	ASSERT_OK(do_alloc(skel, 0, 8), "alloc_all");
+out:
+	if (shm != MAP_FAILED)
+		munmap(shm, MEMFD_PAGES * ps);
+	arena_import__destroy(skel);
+	close(fd);
+}
+
+static void test_invalid(void)
+{
+	int fd, ro_fd = -1, wo_fd = -1, null_fd = -1;
+	struct arena_import *skel;
+	char path[64];
+
+	skel = open_skel();
+	if (!skel)
+		return;
+
+	/* Write seals are not allowed */
+	fd = make_memfd(F_SEAL_SHRINK | F_SEAL_FUTURE_WRITE);
+	if (fd >= 0) {
+		ASSERT_EQ(do_import(skel, fd, 0, 0, 1), -EPERM, "write_seal");
+		close(fd);
+	}
+
+	fd = make_memfd(F_SEAL_SHRINK);
+	if (fd < 0)
+		goto out;
+
+	/* The memfd must be open for reading and writing, like for a shared mapping */
+	snprintf(path, sizeof(path), "/proc/self/fd/%d", fd);
+	ro_fd = open(path, O_RDONLY);
+	if (ASSERT_OK_FD(ro_fd, "open_ro"))
+		ASSERT_EQ(do_import(skel, ro_fd, 0, 0, 1), -EPERM, "read_only");
+	wo_fd = open(path, O_WRONLY);
+	if (ASSERT_OK_FD(wo_fd, "open_wo"))
+		ASSERT_EQ(do_import(skel, wo_fd, 0, 0, 1), -EPERM, "write_only");
+
+	/* Not a memfd */
+	null_fd = open("/dev/null", O_RDWR);
+	if (ASSERT_OK_FD(null_fd, "open_null"))
+		ASSERT_EQ(do_import(skel, null_fd, 0, 0, 1), -EINVAL, "not_memfd");
+
+	ASSERT_EQ(do_import(skel, -1, 0, 0, 1), -EBADF, "bad_fd");
+	ASSERT_EQ(do_import(skel, fd, 1, 0, 1), -EINVAL, "unaligned_off");
+	ASSERT_EQ(do_import(skel, fd, 0, 0, MEMFD_PAGES + 1), -EINVAL, "beyond_memfd");
+	ASSERT_EQ(do_import(skel, fd, 0, 7, 2), -EINVAL, "beyond_arena");
+	ASSERT_EQ(do_import(skel, fd, 0, 0, 0), -EINVAL, "zero_pages");
+
+	/* The range must be free */
+	if (ASSERT_OK(do_alloc(skel, 0, 1), "alloc"))
+		ASSERT_EQ(do_import(skel, fd, 0, 0, 2), -EBUSY, "over_allocated");
+	if (ASSERT_OK(do_import(skel, fd, 0, 2, 2), "import"))
+		ASSERT_EQ(do_import(skel, fd, 0, 3, 1), -EBUSY, "over_imported");
+	do_free(skel, 0, 4);
+
+	/* Nothing above may leave a range behind */
+	ASSERT_OK(do_alloc(skel, 0, 8), "alloc_all");
+out:
+	if (null_fd >= 0)
+		close(null_fd);
+	if (ro_fd >= 0)
+		close(ro_fd);
+	if (wo_fd >= 0)
+		close(wo_fd);
+	if (fd >= 0)
+		close(fd);
+	arena_import__destroy(skel);
+}
+
+static char *fault_expected;
+
+static void fault_handler(int sig, siginfo_t *si, void *uc)
+{
+	_exit(si->si_addr == fault_expected ? 3 : 4);
+}
+
+/* User space accesses imported pages through the memfd, not through the arena */
+static void test_user_fault(void)
+{
+	struct arena_import *skel;
+	int fd, status, ret;
+	pid_t pid;
+
+	fd = make_memfd(F_SEAL_SHRINK);
+	if (fd < 0)
+		return;
+	skel = open_skel();
+	if (!skel)
+		goto out;
+
+	if (!ASSERT_OK(do_import(skel, fd, 0, 1, 1), "import"))
+		goto out;
+
+	pid = fork();
+	if (!ASSERT_GE(pid, 0, "fork"))
+		goto out;
+	if (!pid) {
+		/* The arena mapping is not inherited, map it again */
+		struct sigaction sa = { .sa_sigaction = fault_handler, .sa_flags = SA_SIGINFO };
+		size_t sz = bpf_map__max_entries(skel->maps.arena) * ps;
+		char *p;
+
+		p = mmap(skel->bss->base, sz, PROT_READ | PROT_WRITE,
+			 MAP_SHARED | MAP_FIXED, bpf_map__fd(skel->maps.arena), 0);
+		if (p == MAP_FAILED || sigaction(SIGBUS, &sa, NULL))
+			_exit(1);
+		/* Test pages 0 and 1, see page_addr() */
+		p[ps] = 1;	/* allocated on demand */
+		fault_expected = p + 2 * ps;
+		/* Set before the store that faults */
+		atomic_signal_fence(memory_order_seq_cst);
+		p[2 * ps] = 1;	/* imported */
+		_exit(2);
+	}
+	/* The watchdog of the runner interrupts system calls */
+	do {
+		ret = waitpid(pid, &status, 0);
+	} while (ret < 0 && errno == EINTR);
+	if (ASSERT_EQ(ret, pid, "waitpid")) {
+		ASSERT_TRUE(WIFEXITED(status), "exited");
+		/* 3: SIGBUS on the imported page, 4: elsewhere, 2: no fault */
+		ASSERT_EQ(WEXITSTATUS(status), 3, "sigbus_on_imported");
+	}
+out:
+	arena_import__destroy(skel);
+	close(fd);
+}
+
+/*
+ * Only a device-dax mapping can be imported by address. This needs no
+ * device-dax device: it only checks that everything else is refused.
+ */
+static void test_dax_invalid(void)
+{
+	char *anon = MAP_FAILED, *shm = MAP_FAILED;
+	struct arena_import *skel;
+	int fd = -1;
+
+	skel = open_skel();
+	if (!skel)
+		return;
+
+	anon = mmap(NULL, 2 * ps, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (!ASSERT_NEQ(anon, MAP_FAILED, "mmap_anon"))
+		goto out;
+	anon[0] = 1;
+	ASSERT_EQ(do_import_dax(skel, anon, 0, 1), -EINVAL, "anon");
+	ASSERT_EQ(do_import_dax(skel, anon + 1, 0, 1), -EINVAL, "unaligned_src");
+	ASSERT_EQ(do_import_dax(skel, anon, 0, 0), -EINVAL, "zero_pages");
+	ASSERT_EQ(do_import_dax(skel, anon, 0, bpf_map__max_entries(skel->maps.arena) + 1),
+		  -EINVAL, "too_many_pages");
+	if (ASSERT_OK(munmap(anon + ps, ps), "munmap"))
+		ASSERT_EQ(do_import_dax(skel, anon + ps, 0, 1), -EINVAL, "unmapped");
+
+	/* Memory with a file behind it is imported by file */
+	fd = make_memfd(F_SEAL_SHRINK);
+	if (fd < 0)
+		goto out;
+	shm = mmap(NULL, ps, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
+	if (ASSERT_NEQ(shm, MAP_FAILED, "mmap_memfd"))
+		ASSERT_EQ(do_import_dax(skel, shm, 0, 1), -EINVAL, "memfd");
+
+	/* Nothing above may leave a range behind */
+	ASSERT_OK(do_alloc(skel, 0, 8), "alloc_all");
+out:
+	if (shm != MAP_FAILED)
+		munmap(shm, ps);
+	/* Both pages, the second one may still be mapped */
+	if (anon != MAP_FAILED)
+		munmap(anon, 2 * ps);
+	if (fd >= 0)
+		close(fd);
+	arena_import__destroy(skel);
+}
+
+/*
+ * An async callback may run in another task, where the import kfuncs must not
+ * use its files or its memory. This one runs in the same task, with a memfd
+ * that can be imported: only the check for async callbacks refuses it.
+ */
+static void test_async(void)
+{
+	struct arena_import *skel;
+	int fd, i;
+
+	fd = make_memfd(F_SEAL_SHRINK);
+	if (fd < 0)
+		return;
+	skel = open_skel();
+	if (!skel)
+		goto out;
+
+	skel->bss->fd = fd;
+	skel->bss->fd_off = 0;
+	skel->bss->src = 0;
+	skel->bss->pg = 0;
+	skel->bss->page_cnt = 1;
+	skel->bss->ret = 1;
+	if (run(skel->progs.op_import_async) || !ASSERT_OK(skel->bss->ret, "schedule"))
+		goto out;
+	for (i = 0; i < 1000 && !READ_ONCE(skel->bss->async_done); i++)
+		usleep(1000);
+	if (!ASSERT_EQ(READ_ONCE(skel->bss->async_done), 1, "async_done"))
+		goto out;
+	ASSERT_EQ(skel->bss->async_memfd_ret, -EPERM, "memfd");
+	ASSERT_EQ(skel->bss->async_dax_ret, -EPERM, "dax");
+
+	/* The same import works from the program itself */
+	ASSERT_OK(do_import(skel, fd, 0, 0, 1), "import");
+out:
+	arena_import__destroy(skel);
+	close(fd);
+}
+
+#define ARENA_EXT_MAGIC	0xa5e0a5e0ULL
+
+/* A kernel supplier, bpf_testmod, imports pages of its own and revokes them */
+static void test_kernel(void)
+{
+	struct arena_import *skel;
+	int released, ret;
+
+	skel = open_skel();
+	if (!skel)
+		return;
+
+	released = do_ext(skel, skel->progs.op_ext_released, 0, 0);
+	ret = do_ext(skel, skel->progs.op_ext_map, 0, 2);
+	if (ret == -EOPNOTSUPP) {
+		printf("%s:SKIP:no bpf_testmod\n", __func__);
+		test__skip();
+		goto out;
+	}
+	if (!ASSERT_OK(ret, "map"))
+		goto out;
+	ASSERT_EQ(do_read(skel, 0), ARENA_EXT_MAGIC, "pg0_shared");
+	ASSERT_EQ(do_read(skel, 1), ARENA_EXT_MAGIC + 1, "pg1_shared");
+	do_write(skel, 1, 0x1234);
+	ASSERT_EQ(do_read(skel, 1), 0x1234, "pg1_written");
+	ASSERT_ERR(do_alloc(skel, 1, 1), "alloc_over_import");
+
+	/* Only the start of the import revokes it */
+	ASSERT_EQ(do_ext(skel, skel->progs.op_ext_unmap, 1, 0), -ENOENT, "unmap_middle");
+	ASSERT_EQ(do_ext(skel, skel->progs.op_ext_released, 0, 0), released, "not_released");
+
+	/* Released by the time the revoke returns, the range is free */
+	ASSERT_OK(do_ext(skel, skel->progs.op_ext_unmap, 0, 0), "unmap");
+	ASSERT_EQ(do_ext(skel, skel->progs.op_ext_released, 0, 0), released + 1, "released");
+	ASSERT_EQ(do_read(skel, 0), 0, "pg0_revoked");
+	ASSERT_EQ(do_ext(skel, skel->progs.op_ext_unmap, 0, 0), -ENOENT, "unmap_again");
+	if (ASSERT_OK(do_alloc(skel, 0, 2), "alloc_after_revoke"))
+		do_free(skel, 0, 2);
+
+	/* A BPF free releases the pages first, the revoke finds them gone */
+	if (!ASSERT_OK(do_ext(skel, skel->progs.op_ext_map, 2, 1), "map_again"))
+		goto out;
+	do_free(skel, 2, 1);
+	ASSERT_EQ(do_ext(skel, skel->progs.op_ext_released, 0, 0), released + 2, "freed");
+	ASSERT_EQ(do_ext(skel, skel->progs.op_ext_unmap, 2, 0), -ENOENT, "unmap_freed");
+out:
+	arena_import__destroy(skel);
+}
+
+void serial_test_arena_import(void)
+{
+	ps = sysconf(_SC_PAGESIZE);
+
+	if (test__start_subtest("share"))
+		test_share();
+	if (test__start_subtest("free"))
+		test_free();
+	if (test__start_subtest("invalid"))
+		test_invalid();
+	if (test__start_subtest("user_fault"))
+		test_user_fault();
+	if (test__start_subtest("dax_invalid"))
+		test_dax_invalid();
+	if (test__start_subtest("async"))
+		test_async();
+	if (test__start_subtest("kernel"))
+		test_kernel();
+}
diff --git a/tools/testing/selftests/bpf/progs/arena_import.c b/tools/testing/selftests/bpf/progs/arena_import.c
new file mode 100644
index 0000000000000..9f7f6f63432f5
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/arena_import.c
@@ -0,0 +1,170 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 NVIDIA Corporation */
+
+#define BPF_NO_KFUNC_PROTOTYPES
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf_arena_common.h>
+
+#ifndef EOPNOTSUPP
+#define EOPNOTSUPP 95
+#endif
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 9); /* number of pages, page 0 is left unused */
+} arena SEC(".maps");
+
+struct elem {
+	struct bpf_task_work tw;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, struct elem);
+} works SEC(".maps");
+
+int bpf_arena_import_memfd(void *map, void __arena *addr, __u32 page_cnt,
+			   int fd, __u64 off) __ksym;
+int bpf_arena_import_dax(void *map, void __arena *addr, __u32 page_cnt,
+			 __u64 src) __ksym;
+int bpf_task_work_schedule_signal(struct task_struct *task, struct bpf_task_work *tw,
+				  void *map__const_map, bpf_task_work_callback_t callback) __ksym;
+/* bpf_testmod, which imports pages of its own */
+int bpf_kfunc_arena_ext_map(void *map, void __arena *addr, __u32 page_cnt) __ksym __weak;
+int bpf_kfunc_arena_ext_unmap(void *map, void __arena *addr) __ksym __weak;
+int bpf_kfunc_arena_ext_released(void) __ksym __weak;
+
+char __arena *base;	/* in:  user address of the arena */
+__u64 page_size;	/* in:  page size */
+__u32 pg;		/* in:  arena page index */
+__u32 page_cnt;		/* in:  number of pages */
+int fd;			/* in:  memfd to import */
+__u64 fd_off;		/* in:  byte offset in the memfd */
+__u64 src;		/* in:  user address of the pages to import by address */
+__u64 val;		/* in/out: value written/read at the start of page pg */
+int ret;		/* out: result of the last operation */
+int async_memfd_ret;	/* out: result of the memfd import in an async callback */
+int async_dax_ret;	/* out: result of the device-dax import in an async callback */
+int async_done;		/* out: the async callback has run */
+
+#ifdef __BPF_FEATURE_ADDR_SPACE_CAST
+const volatile bool skip = false;
+#define ARENA_OP(stmt)	stmt
+
+/*
+ * Page pg of the tests is arena page pg + 1. Arena page 0 is left unused: its
+ * address is NULL to the kfuncs when the arena starts on a 4GB boundary.
+ */
+static __always_inline char __arena *page_addr(void)
+{
+	/* Programs that only dereference arena pointers must still use the map */
+	asm volatile("" :: "r"(&arena));
+	return base + (pg + 1) * page_size;
+}
+#else
+/* Arena pointers need the compiler's address space casts, the tests skip */
+const volatile bool skip = true;
+#define ARENA_OP(stmt)
+#endif
+
+SEC("syscall")
+int op_import(void *ctx)
+{
+	ARENA_OP(ret = bpf_arena_import_memfd(&arena, page_addr(), page_cnt, fd, fd_off));
+	return 0;
+}
+
+SEC("syscall")
+int op_import_dax(void *ctx)
+{
+	ARENA_OP(ret = bpf_arena_import_dax(&arena, page_addr(), page_cnt, src));
+	return 0;
+}
+
+static int import_cb(struct bpf_map *map, void *key, void *value)
+{
+	ARENA_OP(async_memfd_ret = bpf_arena_import_memfd(&arena, page_addr(), page_cnt, fd,
+							  fd_off));
+	ARENA_OP(async_dax_ret = bpf_arena_import_dax(&arena, page_addr(), page_cnt, src));
+	__sync_fetch_and_add(&async_done, 1);
+	return 0;
+}
+
+SEC("syscall")
+int op_import_async(void *ctx)
+{
+	struct elem *work;
+	int key = 0;
+
+	work = bpf_map_lookup_elem(&works, &key);
+	if (!work)
+		return 0;
+	ret = bpf_task_work_schedule_signal(bpf_get_current_task_btf(), &work->tw, &works,
+					    import_cb);
+	return 0;
+}
+
+SEC("syscall")
+int op_ext_map(void *ctx)
+{
+	if (!bpf_ksym_exists(bpf_kfunc_arena_ext_map)) {
+		ret = -EOPNOTSUPP;
+		return 0;
+	}
+	ARENA_OP(ret = bpf_kfunc_arena_ext_map(&arena, page_addr(), page_cnt));
+	return 0;
+}
+
+SEC("syscall")
+int op_ext_unmap(void *ctx)
+{
+	if (!bpf_ksym_exists(bpf_kfunc_arena_ext_unmap)) {
+		ret = -EOPNOTSUPP;
+		return 0;
+	}
+	ARENA_OP(ret = bpf_kfunc_arena_ext_unmap(&arena, page_addr()));
+	return 0;
+}
+
+SEC("syscall")
+int op_ext_released(void *ctx)
+{
+	ret = bpf_ksym_exists(bpf_kfunc_arena_ext_released) ?
+	      bpf_kfunc_arena_ext_released() : -EOPNOTSUPP;
+	return 0;
+}
+
+SEC("syscall")
+int op_alloc(void *ctx)
+{
+	ARENA_OP(ret = bpf_arena_alloc_pages(&arena, page_addr(), page_cnt, NUMA_NO_NODE, 0) ?
+		       0 : -1);
+	return 0;
+}
+
+SEC("syscall")
+int op_free(void *ctx)
+{
+	ARENA_OP(bpf_arena_free_pages(&arena, page_addr(), page_cnt));
+	return 0;
+}
+
+SEC("syscall")
+int op_write(void *ctx)
+{
+	ARENA_OP(*(__u64 __arena *)page_addr() = val);
+	return 0;
+}
+
+SEC("syscall")
+int op_read(void *ctx)
+{
+	ARENA_OP(val = *(__u64 __arena *)page_addr());
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
index 86d25638a7278..57f56bd01bbf2 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
@@ -1607,6 +1607,91 @@ __bpf_kfunc void bpf_kfunc_call_test_sleepable(void)
 {
 }
 
+#define ARENA_EXT_MAGIC	0xa5e0a5e0ULL
+
+/* Pages that the module imports into an arena, one import at a time */
+static struct {
+	struct bpf_map *map;
+	u64 addr;
+	atomic_t released;
+} arena_ext;
+
+static void bpf_testmod_arena_ext_release(struct page **pages, u32 page_cnt, void *priv)
+{
+	u32 i;
+
+	for (i = 0; i < page_cnt; i++)
+		__free_page(pages[i]);
+	kvfree(pages);
+	atomic_inc(&arena_ext.released);
+}
+
+/* Like a paravirt transport: map pages that the module keeps into an arena */
+__bpf_kfunc int bpf_kfunc_arena_ext_map(void *p__map, void *addr__ign, u32 page_cnt)
+{
+	struct bpf_map *map = p__map;
+	struct page **pages;
+	u32 i;
+	int ret;
+
+	if (!page_cnt || page_cnt > 16)
+		return -EINVAL;
+	if (arena_ext.map)
+		return -EBUSY;
+
+	pages = kvcalloc(page_cnt, sizeof(*pages), GFP_KERNEL);
+	if (!pages)
+		return -ENOMEM;
+	for (i = 0; i < page_cnt; i++) {
+		pages[i] = alloc_page(GFP_KERNEL | __GFP_ZERO);
+		if (!pages[i]) {
+			ret = -ENOMEM;
+			goto err;
+		}
+		*(u64 *)page_address(pages[i]) = ARENA_EXT_MAGIC + i;
+	}
+
+	ret = bpf_arena_map_ext_pages(map, (u64)addr__ign, pages, page_cnt,
+				      bpf_testmod_arena_ext_release, &arena_ext);
+	if (ret)
+		goto err;
+	/* Until the pages are revoked, also when BPF frees them first */
+	bpf_map_inc(map);
+	arena_ext.map = map;
+	arena_ext.addr = (u64)addr__ign;
+	return 0;
+err:
+	while (i--)
+		__free_page(pages[i]);
+	kvfree(pages);
+	return ret;
+}
+
+__bpf_kfunc int bpf_kfunc_arena_ext_unmap(void *p__map, void *addr__ign)
+{
+	int ret;
+
+	ret = bpf_arena_unmap_ext_pages(p__map, (u64)addr__ign, &arena_ext);
+	if (p__map == arena_ext.map && (u64)addr__ign == arena_ext.addr) {
+		bpf_map_put(arena_ext.map);
+		arena_ext.map = NULL;
+	}
+	return ret;
+}
+
+__bpf_kfunc int bpf_kfunc_arena_ext_released(void)
+{
+	return atomic_read(&arena_ext.released);
+}
+
+static void bpf_testmod_arena_ext_exit(void)
+{
+	if (!arena_ext.map)
+		return;
+	bpf_arena_unmap_ext_pages(arena_ext.map, arena_ext.addr, &arena_ext);
+	bpf_map_put(arena_ext.map);
+}
+
 struct bpf_kfunc_rcu_tasks_trace_data {
 	struct rcu_head rcu;
 	int *done;
@@ -2014,6 +2099,9 @@ BTF_ID_FLAGS(func, bpf_kfunc_call_test_destructive, KF_DESTRUCTIVE)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test_static_unused_arg)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test_offset)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test_sleepable, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_kfunc_arena_ext_map, KF_ARENA_ARG2 | KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_kfunc_arena_ext_unmap, KF_ARENA_ARG2 | KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_kfunc_arena_ext_released)
 BTF_ID_FLAGS(func, bpf_kfunc_call_test_call_rcu_tasks_trace)
 BTF_ID_FLAGS(func, bpf_kfunc_init_sock, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_kfunc_close_sock, KF_SLEEPABLE)
@@ -2685,6 +2773,8 @@ static void bpf_testmod_exit(void)
 	while (refcount_read(&prog_test_struct.cnt) > 1)
 		msleep(20);
 
+	bpf_testmod_arena_ext_exit();
+
 	/* Clean up irqwork and tasklet */
 	irq_work_sync(&ctx_check_irq);
 	tasklet_kill(&ctx_check_tasklet);
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h
index 0a7df17986033..2ab4adcccdedf 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h
@@ -323,6 +323,9 @@ void bpf_kfunc_call_test_mem_len_fail2(__u64 *mem, int len) __ksym;
 
 void bpf_kfunc_call_test_destructive(void) __ksym;
 void bpf_kfunc_call_test_sleepable(void) __ksym;
+int bpf_kfunc_arena_ext_map(void *p__map, void *addr__ign, u32 page_cnt) __ksym;
+int bpf_kfunc_arena_ext_unmap(void *p__map, void *addr__ign) __ksym;
+int bpf_kfunc_arena_ext_released(void) __ksym;
 int bpf_kfunc_call_test_call_rcu_tasks_trace(int *done) __ksym;
 
 void bpf_kfunc_call_test_offset(struct prog_test_ref_kfunc *p);
-- 
2.56.1

