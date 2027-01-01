Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798776426;
	b=gXnNbepPYdmd9H5HicG8IbBY1eA0RphRz2eB+x4TgTKjghCADJeBeKM43CQOsjFtEYmF
	 ssD75uaOArY4e/HGNuxkosI2PkFdzRGbuPmZ8rHw+bTPlbqB5NEdFsNHtog6qINAn3ygL
	 WnTxF4wC/26/sHxtLC3pC1J5cGCTPJ7+GevcgZ0v8CryIYNWJN5WOQ51jnD8h9BRJcYng
	 oS4IRQkBMgJdMw0M0xQ1kVHp+Ai8Co3AZhwVVcVXeu2zn6krzswnJCRyI6gJSoRzlzTxu
	 MljxnTaO2Zgdbf+25gCwCwEBipp/iPJfRbL2O3UeoZjH43nyXg1jUtf8lb2OPtkN/uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798776426;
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
	bh=jpMvCP+ufGUnxDoxyc356OgCmJ7OvI+WlroymDsyboA=;
	b=oHUwGszAt/nzr99upfReBqYH4dSHXPIVL62T2nRyAdyx3RDLmtWj6QrUSYQO8/tFAZep
	 6LfjWFwQuNKuyCwY7yvimFK4VZdjY3fOUKvJaccK1I9oclSWYhr44+v7Y10aswif12JAQ
	 U8nYbd9AViP9Tz/AhS7JjfF57bRSDStA//ABzr3UHEVgmdzd1nA050iwrxHOI1iDbnvPD
	 FTx4GM5PlAoVui6JUcQspt9GLLd3I9IgNcTLy8e5o46rCs8g9H/kd6u6/P/Ih4EjaOyj7
	 kkZCdWre+3BKZrtOwjRroZc7ZJlv41ZB5gr0Db/k3SGGGrFJT4iNJn++/9XNJtO+QcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J8d8YTHH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.33
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010033.outbound.protection.outlook.com [40.93.198.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BE6606A685;
	Fri,  1 Jan 2027 04:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BE6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J8d8YTHH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sA8IP+CV+q7IIAS4A4P608Y9gMiL7Y5R6Jrf76ZRo5z/di+dcbva4lDqY1iz4XlxMBZNg27SNOrE37BPIBbI8lraeWfxZ3za2TT6M9FJQMw/5Hs/D+xuvoFCLTW9HoD6aBlUsXV++pjEGjpt4z7u/hlyUZPSMLLQ6oNZ9RVIWiLrsvwGNMI7YoMv6k2TbqoYtX//uK+0g/CcVMH9agjUnGXwjQI6qJgX8wKUiy71QlVEtLOrUIu6AD/p5M9Wku3osiIsAIuwyugZARBXNt/LU1hymYur1WTep4SiH1tmAFlhTbxXZXTrqanCgzvSk6DLTr2Ho7RSr5i+ONl8ET13+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jpMvCP+ufGUnxDoxyc356OgCmJ7OvI+WlroymDsyboA=;
 b=ERELXAJFU+gmX50kx/1xuDjB69lrKedhiAmBNRP6J7/BFktaFXYPjYTILqNhabORy4iin0zdXPs2XfaguVJ1XHQAtM0YFpK6uHKjhflkLLS0jl/157TF/OdoH4RNMmcSf5LES5VC5lq6jCc+FIYvIWZT3VVzfo00nfBSv+HkN6l+CllyUSnMRgPAAWBBlcrULekxHN8Z8sfnBsas9938pORL960gHvasFELDoyFVTkL4TB0Vj3LDqAJFyzcKXQrqAYGaOxAwZiwuGUUOW1ymxLhBtEkZCFJZ4C+YGPcWx8059slhie4/uEeiLFv86lSnrH68lW7Lpnw0WoTFs2Hwpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jpMvCP+ufGUnxDoxyc356OgCmJ7OvI+WlroymDsyboA=;
 b=J8d8YTHHsAesfotscXUqAl1IYPm1EyhRSgOYqHsK49b7IvPXSAcF0ZLHdYGghaB2cJs02f/nr16EH3KC7icAI71qgDuemxTXE3wrzSag5z0N3CBqfM3YT0YuaRPi8gUOo9d4wnQMeZmwVqe1qSOPPsNk77c+qY7p5jWCQytAebI8T7qsOS7qJnoCpSWbsN4+/rTTRStAvzzMgekIUGMlGIQ7GmhflyaNdAJHss2k2XZJZEUJ8eC5FkV1n34oHaZ5dAHI+0L1cnxDEHkL/C621P6n86bzcB99v5nz/rNhemf5PkxZJLsHWuYEsFD3mR1FVYOcbZTC7xEI6NsNMSPs6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 IA0PR12MB7724.namprd12.prod.outlook.com (2603:10b6:208:430::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Fri, 1 Jan 2027
 04:06:57 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%3]) with mapi id 15.21.0779.008; Fri, 1 Jan 2027
 04:06:57 +0000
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
 nvdimm@lists.linux.dev, dsterba@suse.cz
Subject: Re: [PATCH for 7.6 22/26] mm: skip rmap operations for non-rmappable
 folios/pages
Date: Thu, 31 Dec 2026 23:06:53 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <8ABE804A-AA4B-43F5-A479-80DB39374FCA@nvidia.com>
In-Reply-To: <sashiko-outbox-276134@kernel.org>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-22-ee31b3b253a3@nvidia.com>
 <sashiko-outbox-276134@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BLAP220CA0020.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:32c::25) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|IA0PR12MB7724:EE_
X-MS-Office365-Filtering-Correlation-Id: d4d03b6c-aafd-4c62-8098-08df67bcad6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|261223233116899003|366016|11063799006|56012099006|4143699003|5023799004|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261022075727099003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8ubPBKQfdaRm32XDEh6v0J8Pkc0ogP/F8e7CUL6ACZTtE9PsPbTNVzDJ8n3FMGMHvdHtaghDwAG9Cj76ss5j7LE4j8+uLtjBkAKPPCRsbFu+NEB8yEU9On2NmlN2hLj19u8o+nPVqz0wVv97ENKIbOGlt6ySsW8aTIN8dKXTa2psA+N01Rxjb1xS4vMsk56ii7NnLV3tGTfyhy0mnApwvcUyVsHORnIXxT8r7qFuDdx0lDHVE2g+506kDee6grsCzZPPsyn/RWvfvMSnZ6jbyb+j2bQoZYKl5mzju0UBkmqpzhUCATDcs5bgBXgScw+rGRLgk1jnJ+fBMed3qF2NA1BMpDxhsfob7fzCOqs5WJoSDULqfX0l9SuwEd7qYXxrDqkCNo3tf0mzGk00J7RtrjjYCgJoz0v2J+pjE9iXVDb+0TcMZ6Hdhw1xkO/qxyb8miRnywtnse91HDAvUEv51vq7oARgG5jEPCeD1yxJlEveRbCObRUcgzBVptKrjnjcqtKsbwf8X3sUolUC3WPr8+FUG6jvdecZ4ZOn0wyVf7KOIYXHMKCStNTPFXWKDGzM/4HXkV1r5P8InYVKSH6oJbiPD13jQIq6kUeM7AwzSRDZ9SJ+A9w0XnfuAOdQAqQzZ7PerAyW1h3IqqlpKTGWcv4NVFXjzVZwjb/sMw3ASrQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(261223233116899003)(366016)(11063799006)(56012099006)(4143699003)(5023799004)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RGZaUmE4bi9jbExuOXFJTDZHd21DNHdTb1g1Nk9JNEtheGc2TTZEREZvcDBx?=
 =?utf-8?B?MGJCQ3FlcitURnJqZjhYVlpySG1oWGplQlVMN2c4UmxvR1VvL1I1SFI2d05r?=
 =?utf-8?B?bHp3TUkzZmc3Z2hZVEduczdEZzBtcGdOT0tGZmNwWHlDeEFEVFBJZXYwVDZo?=
 =?utf-8?B?Wkdmcmlwakg3VGZMTjIzTzRGTmc3MHNZTTlRVW4rUVc3OG9kZHBwSnhUeFpm?=
 =?utf-8?B?RUNyaDN6c1c5WFp4MkQ3Wi8waDNCbEU0amdEUkF2TW9pRzFEeXU0NjJvajVH?=
 =?utf-8?B?KzBHaG1uY25KYWJHOUtZSVNXa2tRd3RCNHFrV2JMczJXenpYWFhMZzk2Q2tF?=
 =?utf-8?B?d2kyUEp5UzFHMUZtbzVFSmNhQ2NpalNYWCtmM1Z1R2R4cEE3UFBLQ1E3blk4?=
 =?utf-8?B?NE5hSjlOZ3lZcWw5RjIwTzg4d2dFaVV1MkgrNlVpMzRhazUxbWdNQlgwSDJn?=
 =?utf-8?B?Wk00UXI5Q3RiVXkzdlNEcmdxRnpXWnBGRGVVTFUwWEkyZXo3S0NkZCtpSnJT?=
 =?utf-8?B?ZmxockVGayttUTBuM3oxaGpaYWVFaHhEWnZYbDdjRm0xYm9BMFY5aVJLdFVt?=
 =?utf-8?B?QXpXWTRPZStjT0liZG9ZUlkrV2lDRU9rNjRSeEpEVDVXMUowQnJDdGhoTXg1?=
 =?utf-8?B?OEdzSnRjaVh0eFh4bjdmaFhGYXBKS1JjcE9RVHRibE1rYWZ2eUFEbTB0cTM1?=
 =?utf-8?B?Y1NPOVZvbGhyWmR0dFN4czdrWHlZSmNKMVJEbEVoMnZIZVZ2MHR5NHVMK0Mv?=
 =?utf-8?B?K2RZWlV5NUpidHFvUTRZTEduZFVndUdLUi9JNE90Rm13NnZOQlcxL3BMQjla?=
 =?utf-8?B?VzZuOSs3MDliM1hVREpxUlBoZnpkWjJManY3K0NoVzJTdXZ0eXUxZzF5N21p?=
 =?utf-8?B?S0NUZGFFSGVNN0VPTGx6VmUrRmoxRDhiMVZEdDB5N3FLcWwwOUdvQ2phOW1E?=
 =?utf-8?B?bEsrODhVYk1XdHhGb2FXa2dDN3puZ3hmdFZZejJGQzNWNlh2R20xdFN2bWRU?=
 =?utf-8?B?dGxQWFE1UjFWbWhqSFFCeC92NTRNd0RGaFU5RFU3RHQ1a0toR0JnTFJCZHI3?=
 =?utf-8?B?NVExb1RHY29Fak9VK1NQQXYxc3dGQ1d3VmFFMVZtNnBhWjc3cmUwNzZoWlVu?=
 =?utf-8?B?UEJSQXRrV0lhWG5NWS9jRDlyc29wRGxWYjJ5c0k3UzVFa3J3bmJ4Z1pNUVFo?=
 =?utf-8?B?M2Vua0YwRDZtZGN4czhkWnY1U2RXcHdDaXJoLzNtY2pneHZEbWpNbXRRL1Bs?=
 =?utf-8?B?RTkyQmVsUmQwZlp1ZDdjcXVtRld3YXZTQ2hidExFY0RERHdQTTlpamxFRjBx?=
 =?utf-8?B?ZHYreDB5TFg4N2pHdHpSNytJdm9jdTNkeWo4d0ZiVnE4TmR1QlltM21SZkJB?=
 =?utf-8?B?MnMzMGppcFF6U05ZbUtqSlpUZDlNTkQ4Uk1NOXczaGM1b0lHeXdJUjhMNjNo?=
 =?utf-8?B?d3N4em1GbUFMbjZEa0EyRmhlTlp1VmsrOXErUnlyVjlLdk9UQ2ZQR0gxYk4y?=
 =?utf-8?B?cWx2emxvODBwQnRmRDRhT2U5VGRxaXVsK2swaHhmTTZiUGdDMkJOK05pdTFj?=
 =?utf-8?B?WnBoeklSM2lHTlNZL09ieWMzY3cvWHB6Zm1CbkwwRXRFdlNyazVaQURkWXhG?=
 =?utf-8?B?NG9oVmFrS1pqYmF6c2l5TG9HMFgxamRJSk14NkZpTDVyL2VjeS9FOXM1K0Vj?=
 =?utf-8?B?Uzd2UlYzQVEzNGk4ZTY0QUxWZlN6eVd3QU5hYXQzUit0a3k0VG9NaWxBWGFl?=
 =?utf-8?B?Q0lZYTdqcWNPMDdyeFZPRXlyOHpzSzcrSlZXVHJlVGRsM2NVbVEwR29zWEVv?=
 =?utf-8?B?MU1VU1NpcFovck5tT1ZLanZiM1M2c1V1WmRLNjRRTUhYczFXdWFjQldVRFRx?=
 =?utf-8?B?NEZPS25FRnZnNGhvSGlzQnJnOWFEbGV5bUp1RUZLaGwrR05QVDY5OXFKbk1N?=
 =?utf-8?B?SG90aHo1QmJVaDBzbWJmMTRSTmp4MWR2cEw2a0tIaUd1bUxHT3Zsc1M1emVp?=
 =?utf-8?B?QXhCeUpqSVVsWlg2YldyWTFIa3l6Q28vQldra0RsNlFOaXZhUmJsaHVNcDZG?=
 =?utf-8?B?bmZML2ZxS0FaQmZJVk4wT0NIUC9oYmpreGxFbDBqRnFURmJpSTlZNnZHUGh4?=
 =?utf-8?B?dlFLcUF0bHVNLzZpWmZPSGpUZ1BtYWN6bWEyS01nNzRYc0ZSZjN2M0xzQW43?=
 =?utf-8?B?cXloQ1pjd2t2ZDNFdys4WXF1MmNyZzdrUWVySmhmbUpjU0dNRGUwbTJIRklE?=
 =?utf-8?B?R01WL212NnNPUGtudjBndzVFUmdGYnp0RC9CMnRkU0RrM3hQSVE4NG15Zklq?=
 =?utf-8?Q?6ifyAFMr7SDDWKfcAY?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4d03b6c-aafd-4c62-8098-08df67bcad6e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 04:06:57.2939
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rXFQXFKgoZKg037XozNiQsGU4l5KYmaOhh7hTCIy2LJCP7CaQRZ4GMNkELZcL2Fx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7724

On 17 Dec 2026, at 15:07, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] mm: zero mapcount breaks folio_maybe_mapped_shared() and
>   traps vDSO in NUMA
> - [Medium] mm: folio_maybe_mapped_shared() returns false for shared
>   non-rmappable folios
> - [Medium] mm: skipping rmap breaks folio_mapped() check in
>   unpoison_memory()
> - [Low] mm: madvise_cold_or_pageout_pte_range() fails to skip
>   non-rmappable folios
> - [Low] mm: zap_present_folio_ptes() sets *force_flush when delay_rmap
>   is false
> --
>
> commit 76053ca8cfb2151023bd5151984f2f6d6dc4872f
> Author: Zi Yan <ziy@nvidia.com>
>
> mm: skip rmap operations for non-rmappable folios/pages
>
> This commit gates rmap add, dup, and remove calls on folio_test_rmappable=
()
> so non-rmappable user-mapped folios no longer update mapcount, while keep=
ing
> refcount and RSS accounting unchanged.  It also falls back to PTEs in
> do_set_pmd(), skips mlock/munlock for non-rmappable folios, returns false
> from __folio_page_mapped_exclusively(), and updates the mapcount
> documentation.
>
>> diff --git a/include/linux/mm.h b/include/linux/mm.h
>> index 33712dfffd373..7149d263f5324 100644
>> --- a/include/linux/mm.h
>> +++ b/include/linux/mm.h
>
> [ ... ]
>
>> @@ -2155,7 +2158,11 @@ static inline int folio_mapcount(const struct fol=
io *folio)
>>   * folio_mapped - Is this folio mapped into userspace?
>>   * @folio: The folio.
>>   *
>> - * Return: True if any page in this folio is referenced by user page ta=
bles.
>> + * User mappings of non-rmappable folios other than hugetlb folios are =
not
>> + * tracked and this function returns false for them.
>> + *
>> + * Return: True if any page in this folio has a tracked mapping in user=
 page
>> + * tables.
>>   */
>>  static inline bool folio_mapped(const struct folio *folio)
>>  {
>
> [Severity: Medium]
> Does returning false from folio_mapped() for non-rmappable folios break
> the guard in mm/memory-failure.c:unpoison_memory()?
>
> When tcp_zerocopy_receive() maps a non-rmappable RX page via
> vm_insert_pages() and frees the skb, the user PTE holds the sole
> remaining reference (folio_ref_count() =3D=3D 1).  If software-simulated
> memory_failure() sets PG_hwpoison and exits because the non-LRU page is
> not HWPoisonHandlable(), a later unpoison_memory() passes the
> folio_ref_count() > 1 check and now bypasses folio_mapped().
>
> unpoison_memory() then clears PG_hwpoison and drops the PTE's last
> reference, freeing the page to the buddy allocator while it is still
> mapped in user page tables.  That leads to a use-after-free and a
> double free when the VMA is unmapped.  Any replacement check in
> unpoison_memory() still needs to allow unpoisoning free buddy pages
> marked PageHWPoisonTakenOff(), which also lack PG_folio.

Will use folio_maybe_mapped() instead to avoid this issue.

>
> [ ... ]
>
>> diff --git a/mm/memory.c b/mm/memory.c
>> index 225e0335685e0..e4ee75f6dd5d8 100644
>> --- a/mm/memory.c
>> +++ b/mm/memory.c
>
> [ ... ]
>
>> @@ -1761,7 +1763,7 @@ static __always_inline void zap_present_folio_ptes=
(struct mmu_gather *tlb,
>>  		if (pte_dirty(ptent)) {
>>  			folio_mark_dirty(folio);
>>  			if (tlb_can_delay_rmap()) {
>> -				delay_rmap =3D true;
>> +				delay_rmap =3D folio_test_rmappable(folio);
>>  				*force_flush =3D true;
>>  			}
>>  		}
>
> [Severity: Low]
> Should *force_flush =3D true also be gated on folio_test_rmappable(folio)=
?
>
> Leaving *force_flush set when delay_rmap is false causes zap_pte_range()
> to run a synchronous tlb_flush_mmu_tlbonly() under ptl, call
> tlb_flush_rmaps() as a no-op, and flush mmu_gather at every PMD boundary
> for dirty non-rmappable mappings.  Checking
> tlb_can_delay_rmap() && folio_test_rmappable(folio) avoids breaking
> mmu_gather batching.

No. force_flush takes care of both rmappable and non-rmappable dirty PTEs,
so it should be guarded by folio_test_rmappable(). And what is described
above is the current behavior, so there is nothing to optimize.

>
> [ ... ]
>
>> @@ -2548,7 +2550,8 @@ static int insert_page_into_pte_locked(struct vm_a=
rea_struct *vma, pte_t *pte,
>>  			pteval =3D maybe_mkwrite(pte_mkdirty(pteval), vma);
>>  		}
>>  		inc_mm_counter(vma->vm_mm, mm_counter_file(folio));
>> -		folio_add_file_rmap_pte(folio, page, vma);
>> +		if (folio_test_rmappable(folio))
>> +			folio_add_file_rmap_pte(folio, page, vma);
>>  	}
>>  	set_pte_at(vma->vm_mm, addr, pte, pteval);
>>  	return 0;
>
> [Severity: Medium]
> Does leaving folio_mapcount() at 0 cause folio_maybe_mapped_shared() to
> return false for shared non-rmappable folios, regressing NUMA migration
> syscalls?
>
> vma_migratable() allows mappings created by remap_vmalloc_range() and
> vm_insert_page(), so shared non-rmappable folios reach
> mm/mempolicy.c:migrate_folio_add().  Instead of skipping them as shared,
> migrate_folio_add() now calls folio_isolate_lru(), fails on the non-LRU
> page, and increments nr_failed, causing mbind(MPOL_MF_STRICT |
> MPOL_MF_MOVE) to fail with -EIO and migrate_pages() to report unmigrated
> pages.
>
> In mm/migrate.c:__add_folio_for_migration(), move_pages() without
> MPOL_MF_MOVE_ALL also falls through to folio_isolate_lru() and reports
> -EBUSY instead of -EACCES for shared non-rmappable folios including
> [vdso].

Will fix it. non-rmappable folios will be skipped for NUMA balancing.

>
> [Severity: Low]
> In mm/madvise.c:madvise_cold_or_pageout_pte_range(), does
> folio_maybe_mapped_shared() returning false now send shared
> non-rmappable compound folios into split_folio()?
>
> For a partial-range MADV_COLD or MADV_PAGEOUT on a shared VM_MIXEDMAP
> VMA backed by high-order __GFP_COMP pages (such as an af_packet ring
> buffer), madvise_cold_or_pageout_pte_range() drops ptl and calls
> split_folio() before checking folio_test_lru().  folio_check_splittable()
> rejects the folio with -EBUSY, which falsely increments
> THP_SPLIT_PAGE_FAILED and MTHP_STAT_SPLIT_FAILED in __folio_split().
>

Will fix it by skipping non-rmappable high-order compound pages.

> [ ... ]
>
>> @@ -5932,7 +5942,7 @@ void set_pte_range(struct vm_fault *vmf, struct fo=
lio *folio,
>>  			flush_tlb_page(vma, addr);
>>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>>  		folio_add_lru_vma(folio, vma);
>> -	} else {
>> +	} else if (folio_test_rmappable(folio)) {
>>  		folio_add_file_rmap_ptes(folio, page, nr, vma);
>>  	}
>>  	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
>
> [Severity: Medium]
> Can leaving folio_mapcount() at 0 cause automatic NUMA balancing to
> repeatedly trap [vdso] with PROT_NONE faults?
>
> [vdso] is a shared CoW special mapping whose pages from vdso_fault() are
> non-rmappable and pass the VMA filters in task_numa_work().
> mm/mempolicy.c:folio_can_map_prot_numa() previously skipped [vdso] via
> vma_is_cow_mapping(vma) && folio_maybe_mapped_shared(folio), which now
> evaluates to false.
>
> As a result, change_prot_numa() marks [vdso] PTEs PROT_NONE on
> multi-node systems whenever fewer than GUP_PIN_COUNTING_BIAS processes
> map it.  Hot vDSO calls such as clock_gettime() then trap into
> do_numa_page(), fail folio_isolate_lru(), record TNF_MIGRATE_FAIL, and
> keep the VMA marked accessed so subsequent scan cycles re-trap it.
> numa_migrate_check() also loses TNF_SHARED classification for VM_SHARED
> non-rmappable VMAs.

This is the same issue as the one mentioned above. Will fix it.

>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_f=
olio-v1-0-ee31b3b253a3@nvidia.com?part=3D22


Best Regards,
Yan, Zi
