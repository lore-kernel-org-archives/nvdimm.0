Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289345;
	b=ejMU45fV8KtrtyijhP0FenSZ04n6eBXpsmMxbn29dYz9w7QdptDbp+76TWIAmhyAkUu+
	 dSkzK5f/Q+T3H7cHYCFccHH6dl01j9FdgqbzX15cwRidguyroNkylj0H+PkZGIsLjGyTP
	 nQxQwaqWkYKyz5oeM4SyXXXVGD0gu/o0o0upLb5NndHeMeHg9W6VkKk2TlFNv3CeA2OCV
	 Yj/crK4LQD6j1z3i4e2N4Nssdw93kZUnzqf7r5TDQMqrhQrKR1UslTwMwUpszIrmJcChd
	 wUz0YfWSkHiTV5mQoqhETAoA8HInDOcgKAO7Ta8nwduPig+C4XYVG54cFaEn8z5g3cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kg1YxJOjEGHL8qnqABZhxJBbzLyPtP8lzfJDcx4O3r4=;
	b=dQ1fuMufhx72VXcqqgTWadnTcvPBpTgo1gAbLQ0NC5uiTk9oD6oCLuBrOv4RXFwLVQpJ
	 KDGb2vpu7f8B9dWy+14QaXgQB35OMw+HQ2qnWO2dz/4ZCWuNnYgZPYA7GtbhGZnkWjiIm
	 E9VMNKWYMyF5KT/jUSU2TvbxahXou8tZbE5PlU0pk0xMQBPWdCqsbEck+WWP7SIkip94N
	 2jqAt9oDy/vhQ7iJmAPUljdnyK12KXSrHsLbMChdil+r9ub9arWZH3a+iD4LNp6a4O398
	 bvDr54NqfpkQW3exWhjzwCczB2Qn+itnld7f54JtCNdUjYVKSGieDk44wqYd4TVFBUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVH3jUz0;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFCA606A321
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 23:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FFCA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVH3jUz0
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7dbbe2c9569so8807137.2
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 15:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289344; x=1797894144; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kg1YxJOjEGHL8qnqABZhxJBbzLyPtP8lzfJDcx4O3r4=;
        b=YVH3jUz0eOGnvL/psdaZriU77BHDu82iUTenqU/DnRTaAKcRBYdB+W2r08nSmRcoj9
         sm6NhFFZZ0i/Azu4b2N/vTItiNnZ5rIF3xVx0M1Ajv5Q8e+qy2FYly2CBURdF+3rSrxc
         FIqKlBOYOt+PC06uAs8lwq7s+qfZ4py3ITnT7aEn/d+zc7ZtM6zNY5/uzc4DP5acka3A
         V8H7v5nIIYhQEYDlTlrcNsSZW5+xDrNnQnfx+okYLrgvGlOTfF9PZ/KPPCj6fu15oAsh
         X1NXh6a+8WrzZb6RSz8Xd+iSizNRpQoTWssB1BNLRe/iTXyJ+yfnAO1fzPeDoWxhQLnl
         CCWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289344; x=1797894144;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kg1YxJOjEGHL8qnqABZhxJBbzLyPtP8lzfJDcx4O3r4=;
        b=d8m/W92G5pHr+8qaMIHZhxi53nvBGGoOuCBKnD7tFMY6qb7Kp/iQhGBgVOHK2NmZGq
         c0x4pLm2OYpfyzDhwt3y0LM6+WHH1ZPJFn3EZF5IJFFEIUHAgOFtrKgv9AM6tc6+xt4j
         EMbf6riMU4y7gBiWSARwv275Bl/RhTUncWITgVQhr5kDnh9Vlikv7btBanOo1UbkPMWY
         1Dzp+NgFopDJ/LCdIzBbhely6byKwRwIHY8Dj7cNtaVN0CyVC9TZgUuJu5PN2fdWNWSN
         n2pOJ/1n86Fdmw0MSbW8BgEtMsBmqaDxDQevnHl/mQP6KwEnpujrTeVp45JzhqZaNJo0
         SdiA==
X-Forwarded-Encrypted: i=1; AL+hErGfsQULPo7fq5cs39ES4rZSudJTy/0PJMaS4pArDChM7EUoQNOvWA1CppQCvjfSTdR4NW/lmR8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFnDIZXQDxUGaZcr67O5ci0DQTS7N6sAHAcyP8g9U8QqN1To/jw
	KmcQICVQyD082ssafaTm2K9YDbDZsIQ9ZZrLI+yqMvgYLJ5gQszB99Ny
X-Gm-Gg: AZFdTZc1lEfUOqUDsLR74OwyTORVwNSrTog1htm7vri5K0VStODWQFS4J53RYRzmyRa
	IG4bqthVnuT8b7fD1gDQXk5ysdCU7ccgr17XAvR2DB+aRqUOy8YH+4ShMhHpNNnRrw4N9KnW2Yy
	vyvDlaTV/qIAKLSugBBqWUq6bOz8/zm0Euyvo5hz0vaDJtuas8m3Av3LWolLeI8Bsq9kueJDOga
	rsP+5u1MVLt9opENVgs2KVAOAAAcSh7mZ0I2SReCdIRuEqfYE+/gGw/FbW+2b9Q0BrRq93tN0Uh
	4j/sotgYnKWeUrfW9xnSHt1qhtAOS2aE4fdQGoYP4sB8k3VPTCj/BOfFMK5B1b3iTfkNPPOlYb9
	ohUgFfHjXamMBMvFhGuR7mUT2Xd1Ucy0FT/72EZkTiansSr+H+8OCR8zz1LPWK3gj0mhrgDn/+M
	MnzFD5B2sSR8+XkNZAk5Ayw65TVUewBHv6OxRNIY7bIKaKpYIMdI+eXxOpypXwPxSL5TMNHr1C7
	ghpsx25lSV2HhEjXHHQ14geSKxBNfse1BPzR+3Miz/To+n5YAYcaDThrTHHdgSbEfZzURZz9sTo
	BBggtB4xq8MG2Au4uap5PQoua0SSViEskHsXgIBiS9Dey6jEQ+w9+U2Q/6A=
X-Received: by 2002:a05:6102:54aa:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7db8df1edcemr3528595137.7.1797289344058;
        Mon, 14 Dec 2026 15:02:24 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924235d0f4dsm2909466d6.8.2026.12.14.15.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:02:23 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 08:04:01 +0900
To: sashiko-reviews@lists.linux.dev
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v1 12/14] cxl/region: Read existing extents on region
 creation
Message-ID: <ayB14fMTs0fZXALa@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-13-anisa.su@samsung.com>
 <sashiko-outbox-198302@kernel.org>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-198302@kernel.org>

On Wed, Nov 04, 2026 at 11:36:43PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential issue(s) to consider:
> - [High] cxl/mbox: per-extent DPA filtering in cxl_read_extent_list() splits tag groups
> - [High] cxl/mbox: cxl_release_recovered() releases already-onlined DPA capacity
> - [High] cxl/region: race in cxl_region_add_existing_extents() on concurrent detach
> - [Medium] cxl/mbox: missing end < start check before range_contains() in extent scan
> --
> 
> commit 6931a3e5d551f78995bded312bdac1337c547e3c
> Author: Ira Weiny <iweiny@kernel.org>
> 
> cxl/region: Read existing extents on region creation
> 
> This patch reads pre-existing accepted dynamic capacity extents from the
> device via CXL_MBOX_OP_GET_DC_EXTENT_LIST when probing a cxl_dax_region. It
> filters extents by the endpoint decoder's DPA range, stages and onlines
> recovered tag groups without sending an Add response, and gates new extent
> add events until the initial scan completes.
> 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index c3236fe9e7c5e..a18b41ff5d232 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> [ ... ]
> > @@ -1627,6 +1641,10 @@ static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> >  	mds->dc_chain.group = NULL;
> >  	if (tag_group)
> >  		discard_tag_group(tag_group);
> > +err_release:
> > +	/* A fresh group is simply left out of the Add response */
> > +	if (existing)
> > +		cxl_release_recovered(mds, tag, group);
> >  	return rc;
> >  }
> >  
> > @@ -1686,11 +1704,14 @@ static int cxl_validate_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> >   * list.
> >   */
> >  static int cxl_add_pending(struct cxl_memdev_state *mds,
> > -			   struct list_head *pending)
> > +			   struct list_head *pending, bool existing)
> >  {
> [ ... ]
> > @@ -1727,11 +1748,13 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
> >  		shareable = cxl_group_is_shareable(mds, &group);
> >  
> >  		if (cxl_validate_group(mds, &tag, &group, shareable)) {
> > +			if (existing)
> > +				cxl_release_recovered(mds, &tag, &group);
> >  			drop_extent_group(&group);
> >  			continue;
> >  		}
> >  
> > -		cnt = cxl_realize_group(mds, &tag, &group, shareable);
> > +		cnt = cxl_realize_group(mds, &tag, &group, shareable, existing);
> 
> [Severity: High]
> Could calling cxl_release_recovered() on all validation and realization
> failures release DPA capacity that is already online on the host?
> 
> During recovery (existing == true), cxl_add_pending() processes groups
> sequentially and onlines valid groups into cxlr_dax->dc_extents. If the
> device's extent list contains a subsequent group whose tag is already
> committed (cxl_tag_already_committed() returning true in
> cxl_validate_group()) or whose extent DPA range duplicates or overlaps an
> already-onlined dc_extent:
> 
> drivers/cxl/core/extent.c:cxl_add_extent() {
> 	...
> 	switch (cxlr_dax_classify_extent(cxlr_dax, cxled, &ext_range)) {
> 	case CXL_EXT_DUPLICATE:
> 		...
> 		return -EEXIST;
> 	case CXL_EXT_OVERLAP:
> 		return -ENXIO;
> 	case CXL_EXT_NEW:
> 		break;
> 	}
> }
> 
> both error paths invoke cxl_release_recovered(), which sends
> CXL_MBOX_OP_RELEASE_DC for every extent in the failing group. Wouldn't that
> release physical capacity on the device that backs an active, already-onlined
> dc_extent on the host?
>
Fixed in v2: a recovered extent whose tag is online on another region or
its range overlaps/duplicates an online range is dropped with dev_err
instead of being released. Release DC in cxl_release_recovered() is only
called for malformed extents that don't overlap with any currently
onlined range.

> > @@ -2439,6 +2471,180 @@ int cxl_dev_dc_identify(struct cxl_mailbox *mbox,
> >  }
> >  EXPORT_SYMBOL_NS_GPL(cxl_dev_dc_identify, "CXL");
> >  
> > +/*
> > + * Stage the device's extents inside @dpa_range on @existing.  Returns
> > + * -EAGAIN if the list changes while it is being read.
> > + */
> > +static int cxl_read_extent_list(struct cxl_memdev_state *mds,
> > +				const struct range *dpa_range,
> > +				struct list_head *existing)
> > +{
> [ ... ]
> > +		for (int i = 0; i < nr_returned ; i++) {
> > +			struct cxl_extent *extent = &extents->extent[i];
> > +			struct range ext_range;
> > +
> > +			ext_range.start = le64_to_cpu(extent->start_dpa);
> > +			ext_range.end = ext_range.start +
> > +					le64_to_cpu(extent->length) - 1;
> > +			dev_dbg(dev, "Processing extent %d/%d %pra (%pUb) seq %u\n",
> > +				current_index + i, total_expected, &ext_range,
> > +				extent->uuid,
> > +				le16_to_cpu(extent->shared_extn_seq));
> > +			/* Another region's, or an unmapped partition's: not ours */
> > +			if (!range_contains(dpa_range, &ext_range))
> > +				continue;
> > +			rc = stage_pending_extent(existing, extent);
> 
> [Severity: Medium]
> What happens in cxl_read_extent_list() if the device returns a malformed
> extent where extent->length is 0 or start_dpa + length - 1 wraps around u64
> such that ext_range.end < ext_range.start?
> 
> Because range_contains(r1, r2) only checks r1->start <= r2->start &&
> r1->end >= r2->end, cxl_extent_dc_partition() explicitly guards against
> ext_range->end < ext_range->start before calling range_contains(). Without a
> similar check here, an extent with ext_range.start >= dpa_range->start (even
> in a higher DPA partition) and a wrapped ext_range.end <= dpa_range->end
> passes range_contains(dpa_range, &ext_range) and is staged onto existing.
> 
> If that malformed extent carries a UUID matching a valid tag group on this
> region, extract_tag_group() will merge it into that group in
> cxl_add_pending(), causing cxl_validate_group() to fail and
> cxl_release_recovered() to release the entire valid group via
> CXL_MBOX_OP_RELEASE_DC. Should cxl_read_extent_list() check
> ext_range.end < ext_range.start before calling range_contains()?
> 
Handled by cxl_validate_extent() when the recovered extent is built. 0
or wrapped length is refused with -EINVAL and its tag group is released
as a whole.

> [Severity: High]
> Also in cxl_read_extent_list(), can filtering individual extents by
> dpa_range before assembling tag groups split a multi-extent tag group that
> spans or straddles the endpoint decoder's DPA boundary?
> 
> When cxl_read_extent_list() skips individual extents with
> !range_contains(dpa_range, &ext_range), only the in-range subset of extents
> is staged onto existing. When __cxl_process_extent_list() subsequently calls
> cxl_add_pending(mds, &existing, true), extract_tag_group() forms each group
> from only that pre-filtered subset:
> 
> 1. For a non-shareable group (or a shareable group whose in-range extents
>    happen to carry shared_extn_seq 0..k-1), cxl_validate_group() and
>    cxl_realize_group() will succeed and online a truncated tag group,
>    committing the tag UUID host-wide so the remaining extents cannot be added
>    elsewhere.
> 2. For a shareable group whose in-range subset is missing earlier sequence
>    numbers, cxl_check_group_seq() fails and cxl_release_recovered() sends
>    CXL_MBOX_OP_RELEASE_DC for only the in-range subset, violating CXL r4.0
>    Section 8.2.10.9.9.4 which requires shared tag groups to be released as a
>    whole.
> 
> Should all extents be staged first (or grouped by tag first) so that a tag
> group only partially contained in dpa_range is detected as a whole?
> 
In v2 a tag group is recovered whole; a partial-overlap extent fails
validation and the whole group is released back.

> > diff --git a/drivers/cxl/core/region_dax.c b/drivers/cxl/core/region_dax.c
> > index 790176a8aaddc..816386301b80e 100644
> > --- a/drivers/cxl/core/region_dax.c
> > +++ b/drivers/cxl/core/region_dax.c
> [ ... ]
> > @@ -79,6 +81,15 @@ static struct cxl_dax_region *cxl_dax_region_alloc(struct cxl_region *cxlr)
> >  	cxlr_dax->hpa_range.start = p->res->start;
> >  	cxlr_dax->hpa_range.end = p->res->end;
> >  
> > +	/*
> > +	 * DC regions are not interleaved; the probe-time scan uses this decoder
> > +	 * and may outlive its attachment to the region, so hold a reference.
> > +	 */
> > +	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM)
> > +		cxlr_dax->cxled = p->targets[0];
> > +	if (cxlr_dax->cxled)
> > +		get_device(&cxlr_dax->cxled->cxld.dev);
> > +
> >  	dev = &cxlr_dax->dev;
> >  	cxlr_dax->cxlr = cxlr;
> >  	cxlr->cxlr_dax = cxlr_dax;
> > @@ -153,6 +164,42 @@ DEFINE_FREE(unpublish_cxl_dax_region, struct cxl_dax_region *,
> >  		put_device(&_T->dev);
> >  	})
> >  
> > +/*
> > + * Runs from cxl_dax_region_probe().  The region's parameters may not be
> > + * read here: a concurrent detach clears p->targets[] under cxl_rwsem.region
> > + * before it waits for this probe.  Use the decoder recorded at allocation
> > + * instead; cxlr_dax holds a reference on it.
> > + */
> > +int cxl_region_add_existing_extents(struct cxl_dax_region *cxlr_dax)
> > +{
> > +	struct cxl_endpoint_decoder *cxled = cxlr_dax->cxled;
> > +	int rc;
> > +
> > +	rc = cxl_process_extent_list(cxled);
> 
> [Severity: High]
> Can a concurrent region detach or reset while cxl_dax_region_probe() runs
> cause cxl_region_add_existing_extents() to race with decoder reuse, memdev
> teardown, or cache invalidation?
> 
> In cxl_decoder_detach(), __cxl_decoder_detach() runs under cxl_rwsem.region
> write lock, disables the decoder, and clears cxled->cxld.region = NULL and
> p->targets[0] = NULL before dropping cxl_rwsem.region and calling
> device_release_driver(&detach->dev) -> cxlr_dax_unregister(), which waits on
> device_lock(&cxlr_dax->dev) for cxl_dax_region_probe() to finish. Because
> cxl_region_add_existing_extents() passes only cxled to
> cxl_process_extent_list() and runs without cxl_rwsem.region held across the
> scan, it looks like several races can occur once __cxl_decoder_detach()
> drops cxl_rwsem.region:
> 
> 1. If cxled is reattached to a new region (cxlr2 / cxlr_dax2) while the old
>    cxlr_dax1 probe is in cxl_read_extent_list(), cxl_add_pending() ->
>    cxl_realize_group() -> cxl_add_extent() -> cxl_validate_extent() resolves
>    start_dpa via cxl_dpa_to_region(cxlmd, start_dpa, &cxled) to cxlr_dax2
>    without checking that cxlr->cxlr_dax == cxlr_dax1. Because existing is
>    true, cxl_validate_extent() bypasses the extents_scanned gate and
>    online_tag_group() attaches devres actions to cxlr_dax2->dev before
>    cxlr_dax2 has probed, causing really_probe() on cxlr_dax2 to fail with
>    -EBUSY ("Resources present before probing") and leak the tag groups.
> 2. Similarly, cxled->dpa_res can be freed and reallocated to a different DPA
>    range via cxl_dpa_free() / cxl_dpa_alloc() before
>    __cxl_process_extent_list() (or one of its -EAGAIN retries) reads
>    cxled->dpa_res under cxl_rwsem.dpa, causing it to scan and release
>    extents in the new DPA range via cxl_release_recovered().
> 3. Once detach_target() clears cxled->cxld.region = NULL, a concurrent
>    memdev/PCI unbind running cxld_unregister() -> cxl_decoder_detach() sees
>    cxled->cxld.region == NULL and returns NULL without waiting for
>    cxlr_dax1's probe. Holding get_device(&cxled->cxld.dev) only pins the
>    decoder device, not cxlmd->cxlds, which cxl_memdev_shutdown() sets to
>    NULL before cxl_pci devres frees mds while cxl_process_extent_list() is
>    dereferencing cxled_to_mds(cxled).
> 4. During commit_store() reset (or cxl_decoder_detach()),
>    cxlr_dax_unpublish() clears cxlr->cxlr_dax = NULL before waiting for
>    cxl_dax_region_probe() (and in commit_store(), before
>    cxl_region_decode_reset() invalidates CPU caches). When the in-flight
>    scan sees !cxlr->cxlr_dax, cxl_validate_extent() returns -ENXIO and
>    cxl_realize_group() calls cxl_release_recovered(), sending
>    CXL_MBOX_OP_RELEASE_DC while CPU caches may still hold dirty lines or
>    before the region teardown has finished.
> 
> Should cxl_region_add_existing_extents() pass cxlr_dax into the scan, verify
> under cxl_rwsem.region and cxl_rwsem.dpa that cxled->cxld.region ==
> cxlr_dax->cxlr and cxlr->cxlr_dax == cxlr_dax, and avoid calling
> cxl_release_recovered() when aborting due to a concurrent detach/unpublish?
> 
In v2 the region and DPA read locks are held from the list read
through online; the decoder is from the cxl_dax_region's new reference;
-ENXIO if it left the region.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261104230445.66625-1-anisa.su@samsung.com?part=12
