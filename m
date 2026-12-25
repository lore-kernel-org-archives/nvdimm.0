Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798236247;
	b=fM0HSHgyFI94nGZBl65+Dk6Nvjzu0AenJLHXAAWLNHdTJ+3+YkglnTZ/rOKdxiPaYS5V
	 1rXWuniqhUVmTYX+TLE1OVniVs73SiXWkKNe/H+a+s0dbDjiWu0ls/7FvUzXuiqVV7LHp
	 ueJBFSV69i6VsYEM+0v/xFgFH7JEyNOcG+kCo/4YIX6S5gpT0Si+9Dew9wWze5PuMFp8C
	 c4HeFMxGzbijuJbKYoevrn/N75XfiLSWj1X/BWzl0LkA+VIsuBsjd41TMwNWnrWf92JEq
	 zWu3y3jRJLLEtem7xrz+Y8SkmQgl03mvGyC+YIDTzNeKInp5NFkjOQWJtUKfI/S/WrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798236247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OCW9jr5reDj0tJEgutijYS1THVeQax8CEMNnkGIVJp0=;
	b=DOvHuLRLPt25p3wW2ZO+/M7dYjzAQmWIFw+0MeG5aIgqQIb0d/qL9g4FKs7umJT5HwbV
	 Xuy9NTezP/6RvYGdV/dbZg10KOCDOTko3rSZzcEgznMPxNq5nzC+7oRcQJ4fC7NiMqkUe
	 OCeJZMrg7JOhVeIE3H/by6zUa5oVr6+OgVoVQ3eEe6aNRY/6gh8bAHM1LlVJy3KiT8eHT
	 bi7hqi+9osgf+xsjgkLhhmduNYYAncKhpSYWqEzGPw6Uo2QSrO8afIfA//UgJimrQwwM+
	 O3l8RIXxCpX7zQurBbj72hucdMuTVkdTauEQNeFUiJ9RLPqYE4IkIIJSZvPKbDK2vHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQXHaXUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3256606A31A
	for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 22:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQXHaXUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 677DF1F000DA;
	Fri, 25 Dec 2026 22:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798236246;
	bh=OCW9jr5reDj0tJEgutijYS1THVeQax8CEMNnkGIVJp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DQXHaXUVEXVS3S8T2w8oVuS1oohpp3AvGw2DJqSCeyHZrLB03fIlaAW4SfKWnii/v
	 ds2d9KZ412RBWbL8esM8I0qM1+4744c04u5NG8cmnL6KNdfP/lsd4WnwmadxSHfj3E
	 k+3FZMK9nhFHqCwI4hZASaZp0dDIlc+7S5+7h1cGhPj3xN2OsQAYpehNzkpOLBYOgh
	 yR+pZgnQt5HD7kki5RIGz6zhbN9TmJFAlqHfUbpx6ZDEPAJZr2nLUi/obPwx7aW3Ye
	 6vUAtolcvOhkVMbyZbcE4FvQH8H10xD6ueiylTFfYDhjy8cgDagvjPQLE11HTOMIjQ
	 DvvOXjL7+DijA==
Message-ID: <sashiko-outbox-288476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] fsdax: iterate over short dax_direct_access()
 ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amit Prasad" <amit@modal.com>
Cc: nvdimm@lists.linux.dev
In-Reply-To: <20261225214906.860966-3-amit@modal.com>
References: <20261225214906.860966-1-amit@modal.com>
 <20261225214906.860966-3-amit@modal.com>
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
Date: Fri, 25 Dec 2026 22:04:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] fsdax: O(N^2) unmaps and per-chunk XFS transactions in
  dax_unshare_iter()
- [Medium] fsdax: per-chunk XFS extent/refcount lookups in
  dax_range_compare_iter()
- [Low] fsdax: dax_iomap_copy_around() doubles lock and lookup on
  unaligned CoW
--

commit ff7c4370ccead0a554e1727aecbc0ce6ab08d9ba
Author: Amit Prasad <amit@modal.com>

fsdax: iterate over short dax_direct_access() ranges

This patch adds dax_iomap_kaddr() and dax_iomap_copy_from() to handle
short dax_direct_access() mappings iteratively in copy-on-write,
unshare, and dedupe paths.

> diff --git a/fs/dax.c b/fs/dax.c
> index cd8c2969d9dbc..aaa7caa581d77 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -1354,9 +1398,10 @@ static int dax_iomap_copy_around(loff_t pos, uint6=
4_t length, size_t align_size,
>  		if (zero_edge)
>  			memset(daddr, 0, head_off);
>  		else {
> -			ret =3D copy_mc_to_kernel(daddr, saddr, head_off);
> +			ret =3D dax_iomap_copy_from(srcmap, pos - head_off, daddr,
> +						  head_off);
>  			if (ret)
> -				return -EIO;
> +				return ret;
>  		}
>  	}
> =20
> @@ -1368,16 +1413,16 @@ static int dax_iomap_copy_around(loff_t pos, uint=
64_t length, size_t align_size,
>  		if (zero_edge)
>  			memset(daddr + tail_off, 0, tail_len);
>  		else {
> -			ret =3D copy_mc_to_kernel(daddr + tail_off,
> -						saddr + tail_off, tail_len);
> +			ret =3D dax_iomap_copy_from(srcmap, end, daddr + tail_off,
> +						  tail_len);
>  			if (ret)
> -				return -EIO;
> +				return ret;
>  		}
>  	}

[Severity: Low]
Does splitting the head and tail copies into two dax_iomap_copy_from()
calls double the dax_read_lock() SRCU barriers and dax_direct_access()
lookups on unaligned CoW writes?

When a sub-page unaligned CoW write or zeroing falls within a single
page (via dax_iomap_iter() or dax_memzero()), both head_off and tail_len
map to the same pgoff, and the caller already holds dax_read_lock().
Reusing the caller's lock and mapping the source once when head and tail
share a page would avoid the extra SRCU lock/unlock pair and lookup.

[ ... ]

> @@ -1468,21 +1514,25 @@ static int dax_unshare_iter(struct iomap_iter *it=
er)
>  				      (copy_pos + copy_len - 1) >> PAGE_SHIFT);
> =20
>  	id =3D dax_read_lock();
> -	ret =3D dax_iomap_direct_access(iomap, copy_pos, copy_len, &daddr, NULL=
);
> +	ret =3D dax_iomap_kaddr(iomap, copy_pos, copy_len, &daddr);
>  	if (ret < 0)
>  		goto out_unlock;
> =20
> -	ret =3D dax_iomap_direct_access(srcmap, copy_pos, copy_len, &saddr, NUL=
L);
> +	/* Copy what both devices map; the iterator maps the rest. */
> +	ret =3D dax_iomap_kaddr(srcmap, copy_pos, ret, &saddr);
>  	if (ret < 0)
>  		goto out_unlock;
> =20
> -	if (copy_mc_to_kernel(daddr, saddr, copy_len) !=3D 0)
> +	len =3D ret;
> +	if (copy_mc_to_kernel(daddr, saddr, len) !=3D 0)
>  		ret =3D -EIO;
> =20
>  out_unlock:
>  	dax_read_unlock(id);
>  	if (ret < 0)
>  		return dax_mem2blk_err(ret);
> +	if (len < copy_len)
> +		return iomap_iter_advance(iter, copy_pos + len - iter->pos);
>  	return iomap_iter_advance_full(iter);
>  }

[Severity: Medium]
Can returning to iomap_iter() on every short chunk cause O(N^2) unmaps
and per-chunk XFS transactions during unshare on striped DAX volumes?

On a dm-stripe DAX device, dm_dax_direct_access() caps each mapping to
one stripe chunk.  Returning early on each chunk re-runs
invalidate_inode_pages2_range() over the entire remaining extent,
causing O(N^2) unmap_mapping_pages() walks when the mapping is non-empty.

Each partial advance also invokes xfs_dax_write_iomap_end() ->
xfs_reflink_end_cow(), committing a full XFS transaction per chunk
instead of once per extent.  Looping over copy_len under one
dax_read_lock() like dax_iomap_iter() would avoid both costs.

[ ... ]

> @@ -2213,18 +2263,17 @@ static int dax_range_compare_iter(struct iomap_it=
er *it_src,
>  	}
> =20
>  	id =3D dax_read_lock();
> -	size1 =3D ALIGN(len + offset_in_page(pos1), PAGE_SIZE);
> -	ret =3D dax_iomap_direct_access(smap, pos1, size1, &saddr, NULL);
> -	if (ret < 0)
> +	n =3D dax_iomap_kaddr(smap, pos1, len, &saddr);
> +	if (n < 0)
>  		goto out_unlock;
> =20
> -	size2 =3D ALIGN(len + offset_in_page(pos2), PAGE_SIZE);
> -	ret =3D dax_iomap_direct_access(dmap, pos2, size2, &daddr, NULL);
> -	if (ret < 0)
> +	/* Compare what both devices map; the iterators map the rest. */
> +	n =3D dax_iomap_kaddr(dmap, pos2, n, &daddr);
> +	if (n < 0)
>  		goto out_unlock;
> =20
> -	*same =3D !memcmp(saddr + offset_in_page(pos1),
> -			daddr + offset_in_page(pos2), len);
> +	len =3D n;
> +	*same =3D !memcmp(saddr, daddr, len);
>  	if (!*same)
>  		len =3D 0;
>  	dax_read_unlock(id);

[Severity: Medium]
Will exiting after a single dax_iomap_kaddr() chunk force redundant XFS
extent and refcount lookups on every stripe boundary during dedupe?

Because iomap_iter_continue() clears both iomaps on return, each short
chunk makes dax_dedupe_file_range_compare() call xfs_read_iomap_begin()
twice.  On reflinked DAX files over dm-stripe, every chunk boundary then
re-acquires XFS_ILOCK_SHARED and queries the refcount B-tree.

Looping over the overlapping (smap, dmap) range under a single
dax_read_lock() here would avoid the repeated filesystem lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225214906.8609=
66-1-amit@modal.com?part=3D2
