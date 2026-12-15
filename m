Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303941;
	b=029g6bq4wZCT9+szQqMKQIRH2eKwscobdkotz6kUkVFi9UoHamyW0vUVxs2g+30fVcyE
	 B4XUGA9Ep5F2cXKjoKjb9qMiFj48LvYcNw0x9PiLDiVhMhe6m+NPXHFFNBtr+W5PqWhuz
	 c1AalAt6gxrIjmM/Ge3Vw8TGfL7R2++gCzmyy0VdbN5PRh9TjjeEAFv5jOkR5ZSvtZrTR
	 HSkpOutFfNd3aiOiQVfDEnOea8FOb/LCs7OJ1S0CXRFxqPg/cvbTQcyjWNvTveQa4w9wL
	 G5mImRsb/uxhnuhyRGCuxR8g7RhQ581SyKxwQc2t9TqBG1YpzocAsLM3/+/Rg8o0V8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Zd2Xpv93vKukCrtAx08YCR9lraHDqh9s9nBK8od4Qc=;
	b=LiSCAdejDm2Snie4JkQYy6zuKZ/uIe2z0p3CQG38213cyWEKWarGqSTpiGlJJ9CMScbv
	 suhs/7HPT0XijDNokW/BmfQzZ34hGaLTyM5fRz3qKh4K8a7pWLjvgeEiT6Smq5TRXYLvJ
	 Beo4c62rmNbsNE1gFTPHIZkVoFaCAvnuJiijMnSGPFLHxccFl0LwByU8aGNVSdyU8AP9E
	 6KY/uhAomGuM9oIr+sbKq3kf9vweRlktfO2MSunBTkoTRX+5zWf4GZ9d0mLJ3OPdUpfmX
	 sXctGJM/FTvK3Hh7lQWub9EikZzj9JCk+38U+iaPNO388+trGMzFGpacaKh7EEgE/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDSvhfrU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB075606A31D;
	Tue, 15 Dec 2026 03:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDSvhfrU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D99A91F01564;
	Tue, 15 Dec 2026 03:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303941;
	bh=/Zd2Xpv93vKukCrtAx08YCR9lraHDqh9s9nBK8od4Qc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZDSvhfrUGABeZUPJiK6MBix50Sd/1prZEWdHqaHpvWigFFh9A0dK7q/UHrbMrSUOl
	 cWvdDkzoWktMHGc9NX0sk+76fAvddmvLcW8KXwosFjEcMFS0Rg4Zj763jJD3j+QQPM
	 nFLs8hB44FRGNGstU5nFML+esmLe6z7uUyq0st3qU0ZRQvXPqy9oIeDtKLbVdFF5/5
	 /LJIR50FwUFuehVmHhOiBKbN/Q8HLQwl0Tf9Jn3lKPfNKswP5HnSBkfxh++YkHd8Ku
	 wighbVgkNjAz4/XNKifFUW1g1joiI8m+zWS7HmPXSILpPQTWdd+dSFO+droy9QSvps
	 kILJJ567kuG/A==
Message-ID: <sashiko-outbox-269886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] libnvdimm: add a discard operation to nd_region
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>, djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261214030448.2826328-3-souravpanda@google.com>
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-3-souravpanda@google.com>
Content-Type: text/plain; charset=utf-8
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
Date: Tue, 15 Dec 2026 03:05:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libnvdimm: unlocked data race and TOCTOU on nd_region->ro in
  nvdimm_discard()
--

commit daa9f2828153e1920f49ccd3e19d91e2d21b10d7
Author: Sourav Panda <souravpanda@google.com>

libnvdimm: add a discard operation to nd_region

This commit adds a discard callback and discard_granularity field to
nd_region_desc and nd_region, along with the nvdimm_discard() helper to
validate ranges and invoke the provider's discard callback.

> diff --git a/drivers/nvdimm/region_devs.c b/drivers/nvdimm/region_devs.c
> index 09842ca681107..f248f1f61010a 100644
> --- a/drivers/nvdimm/region_devs.c
> +++ b/drivers/nvdimm/region_devs.c

[ ... ]

> @@ -1173,6 +1178,46 @@ int nvdimm_has_flush(struct nd_region *nd_region)

[ ... ]

> +int nvdimm_discard(struct nd_region *nd_region, const struct range *rang=
es,
> +		   unsigned int nr)
> +{
> +	struct range region =3D {
> +		.start =3D nd_region->ndr_start,
> +		.end =3D nd_region->ndr_start + nd_region->ndr_size - 1,
> +	};
> +	u64 gran =3D nd_region->discard_granularity;
> +	unsigned int i;
> +
> +	if (!nd_region->discard)
> +		return -EOPNOTSUPP;
> +	if (nd_region->ro)
> +		return -EPERM;
> +	if (!nr || nr > ND_DISCARD_MAX_RANGES || !nd_region->ndr_size)
> +		return -EINVAL;
> +	for (i =3D 0; i < nr; i++) {
> +		const struct range *r =3D &ranges[i];
> +
> +		if (r->start > r->end || !range_contains(&region, r) ||
> +		    !IS_ALIGNED(r->start - region.start, gran) ||
> +		    !IS_ALIGNED(range_len(r), gran))
> +			return -EINVAL;
> +	}
> +
> +	return nd_region->discard(nd_region, ranges, nr);

[Severity: Medium]
Can nvdimm_discard() race with read_only_store() and discard ranges on a
read-only region?

CPU0                                 CPU1
nvdimm_discard()
  if (nd_region->ro) /* 0 */
  ...
                                     read_only_store()
                                       nd_region->ro =3D 1
                                       device_for_each_child(...,
                                         revalidate_read_only)
                                       return len
  nd_region->discard(...)  <-- discards read-only region

read_only_store() updates nd_region->ro and notifies children without
synchronizing against active nvdimm_discard() calls.  Because
dax_pmem_driver does not implement a notify callback for
NVDIMM_REVALIDATE_REGION, nvdimm_discard() is the only read-only gate for
device-dax discards, so an in-flight discard can still zero backing storage
after sysfs marks the region read-only and returns success.

The plain unlocked load of nd_region->ro here and plain store in
read_only_store() are also a data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.2826=
328-1-souravpanda@google.com?part=3D2
