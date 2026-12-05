Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465217;
	b=EIBf7TEojzTdaO1uFctYM+Q/W42doegHA+AHWLibs65BG7tg4a4EyDpHxVG5JkcJielb
	 UUQNHpB3HIpItmabrbaa85Ezp13g+CZPzE0DRGwGjzuiq+j2xJVF+3lCw4tlHIFvG1Y+B
	 Cp9wuQjgp4SAGvFSQyPGp3rRfERzMAmzEvldZxDysnTL+Gp4oeWqMBPoyYijNZsh7Et9k
	 yqsdaKCgA6036QXUUWPFG8oJKkLxLt0IuDPZxPRpS0QNjqkSCOX5myxfnqqX4+qQJqYrj
	 fBLoCuud+Qr17P3voLPISWew5zI8lI/Wuof30XSXHoZJ7q1vzUjCFoX9parsV5WU0MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465217;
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
	bh=scDFhlS7YR2vrL1/dL7/BRDnIDhyXmRtLUp4hATcbiw=;
	b=o3C1pfVYrF+kJShlF+clmZUd7C4hCdn2n2nDPax0hqR5TZdwMG7HJZig8zmGbCHJLLgN
	 sa6VdzXqaODY7OI+IL7qGJ7KyHIrzRxuodulaa5q3JUv2GqpbLbjDtdpJmatan7uIiCHn
	 1Amu/dGDB2uKvBL1e63tWM47Y+sWvswo8a68ejxBcfSV/Efp7S4nF/Awp1FY0o6RYLG+4
	 VLI5p2SEJqSmqjIbFe1U7Q37ZIiasGbWGX5dQkMee3EE98YCZgrWijvSbMIXQvtQ5yDZt
	 mA1/T7wpRe3p4Cy7Y9bR5TSImcLiS6BfzNf2uqD6iZuk0MQ5za6LqsAoVP5ns1wRdfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pij7vjua;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.61
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010061.outbound.protection.outlook.com [52.101.193.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67FF606A32F;
	Sat,  5 Dec 2026 10:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67FF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pij7vjua
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ut/PMsjnMzpd4fkUAFXiQRqpA2ASEQsgCsLfgqZNPzbjJrXJe+YIrFUXOz737P4DI+nPtgfeNSjxeSnB6cpd/5EDhpXLgE8XbxBQcsX5Yvwhzs4jo00gzJuLSJQyEPpigPhCaPP52PsSfFwlrNdNKUJpJBvsLcwMIx1yoLg9dUpCv5YpQVOmlaQn1ZoIBENSPYB6csdUVrA8oga3lCclIzlbxdvBQklQFuegSCopQmRQ91mkM79pNe7IPbg6acw+OzvOXE4pTGTQVCGJtmUJsH4oXpgUjQafmnp2OMmvU1fzbVaVKelWqk/JFWOB4sanGeFjmW6WItA0VxaNSTGHZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=scDFhlS7YR2vrL1/dL7/BRDnIDhyXmRtLUp4hATcbiw=;
 b=DauQcwj/n8GVyWiG25ouRFHCqKbxDGKR/r5joFM1IAhZ4ZAEZ7avpwSluKWLCCTUiLufQalWFCqHby1cuoqgpJDwOdPkEQFhvM86ZlUvxwtfvhDPwm8Ela0dPiO9Cw4wVSNFiBntTvfn1nIZvMOjm/OEa6mofZZ6E8PCQEA1xzzbai5zPACWMhudYsYdX9QljvtJ7etj3Pg/b5gvYgGAedg0JSxGl7Y1CPemerHgD0JGAia4IC/H7E7Lje629vzT1vMi8P7jDDP0vOQK00j4fMl11yale5pUX7bK4B0UiSlaZelRs052NjLZJexbrmLD0vncy/yHL6SctF3A7l/EbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=scDFhlS7YR2vrL1/dL7/BRDnIDhyXmRtLUp4hATcbiw=;
 b=pij7vjuatosy7bMx1rUoDmTMa+I6fsujkELz7PsxVBBuxBay8KigQVNbCoF4QRt5pY7E7ic4hYOeQW5ngzwiqX61TcKn6tRaauPdv+zICv4U9WOtK+nNZ1ReHbu/LWJoTsZA5zQEcIZcalxn5ykWf691Ld+lqr3TdMSjc5jryuonM5OluN2rb/kHmZcRm27gZr6Uo2NMa8fWlrRJgpiZVzL8E9HxivEQJ5RNG6K4GeTGI/7qWaH7CSPg5zJqwUl9Utkz9O6D5IQ7Iuh8zK9zVcNM+nXBzKbLx0NgBVDagllvYRKFLkJ0d6I9cs36WenJZFJG0j/rs2dVjugMQj/Vsg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CY5PR12MB6083.namprd12.prod.outlook.com (2603:10b6:930:29::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 10:06:51 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 10:06:50 +0000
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
Subject: [PATCH 1/6] dax: Declare inode_dax() in linux/dax.h
Date: Sat,  5 Dec 2026 11:03:57 +0100
Message-ID: <20261205100518.687948-2-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205100518.687948-1-arighi@nvidia.com>
References: <20261205100518.687948-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1P293CA0030.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:3::17) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c4b76f8d-b526-4506-4d1f-08df52b77a84
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|18002099003|56012099006|261026121527099003|261021123027099003|261021121427099003|10067099003|261102123227099003|261102130727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	b7ePRRpFDejlyYLQNrSpmeUufha4b/9lmEwHdB53Gb6Ik1MxjnLpRQnccRFOZi0zWCay7VcXNo94Vjd9OXtOEMzZ46TuIIVA3ykIfzsz19rjzAykJVXexF2Vhq2p2H+79RdJ1N1vFyqAmGkLhDJlyNOHVQoD0ucyFEtOsB9GwT82oN2kPswdfUdz7dpPkdEvXErBnAij/oufbqV6g5O7+/1xa7mQ0DXsYAVuGIAJDWHST8oufVV+WiLQqKJaoT6yPTJgtI4y9hkx66oI9yKI147Ygukgcwi7Q26xJQsk+TkSDtuiIB+YrDT0sbVcWpsZLthRAm1CMBjlo+A5K68BY16bHydLY1f4LFT5wFC8UaJVapmysrlQXmAUt3vML6xi17Bm8mnrwlUnjcuwdWLqbzB1ZE/ftbueBntMlrff7JZWlNwBg6NVusaaLb3X3XtGA+2L8Q3XSAZVfcx1nHhm41eB58WHXflaKlcRVuiFQ6UTDVLPwoomIvs/Ad7kdLWavThZTlgaaJPlzpj8ISne4HUCkP7PI/GxO75JokNAvcksbsBBzzFVolGZSME7lNcXdA5YdVC0Wpo8n/ZxFPrMNnQBlFE6lcZMuOF79GxGshbxFBJGLzGQzHOBXGUipqG02AcUgLe4JihvTg7hO2ASqX5UlHQkYhJMFdk4TpA4mGw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003)(261102123227099003)(261102130727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?leEbjDtk5+1u8wSFPtiGmDN8+iK3OR2tbT05NtynTwXkRgrXV9RI1O4fx3+2?=
 =?us-ascii?Q?EV18bTTwWkoEV8SH6Z4fHGVlt89ub23FjDSuMqCZXOAktYRysoCCofHqywBW?=
 =?us-ascii?Q?n+BMFY2Gtww4CAR1uyYdj713QycNlgW4Zno9/cPESlAp6Pki2vIEoMINRqq4?=
 =?us-ascii?Q?1st90506vKdPw/2M2yGZuJ66L1OeacfUgbGI9Xa0X9laat1xMXdC0KKyMzNA?=
 =?us-ascii?Q?ezcoEiZ8Fz12Vr810iGjL9AvFbrhAPZS0EQITNleGwJLHfYvrIH86FYS+IOM?=
 =?us-ascii?Q?kzEMrvfW5CEI456RzXPpS1nB13E1u/v1J+IUlERi4xfoF7qB3gTsf6EoI/8l?=
 =?us-ascii?Q?zBs4NT9Z5p/HGcxOQS35ciYH+DSRxIpnGh8DhJ2gJRqdundK1wN8nlAqF/gT?=
 =?us-ascii?Q?2HPTWx8SmWqtTEtseFTsvNKUjTe6PNn/ANG74CJyHmtedvCXHj2ZtLzLLuUE?=
 =?us-ascii?Q?Cu4AFBpepQ3z0GXcpTL0lq8AlNX5T6+isAreIUsiXLpTQYR28j+j8i4A+wAc?=
 =?us-ascii?Q?ZvW4WOzmAJHgynZqTkgPXJ0OT0X0i4m0+xezwYtsqee5DyMtgH3srgFFIefH?=
 =?us-ascii?Q?lGCGcxTEh/ZIHQX7uOMJL2DnYr/ObexIg9iy99o1scYqGYQBK6SeftsWWqi+?=
 =?us-ascii?Q?KbdCJM0t1bfPjBa5eaMkMW+3OZzM+WKJnheGFR1hZ+hJZ7RY0qtKo3xMzsjt?=
 =?us-ascii?Q?0Z795UCbJLr0W/UyWM8Bs3ugdQF5jZmEPOtOOpyWQ47x1K+jFzEwE1KAryZH?=
 =?us-ascii?Q?ki8l+t9e53nYQAFOgzTkNCAbLt9A/IdiEVJgzIgtQbyfr8UFH1TCobnFeTjI?=
 =?us-ascii?Q?1HjEP2dD/YdX8uApcTJUJO20Jux02nwVEvmr5VDDaGtaDIIKwgpxm0sKMOnV?=
 =?us-ascii?Q?4LWJKAt0v1uVWIU0njqYSoyQZxJ73nTGsS1p46v0DR/8dp0IiPba2/iuedvC?=
 =?us-ascii?Q?o2o9sdJ7K5J2Ceey0twtS572itmVKGxXF1ncA1nDg/PlS4ULNvKSDcuvIJGO?=
 =?us-ascii?Q?Ugv62Jj6i2rlnW8PZmMYp7Xq8fD0bVZg6aSuFtcccajWmVcrn59TU9OovSju?=
 =?us-ascii?Q?Kxwo0dOkBdtIL1WzE1pop5c8BzmrHcYLpoOz2OStLwNaLE8FR5qzMOoVPa3g?=
 =?us-ascii?Q?ogK4LrhVvCHnQxQnUkFTxcnQwjwuBAX4zwbMPE5WAbQVoeLx4M4ZTwJKfPC/?=
 =?us-ascii?Q?sEhbXLz4R6kRT+XkTbw3KCeADDI9k8cBcGBQr9PtjyiaGNfA6WKaFUixV3sV?=
 =?us-ascii?Q?yEXKuie/v5+CmgSAr7O6utwzRIbXh0UX0pHunz/KLdLvzi6RDXvMv3ZDqIdd?=
 =?us-ascii?Q?Bzcso8A376f3A9InM3FiEzhNsyQpdSjQE4V6ugCvp5vlK9M99IYk6QpjhNwR?=
 =?us-ascii?Q?N0llcsg2klpX5eRZdvX5VhOgVNtKqpcTGZ9ifuc0ifQgIT5nR4uDHWgMRvhn?=
 =?us-ascii?Q?Ecg8iPAQb2gISsS8fL+tuYsK6lY3MROVyMXQHLYEX7zVZU20I9hoDxIvxfSN?=
 =?us-ascii?Q?mgjLGDS4YsgH7TYuUtiOAEY4WV/QYPInGYHC4Fkj5PBRgxyIaCtUpRLuMqd6?=
 =?us-ascii?Q?6juwj8LIndzUEtxYbqO5Ul7bqLNv3eOneNRip7sKSrnMZJUt6rJLc9+BpnAV?=
 =?us-ascii?Q?S9d+nk1840PSUAFEVn415tlEIkxmOUu2VkDhAWnvTzbM1N4baA1qlOsxmsr/?=
 =?us-ascii?Q?9kaSBcFERkxa3y4lQCmJsrbxBQXfqEoOEpznNradfu5ceGBW0Ta9UQ/zIieM?=
 =?us-ascii?Q?FpfMj5BeIw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4b76f8d-b526-4506-4d1f-08df52b77a84
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:06:50.1588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F4z26QO7ECODmYkJizCg5igNy2CLRpdaodUi3LOIPaDrrCzSzGcIGSuy0qNwMnKKFkDauFCZpPw1+gJaxjMFsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6083

inode_dax() is exported, but it's declared only in the private header of
the dax drivers, so code outside of drivers/dax can't use it to find the
dax_device of a device-dax file.

Move its declaration to linux/dax.h, next to dax_alive(). This will be
used to import device-dax pages into a BPF arena, which has to check that
the dax device is alive before it pins the pages.

No functional change.

Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 drivers/dax/dax-private.h | 1 -
 include/linux/dax.h       | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dax/dax-private.h b/drivers/dax/dax-private.h
index 607a53a91f58b..dce13ca20ecf6 100644
--- a/drivers/dax/dax-private.h
+++ b/drivers/dax/dax-private.h
@@ -11,7 +11,6 @@
 
 /* private routines between core files */
 struct dax_device;
-struct dax_device *inode_dax(struct inode *inode);
 struct inode *dax_inode(struct dax_device *dax_dev);
 int dax_bus_init(void);
 void dax_bus_exit(void);
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e4d4088..d5f9a1ca03212 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -235,6 +235,7 @@ static inline void dax_break_layout_final(struct inode *inode)
 }
 #endif
 
+struct dax_device *inode_dax(struct inode *inode);
 bool dax_alive(struct dax_device *dax_dev);
 void *dax_get_private(struct dax_device *dax_dev);
 int dax_set_ops(struct dax_device *dax_dev, const struct dax_operations *ops);
-- 
2.56.1

