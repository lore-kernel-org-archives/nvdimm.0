Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676383;
	b=OkWugOBbEaGReG0HGJ7OA9FS2PAplDAEvh1P5mPE7CAKrdjDqKG2NmDOkbEnOhxyspDh
	 +FiHvoLO6fl5EZRv8cDdBh9jNgdsHQmGMyglR7Q4G7Ge+Xa3a36UhO2YzbaeLjWj5tf1P
	 TbIZXERP91xs2/+3HUi+tS1oe5yBphF6jjS+y8jGqJj2eQ59Xr1GpjhqT+mDO0x1By5xf
	 Ez3UKIvVPXVBIHsuP6QUR9mJoNVKso+owZcpTqqC6CWewwiXb17roai7CHvHnE4Hg0QGz
	 qUPGDstzxLFv28Bs9k8QwQ1U/J4DUNuAcbwQp2xswyJUR169+2aFVRuLoDSSmzzFr8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uaLE+EFdNvR1qlnJI7zamIbhRHg5QQjUVgaBBOBrROY=;
	b=V+EgMwRFXiVM0vgnX95zLJ5laBe2QGw3pVkVxDpssI38A94ZOgS/nPxYPhaiWLWntlHW
	 BJKYGnzjkRL59U6TARPu63LXsvTVLyjDntaPz3UBCCUFNMZ4dVIL735dq1hlOpS9XC6kv
	 xjY9P2OV2fyvP7szWv/ngnw4VyPkV22SLyh5GAapTDGwfAgjWr0qsWX9+oGcIpKWs2X6W
	 tZ0Z/a6Nhm8mL/w6+7cOADzRaZp716YrndGZDJD9LcbSDG8OnDwyKLZN3l76Hpzd6QpOK
	 D6YS/He76KSWXkCGXFplIUnMnpfRZ1gd44wde40PWw0ch/pje6aqhHnjhG9fxToV5+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lxo/ljdS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC74E606A31F;
	Thu, 31 Dec 2026 00:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxo/ljdS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C01971F000DC;
	Thu, 31 Dec 2026 00:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676382;
	bh=uaLE+EFdNvR1qlnJI7zamIbhRHg5QQjUVgaBBOBrROY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lxo/ljdScbKdfFrluvehzn+U9sEPrUl1tnWKm6yFM3dMThcleMHwiPIxwYSHtzPnz
	 PqD0iqeIKUgRrrSVTl7NmSe8JJeePC13c1qoVRnG2V/Bs9hk1R0PgidEMmqRgptCFw
	 od8+DNsocjHP19Pp3QZwzGFfe6SLiNfEQ/VIWIyAtzcdGd12nMWH6Ws5Cu0pT+ChYY
	 BWGVvjgofADcECSY3gPrUiCE1flZneENK9kBN229NXagGFi6HEwxoKv/eERCfAfSQR
	 s9uAcb25cZe8fGV9QX5Oyg5Rn9Ih1VQpWJJ5EmIy0TD5Vne62TMwURNzPyyDu+Xfk/
	 hPB1DCqqkEyUw==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	johan@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	broonie@kernel.org,
	geert+renesas@glider.be,
	linusw@kernel.org,
	brgl@kernel.org,
	vishal.l.verma@intel.com,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	iweiny@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com,
	jgross@suse.com,
	sstabellini@kernel.org,
	oleksandr_tyshchenko@epam.com,
	baohua@kernel.org,
	xiaqinxin@huawei.com,
	m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	nvdimm@lists.linux.dev,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Date: Thu, 31 Dec 2026 01:19:32 +0100
Message-ID: <20261231001932.2318970-1-dakr@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Patch-Reply: applied
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 21 Dec 2026 00:15:44 +0100, Danilo Krummrich wrote:
> [PATCH 00/10] driver core: Follow-up fixes for driver_override

Applied, thanks!

  Branch: driver-core-linus
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/10] driver core: fix allow_driver_override in the workaround comment
      commit: 3a9abc0857d2
[2/10] docs: driver-model: document driver_override restrictions
      commit: dc7080be850d
[3/10] nvdimm: ramdax: Allow untainted use of driver_override
      commit: 7b99e1a53afb
[4/10] gpio: aggregator: Allow untainted use of driver_override
      commit: 6126861e7144
[5/10] bus: simple-pm-bus: Allow untainted use of driver_override
      commit: 66348918af27
[6/10] vdpa: Allow untainted use of driver_override
      commit: 7d765b8c520a
[7/10] xen/pciback: Allow untainted use of driver_override
      commit: 6231549185b5
[8/10] dma-mapping: benchmark: Allow untainted use of driver_override
      commit: b8abacb23b6a
[9/10] driver core: Add device_driver_override_excludes()
      commit: 45be613bdec4
[10/10] spi: Fix driver matching for devices created via new_device
      commit: c773cf0e4928

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for Linus's tree and should land in the next -rc
release.
