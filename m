Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303944;
	b=Ec4ZXH33MZ4RARjNOtAqidAGWQchva+wLOxJovL0OqW/wFP0MBcUAl/8TxjmGbXPxyYZ
	 mGgrPaEv3VVfASfXNuCNUwwgT7ivUydwzyV4J6Q75snl/krofD0ZPzhz9ZB6nawOJDuoN
	 b9KlSJyUJJNdeZjlc26GiQH69rZI12ufT8xEUcldHU+5VPnjRLidrPS4Ejkh7G6YeEykb
	 hLgEFU6J8+uSGQ4lenlhOHO/4Pfyji/rcIp5rvuMbhK0xSH3lY62S2HZtJkFwCKB+euLC
	 4vT79ncoqNC61Jf7YyTwdXv9gkObIks6t4sAn3Ojre51DOcEykQppH9tMLkoVqL1uFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z8EyBkndIEKxdd5RPQkW8+OPU9XTKa40iftOq9RaS8Q=;
	b=R1gk1nOS4sR76/bNHHnWB7tVYnglYFb5StF63sWPd7rt1mGBNpdZPTqjUXMsd5CAiEnL
	 NSztB9HM+a83ZI5u5fB6gRgJCywB9QvzOiR9CXP0a3fA42mT3my+wM+0F48N87FJU3oRh
	 GPTmyetqx/R2A3AgmIpC2GPw4gql6oHIzRwHMdW2eoAYhXLJJ3VIV1PR1A1sDJG+TeaPx
	 j4tOyqMblH9rDx1Oj091Ka+huge63465z/iIMklNgTLgMxEcMuhBbYJNk8t0xGYk7tqcf
	 dinqlen8SiOQzka3AmCKjyTHU3woGJWyUckW1YrlzKAoz4YBx8aVYFakPdZKsYSojEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GT1GEZeP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF756606A322;
	Tue, 15 Dec 2026 03:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GT1GEZeP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682311F01569;
	Tue, 15 Dec 2026 03:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303944;
	bh=Z8EyBkndIEKxdd5RPQkW8+OPU9XTKa40iftOq9RaS8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GT1GEZePqZwDVjMKWSmmZkTKGrGr+dNpjjwIJgqy3GmlRuiDQmN/UpApGafekI3vw
	 C/qXjCrz19bdvm2tv6meHF/JDk03tifqQQOrYYKDuLLZMnAVUwS7EpHQgvuTEp1o2I
	 0kW42TNQIB0u1R9zkgyOAzeS54R8Mo9gJ0O7xQmMz5vi0Xp+CDkXHN7m3SVvFSxi/O
	 Gu5O/or7iZJfeN38+BDJRvDohDJS88HCgbU+WF7M8rNFKLsZ3niAQzzGSq02jqdPlU
	 6Kj4sOT8l6baLSZ0GE4ulleU7uDgENLrq9Yv5GPix7vW0xBpLAsk7DSUlAf1/KsGRB
	 FGSPltJ59t+Jw==
Message-ID: <sashiko-outbox-269889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>, djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261214030448.2826328-6-souravpanda@google.com>
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-6-souravpanda@google.com>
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
Date: Tue, 15 Dec 2026 03:05:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vfs: vfs_fallocate() enforces hosting fs s_maxbytes on
  character devices
--

commit 6d13bf4529f92542a200a3e47ccb0d1a3df67cb7
Author: Sourav Panda <souravpanda@google.com>

vfs: allow fallocate() on character devices

This commit allows character devices to pass the file type check in
vfs_fallocate() so drivers such as device-dax can implement ->fallocate().

> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..95ae2d2c1f075 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t=
 offset, loff_t len)
>  	if (S_ISDIR(inode->i_mode))
>  		return -EISDIR;
> =20
> -	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +	    !S_ISCHR(inode->i_mode))
>  		return -ENODEV;
> =20
>  	/* Check for wraparound */

[Severity: Medium]
Should vfs_fallocate() enforce inode->i_sb->s_maxbytes on character
devices?

Right after this check, vfs_fallocate() rejects requests where offset + len
exceeds inode->i_sb->s_maxbytes with -EFBIG.  For a character device node,
file_inode(file)->i_sb is the hosting filesystem's superblock rather than
the device itself, even in drivers like dax_open() that redirect f_mapping.

If a device-dax node lives on a filesystem with a smaller s_maxbytes (such
as 1 KiB-block ext2), mmap() still allows mapping above that limit via
file_mmap_size_max(), but madvise(MADV_REMOVE) or fallocate() on those
ranges will fail with -EFBIG before reaching the driver.

Character devices without ->fallocate() will also return -EFBIG instead of
-EOPNOTSUPP for offsets past the hosting filesystem's s_maxbytes.

Restricting the s_maxbytes check to regular files would leave device
capacity checks to the driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.2826=
328-1-souravpanda@google.com?part=3D5
