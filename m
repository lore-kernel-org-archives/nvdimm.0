Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612018;
	b=xH7ZoL48Y68LvG33eHEMLU+ZyGTRdna4uVGVLVkbPWw/1MPnuTis6HLW40ZcEEaAN2g7
	 K3m4zSasRPKjSBlUOn3WxVBHm37mAq3D4nVF2MRfnzCqI4Q4P5Kp+a/goJqlHo9xTzJRm
	 Q+6n7ViaKHccMmx28EtooiNjQnVl1zFDmK7ahtOEWmBRuVrOgvYQeJAykHCIed8RWN4yx
	 +6M7F7Y+M7W0+sftpwmVLys9TDS1EOsMDuTq4+FJ1xeQCe+P5Hi9j61Gyf1pPcaePWEoH
	 vkg1JnFQlXBeQpEKhYkrHTHYi3b/Yqupub6ZThy8jYXcLN0RRO+lBmdAYxlavcpWJEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=khYokMiuvfHGtYqrMNQy+nMUFKZ8kJs37E+/rfXpfao=;
	b=VPK0tmmwW+hpstUTJVl0pL822BnaG/4jWskWk2t8SwAJ7IutkF1xf9QRCfAm7yWN7UiF
	 jYjM7S3m5vOkMKtLMZk+p0KpMvBNBXhVKKQnlfMae1p85un2M6xOGJ2amPP/zpI9oBjpd
	 Y3/1SrrtCdrThdc1doVpOJx0VZeaKZl1PzULn56/rlkR2XqvLh0wFjLZPilPoREx2b5uP
	 /bHt2zGTmgpH7BjWAOyAF+skmUA7y4xkL6BFGYqRVv1P2S1oeQmME8sWtA/bgIJAKS3Hw
	 P1h6Av4Cwfubr9HAj2cxgKjron7M7G0GcZ1qesZIyxLW80xhYNI35dlpx23tItxADMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mAm4F+Iy;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FC0606A683
	for <nvdimm@lists.linux.dev>; Fri, 18 Dec 2026 16:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FC0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mAm4F+Iy
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIG0Nal1871030;
	Fri, 18 Dec 2026 16:39:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=khYokM
	iuvfHGtYqrMNQy+nMUFKZ8kJs37E+/rfXpfao=; b=mAm4F+IyBvAY0FxTXkAM8O
	L9U87g36TWq3uNmAsbnSR/J+MHlx839hhh8TPWmHxgn1ePUocPtMC/0IBQRbWP9s
	9jEZU3y9enL7gM2VspPvdQqfdqANCKjdLsl0BIOfClsntUWiFg9Pkx3esQ9lrLpV
	ja3sHu5zJN+M7r30vLVW17nQszXk3woyuqJqA432AnSHwcf1BvxaKYPJ0xpTa7lX
	yD+BIlCzbRvKx5BPA0T1jx51dJKPjPp18FD4nXOfYHzxJjJGQcsl6Btz7muKsBxP
	hpJBH8N9AtIG6dRziact4Pm5PQYGtCXYbb2gTtU78BufyrO0uIM7Uq3iLbmyexAw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jmy6uaapy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 16:39:57 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIG4K2W3163874;
	Fri, 18 Dec 2026 16:39:56 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmdxqwqhn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 16:39:56 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BIGduqe32244066
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 16:39:56 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7DA5D58057;
	Fri, 18 Dec 2026 16:39:56 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9D7A358061;
	Fri, 18 Dec 2026 16:39:55 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.21.75])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 16:39:55 +0000 (GMT)
Message-ID: <e352df6abfc0ef76efbde483ce9812e24ee45884.camel@linux.ibm.com>
Subject: Re: [PATCH v2] KEYS: encrypted: Don't fail module init if cbc(aes)
 is unavailable
From: Mimi Zohar <zohar@linux.ibm.com>
To: Volker Diels-Grabsch <v@njh.eu>, David Howells <dhowells@redhat.com>,
        Jarkko Sakkinen <jarkko@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
        "Serge E. Hallyn"	 <serge@hallyn.com>,
        Eric Biggers <ebiggers@kernel.org>, Dan Williams	 <djbw@kernel.org>,
        keyrings@vger.kernel.org, linux-integrity@vger.kernel.org,
        linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
        nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
References: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 18 Dec 2026 11:39:55 -0500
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NSBTYWx0ZWRfX6WJ3bZ8hk1r8
 9yYCLOgqurn07QlQJRFOrhcMJeIgO54y1gB94VxOnEq6fEpDwd48nxibfyVjeENcg3+skIfocxg
 hiz7YCDvgm8paPpCYp1MJX/szHvuoqjfNzhGrCyzzAeWCMgf/TnKOrXy6hAeI2ulWF72sSGFOds
 m/nIFKvF+G4S+nQky/eveD62st4F1PdA2w5jAFbuu2t1NVd9Mg2Sy1toqdx6Nbf0LyGiw1PKTyj
 4ugfnUjqqS3WKuk+187WHkzgaRykDpowappPX7TOEjmaaudwqIb3phFWOb9+LJtw62xUPkGB4s6
 oTSd41Zo/bSVxaGnxjaIempB3Yevf7sj/6BglYDRU3y58vwY4mzSeX5f+7y3sEJS3CNtuROCWdC
 9GMKlCvIxeB57J5TsVLSVm1t+SpcCDg+DbkvuIJgAKn/n/wGpVJERyXJS4+oGoP9pJSAFyixd8e
 gEA+4SysFDCxS1+Ml1w==
X-Proofpoint-ORIG-GUID: XMwBg-IOj8JZaAaccIxQxsD1sd2DRNiS
X-Authority-Analysis: v=2.4 cv=WsG+otfv c=1 sm=1 tr=0 ts=6b2561dd cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=1HLmHlC_-Ogz-hKzbSAA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: XMwBg-IOj8JZaAaccIxQxsD1sd2DRNiS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NSBTYWx0ZWRfXxUmQYv3foZC7
 c8hJ0omBjzs+UgjyGDMYFevQXObeQTV3Q6zRCep+SAc8u83GwEqGHp0iIzeF16pebc9eUjBNP21
 jabCnES0mSkz71VV2XwrhUuQFPmrQ88=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 spamscore=0 priorityscore=1501 suspectscore=0
 bulkscore=0 impostorscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180065

On Tue, 2026-12-15 at 20:41 +0100, Volker Diels-Grabsch wrote:
[ ... ]

> @@ -80,22 +82,6 @@ module_param(user_decrypted_data, bool, 0);
>  MODULE_PARM_DESC(user_decrypted_data,
>  =09"Allow instantiation of encrypted keys using provided decrypted data"=
);
> =20
> -static int aes_get_sizes(void)
> -{
> -=09struct crypto_skcipher *tfm;
> -
> -=09tfm =3D crypto_alloc_skcipher(blkcipher_alg, 0, CRYPTO_ALG_ASYNC);
> -=09if (IS_ERR(tfm)) {
> -=09=09pr_err("encrypted_key: failed to alloc_cipher (%ld)\n",
> -=09=09       PTR_ERR(tfm));
> -=09=09return PTR_ERR(tfm);
> -=09}
> -=09ivsize =3D crypto_skcipher_ivsize(tfm);
> -=09blksize =3D crypto_skcipher_blocksize(tfm);
> -=09crypto_free_skcipher(tfm);
> -=09return 0;
> -}

Based on the discussion with Eric, although breakage is unlikely, we can ge=
t the
same result by setting ivsize and blksize on failure without breaking exist=
ing
systems that rely on loading the module early. Going forward, we can switch=
 to
the AES-CBC library once it's ready.

Something like (untested):
        tfm =3D crypto_alloc_skcipher(blkcipher_alg, 0, CRYPTO_ALG_ASYNC);
        if (IS_ERR(tfm)) {
-               pr_err("encrypted_key: failed to alloc_cipher (%ld)\n",
-                      PTR_ERR(tfm));
-               return PTR_ERR(tfm);
+               ivsize =3D AES_BLOCK_SIZE;
+               blksize =3D AES_BLOCK_SIZE;
+               return 0;
        }

thanks,

Mimi
