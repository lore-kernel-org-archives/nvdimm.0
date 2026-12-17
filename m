Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538476;
	b=xHn8rR+8g4wnHTL7BJWqmzE9IdAfsB080Fa+M0zOmudomY0m5uk2xGCCQ9CZRE9Gdz1i
	 GBQr0S3eTF1M/FcOzjubk+23Z34rabGIAgURIZn+puVSkiOH9V2WS86k5+OEZWxLQsPbJ
	 VtNwWvvMuVr3mt8lVz/R6T0WqcW1SMOZbtDpXPw1h4Tfqqhg7gBSC1I9u07ApEH0/GGVS
	 QeZCBVEsn3oRscD6PEL/mZsbW0LjMPGqMGAiaBQH5RXZ2uHUFuqQEsTdzhJxZrcVvN1As
	 hnNCHZdV2i5avoKLab8vHj14dxfa6goBZek3pzvaEFfPlBFbFppN6M+W5vcTdWqSEfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538476;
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
	bh=GwfKugci0tRBJ7mjCb4d96kUZ9K1ok591lbFxdAkHG8=;
	b=w/3Znfka7wETNEv6Ao9s90NmO98RpJ/nI0+N/4VCmj93T5jbhjkNKn08OJ7E6dRd8SV/
	 zjufrWEDLAxBhL/JbppClAuOA0602ZFrnk2yIdw3vU/MqK0iJ94IS0rBIr0A0d5SZSHGt
	 62Sp5kIHLDSOuo0wQSMZFM2zO8uHWZZ+MnukYHBpI7kA18RhWwGZj/koAfLlQ/hiYtzqG
	 qDrZOb+Fxk7gfmwfqB6o2fB3rjwYrr4MRzSiQU04NE3/98KffVDBmHVEc3uPxYNXxJpH+
	 2AU83gWomqzqWJwk/OAuUAabawdgxATyRQUEaZrH7cPEn9JvP6RbYEGf+Gt++7Mt4/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ie34DGkd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010023.outbound.protection.outlook.com [52.101.56.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74FB606A323;
	Thu, 17 Dec 2026 20:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74FB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ie34DGkd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g9fRRSyoZscbCrEXD7GVrCtU/Z/gDHAc3Bv2VJhBUHcP0WFd+vd2GRbsilmWE4MfrFAZnRmdteJORfeGmtAqdHdoAGy8ILTub+KIXgItNmDvYOiPuZo6OMW63nfGuc6zpo0NJP0zXGhupOb1CnX3nYxaG7ivfTQ4jwgGtD5aKZ4Ng2H9lSgsmzo37E1y4/+0Ks469RNe5Ba1W/do3UuYlQNlwordhi17nku/Ug3OxkDDKeYojHO5ulzMhGj8OU7iNPo1WbDdCkNJHKz4NTIEb2Iablff5LDe6SN/j80sSCELSL/QSXrKXKvY7g61VpLBKoenacWE/jMCE767cMkMKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GwfKugci0tRBJ7mjCb4d96kUZ9K1ok591lbFxdAkHG8=;
 b=mLP6qAGXydj0zZ5K+3Ccj1tBRiZy+dXPRnmc9f7fOf0YebEFwEQr6zIBLl22+xAn/TCVuf9mJC3MdfWvoiBx7R6t87ahTWpUcIIcRJoTJKJ07EleqbV2Hx0X2j1+pIuWlwv4T14mqxQnusBu89OkYgOvJopfixVoFxuZWugBtAtU08nsZtS9yU55CNmMTEeGZe7ADHAVJ16uN8sUgSgFOgt137rit2vIW1+Ilkmm4tKiZmYpL3y+AblJzi9lCWIkwh/SpXAjR5yGC4eE4iRH7hj8ch0HjfF3wHlSmIsgjsfbiL2VvyiSqJTx3H7K9R3FEf1BlwF1uVJkREvRDkN+xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GwfKugci0tRBJ7mjCb4d96kUZ9K1ok591lbFxdAkHG8=;
 b=Ie34DGkdGGM2j7PPdvZ6YtdG4I/+tInKVo/F1khctq6OY7a2+yl1MaTgc21aeRl2Dvbn+FOjKGOz/jJ5QO8uvhunBJVaJUTgWe0fFpESQY1rAzMntx7uh1vC+Ya2aQ82LO7xM47tx3k2ElDdGLyRA+FDOZ6NBzmCXrrRQIVEqlDMJR21wD0jJ3SCNLZDNjImbYO7Hu3/GpdQhDqOpdf2tZLF1GAiatuJ70eM1wYbuYMi8UXCsbBMzjd4bpEdgzyIaVDkE1YCNMRfF5BYN1EZHk6hRGufwvPx3DlGdeQLfElnvMrWHnbhdBevWvAir+cbM0Znrfyu2/riKfWxPFHlRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by LY0PR12MB016253.namprd12.prod.outlook.com (2603:10b6:404:222::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 20:14:31 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:14:31 +0000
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
 nvdimm@lists.linux.dev, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <tatashin@kernel.org>, dsterba@suse.cz
Subject: Re: [PATCH for 7.6 05/26] mm/memfd_luo: mark restored memfd folio
 rmappable
Date: Thu, 17 Dec 2026 15:14:29 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <2E294170-DA6B-485E-B35D-035B42AC4980@nvidia.com>
In-Reply-To: <sashiko-outbox-276117@kernel.org>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-5-ee31b3b253a3@nvidia.com>
 <sashiko-outbox-276117@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR13CA0304.namprd13.prod.outlook.com
 (2603:10b6:208:2c1::9) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|LY0PR12MB016253:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c5f173e-4fbc-496b-4d5d-08df5c7a5c20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|7416014|1800799024|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	fAEh7lJkNvllpSUUVzq/X0zO0ef/KbK0jJx39OD0889GsOZ6gv3TS04amjmf2tK8UMEWJy+HUX4NdeQQT/6kq3v39Lh2Dy91B2t8cipEneps7hWQw+jDtfZNhxzm3gliwobkGhkNx0OUJjZzEGaWcF1/IU3Sw21OUXaycxPzxQsg8FHFXe2SKEHfd8keykMrsb1SBJAOgG4WTj9wAyxQVOXIRvNPjLGT4yllXexlS8N42DJJdch6PnWSBQEceCkRoroulpOwFioMtfpCSMrsfBgca9gaMMVGMvcPaTMGTSnvXU+DKg90ndEsgrFmum7olojc4FSW6Y7LsLC+ZoDzPOf3sbH8cRxFe+SqWid0vrNst245ZId+08Ag05AKADaaIQJVKI5neIamwpUITSCJkDaTcrQYL0U8b0kgr4WYlOpCIEIBKeKHYPiF5/0pG+ChTcR5/sMoOIT8MF+h/fJJ7VLzJNCr+PhWvCAjN6NQGU1zo8aDlZdJ+09cvsmYqsyioPINPGFlQWsE1BhBOO8lQKkMjFYBNjcpe7QrUU5s8eZUdQhJEWLGGjykDqwvaRMHRGc4v5lkLAIHyf8zCUT0YJolYySjjK/cVZn7D4zVX7pQ/hSRD10LTS2bjwExAE88rujnhRdXJSsWoRNzeIt0gvf9Obxx5b78i58WwwbzUZM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(7416014)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TGZRUjFxRXVEOXBoTHJNQjdqRFUvZmllUWhpZmZNL1crOC9xSWdIL0dJME9X?=
 =?utf-8?B?ZDhtS1J3Q3NFeldaZlpPMUVpYnJoWGZWQ0lBNnI4cGVwc0hiMmxSeGNPSDhm?=
 =?utf-8?B?THFlVXIyTW1lUVk1UlFFcGJBdC91bER3ZXhGSnU1UllsUkRkQjJUWHJZdmRp?=
 =?utf-8?B?SEtZdThYWFdUMkhQckwwRWRPZ002aDRvSzVSMkJUNUNTZGJFZnBPWmRRRDRt?=
 =?utf-8?B?K05DYkZuZnpSMFkrcHdZdmNjS3pwTXhVWFdQWXlsNjZzWis2K1JtVm1aYkhS?=
 =?utf-8?B?TG9xakRXRXBIbFlYT29LbjZHZFdlamd0SjhNWjlMamQ0MVh1Mm9kZDhRaHdU?=
 =?utf-8?B?RmFzMkhhNG0ycjMyM0VnUi9PN3I3SXRuYjdCcFN1ejk3dDhBNFVleWpIVUtI?=
 =?utf-8?B?cFltUkxDOU91VkpzcTFKOWR0MUZNNWJWVGQwWVlpYnR6U0F5UHpra3FDVDFr?=
 =?utf-8?B?ekVqSkN6UW9BakcxTlE2OVR1MEQ4dytSUXMwd0QvelZMWEhpWkdJU0hmS2tz?=
 =?utf-8?B?NlNSbFNuc0dsOHJHZld4YitST2k3ZGlMWjd5K0Eybm9NSlhoVDlDNDhwQWZS?=
 =?utf-8?B?MDNqRFhVb3BCTVdpTXJPUFh2YkZCVEtvMnZjdGNYbzFBQWs5TzlWYnR3dXNP?=
 =?utf-8?B?NnBETytGMFI2ZTkrcTVTRkFvTnhSZnlhb1V3NU1JY3BFZS9iRmFmREttVC9T?=
 =?utf-8?B?bDREU0ZuNEN6RUt0dHpCb1lZYjBNNWNJQzNLY25ZVFR2NmlFTzYwSlp3Z0Yv?=
 =?utf-8?B?Z054VnFka0N1aFQ4UmNHOWRmWGQ4Y1BMWXU1QjlRSjhlT25oVkZ2a3NMWm1W?=
 =?utf-8?B?Y2tGdDZBTXpkNFRLNmk2Q2V1UFpia2dFUmdoYXd1TzBXbVF3M1VQNTV0L1Jx?=
 =?utf-8?B?Wk9FRC9GNlE4dGptQTNKTnRpMVVqVjB3eUdZS0dRc3ZJR1BDZXF2R0hsY0Uv?=
 =?utf-8?B?Njl5Q3RKRXBpYXVqZmcvY3pLUVBMZE5TVGNkSHdQNTZ0b3p0and6V1lpUXAz?=
 =?utf-8?B?ckxoMHpJN1FWblhuYkJwdDlWbFpjNGk4eVVjamtJQnJOb1A1cHVyS1I5SmhN?=
 =?utf-8?B?SzRSeGtiVERGN2o3bXdYd1Fib254ZXJGYzQxQ24ybnpSYUVkVGJzdzljaDBm?=
 =?utf-8?B?KzkvVGFIYjUvVEhhU0FaeDdPR0FhdElJMTVuNnZlbzU5VGFiLzhDMkZBNytP?=
 =?utf-8?B?OElmS28xblNhMWpETkwvNi8xTmVnTTFRUjFpRWVwS2lnYkVqb2U1MXVORzVm?=
 =?utf-8?B?N1kwaHBRT3RpMGlwUmJ4TEZaUzhGSVVzcEFKN01lUnl3ZU9uOG9laHpHMXU4?=
 =?utf-8?B?bERhOUVqZGtvTlRQdWhhZnRHa2YvVUFUakhTMXZkcmVGb0hUK2V4Qzl1dXNT?=
 =?utf-8?B?eXVEVzBOSzZZeCtyd214Tnk0NllrQXNQazJIMmptU0V4VlpKVlN3TDhSQ3JB?=
 =?utf-8?B?WnVHdG95Q25lck5jOUFQV3NEaUdHWlJoWm1QM3gxQlluZmdvWFhzOHpzd1NN?=
 =?utf-8?B?aVl4OEJkb2xHT3pqOWt5aCsrV1dMd1VlWm1RVVFmaGFteTRrWXV0VmpGZ2xq?=
 =?utf-8?B?aFg0U1F3Q0JXTjZlK3Vtc0FYTVFWL1hheWpDc2dPTlN0eXAwWjBsQ3NYMmFi?=
 =?utf-8?B?dEVyOWd5VWdhQ1dpTWJQZUpqS2V3Ri9NcWdCaVBnaW9WMnR5d1FjSjJKVjhZ?=
 =?utf-8?B?anJ1N1NZc2hGNU8zRTNvMFdnc0U0aDlCS0NtZGo2SXVkaVJTdVZNNTNka0Nh?=
 =?utf-8?B?SlQ5NlhVOVg1d0x3Mlo4ZlV1ZGR5U3hoK1gxVGhBSVhzQ2Q5V3h4RWc4VE5L?=
 =?utf-8?B?aTc2TnRCOElHYzVKemN4NkhDeHk0WU45ZXN1N1JKZ2czR3hDTjRuQ2JUOTRM?=
 =?utf-8?B?RTM4UCtqMUZDRUdKQS9DNmRDMTQ3ZXJ4Vm9FVXhHbzI3UHhJYnhVazE3cGRH?=
 =?utf-8?B?Q0dnUTJhM0RHMVM2dThnQzg0RHV1Y0xCMUVGd3hvanpjSWZleE41OThTTThE?=
 =?utf-8?B?bkhBYjZBWThmWUJRRWJrRStTTjhYMU16MjgvQTVCeG52bGlsQzBWZmpxeXNC?=
 =?utf-8?B?dTZrYkd4bVZhM3RoMTRMR3kxb29BVG9Pc2xhOVJ1UDg2bjNqOUZ3TXlpL0pp?=
 =?utf-8?B?TWFHOUdRdUxVNHlNSjhEVmJhbWVQeXQ4Z0pRdE9DeDBic3k0VTlVSTAxdG5p?=
 =?utf-8?B?eTc5b1VJVlRVTitwbHF4YVlyWnBmcEpQVW80R2pUNkZmV2ZQR2lYdHJvMDl0?=
 =?utf-8?B?L25zamtJTjRIdEVSZlJOSTZJdFBSWm0xUFVwYy9vT2lCN1FGRm1pOGRNRk9R?=
 =?utf-8?Q?j35fTEzqcDnFNcWkFM?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c5f173e-4fbc-496b-4d5d-08df5c7a5c20
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:14:31.3006
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UNsTllLsErmqSXiom0JHe6X0x1ZHuedKibC8HIT161RoNTkslaL/MjEISsI8tM4g
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB016253

On 17 Dec 2026, at 15:07, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/memfd_luo: call page_rmappable_folio() on unfrozen folio
> --
>
> commit cd077d435727e4964839ee786fded0cbf4cc16f6
> Author: Zi Yan <ziy@nvidia.com>
>
> mm/memfd_luo: mark restored memfd folio rmappable
>
> This commit calls page_rmappable_folio() on folios restored by
> kho_restore_folio() in memfd_luo_retrieve_folios() before inserting them =
into
> the shmem page cache.
>
>> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
>> index 6b68220275ebe..52051dfb5d53e 100644
>> --- a/mm/memfd_luo.c
>> +++ b/mm/memfd_luo.c
>> @@ -441,6 +441,7 @@ static int memfd_luo_retrieve_folios(struct file *fi=
le,
>>  			err =3D -EIO;
>>  			goto put_folios;
>>  		}
>> +		folio =3D page_rmappable_folio(&folio->page);
>
> [Severity: Medium]
> Can a concurrent PFN walker observe this folio before page_rmappable_foli=
o()
> finishes setting it up?
>
> kho_restore_folio() calls kho_init_folio(), which sets the head page refc=
ount
> to 1 with relaxed set_page_count(page, 1).  Calling page_rmappable_folio(=
)
> afterwards leaves the folio unfrozen without a release barrier, breaking =
the
> contract from commit "mm: mark folios rmappable before unfreezing them":
>
> CPU0                                 CPU1
> memfd_luo_retrieve_folios()
>   kho_restore_folio()
>     kho_init_folio()
>       set_page_count(page, 1)
>                                      __damon_get_folio()
>                                        folio_try_get()  <-- missing flags
>   page_rmappable_folio(&folio->page)
>
> A speculative PFN walker such as __damon_get_folio() can acquire a refere=
nce
> before PG_large_rmappable (and later PG_folio across subpages) is publish=
ed.
> Keeping the folio frozen until page_rmappable_folio_unfreeze() runs would
> close this window.

Yes, exactly. I mentioned this issue in the cover letter. This
requires introducing a new function like kho_restore_frozen_folio()
first. Maybe I should add that as a new preparation patch.

>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_f=
olio-v1-0-ee31b3b253a3@nvidia.com?part=3D5


Best Regards,
Yan, Zi
