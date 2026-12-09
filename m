Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847018;
	b=YsgCzUiXQ9w2wlp5XIc7QMSBo1HJ7t2bemSCUkm5PaYKGRUpUQMyZnADDzwUJLGwXVUa
	 jC/UTqY19i9+KI0nKYKSkFYWFF148TBWIpyspK2QMEqB00MJaSxMiF1toKfwSRR+Dtc6b
	 evXFSsTmwfwsoj4TWCXct+ERBPr5Ni2Oix+/E8g3SvnKcBLUnPxBBeqYycHpGEkhhrU5D
	 Xl7oVfoACP+Prcq5HEOCziO2dJhx1octlen2TdlYrOncjN/RgCpu/LGsr04u23dFql5Jc
	 DnjukZM2Mi+MkpKR0YZSB5ION/rLnq+HbG3BHUumWUUR9vKYUK4MCldG8sy5jETj1bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847018;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pMx5KE1RfeVp6qBoWY2dvC8R8sKjAnu3zj9pfJ0w6hg=;
	b=tR1Gz0vekIJ/IYNyvKJW/fJIZJ3P9/GP13xC28GUFPnN3MfXiMdETmIXXLu4qOlKnisQ
	 hTvkNW9t6ADijltCXSKVIfdwBhFzCMt70vWxwdrlQsBpdkcr9mjkUOSicHmzfccv919os
	 iVD1iybLTTXlkCaKqodVxFyxoOz2qH+6+VaswCmZU3e3qn9G1mMBs5ZmN1feTFukZwRNw
	 eNcORjn2X22ayKU9LSrwgZQ7xKdbWGTNejH5BJa4sfmwgVZHIOizgL3JF2qEhiEN1hIf9
	 zH50BM4YC9jCpLnNS7PO5/U8oaj7nFAB88V+BKlBjv43ljzncHvsu+RrkvuI/HOV35g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=weriqVvo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.15
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011015.outbound.protection.outlook.com [40.107.208.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC5E606A31D
	for <nvdimm@lists.linux.dev>; Wed,  9 Dec 2026 20:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=weriqVvo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VD2Kd3pwqFixMMtMPg9Ul6F/PPkb1by+wibkjrwVAqMNaLtzuNqVkIyeOK/lvGZ4bbpaPpnDoYXui/KVz1jtY/af7ORuqbtfPAc10EwU8X+2JZJcI1G/iELfszuW+SaJaWFLsI8tkpYrh3+ele0n69CT8IASiUdJ4JR2qa/MZz3H/D4H9TU8tDRQT2lymIUunykaHhlQKbg+SRaJKZtvXdlH2ekqBNJf7gRIejKxgIYaqFK30h73+tn3AXn6/4iVYHsyUEApinIPGVNjORhj2WT0qtjrMlQz6W5R8CyMfdRWoIibCRfNRIbIcEFgVOHvb6z98FjfPd9T4hMpRGMOfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pMx5KE1RfeVp6qBoWY2dvC8R8sKjAnu3zj9pfJ0w6hg=;
 b=Hduy3ULEduCKtdjlsUkuLRKa+OfYlavaZfBYHI1H1+6hryhb42hT/ue3gqhg9vcqPrlNoYwfd7NRBdeZNnprFzRJFt7f7ss1E3JPk1nZFcjVNwnP84LEM22yd028892nwCl/evljzIjAwFm1S6IhhVSUWEMXiZn0tkAGo5LBWP7tLA4MyyExL5n7sb10OWdeyuPstDZDEGqs0sWPBonhq93vOnAPoyfp5IVfr2bA55k576gM6j7Z7+cdosHVuNT76xZckrhV88S6CSnbaW8LwCRzibi7SqvwIPxPyvqDi0GSuWactIvQSLEKFpqwUAdd8v8lQwewAehkpG8bh0NnXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=xcena.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pMx5KE1RfeVp6qBoWY2dvC8R8sKjAnu3zj9pfJ0w6hg=;
 b=weriqVvoJF1nsDyj7ExfnImqfBdm881FLNt+LjRi5n/SQ+u4iO564KkM3HRdImNtxfDw0MzjOhTzThViSMZse/UvhY0GmVZGzfmU/58jFHwHCnjhhiesn6zBKSyENUjFXHl/lxA+VhUVxyAso3YqK7WxuvW2/GdWl+jM2AMs2LI=
Received: from MN2PR20CA0043.namprd20.prod.outlook.com (2603:10b6:208:235::12)
 by MW4PR12MB6802.namprd12.prod.outlook.com (2603:10b6:303:20f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 20:10:13 +0000
Received: from BN1PEPF0001854C.namprd05.prod.outlook.com
 (2603:10b6:208:235:cafe::40) by MN2PR20CA0043.outlook.office365.com
 (2603:10b6:208:235::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 20:10:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN1PEPF0001854C.mail.protection.outlook.com (10.167.248.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:10:11 +0000
Received: from [10.236.184.29] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 14:10:10 -0600
Message-ID: <4b107243-06bc-4173-875c-65d3d6387fbc@amd.com>
Date: Wed, 9 Dec 2026 14:10:09 -0600
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dax/device: Fail open of a disabled device
To: <junho.cha@xcena.com>, Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang
	<dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>
CC: <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261209-junhomax-fix-dax-open-disabled-device-v1-1-e00f57ea93b7@xcena.com>
Content-Language: en-US
From: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
In-Reply-To: <20261209-junhomax-fix-dax-open-disabled-device-v1-1-e00f57ea93b7@xcena.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854C:EE_|MW4PR12MB6802:EE_
X-MS-Office365-Filtering-Correlation-Id: f48e126e-20b9-4c32-55f0-08df56306dd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|10067099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|18002099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	NG9St1KqUqPC+CBlSTdOdp3fOKvJGmMvMklLe0rpk1BGyDm8u8i+OnkEfXxm6h+G0xBe32kWj1zJ6gwPf5GsSJ6jQ8xJDZ8MRt3OYRm9AIBnS95GR+njRJjNDbO2DeArOz6vCcL5fNfwB4wrU5PhOX0IrSgFJ1Vvi7LvmONy7mwSjZO/+RBnG3Kq7NXy4d5QFHkLSc/EaqYH7UXdfVFqmj06fx/5mNOD7ETN4hlHgTplcZ/w9ofDeoOgQ1y/J2IXpTf7Ceh4qOn08LOAKRr/FREVBW2I0tNE2bH7rRjJr11/aOPNI1RWFJyux7W6Cy6EvgFjgXbaLlrjhL5wbN3zmAGzgtMqACm3N8ihqdWdMSDRb8Ogl8pZaCRXtw9b+fyxL7yae/xCDkJgteA7LMkMwMsicMFoBb5+waDA0RLFP6Ki+yQ3sau5gQT3GeWLD/Qb9gUYdF13EHi4VhIScNVqUbBNv8YVw5zatTDiULEf+toXZhzy3pXMNGYr7YPunl+y4r7yGPpkD3qQFRp25RxQDDSLSME6qqZEuR/SpdeHNhC9eaA4aSEaIJYGylo5QSnECD+NJgKliVVVWA8oru+lzgzEMxQWXs57nlNjvb387A5W8Mw+CdbwkkrY2NszWLMOhv8JEWZwd9U4cJm0XUez3J6jGsSm4BONHY7HNC9aaeJcXhDUSRTFEP4XpHIL+rD8xu9VLV+cW+Bvj693Xf8w9A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(10067099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(18002099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	i69I7yWvlYGaD2gUDqkb5AWV+d6pIMQuOLwcWYpIYU0EWkVFNLrLVtWZFgTy063rdEepK4F2vNAdGlJW3uvqIT3dzLA2qqo4XuzP3ix/zvrC3i0X2k78gQgunRAnjlSTMBJkUuS8zu5Zla+JHW8EWFRgDBOZYG0t3JdRr/JpQlc7xe/zhAgodQoUFy28kYYsQZtBjg2Ojjbq32tFUxARcy+H47U7/TscftJ9Qf6dTSJ9YV6pOJbhOeaY5eSFzAaDNOp58HNmkRacVb5F45cn7UoV7MJ1DJHaHNrTcvPXlAuS/z1B/umzAh7BUADGwGTuVlYthilzrB5nSONm6GblL+fNbbDb1lkJl0hvV4MUG6PgAXhZA2L/VOlAR1bPNb5qqc90V5wrMBV6JJn1/jpBQInjLg+Ebdqel0jqAIT1MmwUlxMOtGJBPAb/yE3FffVZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:10:11.0263
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f48e126e-20b9-4c32-55f0-08df56306dd0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF0001854C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6802

On 12/8/2026 8:50 PM, Junho Cha via B4 Relay wrote:
> From: Junho Cha <junho.cha@xcena.com>
> 
> Mapping a device-dax file opened after the device is disabled can
> cause a NULL pointer dereference in __check_vma(). An existing open
> keeps the cdev reachable, allowing dax_open() to succeed with NULL
> private data from dax_get_private().
> 

Why can you disable the device while there's still an open fd?

I think that's probably not the intended behavior, but someone else
with more DAX knowledge can probably weigh in here. Assuming it isn't,
I'd like to see a fix to prevent an in-use device from being disabled
instead.

Thanks,
Ben

> Return -ENXIO from dax_open() when dax_get_private() returns NULL.
> 
> Tested with cxl_test and dax0.0 held open across "daxctl
> disable-device dax0.0". Before this change, a new open succeeded but
> mmap() oopsed. With it, open fails with -ENXIO. Opening and mapping
> an enabled device still work.
> 
> Fixes: 9567da0b408a ("device-dax: Introduce bus + driver model")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junho Cha <junho.cha@xcena.com>
> ---
> Also tested on CXL Type 3 hardware with a v7.0-based distro kernel
> (open only). With a holder across disable, the new open succeeded
> with the stock module and failed with -ENXIO with this change.
> ---
>  drivers/dax/device.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/dax/device.c b/drivers/dax/device.c
> index e52f4886fbaa..e5e3cd30362f 100644
> --- a/drivers/dax/device.c
> +++ b/drivers/dax/device.c
> @@ -336,6 +336,9 @@ static int dax_open(struct inode *inode, struct file *filp)
>  	struct inode *__dax_inode = dax_inode(dax_dev);
>  	struct dev_dax *dev_dax = dax_get_private(dax_dev);
>  
> +	if (!dev_dax)
> +		return -ENXIO;
> +
>  	dev_dbg(&dev_dax->dev, "trace\n");
>  	inode->i_mapping = __dax_inode->i_mapping;
>  	inode->i_mapping->host = __dax_inode;
> 
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261209-junhomax-fix-dax-open-disabled-device-7708153fba78
> 
> Best regards,
> --  
> Junho Cha <junho.cha@xcena.com>
> 
> 

