Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797954425;
	b=mITJpKWViUwqy+Cqb7US+NxiUTYsXJYmZ8XjtTFHxF5AAnmtsXDIjSbRvIZGxglaUjPj
	 Oi7/qaMT6xp77FiC3PS0n1FAy3rVHb3AGYY6sIqHSNMRzfGuYH7iKdMFWuNkO0odCJTgl
	 GVUWpwh5cYjuCEZ0U+eL0Gzaz3aO6KZGBZBY5LIwW13MeUGCvV5798W6DezK1I/cb1uR5
	 MR2ILz79kTfV4SXMuZh6jH4qLGYuHS2gU/P0YB5qWiodK25BbLnVjrhaGHshxnOfdfY2C
	 /ohNq094rMPoPjWIC+zQ7MuzS9oGsRCUS2M8+RpNpRLPZ4t4dJnTC/FntU60thqodrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954425;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RZa2yFEaUrsRx2G9u4Qj94qxgu+yMT4X/ezkQtWNFyE=;
	b=Blzmuvcun++L84qrl5x3Uxw0jBupasiGQipjRONiCVKcgibALnAaILNp5odOMSLdZkP1
	 p9bUPvSUJh0I0enJMde2E9ZA02eHkXSvUBB5e6W0rEoW1YmteIh3hqQelxzhb2863UJ5V
	 Pi1leMujRHt5ciIngymod+DtcNz4UIr6A/Xkw1bmlzXbEjrwQ+CC4TXmByspv1KvbFUKg
	 rUj7qzcKzwVWqK9cr0w4oyrUN4nrBRGhu2ZA3eS3Y43KzOh3RSu+50iLURN1mGA2womCI
	 qRjsbqle0/sezU0uKRshHn9MpRvDzwUHetPPi0LaUaUQdBcy97e7lkyxnLhTEg8EpEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=DVxPYwTQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.23
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010023.outbound.protection.outlook.com [52.103.66.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E30606A33D;
	Tue, 22 Dec 2026 15:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E30606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=DVxPYwTQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vEXIvxMVfNYt3HyBuAGwzXZ6WEzjM+0Fxgj6Ih/3KGjx4dx/RcaVOk8rA4PmsdEIUFt0ZeKqfQk8HiYCRzwszSOOg357boTnwwCZjfTHD1VXt6Xh7Jtx5jWKB2LC9SKCma8EWiuyqazgO453BNYkWNXRXrfT1qKJwOe4GH+MgIBVaq4/0GEqZ6ZA4UHBA5o7LPNbrPH015uiaaAfpdHPtox75JViIOriU26Hj0aWLsvMpjMMk7L0DPZMhlDs+GWjF0IvGeTCWcsCXiht9u+YvxZTis/Qs5mxifSp5oIAbpzTMEst98nZfWKVvZnCtZYQoHsXeVwXasqlFOTDNzYlvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RZa2yFEaUrsRx2G9u4Qj94qxgu+yMT4X/ezkQtWNFyE=;
 b=CDGcwK3ePcMNvwT2gqCqYIGW83wtTD7Vi1yC+WdSrZS1YX5wgqAPDEzvnvBAsf0R6Rw1FInMpnjr0r9m3FqUx6kmSloDrD61EK31VwROiwkl1tELfNbaTJxT8He3noCoiyMBP8gRNC+ikrW+8tynEoON1Zkivd5uqIZrAjfnQwqV5n8xIFJgCsAgGSRSLooC2Sd76X9riZ38OoY9SzuZlvKcR3nmte3CiKUIo5ZZ3nQatkfo+tlpJky4hMSKbfmu+pifHLwiVEitalxzScHig7NdHw8RCCjdCABrmDLN1FcMZ3HYpfkKfacQ4ctSHeDelEJnwJjSAMv8OmatkvIuKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RZa2yFEaUrsRx2G9u4Qj94qxgu+yMT4X/ezkQtWNFyE=;
 b=DVxPYwTQcUYsXFuak4+zufbcbiI3brg4n14vV5+1cPz5bA/HuOtXZqRnuR6myA1Ov0bzW4wC2v3awn5AEOzArVQsW7SGdd/stKRJcvTb5rHFIRL6Ob5ApbJ0XER4q4H6aiFu3BHHlhe1vj/+wtk9r4COKjjXkeRqKbX4aXtJJuqG5P6Ih9KtZrye+KoVdhH2zRqO7cilZ8WMlafoZMRiU4fZcY8VCS7bcDuHwthxuciE8DsAi7lPUz4jPTEgcA/6OIy6C8WIJa4oMb1lhQENDKcnpwM9LPCmv5M62oyNjR3hjJOOX6CCWabCMahsKMf2WsrTQRfjt7SkBOv4yqR2TQ==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY7PR01MB14357.jpnprd01.prod.outlook.com (2603:1096:405:246::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:46:54 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 15:46:54 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH v3 00/14] virtio: support devices that own their virtqueue
	 memory
Message-ID:
 <OS3PR01MB1025187B814F1FDDAF5D696EDE758A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <graf@amazon.de>
Cc: <fan.jiaming@hotmail.com>, <jaspwise@amazon.co.uk>, 
	<mst@redhat.com>, <jasowangio@gmail.com>, 
	<eperezma@redhat.com>, <xuanzhuo@linux.alibaba.com>, 
	<virtualization@lists.linux.dev>, <nh-open-source@amazon.com>, 
	<stefanha@redhat.com>, <pbonzini@redhat.com>, 
	<parav@nvidia.com>, <pasic@linux.ibm.com>, 
	<linux-kernel@vger.kernel.org>, <airlied@redhat.com>, 
	<kraxel@redhat.com>, <dmitry.osipenko@collabora.com>, 
	<gurchetansingh@chromium.org>, <olvaffe@gmail.com>, 
	<maarten.lankhorst@linux.intel.com>, <mripard@kernel.org>, 
	<tzimmermann@suse.de>, <simona@ffwll.ch>, 
	<dri-devel@lists.freedesktop.org>, <axboe@kernel.dk>, 
	<linux-block@vger.kernel.org>, <pankaj.gupta.linux@gmail.com>, 
	<nvdimm@lists.linux.dev>, <rusty@rustcorp.com.au>
In-Reply-To: <21826db3-e3a8-4fe6-bc87-a6b336f7bd25@amazon.de>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
	<OS3PR01MB10251716E797CDB6D391C33DFE75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<2cfc89b9-a1cb-415e-9c0a-914fa142f081@amazon.com>
	<OS3PR01MB102519DDDA4F1757086445F91E75B2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<21826db3-e3a8-4fe6-bc87-a6b336f7bd25@amazon.de>
Date: Tue, 22 Dec 2026 15:46:48 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0015.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::13) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <8e434ef7-75a5-4459-a004-82305aa96b67@milk.local>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY7PR01MB14357:EE_
X-MS-Office365-Filtering-Correlation-Id: 6479216b-826a-41f6-5ffa-08df6042cd8e
X-MS-Exchange-SLBlob-MailProps:
	Z68gl6A5j2981iOqa3TIFE7v3cGH1r/4x0tkkzUhMQ2gXxbwMsn7kYeBj9WQm/HfH/vI70J8X6k0j0XSLIQlmasWiMBxR2QBefpbLIZ5Hzn/YhaTHDgBb1UXSHVTmWIoNQQXt+W6/IVYcxP6dK6eDi6u5uxztyYeIuWUmCcQWP/SIu09jHcX60+3S39z6PsmLFIaLi3eW651rnHqbUJzEgXeF+QPtf1iQMnfLi6HR6j5/fTPJoJ5WJ/VgBmmBZb5mlfTmZ2zpkhYCQ9qaF05VYZieBvAc5n/K7439ODtHZNg4yxdoPmd6x5yby5fheXPKYUaClxSHigudmp84wQId1yqGK8mfGcl+CHaLIWQvONunfNYcdVFlSBaboLRMMnDZ8W8KV9SJBOKe/eBN+Ao327imj/DfXo39wrt8KHBPqArpT67hrC7S4vojHP9NjUY1hJB8/OHkWm+bU0lZ7w2CA2hEE0y8/pEg8KBU/3dlXWNAuwl1MjCb/eLIsRyDmTXJhFUSY8tU4YMNzPYxU2OeTV2F4MQr1BtszSXSfrvq7AqRkYxvIfJ7v0r3Zra62UsPpZY2cFznIu1Dsvyb38hpdCGDIU85U0W6ruR+n3pQXe1oVjUXfpiuGXPT4/UFfWa+Xi9Q8IwmGlik5tXbLI/wF2v5IG14pkL3LIXmAUZKmn4XaV7FLGdjNtZINqLYGM1/Hk0IlpuYd7TT0OkN0nxDzqWP+8A6GTQS93Z/bY31fde4U+2LoucZzxxc+zAsRKxoknBoeMr+cVDGlrMHrkgFy2vujMCoeysagysQ8n+atvOjgfeuvHvdouEtNt9iCFW
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|25010399006|15080799012|5072599009|41001999006|22091999003|6090799003|24021099003|24121999003|55001999006|25031999004|12121999013|51005399006|19110799012|8060799015|56899033|4302099013|3412199025|440099028|10035399007|12091999003|1602099012|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?WWZkc1NMVXl1SVVGZ0hmSlh0ZWpEYVZzbmhHaWFaT1dJZUZWVXZaSmFIMkUv?=
 =?utf-8?B?clNwT2VqQndTMk5IZ0t0OUUxWDRuVStmNkU5bWVkMTlCMUhVNUo4TWNpcUlL?=
 =?utf-8?B?MmtBeGxWckZrYTY1MC9iYXI4WlhFRi9BcTJsMmUvcUZNUk15ODU3V3R5R21o?=
 =?utf-8?B?SGZKc0x1N1gzUmVYb0xuYjlPbUYvd0RHSFVoak1sQXpYa25Bc3VRa2hzMlla?=
 =?utf-8?B?eVVBdC9FSDc5Z1pOTm1kTXBad0xtT1UxVndHbE54SXhJcWNvT0sxcUZhRkxR?=
 =?utf-8?B?SlJmVGFldkhUTkVybm40eVlyem1qcWs5MUNJa0diNlplZ1NqZFJjQzFxUklv?=
 =?utf-8?B?d1NteW1JYlZhRmdUQVNNZnIvYTdNTVJ6OFZyNGFBUUw1MDFVTTh3aHo4b3ZY?=
 =?utf-8?B?R0VIaTlSUVBHYnVFWVZDQUIwaXFPUm1vUFo3VzdxQ0lnTVBPUG9YSHI2T2FG?=
 =?utf-8?B?eVkrRGZ4RjVKRGQ1bU9jaktYKzJJbzFQSGUzQTREbXdjVW9YaDdieVhjUHJO?=
 =?utf-8?B?UVdiU1RGL3V5QWplMHFKZXVlUERWVFd3eFFPWE5JNXlPbHkzWmZ2RVBRTW1z?=
 =?utf-8?B?THdNL0RRS2JkU2dnc1M5TzVkUlRPckdoMXFCS0V2MEZ5ZjJuTXRtY0drZzl5?=
 =?utf-8?B?NUpmSDBMOVN6OUhJRDRJbUV4dlordHVhL0NqTTlJTE1sREJMWHRWRHRVSnFR?=
 =?utf-8?B?NElmVjUwNHVrOC8rQkNOd3QrSy9xczhWUTRVWEV3UUFGQmJRL05YNXNqZkRk?=
 =?utf-8?B?a2Fqa2hJZWYwU3p6cVVCWVlQang1aDNPWUZTVXJjUXFicS9OREdTSUZWTTNW?=
 =?utf-8?B?SFAyQ0cvbkordjNDZVBKWm1ra2MwSmdPWGRseHZ1RGZVZHpGemtIU0thSWVF?=
 =?utf-8?B?Rng3VlV2NXhYcXAvWGNBMU44TjZxbll4aXhidDRkcndFcjlhYkczS21IdGFa?=
 =?utf-8?B?NkozNGpLazNVZ1ZRL3YvOHBOWVFSRytwT1l6ZlpTMnpRQjVTdHE3enBHN1Ur?=
 =?utf-8?B?UU5jaExLVk1KYXVZUTBjNUFjTkJ1U1RBSHhxZFdaanRQOGRpK1U1ZXdtOWVZ?=
 =?utf-8?B?SC82TGlEVGNucjNwbmpFSUpnMVdxVk5aUmhPQTFNM1o1L3BEYy9LL1pQOERi?=
 =?utf-8?B?WDNRWFZjcjZ2a1pDeWp1Qkd2SzRDaXlaRGYzTTJmSk0zN09DNENqcVNWZnA0?=
 =?utf-8?B?dU5oWmZUd2F5T0hOTVI2bVJvT0lsVXpOM3FSZ212NG4wOGs0UnFyckg4WTFT?=
 =?utf-8?B?RjVoaFNvV0cyRisyVFdOQ1Y3cndjbE9vM1N2aTNTcWxIVURObGJLZ2s2VU9l?=
 =?utf-8?B?U2doVmh2VFIrTVQ1WmFoVGh5Vm5zSkU1OWYwNjlJTmZxNFVUQkFUM0luMUln?=
 =?utf-8?B?aDY2SFFhS2k1NkxEejFwbS9VYWpqRERNNFNZbkZlOVVZaUNFNWlqKzhLNjJ1?=
 =?utf-8?B?WVRta1BCMmk3SVZ3RGg1bjZHYXNEQzFDc0g2VXlaMUd1UlVCaDVNT1p6TXkv?=
 =?utf-8?B?ZUNVWVBkQUNWWFRvRVVYRjR1TGJNdkRkVGlianhTcGYyMWFObU5VOTlvRUJr?=
 =?utf-8?B?aXhCYXNXeldlSGE0NDdNdlk5ZGZaaXJYRHNoRFBOMXV4VzM0YlR3VU01N2N5?=
 =?utf-8?B?ZDY4UDJHTk1DR01XeFQzWCtDQU9BZmNYb2pCZmhtVFcxbkNZQTJkVFNwZ1hU?=
 =?utf-8?Q?zo+IbkJ4x7S4sjWBRUfA?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bEhkc3pST1hweHBwdFVLVERibTlvMkwvejY0Q056cGluWXplVzBXV2I0ZGpt?=
 =?utf-8?B?U3hhN2d3MGtMdkxsK1FvcU1pNWZCZGxhY1htUHZGU1JHWmJRclNvRXNVbnlH?=
 =?utf-8?B?Z3JrVXk4cVM1LzltN3FUdTR2RU9IdWFvS3A3OG9SMXhuc3VobEhDOVRmY0Yw?=
 =?utf-8?B?akVLenljdnhUci9HSGN4bTFuNVJ1RWV0MTUrK2ZtR3BHN1FKOWIzU0ljQWtC?=
 =?utf-8?B?WmQ3ZlBLUVlLTURENkY3OE5pTHAyWlBsV3J5KzJTMEFFMVBUdTRhUU9xMCtK?=
 =?utf-8?B?eW1iakxrd2Jkc09IU2J4QVhnZkxCWEVXNDBJVkpxd2NaZGtQSWk5aU8wUGxU?=
 =?utf-8?B?WHRraDhqNzFqdnlwOVB0b1Q1Y05NTWxzY3N1UmptZEpubFhxWkkwZzl3bDJX?=
 =?utf-8?B?QlpFcFpyZFRmYytGZmY5ejU4Nm4rQTJIRVdqT3V1ZEtTdkI1d2REODNVWHRL?=
 =?utf-8?B?Z003ZWowYTBLTjY0bHcxVmRkdWZGdlhrbFF3T3Bhdi92b3JtWFJDU2swRnF5?=
 =?utf-8?B?M0U5a2tjSU5GUHcyUk4zbVc2UmIvRkpDZTVzS1JySmZkL1BOVzZRN1Jkd0pm?=
 =?utf-8?B?S1FZTHNvYVMwL1lmTG9ZV1RYSkFwem8rNnBZVW9YY0UzMzR3cjcySWg1Tmlm?=
 =?utf-8?B?WjM4aU84eTdyNE9DM1RZK2NaR0F6NTQxVlNFUHVJL2JaVmViRldOTTlieU8y?=
 =?utf-8?B?OVBHMVdmQmgzWWhLcmp5ckFkcWVWRXZBOGNBL2lLaFIzYzdHbnZGSlltOXg1?=
 =?utf-8?B?R0F6eCtzS21jSlc0WmVaTFBlOUxmTkhnREZOd0JUaTRTekd6TnZyUGNqN3A3?=
 =?utf-8?B?OU1yeU5KTzJWYzQ4ZXlHUFZzaDZMcmQ2aldKTVUvejNRVWtuTHo5eWRVT1Rw?=
 =?utf-8?B?NHpDT2JlUHMrTU1BVGxkUklMaDNBNFRRNXhPSmRsUlNrd2tQU3hidWVBeXlk?=
 =?utf-8?B?bmpiV0lUSmVwTGVWeSt6VnFNVUoyZEdZTzVBNm12Z1NDeTB3RHg4d3pQcmdR?=
 =?utf-8?B?d3BSSjlEVmxSTzZrcldXMVZXQkR1KzhtVEpxalplUko4TE9CZEVNT1VZQk1T?=
 =?utf-8?B?Z2tpTmlieGhUTUEydFNkSlVZQWhQSnhuZ0RxT0VRRWtHZWJabkREVHpza3Nm?=
 =?utf-8?B?WEliWUFkZEhGVzE1bmxyRnN6aXh5UUxCL0RGUUNXcDZxMWF1SnJpbm5BZk8z?=
 =?utf-8?B?L2NNWGhNNXBZSTRHNWx2aXNISUFHRUphSVovb2d5dmtOS3hEaDJyNEx3cGt6?=
 =?utf-8?B?K0FhcllxTGc2ZitqUHI2dnE2MTMwaHpGT05aMitPNCsreVJZc29FTmpYSVhT?=
 =?utf-8?B?aHFCZ0JrNXM5Y1ZvaDIvTTJhSy9qNHhmOFc2ZmJwOXJsQnF5M2l5Y2dBWnVF?=
 =?utf-8?B?TER1VXl2MGZuL29hUmpWZVZNQUJacEkzQ1YwYmplV1pESWZSZittNWkraHE5?=
 =?utf-8?B?dTlDRitha01xTys4U1h4ODNzVE0xVWVOS2U0Kzh3YzZibnQwMjlYaE12a1U3?=
 =?utf-8?B?U1AzcmZwc0JnN0FDaVcwaDJxYnVvSEFVSzFFZUwxbW1ybmFFUk5mcVNzSDNQ?=
 =?utf-8?B?TkVsMUlRdWZESUx2dE1JN29oWUU1bmFubThSWFNHeFlJRU9DeXNlUlRuYWJM?=
 =?utf-8?B?Vjk1NjJMNGRialI5OTV5eEdEazR4dk1pcW1DV1ZSMjFEVWs0RjdWMFBDL0hw?=
 =?utf-8?B?S2Nha01PNXBHY3l2bXlBTHJFcFRHSURqNGxoUlQwWjRKdFl3cVFvdVEzbkQw?=
 =?utf-8?B?NzFWNUQyeXE2bjliK0tUaDJzbE5ZbE94NnN2YjNyZHFYMnBxczJNZTdNSjc0?=
 =?utf-8?B?a25nUlBVVUJ3cllvZHVoTWREY0FrS0t1emZ5a3UwT2hlc2xSUlp4YTRLd1lZ?=
 =?utf-8?B?cnB0NVBRZ3V5RytpZDROZjJVSFRyMGxsR3ZyNzRqVG5yeHc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 6479216b-826a-41f6-5ffa-08df6042cd8e
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:46:54.6246
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB14357

>
> On 19.12.26 05:47, Jiaming Fan wrote:
> >> Hi Jiaming,
> >>
> >> On 18.12.26 15:53, Jiaming Fan wrote:
> >>>> Virtio drivers use guest memory to back virtqueues and their buffers=
.
> >>>> That means a VMM needs to be able to map guest memory. That is ok in=
 the
> >>>> normal virt case. It gets icky with confidential computing (where we=
 use
> >>>> swiotlb as workaround) and it defeats the purpose of isolated vhost-=
user
> >>>> backing devices, because they end up with full RAM access to the gue=
st.
> >>>>
> >>>> So instead, this series proposes an extension to virtio which allows=
 it
> >>>> to give each virtio device its own dedicated memory region to commun=
icate
> >>>> with the host, called DMB (Device Memory Buffer). A trusted hypervis=
or
> >>>> can force DMB to be present, which then enables safer, more isolated=
 and
> >>>> resilient communication between guest and host.
> >>>>
> >>>> With DMB, the device provides a shared memory region that both parti=
es
> >>>> agree is the full memory map both have access to. All memory offsets
> >>>> that previously would have been into guest RAM, are then offsets int=
o
> >>>> this shared memory buffer region. One nice property of this is that =
it
> >>>> is a generic mechanism in the virtio transport layer, so higher leve=
l
> >>>> drivers work unmodified.
> >>>>
> >>>> The one exception is virtio-gpu, which attaches guest pages to a res=
ource
> >>>> as its backing. v6 of the specification requires that memory to lie =
in
> >>>> the region, so patch 11 has the driver decline the feature.
> >>>>
> >>>> Swiotlb could be used instead to create individual pools. But that
> >>>> approach has multiple downsides:
> >>>>
> >>>> 1. Swiotlb is an OS primitive which is not available in all Operatin=
g
> >>>> Systems. DMB however lives in the virtio transport layer, which mean=
s we
> >>>> can add support for it in any OS independent of generic layers. This
> >>>> helps with Windows support.
> >>>>
> >>>> 2. We munge DMA space together. DMB provides a separate DMA space pe=
r
> >>>> virtio device. This means we can for example implement a device in
> >>>> vhost-user and give the implementing process only visibility to the =
DMB
> >>>> region, not all of guest memory. That reduces the exposure the
> >>>> vhost-user provider has, improving security.
> >>>>
> >>>> 3. Devices can opt-in. A hypervisor can choose to use standard virti=
o
> >>>> semantics for self-implemented devices (e.g. NSM), while requiring D=
MB
> >>>> for devices implemented by less trustworthy providers. The
> >>>> non-trustworthy devices do not get any visibility into the trustwort=
hy
> >>>> ones, even with DMB in place for both.
> >>>>
> >>>> Another option is virtio-iommu. To restrict DMA visibility, virtio-i=
ommu
> >>>> allows the guest to open specific windows into guest memory to the
> >>>> device, but it comes with its own bag of problems, such as dynamic
> >>>> allocations and complicated device <-> iommu connections that need t=
o be
> >>>> represented reliably.
> >>>>
> >>>> =3D=3D Limitations =3D=3D
> >>>>
> >>>>     - Only PCI is wired up.
> >>>>     - Feature bit 44 and the two registers at offsets 0x40 and 0x42 =
of the
> >>>>       PCI common configuration are provisional: the OASIS technical
> >>>>       committee has the specification and has allocated none of them=
.
> >>>>
> >>>>     https://lore.kernel.org/virtio-comment/20261109143451.60558-1-ja=
spwise@amazon.co.uk/
> >>>>
> >>>> =3D=3D Testing =3D=3D
> >>>>
> >>>> This was run against devices that offer DMB and not
> >>>> VIRTIO_F_ACCESS_PLATFORM, with a 16 MiB region on each device. A ker=
nel
> >>>> without patch 12 finds the region and then hangs with nothing in the=
 log;
> >>>> with it, 1536 MiB of O_DIRECT block reads and 160 MiB of TCP traffic
> >>>> between two virtio-net devices go through the regions with no alloca=
tion
> >>>> failure.
> >>>>
> >>>> With patch 11 reverted, virtio-gpu accepts the feature on such a dev=
ice
> >>>> and the device then fails every resource command; with it, the drive=
r
> >>>> declines the feature.
> >>>>
> >>>> Patches 1 to 5 do not need the rest of the series. Patch 1 makes
> >>>> virtio-pci report the capability length it actually mapped, and patc=
hes 2
> >>>> to 5 remove an API no driver calls and a stale worked example in a v=
dpa
> >>>> comment. Patch 1 and patch 5 carry Fixes:; patch 5's are older than =
this
> >>>> series, a failed mapping arriving from a packed ring as -EIO, which =
fails
> >>>> an I/O that on a split ring is only back-pressure.
> >>>>
> >>>> This series was written with an AI coding assistant, which drafted t=
he
> >>>> code, the changelogs and this cover letter. All of it was reviewed a=
nd
> >>>> reworked, and every commit carries an Assisted-by: trailer.
> >>>>
> >>>> Jasper
> >>>>
> >>>> v2: https://lore.kernel.org/all/20260818211425.91009-1-graf@amazon.c=
om/
> >>>> v1: https://lore.kernel.org/all/20260809182010.32931-1-graf@amazon.c=
om/
> >>>>
> >>>> v2 -> v3:
> >>>>
> >>>>     - Add Acked-by on patches 2 to 5 (Eugenio)
> >>>>     - Drop the Fixes: from the vdpa comment patch (Eugenio)
> >>>>     - Report the capability length actually mapped (Sashiko)
> >>>>     - Decline VIRTIO_F_DMB in virtio-gpu
> >>>>     - Update comments and messages to v6 of the specification
> >>>>     - Retitle the DMA quirk patch, v6 making the two features indepe=
ndent
> >>>>     - Reset the high-water mark to zero, as swiotlb does (Sashiko)
> >>>>     - Skip removing dmb/ once the device's debugfs directory is gone
> >>>>
> >>>> v1 -> v2:
> >>>>
> >>>>     - Remove the unused map sync API (Michael)
> >>>>     - Drop the sync operations from virtio_map_ops (Michael)
> >>>>     - Drop the stale mask expansion instead of correcting it (Michae=
l)
> >>>>     - Treat VIRTIO_F_DMB as implying VIRTIO_F_ACCESS_PLATFORM
> >>>>     - Read the region's memory type and accept only a coherent one
> >>>>     - Rewrite the region allocator over gen_pool
> >>>>     - Return -ENOMEM instead of -EIO from a failed packed ring mappi=
ng
> >>>>     - Drop the patch validating premapped addresses through the map
> >>>>     - Drop the patch reporting a bounded pool's exhaustion as -ENOSP=
C
> >>>>     - Drop the range withheld for a virtqueue's first descriptor cha=
in
> >>>>     - Drop the .rst and describe the region in the headers instead
> >>> The v1 cover letter reported a livelock and starvation without these =
two patches.
> >>> https://lore.kernel.org/all/20260809182010.32931-1-graf@amazon.com/
> >>>
> >>> But it seems these two patches were dropped?
> >>>
> >>> so, what prevents that from happening in v3?
> >>
> >> These fixes were only necessary when the DMB region was sized too smal=
l,
> >> but we then try to prefill more target buffers inside that region than
> >> it can hold. The net effect is "device is not functional", with or
> >> without the patches. Since they only changed the failure mode, we
> >> dropped the patches. (see the "Drop the ..." lines above on v1 -> v2).=
 I
> >> expect you should see the same type of behavior with a too small sized
> >> SWIOTLB without DMB.
> >>
> >> There are probably ways to handle this case more gracefully. But I als=
o
> >> don't know if this is a real world problem?
> > Maybe we should do this the other way around.
> >
> > Shouldn't the driver adjust the number of RX buffers to fit the DMB, ra=
ther than expect the device to guess?
> >
> > And, I wonder if DMB can really make this completely transparent to the=
 drivers.
>
>
> The sizing of RX buffers today depends on RAM size.

Sorry, I have not found the logic used to calculate the RX pre-allocation s=
ize based on the RAM.

have I missed something?

> With DMB, but also
> with SWIOTLB or any other mechanism that restricts the size of DMA'able
> memory, that math simply does not work, yes.
>
> So I agree - maybe the actual solution to all of this is to have the
> network driver (virtio-net in this case) expose an optional property to
> the underlying network stack that indicates the amount of memory it has
> left to fill. And then the RX buffer pre-allocator can consume that.

I'm not sure this belongs in the `network stack` though.

DMB is a generic problem, not just a net one

And limited DMA memory is also not specific to networking, right?

> Would you be interested to try and build such logic?

Sure, I'd be happy to look into this.

> Given that it's
> really only an actual problem when the buffer region is sized too small,
> I'd consider it a nice-to-have piece of infrastructure that makes Linux
> more resilient. It's a bit like cases where you provide too little RAM
> to your VM and it doesn't work.
I agree that's an actual problem when the buffer region is sized too small.

 An undersized DMB leaving the device unusable is understandable, that's in=
deed a configuration issue.

However, failure to bring up a device and continuously consuming CPU withou=
t making progress are two different failure modes.

So, Is the livelock described in the v1 cover letter still possible with v3=
?
> Alex
