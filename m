Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796280957;
	b=TGBaAq2a0FxZv9aFZEwLj3QJViGb1mmI2CZFGmdJmHznk7Oe4/jdFFu4gH7MQMAVSrIK
	 wrJ/27STyXumPPiyYbfjoRgYgA0m+azNdG90acA3m8SY6ulJhooGI1KAYus5tmbIGf6kz
	 73zdWIRyCbCNWGrbL3iRX9iZK6TEcOzIRxNzfkREAPywue1L0mPP1/oG5z9pANgRbweOP
	 GQ8Zw62kV5AkwEk9iB9GFOTfz13i18j2EgY4+uZAc+JNXRwm6LbAjFwKyW16tBRdeacHK
	 HSYPf3qyBJ8ivpcSL2GSePne2n1y6A2V8AfGPsWPBmGdBaquYhi6zUMosIWoSLQsW/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280957;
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
	bh=QyJShkqZapjWRd1p4GwGi6xUAp8lsIooGWX5JwXyHEw=;
	b=u0mfiZyeqEHz64aP3CGKEyqn08q8+N/0fts0BQKtxI2dUK1u7QNl3Ga916teHNhhp6zM
	 h/+IjPGPhnj6g2svnjJ0Xjita6EpjbEjTxwLjk2AgCD9s3gRATaImyMzCS/IRfqsFXiNH
	 hkPefeG5YUcJnIhriTj8e95xxbGnOZ6oGRxSpvxhH0FTcgnGF+Lk6/3LxeUR0GYh3qTWn
	 l43JTNW/Fi8U8nFvnNS33XtRHE9OC+5YhPvPnomVrfRmt0NKB3IYH5KWSN0rKa0kSQIGr
	 4jnHfY9Fdtlv7Cz1EArYXgwF03r1BhGzzBeR40Yy1e8G3Xb0a4qOsC/au/5vjmonHeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CoqQnI19;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.55
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010055.outbound.protection.outlook.com [52.101.201.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66062606A332;
	Thu,  3 Dec 2026 06:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66062606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CoqQnI19
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HMI0DeberDwy8DltKF3dhjslvqiYf4AWhZA0WyCXWKWH/Nxpf+JzZYlEMDL7fjD7mXHadvczmVYWxaLLGfFFVvsHnO+FLbsIHS1WVnsU66G3lbAXTr2OPvybU61GjJix6iC0fb5pUI+2eLQrHSQB2WI2u1RBvGFSQZjUSv2hCBaykGdqKZ9J8wQ9n02N/kW9K+m3LLuziE+k1pwyxXuT8nOKRVjsKVQDbXPadgKgg2IbfzjFplOcmNKkDJUk6/kF3CWrvtXn30vecVQDGNoa4VwQ1NUkFhk42b5MAEEVqeaOWUFO3CDpQ2TKZrFq4ZzgCa0QtetKYOZlgiV6raq31Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QyJShkqZapjWRd1p4GwGi6xUAp8lsIooGWX5JwXyHEw=;
 b=lEcjENZsiH848D9rIqWLo/i/eIM0HxbrSyrNVZ9lNHsHB4gLrmhin+R0buJTz8qeeEaLymg0cNzpqYyPc5tu/ugSvCsIW6q/L34ez3hNtL+Uw3H+4W8eKXr+pv786MiBA5M5KDA0Y1nvBTaiFhRyiDNzFOSk942h/8BYthArhXKbs4qimMOsIlMeujfLeX+oqa5qhHrY9ClUaCekh2GxwYlxzwsCIJZISqrB72ye0vBAJKmRtK8yudqPu79BJG2IO7aYXD0+n8FjCTpWV1hiawo9OEU/I9+yXYCLHIAUqFAk/e8pmC9w71yOc0nX24dY4zBvrcXUVUaEOrd7ISxxIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QyJShkqZapjWRd1p4GwGi6xUAp8lsIooGWX5JwXyHEw=;
 b=CoqQnI19KInm6VwmlwSZ+feIdsyNGS6itM69iv6nJZ2UIDn9QAeQ7A9WuPDkrYLXKygxaLpCIBjGr6iN7fPawWlgNdfIN3imYGDv83ANN1fgJoTujKsxPhLkSMBr5vUDabO7Ll6EUBHFIkGI6XfOOHm1W6fl05z7ZLrLhd5nKTAYa+UMt4N0viot/P+sDOx24ML7vn5cYcgNEQeFDLYtiePMDqQmGKnoQ11Mqt2T/JoplRfKtbbaBxQ4nEQuVJAZyofyGLSlET4PvcWZFDolJv4N0HjXQ6j4WDWUTAJcKctb+4GdmS0xK3uWWJTUQSxWIMoNdh7fpkJ0jMCgU3Ux4g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by LV2PR12MB5918.namprd12.prod.outlook.com (2603:10b6:408:174::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 06:55:46 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 06:55:46 +0000
Date: Thu, 3 Dec 2026 07:55:37 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Konstantin Ryabitsev <konstantin@linuxfoundation.org>,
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
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
Message-ID: <axESaU7dczuVf6Jt@gpd4>
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
 <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com>
X-ClientProxiedBy: MI2P293CA0009.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::6) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|LV2PR12MB5918:EE_
X-MS-Office365-Filtering-Correlation-Id: 00add371-81c9-4bfc-3b75-08df510a74b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|10067099003|56012099006|261021123027099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	6zrpxqQ1V+Fj+nuPL9BqsB/LiWCzuo67Yi5U58GSDGUdG3unUA7lZgtEr8itoSwR+Y53vU5NcLXyiiFybNAZ1e28qCzMZgp70p8EzMQYbVaohyb6SqWYhMYSk7U/gHSbfLV25GbLkKkMCgJHW5bAbwnITbfrW9ZJo48aMyHNmh55UmFvgbb26galR0zq6U0wXHqjv6ZdafG9AT8RElPXx6bJHJ5t5R5/2k3GtEBwYD8zNRRg3dWAQ202Wakqegx05dkfue7/n4WwuKvPdkZIRkEkfYZDMdduXQU9bvLyJtWzxVDd8AvzlEi1AbhfFtt5h/jGRDTOP+j8mBnqTFpMp3uEXU61zlTbMEnE/CQ1yc2MXXgh0kFEnRHUQeKBsNnPpZwWlkUoBYQ+/x/BxCNL6/QZ0nHUSNaW8UGUUc3KjAL+VnoEazd2+BFN83PDdK0VOLmkPGITmJ805FLShObnDlUDWVq9VMwO+R9cle9Zs7yw/6hKwes90UKVwcIFlNbgjGR7MpkJDV+PezYYYOAUjxC2zAbxHGGyN3a274no1fAonfClIdfrfIxCJCdn5EBEVVMI50b5jMKf1J7cdOSHjNcBW3Qal234nTG1JxFmY7xZ7VINHvyu3UtNZcgspQKl5fLwLz+RC1Rk1HyGQe9rzbgnbPKaBXSqtY87fQApAEA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JIVR7dE6c8OXQAnAhIBd4539iivjuS4PVNPgi4aS5v5h6moAxjlkMOVLKDbr?=
 =?us-ascii?Q?VRSMxcFubRz0RFR6J1BzZOSiGLOGmCfBbZnzewpxvfHXGWjBsG673HKRg8c6?=
 =?us-ascii?Q?lDMZ0V9XQH2CaNtJpeGlGAWrP+MD3qtF+GY4z4vnQBXF+DeqgzNnFv1CY7/6?=
 =?us-ascii?Q?KdrHvGpUeOFyOR46BDnJXSLwlGoVEn/LCW0b794lqEUEz9zLfEEqfzuPiRLk?=
 =?us-ascii?Q?ewjArg95ySSty5EjA2rADvzw9PWrgpyN0dNCc+HkFLRr4z3pqhDme46eDydG?=
 =?us-ascii?Q?H9Jj3yjlqyJ0g/O7DP8h0DgVxjvNkANjkPwbxhqnwB1+8ukYsK/dLQEmDYmv?=
 =?us-ascii?Q?MN2XrWeqJI/u5mj/FCM54/3GJIOcmp62wmnv/nfFuggiwQdFUPlSxAtku8Aq?=
 =?us-ascii?Q?WWe85GpKI+93EeE8dWTTo3kKQyk9kP5Zh1TNAPPPyvotN11fAcOoN3MQGjK2?=
 =?us-ascii?Q?gM+k0Cr+nWgZ3iXqg8HvNwB5MUcez9+LUDTqcdYYs/zYEf6Rpt8fmYOmPJ58?=
 =?us-ascii?Q?ivS6xdmJcZ2JedyPxHAbzd844Xc9EQcq/3ehTU7JSEZUzYbF1pRAuV5pfPfl?=
 =?us-ascii?Q?MIlTItgG3LDeI7EYx8SGBCHrbBCfE0CjjwSTOcys0gzMd4a9q/rPqDLAW68E?=
 =?us-ascii?Q?LceXXbjzZWfNOncC9xRQkdvPoPx1UV7JXoi60zGX2OUIbPR1yoVT5YX1Gstm?=
 =?us-ascii?Q?7U1J842Z+zRElBr6nOKYbD+UwjXpB/koGvjmSc+HaHcwmsxFnqf/67Md3yvR?=
 =?us-ascii?Q?sgoi8fRGk8UCGoOqQdvWBMJYCl6vAn8txesdbmfh52Jy8ihIu8x++t1OPgrs?=
 =?us-ascii?Q?2Fxm3NZMAAklo0B0OJve5LtryM9FLbI/KtkKzZurYWQsIy6A+iQorZNoOt1z?=
 =?us-ascii?Q?qoW8zNshWibOpYpRwOIFmJZB8BcLUPdQBYuZqwmmclGQ9348LBvUXiNwvVy2?=
 =?us-ascii?Q?bEA30o2LgjtKoBmo4PAViaDRkQVC4LaggzYBU/jWN2zMgp88bZKliGh+wtjb?=
 =?us-ascii?Q?bUOWvzwNNgvHLRT6ORpapQO/+aX0cNBq6xYifAo5SvAXygNCFzdizQcHAZf2?=
 =?us-ascii?Q?ICRtf8xqLN51aCoqUwe5pY5IuoxeOjAFxRxomopM+FgWKHOkJ5WSelz/5oOr?=
 =?us-ascii?Q?kBKaLdtOxtvOye0c2AmTzdPnSM9x8P9hvC1jLRfGaVI2YqQpYPi6/aCFu4/4?=
 =?us-ascii?Q?O8d8bjsgVfiB6MBmpa3/Aqc9epd1yaQNNHg1M9e3wFgneqrOmAX1oUZGDMM5?=
 =?us-ascii?Q?/qUb66+xrKhmIuTCelHbWVZ5Mid3A0df7N7yvKl+DImxhaQeoKI4cTV2lAGK?=
 =?us-ascii?Q?q9mhUUOhkrdSDsb5dUhJRLdXbWZxB3frvSpN6huVzTx6+48nVVKDWZN1eL9T?=
 =?us-ascii?Q?Am+1unqaU6lm8YPDrgFPfEjVv39yTWcTf7d15O8b1zZSDf0yxO5jNzGhPWZU?=
 =?us-ascii?Q?crgLj/b4IET6KwyS2vxMlDgouzBNpxS5VDQHKCzDu4cYtSRCUjnMKPeJEPJY?=
 =?us-ascii?Q?4SfdMKfWvAFsXVgCsg6x+NJCiCA8PpLWpn8HewEXwX7VX9L6JNmAiZEXJkhB?=
 =?us-ascii?Q?KHbhtz18IMwqkLaLWz6mTdMNCl6av2ecyOfu7Glni2FDMcmZsUGbfFJd/Agt?=
 =?us-ascii?Q?E3wGaDuJLCyxBFionNnMlWFTtOjxflq2/xa4dq6Kaa/d6cloMr2Nls5K7zFa?=
 =?us-ascii?Q?u+VsSqo1b9f59Z64GqNykWS2AwIXyPMgg7nLu2VF3p9NqYkK?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00add371-81c9-4bfc-3b75-08df510a74b1
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:55:46.1814
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xugHXs2jc1k4kQn8AlF+L11SeAHSPZp/xUoEzoi1eFOPhAx4iOJON2iqZvuJ1Ioaw8cvP8P3uZsXqQutEFttuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5918

Hi Alexei,

On Thu, Dec 03, 2026 at 04:25:33AM +0000, Alexei Starovoitov wrote:
...
> Only half of the patches reached bpf list.
> In this shape is unreviewable.

I'm hitting this issue quite often recently with kernel.org addresses
that forward to Gmail. I checked the bounces and Gmail rejected your
copies of the cover letter, 2/5 and 5/5 after forwarding through
ast@kernel.org, reporting an SPF failure for kernel.org.

But it looks like all five patches and the cover letter reached the BPF
list:
https://lore.kernel.org/bpf/20261202182648.2239421-1-arighi@nvidia.com

Konstantin, is there anything we can do on our side to avoid these
delivery failures?

Thanks,
-Andrea
