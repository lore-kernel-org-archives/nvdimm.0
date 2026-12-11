Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973132;
	b=njUDAPswwdzAV23Bnx/XabwT7SWuR6mDwnIxZjRHrsoSUZxQQl/woX2REACCYFcA42Vh
	 i1NmiWJLtI0ogkvR1I5kKTmGkowcVfch2AdCIofB2k03zXluNRZQgMcsLJaBX2MWZudRO
	 qLPfUZGwMgkN9HPMMy6/959d1baVYlpubgA5Cp60UNfeA+4mgF46ZFmZPhplxDgMTtStu
	 DLfdgLboGiXVBcbey1cVyHT/mGuRez9qJfDNbQ0558mwwoehb/CdadT7X0eVZ6aM+vTTh
	 H5RoBpSAyfh8BH4LIntQXX4VFX8QY3jj3YNo5py0RFEfdXOUUQ8xLuSrzZzAVXZj9Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=dx5FmJnyRAOLb2+adW7vXVnp4ShaOZV39hKCbsLw5oQ=;
	b=YsGMnKcgceIJbFPKReVU1pmTxjEX+m1ZwxbyAsmLC0NdywvgYzJWdkBNlXtMqe5Gce4D
	 SVf1Qj6fC2/n73fHTWJZ68Wo9ScvwRc2tePdmHABc5QvIAQDssMrtRGb+en2TGNBSngK7
	 5B3wpYSKQa4doStXdUWYOF0FOgFF2IGfC6ChpodDMHTbmooMkM0TBqcNLf+dNT6hUOIqm
	 k8scqTvqsiGVhKeL+M//544KYCgkC4Djy/hHhmrm/ch50RYd/7WQZfi2CMXB4E4/bLhBf
	 Loh/r2YfCikCaYdZ6oaf7MvKQQb4gvKI0AWyvu8yJ4dFU8Nejn5TlyYa77dNjivabpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrCVWTbd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B114606A325
	for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 07:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B114606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrCVWTbd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796973132; x=1828509132;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=dx5FmJnyRAOLb2+adW7vXVnp4ShaOZV39hKCbsLw5oQ=;
  b=VrCVWTbd3f98CkaNOxv+NKTUyQ0AqtibgodF0bBTrx7+66uQBRNRdkaf
   id3RoIccmJMUr+gBM9Bgn8MelagvCXdpIyBXt1Rsr0EzUlybo0YALFoLt
   FnI46uBev0JaKCOsO21JwjDmqnuH+neowKW4u6ZDk12/xe7nlf671ih0G
   wk5vzRXBqOPOurXRwr0uV9rDugK78kJ3LBjEo3dxivuuc55eFXdrCyPFR
   g0pJD3Nu5tGW3bOyE39BS2C11iwk6oZNQBQq6qUXaNg9lusIAfLUxRPH5
   rwmOpouH9tqIG4YHVa6jGbuuWdniEaiDMHCekjq5JuHxc67UeZPMI4jyb
   w==;
X-CSE-ConnectionGUID: o4Rxomf7Qtuy9NnLT8EREQ==
X-CSE-MsgGUID: LodQiedPRSSNanUMFZcxyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891494"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5891494"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:12:11 -0800
X-CSE-ConnectionGUID: 890rX02kRfuucszJaktCnA==
X-CSE-MsgGUID: QDx+FHtdRiqlIaroIUNfLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7292604"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:12:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 23:12:10 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 23:12:10 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.1) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 23:12:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V4/SJBaPTkxIW4Bi4/damg8QQcCIGi4if0aRwmqzQvwnzA4Fs/O4Grf6QLHt8bC2E50gd9Xq/AzT1ed2jfZ8v6Nlxw3FXyuueBCUvNYIrhePXmgkdnMlNbXK5aOA8SkQOIoh41rjEv5IrnX4aBh0GWDHltvp7JrhiuclcrTODKmzhNf8TZBcQqwbOCcFayMQhgiQCpmqdb9sRUJroOYN5SJeaH55jp/UZGLtUiezCom2lLOUTx1Aj4eBMYfG7mPid2ghv/haLOnl8HjCFv5QYpw934YsCvPzseIhSgORx0qM+AI9Jb4NKk5UfQ3A/WXj3xVEt4AdebPMVtS+nxDucQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dx5FmJnyRAOLb2+adW7vXVnp4ShaOZV39hKCbsLw5oQ=;
 b=YBwBp481D0q1q5PKeB6C1LqCKpFmUVtyMyEuiMCyuyMnGmfx6b36TVbNk5vnH3wy1JaMh2roqoXt04Feo1w1Imwlf01YW24n5rlk3SQnIlc2g4EK0DZBQtO+FSRMd9MnO3Nnf/2nfjReUcWNttsCONS8st8Wvv5b7v+3T3HRZNhIWnqaWQnex9vqs1Smd0NQam6xgtwu6gOj+C/N1bbfLX36BFUbeBfR8yH+suSHqYD9D1fIIfXihWNr4M7NtUTG8rj4Rq5EjR3PIanTzLoMzB6kc7nanLl89+32SWL+VZxMOYMcbvNZKNdRjiY127sPGi6TnbLt0djnKU418rZNLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB5162.namprd11.prod.outlook.com (2603:10b6:806:114::22)
 by SA2PR11MB5052.namprd11.prod.outlook.com (2603:10b6:806:fa::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 07:12:07 +0000
Received: from SA2PR11MB5162.namprd11.prod.outlook.com
 ([fe80::70e1:28f7:f440:ff0c]) by SA2PR11MB5162.namprd11.prod.outlook.com
 ([fe80::70e1:28f7:f440:ff0c%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 07:12:07 +0000
From: "Verma, Vishal L" <vishal.l.verma@intel.com>
To: "Schofield, Alison" <alison.schofield@intel.com>
CC: "Jiang, Dave" <dave.jiang@intel.com>, "linux-cxl@vger.kernel.org"
	<linux-cxl@vger.kernel.org>, "nvdimm@lists.linux.dev"
	<nvdimm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] Update Vishal Verma's maintainer entries and email
Thread-Topic: [PATCH 0/2] Update Vishal Verma's maintainer entries and email
Thread-Index: AQHdh1slwYN5nzJ/HEaZ2Hp5mLN0PbdXKm+AgABEtgA=
Date: Fri, 11 Dec 2026 07:12:07 +0000
Message-ID: <4a1291486618a6e6218fc32d935d6ada5e88028b.camel@intel.com>
References: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
	 <axtoo_qFDkrt2qrI@aschofie-mobl2.lan>
In-Reply-To: <axtoo_qFDkrt2qrI@aschofie-mobl2.lan>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB5162:EE_|SA2PR11MB5052:EE_
x-ms-office365-filtering-correlation-id: 3185a3ba-d012-433c-d8f5-08df5756110e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|38070700021|10067099003|18002099003|56012099006|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info: wHilm6NWrDF5t9fpIsahcpvYtEIJuqRE1xi7q2mRcQeYAzwUz0WZ2EvuSn1bno/m+BNoHkoobEcc3InzCebT/WbsjPev7bdOYKu/Btm6pyV6risq0aJy98oAcvyDLc0bzoadKrcnzBSrwM1nEIRbioDCw2xv150nQBkhv27HIqemMFng7mnRxa7koKB3XcO+NTDISlXpxEiVd/CBGViVSoUzUYW8oONOD0MULxJ3c3pQw8chJ673LvBBblRezWMWNQLPggHanOnXnxRm13MNXBfrC44HF7fuQt2umpsEo/NLFy2NvGb2R7VtafnDHtaAMffe5hC4u06Y1M3kf+lqJHWFHwSlsLtsegCZTMVjXBylUTH1OpHWN7hFioqb6QJeN6rdn9L5M7+LtvmX07CrcZ+GejyZev1aM/HN076RmmJVtoTnUmasDHZQXCctbHHpjfiPWBfzwbVYsaa0BKGNoFMArILOtHf/IdLdIZXBfpmymtEEAsIDMsmBp/7rluKcLSwxITH5oTm8Jic2ScpdWmzKo4ghuamF0Ku78mFuJ/kLzYDTY7lmE+Lk0UBgav8CsttOqcVLnOXAbeAX3yQtF77Z8GTXP4exVgsvp75ohVGuxzLQq+R+A2UBsCgstAU6GUcuqHzPXiheStln6lU+8eaDyh+2vkWmxX6UpCvYTH8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB5162.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(38070700021)(10067099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cWllRnZSTzVxN0VWYnRhSjJYdTlsdmxIT3VmVmt2cHNnWlh3NE5EL2h6MDFL?=
 =?utf-8?B?ZmtRWHJRL3grRGRMYWVIbUgrenN1RTR1akhCQ25sVmdqVWQ2YWN4NmxzU0da?=
 =?utf-8?B?MlpkZFByS2lXVzRya3NFeE9ES3N6MEJYUk1qeVFEYzEyYTJvbHluQStPelRm?=
 =?utf-8?B?S1FSYjBRdVNyWGNmZEk5LzlsSTlnc2J2NkVoNGpWNEFYUEQrWmV2TTVNcFNa?=
 =?utf-8?B?RFIxaVQ0MVdiWGViSnFlWGl5Q0U5N2VTWmcvR2gvN1BrcHltWTJXR0FRYVRL?=
 =?utf-8?B?RWxvS29hTTJBUEQ0cW1NMkk5Q3ErMXJ3blp5OFFFTUpaa1VRNzF6MEt5YnUz?=
 =?utf-8?B?YkJta1A5YVZnVjlCN3paQjlmbHc4WjJjMzVCVU44Umsvcmh0QXlxRFFBa0xT?=
 =?utf-8?B?bEZrSlpYck9tYks3ejNkWGoxM1VUYVR5N1F1VVVmc1NDdmlKZTRCY0h2emFn?=
 =?utf-8?B?TXYvRnVvSUhsK3M5R3ZBSDBCU3VIbU1HdWQ1ZG5rQjVpUTVDL1lBdjRacFZ3?=
 =?utf-8?B?VjUxNGVEcExjRHFFTkZtMDFuTmFjeDBlOTRBZ3dabFRERWZFVzJ2cnM2SGpQ?=
 =?utf-8?B?cGdSRldhNmkwdFJ6R2pzck95bm5EbThMQ2Job0JsWWVXRnhRNG53Wk9nZFo0?=
 =?utf-8?B?K0F5TzFENFBxZm1COUN6azNOeFRNQU5Ld2JPSGY3Mk9ZcGdJRG9KMlh5Y2Fm?=
 =?utf-8?B?MnNvVHF0eVhqMUxJVXp6cC9Kdkowcll4d1lZOFdjWG9wNXcyZ2dLd1hzdTZ6?=
 =?utf-8?B?SEl0ZTNQLzNZRWJsS2d1c245TW50RkpWTm1TeU9ITmtWYWxEd3Q4Tmx5dFRz?=
 =?utf-8?B?cGdxVDFvaWVpemxuSHJYUkF4MVA1aWhWZFhRcmM5c0VoVE9nU0s0elh4TzBn?=
 =?utf-8?B?MGdtVlNMNnB0eU42NStvR0lKYlBUd0FLRHo2cU1EUkI4SVJHeEZCWG1seEIr?=
 =?utf-8?B?MDdzQ2s5cFFTUEdkVGJVMlhpZmpZZVpzNlRoWHlWcFhjdkhCOVExWkJZbjFN?=
 =?utf-8?B?UkdvVTYvTTRjSTR3V05rVERMTXlUaWFvbTJBNHkwZ2svQ3hlVGlYKzFxU3dh?=
 =?utf-8?B?aVJyNXRYS3JmaVUvZWZVKzFEaWdoUnd0L0tCQ2h6czZuNjIrQkZuVkFqN2w3?=
 =?utf-8?B?NitCcTZnOG1uYVB5ZUlRei9vTnZHMHZEY1I0UmtadDRRYjA5WXBLM0RnNEds?=
 =?utf-8?B?bmtMZ3FhcnpKUU4yb3lWaCs1YjR3anFkR2hucUk3SDdOcU9UalM5TzlkSDE2?=
 =?utf-8?B?ZHl0a1d3ZEtGOHd1NmpMWHFKM1RPUmN3UTVtd1l4eGJUcCt2eHM2SVlMMUwx?=
 =?utf-8?B?c0dNTlA2QkwzL2NQTW9aUXVlbWZhZEE2bDk3QWgyQnVVdklZUGRZeU0xd3pP?=
 =?utf-8?B?R1pBenduMkVnMGxlTFFwM2pxYVlpOHNHdnFVVVRjRThxd1dlb1pHM3I2TVAz?=
 =?utf-8?B?aFNLNmdKZ0JLNHkvSTVxWjNib0s5VmVZUWxrUjJRUHl4cndPNHl3V1VYWWFK?=
 =?utf-8?B?UUtVcFkyUTQrQVRNOHRCaTJIQytTeG1JTXZ3NGNyb3phUVBCVGJHSmdiR3RV?=
 =?utf-8?B?ZnViTmc0VDh3ZmhlQWxWS3dVa0dET0RxcG8yN1VNQmpGUGZIam44YW96a0F0?=
 =?utf-8?B?ZGh6QjF3c1E1dnJkSGJFK2d4WGcyZFpicUt2M1pNMVgxRWY0ZldTanUxWmw4?=
 =?utf-8?B?a2pwbGprN1hxbEtWTDNWUTVYK09VZUxMZWZjRTdwUDVYL0pIODM4bVduaHRt?=
 =?utf-8?B?MHpHY3ZJTmpOMEE3VFk4ZFAwaUhxMkdQQzNNelZzTnFTL1lqQVA3cEJIb05I?=
 =?utf-8?B?eGwwQlFHdTRod0xEMUFLVHB2RkFZYmI2VGJ4VmNxR1JiVzNGbjV2dktlclgr?=
 =?utf-8?B?QkRudVJNMHV3OERpU0pBWVkxcFJ2TnlxZExEbTZSWFBsSlZZa0dxbGFwUTEr?=
 =?utf-8?B?T0xyWExUQlFlYTRWSm1oZnpxelhyMXZGZUpnbktkaXRnVTlRNzNwOER4azFO?=
 =?utf-8?B?MlpZYWtDN3BGNEk2bHZrY3lkbkc0RWhhS3B6NDJMVzVqS282bXUvRUUwWHFB?=
 =?utf-8?B?SHczOUtGaHhEZVlJUjVHVVFpbnVjeVpQSkU1Wk0wUGhzV0Z0VkdJTEEyUWRR?=
 =?utf-8?B?SEk3UjhoaktqRGJtNG11N3pKWVVNaEFnY08vWTB5YnVORXFwczVRTTlPdURj?=
 =?utf-8?B?bWlpVmtSOGNRdVNQRThGK3FBU2g4QW5tVUhUS21RZkFlM3ROajYrSTRyNFRj?=
 =?utf-8?B?cUZ4UUtlQXU2WElXVUJESmJVWW1ZWHZsMFNMYVI2THA5NlQ2WlV1SnhjMTNq?=
 =?utf-8?B?UFdLNUYzUjhZc1R4WFpGMzRRYUpvYXgwaUp1YWcrcGJPTmc0UUtXcS9DZVVR?=
 =?utf-8?Q?PsTImg3y1poklVy8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2883A570369601429E556DF1C3D2D45A@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: cBqXbMnm//yPp5A1yKV//ml2T8xDkJgo+Iv3Sr0+5c067A6wOW1hwo8b7mAtsuuyM0UZlT/4u+9kjrpXR7PNANEL9aGXXP1JCcQ8cQid7YDXeRSwDhLFuqAzhMipkQhh7cecDRuTqto2/T6LtDIdt9Qoa6q8D4Q/Uz5ms2NrjNjPfvOGdyD8xZrttVdGMHlV/0oE5rg9bJJuCOLAbYDd+uOCDG7BjfP+WrGHpggvnz0XsayVYWdB4k6mjNyMV9FAYImLAOJkBz1+utemLD0aXzhQdWJRHYXwVcy4DyKkb5fxp8kiC6y8DZ5MVUmnQB9xXgDIeqdwtMsAmEJoRqrpsg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB5162.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3185a3ba-d012-433c-d8f5-08df5756110e
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 07:12:07.4749
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VCrT+nm6GwH/XCn12l3efEdC0y4AONruN+1ceT9FxSHcJLGC+eXJ4axBRnn3xFXduNrs7rloPrpYvkw3pm4zm0Z99quw76lXipHtmGNHjbc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5052
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTEyLTEwIGF0IDE5OjA2IC0wODAwLCBBbGlzb24gU2Nob2ZpZWxkIHdyb3Rl
Og0KPiBPbiBUdWUsIERlYyAwOCwgMjAyNiBhdCAwMjoyODoyOFBNIC0wNzAwLCBWaXNoYWwgVmVy
bWEgd3JvdGU6DQo+ID4gTXkgSW50ZWwgZW1haWwgd2lsbCBzdG9wIHdvcmtpbmcgc29vbi4NCj4g
PiANCj4gPiBVcGRhdGUgLm1haWxtYXAgdG8gcG9pbnQgYXQgbXkga2VybmVsLm9yZyBhZGRyZXNz
LiBNb3ZlIG15c2VsZiBmcm9tIE06DQo+ID4gdG8gUjogcm9sZXMgZm9yIE5WRElNTSwgREFYLCBh
bmQgQ1hMLg0KPiA+IA0KPiA+IEkgZXhwZWN0IHRoaXMgY2FuIGdvIGluIHZpYSB0aGUgTlZESU1N
IHRyZWUgd2l0aCBhY2tzIGZyb20gQ1hMLg0KPiANCj4gQXBwbGllZCB0byBsaWJudmRpbW0tZm9y
LW5leHQ6DQo+IGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvbnZkaW1tL252ZGltbS9jLzg2NDQwN2M5
NGYxYQ0KPiBodHRwczovL2dpdC5rZXJuZWwub3JnL252ZGltbS9udmRpbW0vYy8yYWYxOWNiY2Ri
M2UNCg0KVGhhbmsgeW91IEFsaXNvbiBhbmQgRGF2ZSENCg0KPiBGaXN0IG15IGJ1bXAsIFZpc2hh
bA0KDQpZb3Ugd2lsbCBtaXNzIG1lLCBxdWVzdGlvbj8gSSB3aWxsIG1pc3MgeW91LiBZb3UgYXJl
IGZyaWVuZCENCg==
