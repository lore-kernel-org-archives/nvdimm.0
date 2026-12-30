Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659675;
	b=UpQif/+5p3nE20DRCr8bVTHqOBgMQWItVIc4VvbaGzooplEb80aqhc+XAsoeuZlBZHij
	 GO500tzlEGMttW6JlA/E+ka4+2nXbffUeTOvb3CDjmWedx7ZzBveYc43OMg2sq5kQvVJv
	 l0Jho+hbSlrPfkD64fMaEAwgcPqn7clJILx+Qj8Ifxl0wTMYDnxq0T4dCOPGkilcInhF3
	 9GHX5FlX2sDF8FJIo0JQ9Kf5fkbl+wXXk4NmzaZtlyqmtgjMqDSnl3B3sPDSVAcIH61td
	 CDSU/W/zawakmmqDEdi5RmhtSWeShUgC1pQV7zK8pShztS7v8w7ZBD9wiHYquPTCzzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659675;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rJr2YaztvUWnvMHTyl/mTx3035oOCWTz0NyqzLPwO6o=;
	b=YqMK4H9GXhnGoDK9VgfUbKz1k80PeODo3J8Y7Y+r2SgYFMqEjP58IZv+9S8FPvhPXdkd
	 f2j7ZFQJECoWazR8swSxLJwGwf8RQGZaXu3rWcg7diMcIXfSPrV2SGykZXw2e3uzbKJV9
	 rvOWBln/8O9+e9/xebFKni0ca9pUfYgciCZ24Lyo97XPUoYWHVK5aUK9vcef1d5tLq5qf
	 gnrxHST2F374/GfHuKA9GMZ1cGljy/5ovKahUAPH9IAhDhtLIAivfeJJP9tafU65BjT6Q
	 gDaQDZ6CGzQvUP9vHwdZ0C1k557P7KJyQ8ihMhaAZzCjTK3fmXn8d3GwTJPhxqBIZVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3mdifAj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE727606A68A;
	Wed, 30 Dec 2026 19:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3mdifAj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37A171F000DC;
	Wed, 30 Dec 2026 19:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659674;
	bh=rJr2YaztvUWnvMHTyl/mTx3035oOCWTz0NyqzLPwO6o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=a3mdifAj9Q/EmJM03EEB6seEkIZzi/R8WcsKmiR1Kl0vdEQULQi13yOK7wLpweP3B
	 iTKLk/j+eRkWezLsl8L9xf0DeVw4u95J/fW9NGDQhV3420eeMacSK5PyFsQR8dPaH6
	 /AuAqBetXF6MwwYMDLUnxvNdr3dUD3Gzz5NJM63qZQSXoWoPizofVXT6p1evYFBpv/
	 CzgjZDSi6Wyv0iOgLGqBMwfOe0FIKSRoSpPgpDMwoC/MImHY/3AsY/Hxr05u+I14j1
	 +xCRn2jv+wbXSwJrqs48NRKIepf9bAk2MA0ZeCaHA+art/MJiynSqq88Yhg8QmyqBk
	 586a/QZHpJ/RA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id BDCBC198003A;
	Wed, 30 Dec 2026 14:41:10 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-01.internal (MEProxy); Wed, 30 Dec 2026 14:41:10 -0500
X-ME-Sender: <xms:Vl41axWFSdXLr8FQuW-HZM0LJS2W2PRG0KSJ0UO3qonTY8bPBCeqNg>
    <xme:Vl41a9IxctEKNqzmkaWPU6ufH2yIHdfCIw7uKtKQP02BXt5xaAlLlZcl7p_hAeify
    DztniNLUjnZJj_VoJUohr_8m-E-a_Bmlxxpql-V733q6EwVh_ucGfVp>
X-ME-Received: <xmr:Vl41a0osyQQtHRFEfDpSuVFY78dgiGcqXcyWJBci2RuqEIDTanXcmk6dO4ICackG0uw>
X-ME-Proxy-Cause: dmFkZTEo+FDubNu8a9+HvIERA1wLU0ZMqpO/pV4xpvcLqNAj7r4fHpRCuJmkIzrGKvIpMK
    HEl9FicqrpgtT5bot8bQDslVxiy9bYiSnwf9fA+3G81ImT5sS0aZqcwCTrkguJ0Pjwyx+3
    Kr2DqTmUkKVYlUmDaSqrrGi0T/q7bQ33GW5wNcBfb4s1wyd/Ww3vFTSVw8g5FHW/e6iUek
    uLeiRWhpiUEquCJAMJJd/oWKPr9YhlF72MunLwNbTlEuc6TCPXVxOy5c7N+7scWlGORNzM
    NF2HIpnzet4isQIy9MHfjyd54ScVryr6iVOOtZ97vlomuqEHPUf5RemPaQqqJAm7K4axRb
    Zs9tD6sQ03sJPAZ967E8BgLyST0QNeNoiQo5OSfB6987/K9rthDn83qb8FlkYU7D5Z6PUU
    U+01RVjfxn5vNvlXorxxWwdmy1vUx1QcCcFui3a+3yU7//DsRT0r8EDNqlWfLOSCQUxT+J
    AyJS74MU06NLR8MuSOXjEd/mx9njyGfvDURt3R4Tma2zzfi3t5NJYUdJEq+bH9tq1sN8T0
    ysKWm2rjVxUFF1RwDmSfGfeTx7GO5JFCj5gMuVHyhf60aT1MfsEtBbuE+hKb+6Rr8cCLsN
    S4ynWwOcEZfW4j1y2nn0mV4Sumymbz6Vbxd6Y6pmgyHgmy+1BGzGfU1OSNoA
X-ME-Proxy: <xmx:Vl41a8uafheKiZC8zS4YmUNvQOh92xzlifbPzoOIgsBw1lHkYVi3qA>
    <xmx:Vl41a3VQ8_UtDN2FCbg5PuxfjziBA2gWFuk4-4aL3VTp9Mw3MLtqow>
    <xmx:Vl41aw3Uk6AbR69X6YDohBJO9_DFzexjJ7SEPg2BRuFAJ-mgw_ZxgA>
    <xmx:Vl41awdVg4zO8iZeecM1R-Qo2QECnx9sQvneE_IZVuHF9U3UHVQKvA>
    <xmx:Vl41a1WA5xmbqVwyDtLhEto_LJ9ZYO71EPG22iMVcu7ZXGstx_Njr6dK>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 14:41:04 -0500 (EST)
Message-ID: <859eeef0-7818-4ff2-aa54-27940858897a@kernel.org>
Date: Wed, 30 Dec 2026 20:41:03 +0100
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
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
 brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
 alison.schofield@intel.com, iweiny@kernel.org, mst@redhat.com,
 jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com,
 jgross@suse.com, sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
 baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
 robin.murphy@arm.com, driver-core@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-spi@vger.kernel.org, linux-gpio@vger.kernel.org,
 nvdimm@lists.linux.dev, kvm@vger.kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, xen-devel@lists.xenproject.org, iommu@lists.linux.dev
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org> <azGentFhSLAJfC2u@monoceros>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <azGentFhSLAJfC2u@monoceros>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/28/26 12:28 AM, Uwe Kleine-König wrote:
> I didn't review the individual drivers in detail, but on a quick glance
> they all seem reasonable. I wonder how you found those.

Thanks for taking a look!

I found the SPI one while preparing the PR summary. When I wrote "preserve
overrides for spidev", I remembered SPI's new_device() sysfs interface, got
curious, looked it up and found the issue.

For the others, I mostly dug through the git history and documentation (e.g.
Documentation/ABI/testing/sysfs-bus-vdpa is very explicit about how
driver_override is used for this bus) and then asked my clanker to look for
similar cases.

> Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
