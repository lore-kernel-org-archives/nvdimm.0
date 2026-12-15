Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293684;
	b=Ol7vTBwZbzj5L2cqZS22pyzn6NGz+sKzFoehSO59TnIgnvduewUfE7r2LU3HZu781vAa
	 us4HktdIN7kNwj+5kcph2d0us27hkoxW9VXE0b+VdstotUnJ9Rhc45ITlT4muSDtQGySU
	 UvHRa0DfbTFIpKCsxQgXzHUyIk/Mr5koQNKV1Zbwz9IpOfKTU+EXcq/m4u265y9VTyWq0
	 J65lgXLuY1EPKsu6isxmrDnlPcVokhIO4UC0V2ozBUqkPwvpbRs1EBIbzYCFxdB81c63F
	 Cn10KHRNui0pkRWmB55uQW4FUWevEJwiYpyHVkCWr2jaDIuj0DMyRAdvob1n68yhuAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aPP4GSTi+tSwDqV/x6h0e/yvEbikmjTri7ddPssdj1E=;
	b=ekycTGYW+jHl6U/IUGTReZZfGR5glGdB/mKem9Cg0Ffe4gvm72r4uD7ZBc1a0nc10ELv
	 W2mWEDY5NbMKlgszJc5vooY2IgcFTd/O9q+tYJY/18nzLJ+GHjfwUUnsnP4tKKsII0iuw
	 mOYcYHAvvyPMqZxNa/xkV4tgq2VqyVJe8JxXdwfFYBdDTAN/MtzOdnjWEOCIEOBgNAGTH
	 RaBfC9CiP7sfnuuCNhQu3Ipq4XNQKPePZbqRuEl+bGBKZ5E9BhtcFhiPCIQv6lR40liq5
	 4vCgeJloxLGk+BQyy6eQ1fKsJyVk7AXoMz2re+HP6acr/HsDhAK+rxMwDkrHrRF1l6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ud3yibdG;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B2F606A31D
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 00:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ud3yibdG
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387609bc451so592677eec.1
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 16:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797293683; x=1797898483; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aPP4GSTi+tSwDqV/x6h0e/yvEbikmjTri7ddPssdj1E=;
        b=ud3yibdGvRoC5AgV1UyIKH32Iz1Z4um6lq6ZGTk90gCf6I4im0qMLbdy5IViw4HZ8r
         qL5UR1qBkSkByOWoM3wLsFBXYy0KNXOoTXDeNamo2utugEZrJbOwXVwVB77nEtdo7q20
         7RYvxWXLEPM6OH7pYHj4oyKFH16pjWAH3PevpcpyhKmpUDq2nIy9vZlohfCsZnQ2G0me
         BopzwSsPcB91reml6r2fwsRORSAr3vbqGpsUpG+brY16xY3T6BmzZI88/Ns0T95UqR9r
         cxaFSkOvvlMMLBS2SkLCeAZANhwFqk7I5cX8Dkopjo2c9iBRm0hsJLCQ6BkqgtrTRBrb
         Ugqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797293683; x=1797898483;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aPP4GSTi+tSwDqV/x6h0e/yvEbikmjTri7ddPssdj1E=;
        b=Wajv4KAJm7rJ5Ft4Pu6PEXnMjpURnqQB4avXy1gzWWO1E6hu6x4flMIQFVZRL8qmmO
         4lkPqc2WmhE4H4u/1JXz2EuHAc4tRRIvZayZxd0AZ+/GiHL8RhD7r/pIjXvd5pVi9AGL
         pHLSvtGzW8CQuUvErHdxyhv7bExWJ4uOraLgt4dCosl0cACCpHOu8YrYFh6uPkyu34KR
         OwXjJ/BJ2224yCnlLBK+jk2Gu12qhDPA995OnHNffX1eHYqbMWUu85CSjDQbGd9IbRf1
         Gda2c7Ln11EWDPv4cs8y5T4wc2jnB51yH5YU9GN3HbYBr16LMiA3G4gHzZzFmy6RqH7Z
         aXMA==
X-Forwarded-Encrypted: i=1; AL+hErF9/cGFPZEz0Mf7cwRvbCKSaBs5FngWDk9zK81X6WqVSwqNcpIlYsZj0LE9pl4hlt6xnavSp6Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uGoGHYJ8qlAlhT5650K4zmwLJwzbCcxdt/7sKh1XnBASLlFADqy
	1sUrFLaeJZwHPEG0783WYM7nQd5WYwBWy1dxXdxvXc0UKnZoLIBS/osu
X-Gm-Gg: AZFdTZfdsLVAaS5Z/OFZGFsHFfcXN6vLgA5luAgYUXlAdt4xDsGH/RlStum4js1gwA5
	9X4sBRtsu/uEpap0sxm+B7J9q95P4/O4tjXH+3i8VDKsBtNDCz1N2qpY9HSt48MO4d0haQtdiBg
	pdbZTLiMG0zSuXwBiya1Zij5IvePW684SHxNLVLoZ7y1uQCHSRt2CjpYCZXUO/4j3vxtnUOYKEJ
	U5GmcdjxQyZXrEE8p0mDG1aS0ixsnMwujRcHw3PxiVruRN98OlZ0GI+QelZRNqChuA8mIv+Lk+O
	P4h9oObESJYnOY2v5aFK/BZqgAXSM1dbUMMSpDXbU7O0i4j8A2NELsasHjwmK0Wn+4Bg5WsawcN
	NTwj/RENq1PUDj4KRegOcB7zmwVlWbSv4WiEdCQ/OZeoGXWo4mN7hpk9UxmGcl22IyeY7oX1jq9
	qrXN8WR7xV/QRHCkNSxF/ooOl1HSPZLfKqSOVwfUyMsi+b8yHKxMJQPtx6TIqwfRzfRefF5FeYo
	lMqQAwNbSfWBwRBGiChcNgzj1BaYOXLg8Jx/J4RaS6SEqrP1bJlYg2Joxxm/Q/7+KZLCVLZU+IV
	WinW2sxk0LAO0Iyyw8+EHXTGwMqNoLVAiiXYAWgrG+frkS6lwfmJDOoQ21U=
X-Received: by 2002:a05:7300:e9d6:10b0:386:bd8:7abb with SMTP id 5a478bee46e88-38a3ec64c08mr714949eec.11.1797293682697;
        Mon, 14 Dec 2026 16:14:42 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm498284eec.22.2026.12.14.16.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:14:42 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 09:16:18 +0900
To: Alison Schofield <alison.schofield@intel.com>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v1 12/14] cxl/region: Read existing extents on region
 creation
Message-ID: <ayCG0nO3LcMaO6Ob@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-13-anisa.su@samsung.com>
 <aw3zpwoNIvKDl9K_@aschofie-mobl2.lan>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw3zpwoNIvKDl9K_@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 02:07:35PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:36AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Dynamic capacity device extents may be left in an accepted state on a
> > device due to an unexpected host crash.  In this case it is expected
> > that the creation of a new region on top of a DC partition can read
> > those extents and surface them for continued use.
> > 
> > Once all endpoint decoders are part of a region and the region is being
> > created, a read of the device's extent list can reveal these
> > previously accepted extents.
> 
> 
> The subject and this paragraph say the read happens at region creation,
> while a later paragraph says it is "not at region creation" but at the
> cxl_dax_region probe, which also runs again on every dax_cxl bind.
> Could the subject and this paragraph match that (which is the correct
> statement because dax_cxl driver probes later and async)
> 
Oops, edited commit message title to "Read existing extents on cxl_dax
region probe"

And the above paragraph now says "The dax_region device probes asynchronously,
so the extent list is read from the cxl_dax_region probe, on every bind of
the dax driver instead of at region creation".

> 
> > 
> > CXL r4.0 Section 8.2.10.9.9.2 specifies the mailbox call Get Dynamic
> > Capacity Extent List for this purpose.  The call returns all the extents
> > for all dynamic capacity partitions, so only the extents inside the
> > region's decoder DPA range are accepted.  The rest belong to other
> > regions, or to partitions Linux does not map, so are not tracked on the
> > current region.  If the fabric manager is adding extents to any DCD
> > partition, the extent list for the recovered region may change; the
> > generation number changing between queries is detected and the read is
> > retried.
> > 
> > The dax_region device probes asynchronously, so the extent list is
> > read from the cxl_dax_region probe, not at region creation.  Onlining
> > a recovered group attaches its devres teardown to the dax_region
> > device, and devres present before a probe starts makes the driver
> > core refuse to bind ("Resources present before probing").
> > 
> > The same asynchrony means the region can detach its decoder before or
> > while the probe runs, and the scan needs that decoder throughout: its
> > DPA range filters the extent list, and every recovered extent is
> > resolved through it back to the region.  So cxl_dax_region_alloc()
> > records the decoder in cxlr_dax->cxled with a reference, which keeps
> > it valid until the dax_region is released.  A detach mid-scan then
> > just makes the remaining extents resolve to no region, and the group
> > is released back to the device.
> 
> 
> wrt a detach mid-scan...I don't think that is true if the decoder is
> attached to another region while the scan runs. The extents then
> resolve to that region instead.
> 
Darn... fixed in v2.
v2 gets the region and DPA locks before the scan, so the decoder
can't be detached or re-attached during the scan. After the locks are
acquired but before the scan starts, check that the region is still the
same as the original and the decoder hasn't been detached:

if (cxled->cxld.region != cxlr_dax->cxlr || !cxled->dpa_res)
	return -ENXIO;
> snip
> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> snip
> 
> > @@ -230,7 +230,7 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
> >  			       struct cxl_extent *extent,
> >  			       struct cxl_endpoint_decoder **out_cxled,
> >  			       struct cxl_dax_region **out_cxlr_dax,
> > -			       struct range *out_ext_range)
> > +			       struct range *out_ext_range, bool existing)
> >  {
> >  	u64 start_dpa = le64_to_cpu(extent->start_dpa);
> >  	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
> > @@ -271,6 +271,17 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
> >  	if (!cxlr || !cxlr->cxlr_dax)
> >  		return -ENXIO;
> >  
> > +	/*
> > +	 * New adds wait for a bound dax driver that has read the device's
> > +	 * pre-existing extents, so a tag already in use is never added twice.
> > +	 */
> 
> 
> Same as Sashiko here wrt a decoder re-attached to another region while
> this scan runs.
> 
same as above: The region and DPA locks are held during the scan, the
decoder is the dax region's own pinned reference, and the scan bails
with -ENXIO if that decoder no longer belongs to the region.

> snip
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> snip
> 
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
> 
> 
> Same as Sashiko here, on releasing DPA the host has just onlined. On the
> Add path the same group would only be left out of the response. Should
> recovery drop such a group not just release it?
> 
A recovered group that fails validation is released back to the device,
not dropped, because the device already counts it as the host's (there
is no Add response to withhold), and hasn't been onlined yet (not in
use). The exception is a recovered group that for whatever reason
overlaps or duplicates a range onlined for another region. It gets
dropped from the release response with an error, since that would drop
capacity being used elsewhere.

> 
> snip
> > +static int cxl_read_extent_list(struct cxl_memdev_state *mds,
> > +				const struct range *dpa_range,
> > +				struct list_head *existing)
> > +{
> 
> snip
> 
> > +		dev_dbg(dev, "Got extent list %d-%d of %d generation Num:%d\n",
> > +			current_index, total_read ? total_read - 1 : 0,
> > +			current_total, current_gen_num);
> 
> 
> Use %u for these u32's to be consistent w other msgs in this func.
> 
Applied

> 
> > +
> > +		if (current_gen_num != initial_gen_num || total_expected != current_total) {
> > +			dev_warn(dev, "Extent list change detected; gen %u != %u : cnt %u != %u\n",
> > +				 current_gen_num, initial_gen_num,
> > +				 total_expected, current_total);
> > +			return -EAGAIN;
> > +		}
> > +
> > +		/* No progress with more expected: a buggy device would loop forever. */
> > +		if (!nr_returned && total_expected > total_read) {
> > +			dev_warn(dev, "Device returned 0 of %u remaining extents\n",
> > +				 total_expected - total_read);
> > +			return -EIO;
> > +		}
> > +
> > +		for (int i = 0; i < nr_returned ; i++) {
> 
> stray space before ;
> 
Oopsie, fixed.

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
> 
> Same as Sashiko here wrt a tag group split by the per-extent filter.
> There look to be 2 more beyond what Sashiko notes:
> - an extent that only partly overlaps this decoder is not recovered
> nor released
> - a failed partial release is logged only with dev_dbg(), so those
> extents stay accepted on the device with no host tracking
> 
Fixed in v2: the scan now looks at tag groups instead of individual
extents.

An extent that overlaps multiple decoders now causes the whole group to
be released, with dev_err if the release fails.

> > +			if (rc)
> > +				return rc;
> > +		}
> > +
> > +		current_index += nr_returned;
> > +	} while (total_expected > total_read);
> > +
> > +	return 0;
> > +}
> > +
> > +static int __cxl_process_extent_list(struct cxl_endpoint_decoder *cxled)
> > +{
> > +	struct cxl_memdev_state *mds = cxled_to_mds(cxled);
> > +	struct range dpa_range;
> > +	LIST_HEAD(existing);
> 
> 
> How about making this less confusing w some renaming -
> Here "existing" is the list, but in cxl_add_pending() and the functions
> it calls the same name is the bool flag, so the call below reads as
> cxl_add_pending(mds, &existing, true), with "existing" meaning two
> things. How about LIST_HEAD(recovered) instead ?
> 
Applied, now uses LIST_HEAD(recovered).

> snip
> > +/**
> > + * cxl_process_extent_list() - Read existing extents
> > + * @cxled: Endpoint decoder which is part of a region
> > + *
> > + * Issue the Get Dynamic Capacity Extent List command to the device
> > + * and add existing extents if found.
> > + *
> > + * A retry of 10 is somewhat arbitrary, however, extent changes should be
> > + * relatively rare while bringing up a region.  So 10 should be plenty.
> > + */
> > +int cxl_process_extent_list(struct cxl_endpoint_decoder *cxled)
> 
> 
> I believe noted also in Patch 4. Spec says reread the extent list
> on overflow, but we don't yet. Is that planned?
> 
I missed that. Added new patch "cxl/mem: Read the extent list when the
DC event log overflows"

If aborts any chain that is in progress an issues Get Extent List to
sync wit the device. If the extent list returned by the device is
missing some capacity we are tracking, we panic().

> snip
> > diff --git a/drivers/cxl/core/region_dax.c b/drivers/cxl/core/region_dax.c
> snip
> 
> > index 790176a8aadd..816386301b80 100644
> > --- a/drivers/cxl/core/region_dax.c
> > +++ b/drivers/cxl/core/region_dax.c
> > @@ -13,6 +13,8 @@ static void cxl_dax_region_release(struct device *dev)
> >  {
> >  	struct cxl_dax_region *cxlr_dax = to_cxl_dax_region(dev);
> >  
> > +	if (cxlr_dax->cxled)
> > +		put_device(&cxlr_dax->cxled->cxld.dev);
> >  	xa_destroy(&cxlr_dax->dc_extents);
> >  	ida_destroy(&cxlr_dax->tag_group_ida);
> >  	kfree(cxlr_dax);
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
> 
> 
> cxled cannot be null if first test passes. How about:
> 	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM) {
>                 cxlr_dax->cxled = p->targets[0];
>                 get_device(&cxlr_dax->cxled->cxld.dev);
> 	}
> 
Done

> snip
> > diff --git a/drivers/dax/cxl.c b/drivers/dax/cxl.c
> snip
> 
> >  static int cxl_dax_region_probe(struct device *dev)
> >  {
> >  	struct cxl_dax_region *cxlr_dax = to_cxl_dax_region(dev);
> > @@ -15,6 +21,7 @@ static int cxl_dax_region_probe(struct device *dev)
> >  	struct dev_dax_data data;
> >  	resource_size_t dev_size;
> >  	unsigned long flags;
> > +	int rc;
> >  
> >  	if (nid == NUMA_NO_NODE)
> >  		nid = memory_add_physaddr_to_nid(cxlr_dax->hpa_range.start);
> > @@ -29,11 +36,17 @@ static int cxl_dax_region_probe(struct device *dev)
> >  	if (!dax_region)
> >  		return -ENOMEM;
> >  
> > -	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM)
> > +	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM) {
> > +		/* Recover extents the device still holds for this region */
> > +		rc = cxl_region_add_existing_extents(cxlr_dax);
> > +		if (rc)
> > +			goto err_remove;
> > +
> 
> Should a failed scan fail the whole probe?
> 
Yes, v2 fails the probe if the scan fails

> 
> >  		/* Add empty seed dax device */
> >  		dev_size = 0;
> > -	else
> > +	} else {
> >  		dev_size = range_len(&cxlr_dax->hpa_range);
> > +	}
> >  
> >  	data = (struct dev_dax_data) {
> >  		.dax_region = dax_region,
> > @@ -42,12 +55,20 @@ static int cxl_dax_region_probe(struct device *dev)
> >  		.memmap_on_memory = true,
> >  	};
> >  
> > -	return PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
> > +	rc = PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
> > +	if (rc)
> > +		goto err_remove;
> > +	return 0;
> > +
> > +err_remove:
> > +	cxl_dax_region_remove(dev);
> > +	return rc;
> 
> 
> Is a probe failure meant to give the recovered extents back?
> 
Yes, v2 registers the devres action that returns the region's groups 
(cxl_dax_region_release_extents) to the device before calling the scan
(cxl_region_add_existing_extents()). So if probe fails, recovered
extents are given back

Thanks,
Anisa
> 
> snip to end
