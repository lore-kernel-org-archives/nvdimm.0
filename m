Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061116;
	b=5kKXbCOUo6fDMcJKcBZYlWoc8HJk8NsVI9mm9wl5PIRSS8BS+sIBuLxmx154q34Hy4pU
	 gwIFQkOhH/J6l+izms+MNMd9hMFyzvC9kIC240TdST3I2JB1hls6z5qrUz+iAzti+b2hd
	 QGSkkIwDit1DESV24UPicIDVZ/UwfEzGnSiu9gxo+zLqYuy8AQTaRC8LVkyjjHFmt3Pr2
	 Z8tXlO6NaVU+JY4XzxILo8Z/yBs+IGzaayaDgDbLIuqWIGePDwoi6ueuFJtCw+33CinCd
	 TrFr01Ka7Uqj23xa1QDfRc3MqiO+fWcQY/9SrepX/udBe/m1+XsWoSNZwyRPEiZgXBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061116;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=pCgU5VAqTiPv3tUIXZ+H+VrkVOHt8gXRjkUkdvgUQ+U=;
	b=QEOoSKe0Wjuh0hoNLHy4Amxb8CIA/kwvN4+i7jDrCh4FVtNZ8U2l13fZKvFaVZxlBqXl
	 O1l2Xzi+2bNEDaWo+aGY5DPlVUjsJIbN9glYmCNxitABbLIcKRXVj4OPEDFYFYM3q5NoQ
	 zgd6OcyNIMtO2y0Wv0sfi7n13vqtnFaPEuhQkEfMGXVSaZlsR7L5zomDVS7+wIsB1SnfO
	 /dfTcea6DkX1G9+xJ+e2jncPQWwiMnZnmyFTKaWRuFMrseHcphku8pQ5l0MXfGMVcTwaU
	 +RqBLgqrY0t/r/5K+eDF5q32RadHViJBlmrqyh+YOHTkrlZ02WDHUe9asj4TEf5KQsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OQ8+O/AZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCE7606A31A;
	Wed, 23 Dec 2026 21:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ8+O/AZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C211F000D9;
	Wed, 23 Dec 2026 21:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798061116;
	bh=pCgU5VAqTiPv3tUIXZ+H+VrkVOHt8gXRjkUkdvgUQ+U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OQ8+O/AZrcwlzqQTaWcnha6wQnXyQsizQ5HJXZhyqUdknDzJrpG93wrwxbzn5LPuu
	 HePdcRhDH3vVQh1pCX2jYLwUCOVS9I40qTBSuWxkzPLh4DgVgJsRR1nA2VVg+Co2UC
	 hJVNFsXwUBaygYXVMrkp8BTDwBFDIoc9Al9Vs7Ng50T3nUm7QYFrAIoInCYExf7/dj
	 aiAfA0yLYe4voIS9mHiO9WrH4sv3GquavtNFEqZLErBUPMj+Lhu1cb8U0Ho6RpuukE
	 rcB3JFlD9xzK2dbsRzyViiohZYLDNx/l9PFIwbdN/BVF535h+qCWLUsxzTWowKNNzy
	 7y9yTa6r3UDNw==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 05F9F3C1C290; Wed, 23 Dec 2026 21:25:14 +0000 (GMT)
Date: Wed, 23 Dec 2026 21:25:13 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org,
	vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, mst@redhat.com,
	jasowangio@gmail.com, eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org,
	oleksandr_tyshchenko@epam.com, baohua@kernel.org,
	xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/10] spi: Fix driver matching for devices created via
 new_device
Message-ID: <ae7bf2fb-393b-4f87-8aa9-ce8ef20d4414@sirena.org.uk>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-11-dakr@kernel.org>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7+3q7n6qoHbFIFD9"
Content-Disposition: inline
In-Reply-To: <20261220231616.2142382-11-dakr@kernel.org>
X-Cookie: Phasers locked on target, Captain.


--7+3q7n6qoHbFIFD9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 12:15:54AM +0100, Danilo Krummrich wrote:
> Commit e0db3f62dbe6 ("spi: add new_device/delete_device sysfs interface")
> set both modalias and driver_override to the supplied driver name. This
> lets drivers like spidev bind even though their SPI ID table omits their
> own name.

Reviewed-by: Mark Brown <broonie@kernel.org>

--7+3q7n6qoHbFIFD9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayw8OQAKCRAv73Ows9A4
iY+OAQCC2vm2qBN03+3rm6gCKTRuFxoUPDiL5VpGxdBLKDr34wEA6Z/z/95WlB9D
1UJU9WrakMMF3OEBkgjDGGN7wWA2KAs=
=jVtL
-----END PGP SIGNATURE-----

--7+3q7n6qoHbFIFD9--
