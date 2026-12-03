Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796285313;
	b=EvC2ieVqLRz4qzAkj/9Qq3NHM1OSLDNmJVhQOfDi2V4EbZF8ztT3whpA8yKlcSxD2AvK
	 Yy+sG8LA50agtQuTvlSGtUsVbw1t1H/pgn6sx43FBAh4XUxElw5ys4IcMOYrSG2xEOHWq
	 3TnCZdIqXOBEndq7dJzoC8tdSWT/9djB9JnZ0b57+bIV3LO+srAvLmeTtH7yZbKczxHL/
	 wBYsTQOyCirb+T4ECoMbdD3LhGd1TiMZxQ0gWHDTqWiyIh1M88hkhAdKHLwU/0PA4uj1h
	 yKD4e++Soi1WcadQBdouWrv6s3lGfVpbhFe3BV99/nCQ2rb6zP4B5/fMB2KKsj0tLQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Z2ZxNxKCXr/mVqNjswfBW0bjc36360TQxB4sSCOoQsM=;
	b=VKGK3dN3G7nj1B+IS5MaWEHAsWEYYobyFP6rXEfUu9p91FbzUKxJdNCoTzI13WKAJNN2
	 IUjI0znkD9VkKelKAZASBbbm08EcKBnlddjQC6kVscilB82jgPJogryJhFedXeR35xf/4
	 n+U++VBAeZ/88qfk0XCYp2gNDGTJbc2IB5pAr7qf5vZkduAXMZmk8X685VNCYIcKF4jgg
	 BDw2tPPAKN3smC+Hc6GTyc1K5sT57cYRr1UanoCa2s68YsNibpHs65WxgsFXj6AsapOul
	 GbfRGRBaZpQ0diPV0CY+fHJPtFv3mpJQ4cLUFEFHpKnvwcXLO9NHo89ANTvwTAbKd5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S7YFl+7v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC53606A335
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 08:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC53606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S7YFl+7v
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1a4443407so854745ad.3
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 00:08:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796285313; cv=none;
        d=google.com; s=arc-20260327;
        b=q0Fu/2wiKzZUEgT1zrOT2PB1kdCDichfLOAXykhz8FmaVfty8cF8TbHaKP88GUcNqv
         4sEyjYlCq4oISn/lsh4y++m9vZ0ZtU6KddRljqEdUST4jY7RuxMcY8m9cAqSLPF8VTZz
         jRWm22RJikHUHHtz4wlwHE918NfmkJ3EJmh6cO4Q0unwg1OT6+4BxyHVlauqBOmH8+r0
         3V9YBcP77AimUc4t29fUF7+1dl+hX9iitvjoQd80yEr3dYl68aDxKK2elnaoTBjWYhBa
         BUmI37Me512urPSB6cTsAw8rLqmhZwr1q33urFAJxq9fuOTm6UjsVQBtCQRAKcnai4LS
         6uMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z2ZxNxKCXr/mVqNjswfBW0bjc36360TQxB4sSCOoQsM=;
        fh=2HBtaqPKY6LE2YJ3WjgIJz1yaEVV1bPpg3kL9m2bXAA=;
        b=WlgTrGO+4AwVyKlLAmsobzM2Mm+p/pI4/q1Xqrwf7+C34R+JWCMF+itHlY49qRoQO/
         CwuMOFpUiTaB8snviBsKqK4XzELK+WNEdSbJk863Z9kDmk094ypRlaayxpRu8aCNITw9
         hyypblIvl9TZbNe352kjH2IRtM+8WI3g5atQOiL/a7izRwzPbH5O/nfAg8o+ohkMV+GO
         jDohnl+Ig3a3HI24/QeSBPj1ALGDU5zg3pmK5UQZfM7Op/fCJXUjPtoOvYIepSr9o0ay
         VtiAAMBPG636+MuNo8GTlbeXFh6o2EOpqVDYZxp734T62shziTIo5SlO5CvSBNDkuWFb
         HKTw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796285313; x=1796890113; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2ZxNxKCXr/mVqNjswfBW0bjc36360TQxB4sSCOoQsM=;
        b=S7YFl+7v4aST4C5pMZeDMPDcCgSGpQ+S2K5KFQrVRz3pnxO4xbniLqD5nW0KTxYfXM
         R55kyD0ROId19mtpq48FHSNrPVC5DZww04WXlroBsWeRTGVC20ciKOnCpHsCQieBU0eQ
         8yyS02FFzHD7Ne1G098i5rb6YHHnRk/PdMb1WKP97/PdqCAiDe3XV4uSsiGrOLcJetyY
         JIuw0CSCCYpLOd4s//3pI0ZLAw7Gat7RNQduHq6F5zyaP2Lr2SMDs4YNOd6K0ACpOntF
         AuWTjFgVthApmVjo4JL1oKDjROY9b8sariNsO7o7MyUpEknaSth5DKozjO3vjvUuOR5x
         6rIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285313; x=1796890113;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z2ZxNxKCXr/mVqNjswfBW0bjc36360TQxB4sSCOoQsM=;
        b=EnP+nFcNjhi/YkOiFDhtOZ1FfZMPW/kd2xMuEFgr0SLpPauRMpWwvhZ8Q873sbN/ww
         WYOpAKl9Mv7ec/JG7j4vnzUq9Ip9/dzzHQpilcf2Ox/DYBM19pK/hvnZmBciPNrtEqcG
         yJZ8egfEs7n43HSgZXktbTZhBK8ueFLrpQHktNHuGzrjKqosRJpz1mVDr2OPqHsJq3/F
         okpAG9+YoEE2b7JCtA821bqdHmmynPq3U18mXbAQIRcVd1UdIQgxgULgr/mLqNgbAozT
         VN9KZvmBXHgXN0Yz1Gh0qaHrLo+jsL8NPHZpmNU8xgIYuN4WRv0/3HjYmpogAysM4MLK
         1HhA==
X-Gm-Message-State: APuU4Z8rcNbVVzkA9Go+FPaECiA+2oNuQmVGgrA3E2/vXe8CAW7MAWSD
	6wPSZTYimjh4gUdGKqTIoVjD7MDYa+mGu0ciftjh/hnul7ZmZlcR2vxufjTi2/ToeOznBeGQhN8
	O6iUsEAUTaVblmuITJe58ibDjvndf+vQ=
X-Gm-Gg: AZFdTZdSIfaao+vtnsrZO5zcDIL00/7pgcfui1F3laGMMwOJHZvRZGwmV/G7gntbBn9
	OHRDsA3pFnzH4zdX9VRVQl4o3lZ0JYqkhB/pwPAo8lBShNu+CQYSCCbE3YSdoRouFImnK0b2320
	90c5/JQ5Xg4QTeI7lRI4JEiRZUyoNtwqe4pwrfMua/56q52SBt+0vVqC6ViQS+fCL/bzshwUPLV
	+rRrZsRk7/2+JwUMf4+rn+8C5jtsVC32SGk5UDyP7VQ6js/upfxrHrAgPxbEinZZ1MuLxCmVonS
	2QkvmtqCX+QzmBVNhtmjH+/sg/fSJbg6eN84jNCLGW3KBhv8VI4dmUrqXi7sm8ValplTqN2asxh
	HladE1Iaj4KtRaV+JOAD9tcetDD1cxJuyLcXZHw==
X-Received: by 2002:a17:902:cec4:b0:2df:8382:918b with SMTP id
 d9443c01a7336-2f03edd6e5amr460269375ad.0.1796285312655; Thu, 03 Dec 2026
 00:08:32 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123024325.2321309-1-seven.yi.lee@gmail.com> <axDdPlR-tdbBPURK@aschofie-mobl2.lan>
In-Reply-To: <axDdPlR-tdbBPURK@aschofie-mobl2.lan>
From: Yee Li <seven.yi.lee@gmail.com>
Date: Thu, 3 Dec 2026 16:07:56 +0800
X-Gm-Features: Aa3M54pEwqc4-MzP3Z4QfjYclY_dkjBPEQCHYAkAvnk6yFFVnpd0KQ0PgJX84_k
Message-ID: <CALX8JfR2cBZtMyX=KJ28mX0r6u2LLUrsiC6xzfNVgAy6811Cyw@mail.gmail.com>
Subject: Re: [ndctl PATCH] cxl/filter: reject trailing characters in identifiers
To: Alison Schofield <alison.schofield@intel.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alison,

Thanks for the review. I'll send v2 shortly with the mixed
comma/space list handling fixed and the test details you asked for.

Thanks,
Yeeli
