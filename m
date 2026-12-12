Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034251;
	b=EUITVzSMQxkptI988rVD7U6lMJJ8wp0M51CvKheRLxO9/y5r6vkE2Z+CyRLHaO84lPDn
	 J2o7EL33edf7U4EpAwF2aWNy9z7p6mKDNua+AKgTbJJM3RlX0PjdxPZqSQeh3Ll4GE4m6
	 UyKrn5Bb6giciu+saaPrzDoiYcP5SrCPWalRDjH7bf8dmOGM1SYbJIMxxD4wVHapDkLZN
	 BJ5EJxIH1d2vqwMoK2lsk7ONjrIQ58ExMUGn36wNLKGDzhr5VCGhIdAtX988t9LQnzZaV
	 8V7uj5CzAYITXx2mv34L5oEszU6iTpDxFkGoVFhqhTnOWgd9Tm4pwadFIStUB79ye8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=LTYZRbqYtg6ujHQUwHnLE9iR+NoGUqjrF+3sFvx02G0=;
	b=GoZnm1hHRCIr7PEt4Z3MCsOnX5dgQy4pLg6jSC2+7cnDycI/qwhqR8SiJt2goYhf0ei9
	 SStV9NFqJYKfrIWWdbNw45scOwgPZ5U3FaWtiFva4oesdsQhOmi1rMkAnqHsk+5r4T6QN
	 dBJKczcfhI2+A6NQ6OWHvtTZ3VGe3taPX7ZjlfAb5+gAx6H3kIuy3/iqLdMWV6L81GnBL
	 v7uJGWert4m/th13xQ5YaiFf5I7HWfz++TEuXy/vOwbwqddM6adFdF9I669QlZwFeVNGT
	 rq9gBFD2B/FSBQxANhyMBbf/yUF9Aik9zOnLkjnDQU+dVgm8dpObb0WbHOtgIT3Dl0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAU4Y5Xp;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC93606A31A
	for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 00:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAU4Y5Xp
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f47b6d9f93so10148555ad.1
        for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 16:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034250; x=1797639050; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LTYZRbqYtg6ujHQUwHnLE9iR+NoGUqjrF+3sFvx02G0=;
        b=xAU4Y5XpBENM/rbDfo2VSolv0kl08ev4+3y317zPfAUk/CpDVvH/3QTSDbAD4mPCUp
         8mTs9pZuvhOZuYkVp1zG88IdU9iM8uCP9ttU8wucQez4FJPmAIjd0Uo2grWfN8LBm3jo
         ebUusTDnzHTzI0x61Ls6VxJxD00NcWd5iXSmiCWQASx9v3ER8SMzI6qIVZTH7q9emeFi
         9Fa3fb8RWL0u0jcm6CW1J9ozeamFVGo3xHSzj1BheGOVFcRq8JFxqrsLpZKdqcImL54w
         ltmW2XPlW3LiQhO5qaor/LxPLaiVdfbTJ27MzqtFmknFfdWRP4YF1GgKAKmGjbmlvYuz
         02sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034250; x=1797639050;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LTYZRbqYtg6ujHQUwHnLE9iR+NoGUqjrF+3sFvx02G0=;
        b=hf7at5+hBRdYGtKrhDPI5bKOfrzhqeXQnNV/WScvHvyTb1Xm3139SocJoHzBMGLKeN
         2eaE/TLR4HIUb8zvva7Nuf1m1GZathxelT7KG0JtHfk8S4PauilmuOPlrkMW9DxZWBL2
         Wk/zWn5DY1iJPCvFXxEz7UkkrD7MfpEyWtV2OKC1g0J/aplnfCpkVSFjDYEedzhn7G6z
         RBPrMMuuxogOCARb0GSQFikGOm2tCXZU6m+HiNbm4X2CtIpmo6y3lXqqRiCnwAS/JUtL
         IbSRoUgKFMLY+x6FLYrhOOieIai0kb4gvnpdHg44HPH9s2MZpggoc/EOPR8a0ZuQCzUk
         lW8w==
X-Forwarded-Encrypted: i=1; AL+hErFV1Wjp2vfdjgk0M9Mc95yGjUB+vUf2blblkfuQVlt5DNVwEQK1b4xFMREuSsQCXQjqJV27X9E=@lists.linux.dev
X-Gm-Message-State: AB4q+uFTG8Ffak0inPico9eu+s5vocK4O6GmLi0aEJ5C+2uatrFCVJ2s
	x+eJrsT/TbvrkCHKFUltr8E0OXvR0trcEBkAw4xWWLmIX/QACoUzD8L9
X-Gm-Gg: AZFdTZfxku7b3qRcWDRAqZBH6RqLR2Ufgkn1nSGd850wMzh39WDpqs6vYNm5BZJColA
	/1IuNx1JIhjjj6oljLXPV49xfQr+cSn7zY1MYFNRR6dovdWGsVOmhzLB1nEj5Z5cPUswIQVVmAS
	/znZ7Vw1ksuu9/JaSklDB/liLT+DeMlV7OlY/4I8/qZWjxrRLlXlI1vytcMPKEqVKmerWPr1I93
	PdPvLORbxPS9cUQk+iE+ppG1AkOvxpoDBBRCEgv/qwGJhFLpomjhpxhDzHIQU1CvIxGtbEdYLAb
	v6ssPWcZETfmVvcSCXF1tW0hUsHWEb0xZJD1SMXgZCReX1x7V/Sfm0l4L7BRfrEzpSKdsGTfmvP
	fvEIHAaE7izYB2e4pmDz0Ggu/ng+g2PXsvrJxgy7WEWKNqVueVo6jYpGZzEbLI9KrLJh5niY/4B
	e1Yfao6/Mzcdl8bsZP2fP7fFqsn2taAGdRsQFB12ijPlCGpMEt7/p9YF5Ve21oiooOR4HuP2Xn6
	7F+oQimf28a1I9iGyqcPp6HYmIludfmIv5FuiuSc417EH9Jln2w8pmH0LsNNeP3yx+GU/mhVNkq
	XbVIVris4fj6RmLyLuDQlrJ2ikJhJsUqthCFyLLt4EJq+DuiOGZFrmtBzO0=
X-Received: by 2002:a17:902:f642:b0:2ef:cf8a:622f with SMTP id d9443c01a7336-2f47b7e1f53mr43900105ad.17.1797034249801;
        Fri, 11 Dec 2026 16:10:49 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm27906615ad.31.2026.12.11.16.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:10:49 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 12 Dec 2026 09:12:31 +0900
To: sashiko-reviews@lists.linux.dev
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v1 06/14] cxl/extent: Handle DC Add Capacity events
Message-ID: <axyRbyUE4RY_S01i@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-7-anisa.su@samsung.com>
 <sashiko-outbox-198300@kernel.org>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-198300@kernel.org>

On Wed, Nov 04, 2026 at 11:34:41PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential issue(s) to consider:
> - [High] cxl/mbox: unrolled online tag groups in cxl_add_pending() on response failure
> - [High] cxl/extent: unsynchronized nr_extents refcount and deferred release race
> - [High] cxl/extent: missing intra-group overlap and region checks in cxl_add_extent()
> - [High] cxl/extent: missing cxlmd device lock around cxl_dpa_to_region()
> - [High] cxl/extent: UAF and NULL deref of cxled and mds in memdev_release_group()
> --
> 
> commit f4748dabe1962c23e99c77520895fa0832cc59a0
> Author: Ira Weiny <iweiny@kernel.org>
> 
> cxl/extent: Handle DC Add Capacity events
> 
> This commit implements the Dynamic Capacity Add Capacity event pipeline by
> validating pending extents, grouping and sorting them by tag and sequence
> number, registering tag_group, untagged, and extent devices under cxlr_dax,
> and sending the CXL_MBOX_OP_ADD_DC_RESPONSE mailbox command.
> 
> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> > new file mode 100644
> > index 0000000000000..8afb18e7ae5a2
> > --- /dev/null
> > +++ b/drivers/cxl/core/extent.c
> > @@ -0,0 +1,513 @@
> 
> [ ... ]
> 
> > +static void dc_extent_release(struct device *dev)
> > +{
> > +	struct dc_extent *dc_extent = to_dc_extent(dev);
> > +	struct cxl_dc_tag_group *group;
> > +
> > +	if (!dc_extent)
> > +		return;
> > +
> > +	group = dc_extent->group;
> > +	xa_erase(&group->cxlr_dax->dc_extents, dc_extent->dev.id);
> > +	xa_erase(&group->dc_extents, dc_extent->seq_num);
> > +	group->nr_extents--;
> > +	if (!group->nr_extents)
> > +		free_tag_group(group);
> > +	kfree_rcu(dc_extent, rcu);
> > +}
> 
> [ ... ]
> 
> > +static int cxl_validate_extent(struct cxl_memdev_state *mds,
> > +			       struct cxl_extent *extent,
> > +			       struct cxl_endpoint_decoder **out_cxled,
> > +			       struct cxl_dax_region **out_cxlr_dax,
> > +			       struct range *out_ext_range)
> > +{
> > +	u64 start_dpa = le64_to_cpu(extent->start_dpa);
> > +	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
> > +	struct cxl_endpoint_decoder *cxled;
> > +	struct cxl_region *cxlr;
> > +	struct range ext_range = (struct range) {
> > +		.start = start_dpa,
> > +		.end = start_dpa + le64_to_cpu(extent->length) - 1,
> > +	};
> > +	struct range ed_range;
> > +
> > +	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
> > +	if (!cxlr || !cxlr->cxlr_dax)
> > +		return -ENXIO;
> 
> [Severity: High]
> Is device_lock(&cxlmd->dev) needed around the cxl_dpa_to_region() call here
> (or in cxl_add_pending() before acquiring cxl_rwsem.region and
> cxl_rwsem.dpa)?
> 
> In drivers/cxl/core/region.c, cxl_dpa_to_region() reads port =
> cxlmd->endpoint, checks if (!cxlmd->dev.driver) return NULL, and then
> dereferences port in cxl_num_decoders_committed(port) and
> device_for_each_child(&port->dev, ...):
> 
>   struct cxl_port *port = cxlmd->endpoint;
>   ...
>   if (!cxlmd->dev.driver)
>           return NULL;
>   ...
>   if (cxl_num_decoders_committed(port))
>           device_for_each_child(&port->dev, &ctx, __cxl_dpa_to_region);
> 
> Neither cxl_mem_probe() nor delete_endpoint() acquires cxl_rwsem.region or
> cxl_rwsem.dpa when updating cxlmd->endpoint:
> 
> 1. During probe or re-probe, really_probe() sets cxlmd->dev.driver before
>    calling cxl_mem_probe(), while cxlmd->endpoint is still ERR_PTR(-ENXIO) or
>    NULL until devm_cxl_add_endpoint() -> cxl_port_add() assigns
>    cxlmd->endpoint = port.
> 
> 2. During unbind, device_unbind_cleanup() runs devres_release_all() ->
>    delete_endpoint(), which sets cxlmd->endpoint = NULL and drops the final
>    reference on endpoint->dev before clearing cxlmd->dev.driver.
> 
> In cxl_event_trace_record(), guard(device)(&cxlmd->dev) is taken before
> cxl_rwsem.region, cxl_rwsem.dpa, and cxl_dpa_to_region(). Without holding
> device_lock(&cxlmd->dev) in thecxl_event_thread() -> cxl_mem_get_records_log()
> -> cxl_handle_dcd_event_records() -> handle_dcd_chain_event() ->
> cxl_add_pending() -> cxl_realize_group() -> cxl_add_extent() ->
> cxl_validate_extent() path, can a concurrent cxl_mem probe or unbind cause
> cxl_dpa_to_region() to dereference ERR_PTR(-ENXIO), NULL, or a freed
> cxl_port?
> 
Fixed in v2. handle_dcd_chain_event() grabs the memdev lock:
guard(device)(&mds->cxlds.cxlmd->dev);

so processing a DC event can't race memdev driver probe or unbind.

Scanning get extent list to recover previously accepeted extents after a
reboot runs under the cxl_rwsem.region and cxl_rwsem.dpa so no region
detach or DPA reassignment can happen in the middle of the scan.
> > +
> > +	ed_range = (struct range) {
> > +		.start = cxled->dpa_res->start,
> > +		.end = cxled->dpa_res->end,
> > +	};
> > +	if (!range_contains(&ed_range, &ext_range)) {
> > +		dev_err_ratelimited(&cxled->cxld.dev,
> > +				    "DC extent DPA %pra (%pU) is not fully in ED %pra\n",
> > +				    &ext_range, extent->uuid, &ed_range);
> > +		return -ENXIO;
> > +	}
> > +
> > +	*out_cxled = cxled;
> > +	*out_cxlr_dax = cxlr->cxlr_dax;
> > +	*out_ext_range = ext_range;
> > +	return 0;
> > +}
> > +
> > +enum cxl_extent_class {
> > +	CXL_EXT_NEW,
> > +	CXL_EXT_DUPLICATE,
> > +	CXL_EXT_OVERLAP,
> > +};
> > +
> > +/*
> > + * Stage 2: classify @ext_range against extents already accepted on this
> > + * cxlr_dax+cxled.  Walks cxlr_dax->dc_extents once: a stored extent that
> > + * fully contains @ext_range means the device re-offered accepted capacity;
> > + * a stored extent that only overlaps means an inconsistent offer.
> > + */
> > +static enum cxl_extent_class
> > +cxlr_dax_classify_extent(struct cxl_dax_region *cxlr_dax,
> > +			 struct cxl_endpoint_decoder *cxled,
> > +			 const struct range *ext_range)
> > +{
> > +	struct dc_extent *entry;
> > +	unsigned long i;
> > +
> > +	/* kfree_rcu() defers the free; hold RCU so entries stay live while walked */
> > +	guard(rcu)();
> > +	xa_for_each(&cxlr_dax->dc_extents, i, entry) {
> > +		if (entry->cxled != cxled)
> > +			continue;
> > +		if (range_contains(&entry->dpa_range, ext_range))
> > +			return CXL_EXT_DUPLICATE;
> > +		if (range_overlaps(&entry->dpa_range, ext_range))
> > +			return CXL_EXT_OVERLAP;
> > +	}
> > +	return CXL_EXT_NEW;
> > +}
> > +
> > +/*
> > + * Stage 3: allocate and populate a dc_extent for an already-validated,
> > + * already-classified-as-new @ext_range.  Only -ENOMEM can fail here.
> > + */
> > +static struct dc_extent *
> > +dc_extent_build(struct cxl_endpoint_decoder *cxled,
> > +		struct cxl_dax_region *cxlr_dax,
> > +		struct cxl_extent *extent,
> > +		const struct range *ext_range, u16 seq_num)
> > +{
> > +	resource_size_t dpa_offset = ext_range->start - cxled->dpa_res->start;
> > +	resource_size_t hpa = cxled->cxld.hpa_range.start + dpa_offset;
> > +	struct dc_extent *dc_extent;
> > +
> > +	dc_extent = kzalloc_obj(*dc_extent);
> > +	if (!dc_extent)
> > +		return ERR_PTR(-ENOMEM);
> > +
> > +	dc_extent->cxled = cxled;
> > +	dc_extent->dpa_range = *ext_range;
> > +	dc_extent->hpa_range.start = hpa - cxlr_dax->hpa_range.start;
> > +	dc_extent->hpa_range.end = dc_extent->hpa_range.start +
> > +				   range_len(ext_range) - 1;
> > +	dc_extent->seq_num = seq_num;
> > +	import_uuid(&dc_extent->uuid, extent->uuid);
> > +	return dc_extent;
> > +}
> > +
> > +/*
> > + * Stage 4: insert @dc_extent into the pending tag group.  All extents in
> > + * one More-chain group share a UUID — enforced here as the group is
> > + * either being created (first extent) or appended to.  On any failure
> > + * the dc_extent is freed.
> > + *
> > + * Returns 0 on success, <0 on error.
> > + */
> > +static int cxlr_add_extent(struct cxl_memdev_state *mds,
> > +			   struct cxl_dax_region *cxlr_dax,
> > +			   struct dc_extent *dc_extent)
> > +{
> > +	struct cxl_dc_tag_group **group = &mds->dc_chain.group;
> > +	int rc;
> > +
> > +	if (*group && !uuid_equal(&(*group)->uuid, &dc_extent->uuid)) {
> > +		kfree(dc_extent);
> > +		return -EINVAL;
> > +	}
> 
> [Severity: High]
> What happens if two extents within the same tag group have duplicate or
> overlapping DPA ranges, or resolve to different cxl_dax_region instances on
> the same DC partition?
> 
> In cxl_realize_group(), cxl_add_extent() is called for every extent in the
> group before online_tag_group() is invoked:
> 
> 1. cxlr_dax_classify_extent() only walks cxlr_dax->dc_extents, which is not
>    populated until online_tag_group() runs after the loop finishes, and does
>    not check extents already staged in mds->dc_chain.group->dc_extents. If a
>    tag group contains duplicate or overlapping extents, both are classified
>    as CXL_EXT_NEW, onlined into cxlr_dax->dc_extents, and sent together in
>    CXL_MBOX_OP_ADD_DC_RESPONSE (which the device rejects per CXL r4.0 Section
>    8.2.10.9.9.3 after the group is already online).
> 
> 2. Multiple endpoint decoders on the same memdev can allocate disjoint DPA
>    ranges from the same DC partition and attach to different cxl_region (and
>    cxl_dax_region) instances. Even with cxl_check_group_partition() in the
>    subsequent commit "cxl/mem: Enforce tag-group semantics", two extents in
>    the same tag group that resolve to different endpoint decoders in the same
>    DC partition pass partition validation. In dc_extent_build(), the second
>    extent's hpa_range is calculated relative to the second region's
>    cxlr_dax->hpa_range.start, while cxlr_add_extent() only checks
>    uuid_equal() and does not verify (*group)->cxlr_dax == cxlr_dax. That
>    inserts the second extent into the first region's tag group and
>    cxlr_dax->dc_extents with an HPA offset relative to the second region, and
>    later release lookups in cxl_resolve_extent() will look in the second
>    region's cxlr_dax and fail to find it.
> 
> Should cxlr_dax_classify_extent() (or cxlr_add_extent()) also check against
> extents already staged in mds->dc_chain.group->dc_extents, and verify that
> (*group)->cxlr_dax == cxlr_dax?
> 
Fixed in v2. cxlr_dax_classify_extent() now checks for overlaps/dups
across tag groups and tag_group_insert_extent() now checks that all
extents resolve to the same cxl_region/cxl_dax_region

> [ ... ]
> 
> > +/* Unregister every member; the group is freed with its last extent */
> > +static void unregister_tag_group(struct cxl_dc_tag_group *group)
> > +{
> > +	struct dc_extent *dc_extent;
> > +	unsigned long index;
> > +
> > +	/*
> > +	 * Pin @group across the walk: unregistering a dc_extent drops its
> > +	 * last reference and fires dc_extent_release(), which frees @group
> > +	 * on the final nr_extents decrement.  Without the pin the next
> > +	 * iteration's xa_find_after() dereferences a freed xarray.
> > +	 */
> > +	group->nr_extents++;
> > +	xa_for_each(&group->dc_extents, index, dc_extent) {
> > +		dev_dbg(&dc_extent->dev, "DAX region rm extent HPA %pra\n",
> > +			&dc_extent->hpa_range);
> > +		device_unregister(&dc_extent->dev);
> > +	}
> > +	dc_tag_group_del(group);
> > +	group->nr_extents--;
> > +	if (!group->nr_extents)
> > +		free_tag_group(group);
> > +}
> 
> [ ... ]
> 
> > +int online_tag_group(struct cxl_dc_tag_group *group)
> > +{
> > +	struct cxl_dax_region *cxlr_dax = group->cxlr_dax;
> > +	struct device *parent = &cxlr_dax->untagged;
> > +	struct dc_extent *dc_extent;
> > +	unsigned long index;
> > +	int rc = 0;
> > +
> > +	/*
> > +	 * Seed nr_extents with the full group size plus a +1 pin held by
> > +	 * this function.  The size counts every dc_extent that might
> > +	 * decrement nr_extents on cleanup; the pin keeps @group alive
> > +	 * across the body even if every dc_extent release fires in the
> > +	 * unwind (e.g. a devm_add_action() failure with a single extent).
> > +	 * The pin is dropped at the end of the function.
> > +	 */
> > +	xa_for_each(&group->dc_extents, index, dc_extent)
> > +		group->nr_extents++;
> > +	group->nr_extents++;
> > +
> > +	/* A tagged group parents its extents; untagged ones share @untagged */
> > +	if (!uuid_is_null(&group->uuid)) {
> > +		rc = dc_tag_group_add(group);
> > +		if (rc)
> > +			goto unwind;
> > +		parent = &group->dev;
> > +	} else {
> > +		rc = cxl_dax_untagged_add(cxlr_dax);
> > +		if (rc)
> > +			goto unwind;
> > +	}
> > +
> > +	xa_for_each(&group->dc_extents, index, dc_extent) {
> > +		struct device *dev = &dc_extent->dev;
> > +		u32 id;
> > +
> > +		device_initialize(dev);
> > +		device_set_pm_not_required(dev);
> > +		dev->parent = parent;
> > +		dev->type = &dc_extent_type;
> > +
> > +		rc = xa_alloc(&cxlr_dax->dc_extents, &id, dc_extent,
> > +			      xa_limit_32b, GFP_KERNEL);
> > +		/*
> > +		 * put_device() fires dc_extent_release().  On xa_alloc failure
> > +		 * dev->id is still its invalid init value (0), but the xarray is
> > +		 * declared XA_FLAGS_ALLOC1 so 0 is never a valid id and erasing
> > +		 * it cannot remove another extent.
> > +		 */
> > +		if (rc < 0) {
> > +			put_device(dev);
> > +			break;
> > +		}
> > +		dev->id = id;
> > +
> > +		rc = dev_set_name(dev, "extent%d.%d", cxlr_dax->cxlr->id,
> > +				  dev->id);
> > +		if (rc) {
> > +			put_device(dev);
> > +			break;
> > +		}
> > +
> > +		rc = device_add(dev);
> > +		if (rc) {
> > +			put_device(dev);
> > +			break;
> > +		}
> > +
> > +		dev_dbg(dev, "dc_extent HPA %pra (%pU)\n",
> > +			&dc_extent->hpa_range, &group->uuid);
> > +	}
> > +
> > +	/* Give the capacity back when the region goes away */
> > +	if (!rc)
> > +		rc = devm_add_action(&cxlr_dax->dev, dc_tag_group_teardown, group);
> > +
> > +unwind:
> > +	if (rc) {
> > +		/*
> > +		 * Unwind every remaining dc_extent in the group.  The pin
> > +		 * above keeps @group alive across this walk.  Onlined
> > +		 * dc_extents are unregistered; pending ones were never
> > +		 * initialized as devices.
> > +		 */
> > +		xa_for_each(&group->dc_extents, index, dc_extent) {
> > +			if (device_is_registered(&dc_extent->dev))
> > +				device_unregister(&dc_extent->dev);
> > +			else
> > +				cleanup_pending_dc_extent(dc_extent);
> > +		}
> > +		dc_tag_group_del(group);
> > +	}
> > +
> > +	/* Drop the pin; if nothing else still references @group, free it. */
> > +	group->nr_extents--;
> > +	if (!group->nr_extents)
> > +		free_tag_group(group);
> > +	return rc;
> > +}
> 
> [Severity: High]
> Can asynchronous execution of dc_extent_release() race on group->nr_extents
> and group->dc_extents when a sysfs/udev reader holds a reference to
> dc_extent->dev or when CONFIG_DEBUG_KOBJECT_RELEASE=y is enabled?
> 
> 1. In struct cxl_dc_tag_group, nr_extents is a plain unsigned int modified
>    with non-atomic increments and decrements. Once device_add(&dc_extent->dev)
>    publishes the extent in sysfs and emits KOBJ_ADD, userspace (such as udevd
>    or sysfs readers) can hold a kobject reference across device_unregister()
>    in unregister_tag_group() or online_tag_group() unwind (or
>    CONFIG_DEBUG_KOBJECT_RELEASE=y can defer kobject_cleanup() to a delayed
>    workqueue). When that reference is dropped asynchronously on another CPU,
>    dc_extent_release() performs an unlocked group->nr_extents-- and checks
>    if (!group->nr_extents) free_tag_group(group), racing with sibling
>    dc_extent_release() calls and with unregister_tag_group() or
>    online_tag_group() and risking either a leaked group (and its
>    cxlr_dax->dev reference) or a double free_tag_group(group).
> 
> 2. In online_tag_group(), if xa_alloc(), dev_set_name(), or device_add()
>    fails after device_initialize(dev), put_device(dev) is called and the loop
>    breaks to unwind:. If dc_extent_release() is deferred (for instance under
>    CONFIG_DEBUG_KOBJECT_RELEASE=y), the failed dc_extent is still present in
>    group->dc_extents with device_is_registered(&dc_extent->dev) == false. The
>    unwind loop then calls cleanup_pending_dc_extent(dc_extent) on that same
>    extent, decrementing group->nr_extents a second time and calling
>    kfree_rcu(dc_extent, rcu) before the delayed kobject release runs.
> 
> 3. Because xa_erase(&group->cxlr_dax->dc_extents, dc_extent->dev.id) is inside
>    dc_extent_release() rather than performed synchronously before
>    device_unregister() or put_device(), any deferred dc_extent_release()
>    leaves unregistered or failed extents visible in cxlr_dax->dc_extents where
>    cxlr_dax_classify_extent() continues to match them.
> 
Fixed in v2 by making teardown synchronous. cxl_rm_tag_group() erases
and frees all members. nr_extents is a fixed count and there is no
deferred dc_extent_release().

> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index fea910e6c5108..18044f216de58 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> 
> [ ... ]
> 
> > +/* Give @group's capacity back to the device with a Release DC response */
> > +void memdev_release_group(struct cxl_dc_tag_group *group)
> > +{
> > +	unsigned long idx = 0;
> > +	struct dc_extent *dc_extent = xa_find(&group->dc_extents, &idx,
> > +					      ULONG_MAX, XA_PRESENT);
> > +	struct cxl_memdev_state *mds;
> > +	LIST_HEAD(acks);
> > +	int cnt;
> > +
> > +	if (!dc_extent)
> > +		return;
> > +	/* A DC region is not interleaved: every member shares one memdev */
> > +	mds = cxled_to_mds(dc_extent->cxled);
> > +
> > +	cnt = stage_group_release(group, &acks);
> > +	if (cnt < 0 ||
> > +	    cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC, &acks, cnt))
> > +		dev_dbg(mds->cxlds.dev, "Failed to release tag %pUb\n",
> > +			&group->uuid);
> > +	drop_extent_group(&acks);
> > +}
> 
> [Severity: High]
> Could dc_tag_group_teardown() -> memdev_release_group() dereference a freed
> dc_extent->cxled or a NULL/freed mds if the region target is detached while
> the endpoint and memdev are concurrently unbound?
> 
> When a committed region's target is detached via target0_store() ->
> store_targetN() -> detach_target() -> cxl_decoder_detach(cxlr, NULL, pos,
> DETACH_ONLY), __cxl_decoder_detach() runs under cxl_rwsem.region and clears
> cxled->cxld.region = NULL via cxl_port_detach_region() -> free_region_ref()
> -> cxl_rr_free_decoder(), and then cxl_decoder_detach() drops
> cxl_rwsem.region before calling device_release_driver(&detach->dev).
> 
> If the endpoint decoder and memdev/PCI driver are concurrently unbound during
> that window, cxld_unregister() calls cxl_decoder_detach(NULL, cxled, -1,
> DETACH_INVALIDATE), sees cxled->cxld.region == NULL in
> __cxl_decoder_detach(), and returns NULL without waiting for
> device_release_driver(&cxlr->dev):
> 
> 1. In this commit, dc_extent_build() stores an unreferenced pointer in
>    dc_extent->cxled, so cxld_unregister() can unregister and free cxled while
>    device_release_driver(&cxlr->dev) -> cxlr_dax_unregister() ->
>    device_release_driver(&cxlr_dax->dev) -> dc_tag_group_teardown() ->
>    memdev_release_group() is still running and dereferences dc_extent->cxled.
> 
> 2. Even after the later commit "cxl/region: Read existing extents on region
>    creation" pins cxlr_dax->cxled->cxld.dev in cxl_dax_region_alloc(), that
>    reference only pins cxled and its parent endpoint cxl_port
>    (cxled->cxld.dev.parent), not port->uport_dev (&cxlmd->dev) or mds. Once
>    cxld_unregister() returns early, cxl_memdev_unregister() runs
>    cxl_memdev_shutdown() (setting cxlmd->cxlds = NULL) and cxl_pci unbind
>    frees mds via devres while memdev_release_group() calls
>    mds = cxled_to_mds(dc_extent->cxled) and dereferences mds in
>    cxl_send_dc_response().
> 
Fixed in 2 parts for v2:

1) cxl_dax_region records the region's endpoint decoder with a
reference when the dax region is allocated (DC regions are not
interleaved), so the release paths no longer find cxled through
dc_extents.

2) We also need to hold a reference on the memdev. A reference keeps struct
cxl_memdev but not cxlmd->cxlds, which cxl_memdev_shutdown()
clears under cxl_memdev_rwsem when the memdev is deleted and cxl_pci
then frees. The two paths that reach the mailbox after the detach has
dropped cxl_rwsem.region, the region teardown's Release DC in
cxl_dax_region_release_groups() and the existing-extent scan in
__cxl_process_extent_list(), take cxl_memdev_rwsem for read and check
cxlmd->cxlds before using it, similar to cxl_memdev_ioctl() does.

There's nothing we can do if the memdev has been deleted, so its groups are
dropped without a Release DC command. Unbinding cxl_mem keeps cxlds, so a
teardown happening concurrently with cxl_mem unbind still sends the Release DC.

> [ ... ]
> 
> > +static int cxl_add_pending(struct cxl_memdev_state *mds,
> > +			   struct list_head *pending)
> > +{
> > +	LIST_HEAD(accepted);
> > +	int total_accepted = 0;
> > +
> > +	/*
> > +	 * Held across validation, add and online so that cxlr_dax_unpublish()
> > +	 * excludes a whole flush; cxl_dpa_to_region() also walks every dpa_res.
> > +	 */
> > +	guard(rwsem_read)(&cxl_rwsem.region);
> > +	guard(rwsem_read)(&cxl_rwsem.dpa);
> > +
> > +	while (!list_empty(pending)) {
> > +		struct cxl_extent_list_node *first;
> > +		LIST_HEAD(group);
> > +		uuid_t tag;
> > +		int cnt;
> > +
> > +		first = list_first_entry(pending, struct cxl_extent_list_node,
> > +					 list);
> > +		import_uuid(&tag, first->extent->uuid);
> > +		/*
> > +		 * A null tag carries no allocation identity: surface each
> > +		 * untagged extent as its own single-extent group rather than
> > +		 * coalescing all untagged extents together.
> > +		 */
> > +		if (uuid_is_null(&tag))
> > +			list_move_tail(&first->list, &group);
> > +		else
> > +			extract_tag_group(pending, &tag, &group);
> > +
> > +		/*
> > +		 * Only a sharable allocation carries a meaningful per-extent
> > +		 * shared_extn_seq; order those by it.  For non-sharable groups,
> > +		 * the stable sort maintains arrival order.
> > +		 */
> > +		list_sort(NULL, &group, extent_seq_compare);
> > +
> > +		cnt = cxl_realize_group(mds, &tag, &group);
> > +		if (cnt < 0) {
> > +			drop_extent_group(&group);
> > +			continue;
> > +		}
> > +
> > +		list_splice_tail_init(&group, &accepted);
> > +		total_accepted += cnt;
> > +	}
> > +
> > +	list_splice(&accepted, pending);
> > +
> > +	return cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE,
> > +				    pending, total_accepted);
> > +}
> 
> [Severity: High]
> Does cxl_add_pending() leave the onlined tag groups registered on the host if
> cxl_send_dc_response() fails or refuses the extents?
> 
> In cxl_add_pending(), each group is onlined via cxl_realize_group() ->
> online_tag_group() before cxl_send_dc_response(mds,
> CXL_MBOX_OP_ADD_DC_RESPONSE, pending, total_accepted) is called.
> 
> Inside cxl_send_dc_response(), if kzalloc(pl_size, GFP_KERNEL) fails while
> total_accepted > 0, it falls back to sending an empty response:
> 
> 	if (!response) {
> 		struct cxl_mbox_dc_response empty = { };
> 
> 		/* An empty Release DC is invalid (CXL r4.0 Table 8-352) */
> 		if (opcode == CXL_MBOX_OP_RELEASE_DC)
> 			return -ENOMEM;
> 		/* Refuse all extents rather than stall the device. */
> 		return send_one_response(cxl_mbox, &empty, opcode, 0, 0);
> 	}
> 
> That empty CXL_MBOX_OP_ADD_DC_RESPONSE tells the device that the host refused
> all offered extents (and returns 0 if the mailbox command succeeds), or
> send_one_response() can fail with a mailbox error. Because the tag groups
> onlined during the loop are not unwound with rm_tag_group(), won't the host
> keep those refused extents online in cxlr_dax->dc_extents and sysfs (and later
> send CXL_MBOX_OP_RELEASE_DC for them during region teardown) while the device
> treats the capacity as unaccepted?
> 
Fixed in v2.  The Add response is sent before any group is onlined;
a group that fails to online is released with a Release DC; if the
response itself fails every built group is discarded without being
onlined.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261104230445.66625-1-anisa.su@samsung.com?part=6
