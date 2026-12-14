Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797283040;
	b=bZseiJCbX7O4FN4cEZc1ucEkq+oDcP0LYWU6MEx9fd9f4+NrLmq9PmD1TMfDPb7JQCqr
	 kJCWiSG3Wip8HTEDp0rSo2icGWqJ8cGqbDxdReRX9nkVbPW7Gv7HdmQkS3hznwYZJkvL5
	 QAYGBbYBWBEDav9CBXtsTB+i2C2bbz6Sb6j6SDoVf3YRZZE5UZf3sjtJzbyAcCuu9NYdC
	 2lulUp0AwB866pAe2dM1C0SqKZH82c0IJdy7Q/y/R0gfm4gg2a5Yb3or7OMi3FjxM0lY2
	 6nNyPqx1oZp2kWnkSj+GIBBqQekXlgYs6KokDBmBsFf2g+PBVUBu8gY7IGGghHu3YCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283040;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:Subject:Message-ID:
	 Content-Type:Content-Disposition:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=9t2+sP9taCFB7uYi7RyosM8yfNwdwA80bDak8VdkTBk=;
	b=ZjvVoFU4sUpEG1/0EefdGkNqlUw0SZKSwhISLSSWeY/JwkEa9X704Hjp55pfUAq/9Z1u
	 j+4cVjfVzMnMvgsxHYccpxJoy5zpO/wJf4zgGXyHEcPTFaSspElvGeEwQZk+J40gitape
	 icJgB1haebZSL1/SG9fwTAngcNSxRt33AG8X0VOzpCjGjQz4iB1mEdpwNVFpOojaPuAbY
	 O5SqsL3uw/9rLaybrGiXfCZy/l+xPapJLgFiR959tZNvDqVfGp1sYGX+3LBMVULFv625C
	 zjHwAAtpCaHznXTDmBqCGUD98iozOHkaUBJO9vZe1S3MiDwH/oLJT9KYFHbwBqQeXTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yb8eJNHM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A754606A31F
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 21:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A754606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yb8eJNHM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797283039; x=1828819039;
  h=date:from:to:subject:message-id:mime-version;
  bh=9t2+sP9taCFB7uYi7RyosM8yfNwdwA80bDak8VdkTBk=;
  b=Yb8eJNHM47A8hGmd+NZRu/PzSwnDcwJtYqRk1rgGL5MD5qG715jpgelJ
   ole57MNrSdWsvp5TlT4oozRUz/8FkFYV4gVELusOxUU9sXXSRo2x8RjNM
   /Vdgd3jmgZovZZpMA2FclZrfhoW7j2LWxMI6WibkzIRZMn8AlfmcPfCtT
   29eIzBn6G/5w1jPKaSfAJk+L3DfoIJ8XWDMoAc5fNv95EoAp9y/EhuSVh
   20uQ/8CjUfpzUX8zP44NQTwW2D7S+gUaXydsC2OnCPMj5TkHBigBTMgeH
   TClCKNeU6kJSN7GJjp5cIA/60mBrWU3IoaTrWXEdfgJBotRbJbHokrgXT
   g==;
X-CSE-ConnectionGUID: 9+X1Rn6ASn6KZ8gATNPKNg==
X-CSE-MsgGUID: wc0t89eITLOmpVpVEKr6NA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6397646"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6397646"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 13:17:18 -0800
X-CSE-ConnectionGUID: kVjV8mMIQRiL5ExJm9jxoQ==
X-CSE-MsgGUID: FOBOF9j6Sq6wCom5daPWag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="17221101"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 13:17:18 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 13:17:17 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 13:17:17 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.1) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 13:17:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZDsjUFVKHWOfilKtTmbi2ZNdCDE5LDD8tNbk5/HaGxhG1DFdPlUxp6rZTw+MfgXx1RY9od36g4o4DOZAqbFeHmZ1rBPkfivWC91nvAdyKLBu8uzHfHPYifIFJ9s3eboolFz1raqbbmYLjOX1YvhYU54F6rdfIOBOfskwXN1D4XKynnFCegAOZC6sI1pTHur70/qt4m9aU8ls77OVlNnVO+h4Dkeq81zgx9HZoUPMNWPF9lyd+kOcXL3CoHOyK/uLH7J7UT+qFlq67YcyleihycAILF7kxRY0Uj6ZPW5+FGyJ4CWNj1Ly1TstFdSCsrwdS4UtgP3ELe6ZRcLjjgQ29w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9t2+sP9taCFB7uYi7RyosM8yfNwdwA80bDak8VdkTBk=;
 b=r+xYOHS4aVvk//vFysuXa4SbdCvoTNz+uoDZ/+9eiQZlC4EG8B5/8LL0tZOfFZWKblF47Ttg2XTqEkK7JiJq+CcbDKnAfg/Xiuhyy38x14zYEPihcdXBwqQOk80ZzDeuhqAjG9OwcHzfXPji46cg8O1ACH4uofTI96EVRsL8RTsGWuFvP3KMVyUk0P/gZb1s8OXLfs4Yrark3OpcfPBxtnuBdc5s2vdyMeG8fa0F1HdDwhGtUYNqFzoED2uxSQzIyAq9pWNSzCbi78KOjEk2angz0NYPUsIypXsAfWrlgwDJlrtNHp8mwVQhHq2wIQ5cNP8bultG0sqDNYMKFaY78w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by CC6PR11MB666330.namprd11.prod.outlook.com (2603:10b6:170:20a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 21:17:15 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 21:17:15 +0000
Date: Mon, 14 Dec 2026 13:17:00 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>
Subject: [ANNOUNCE] ndctl v86
Message-ID: <ayBczLd5kPEGywIg@aschofie-mobl2.lan>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: MW4PR03CA0168.namprd03.prod.outlook.com
 (2603:10b6:303:8d::23) To DS4PPF0BAC23327.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::9)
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|CC6PR11MB666330:EE_
X-MS-Office365-Filtering-Correlation-Id: a67aa5bb-3ff0-467c-e0b1-08df5a27a04f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|5023799004|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|261022115727099003|261022105027099003|261102123227099003|261026121527099003|261021135927099003|261021123027099003|261021121427099003|261021130227099003|261022075727099003|261026140227099003|261026130827099003|261022113327099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: KjcE4E4yRG2Gb2zQvaQWQ7g93nQDd4JXrRYX7x9ZgP+TUTnuoyUMwpjuo281Mm+JJfkiOw7zGMzduLLPBDQ2/L0ZdFo95eC8RwKszMWoIgMMZ0KuCJnroD8vGQBpJvPU4/SS4icr/uE/bIihMi7PU4xCDkBNUUdjGkr/MPT73mNtYqD1yNSR8K+smwvboKrMBHqvDHNJsavpYaDpIPtWu3Ny5zkaIOA6QZnclrgH5RDk1kLmBw5r88nQRUK9/OQv1ZrAF53dAMMkp/YVnvqC4HeJ/w4V9AVwBdQwqNKCiDSaQiyL1d89BiF/7iSofRWPGihI/7ahR+iGc9uqfCh39ZKbtoa64ScJ+JCWY6jdb+pC3NzUmnpJaPVHXWbcsvJ8Edf9P2+QbBILQ8W6H/T3G/P7H/i7AlWCk3xYnjnfjZJWOwLlAOk8/Jy07xWDf8EAwkB+27ptLBlTewt95ZWk8QXGSqrEQi9Az63FMmrpJ54HbD7Mm4l4zMBlrfNv4w+TIFnUriFUlTak9ayBWtXmSZJVcaYY/zvtkPloE6z9A2jITMD8kBoKB4YX+KbqFwoEPqcFeTwKMorYU8+XTbhfP7U8FQ+DtzBFEjyh4MGzEBsHSW5Jw+WOozB2RbDthPYNVvepR7L1xfaSVFIT5BX47ufFsBMpMoNdVD/ZRp0EDmI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(261022115727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261021135927099003)(261021123027099003)(261021121427099003)(261021130227099003)(261022075727099003)(261026140227099003)(261026130827099003)(261022113327099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HdMMr445Q2oqG/uInxztmNh4mp/zStMoSV7LfNKIOqgkwB5m0OIzS0tvtqoA?=
 =?us-ascii?Q?Qv0SMPOXziYCxn0oQ9DUds7GDks8g/Cgm1byebNU3Naeb7+I0WpYC9+tHlUe?=
 =?us-ascii?Q?+2SPeRZlJMgJpVXpoIyJdSGaYbnKUORKKnsI2S2hAt/ftJC6d1esfPEr8VLT?=
 =?us-ascii?Q?CJwXH1eTutfu/uMuKT1kyJ0IW1e7Oveec/DiKi9Cna66vUXHmKtFs73i5x7L?=
 =?us-ascii?Q?HfUGIDYH1VID1ekY+92NDKTyFs5GvdZBM+gpSxiXOTus7DJvEz60qaK8FQR0?=
 =?us-ascii?Q?+YXTjUOxbNhfqBuW68bX3dPHkxqU7fxzvzpBeIdR4OBDpr56K/NwEkNjN8ng?=
 =?us-ascii?Q?voQi9edM4LpHmZ/4cFdOhg9q8tY2NbIHF0uucZVUQiqPm1nuQLycLW3dYylU?=
 =?us-ascii?Q?C4WAu5T2pqlWHjMweVYyYtBU8+yZ78vheJUGpAFkH9uua++nj/wTepdN4607?=
 =?us-ascii?Q?t0an/Ks2pFDz9aG5xlGznnJs/LzEHF1DuFj6Mk7udx32+ohGfd2gcfCHtx65?=
 =?us-ascii?Q?8dmlmmJDYKBzXdR73PdAFU3bdQ80nysZKVdpOJHbdyrkA5tBr5dk8H6vkRTg?=
 =?us-ascii?Q?49d/mUqa8+fcjtah1oyWr8YVzlM6DEHaRci8khbHiIrsosT8CsLJRK/1s6mQ?=
 =?us-ascii?Q?Lgb7kSQ1ytMh3lJCkq2cKkASnnl6J/HDKAjdAoKCoT+xU0EOnzaUzZFBLEVL?=
 =?us-ascii?Q?OWzvzjhF/ZTmwy2PESjfnMeHl9bCHC7kJzBd0ZM14A/J0PvY01150YkOhjXx?=
 =?us-ascii?Q?TgYEZ7p2J+NBSCeLt9tDAwN3GZjZVo9cTzdVEfLyBawkPTadHoPDHcbHLDRL?=
 =?us-ascii?Q?rokelL7KFJPoZmXOXlOsyM6BYQpFRwEtSXGdDuRhP9Jg9YY+bxwDvi/97Tzv?=
 =?us-ascii?Q?tBuyZXcdhy6NNSTyFzk2ka6ZgotqEn7TQvESIcAxhIWevIHp9Ov9RXiBdXEb?=
 =?us-ascii?Q?Ckh0yjS9tew9ICkMTcEKwGwlREYcqgiGkPkFRcjbJuo+67kCw9zoFg7Cnr2d?=
 =?us-ascii?Q?vihen3xUl7M9mCAPvSBvuK9su+QrkgqLSh6u8KhNpZINaeMMyp4MIbL6oShH?=
 =?us-ascii?Q?ZcPOyYOlxNGwlIV0nA+u7ZobAZfNKO4ZBVKxZkBH2bjrTq3jxcwsTkiePadM?=
 =?us-ascii?Q?MPSSGDjP74csAMN5Dncwscuh/+ah8p9mBZOa2pqxl6vf9aZeH4gor7sSKu16?=
 =?us-ascii?Q?M51X5+Zr5kwZjcO1fBvRhN25nc1CfWmgU8i+muQviQlBTNvYHWuZ9AhBkSbA?=
 =?us-ascii?Q?TBcvU3fpcu7vrNUDcx076HxQaLOGmSnKNIXVxrQqaP4RkJV45Dg7/sSnHoIK?=
 =?us-ascii?Q?dHRsVP8e3yHHsLufEi/bWkGt+IOfnS3rP0pgFIay6PZha/v8DBtrosuwc/9g?=
 =?us-ascii?Q?plurgN52qI1o6F3I0C3y1AGotV/fW/8IOg7OVg0lW5iYz75fzkfHVg0Too7e?=
 =?us-ascii?Q?cuj1mnwjwh7oXtyCOq80CrKMQ0upbp7MIMXyeJyVxELcfSBz+C1/x9BsocNx?=
 =?us-ascii?Q?ihfTBqBhaAO+IgaCzRcLLBikMhW0NldKpRnkJJ1bCzKTZHKXaehYvqbGoB7p?=
 =?us-ascii?Q?52/RaWAm2LhylMDHBnxJuTdPNrfT4STIedQaH0ci0Dgs7wEu4LHXUmBrLlTZ?=
 =?us-ascii?Q?jtTnuEejljn7DXjvRNm05x6RJ5fFwNqiQl1sW14syQUA1qqz8u6RZe6qHmFi?=
 =?us-ascii?Q?v8uJ6JSygc2RzNNMTE4vp2jb57Lw4L9pWnQqx2XKa/E2ZR23Z1fWrTnmRz5k?=
 =?us-ascii?Q?nA6f2WzlNF+FmcdE5S+H5hJeFGye37U=3D?=
X-Exchange-RoutingPolicyChecked: RLmWy7qSpQKyHvRqUNClebHzx3TdWXBatdLeDYo9E5cyUSZ/NiYIhSRpu+SS1mcAKUF1QevJVttBV7QR9PFkmOlvMVjuiZq2awqAblkKIiw5YnRZ6Grdo8SMiz79mLLh5QA4JVBr0l9iYcrth5trKKclHFmoY0yZj7HbBJmTgU/jp+wHVFTULrt8l6f8sl+ffaH9WqrVZZ05JVan27UxPH+X11p0KuTT8H8A1RC6SDp52T96I1DmtsIeZgNQPpEA04Mghs0PpUijn4ardA5G6xbID42PKAyKs3Lik/21BTHjW1BLUQwaQJnfu9Au8V2kbyIsBaKmumvyfMTjbsh/Zg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a67aa5bb-3ff0-467c-e0b1-08df5a27a04f
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 21:17:15.3132
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r6G0gJSjoQ3XF3VC81YB+5MzSuVhVThaKpWGiEWfxWpR9qS5baFtQwvlOik9/58zxFCYe92e4U2mz6qVZoYJ+oKozFFwEgtuAbdDxewx4Fw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR11MB666330
X-OriginatorOrg: intel.com

A new NDCTL release is available:
    https://github.com/pmem/ndctl/releases/tag/v86

This release adds userspace support for CXL kernel features through Linux
v7.4. Both libcxl and cxl-list report Back-Invalidate (BI) decoder
capabilities and state. cxl-create-region now supports region interleave
granularity finer than that of the root decoder.

Additional improvements to cxl-create-region include support for
comma-separated target lists, validation of targets and interleave
granularity before region creation, and release of reserved DPA on failure.
cxl-list now reports decoder lock status and includes locked zero-sized
decoders.

This release fixes a hang in cxl-update-firmware --wait following a
cancelled or failed upload and corrects memory block handling in daxctl for
dax devices with multiple mappings.

The ndctl-load-keys documentation now describes how to recover CXL devices
that fail to auto-unlock after reboot due to a serial number format
mismatch in kernels prior to Linux v7.3, and how to migrate existing
passphrase keys after upgrading to a fixed kernel.

Test coverage expands to include Back-Invalidate regions, finer region
interleave granularity, CXL Type 2 accelerators, CXL mailbox and fwctl
bounds checks, and BTT lane races. The CXL test suite can now also run the
kernel's CXL KUnit tests.

Command Updates:
    cxl-create-region: parse comma-separated target lists
    cxl-create-region: reject duplicate or unknown target memdevs
    cxl-create-region: validate granularity before region creation
    cxl-create-region: allow region granularity finer than the root
    cxl-create-region: round default region size within root decoder extent
    cxl-create-region: release reserved DPA when region creation fails
    cxl-list: report Back-Invalidate decoder state
    cxl-list: emit decoder locked status
    cxl-list: list locked zero-sized decoders
    cxl-list: handle missing debugfs when reporting protocol injection
    cxl-update-firmware: stop waiting on remaining_size with --wait
    daxctl: match memory blocks against each dax device mapping
    daxctl: skip module probe-insert when driver is builtin or live

New APIs:
    cxl_decoder_is_back_invalidate_capable;
    cxl_decoder_is_back_invalidate;

New Tests:
    test/cxl-back-invalidate.sh: add a Back-Invalidate region test
    test/cxl-region-finer-gran.sh: test region granularity finer than the root
    test/cxl-type2.sh: add CXL type2 accelerator unit test
    test/cxl-kunit.sh: enable running the CXL KUnit tests in --suite cxl
    test/cxl-mbox: regression test for huge CXL_MEM_SEND_COMMAND out.size
    test/btt-stress.sh: add stress test for BTT lane race

Updated Tests:
    test/cxl-create-region.sh: add passthrough >16K granularity test case
    test/cxl-create-region.sh: fold in XOR coverage
    test/cxl-create-region.sh: deduplicate topology lookups
    test/cxl-region-sysfs.sh: test a mode change of an allocated decoder
    test/cxl-region-sysfs.sh: test a repeat write of a region target
    test/cxl-destroy-region.sh: create RAM regions explicitly
    test/cxl-topology.sh: test zero-sized decoders
    test/cxl-poison.sh: test scanning past fully mapped partitions
    test/cxl-translate.sh: wait for completion messages in the journal
    test/cxl-update-firmware: make wait_complete() honor its timeout
    test/fwctl: add Feature OOB rejection regression tests
    test/daxctl-create.sh: count memory blocks across dax mappings
    test/security.sh: test that malformed security commands are rejected
    test/security.sh: tidy up test case naming
    test/common: make kernel version checks RC-aware

Infrastructure:
    cxl/filter: reject trailing characters in identifiers
    ndctl/filter: parse the current token in util_*_filter
    ndctl/dimm: add missing OPT_END() to key_options
    ndctl/lib: embed a fixed-size nd_cmd_pkg header in command packages
    libdaxctl: tie mapping cache lifetime to the device
    libdaxctl: handle mapping initialization failures
    daxctl: fix kmod reference leak on probe-insert failure
    util/sysfs: do not fail on missing bind attributes
    ndctl.spec.in: make xmlto BuildRequires depend on rhel < 9
    contrib: add Fedora release scripts

Documentation:
    Documentation/ndctl-load-keys: document CXL passphrase key recovery
    cxl/region: document --decoder as required



Shortlog
========

Alison Schofield (29):
      test/btt-stress.sh: add stress test for BTT lane race
      contrib: add Fedora release scripts
      test/cxl-poison.sh: test scanning past fully mapped partitions
      cxl/list: handle missing debugfs when reporting protocol injection
      cxl/list: emit decoder locked status
      cxl/list: list locked zero-sized decoders
      test/cxl-kunit.sh: enable running the CXL KUnit tests in --suite cxl
      libdaxctl: handle mapping initialization failures
      libdaxctl: tie mapping cache lifetime to the device
      libdaxctl: match memory blocks against each dax device mapping
      test/daxctl-create.sh: count memory blocks across dax mappings
      test/cxl-destroy-region.sh: create RAM regions explicitly
      cxl/region: round default region size within root decoder extent
      cxl/region: allow region granularity finer than the root
      test/cxl-region-finer-gran.sh: test region granularity finer than the root
      ndctl/lib: embed a fixed-size nd_cmd_pkg header in command packages
      test/common: make kernel version checks RC-aware
      test/cxl-region-sysfs.sh: test a repeat write of a region target
      test/cxl-create-region.sh: fold in XOR coverage
      test/cxl-create-region.sh: deduplicate topology lookups
      cxl/region: parse comma-separated target lists
      cxl/region: reject duplicate or unknown target memdevs
      cxl/region: release reserved DPA when region creation fails
      cxl/region: validate granularity before region creation
      cxl/region: document --decoder as required
      test/cxl-create-region.sh: add passthrough >16K granularity test case
      Documentation/ndctl-load-keys: document CXL passphrase key recovery
      test/security.sh: tidy up test case naming
      test/cxl-region-sysfs.sh: test a mode change of an allocated decoder

Chen Pei (2):
      daxctl: fix kmod reference leak on probe-insert failure
      daxctl, util/sysfs: skip module probe-insert when driver is builtin or live

Dave Jiang (1):
      test/cxl-type2.sh: add CXL type2 accelerator unit test

Davidlohr Bueso (2):
      libcxl: report Back-Invalidate decoder state
      test/cxl-back-invalidate.sh: add a Back-Invalidate region test

Li Ming (1):
      test/cxl-translate.sh: wait for completion messages in the journal

Michal Schorm (1):
      ndctl.spec.in: make xmlto BuildRequires depend on rhel < 9

Richard Cheng (3):
      test/fwctl: add Feature OOB rejection regression tests
      test/cxl-topology.sh: test zero-sized decoders
      test/cxl-mbox: regression test for huge CXL_MEM_SEND_COMMAND out.size

Tao Xu (1):
      util/sysfs: do not fail on missing bind attributes

Unsung Lee (2):
      test/cxl-update-firmware: Make wait_complete() honor its timeout
      cxl/memdev: Stop waiting on remaining_size in update-firmware --wait

Zijie Zhao (1):
      test/security.sh: test that malformed security commands are rejected

yeeli (3):
      ndctl/dimm: add missing OPT_END() to key_options
      ndctl/filter: parse the current token in util_*_filter
      cxl/filter: reject trailing characters in identifiers

