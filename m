Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414135;
	b=pEdXt1+mfYpSzTr28Aas6aTh5pJN1LmsxT+qQmQjpsRBW9AXWa1DXmqFlx83yAgQ0IPf
	 MlrlEC5MKYRwrymqgqm39NbydVpqES/JUwMHYprmU2kox3DLdtfH2KWwVbsn/MameYp6F
	 QVik5w2x18HEbIF7M+znp/9rXG9SPfbYKYYwc05Pv1pHmGG2lSV44TQEN0NCSjsPWu0v8
	 WxaY6ySXdfvKLxrg2H+xXZ3tmnWxRA5NOyNFj1YEtez7uo9Kr1kkYqeaq+K77wfWbamDs
	 vJREdryVcl9Q6ywdoCOSOPZArPj2lAqjJOJiR9MQD1iFmlkVco/P7MXgURTI54h8WLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
	b=lJtTVJRJ7QZOjpqZTAU44N3PWe6gSRsBz13go/WIJWUUffP6fCef/Gt4LE/RvDW0a0b/
	 Pw21Te/1scHw4nj0Gpwa/XzL3remcqSzh049+gWwjzZ0QeObc2PCEm+7kaXN4Vwzhj+qg
	 jrdG4n1nTse26w39xJaDllorQzWt7rDKNfo4BqSU58JDGfotusFWKPprWP/r8yz1hYHl4
	 Y54VPl5UGOIi4ouZ+BeFlFTzVh0DCwEZkEdRDX5W+oAMcoAC2VvApEqGdTRTQgmHmsmM/
	 cPmOJHyacYcwFWHmJ7wPTfGRhhBQVeURVc8gmwd0E7oy3LNPC7ZMlpZWW3cMVH7sfdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pBk6jTx0;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F795606A31F
	for <nvdimm@lists.linux.dev>; Sun, 27 Dec 2026 23:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F795606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pBk6jTx0
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4415840f8f.1
        for <nvdimm@lists.linux.dev>; Sun, 27 Dec 2026 15:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798414132; x=1799018932; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=pBk6jTx08oy5TDtUtRn87q6b5gncU8a7FpqWog+3N2hPM18jqeUsNTu5MuWONdkySY
         Cm96r4ft7FJ5VH4r17568YTm0FfL71wDtMgx3Z6iIN9Xfg9ExTDNcUf9PW1HyGUhhLCT
         vMyGXm+mwVC747ZHQImksdXPCC0cNCf9+MplkG4MyIJdRXDRxqoLjXwr/cg+5YZu3m0+
         mWxmRC+ZTpOqG0/yMSof4KQ/F3Ovo3UQxs44fRt1GV5/lR2PweItg4iNuDEy1BK0U7Ru
         gL+uDTIgb1LtHHi6A5PkuD+FnfQ5RcsJWhVWctCv3Dj6lR4HQq8Zte6GZapuP6Q5BlcV
         +faA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414132; x=1799018932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=UPWdyD44H8siGw3j93ERh5AkXuh1jbKU6iWoFCQ9aE/MrnOnhJmU3fHn29v+pQYzzp
         QchshIvhtWWAELkVY0SNwmPSMgetpNw+DteuDVsU47o95H3glATcNtYfbTyfwVIKh0Fx
         O3A7JRVtq6/HiJME+5LIWcgqAodb48wXvgfxycau356TOBsVN68GiTHHW+LE3Orvk6pG
         +D1dZwlXvNbNk0ekmQaARi1BpD2Exi3zkBIWR7mf7cUnhyhyAySfsdM60VeK+xTuGTre
         IaqO0pfMUbk+4aAWz5g4e6JwC0zz3s8Apcq4Z7I0RbAGpbYcYoAYZv1EYSNCfo5F05B7
         9i0A==
X-Forwarded-Encrypted: i=1; AL+hErGyWrN5TXmoPBraosenSeavTzYEdt65D5hCo3+wBneVbxaP2vsigPT4NFcVnl4tP3AyuNz9JTA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFC9mm+FhAZINmjgwemZswMM1RDmLrjsEHR19yAaT/XL4QAxUWY
	sWEKqsmuoS/iEB1+xwUIv/ZVd0W6J5emkdxEgoL0Xqsp9tKTYtUhZKd/LJ+QfHQN/Ec=
X-Gm-Gg: AZFdTZe0l138+fRtZSnmacZdJ5syHBFFutRJJ4Ggm4skRJzDbQgFJ4W4wLPnlhZAlwe
	OXhU5onzJC9XqNMweBIhra9K/ULJsSjDU9BHuOR3rf0N8B/ztCO0kyNjJIOu7upyRpT9PJ1mwKb
	13ng9+b6ixwcJ9LqxJttq1zG6ctGFYU0gqil8NRWc3nzK3NZJeB1fopjga1dZ5fraKfV8fOmqSs
	9JtsJ8vyGDEnRF7ooTsrNvRXM9Ws2mcxmnu4irLKqHNYOyor5ijw3xNKcvcr+KtJUBkuumLFDYK
	a2SkWa42fX0JPIPeJFbG1XfOoyYHK6vAqqK7TzL9PgbTUlPMs4usE3w1JvbBtBwOZ+zNyRedcNL
	lce58UMWxuUeBVliuznGeKGRmFBBliM7/7aTyXGCpmz79VZvfyWowfVnl9jtWQkZ8Pwj+c9YfQU
	6um6l9yLisuFeFqAA8+1nFwYyPHP1PHI76YovPZI+Y83/MQcMka8FV98+NF5uhioOUG+B/y8dIP
	ScP5KLT1d7Qb3M8KZUlLufM9SnLyYc1j3zjtCebhxMM5JTBAYpgDHSgyelqoy4ETxznrBZxf8ec
	dUQGqNzybpSvKiyOrV2juIrY0sdRoHOuQvQjDrCzZ3imJplGibbV0BzL
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr321719065e9.17.1798414132459;
        Sun, 27 Dec 2026 15:28:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm679831845e9.7.2026.12.27.15.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:51 -0800 (PST)
Date: Mon, 28 Dec 2026 00:28:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org, 
	vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, 
	iweiny@kernel.org, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org, 
	oleksandr_tyshchenko@epam.com, baohua@kernel.org, xiaqinxin@huawei.com, 
	m.szyprowski@samsung.com, robin.murphy@arm.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, xen-devel@lists.xenproject.org, 
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Message-ID: <azGentFhSLAJfC2u@monoceros>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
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
	protocol="application/pgp-signature"; boundary="j26xmhfaemxtynzb"
Content-Disposition: inline
In-Reply-To: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>


--j26xmhfaemxtynzb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
MIME-Version: 1.0

Hello Danilo,

On Sun, Dec 27, 2026 at 11:26:24PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
> >   driver core: fix allow_driver_override in the workaround comment
> >   docs: driver-model: document driver_override restrictions
> >   nvdimm: ramdax: Allow untainted use of driver_override
> >   gpio: aggregator: Allow untainted use of driver_override
> >   bus: simple-pm-bus: Allow untainted use of driver_override
> >   vdpa: Allow untainted use of driver_override
> >   xen/pciback: Allow untainted use of driver_override
> >   dma-mapping: benchmark: Allow untainted use of driver_override
> >   driver core: Add device_driver_override_excludes()
> >   spi: Fix driver matching for devices created via new_device
>=20
> I'd like to include this in a -fixes PR to Linus before -rc1, please let =
me know
> if there are any concerns.

I didn't review the individual drivers in detail, but on a quick glance
they all seem reasonable. I wonder how you found those.

Acked-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Thanks for cleaning up behind me
Uwe

--j26xmhfaemxtynzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxnywACgkQj4D7WH0S
/k4f1ggAoC9dnuiuePZB2XhwQBFNFsKm/FaQX7PZkLSunESW9i2PY9o4wKRg0CPS
nv374b3YqjFUiUyfm2G6BGi+C7z7cYwBg+/LrEIE1LS4xPUx3zeXA1Xq81X54zr+
nvcL4VWl4RickU9PF1RtCbPfKnNSElJBVw/PM2wYZ6rwQyoDhG0Lv27LtFbWDV3e
kBe/80426VymlyLkYPY7VpCY1blBeDfUxAgPMk5eN9f6L/WCRBjR+wRVvsJraYeG
ls2sS9Oic2BVgylzcuoTMYp5bItLKARYAN8+2ZTF9HnNTUyNTF7rYiqrB6bcSG6x
8gq3PmT8eacfRWSbFDWRbMh9MK2g8w==
=GZ3Q
-----END PGP SIGNATURE-----

--j26xmhfaemxtynzb--
