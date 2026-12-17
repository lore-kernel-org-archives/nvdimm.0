Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489316;
	b=238uP5DSpwn4XOVsOIyo4O5IO47HpeVeTuk7WW9E4eEiXM/Yo4f0jVHSFR438rRkRvDD
	 pUeZH7CZk+72NWOd0j3iJtwa7a5lo1IlBolJlW/YXMy17MyHz5lOql7yLBG+NOaZu4OJu
	 1xGom6gzwXtcLTUb/gyBFmoDkbMjduz/PMzVRuj4mDForzicM1vKY7YpurdlGmmvr2TVP
	 wYyNhwUuFmCjJE5evUwyEye8Ig+noAsUzpw4zjhAGi+DG/v9twd6CRc2DFtxe/JWxnBtc
	 GqqpYKvuCUgbmlRtYblBUVY7hLGtePM2ywdB99whXFnPU7d80K0NlJXM7rW40OBK5JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489316;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=u9nwdL4HxTo2QquakblGDJvqUCv5WPgnogdr6p9LAsM=;
	b=m9FpRE7HhlO8RJHHAP8uC+TGWlT7qchAddEV4s0SLHKp2Lu6dajfIAoIbZ0zM0WA4v1d
	 Od6BJfET5zyZVT/KLM9iYLABgwHocUT0xVX4/rI0kw207KuOkpCJqEudI9TAoZ9QRMEYf
	 153j/zMoURjt56mkaBdS2ZpGrMgFWDy5IlLkbTMslkTXrOaY9tPvI868rBhQX3nFPtdUv
	 aP/s2dO17GsOyG5DpTgRqjIMZAIDSZiadWsX75UKfBij+OTVKK3tp7O+ONrfnaX06vOFN
	 X/y0/00/mxFDQbTS58xEn/xiPSobJBkutOiFQyErSj53AIhugqrAnnM65kCjYHiH/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ddXKRF18;
	arc=none smtp.remote-ip=95.215.58.105
Received: from mta1.migadu.com (out-105.mta1.migadu.com [95.215.58.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EAD606A320
	for <nvdimm@lists.linux.dev>; Thu, 17 Dec 2026 06:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EAD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ddXKRF18
X-Envelope-To: nvdimm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=u9nwdL4HxTo2QquakblGDJvqUCv5WPgnogdr6p9LAsM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797489313; v=1; x=1798094113;
 b=ddXKRF18o/6arP0PyW7xWqRVpOObJP0nySc98LQrl3+q4bc/EJJ3OPM08UM6gwYPyUdjMjJ+
 vlP2JwJ1yEbaEh4wsWGFilK2vA4OxDQyB1/5xtZp+BbIg2rOP5rn3TrJk3a6qK68LiNuz45/kYX
 Yx1Er5qv/g6OUlvM9TAr33Co=
X-Envelope-To: nvdimm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id e951989d497cf85f;
	Thu, 17 Dec 2026 06:35:12 +0000
X-Mizu-Trace-ID: e951989d497cf85f
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/3] dax/bus: fix device name leak in
 __devm_create_dev_dax() error paths
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
Date: Thu, 17 Dec 2026 14:34:58 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 nvdimm@lists.linux.dev,
 linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D3CEC3AF-C5D9-422A-9952-768D03817352@linux.dev>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 13, 2026, at 23:07, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> __devm_create_dev_dax() calls device_initialize() and dev_set_name()
> before it allocates the initial range, the pgmap copy and the =
dax_device.
> When one of those three steps fails, the err_range, err_pgmap and
> err_alloc_dax exits free the dev_dax with kfree(). The name that
> dev_set_name() allocated belongs to the embedded kobject and is only
> freed when the last reference is dropped with put_device(), so it is
> leaked.
>=20
> While at it, let's improve the error handling and route every failure =
to
> err_put, after the device_initialize() is called.
>=20
> Fixes: c2f3011ee697 ("device-dax: add an allocation interface for =
device-dax instances")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

