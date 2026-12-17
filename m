Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545172;
	b=xxP82hNJZvYjNG+7Flo0whjeDexca5dtt0XtslCWFJ6HOLgqjcENdaaBo9nFv9D+A+Ak
	 z5I9Yfm8BdoGf2OjLFCvO3xQUi6E5KxdwdWeTEhRJVrEsoSpUy/rm7D07jdTBevodydRh
	 4RF6dTHGZ0MOzisYReM0FZXhslQ1TyIoDakuHyIOWY5OBafnxk3SUyEmpD4izq8FtVEeM
	 xHaegoQPRo2r1ZCR938Hs2Sy3VX12GQlfgFTcWFQZXG/GoKi5svBaSwBvAZh6B/vymsS4
	 vnLzwf2NqP04f5kUhnahhVR9+FVGxYIgD2GhEepaQDHfqlUg4h3VFNIywzhVjctwdFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545172;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=uZ1mENGF38jjcsHs1AtVjLJ5EsjxUpSn9ZX4LMDWAlc=;
	b=sJgWSwU1q24OQzyAlarATSx3fab7sTCkzNDvte4+C6t/dTj0koCytkz6q1c+ssUqGjDz
	 v/CxbZOxYFVR2A7EtSei39wOXRg0/tDAyxlFYrOXVsLU190tbTLrGCgsjqY0Ja8EcRggC
	 /HF0adxSNaX5Cy3nfYwd808VrpAfl1Q/rYOZBwTbh4wqlBXrannHfN9I6IAEcfRkBC892
	 p1LuYhPiz27UPH+WF5/dh5mMUQriG09DGA0/cEuO/5ujGXgLxink3yRN2RpAJnqeTX+3l
	 tWUM0T0jixRVJC+fsvLtmesUGuJES2++x5RhmyOFaZHJUAx7bqNJGFu2PIKrXzwDAwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PGgwASWE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.1
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012001.outbound.protection.outlook.com [40.93.195.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4045C606A31D;
	Thu, 17 Dec 2026 22:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4045C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PGgwASWE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uYep+hBGO0kxxieUQJeqiq2QB/9CfJ+zuPcbWA7NfAt9ocLOfzqJPP2P1lGGqliOyFhrKOxJuNLORZaB/G6e4/Zfv6Fbr4VcersjpzsI5pDHcmc2RTzJpRt0kS1TKpNuW0f5pZnEzszLkHTOlP3N5G0eNjMQGVJqJywwOra8w5n1wWzJQqMl1hneFFnGnJKU91qFx6KHtBRNYzZIyWMgJ03v1bFwi/ZcBF6yf0lU8+0jAZpKjgXR0Fzkj3mAaVjvzbktU16LqU2OgS5GvUgQsi8HzRII6loOYa52vJilNw6iyMD36U1e1pEphlMpPXI6P+Y8uJwICqHq5wOVzOz28w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uZ1mENGF38jjcsHs1AtVjLJ5EsjxUpSn9ZX4LMDWAlc=;
 b=T5vHlY8aTWBVfNj33wtaOtALJdKboXI7ZMgAush3EHwmKI70ksfkHJPRwRfoqGTvEKMFSN4Y2Iiljcz6dIXVKVyQQhIP6TqSxYhvf52LZeeKUFxJfXD2t/xpAoxZc9inKOt6K8JsMlm2PUIDdBx9i2OGZN4afFaq14KfoFxN/dX0vRrsJnlvPdnM+vyDVxy2d46cFaPB7hOiPQ5kg8ciz6iJOOLb/ulWBRQq3imhhJA8qtMN4oY/izMhnT5xDZgZY7pRRR9FOgnP3HmtQ7cMUWxiOdGrUeIb7ojaRZP0Wnlu+KF9/s8EDWH8lOVU7GS22OE8aonYnlxB0KOEDjcVaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uZ1mENGF38jjcsHs1AtVjLJ5EsjxUpSn9ZX4LMDWAlc=;
 b=PGgwASWEtwpSYoX5Faiur6AutYyWoQuaIXW7UX6+ZcqTxhFjnwqLHbtCkA+KKrhK+5g1zLK1hG7KKCaDcPttxnBUs3YtyPUSxdXtiN7ZnM88vpBWO5xvXy+PqHrL4jYfezEBAP8jLRqNDy4NbqZN4/0Ha3qOS7yfrw8CYZB1/w+oZQCIdprJtayQNZ2Un/g5YPRMGIEFznJ+OdNTTUCKHWJiwZznh/wQWdXENO05D/5zC4S0PzRcARoB8D/V4Et3RmkGf0rKuVSAwpYAAAomKRSAkd9VCj+U/kQhpcwEFbbhOoW2WI33sfE+QyR9j946v7yVU3iQAlrjEvEISvC/BA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SN7PR12MB7156.namprd12.prod.outlook.com (2603:10b6:806:2a7::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 22:06:00 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:06:00 +0000
From: Zi Yan <ziy@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Matthew Wilcox <willy@infradead.org>, Hugh Dickins <hughd@google.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, kvm@vger.kernel.org,
 amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org,
 nvdimm@lists.linux.dev, Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 dsterba@suse.cz
Subject: Re: [PATCH for 7.6 15/26] fs/dax: set PG_folio on a fsdax folio at
 its initialization
Date: Thu, 17 Dec 2026 17:05:57 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <4389E36D-139F-48EC-9CC1-0A9AC40259B7@nvidia.com>
In-Reply-To: <sashiko-outbox-276127@kernel.org>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-15-ee31b3b253a3@nvidia.com>
 <sashiko-outbox-276127@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR22CA0007.namprd22.prod.outlook.com
 (2603:10b6:208:238::12) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SN7PR12MB7156:EE_
X-MS-Office365-Filtering-Correlation-Id: 079437e3-2c02-44da-f9b1-08df5c89eeff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	m2clTv3rvQNVnwMkScC3ms1yHYhY5mKJIJt6/GtzASyJgH4y3/PzUuu5UH4I361A5VzU/vp82Ke6Oos0o9agZCrtXIN+X/ja3GOKAGH+mDErO7Irp59HqglIG2X6jEREuay2Dqmy0cdXPfBDmOXTJDCfShjefwMd7gq3MsHJJXzTXrLo5n6w+ZYfsd79IwCt6G9RudewkkSCGksDvWQ4tsJeoNus1evIhkxm0TStVE/Ouxi6i1xQxpWErh51FxxAjDzdch5BBmMltvfbncQK6gCLAMWv3F6SZSmZGOrcx9tdSeA7xY1UCzqE+pt5MhG5k4k9nbGXv0e8BJqkSWaDRLtUxa2M+uBZdG6M0O5Mi+2sTLXRNVIGfXed+sYHeURjr5smCPUOvvstble7EgzY4M2GBHL0C1sn1TraHGwHNnoQ9HsVG5sGjnQDXlvaMX026hzKXU5Cpk92eOlyi94cOxkTbIaodDZelLwYVJJzomlmbNTMLKOzCB1/J64QUDhRg+1yMad1Ex0tpuKg4kb/Tl6mu3WwNP5WEQAYTm1S5BtBnXfi9XACbWP2xHaKd2yogudxAg9WG5afEDZdMXA2RPJXyElecjDu+T+hljOvZYeD0Hcdk9pbTKwGdYJx6tZOHzFGAP78JxFNUqU4vETkvX4U5DgAHrono54CGM4b20k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K0tsTkpIaDUzYXFDRFpNTUFId2ljK0M1dlkwMFZUTXBZWVJLbVVoQlY3WUxh?=
 =?utf-8?B?WTlGalNTU2ZqQ3JVNjUxcENvZ1NnZlVsMWJzcHhFYVJkMHgva1puMkpiVE5M?=
 =?utf-8?B?Zjc1TUFBeW9UYU00bktJdlZKdkV5M0lTNHljejR1NytBM2FQNnJ2THpzMVhY?=
 =?utf-8?B?V3FDOERuSDFXWmRnTTNFWStPR09NdEJQYzhMYVpidktXbWZodEVEMklXTHRF?=
 =?utf-8?B?MkMycWMrd0V0MWhvVmFIdEVZV2JIcWN0RnNURGo2NXIzUFZWVjZyd0hKUEVH?=
 =?utf-8?B?ZDNHZTN6UjdvMlZWSnpkZ0lweGR1elJVaFErQzAzM29YZVZ3TkhVRGJ3cDNQ?=
 =?utf-8?B?RCtuWng1MUhMbzduOS9IQktTOHNRZmFpT2VWdUJ2NDArRVdWckhaajRPaXJY?=
 =?utf-8?B?N2FIK1Z2cUFaSFhGWDdpck85MXdoakhBTkk0Ti9ZNW96Ym9XRzdpNU5FQjA0?=
 =?utf-8?B?MTR5TzB0ci9WdlpnekpoeGNHSjRlZkRUS1lUYkY3YnB1ZDkwcjdFd3FvV3R1?=
 =?utf-8?B?ajhrdm43UllIRkJoUUcxN05NN1VmNDB2OVBRWGw4MWZnUGFVUjJMWkY3eFgy?=
 =?utf-8?B?Ri9ucDZmUzExeDhzS210S2RoVjVxVVM0RTEzTm5Zd3pqOUdvZnNlaHh0QTRI?=
 =?utf-8?B?Yk8vU2Jza0ZzUVRod3k2NlZNOVhxaDBSNHpOSWd5QnhDbUtZNWNPSXE4Uksw?=
 =?utf-8?B?VmNxRzV6cWNONUVvUjhGekhKK09FeDROemYzUW1zd3Y0ZEZ0bW9Fc1VrWWVp?=
 =?utf-8?B?RUpUMEZPaGZ2bmJuM2gwZlhYbXNZcEZkY0JOSWxwVzhiTWRCVGhwQnRlaDhB?=
 =?utf-8?B?VFhPYkZmeHN3VlA2Wks3bTYwd0EzaDg5SGM3TEQ2NENpNXlML011VmRYeXI1?=
 =?utf-8?B?TUpDYS8rTy9Gbmp1MmlTckVJSXNhM21hSkIzY1ZDdGRZOUdzVjR1ZnhWN04w?=
 =?utf-8?B?ejNDSWtTMk11TjljeDQySFlwdVNmQlhEbWlGZCtJQWlRVHBEMXAwcy95VjZS?=
 =?utf-8?B?NDFLQXRuQ0poUEFoVEtZODRLK3o3ZVo0c0lLL20wVkc0eUlvWjZzbDMxcTU0?=
 =?utf-8?B?eXVYRGdnV0xsQkZ4OGRVVFA2TE1mYmUvMlpzN3lvTkhJTTBHUmVMUWxkYkMx?=
 =?utf-8?B?M3VRVlJEMjQydSs1N1JGWEtXK1M0WFJvT2NIZlN4M3Vuc3lBcElLZGZQOXBk?=
 =?utf-8?B?UENaVVBJdWUvQ2RwNTQzRkhLb2ZMYkxxTnJhS2dvQ3NNTkJ3WTYxZjQ2Y1RU?=
 =?utf-8?B?cEpsOSt0NnFyekprd3hDY2k5QXBrZjFzYWdVcTZVdlZoTXg2alJKVWFMZWtt?=
 =?utf-8?B?SkRYVHdCZjh0c0dqa3JSbVRFc25WSE1Sd084bnlqRkJqd2NBcGgrdEJsQ1Vn?=
 =?utf-8?B?TG9EOWNmTHNXVXZZOTNzOTBBTHNpZVQrNmFBaklUNld5MHVoc1pEMmo2Q1c0?=
 =?utf-8?B?U1IxbnFEb2hLMEtVWkJtRVlrTW9xdEN4WjNid2lJcDFXNzFnU3pNNEVQSWJi?=
 =?utf-8?B?WWdYaCtEUVpEeWxOdmRoM0hZZTYxakErMXZ0TnRSbUNpTUpiengwUWw5QnB1?=
 =?utf-8?B?MHduMFExV1pzZldKNVhvS01Qb2hjT3hkcFU2MEZITlZjYTVUSjNMQnhrSGdL?=
 =?utf-8?B?c3ZxMXMvenhERTA0enNwd0JPYkw4SDZwQkE5TVcwODIvM0tXaXZuayt2aUty?=
 =?utf-8?B?SGRjNmNzR3VkSndGNy9SQTZ0NFZSTVg0REVFcFpQSjVwQXZlQmluQ1lqMHhJ?=
 =?utf-8?B?ajFwWEk3NlZNMWtkVFpWaXYrK3NzY29kSE5uOUFBWFpvVU1ybTlOckdNdzB1?=
 =?utf-8?B?WnN5Yi9DTUoyc2lpaGRoUW9PeGxCWFdwS0NFNFZKU0hSamhucFdyRWVuR2tv?=
 =?utf-8?B?ZGlNdnlreVk0R2NQUXg1M1NYTitDeDNNQVhmTEJtNGxLVld5aS9hUWFqL01P?=
 =?utf-8?B?M2RyZm8wT0RxVkw3ZVhQdkppTytCcVZVNUhhQlphNGNybU1SNzJmaFdjV2ZJ?=
 =?utf-8?B?Q0ovVERTakxXM2tVc0FRVFViUzUzSk9hUFIyeWNGQktQQmhBQXdwNnJWRkZp?=
 =?utf-8?B?QnFBTGVGTnZJT3BHZ01USVBNYmVydmpmZythQ3JMNkVnMk1SU29UU3ZXQm5C?=
 =?utf-8?B?MjRrcElMR2xaNUluM2FUekFxcU55N0dLSVFETUxmZlpPRkhUR2dudy84eEtj?=
 =?utf-8?B?SE8wcmxBMEZPSW5DYVR1WkkzN0NrSTlOaHhDZStjeG5HYlZ0RlJpclNjaUhG?=
 =?utf-8?B?bXFYL3ZaUFZKc09mdzFuZjVzUzRESUQvMEM0OXZub3VvdmdGQnBKcmh5aGhR?=
 =?utf-8?Q?66W+mEwy9h4QG9OwEe?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 079437e3-2c02-44da-f9b1-08df5c89eeff
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:06:00.3348
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SI78lryTrzbbN6yEyRwvfp3Wa7cPXyCatPNucwM/ECRiGyqyyVGIE9BNjwH0YyU0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7156

On 17 Dec 2026, at 15:07, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] fs/dax: non-atomic __SetPageFolio() race in dax_folio_init() on
>   shared extents
> - [Medium] fs/dax: redundant O(2^order) PG_folio loop in
>   dax_folio_init() under IRQ lock
> --
>
> commit 33c3963b31864ec30da1c75d951a73d4947c7b17
> Author: Zi Yan <ziy@nvidia.com>
>
> fs/dax: set PG_folio on a fsdax folio at its initialization
>
> This commit sets PG_folio on every struct page of an fsdax folio in
> dax_folio_init(), skipping pages that already have PG_folio set.
>
>> diff --git a/fs/dax.c b/fs/dax.c
>> index 9d161d7ef3ef7..03cbd995773ff 100644
>> --- a/fs/dax.c
>> +++ b/fs/dax.c
>
> [ ... ]
>
>> @@ -471,6 +472,19 @@ static void dax_folio_init(void *entry)
>>  		prep_compound_page(&folio->page, order);
>>  		WARN_ON_ONCE(folio_ref_count(folio));
>>  	}
>> +
>> +	for (i =3D 0; i < (1 << order); i++) {
>> +		struct page *page =3D folio_page(folio, i);
>
> [Severity: Medium]
> Can this loop be avoided by setting PG_folio once during zone-device memm=
ap
> initialization instead of on every fault?
>
> dax_folio_init() runs inside dax_insert_entry() under xas_lock_irq(),
> right after prep_compound_page() has already swept all tail pages.  This
> adds a second pass over 512 to 8192 struct pages on every PMD
> re-association, even though PG_folio is never cleared.
>
> All MEMORY_DEVICE_FS_DAX providers initialize their struct pages from a
> template in memmap_init_zone_device_pages() outside any spinlock.  Settin=
g
> PG_folio there would remove this per-fault sweep under xas_lock_irq() and
> keep idle fsdax pages consistent before and after their first fault.

This is a good suggestion and can solve the issue below as well. Will
switch to this one in the next version. Thanks.

>
>> +		/*
>> +		 * PG_folio is set at the first association.
>> +		 * A page with PG_folio can be mapped through a disassociated
>> +		 * entry, so skip the non-atomic set to avoid losing concurrent
>> +		 * changes to the page flags.
>> +		 */
>> +		if (!PageFolio(page))
>> +			__SetPageFolio(page);
>> +	}
>
> [Severity: High]
> Can non-atomic __SetPageFolio() here race on page->flags.f when two
> reflinked files concurrently fault a shared fsdax extent?
>
> On XFS with DAX and reflink, xfs_dax_read_fault() holds only the per-inod=
e
> XFS_MMAPLOCK_SHARED, and dax_insert_entry() locks only the faulting
> mapping's xarray.  Two concurrent read faults on different inodes sharing
> a block hold disjoint locks and can both enter dax_folio_init():
>
> CPU0 (inode A)                    CPU1 (inode B)
> xfs_dax_read_fault()              xfs_dax_read_fault()
>   xfs_ilock(ip_A, ...)              xfs_ilock(ip_B, ...)
>   ...                               ...
>   dax_insert_entry()                dax_insert_entry()
>     xas_lock_irq(xas_A)               xas_lock_irq(xas_B)
>     dax_associate_entry(...)          dax_associate_entry(...)
>       /* mapping =3D=3D NULL */             /* mapping =3D=3D NULL */
>       dax_folio_init()                  dax_folio_init()
>         prep_compound_page()              if (!PageFolio(head))
>           __SetPageHead(head)               __SetPageFolio(head) <-- race
>
> Both __SetPageHead() and __SetPageFolio() perform non-atomic RMW updates =
on
> page->flags.f, so either PG_head or PG_folio can be lost.  A delayed
> __SetPageFolio() can also clobber concurrent atomic flag updates such as
> PG_dirty or PG_hwpoison once the other CPU maps the folio.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_f=
olio-v1-0-ee31b3b253a3@nvidia.com?part=3D15


Best Regards,
Yan, Zi
