Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796465236;
	b=TdtFIExLFKHrg7T1TwgezXrP194BRISYt6n6E/3jDAN34cPBlFdtLJc0Sp1xrseuEuMa
	 1yRc/CDIbG3OnN7M05rcQI5+F3Zns3xsBpu7DvwOWEZLbbEFa/BRHKQkGdAIAXINmbbjW
	 1rLlcprBYM6u6p+L6E7EA0HTkiRMGvNC/4DKc0RJwIFivCJkXFIJBwaV2ulMPX20LYjia
	 vjwFAIA3VOsUnfDZtmTtFu60CTl5x8c0G1J7ftiyqF22euBlZiYmMPBpMFqxOT4Uwb1I6
	 aG5enKIkf8SB6kDwFkgWNjb2Cn7Mzar7CXky7RvlQjtDJFzyHFj14IDhQei1e02K9xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465236;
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
	bh=unaX6yAUTZu3sKGat5y4cLBDKfdSUhIgYuOWc0USMko=;
	b=qZR7rloDSWC4/hrwmir1ZfA6RZ6NoozHAfoyv187OuecwB3uR3jSMYyxz8H3qbbbnqZf
	 vAyI9i0Ow5fZM3M9svukbGg2BAj3K7jDY/2VJMUMTZNqhifW9+pYh6NfRwyVIj3a/KXg0
	 LY4VFIr1VygUk0p90W4dXLTZbKetPtRa2FTIawoS8QJQKaNt6T4kTmp73Yl0BcGkvR7Oe
	 PhxH8E34XlC3eZD+VNnnisbAfDeooq/vn/OR+CDNvrnsiC+qei66IcJL+wipl0J+VK4Ug
	 RQTilno0pn3vUDkCAdp3CNoaqSJ5c0n9fztYARsDeUCOC0GOALvwYAk7v4xvonSyeqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mEw623cB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.37
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012037.outbound.protection.outlook.com [40.93.195.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB0C606A685;
	Sat,  5 Dec 2026 10:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB0C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mEw623cB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iSTt4FBiNEovy9nUIWFFkkSgp9+Pcl88jm/iRFN9C1YZvN63/apyjKz5r5OW2StqDmrj37eyY/Tpq1UN5/Y1rpSpZ/pxzTWhXD30i/kIZvsSWX1K86kfScCojm2+V5qfzYebvwREOvW1aB+yxbI+zMjj/tL+lcmTjO6XNozUqRfNM+/RygjdHAXSYpxYV8nAsOYJikoiw7l7HsYivlHVubhVhtO7ax7+w74/KVtqLgr5hdm79HFzLsD9R9aVz8QUMRVe9OLNlZs1BoP7qW1VuNDjMzBmDVcLa83bmrg5Q1mISmvwQYF1hfIFZ2BC5VmXxY0a6E3dmW0ftOOqOoFipA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=unaX6yAUTZu3sKGat5y4cLBDKfdSUhIgYuOWc0USMko=;
 b=N5yr2xZHmVI1GYRpq4ZC4VxKFka7+D06Q3xn99lXiXvcB5JmIxiCMA1QchwPv0ob7CNzUjQE5cKGBCNhAV9eNiUtFxtqEJKhASu0+UJYlS2v6NULYrbHW+lpMdWF3kfEN7B5+Fi91MoFS7Sdk4p23BtPzMiQTjTPTcB29tyCxo8mrzm21b9W4R8Jv4MUIrrijEo1Px0g43/fh2ZtRiWU2HS40qUStcc3ETbFenx8/Cr68D0pzeJkoBoTEhnlsq3kpJMqwt6LTADt0Pj70IymOAyDTZNfBH9D6g8UJCXe5018YBU+qn5riCnUDdD9Ndm2p27ssZIfVw3yuVaGal+R4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=unaX6yAUTZu3sKGat5y4cLBDKfdSUhIgYuOWc0USMko=;
 b=mEw623cBZKmZr33vQH23dCR01lP41tZt0YxJm+A06VR54IIRxfKH5CMuLotQr7kIFEdpoeQvnYetPoaUj2vgK5YrMHHHO6Ykmxl7DxjA71ZkXYnZ/IOZuCoVdcNKfM3jVRC353sj/LYk6zFGdDRfUuE6T4TKRojiUgWppjFVVfBOnypVKYNaB3N2NN3z2Pj69dFBgFjhGEj6T/QaBvnP24CyJqkDM7oChQCLSwKUmbv6woApxJxOnC2Di1A8U8idNnvePAu/JaBbvQX87wFCwWSdYDw5F1m5PNRcQI0efgEFOZDft4w6nwarbgR05uF7ly3wOw59NY4Pv2tsP1tf5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CY5PR12MB6083.namprd12.prod.outlook.com (2603:10b6:930:29::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 10:07:08 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 10:07:08 +0000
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
Subject: [PATCH 4/6] bpf: Allow importing device-dax pages into an arena
Date: Sat,  5 Dec 2026 11:04:00 +0100
Message-ID: <20261205100518.687948-5-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205100518.687948-1-arighi@nvidia.com>
References: <20261205100518.687948-1-arighi@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI3PEPF0000753A.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4cc) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 167f771a-e562-4054-68b8-08df52b7857a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|18002099003|56012099006|261026121527099003|261022115727099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|10067099003|261102123227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	yEagfIhwjr61EWuo2vAUomj82Q4ZE+WdJsN2T5tN7ge2q7eKEOk5HDEOKxhOf4K7A6+Av3d5fLxIA2doLZKk7KcXSUbGsIs3CCYHQcpFDSYpTr1KrEZK9P7afuf6YqIrzISSVETUmRCKTTXgIJ1Ogwg8MLmTIusz6FiSYVDskhEyTbbBShfKaykYnH3vnkAAodzSD2fXZ/S4WabiwsDnPpR6wwXB+0ZV/AH24ipEWd4u1e8vr3OcNXzxhiRr75xjrjyLZs050hGu39Rma4GRsSNpWjlzKHAhWNwyiwKgEYfXOykNAQVJ+dvTffnb/81+h3Kj402jzzob5Qt5glu7d7cxXFNSeLVObIYgODkzQ8TeKShdfBgWW61H/KAnemC9OH0/jf2MxAuiZQdFKI251GOvnbpbmT0uJhntIoqoqQSy4cFrilCGf30WfNJ70nN3Z9zzVQe2fTupHKc3njwqTykst19EQ4ZnE0/GZIbG79+Cf5WI7U6JatEaPhDw1+XvkGYWGAhA11KPw3o+Aej1s2xJ+CPL3cqiAyYiyhjYzCGN1eTBegiCe7Wmc0xOyIP3+Oae9w5mFyCGvR/LofkuuYV6jdnlo9IKmwJtSSUgr5+p28sRoZa1WwNMkREHC9pnC8EThwCUwD2zEba1Vh1c2SW6Dcr3vlmSdhfSbHA7/os=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261022115727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?G9cEoMua9+hQtQ7N2gHnbVEv4pGjDLflHN5AhorrLTXEr89f952BNY8Qc2rI?=
 =?us-ascii?Q?hiO/6EnfTJjwcAdG1N9ODxZ4MlCS6mEE6bLuhW7p+F/HRkK6xmorS7465iEG?=
 =?us-ascii?Q?5ikHjQOxHYB/9fy2teKQOoPjGOAuw5zwIwSvOLFeZ1azaaTFp9ExE+eBqfZT?=
 =?us-ascii?Q?E671TkxgEdunmgtCEwyDp8PXHMwY+BqALEU3zeGq/CmebE1LyVJipPoz9InA?=
 =?us-ascii?Q?iFoh8jwwNK3gopVmeYX544jSli78nKCp0hM50v+plAOqR8zDos6clx5/wy04?=
 =?us-ascii?Q?Ju71xWnucTTrSPrkRypf8TirMSYCfJbEu23Y/HJUYEKrC299PqPMW43MRm4l?=
 =?us-ascii?Q?2bvjvIQA08mS0614fI4Cy+rvaHUqI3wUPcf2ABzFDBAW7vbREL9/Yl7Ve3wK?=
 =?us-ascii?Q?FVu4w09f50xBVkEhn6QTINDUaCKXkFEw4eeYeOiKjLNrINO+tpQRChdqIwyG?=
 =?us-ascii?Q?BIqiwwnFlL7xxmvNWbFncaj7QUimmynGo+UkuZRzzW+D4ogNpPAg8g+ekRWj?=
 =?us-ascii?Q?c4wv6DemqjRnuadHoRwViIrJxdXYk83oys/2l94bHyGn6H9RxcslD+3P914y?=
 =?us-ascii?Q?89a/dSV7raqLVVuGeDyAK6vlSvV89VhycAgtSrPi9Pc2Tq3Cr8sMMutp4tG5?=
 =?us-ascii?Q?hmECVAu5oteA0R480DPmjFqH4bJQgh7Rr8WxfUI52EwMQilKEb7FngKk61vO?=
 =?us-ascii?Q?9SSP6hKAjJ9b6gGHiZDXr+2DUNMyfwtmXG3UIPUntVS4se5JYoh7J0u5+iE/?=
 =?us-ascii?Q?Du+iuTSFNngmT0sRURuQQQvplBp5tX2lrvlVDVGTbRRBPnAvtDRL9dh7/w36?=
 =?us-ascii?Q?jUefp29hxW3BNTdW7HoRjjTj1P22q0MGQa5SW9JXyJIEDQex3v+RHtE4ULRU?=
 =?us-ascii?Q?qQAOnFkVfeJmXQwstOUHRY2hLMeIlrtjdPy1zPjljnHKG7g53opvVW1yrjy+?=
 =?us-ascii?Q?q9xwRoG+n5HqDeQKm2J/9e/MAx5HUZQLF5Zv9LxyprlIuwHlQ11Gjyt/J5zr?=
 =?us-ascii?Q?EYkBHDeGJU87l6LC83Iyn2HapNTBZbkopkDnaKM9TcGJ420e1l8tCdvSmYj7?=
 =?us-ascii?Q?I5y1AUpl8fVuccnvzWm5KaU5Q/hU1T4KZG/RBEEjYhhmru41CxtVrOae2jRf?=
 =?us-ascii?Q?AfkI2eSxw6IbI4JW+KM6fuFipo7fWhgsIgmmjeMIW4cP9G9nQVGPRI9dsDjw?=
 =?us-ascii?Q?W+nst/J58eCB/LlcwkKFMumjCi7VZ1JnwYL+SW0ge82kdsHei6VJf78m9HEi?=
 =?us-ascii?Q?ohN7K3EKCm1rsNavur2FbMnoc3DRPwvfpjh9r/p6WSx/LPkBvMoADYu0YXKl?=
 =?us-ascii?Q?zmhkVP87TmuXkIpYYpZwTkHBM626pAEaZKDwYNosnsZRCSZhrq4oNw5jd3MU?=
 =?us-ascii?Q?VgdY8UwDne4qLfinzrzelucQeSV1jMDYj2KxOWAW8U9Un+ahe3ilEUFtOglf?=
 =?us-ascii?Q?0zxTkBNI3BlS3r09eifsEVESupYSXM4VCog3l7LcwqreHuEzS0UFB1tDdhlE?=
 =?us-ascii?Q?0emmwvnp/dF0aDW82/kH5tzd5kbmgMHddLmD1AxSZt3J/JH+pcdsBYd1kbB8?=
 =?us-ascii?Q?BIhrlJM7vdQbq1uDabigBT2XzxxMwzRkAWt+P9aJfNonPeuxKHfHciMU8AeN?=
 =?us-ascii?Q?3d98RyW5oyWsFe0qc7cbAnhW/88wf6XKc08iTDCsItkxvBIMr9n62EBkS9h1?=
 =?us-ascii?Q?DkhZg37E18jA67HMlRjTNCbG9ZZEym6UZJWbxs4WfoitS00+yNpthfFp/XUC?=
 =?us-ascii?Q?ZTsX8SwXhw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 167f771a-e562-4054-68b8-08df52b7857a
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 10:07:08.4841
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dcFkKh+Lt48qlRjBimv8fens2AMlcRpONUQVf0HIGUHLfMIUJQWZ87LoZomRwQKLrd/t/CRovS6DVLBLT7CP6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6083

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
 kernel/bpf/arena.c | 141 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 141 insertions(+)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 35704ae12e69b..f427e84828e4c 100644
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
@@ -1579,6 +1582,104 @@ static int arena_import_memfd(struct bpf_arena *arena, long uaddr, u32 page_cnt,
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
+	if (!mm)
+		return -EINVAL;
+	src = untagged_addr(src);
+	if (src & ~PAGE_MASK)
+		return -EINVAL;
+
+	pages = bpf_map_kvcalloc(&arena->map, page_cnt, sizeof(*pages), GFP_KERNEL);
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
@@ -1820,6 +1921,45 @@ __bpf_kfunc int bpf_arena_import_memfd(void *p__map, void *addr__ign, u32 page_c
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
+ * is not built in, negative error code otherwise.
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
@@ -1836,6 +1976,7 @@ static const struct btf_kfunc_id_set common_kfunc_set = {
 
 BTF_KFUNCS_START(arena_syscall_kfuncs)
 BTF_ID_FLAGS(func, bpf_arena_import_memfd, KF_ARENA_ARG2 | KF_SLEEPABLE | KF_PERFMON)
+BTF_ID_FLAGS(func, bpf_arena_import_dax, KF_ARENA_ARG2 | KF_SLEEPABLE | KF_PERFMON)
 BTF_KFUNCS_END(arena_syscall_kfuncs)
 
 static const struct btf_kfunc_id_set syscall_kfunc_set = {
-- 
2.56.1

