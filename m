Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.183.30.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195495;
	b=cysTRT5e2/DNaMtZwgMMObotRN7mWMvXeF+X34XXl1A7miaqcmxQDehVP586ama87JqT
	 Yyc20p11qzdTb6OhlMbtar3eN15bfCfciz3BQ11S4LOYncpr9ZEEXDuZi5tauKWM6vkUp
	 1ihgLOezg5GsQRJxqSCL724lhT0PgLRJRIYINWSoIOFTUmH/n+J19ia7bee+SnNBtb2kS
	 pTwl8TmN2RcCp6T0ZUE2BGJTb93SbSXFiD1Q3+e8dXeP03ZJCuL7qtjA8zty+nUM+MbBy
	 7aaLIM4guzZF4L5JqPx+bWlHzDgmQa9noVcwGMZ3chu5pfXlzfE6gDyY2gKQhYLPg4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Sony-Outbound-GUID:
	 X-Proofpoint-Virus-Version;
	bh=qf003unBB/6LjF+OgOVSptT4uTLnbrgAlFFdzx0jLRI=;
	b=tKofo2ZCTn7xspodJReXzQvtA7A3maoorw71XldRP9jFfEocwLwINBYsXzKpEJRnKkTK
	 8pcVbuINrLfsbx/GjPyLje/aZlNvhzB2OhkWZo5e6jo70kx1lG78J5Z2nAGNOLzSj7toW
	 qSKLiKkXQoqW1bW147g+1CrNTDLada9yNMHroGo02RmBlPpygVRieJQqro5LysZsWi8Di
	 qb0bKNgNxVMwVQw1wA72PsHTm/R2WFVJgm0yfXb/3UGQNIw/McmfTCs/6ehJFaH4PdmE0
	 C2dwIFizELhqYOrJh+ibikefQtxUjWmUYh42dzllfW1nIVrKn6YkcxOib5HFm13SgTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sony.com;
	spf=pass smtp.mailfrom=sony.com;
	dkim=pass header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=p1 header.b=BOjZjxon;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.183.30.70
Received: from mx08-001d1705.pphosted.com (mx08-001d1705.pphosted.com [185.183.30.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6D1606A31A
	for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 10:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sony.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sony.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sony.com header.i=@sony.com header.a=rsa-sha256 header.s=p1 header.b=BOjZjxon
Received: from pps.filterd (m0209319.ppops.net [127.0.0.1])
	by mx08-001d1705.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP9omBQ4001377;
	Fri, 25 Dec 2026 10:44:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sony.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=p1; bh=qf003un
	BB/6LjF+OgOVSptT4uTLnbrgAlFFdzx0jLRI=; b=BOjZjxonlG0++oLx9/ibdCD
	c3rtMAfDf+WBBn9qScv7nbDSuMlCvjmvXBgph//j+sdYMb4QmLau0OOKrmB9gt9b
	omp4EO+M3r38GAR54pW8tAX+n6hrUukvUK/66pmY4k8B7yH3jQM0YEb4hI9mSdx5
	mwGi2kqXkdsHiD/82NmFLkD7P1Y7yiHXDUHnQUTVLeZO4YRw1fhWfuB0qq9EGgW2
	km+myQLnh1t7//vQLPYHqs8BdJi8HjbDDDaUhwdKxFOSRZ9aI9UyOrpOviuNBUPn
	hC40/qJnQCX3PhwFRBg7uDE3LVXbDIcHowOWS0r6GY09q49XAXYpdFmLh1XMuiA=
	=
Received: from typpr03cu001.outbound.protection.outlook.com (mail-japaneastazon11012060.outbound.protection.outlook.com [52.101.126.60])
	by mx08-001d1705.pphosted.com (PPS) with ESMTPS id 4jnkkj70u9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 10:44:23 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UpTn+GhgXxiwrp67KITYMrYcqr6mQBdcZisx8Qt7aWqMOTMHCr0hAp/XRoEcWXSyf2ar72QpTZovCv2q6yPlGfObm3bvvsAtVLpu74uNwJdNr9yMVQ6xEZ+hAHH9QhM3caEMp4MynNUqb3wA0ankVHxIqa8b1fpy3IZDtMh6ZsxYnx0CU8fCuS/QRKPne1kEQPyKwvFa3UmgkjAiuz1Eum+4T2fiV7mkhvQf8rtEEbfgjtWDzEzWn+XevvFOaaj82OIv6V6sZMybkn9snjq3YVWfGN/NzwRNf0ocVXnzQRkzX6MuJZncYSh0IJFVQryS8xmhNkRoyRH/mHDo6WNJ4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qf003unBB/6LjF+OgOVSptT4uTLnbrgAlFFdzx0jLRI=;
 b=lJTFx0unnAk16YlydBQppwSC2uq6aCvnbPsPAzzXygjkBt0SgS1FqyHbDlJaR2ZBxzBQIvbVqJRJ5NFhqvunBtKiWVjP6XQ/6p2nMiTFtDGdLPbhsuwOeVar6sgzLDJ467RJZoyduTWhhljwT+lLFmNAf9WjBVSeuMfFx55/VIGovXiA2uocxUMGo2fq+XFvRMfMzT5+Um0q/w7PuEiZbL5Jz+b2yK5ZomPlno+LxwKUL5O1FkdVACpvbOLdbCm3mlZm6NeNe4toQ9w0JMR6hZLOnl12wwTguVgfRfBP2XXqAlJdJFUbIeB4s8fjDhSC3FozEaU3fhpRP/KH0Mxf6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sony.com; dmarc=pass action=none header.from=sony.com;
 dkim=pass header.d=sony.com; arc=none
Received: from PSAPR04MB4117.apcprd04.prod.outlook.com (2603:1096:301:30::6)
 by TYSPR04MB7191.apcprd04.prod.outlook.com with HTTP via P2P; Fri, 25 Dec
 2026 10:44:15 +0000
Received: from PSAPR04MB4117.apcprd04.prod.outlook.com
 ([fe80::f5b3:7364:9404:a8de]) by PSAPR04MB4117.apcprd04.prod.outlook.com
 ([fe80::f5b3:7364:9404:a8de%4]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 10:44:14 +0000
From: "Friendy.Su@sony.com" <Friendy.Su@sony.com>
To: Alistair Popple <apopple@nvidia.com>,
        Matthew Wilcox
	<willy@infradead.org>, Jan Kara <jack@suse.cz>,
        Alexander Viro
	<viro@zeniv.linux.org.uk>,
        Christian Brauner <brauner@kernel.org>,
        Andrew
 Morton <akpm@linux-foundation.org>
CC: "linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>,
        "nvdimm@lists.linux.dev" <nvdimm@lists.linux.dev>,
        "linux-mm@kvack.org"
	<linux-mm@kvack.org>
Subject: Re: [PATCH v1] mm/truncate: drop inodes cache for dax inodes
Thread-Topic: [PATCH v1] mm/truncate: drop inodes cache for dax inodes
Thread-Index: AQHdlFu/cl+6+rIM20qCEtnOj7fKD7dtkNqM
Date: Fri, 25 Dec 2026 10:44:14 +0000
Message-ID:
 <PSAPR04MB41177984892924DACAEFAE29FD25A@PSAPR04MB4117.apcprd04.prod.outlook.com>
References: <20261225103247.917402-1-friendy.su@sony.com>
In-Reply-To: <20261225103247.917402-1-friendy.su@sony.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sony.com;
x-ms-traffictypediagnostic: PSAPR04MB4117:EE_|TYSPR04MB7191:EE_
x-ms-publictraffictype: Email
client-request-id: 331e736b-b076-41c3-abd3-db8cf36d2df8
request-id: b1136f53-26f3-42c9-a3d3-08df627404f8
x-ms-office365-filtering-correlation-id: b1136f53-26f3-42c9-a3d3-08df627404f8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|23010399003|261223233116899003|366016|376014|1800799024|56012099006|38070700021|11063799006|18002099003|22082099003|6133799003|10067099003|261009223027099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261102130727099003;
x-microsoft-antispam-message-info:
 ZainRTBQ763shDaUa6hDkwcuMEimq1IkGcm0czHEHa2XpawlRAzpR0bXNp0wrNxCguFYpR0h84KLLBIMAyknd5ywlQqMf5PGv/r+FtwlS0n8QOl2fABdwnQ0M3oCfqjn2JFNkGZQzrbVR8ShNrrSFl8d0PXSECzYTL5Y6r+UIR3Ac2nCiEXewnxzvxf5DxJOtpi55OvfZS6JZDte6epRRwVyI0PqfB9b2mhZvQnO+KIBOKXZ3ttSg0HLUuJcSpfEmtszoDcR6YXBbeeLZng8ZomH0evL++6Uc+HCp5ye8rBdeNCnC/5HzAdAIag78rK5c06c9gGeG6D/vIV7dmPIyAI8jVSdL0FZbXXYxr/wEtUEflJP+qfQPdKuu8rkGJWkqmm/VZQ9+MKMhDKlRkC5fiFTT9F3cIlWq0JX5cWqTXEOK32ww5E5kUVLQSUMIvvkPNJ3qbwVE8wpGeV3lsdLfdICFkl9ZiJlE2w8oWf9lQHPsqbIIM+wmjzXIy/qQNEoytSm1aeFyV4mcEgHCu+MfAsIznePEwLSovTB5Eij5LIMv+DP/ea2Vz/sqcaeCoWwNhF7gyuobvum6jCCddp3Fa70GqUvS7HsJhJbQUyRSpbEoBvTy8bTmpJURxP5PPW2yYLCK3xA9u+ndVXPqZkrcVGORpsHfy2BT+fa2zxLc1k3XeqOLChb69m4/r+nKqfhDxCtLPb6nlv5bKOe/wkCPqwzSbxwOPvEn81J4Bvj1iI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(261223233116899003)(366016)(376014)(1800799024)(56012099006)(38070700021)(11063799006)(18002099003)(22082099003)(6133799003)(10067099003)(261009223027099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261102130727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?hUkAlwidtPcYDsBMAoyRVT8dFKPezqli4aUPdU2DaFkg0+t+eUrj7TEm1j?=
 =?iso-8859-1?Q?sC0kE5ZEUnQs9Qy1BfbviGmAYhMHv9j0eHftzeJt8/pRl9Yd+A3IM9aSGM?=
 =?iso-8859-1?Q?m7KZxpfNY0xOYNaZA+WfgopXymv+6mJZiCoKHE17IeNfKaBsPtfR8O8U58?=
 =?iso-8859-1?Q?uxIVPMdJGnHizVrAZkMubmpManJHqk3OLbpjkU2zgZdQ6OkD6mjc41Cwgq?=
 =?iso-8859-1?Q?cxlYI10oQgWYqGbS1UwmvuJD/OYUdJRM2cThT0bIHrpvNrtfM/H7NrBoML?=
 =?iso-8859-1?Q?+WGzRtiUvpge53SZvw1G0pN6YCXr2gONrJD3WTn0i3WpTgtu+Wr77lE6hU?=
 =?iso-8859-1?Q?f509pi1HGCdzw8/JTRNUAehlHwFfUwlh+Ebx9k1PuM+cfjZkxTRgUF+YdV?=
 =?iso-8859-1?Q?REYYR0UmzsZnVwsq5jHyPDd7ix16yNXNqrfMDXT2DvzQombXFMqbhOIxuc?=
 =?iso-8859-1?Q?B9y+S4m1cGN0cTE4xk0Hs62GLNVEytOi07W2Q70Bs6Z/V0x6ObZKxp0IKX?=
 =?iso-8859-1?Q?5F1HbKfZT89eWqsQIFUbrmrOS1Gpazc5Y5Mqg1DTT2Z19TukH62438X0J1?=
 =?iso-8859-1?Q?ibqQj0YnZhHDMNrkN7UONqImfHtCPD8TIv1aPDSP/IrBTkjmXeOga43k9T?=
 =?iso-8859-1?Q?IS3A/1cGwqkV+rZdsGT4ToIZZYiT1js6sRJ3mxQE5+KVlXuLQRJmmBQ7dX?=
 =?iso-8859-1?Q?DHgAWRiGxVSdYK5Jh0ytweu/poHKps+blbR7mz6fuA0lJc17d9dVgu2Gi1?=
 =?iso-8859-1?Q?I3PImjRYMXbtHTdhNGUL0dtl7Jqsd/XVL3H/CrH4nvN4bFGsNdB1cbvSK9?=
 =?iso-8859-1?Q?oMxz85PWRmLYUqp3DVm/xCN4KODWaqDL3W1+/v1cPhMZkrGQIuOtsybyZ8?=
 =?iso-8859-1?Q?0wqNKW9U4+wSsefZuwfHvghp0hWJ4cXFFD1oGNRzYlts+05gM+8BDf9HJN?=
 =?iso-8859-1?Q?/tRrFb55ngyKOtIfgBBbalthbYkEe1Isbr+nwtRzaAg3OYaIH1KShDHvkw?=
 =?iso-8859-1?Q?ed5+k7LE7KekWm04IJJ08fBx3U5wieLRyJT4eTL0OJZcK9QDS8SQxGBqLJ?=
 =?iso-8859-1?Q?ZsTzsgXrHwxh04XV6urS05E4hh6wgXEtCVu3XTHUl8Uo/rzYdT+9nPK7QG?=
 =?iso-8859-1?Q?fmfsLM0thb0JEMETSEkcE4nEMc7WWTfxJ622tKEf8ul8m3k6Bdd0N7zBWh?=
 =?iso-8859-1?Q?iUMrct2yNrHxGuedKLvTajJemhjGC86fVR5RXLVjWbUh4kYIIskKJqrVxx?=
 =?iso-8859-1?Q?q8MKGjj3QQ1uFwciwdVGkKDaf/MaMwHXYlQq7hLtbmosfQDai3gnFFAdwt?=
 =?iso-8859-1?Q?//jJO3S8cBzsV4HA94+nUYSW0AFS1ArxBGT1WoAqweWiFPB0SXh2Siyj1s?=
 =?iso-8859-1?Q?4N8EjXpHkEtlDrSmEGgVSvFymh/eHZP4y/NJVkdzAfcFzjt9JJ0jTaMZ3x?=
 =?iso-8859-1?Q?zEJKFc9G1vasAy+lBDuLPVkQNsZon+pU6PkJDbiekjiCFPoAJuBVPW6Kcd?=
 =?iso-8859-1?Q?oMzodcRSZ4b0EkYOuSVpJQcTRm9ZRdAOY222fsvK4fDT7kx3YbwV8+qBJ+?=
 =?iso-8859-1?Q?VeyL1TZxY2eC9I3Ypf1lpobEsorZoiAahW6amPch19tMC4zv/HtpWiAnVk?=
 =?iso-8859-1?Q?kiwK7eCMQCcW7ta63KNF8+sbeUJ1X0Ju+DFB6QHjnCb7J0mdXSkC9RppWF?=
 =?iso-8859-1?Q?Vo8J7oZtlZ3ltbKaGdVjEheyQ0JiXa0nT9OZ6XQj2OLSnYjk0wngEMl/k5?=
 =?iso-8859-1?Q?o4ZOR7YcTeTzaat747IRseO+9PR+tzSQgqS/6Lby7l03qYrmc6SHmv8S/m?=
 =?iso-8859-1?Q?oN26Qcpg9MJ7WFE3kGHw0WkEOzYIC4E=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	AFJGxIHl0/MQkzHR/7eNel+FeAKr6i2ojvURgQddWs1YrEgoiI8DCvWl4IdciRKNRv5fpfqXV0z0lp8F0BLEhyUDf1JtlFfUfJPVp2r1X88xvEYVgTLxi1SoBpEJp6J/6wEbRRtM3Flhap9jb0Jte7oLWuIOlOjbWUzc9oREKpA33s2Yi4whQwPdrLjkC9GZfDKWxJa2d/Lkq4bVCDUEi6i7tgiTxAvNMSsWI5HssWoBcWo4AMRgiGxUZy7X4eHY6G//7mz/GskI9W94T9kHmXF4SFmgvqhVoJgrHoPQPdJSHyXQTVJP4PZMtKRSQ9q/mj67zkBxDNmfIYLHuJCGJQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	L6zEgr3pX+JGxz+MKpvi7d4ahKey0bBOl2XPgNszGGC4xqjfOPhxGGL5Js3BMUvWH/yAnxy8Tne5boL+k4BQRDxZDtDsFRRtzXpHTLxR4zm4sLCf1zG2z3P/xrAEOKVx62uWbpN2GY1G9Fxh5mvgBMhnZ25H/yYwjay2Ac9j2H9fHtJJVRUBFMhbjIsQ79V/u19AlttUeK4+BZKyMMgGBdPcLBLfxAhhd5+AjajRzSogQaavjxXcZK7b4fHjN70W2kQ+u8rPq6dAtZ1L1lqBupWdICyXmnCohkAFt3r5JDBEu9FvDQn0/46mjzt2sa0uTbSyXaNRvhYuxuqz3MjJqKVGkvwSVoU45qCDRBYV/KbYMwXVaqngvqrJmk+qW2YDvO4Wg+TtAkt4bwnd2x0Hp0wu/mwg/DjBfjrZchJNOinLK1it0lPvZUqRMdYu7DFnp6MAJYQVFx6ucClko1ezLRiCGdysRG0VmlLkotUCopYXegsG+R9UQxenuIWEq43x2cLAinhpHr2DRkgDmQG4d6XLiSTAid38xXQ5C7zyLlMkcD9i2dVWRjcf8PAGrjd6Ny8xtYNpMo/kT+DFwCvfOt3CP7UoCiDyunCWsVwvXI/baRyv1xLY1vE0BL1q4O7Q
X-OriginatorOrg: sony.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PSAPR04MB4117.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b1136f53-26f3-42c9-a3d3-08df627404f8
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 10:44:14.8926
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 66c65d8a-9158-4521-a2d8-664963db48e4
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bkfAv8YHmRl/akagr8vzuXYbM20gwQ1mNWjd/kwSaFd/eDQcIurtPMsT+9xFH29i55CgrvYoP0CT/vTIAiBMvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR04MB7191
X-Proofpoint-GUID: 1zNzjg-ilAX4tyyjrxhAmLiVtUzMnjHj
X-Proofpoint-ORIG-GUID: 1zNzjg-ilAX4tyyjrxhAmLiVtUzMnjHj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0MiBTYWx0ZWRfX561jC8E/Y1b1
 qcGtXvyid8g36AN3wgAWKNgDpl7htb4D2wv6daXtltNyh/MHA45320q0U5oiCJ7vprmQW3YTcaj
 E7iC4+xnSYVpGgaSpjEjoJ6dRs7X8zfiW3LPfabYbvfU35WJL9p2XNIJ0FeoAjdVYx8FgiwK9xW
 L6TaUAlZ06A/oOPyexQuf2pEkcKeFXGlX2uu91LI9GrXRXUMNX7HKdMjH2z7KsRFnlOHzUyARPZ
 R1wJuicmyjrhFELgATh4/1Sf6/rp6qWX8IaIQJOsH6It1oPgraeEW4yVHjospiCmSR5QPszHr2m
 SH/KKSMOhHDn5tZUNAFr/6N9/BhOuhxh5aaB5DvcJM66ne1Qr4SyCyEb9wRHNv2uqNP9Co/sZIl
 dyIbSyn2DapELO+JufUTgOMcNJN4w0tMLEYR7+whcwzZeGxSu5xcMzz9DJO9dyT/nnkjQuL398t
 cfLIPHSL18ysD1V1Rjg==
X-Authority-Analysis: v=2.4 cv=XNWl2ghE c=1 sm=1 tr=0 ts=6b2e4908 cx=c_pps
 a=0TfeQBzxye+rJYhu/kPzaQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=7j0FZ4iXMVMA:10 a=xR56lInIT_wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=KAb5x4SsHD3PzxGk7EmX:22 a=6Vn1QVPt8UGdu3r8PAnt:22
 a=z6gsHLkEAAAA:8 a=VwQbUJbxAAAA:8 a=37rDS-QxAAAA:8 a=E7vV76suKbqC-oqwHXYA:9
 a=wPNLvfGTeEIA:10 a=k1Nq6YrhK2t884LQW06G:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0MiBTYWx0ZWRfX/M4UUWdRpIpI
 stF8XEanJdD5P7xEBNvNOd8+AH69GnHfhoZ1VWUd1UaRF2fJkrScOEDsWjddzpmGAofjtwFOQlD
 ReeDA+fhaokHArFARy1Yp/p7z3P1cwr+bZwh64z1IS8CZOOZUOJZ
X-Sony-Outbound-GUID: 1zNzjg-ilAX4tyyjrxhAmLiVtUzMnjHj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01

Pls ignore this. Resent with more receivers in CC.=0A=
=0A=
=0A=
________________________________________=0A=
From: Su, Friendy <Friendy.Su@sony.com>=0A=
Sent: Friday, December 25, 2026 18:32=0A=
To: Alistair Popple; Matthew Wilcox; Jan Kara; Alexander Viro; Christian Br=
auner; Andrew Morton=0A=
Cc: linux-fsdevel@vger.kernel.org; nvdimm@lists.linux.dev; linux-mm@kvack.o=
rg; Su, Friendy=0A=
Subject: [PATCH v1] mm/truncate: drop inodes cache for dax inodes=0A=
=0A=
Though dax has no page cache to drop, dax inodes are still in slab=0A=
memory. Current mapping_try_invalidate() does not invalidate mapping=0A=
entries in address space, which results in dax inodes will never be=0A=
dropped. In the test below, erofs_inode count is still 3 even positively=0A=
drop cache.=0A=
=0A=
mount -o dax,device=3D/dev/pmem0 /dev/pmem2 /mnt/test=0A=
=0A=
 # ./slabinfo -DA | grep erofs=0A=
 erofs_inode                  2       1297       1295   0   0     0 1    0 =
   0=0A=
 # xfs_io -r -c "mmap -r 0 4096" /mnt/test/file=0A=
 # ./slabinfo -DA | grep erofs=0A=
 erofs_inode                  3       1298       1295   0   0     0 1    0 =
   0=0A=
 # echo 3 > /proc/sys/vm/drop_caches=0A=
 # ./slabinfo -DA | grep erofs=0A=
 erofs_inode                  3       1298       1295   0   0     0 1    0 =
   0=0A=
=0A=
with huge amount inodes are remain in slab, observed OOM was triggered.=0A=
=0A=
This patch invalidates dax mapping entries in address space, then dax=0A=
inodes can be evicted from slab.=0A=
=0A=
Signed-off-by: Friendy Su <friendy.su@sony.com>=0A=
---=0A=
 fs/dax.c            | 11 +++++++++++=0A=
 include/linux/dax.h |  1 +=0A=
 mm/truncate.c       | 21 +++++++++++++++++++++=0A=
 3 files changed, 33 insertions(+)=0A=
=0A=
diff --git a/fs/dax.c b/fs/dax.c=0A=
index 9d161d7ef3ef..b1748f6c3576 100644=0A=
--- a/fs/dax.c=0A=
+++ b/fs/dax.c=0A=
@@ -2273,3 +2273,14 @@ int dax_remap_file_range_prep(struct file *file_in, =
loff_t pos_in,=0A=
                                               next);=0A=
 }=0A=
 EXPORT_SYMBOL_GPL(dax_remap_file_range_prep);=0A=
+=0A=
+bool dax_check_entry_invalidatable(void *entry)=0A=
+{=0A=
+       struct folio *folio =3D dax_to_folio(entry);=0A=
+=0A=
+       if (folio_ref_count(folio) > 0)=0A=
+               return false;=0A=
+=0A=
+       return true;=0A=
+}=0A=
+EXPORT_SYMBOL_GPL(dax_check_entry_invalidatable);=0A=
diff --git a/include/linux/dax.h b/include/linux/dax.h=0A=
index 2e0797e4d408..4907397d8b24 100644=0A=
--- a/include/linux/dax.h=0A=
+++ b/include/linux/dax.h=0A=
@@ -260,6 +260,7 @@ vm_fault_t dax_finish_sync_fault(struct vm_fault *vmf,=
=0A=
 int dax_delete_mapping_entry(struct address_space *mapping, pgoff_t index)=
;=0A=
 void dax_delete_mapping_range(struct address_space *mapping,=0A=
                                loff_t start, loff_t end);=0A=
+bool dax_check_entry_invalidatable(void *entry);=0A=
 int dax_invalidate_mapping_entry_sync(struct address_space *mapping,=0A=
                                      pgoff_t index);=0A=
 int __must_check dax_break_layout(struct inode *inode, loff_t start,=0A=
diff --git a/mm/truncate.c b/mm/truncate.c=0A=
index d79ab40dfcd0..e0a6f3032192 100644=0A=
--- a/mm/truncate.c=0A=
+++ b/mm/truncate.c=0A=
@@ -599,6 +599,27 @@ unsigned long mapping_try_invalidate(struct address_sp=
ace *mapping,=0A=
                        if (xa_is_value(folio)) {=0A=
                                xa_has_values =3D true;=0A=
                                count++;=0A=
+=0A=
+                               if (dax_mapping(mapping)) {=0A=
+=0A=
+                                       if (!dax_check_entry_invalidatable(=
folio))=0A=
+                                               continue;=0A=
+                                       /*=0A=
+                                        * dax_invalidate_mapping_entry_syn=
c() invalidates=0A=
+                                        * entry if entry is 'clean'.=0A=
+                                        * 'clean' means neithor PAGECACHE_=
TAG_DIRTY nor=0A=
+                                        * PAGECACHE_TAG_TOWRITE is set.=0A=
+                                        * Do not call dax_delete_mapping_e=
ntry() since it=0A=
+                                        * invalidates entry unconditionall=
y.=0A=
+                                        */=0A=
+                                       if (dax_invalidate_mapping_entry_sy=
nc(mapping, indices[i])) {=0A=
+                                               spin_lock(&mapping->host->i=
_lock);=0A=
+                                               if (mapping_shrinkable(mapp=
ing))=0A=
+                                                       inode_lru_list_add(=
mapping->host);=0A=
+                                               spin_unlock(&mapping->host-=
>i_lock);=0A=
+                                       }=0A=
+                               }=0A=
+=0A=
                                continue;=0A=
                        }=0A=
=0A=
--=0A=
2.34.1=0A=
=0A=
