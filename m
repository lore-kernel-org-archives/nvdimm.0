Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797539032;
	b=bKxY9RzIFL2GkKQyf/w2UN4jTdvTwEwsXtlA5uoJLxG/rAJ9Wh3YztLtpX1mpz5KgXwx
	 oZutqKyM+kbmiMJysf2tst373YgPJ3kcpbHle+yP4NvY/zYvs3MoSQZMI+Bmzx8OVk/CZ
	 u+QuksQhw/bfku4I+OoN+tvrruv5dvjy8xnYNmehta8hUPAzITZLmUPa5fMacddYPN6U8
	 i10s69L3q7zEGzSM3zicblMN4nyguY/naHGUQatWZFRrReX4hltKtjAkY3QYkjKWva3Cy
	 GMJpcsr/adfzt0IGAgbhNmoYZ+lWRg+VMxG6oftKaCzNwlS7wSWD7gdadyy2fvlU/hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539032;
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
	bh=JADsMMizAbuMjd92qDYWX16fZtSa1YKErwVEt/KR/7A=;
	b=xpMtHv0lc7JFvyGD60qAgqvzaYr6/d0VEtvg+wUY1lsgKccvWyhP/CxsumHFLURYXLfz
	 +we8jjg9mqACbGNTEaSfdKhfn5mMz3EGiKW2c1eQHJ18GHXI2Pn5AjADy7E7e5geSPTvu
	 /jjPPBo/03D9U4prKVst7/aGxFZVdPlhBMAifh9kkGRCXIGHil9hg0DlcaxFuoTYYGT3/
	 kjcljo8bwPhs7RIdkHJ48imnFRYcKr2bbX0X+6w758tqSzKR9CaJ4jY202G6NAPPZuCfZ
	 u8kF5+hnuvzn9gxIS0rOogxHrrEXmZkmAuA1Kae+fR5lbZzO21uTlZ1zsi5oGH+ITJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H2FdxS3q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.49
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013049.outbound.protection.outlook.com [40.93.201.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A173606A32C;
	Thu, 17 Dec 2026 20:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A173606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H2FdxS3q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eand99WyG7JJtZDERISKmtNPM4SIanZBfCjXX4Kxvhqp8VXQlzCA+tM1cr0d6VYCpAr9wmTv0J21Lqp3wBO5VEiDIIVOGIEVzulXC/NWugdVfKde94IGM4U6auI6BGod+7TfTO4fkl5XgeFKRcvESmaTLgsV36SVBoURfJ7YHpaOlxZBcUihPU8JNxPXmf6Oop32yMVdLHfRBMSfUcuLRHcJ4XXPssYL3rnGqihwgYdpQULfS3XSjRzb1NplGDu5gZw4SGdQQhEgPYI8ik6spq93Mtc3/PJjnWa3Sxc5j1sDvuu/5P6lFjIcqy+4uT9iGetvaJMzwXKWKVEPWv5MLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JADsMMizAbuMjd92qDYWX16fZtSa1YKErwVEt/KR/7A=;
 b=fOryQxwB8uwumz8mr/b07axZVJD0XNKLuGDUWRq/p5Yi0rQ0dJaOSYrpJrB6A+beQlla/OknS8ZAtjCOtSeSwYE5yFWN6wHHf7qOGQdQep8kFFCwWsLLTRUPKjrCxSI4fW+kmjzC22McE3S1DbGqPJHV9bwXdWOK70xIHCpnDcNXuVzFev/bvIV4k2vOmur0gkA7ACY8QiEGXNNrSSaGJ1Od8wADWmNZm9cBA9B7/01ESKMQC6GPonVyMnKMNnks9Q+5k4a98emVLw297PxAG1cOOnuOyd2JxN99ftgRwkGkuPTabYEQIoEINICqmhtzEZzD8Dv1tjY9EX7k/4U+gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JADsMMizAbuMjd92qDYWX16fZtSa1YKErwVEt/KR/7A=;
 b=H2FdxS3qI/L1Q268Hnl0EoOW2z2AwM4IZxYQFK4oFWz2u+lBIVbPhKERH/xqoXteyRFE7dLfHeZ4x82RLBNCc4L8YmwbKm018g0MqAXFERLZ4XAK1cv60NUJKJQI1eP4UUXYibDw5FuyRSrnF6JSskgk5OV+YoP3Yc2gbvW5ZCd/wCPWCRMUsapXsKSMDp55DFQ+g6roh7cDWWer1Gc6BOxPrU+scmfEQs5VPZscHQ3Pux3UgHXFZQPGzH9P9YVvEvUaEPTbGJ7ywpCcjU+N3qIzHh5OH3rgSWQELRtXhmKnS1+M9LjaOztM/NyiSdtG0CL5hlQxU3xy0Fw63YELOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by IA4PR12MB721289.namprd12.prod.outlook.com (2603:10b6:207:10b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 20:23:46 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:23:46 +0000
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
 nvdimm@lists.linux.dev, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, dsterba@suse.cz
Subject: Re: [PATCH for 7.6 08/26] btrfs: use btrfs_alloc_folio_array() for
 folio allocation
Date: Thu, 17 Dec 2026 15:23:44 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <2CF1E8D3-4986-439C-9C63-BE69A5C61D5F@nvidia.com>
In-Reply-To: <sashiko-outbox-276120@kernel.org>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-8-ee31b3b253a3@nvidia.com>
 <sashiko-outbox-276120@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN0PR03CA0009.namprd03.prod.outlook.com
 (2603:10b6:208:52f::14) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|IA4PR12MB721289:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d7bec3b-97f3-4f84-f531-08df5c7ba6eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|22082099003|18002099003|261009223027099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|11063799006|261021121427099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	reAX58MzFcBWnDamK3C6QhVdh5RSKvlQYZawyQG+xZFVNx4KKHN1WraBugGO1NcvtsNS9X1Us1cTbwGRqvJ+MWZDN5UPa6nUFqDB7IpONZ+iDFtFD3l5bZWNEM4pxg09ZK7Mjq/NjWhosbYHDeedJKudaT5QbDOOw9/pHx3HAFq5u2F+vP3fKNvbqWkW+Y13AUKeSdQhTQrIls2wtRcIj41uWjCMa+V0srpgwyOX+fPMBQzLs9OkLFHW9ETOOgX9P/kIJP++GOH+l0J0ZWzGsFFhQh4d+UyhfDMZtHcPHZdQIMVdiVcvQU9IxtWpqLg98GlUkxzyNt0XH+SPwWlOQhUpfk/LSqhWUW4vIyMFGuLTlCRLkCl3WNduAgBIEXk0hAjnxxpejUgAyH3SrEX0GlRe7/Uze0FuvF7qcC5jgYcMXxiPVW4XZs4J1f25XOjxZqlPe/B6cTWdIzkQKMFntpD3e3ahbZdnHZY4x4ffIYW9aVk/vmpN903njKXQPSa08p1bgC9dTZKrH3HSmtpmZXBvxfdzigD1e5np27DgXZ37g/4RxfXuim7MmpascdRq/qXlilLs/v6t3LYJ9Gu+npdIpoI34aWSMSNtXvxNOEoWEknRLUikNVKE3gzmIaRMrpOKKvHJdCZW8Xso18qDFsS+Ni3q7sMnRqkwFgTlROo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(22082099003)(18002099003)(261009223027099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(11063799006)(261021121427099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d21sU1ltb3JpWEY5RkNSeVFmNDAxWG1VR3RLb1ppWWFGS1ZSKzNPVGVsM2RE?=
 =?utf-8?B?NDF1SCsvd3R5Q00zTm4wVTBTSDk0eHBrUy9ub0FWWUs4RTlVUmFaUFBJTVBw?=
 =?utf-8?B?ZDJZY1dtOHJ0SldtNTJtSzUzNHZwZnV4VWNLK2NETmFtUjNxSVM5cXZwSzMw?=
 =?utf-8?B?Q213RTJkYVlteEN3YTJ1SStJV0VYblNyZUhiRVdXN3ZORVJPSnR3eXluMzJX?=
 =?utf-8?B?MXZPN1pTaUVZdk9HL05hN254OXBDZ0phMGV3TnhONDNnWHlwMHUxZjlxSFpB?=
 =?utf-8?B?WG94Y2ZWMVlSa0hrZXV1eVJGZzBiWm82encyTDQrc2hVaE8wanpYWmZQTDNO?=
 =?utf-8?B?enpIakhobGlZcDM5QVZhOWJRTXhMekNzci9xdEE3TSs4M2ZYQVlOYnByRGl6?=
 =?utf-8?B?OWJYREVlUGVZaGtrclBieEdKU3plSnJXNTB6UExJUy9PbEFrV29Ic0tPWHBS?=
 =?utf-8?B?d2orUzRqaDZtWWZadjZmRnBEU015ODNjaVI0OFlJN1ZrWGxGZWZsZU1sNWRB?=
 =?utf-8?B?bFZhSTRIdXR6ekY2ZU1IR21BZnovT2IvN0RNWWVmR0pFL2ErVWllSmdpUU1Z?=
 =?utf-8?B?KzZQVkNqTDJPSTdsZVVXV0RzNDRTTG9TWUR0eVNocUt0dFR1bGxjRXoyRTdm?=
 =?utf-8?B?R2ZzbEpoWmhremVqcHJuOHRYSGVSZk0wMXlHT0ZOZ2ZtSUlZWWI0K3BwNnFl?=
 =?utf-8?B?VmVranpwQnA1TnFxSGlaaUR0d2NWMUVnWUtkOVhxY28rQmlIOE1Wd2Qwcjc5?=
 =?utf-8?B?K2R3ckpPcTZYem10TFdUZnpqQmRxTFBqM2dwWTBxeXZ3QmRtcFFydmhIRkM0?=
 =?utf-8?B?aWN2b1FVYm9HN0w1bCtNOUh0NFFtSk1ySVlvR0l5Z1RjazdPSlFlMjJ3czEy?=
 =?utf-8?B?RmM3VzAyRGR6T3pzWWFONmhZeW9QcFRwTnI3RURPT2FneU1UZUQzZnBWa0x2?=
 =?utf-8?B?dzVyV25GMUduZDZqT2FGQ3F6SFpaQSs3SS9NRzRXYUtQK3hQTFU4dEMyWk02?=
 =?utf-8?B?NFhhRXo4MzRVQ0Z4VFhZL3Bxdll2NEUxM0h6REtLK0lVVVRhZ3I4U2FZYmdq?=
 =?utf-8?B?dmo4MFRtQnpna2RXYmJPZzk3T004aUVGdW1TM3ljK2NqSUhQOEtNSnh4akl4?=
 =?utf-8?B?cFNkdk9oaVBSMEN6OTRjaGhUOHZpU0crQWs4aE8rcEUwcm5aTldNZVlRQytv?=
 =?utf-8?B?cnF1dkFUOWNxV2RXY0ZJM2xOaUUzekp0WGIxWHo4djhGVDRHWmRUc0xzTDNv?=
 =?utf-8?B?N3Iwdk5LWWIvRVZObUtNUnJCWG1JOEM2TTUybGJIVytsNEtJWHpCOWUxeFdZ?=
 =?utf-8?B?eFVRanc4S3U4UFRtR2o0WGVhYzIvbzd5QVV1VS9TSVorVU9zL1J0T2FpWnho?=
 =?utf-8?B?SGNFOUlZQjd1WThoc0plZ1VoTVhWUkZDczg5UmFaZWMyOElVbkU0SlV1Z29N?=
 =?utf-8?B?UndzNVdzNEdnS0tubUpGNlJ3S1Jwc0VVZmg1UUpUeUNSa2hGSW4vREMzbWFm?=
 =?utf-8?B?bXZWTTh2YU5oQnpXM25EaDJ1TXZPdWhBM0IyZktTL1o4QnJ2VTY0cW5yRG1U?=
 =?utf-8?B?dW5BWUt4ODZXbWtDczRmdDVNYU9ZeWhVUUgvYW1obkwyb2FZU01OMHBscmVO?=
 =?utf-8?B?QWR4SXkwQURHVE9ZOFlDcFQ4VWFnVWpTaXRwQ0NMNmF4aHZ5ckxybTR6VG9G?=
 =?utf-8?B?VFFGd1VXWjBwL3lxR09zZjB6bDl3dENDRGxRdm1lUTFCWjVub05Pb1VOSW03?=
 =?utf-8?B?emI5T0locFNkWHBpTFAxQ3cwWTE3bXVaWVJCRmx3OStvNTU1Wm12aDlFYk1x?=
 =?utf-8?B?WUozRGdXa1owNFdOdlkyUlM3ZVlZZWM1TnZhbXBXbGZtNUZnQy9rQkNnVEEv?=
 =?utf-8?B?U2M5bmtFb1RxVU1ydGhVYnI4amNIRVhkRW9TYXhlY0dMR3FXTVh2M0p2WTZk?=
 =?utf-8?B?dUhyYmtScDF0V3N4WnZ6dEx4bGZpcldVci94MVhhYmJ3bVFmNkVKSkZRMURp?=
 =?utf-8?B?aDdjbWMzeDZ5Uk5Da3lZSW5MMUwzcUE3Y2huZ2I0SzRQOXlrcmorUGFBNU4x?=
 =?utf-8?B?TXdPdFBWdFI4eGwyelZBU1pNTkNmWWdGRFRnR0N1MjFQV2lPU2tNeFZ2cjBh?=
 =?utf-8?B?b1ZkMnlFVHM3WENtNUM0cGFlVEVrMVZWenFBQ2luMEkvWmJMY3FrSlpTWEpR?=
 =?utf-8?B?QlRJaG42UFFpZGdkUFV6S1pvd0VPQTJ0c1dRRmJMNTlmc014eG55ZlRNVVcr?=
 =?utf-8?B?cHU0WGF6NEtreWFNR095QWN6elFkV053bmRFZlV6U2xrQVFWOGk1b21XZnBi?=
 =?utf-8?Q?VIS0BM3m0Ny07WU4qO?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d7bec3b-97f3-4f84-f531-08df5c7ba6eb
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:23:46.3019
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yGz/sPrG7docD7Y+5GkQ7RMx1iuP4EaE2vdc+1KfrP8sB0XByuJ4HBLDGJhDn4Kc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB721289

On 17 Dec 2026, at 15:07, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] btrfs: alloc_eb_folio_array() drops bulk allocation and
>   changes NUMA policy
> - [Low] btrfs: redundant stack folio_array and copy loop in
>   alloc_eb_folio_array()
> --
>
> commit 29c0f887eb8b0ebe6d5a3267496a845fe85746c5
> Author: Zi Yan <ziy@nvidia.com>
>
> btrfs: use btrfs_alloc_folio_array() for folio allocation
>
> This commit changes alloc_eb_folio_array() to allocate order-0 folios
> directly via btrfs_alloc_folio_array() instead of calling
> btrfs_alloc_page_array() and converting pages with page_folio().
>
>> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
>> index b2739838c6462..8b88164c6b48e 100644
>> --- a/fs/btrfs/extent_io.c
>> +++ b/fs/btrfs/extent_io.c
>> @@ -708,16 +708,16 @@ int btrfs_alloc_page_array(unsigned int nr_pages, =
struct page **page_array, gfp_
>>   */
>>  static int alloc_eb_folio_array(struct extent_buffer *eb, gfp_t gfp)
>>  {
>> -	struct page *page_array[INLINE_EXTENT_BUFFER_PAGES] =3D { 0 };
>> +	struct folio *folio_array[INLINE_EXTENT_BUFFER_PAGES] =3D { 0 };
>>  	int num_pages =3D num_extent_pages(eb);
>>  	int ret;
>>
>> -	ret =3D btrfs_alloc_page_array(num_pages, page_array, gfp);
>> +	ret =3D btrfs_alloc_folio_array(num_pages, 0, folio_array, gfp);
>
> [Severity: Medium]
> Does switching to btrfs_alloc_folio_array() regress metadata allocation b=
y
> dropping bulk allocation?

Yes. I discussed this with willy and willy suggested using the current form=
.

Alternatively, like Sashiko said below, a bulk order-0 folio allocator
is needed for this specific use case. BTW, Vlastimil suggested it
in the past[1] in a different context.


[1] https://lore.kernel.org/all/df21e8b0-a67b-4b71-8178-91221b596949@kernel=
.org/

>
> btrfs_alloc_page_array() uses alloc_pages_bulk() to grab all order-0 page=
s
> under one PCP lock on numa_mem_id().  btrfs_alloc_folio_array() loops ove=
r
> folio_alloc() per page, repeating mempolicy lookup, watermark checks, and
> PCP locking on every uncached multi-page extent buffer.
>
> Because folio_alloc() also honors current->mempolicy per page,
> MPOL_INTERLEAVE scatters an extent buffer's pages across NUMA nodes.  Tha=
t
> forces page_contig to false in alloc_extent_buffer(), leaving eb->addr
> NULL and disabling the contiguous access fast paths.
>
> Neither change is mentioned in the commit message; preserving bulk
> allocation would require a bulk folio allocator.

Will mention this change explicitly in the commit message.

>
>>  	if (ret < 0)
>>  		return ret;
>>
>>  	for (int i =3D 0; i < num_pages; i++)
>> -		eb->folios[i] =3D page_folio(page_array[i]);
>> +		eb->folios[i] =3D folio_array[i];
>
> [Severity: Low]
> Can folio_array and this copy loop be dropped by passing eb->folios
> directly to btrfs_alloc_folio_array()?
>
> All callers allocate eb with kmem_cache_zalloc(), so eb->folios is alread=
y
> zeroed, and btrfs_alloc_folio_array() resets entries to NULL on failure.
> Passing eb->folios directly avoids 128 bytes of stack usage on 64-bit
> 4 KiB-page systems and the redundant copy loop.

Good point. Will do this if we decide btrfs_alloc_folio_array() will be
used here.

>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_f=
olio-v1-0-ee31b3b253a3@nvidia.com?part=3D8


Best Regards,
Yan, Zi
