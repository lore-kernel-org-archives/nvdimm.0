Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303943;
	b=vHP20OQuhlFggGAO7E3AYZJjiXqRT3l4mni5GABH2AohAOWCf0hDfum2oLhbv7tlOyOV
	 /xkz/NvYvtAyc5gh4fRmp/7Ip7q04miNEXAs1R4NaNAJqz0npJdmnCFIazwDljEl+TvOy
	 Cnnkq7YvQQys9387ObGi9rnf7Bc3TWCE7XXbHgOefR6FfTI9Vy3diwAqdFamFFqV5+ZId
	 7vtYU+EJAOQMsQMok31X3n/scowTbHDTOdNjpTyYZ4Pg5qnVlf3pcTMJqz/l6pC4NViix
	 ctvQ+5kjRNtycvg6N3E1JNznk5yPyGmLyij7zqW28JUC+DEK1JMzVu/3K3FAGxlfLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VHCah0x++SvmH3v/c5e+C9aqcyIdcgR1r+DkxctvPw8=;
	b=lAXvVZwzQfrfy2pV7HSTxLhR22YSwYRQA/lp0jCTlnlw2uzwFyAnGaft1rD0P+1256Kq
	 XW7r2yUDIiO5kjAqFgcFmLda7DPpK893PvscQDp0mmL2JEvugaYS+2kcZvCCz6qeG/Qt8
	 Vy3OmAFNYQKqM/mRpTjyVXnQ9lrslDIgnS2DNoJlxVjoXZvNc0fL2ENd7o/5KLnydDNj0
	 qqWhZwf9Ec+xzu8IW8h1tzvjwERiaOe0X0Mt0focB8iw+xQNxF56Sg2/66qyTZpl/xH/y
	 PCF/OBQRiq+Ul0HOsHvgCpv7si1tH0LYoSpOlDeLKswLnXUctrVTAkawEZqvAiNh2wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am+j1+Rw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DD1606A31D;
	Tue, 15 Dec 2026 03:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am+j1+Rw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2363B1F01564;
	Tue, 15 Dec 2026 03:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303942;
	bh=VHCah0x++SvmH3v/c5e+C9aqcyIdcgR1r+DkxctvPw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Am+j1+RwZdMS1KYILD/xKhrMHAD83cZc6udZXPFwE0ODdOXbuRosqIUEn+sONrj3r
	 KtHTfAxeSyvQ8YzLVweAq4fcRgwpLLyvcd+saO5EU94R3W+Zkv4n4Ud47VTBBgDIx8
	 WiGlzhTOq0JDuq1t2VVETJYZ1BfPPveY+4JazH5tnPx77X6M1Q1uYLxZwi2DRhMmvG
	 0NMW8dSzFor/y4uk9VbKjxKnRbUQ/RD60jU25qPoi+V5lqaotLgAIUP/Xpw1vfisWk
	 fVYRtZKYqbmvGLZDv3G0MpDwDQFaVUKB0MtFghrVNIBZEcA6ZMBcyZGLkZ9mI6n4Ay
	 EVC1rh9kroyVA==
Message-ID: <sashiko-outbox-269888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] virtio_pmem: add VIRTIO_PMEM_F_DISCARD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>, djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261214030448.2826328-5-souravpanda@google.com>
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-5-souravpanda@google.com>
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
Date: Tue, 15 Dec 2026 03:05:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] virtio_pmem: direct GFP_NOIO allocation in virtio_pmem_discard()
--

commit fee4db29d1a67c19d11f140c375d37b6e073cc20
Author: Sourav Panda <souravpanda@google.com>

virtio_pmem: add VIRTIO_PMEM_F_DISCARD

This commit adds the VIRTIO_PMEM_F_DISCARD feature and a
virtio_pmem_discard() callback to release backing store for physical ranges
in a virtio-pmem region.

> diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
> index b99679611f5c8..1b13d68f2ca0c 100644
> --- a/drivers/nvdimm/nd_virtio.c
> +++ b/drivers/nvdimm/nd_virtio.c

[ ... ]

> @@ -282,6 +298,67 @@ static int virtio_pmem_flush(struct nd_region *nd_re=
gion)

[ ... ]

> +int virtio_pmem_discard(struct nd_region *nd_region, const struct range =
*ranges,
> +			unsigned int nr)
> +{
> +	struct virtio_device *vdev =3D nd_region->provider_data;
> +	struct virtio_pmem *vpmem =3D vdev->priv;
> +	struct virtio_pmem_discard_request *vreq;
> +	unsigned int i, chunk;
> +	u32 status;
> +	int err;
> +
> +	for (; nr; ranges +=3D chunk, nr -=3D chunk) {
> +		chunk =3D min(nr, vpmem->max_discard_extents);
> +		vreq =3D kzalloc(struct_size(vreq, dreq.extents, chunk),
> +			       GFP_NOIO);

[Severity: Low]
Can this use GFP_KERNEL instead of passing GFP_NOIO directly?

Scoped memalloc_noio_save() and memalloc_noio_restore() are preferred over
direct GFP_NOIO flags, as used in drivers/nvdimm/bus.c.  If no-IO reclaim
is needed here, wrapping that scope lets kzalloc() use GFP_KERNEL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.2826=
328-1-souravpanda@google.com?part=3D4
