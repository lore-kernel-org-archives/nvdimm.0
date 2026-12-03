Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257681;
	b=2wfR4rOdy/sK3cNFY/p6Nq8KkPOl54cg4+XeCFS3vEo+FThfyB6YSja08ACcLjFubw+e
	 g5RMUIJc/WCDE04JaDqXKsfVYGQTx0Kh1Xf0vqkyOPcaMQX79JvtAxHnrFcilXYTgore8
	 hP6lxYMQIOiENl/UbcbY8xYsafmjijttj+RKVfOeP3gnvDcGFYCgl0A5fXH29EWw+R+rt
	 p8za7o6j+FCy3n7e4VhuIqhDnFj525q9p12e0fq7R/QSEP1QolJIFC8qey5Ea3BynFqXX
	 S1b5QcPKvw1MfcYlbgEZBZzNEJq0dyNPQYWDyScwLrFd+f/vj9p4La7Qgw+gDoAlJ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uxarG5S1yuAFRT3Ftna1/DvMRgA6+8J2AubwQumUCx4=;
	b=YhW7DNwsHpcDnlbpwVsMeTHEaZ9JP+dXkVJnL84zZAxyesZXlzPADuIf/LbEohI2Fww5
	 gVkVX7hH7RgGhlXE1JNeQC7RkDt40mDerH8gakndRRkUU6542/WiLaENMNAyrZ0vWEJ7N
	 xzL9ta1i8CAYqkgphNMWxAUYtOeWxrdHyNZ0igBVhPIbVpt+GtnRuqEXmnNiKrEG+wMH7
	 QD5tkAY18oc3qiEqcbC9g6VjPpDwfYgZqI81MM+S6f6h2eOnl7+wTN277YCDxL7rqrtsa
	 DhruaeU/cF7vnMhcMr50ptkYg3pjMKSArmIgw0R9rlndfFQmuxYMIzb74C8iMYNT4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdcASKXf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AD9606A32C;
	Thu,  3 Dec 2026 00:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdcASKXf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1631F000C1;
	Thu,  3 Dec 2026 00:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796257680;
	bh=uxarG5S1yuAFRT3Ftna1/DvMRgA6+8J2AubwQumUCx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cdcASKXf3jwf/0zSlZwXRn/0Jf+kvVJHjkxDTQaSCPeKA6T6LBWAiACiyOxLmfgnp
	 k4Du4jYe9YfG5EdHWExgER3q+5SGla1KpLavwjrHSXkDL0oo+AeFKH81aUwIiF3005
	 Q4bFg4uRg4/ayedjaeL/XaVmHkhi351i5g4ej7bQ1NQGvkbPuUiPXm6zgPH/xsbg9K
	 WOAXvMzmwV1WkDao0vY/lJvKFFDGuFQ/hYQDWg+2rDbFXkcFBTW/eTCj3ToxecGuqy
	 LYXDuM3PR5DeLdaatQp5uuJziiTEoU/VQoIrhE1OMEfczM7nqyvmlJa4BCBJO6ULAv
	 mU7dgCW8wb/WQ==
Message-ID: <sashiko-outbox-246848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 11/11] mm/extmem: preserve carved regions across KHO
 kexec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suseendran Bhaskaran" <suseendranb@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Dan Williams" <djbw@kernel.org>, "David
 Hildenbrand" <david@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Alison Schofield" <alison.schofield@intel.com>, "Andy
 Lutomirski" <luto@kernel.org>, "Borislav Petkov" <bp@alien8.de>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Changyuan Lyu" <changyuanl@google.com>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "David
 Rientjes" <rientjes@google.com>, "Frank van der Linden" <fvdl@google.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Ingo Molnar" <mingo@redhat.com>, "Ira Weiny" <iweiny@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Michal Hocko" <mhocko@suse.com>, "Oscar
 Salvador" <osalvador@suse.de>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Vishal Verma" <vishal.l.verma@intel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Will Deacon" <will@kernel.org>, kexec@lists.infradead.org, linux-cxl@vger.kernel.org, linux-mm@kvack.org, nvdimm@lists.linux.dev, x86@kernel.org
In-Reply-To: <20261202001946.1226273-12-suseendranb@google.com>
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-12-suseendranb@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 00:27:59 +0000
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/extmem: use-after-free in debugfs after kho_restore_free()
- [Low] mm/extmem: preserved folio leak on header error in
  extmem_kho_revive()
--

commit 9f04f9db25ca8f17e991389629e8f29959226fb9
Author: Suseendran Bhaskaran <suseendranb@google.com>

mm/extmem: preserve carved regions across KHO kexec

This commit preserves boot-carved extmem physical memory regions and their
alignments across a Kexec HandOver (KHO) kexec using an "extmem" KHO
subtree descriptor table.

> diff --git a/mm/extmem_kho.c b/mm/extmem_kho.c
> new file mode 100644
> index 0000000000000..53d83fd8b84c5
> --- /dev/null
> +++ b/mm/extmem_kho.c
> @@ -0,0 +1,188 @@
[ ... ]
> +int __init extmem_kho_revive(void)
> +{
> +	const struct kho_extmem_ser *ser;
> +	phys_addr_t ser_phys;
> +	size_t blob_size;
> +	unsigned int i;
> +	int err;
> +
> +	err =3D kho_retrieve_subtree(EXTMEM_KHO_ENTRY_NAME, &ser_phys,
> +				   &blob_size);
> +	if (err =3D=3D -ENOENT)
> +		return -ENOENT;
> +	if (err) {
> +		pr_warn_once("failed to retrieve KHO subtree: %pe\n",
> +			     ERR_PTR(err));
> +		return err;
> +	}
> +
> +	if (!ser_phys || !PAGE_ALIGNED(ser_phys) || blob_size < sizeof(*ser) ||
> +	    blob_size > struct_size(ser, regions, EXTMEM_MAX_REGIONS) ||
> +	    !extmem_kho_is_ram(ser_phys, PAGE_SIZE)) {
> +		err =3D -EINVAL;
> +		goto err_warn;
> +	}
> +
> +	ser =3D phys_to_virt(ser_phys);
> +	if (ser->version !=3D KHO_EXTMEM_VERSION || !ser->nr_regions ||
> +	    blob_size !=3D struct_size(ser, regions, ser->nr_regions)) {
> +		err =3D -EINVAL;
> +		goto err_warn;
> +	}
> +
> +	extmem_kho_in_ser_phys =3D ser_phys;

[Severity: Low]
Does this leak the preserved folio at ser_phys if the header validation
fails (for example, on a KHO_EXTMEM_VERSION mismatch)?  Jumping to
err_warn before setting extmem_kho_in_ser_phys leaves it zero, so
extmem_kho_init() never reclaims the folio that kho_mem_retrieve()
reserves.

[ ... ]

> +static int __init extmem_kho_init(void)
> +{
> +	struct kho_extmem_ser *ser;
> +	unsigned int i;
> +	size_t size;
> +	int err;
> +
> +	if (extmem_kho_in_ser_phys && is_kho_boot())
> +		kho_restore_free(phys_to_virt(extmem_kho_in_ser_phys));

[Severity: Medium]
Does freeing extmem_kho_in_ser_phys here cause a use-after-free when
/sys/kernel/debug/kho/in/sub_fdts/extmem is read?

kho_init() runs earlier at fs_initcall and registers a debugfs blob for
every incoming KHO subnode pointing directly to phys_to_virt(*blob_phys):

kernel/liveupdate/kexec_handover_debugfs.c:kho_in_debugfs_init() {
    ...
		blob =3D phys_to_virt(*blob_phys);
		err =3D __kho_debugfs_blob_add(&dbg->fdt_list, sub_fdt_dir, name,
					     blob, *blob_size);
    ...
}

When extmem_kho_init() runs at late_initcall and calls kho_restore_free(),
the folio is returned to the page allocator while the debugfs entry keeps
the dangling pointer for the lifetime of the kernel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202001946.1226=
273-1-suseendranb@google.com?part=3D11
