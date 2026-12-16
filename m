Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440302;
	b=r5vGTQ4WDn/U7s++tZz5kUwfBvS2LQQT27GCPqaov7YpOQWbWLr7xke7aSdTvrLqHA1c
	 3lgFhkap0sjxPfn54llXpxMr+wK4dyzLjUs+xEzSTCnzSOenxPO2PbVVJ6Ow5oWUXBVU8
	 mP83IGvQPkug7B4oc5dR/GNjK7hyuOZwLJ1DA0LHwxeadgvPgbGkyfBGUugBHN0Wx5Wkm
	 hcvgraie0b1xuo97EuqDP05BSc0h95jkgJiP/Wgu2gl+kWCe60pB6EaV3/F01hEmgpiMi
	 UDa4p0Lwp/JmTbPr8vup2I8CEYZsY4bFm44K1/+LwGjzUfuquCvt+zySmKZe0XstqMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AdEzq5z8DcwRZCkgqTOFZLQHLDExG8iQu0HZjffWPiI=;
	b=EtK4Pat1S/1+JY5auvX8gAf3/jWhALb2YegSmc4U2ia36VrVktD2cvtIVBykrl8F2t7z
	 70X2XaRvZ6KFVMRJOXhCorEaQgICgc1T3qkK+r50KHlohc6cZ2U709t+B4n86sAzAqQpo
	 kSbzUBDfrqOMdk4k9jQAqR5yKOuVBoXACFXdeCzqfE9tSBXaTO26E6Nm3p1nSZMDmVll3
	 aDG3pnfoA2TMde3jJiramzXuFkmXER3IDrcujaqENAEwlHt61lzWX4/UdFelwl8T1zmoJ
	 5jFP647TauH3VH8eek5ICyv6fRWNTZg3LXI85GqZOygFdKSmsQiBJd1IxxOQSy1TPOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JQtcUiLy;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAEF606A320
	for <nvdimm@lists.linux.dev>; Wed, 16 Dec 2026 16:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AAEF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JQtcUiLy
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0CfB2450430;
	Wed, 16 Dec 2026 16:58:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=AdEzq5
	z8DcwRZCkgqTOFZLQHLDExG8iQu0HZjffWPiI=; b=JQtcUiLyF6wGM/RfTNkRGd
	Al25Qzfkoh7RqY8+6znmAN/yh+oR8Ipmp2/jBsX4ZBnU4Im9TB3T/xrSuds/EY6v
	3HahNLtqSqczCUV+ZMLAiURuHaqKgz0JKTBSkKsZVpzhkyDzP1MBGbzG9lo45ELK
	PgWD4xnUNPbt4WteydXZoEvZ+ePYlVTsP1w7lHs7WF3JC7JslRDI5zAGGyyuH40E
	nHtyBzH/i8WIj52icIrPzYyl9fCLcQA5kyItLeZLR+luIunctQaj3EczbbRz+k92
	Z7dW9YgHW+HncpuOKMThON31/MoVqUyKcdBTlIzvwxfYSpVtpSAW/gRjQJyjkifg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyempuw9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:58:10 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnRUg1210229;
	Wed, 16 Dec 2026 16:58:09 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h757b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:58:09 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGvFQY20120146
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:57:15 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5ADA75803F;
	Wed, 16 Dec 2026 16:58:09 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DBA385804E;
	Wed, 16 Dec 2026 16:58:07 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.182.28])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:58:07 +0000 (GMT)
Message-ID: <7e091cac789b1d580e0eb938eb534be8334f77f4.camel@linux.ibm.com>
Subject: Re: [PATCH v2] KEYS: encrypted: Don't fail module init if cbc(aes)
 is unavailable
From: Mimi Zohar <zohar@linux.ibm.com>
To: Jarkko Sakkinen <jarkko@kernel.org>, Eric Biggers <ebiggers@kernel.org>
Cc: Volker Diels-Grabsch <v@njh.eu>, David Howells <dhowells@redhat.com>,
        Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
        "Serge
 E. Hallyn" <serge@hallyn.com>, Dan Williams <djbw@kernel.org>,
        keyrings@vger.kernel.org, linux-integrity@vger.kernel.org,
        linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
        nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <ayGvDIXL4yrTgF5U@kernel.org>
References: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
	 <20261215201803.GC3183571@google.com> <ayGvDIXL4yrTgF5U@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 11:58:07 -0500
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX9UZzo7LvUeim
 tXuC4G60GBPL3H9KDpuGzS9BHf0Kk+02n5EiumdFwLJJLF/FINOvZL0O6GUguFXi8pGU4y6BIzD
 7/hV5O2sdTY3pMPuurXxaGQPF6GXB4o=
X-Proofpoint-GUID: aamsIzR2spzHEFbCW4H0_uyCsavwMSW2
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b22c322 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=u84Wb7T5AAAA:8 a=cQVfS0yGuP-iQ5OmpQAA:9 a=QEXdDO2ut3YA:10
 a=L62OA_sAz82ppCqywfiC:22
X-Proofpoint-ORIG-GUID: aamsIzR2spzHEFbCW4H0_uyCsavwMSW2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX3X17dZAZRkiO
 rj2xpYscP+3MhSU1t+YAOCS4I3pLjUYWrGnoFDYOR90/VzY1RakL42oO8rBVRDcy3hjzjsqkJwY
 NQCormGjx64FyDcH7Zvc9K3oTgGLYxz+D+OMw/i3qE0CNyTivZuvbG3CU/iiDi10PRby2AyLCWd
 XS8Cic/9ss03FYrfsUxngjgG9qVWfDpyOMlLZ97MxMvm4zwUXdPXsoEOymwqhrw+IOHs+mLPfAX
 OHWctfYMG+HfFf2eVivFzgjmfXRABVR8w0y3CH7MhjtWcRcbCI4VAVkjggbFCMeruF7Y665Pqfn
 TYJUaNsOe07J09EpiCGawUQcMtoRC22p4WuM0qpz5wGfIWUaGB2++HiC/CogKgXtGd7L6nbn11M
 sOyVyRDab7u1/Hb23p8uk8tkymWkBU3FiiAH4Xt1EgHgmQENsj1sCUtEUtRKHLNFDXQ/SoU1juF
 5Fyg6EBD/jPdwNkfzKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1011 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

On Tue, 2026-12-15 at 23:20 +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 15, 2026 at 08:18:03PM +0000, Eric Biggers wrote:
> > On Tue, Dec 15, 2026 at 08:41:44PM +0100, Volker Diels-Grabsch wrote:
> > > init_encrypted() allocates "cbc(aes)" only to read its IV size and
> > > block size, and fails the module init if the cipher cannot be
> > > instantiated at that moment. That is the case where the modules
> > > providing it are neither loaded nor loadable through request_module()=
,
> > > as in an initramfs or VM image whose module set was computed from
> > > modules.dep: encrypted-keys has no symbol dependency on them.
> > >=20
> > >   (with CONFIG_CRYPTO_AES=3Dm on >=3D v7.3)
> > >   (with CONFIG_CRYPTO_CBC=3Dm on < v7.3)
> > >=20
> > >   # echo /bin/false > /proc/sys/kernel/modprobe
> > >   # modprobe encrypted-keys
> > >=20
> > >   trusted_key: encrypted_key: failed to alloc_cipher (-2)
> > >=20
> > > With NVDIMM_KEYS enabled, libnvdimm needs key_type_encrypted, so it
> > > cannot be loaded either, nor can nd_pmem, nd_btt and virtio_pmem. A
> > > pmem device is then unusable although no encrypted key is involved:
> > >=20
> > >   libnvdimm: Unknown symbol key_type_encrypted (err -2)
> > >=20
> > > This was found on a 6.18 VM whose initramfs lacked cbc.ko.
> > >=20
> > > Both sizes are AES_BLOCK_SIZE for "cbc(aes)", and encrypted.c already
> > > relies on that for its IV buffers and padding. Use the constant and
> > > drop the allocation, so that the module can always be loaded. The
> > > cipher is still allocated whenever a key is encrypted or decrypted. I=
f
> > > it is unavailable then, only that operation fails, with:
> > >=20
> > >   trusted_key: encrypted_key: failed to load cbc(aes) transform (-2)
> > >=20
> > > Tested in QEMU (x86_64) on v7.4-rc7 and v6.18.68 with CRYPTO_CBC=3Dm =
and
> > > with CRYPTO_AES and CRYPTO_ECB built in or modular. In the
> > > configurations named above, the commands fail without this patch. Wit=
h
> > > it, encrypted-keys, libnvdimm, nd_pmem, nd_btt and virtio_pmem load
> > > with insmod in modules.dep order and no modprobe. Key blobs written b=
y
> > > an unpatched kernel load on a patched one and the other way round.
> > >=20
> > > Not tested on real hardware or on other architectures.
> > >=20
> > > Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Volker Diels-Grabsch <v@njh.eu>
> >=20
> > Reviewed-by: Eric Biggers <ebiggers@kernel.org>
>=20
> Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

With this patch, encrypted-keys can load even when "cbc(aes)" isn't availab=
le at
init time, and cipher allocation happens later when encrypting or decryptin=
g a
key. However, if a system loads encrypted-keys and then enables
kernel.modules_disabled=3D1 before those crypto modules are loaded (and the=
y
aren't built in), wouldn't "cbc(aes)" remain unloaded =E2=80=94 potentially=
 breaking
existing setups when an encrypted key is actually used?

thanks,

Mimi

>=20
