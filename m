Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798236339;
	b=VxFqRncWKhdPfDvdA2tAwnF1Dcdiq4FUJOtOAhsBT8vOzo7xffPDwzQ5Yv4QtutCMPQS
	 g2EKSr3J2foJFOPevzQvnMU/h0+iChUppdToEnhW5ztkWyEWhCjtEXgLAVUiFLNV2gCZo
	 ++jrn6ClBpZmRsWvTJagwDlhcEGLvklDOWrizl09ZUNZdamOmgrGwQh9xKYUcdV0rKBi7
	 GORXDmlPuwwM+YL78cVgprUV/jtDKBpK7CodR4zSWA8ncDX02TaokvTsW06PBR3DuMIhl
	 5abC+862zEMxAAXvjZw7ofW1dbNXo7QwmWX+vcGMyeY29+GVx5FaJOnuWSF0/4a5XLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798236339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OEC056DcsmNKBt/uQROW5Omth0WUaCAgDWVyI/h5iSk=;
	b=GpihbAyCb/03quX/SlPxLJE4nPcK7LxCAo+D/HtIXXZ/tf6x8LMr1C9swyrfOnWzzt7m
	 sVbwPXs7MIPsnEawAstC5A+CrJBh1ctyVYnFfAigbLdN2W/ylTQPLarktwLTZEjdYkex4
	 uc0FGBeCOWmLpfr0/yFJmDWxskUtsnoWBAKcEyISF0Z8Ln+sjDjjnYmKaGnjO7GT0z6gp
	 Tq7+F8iPNeZYstctJw3WUZzcs5ZyZmglV8nS1eABaCST8mKiKpm00dRWUNmmicmNRBiVF
	 NoC4NYA8EhHBjOy5fwv+jbXdm1Ts5qd99iGbG5c5/zBJTSVMpeaBU7GLuhL7RgH9ySQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iofl5xxf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC49606A31A
	for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 22:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iofl5xxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402D01F000DA;
	Fri, 25 Dec 2026 22:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798236339;
	bh=OEC056DcsmNKBt/uQROW5Omth0WUaCAgDWVyI/h5iSk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iofl5xxfNiheyAg6QT2qOzN1hQcT//LiZ7mm3Yh4gv/cqEx0B1e4IKZcqXXeZGSaa
	 n/5ZKG8b5P+SXtor12Iiqu7Sn5m8aA0Gg3jRmRDT2qDSoUo0xqWaLosJMyPpjfxb3w
	 5WFWNO3S4/cEtPpViYynqvC+KPRqZu9Yv6w4XzeL1sTeVUGV/8RL2UzQL8k9vM9CkW
	 4XW0nP7eYBHT7i6EoYM8iEJbdCvmqix9GyC0w3lbl1rHpw3yhrIsPK2HPdrkk9SqFh
	 XspP8z+xE+RBtdNubqTtCf1GWsMXI7+up9Q+WalyxYgkvGJ8ezoVzMVApZa8lRl8Mh
	 yS+V4RUsrU/jg==
Message-ID: <sashiko-outbox-288478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] fsdax: check the mapped length for all
 dax_iomap_direct_access() callers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amit Prasad" <amit@modal.com>
Cc: nvdimm@lists.linux.dev
In-Reply-To: <20261225214906.860966-2-amit@modal.com>
References: <20261225214906.860966-1-amit@modal.com>
 <20261225214906.860966-2-amit@modal.com>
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
Date: Fri, 25 Dec 2026 22:05:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fsdax: duplicate unmap_mapping_pages() on every DAX CoW write
  fault
--

commit 8b2e2234b48b4b7ab51f77b7da937f89366ba0ee
Author: Amit Prasad <amit@modal.com>

fsdax: check the mapped length for all dax_iomap_direct_access() callers

This commit checks the mapped length returned by dax_direct_access() for
all dax_iomap_direct_access() callers and limits dax_iomap_copy_around()
in dax_iomap_iter() to the mapped range.  It also moves
dax_iomap_copy_around() before dax_insert_entry() in dax_fault_iter()
and falls back to PTEs on PMD copy failure.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..cd8c2969d9dbc 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -1868,14 +1871,17 @@ static vm_fault_t dax_fault_iter(struct vm_fault =
*vmf,
>  	if (err)
>  		return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);
> =20
> -	*entry =3D dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
> -
>  	if (write && iomap->flags & IOMAP_F_SHARED) {
> +		/* Stop stores to the source through other mappings. */
> +		unmap_mapping_pages(vmf->vma->vm_file->f_mapping, xas->xa_index,
> +				    size >> PAGE_SHIFT, false);
>  		err =3D dax_iomap_copy_around(pos, size, size, srcmap, kaddr);
>  		if (err)
> -			return dax_fault_return(err);
> +			return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);
>  	}
> =20
> +	*entry =3D dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);

[Severity: Medium]
Does this call unmap_mapping_pages() twice on every DAX CoW write fault?

dax_insert_entry() still calls unmap_mapping_pages() unconditionally
whenever IOMAP_F_SHARED is set, even though dax_fault_iter() now unmaps
the range before dax_iomap_copy_around() while holding the DAX XArray
entry lock.

On every CoW write fault this doubles i_mmap_rwsem acquisitions, VMA
interval-tree walks, page-table lock acquisitions, and MMU notifier
range invalidations across all mappings of the file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225214906.8609=
66-1-amit@modal.com?part=3D1
