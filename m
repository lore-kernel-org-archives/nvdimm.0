Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236058;
	b=HWMUvNrnoE7WA4QygcfaCY+gjmTEHMJguzBNyL9A7Vd/faXpAF9cm8miWSKBzL1yweaz
	 xxEbu4u3V95bWrXa65rpzqjm6DPwtDMOxhY52CVo2ublczZgK8by4m3Vl9O+gKBqlMIpo
	 c+jKyj5KyMnHPqVjc/sqEJ431i2kNJDxmf98JOxyvBWiEKPvx+4y6iVG0Q+M3ycEfb9Zp
	 Png173lhsgip3XNXlMp93ZSv10MS68Ek4d3gMGRlfgaNKZLl6DT2VaTL5kJs2+xBli6dn
	 SZGnf0tBdAmCxGfRsz0yXik6o9NKTP0S2KFsX/Jrwkx/TQ1+i2gZMRcehUW3eUKYAyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236058;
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
	b=DmZddyO8TRBV5jtdWx6zatY9as5dQv4h/jVQpqHrPmtV53D13QfiTB/Ip6dL49sef8Qj
	 jh0+lPp8P1n6sxSUf3BZ0qEjXIBG+R8zfR4+cF5YjVyJ68SsdkiutDyVgvbj7dO1p+TD1
	 YkEF78PcQnEH5yisFhp5FqiiGV/swDsjtd0itddKH+VkNLHMynYEAmEoNZI5/6ecScUK9
	 KQIUNMSfEiOh/3eiFj4MVKygcwQO8zsvG1o1C+97eUkNsYGTaCR4LH6kNzEHOgNXpcJIp
	 HiI74o4P2pUeIY/sQ50RwKloLcoEbrjAkIvnc2FaQtRuWsUGmGeFdqfbGWX8ziwSaNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="aNz/RbTg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013048.outbound.protection.outlook.com [40.93.196.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DBC606A6AD;
	Wed,  2 Dec 2026 18:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DBC606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aNz/RbTg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KEQzgusCpQHk+UJ/6tpYDztPpOeWDPfL/8dpl9IiZsO5DkOABWPMXqWHTCzUOViR4rfDkcwDesd5aWMBLXywSCyojtMaWyzlwl+LX1iI3qYCelQqex6hHZQBNmyJRs4o9EXjXLVtyoEkV5xKrGzyxCat91hexvLsmeE4jurO8ad4t/VO1BXVlzdCzUI3y60/e+SwelEFIesGxvcaed39w2ZiO6NYrvJHpy5WUzbhjs4O+sfTUAVurwSzsBsOhZlAYF2qMA6o0Y10wgpwlSQmQplJrA5xFFwyxkgBMcCsRtMUI5V+d86fAyBHu2DPEmUfXRMBDFaKwlJv33t/gMHCLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=scDFhlS7YR2vrL1/dL7/BRDnIDhyXmRtLUp4hATcbiw=;
 b=WFykSlLnZXeF1nfPyCF5H5dp/Zqp/zoaxHGSEWS5MZJYvk5SDoGxCEsaBBFyR8dtxz4QLh3MuWdj37P0Nb0530h4TFSQxAHJyFQc0LhSoy0TZx9OcbmXYDs7EPbDXkqtiGOH6Xugoa86A8knNskQN336TdNvLiCYWiDf6evtkWC1gUGOk+1V9kxMDCiiFbHl6CX0P3NlFHmSYHDGSdMF1GkTTzXXnCbnmV1jvdf5qoUb5yo3JnYbKnGj4Pv0g617t1msnPei8X6L4THRlhoe9I9ERtv8wOl83sXkg9BT/9wrH9lom22n0dcnUI40M7y18bk+pjXeTEVwW9N5vXoAzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=scDFhlS7YR2vrL1/dL7/BRDnIDhyXmRtLUp4hATcbiw=;
 b=aNz/RbTgPbsrPz14Xjfb9ctEivFTnEgsww4OBFr3HXub489D7LSNgS99O3Yq8UVbTbBtKf0XHwa+N3dulgzWQTt22aKQMmN5uCjrRoYWlM3nXg3ZrOxHC0JFYL0hO5esM/0Ywd8aWJ9XbB39GGtQn2h7Pnm5yrOrCm7HxSNlBSsxN2I4pqmG/LvAt3rfKaOeyoljTrpyG1Op49kdAdWHdZmaik4j1NCms0oFeOe7NvMDPrcVqEN5UkUjMvNLUSKsX4seDT6Ehe0ewz1HH1ShT2nIeY3Ocaz7GsIX+wn13/NqizfJYa4DVXbjQFk3XVvhTgz7Nss1lypeqppm2sG47w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DM4PR12MB6086.namprd12.prod.outlook.com (2603:10b6:8:b2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:27:14 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 18:27:12 +0000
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
Subject: [PATCH 1/5] dax: Declare inode_dax() in linux/dax.h
Date: Wed,  2 Dec 2026 19:23:13 +0100
Message-ID: <20261202182648.2239421-2-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202182648.2239421-1-arighi@nvidia.com>
References: <20261202182648.2239421-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA1PR04CA0011.namprd04.prod.outlook.com
 (2603:10b6:806:2ce::18) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3953ebfb-3772-4249-8d2f-08df50a1e1ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	9OUROQkKhOE3uNgBiePp8vZY4KSAg5kiQhqH0cyZYOSzYpNKkXgKhGKc3ey3avRMMtOf+ADX6kCW1YiYAsDxITqUhVcKErlM4LhVW3wQfIRwIE0QFlsu5g09eQdqM/uFl7qr5pBArofOMqF8gDfabAYmjKlv4jXrealis1R0kBpTj/oFLF+IjACwy0ko0tp6MBoVp3byGtt1t/nfxNiujp4ROISWF3DbJjeUOghsA8lAyvNTiqcPGagTNCVLFvFKiYkArz3LoXLxyZDDeW+RnJqEZDnOc5Wvpegqq4uG0dLCAPej++maUZ2pgGPly1GLk7dLatDT2v3RwWkVxaCtCMkBlu/VmJwM2JHgw7CSWfqX1mGg6TyJYr3VJo2txWEIHVg+C/v0jplZ09wLoiXo2Yy+Ent3zIjjswpkPi6SShjVCoCZC4MhJJNmQ+SEnvMuLLVmibh+AAFkBVS1HF0ORSgwh/iRRvwTW9r9KgbtS4Z2I5pakLUWDzp9UGpYRf8Pn+a3IzmO+bzvgEUGicicYHK8M6xnCnCRaGljMX2kSQsiHLEs+P0G9dZ4XWfu8uxA2jMkfqdy7Dex8XSn11K+qEGjAtvJWD0/ogJ0AdDARmGYXFQpskTKcPXv/xtvEHDsX7K1ed08bBot5UemyuN938SL5iydiCQpF9ZhBymjwDI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3tDgpG8HO4+ASF9Bh5KezOmE9eIcqbjCHu55AwX/S9vNhUOt+Z6WDew7lqal?=
 =?us-ascii?Q?AgU4Q0ZeMS5v2LnuWth9p578cYNIFJKAF3Y4rBmfqqjdozdS742qWhBdwfuT?=
 =?us-ascii?Q?uUjz5gA/V/foX957F8y2phAs1iowujkH7f9y/Mv96r3tr9EG3tH003/RM0Hy?=
 =?us-ascii?Q?VxpyKiwfHKvDLZI97EqGt60ObNrezskQAUXG+AiIkSEgx2E9hau32kagfT1k?=
 =?us-ascii?Q?mWlyjv6A+vj5GZPrHrIN+7sAEmFTpbnccvTZMxVAxFYbQQaMF74F2WZOXLAf?=
 =?us-ascii?Q?b0xS6+6PiAwtGsQF89Ifo2WkfFgZohGd/bTMo4N3lGfneHzIt4Gs/Nv1aDTI?=
 =?us-ascii?Q?gGiJFBVqP02I7t60mLMWF3PZy/HUtP2mAWdxKp7oTiVpyVOJ3/71RziJZI2A?=
 =?us-ascii?Q?AXbLKwMrEmJAsje84IGFyH0hacRqU7PpQZ5yJ60HjjyymaKLI8wE7qIUED6y?=
 =?us-ascii?Q?wwI4UxwAJoiddwj/lANLMx8PdzI2XMylLAa0e49Sw9aGzWB3UCDoMkdTsPsC?=
 =?us-ascii?Q?C8oygk6n+I9pZVrctulCSMV2T+cxRFutaJGoANsmfT0299z8UK/vw+BoSabn?=
 =?us-ascii?Q?pCQimZGSDdLcDx3RTDOePEftuuE4PFim7hIp2PkDS6WxbsGNgJyX6/XCiRRc?=
 =?us-ascii?Q?nl7BdP/z70rga/hNzbOum2SHoEZluVVDOrUoZnAemJoudNNCdJbESkAUKAar?=
 =?us-ascii?Q?Qn6hgfc0+sRsaM7UifTYDLknYKXujsvyQ3MaLF1Nok7OmKiwtWTGeFrpL9lb?=
 =?us-ascii?Q?6sbTiYS3+WPbkBOLJlUS8Uoyutp0KXb7C3tgvVzO6Ua5xPTHcY9PjlD/+yJw?=
 =?us-ascii?Q?sgHlFj+ele6IuFAEe0qFbtE+mZ73j1NNRb6LNXHpWRA08XUmFACDax0lkLHd?=
 =?us-ascii?Q?EnDOw5EVgbUo9/N8Jek9dPf9CdX3VYdZJ5wMXMfP5SEos/WHRWBHqKiwOSD5?=
 =?us-ascii?Q?cMfPDCAIR8rCTqMM09LN9Op8uqMJXmnRGSEqLRTMsT8JiqcU3lsNmUVmEavr?=
 =?us-ascii?Q?4QtJ1Actw5vIuIqVJUyIusWoPkyF6m3nWf07I/zX3aPCAlx0c1Qr+A1xuHhk?=
 =?us-ascii?Q?GjysYDt9jWhiiFDwtNJ+xhLLAIXqFaIZ7XWE4xOnonm/2YdC9DumYJ2Uvaqh?=
 =?us-ascii?Q?EW40jLBpXMdTBhvNaBLkfCMxUtsqwnQIMScuW7ISGIfYXLh+1ipc1fhxxq8G?=
 =?us-ascii?Q?smRqtcSE2f+CZwpATUYLEShw0toSlGw/9hm40WsZEIUTqEoopKLc7CD6a4oT?=
 =?us-ascii?Q?8hWmv5wYTQ1tISd0XZFGS0vQfJgMoqoJgKbYRULfj/yY0J53xGLpwWlDUk5T?=
 =?us-ascii?Q?2wre8xAnjcGKsKmsPIcyoTyqKtWdxNXExpraE0Nh/HdLphFWLY/UHVgELTpc?=
 =?us-ascii?Q?Fbs2noE2ctPgz/uCC+b0vJ/e0MVZXuOGxL8oSV8RShuZ6Yon+zuMidXo3LVR?=
 =?us-ascii?Q?FjAdDygEkDfORnp28lHmbeSw76CrWlZMLwAdBlWXEI9rb+LDct4dvMk/Lhtz?=
 =?us-ascii?Q?mCxxdxu0p+3wwNg42XIvaneEf+AXKipvFERC3qJgx4C4/NliIgxZosy2ZhKI?=
 =?us-ascii?Q?Y5yFGhRNmZrnsTA9QiuHzY2VeS2hKf7tkxizffL3hjr8Hqmb37cMbhOhsHrr?=
 =?us-ascii?Q?5pykEVV6qEvqxb+z2oNWPNs1r7OdVec3uJGbd463wqRNN5HiA7fXYFtMha85?=
 =?us-ascii?Q?f50i5JBK7dMZ8JMsFQ3cVGofSf8uvIvMlMpXU/HMaa/U0wxg?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3953ebfb-3772-4249-8d2f-08df50a1e1ed
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:27:12.5230
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VpEZyha4vEJKvRuQTk9lB6TAFQj5b0cGBqI5j6M5hC+u06odu+VdF357VAepJwXJy71vEqbFdazd6TaPxdgXFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6086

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

