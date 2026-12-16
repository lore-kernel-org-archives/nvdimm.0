Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452223;
	b=1CZ4cusHi8WQVYifLk/ep1KXs8thH033mSGNdxr75lj2thtZ1aPGtp294or7/GfxNTgY
	 KGPiYUf7y8ayceaSrUt8BuCWkq/Rf8RSHx1YvOrnSOyyJ8Lt3mDOK9mMG7mjyfxrF3S4v
	 LLUyF661ZXrws8sBtn0r1fFBoL3NjkasyyN/5ERAzyRxOlQjYqrPCcXVRYyOYdqS6LT1j
	 oXENhvrxwR+H1xYiKOuPFp0lbf+JWNNpPda6hM/E+XiuF/WvAfXDjaHXrzclrCUsJ9Qjw
	 JLnJKcU6jZp/CDxWOYGUS+hrjQ0QSOhGQ12CpPbnSoC6mcH9cB4Ek3ngRaArj4hBR1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TN0mkQbOZgH8wmU2zMG7c8gbfFBWH4oPWaciqGXC4bk=;
	b=T0OLpbLynvkgdaAXdAhyYGNjfPuCooyVRoxy48co5V3dr+zhl0r1PGWh//qAYfle9pKm
	 BjhvrUoELHVwPgsiB6FQJys2p5OXUkPLG84FTnMDQUOe6rVg+Iga8Y8oI1QQgiOfuc7gA
	 NKi5deOStISz+RCVwTNAVMbcZeuD4nS0NGAweyiIxG5j4o2Qg/A16NNjPSlAuRi/36CFe
	 +39dRw37eVWQ8XCzmmwOI8uSo0HpQdfbH9muzIR6QLgfzOkjqhI7LytQu6d/P3IQvwRCL
	 fTpDxpf20U/Yt7RY8Oe3y3ERsUfHY2FVCnHrfzaqEFs38FYJy6SdfNScThwefHH8maQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BtKnpIqW;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC15606A338
	for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 20:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC15606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BtKnpIqW
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0A51054487;
	Wed, 16 Dec 2026 20:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=TN0mkQ
	bOZgH8wmU2zMG7c8gbfFBWH4oPWaciqGXC4bk=; b=BtKnpIqWeSCoRnOaWswK65
	MX07/1ynhuK82IcyOvyLlJ/970VacsMwRaSgoAm5wf3Zft7hplWGm0vT3KouReu4
	Ebwa+DA6J2u9kzbXGMPdJHjRXYefpKZH9vn7Yv5Z7pHOgRk8rNP4hxBUocZr2fxK
	y45TH08W2A5k3r9vKdzZ+7T5hjncotBjf5mQpQb/88uYymqmoFUWE6leR0frayC4
	c0ELalTFLheUSnLl75VVk/b4XYLUw3CF7GupYIKDiap3iKsOpszkEnN+zlzVpPqb
	lRikxwD/eDugKgtMmxBaj0Yrfn0XKnUzlA2SPj4v7+GJeuR2Dgk4qiAoxhv+v8uQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpv874-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:16:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK8QZG1504620;
	Wed, 16 Dec 2026 20:16:56 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h7xrd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:16:56 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGKGt5o61997564
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 20:16:55 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5D2B25804E;
	Wed, 16 Dec 2026 20:16:55 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DAB0A5803F;
	Wed, 16 Dec 2026 20:16:53 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.106.89])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 20:16:53 +0000 (GMT)
Message-ID: <e9e7c29f0bf5725adf4522017f05905d84b5947f.camel@linux.ibm.com>
Subject: Re: [PATCH v2] KEYS: encrypted: Don't fail module init if cbc(aes)
 is unavailable
From: Mimi Zohar <zohar@linux.ibm.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, Volker Diels-Grabsch <v@njh.eu>,
        David Howells <dhowells@redhat.com>, Paul Moore <paul@paul-moore.com>,
        James Morris <jmorris@namei.org>,
        "Serge E. Hallyn"	 <serge@hallyn.com>, Dan Williams <djbw@kernel.org>,
        keyrings@vger.kernel.org, linux-integrity@vger.kernel.org,
        linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
        nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261216193144.GA2008@quark>
References: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
	 <20261215201803.GC3183571@google.com> <ayGvDIXL4yrTgF5U@kernel.org>
	 <7e091cac789b1d580e0eb938eb534be8334f77f4.camel@linux.ibm.com>
	 <20261216193144.GA2008@quark>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 15:16:53 -0500
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: n9P0KsxAnuBah8pXF3TSnqRIAau65FTq
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b22f1b9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VOdsjU0jnwBH3M77D2AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3OSBTYWx0ZWRfX7qOUgwvjNY6V
 UYo0x5ue3ir7nGejH2GWYAxKKhPPQUk72+oypBYFPykIAE0MPzAVKwImPcPd4j03kV6hFbCKjUF
 qRLi9baVrb0/FoFmdaJPkfe69+jVyvE=
X-Proofpoint-ORIG-GUID: n9P0KsxAnuBah8pXF3TSnqRIAau65FTq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3OSBTYWx0ZWRfX7JXkBcM0+1L4
 GdeftH1IbZt6LI4a5Ok4gLRP9P5HXTZsmB96B3+u8lBm2v4dLx4D6X/CENQhVDnkM5k/B/oz6DZ
 Gc/k8Zvij/Jn4BE2K7L+q0Q36ZkGA7qHa11L3GWZOdcOdtSXH+yc9Io6WPdkY5qmdHSySnQAD+f
 8OTBZGhb162l0XhuoVaZcjKTGWoeKI2x0y+VUPeEnULiBvmAclh/oW0laJYnJT2hcQ3aBHd8uWQ
 sSpjFvtfaMkXCVKO/iHwPOVgG9Uz9ejSPdSGPSQeZvE+vTv8TIbXjOofS9Yf8sD8WXHd21bu1Xv
 05LRMUVikw1ubYy6zjkJxgmgpjI8rGGfxjLxJ/ugw3xZ4ZvD8waEBd7fXv8XSyZWv/PIGAY5PX8
 u/VarATghKbqYOG6lQPxou090XkknjhwFBMsBIIXnwXG6RS4MzoQdmvN141WxAo4svhuzotaQso
 ojWT/+c8Yv3zD8LNzCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160079

On Wed, 2026-12-16 at 11:31 -0800, Eric Biggers wrote:
> On Wed, Dec 16, 2026 at 11:58:07AM -0500, Mimi Zohar wrote:
> > With this patch, encrypted-keys can load even when "cbc(aes)" isn't ava=
ilable at
> > init time, and cipher allocation happens later when encrypting or decry=
pting a
> > key. However, if a system loads encrypted-keys and then enables
> > kernel.modules_disabled=3D1 before those crypto modules are loaded (and=
 they
> > aren't built in), wouldn't "cbc(aes)" remain unloaded =E2=80=94 potenti=
ally breaking
> > existing setups when an encrypted key is actually used?
>=20
> kernel.modules_disabled=3D1 is rarely used, and anyone using it is surely
> quite used to maintaining the list of modules that they explicitly load
> at boot.  So I would be surprised if this issue is blocking.  I don't
> recall people raising this with any of the other uses of the traditional
> crypto API, which is fundamentally based on dynamic loading.  There are
> many other examples where crypto allocations in initcalls have been
> removed, and this issue hasn't gotten raised.
>=20
> If it's truly a real problem though, then this is just yet another
> example of why directly-linked library functions are better...
>=20
> Note that the AES-CBC library is available in 7.3 and later.  So we
> could go ahead and switch encrypted-keys to it on mainline, but with two
> caveats:
>=20
> * The change won't be backportable to earlier kernels, as the AES-CBC
>   library has a lot of dependencies.
>=20
> * The AES-CBC library is currently slower than crypto_skcipher on some
>   platforms, as not all the arch-optimized AES-CBC code has been
>   integrated yet.  (I am working on it; x86 for instance was done in
>   7.4.)  This might be acceptable for encrypted-keys, though.
>=20
> One option is two commits on mainline: one that adds module softdeps on
> "aes" and "cbc", and the next which switches to the AES-CBC library (and
> drops the module softdeps added by the previous commit).
>=20
> I wrote an experimental patch for the library conversion earlier:
> https://lore.kernel.org/linux-crypto/20260707053503.209874-20-ebiggers@ke=
rnel.org/
> (It may still need some work, and it would need to be resent.)

What do you think about a hybrid approach that can be easily backported for=
 now?
Keep the existing aes_get_sizes() so early loading still happens when avail=
able,
without failing init_encrypted() or needing the AES-CBC library backported.
Going forward, we can switch to the AES-CBC library once it's ready.

Mimi
