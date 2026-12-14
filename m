Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287032;
	b=u4E5AIXfYnTouZmo0BVQw86/SL3mYWPmBI5k+94+lG9xGoaHQIcpjhENUf6GeidPYlFi
	 MPi0oGSrWwvPJ/XFyzGAFFIdAmbvRdpHW4qCONvNRMn/nUjn/pcfiV+0LGDtO+Mv8WRV2
	 uNi76VnAOgpzoRXqPsSNxBRvY4K9QT5WSCwUQSaVgDFMegtERU8x6WDeity8GQId2sBn8
	 jn7iog07D4X/xlj3W6ua8Y8c41gkVa/qVqZU2uB8vwLf2NatbgvbBY7W1XhS1+vgOED/K
	 1TmG1ap76LsKOQT6EFaIloNMjjl4TGFEIZKejwtDtNG6+RlUfh1oE+Wmuf1h6GFeivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KdZiR2ypNO80fxT9GfKCeqNDB0KwUjCXJZiBEigNbho=;
	b=VJVq8ZyWbWhjAQN8Gy43sMsG8kYSCBAGVydyUBnu29nZnQoYvoiqR6GYq1JOSsMvcbSP
	 TG5uJrVOwraSFOQtOs38PpJy147rWYzNvig+kZWUeFBdAmdkugO0w7X7Mvod/N/eyWOnB
	 OeqDtCZO3whhYfzLPTCFfTnTMGULVfseRohoyRhOpe2xyQUapBoPOMwNE/feNT61GL9yM
	 eMmYLe74/XoezPXjRIs7iKrPnensk5xh7Hx2Xf2j6Oq7AKXKa+DvRGt2mGbxnznDMHf3l
	 ZoAK21IttkHYrUWeVTbggzxDL1646qVKw7/pXsCtTKFIRxLBcNVu2g8NnaQMLEhsSOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTVHGvNV;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618C4606A321
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 22:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 618C4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTVHGvNV
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso96391eec.0
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 14:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287031; x=1797891831; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KdZiR2ypNO80fxT9GfKCeqNDB0KwUjCXJZiBEigNbho=;
        b=bTVHGvNVEr5ELkW2oOd7hwvOG4D1xCdV3hLKIq3WvqhHgQFmokLMeuAP7Qayj4SUjN
         IptSrsoOc7cYZneMFx5TQPHRKP5NrbXhF6NdILh2xBrTR6M8brKz5v++Yf4TyoCvzOKL
         UZcP61JqnHacOpfoYHZc6ZzKvVCaKEsAvwLKK/yG1ESpoG0NbD5q+zfFtWpYoWi8757+
         Tcft560Eqoc85dA8pRGeInOmTvU01HKwXTfDCr0Yn1BAbeXQEI8RD/A1qGx1tEjdEAqT
         XFbjBSclRlcaoClE7F8fkP3gsWUlq/Y76xP4M1NbIw/AEvUs3jkvsOb88ea4GmrRGcYt
         A6xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287031; x=1797891831;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdZiR2ypNO80fxT9GfKCeqNDB0KwUjCXJZiBEigNbho=;
        b=uV9SUzxkRl+T75u7lmFBydZ2rShQ3D6AUF7sxnFRn/JfLwmC3AFul9uiHLI7wBGKWj
         52kM5Ntw+V7VrRvVQPsOyRyZ6JWphSjg1JOgq4uvVYqkz3aTI0DTbP6mIn48It67Q+0j
         VN9KX1e2Ge605xsA8D06996/HKOKpUpSQKr11J3SvANviNtUImWWoXvrvpXFTb0n4xkY
         XIsCO17JIxI4WYRK+x8FK7S00dTRaHNfHDZ09EtHJZsqJouFHuahLjcgrRgCJqf+UoFz
         jwbc0B63QgRlhd0KPgynLyyLMv7XRCaN1WzLkTQAJsu76mAxQjKm+qlt6fRYFvEE6EFI
         BvOg==
X-Forwarded-Encrypted: i=1; AL+hErF8X6Vw7q5KpPzfTyh1pmdz1awYmC6VrJrZQ8H77hoRR2oLEKrh+RKMj8H99JQGAwqlsdgHzh8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFcVOgLbiwuL12V5AI7lqo6qQsMGGd/PHkbfFtZqMYgA40kRieu
	fiG0NfLJulVaXninkSzc9BbL8bCU258Q3ihCYRAApJE4Ubxy62imKFv5
X-Gm-Gg: AZFdTZeNKgXMp+ZkDSb2QpKuzxOpeDlJ55q0gS5TLJ/3M3gEd05kokWiN77Rtb+Rz5+
	EbQiQ/+1eMu0g/dmeykaEZrZhe+8d9zj5tMox6YlFQ4KPsxiJKLeviyUkeNKrSOcDryMIHNGaUi
	3V35uJZlu0AmUb+0dReE8QyNJvQyKLNLjB/kczWebN+j8wWsn8Qci6vb/ySOd3mjW1BP8v9Z+yk
	curgFPwyheLxlLgUZFs2V6tqwxlZfyPyK20w1BBBqQVc8MYYv2mPr+bmb+2vKdDt4zhQ+vRUAjg
	hqD8xgNmQvtOyNEgkb475raz4JBJZ89xOQLui2skiJxg1fcEU3LSB4A0urgodmo5oo+NoOaobdS
	M5r3sl26vs3jYKMyQjprRXylyJag8/ScaMGQ1Bp4ClG34zju8OzhL9SvDjyy++VJhKMst/rvqHv
	OCqVcfRKsl88ZXOI1XiGN8wxj4pDGN4xCvqu8Kb4/SIByM31U2OysEkCq7MGek7d8IZ4rQTFpaB
	0vLUiffYeGPqaGW6KpN8aZKzL8/dq8Qi+Onao++9i2ZSv5dJtcAV3rdUH4M/doQ1uXLQlvIPAnm
	TXqaKSAFvYpu+jJ/Ilp8SDaVck1sN/edNSaisYQKmKEtsYE1iMo2vPYDWSo=
X-Received: by 2002:a05:7300:50d:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a4081f695mr216471eec.1.1797287030938;
        Mon, 14 Dec 2026 14:23:50 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm27751425eec.5.2026.12.14.14.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:23:50 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 07:25:27 +0900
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
Subject: Re: [PATCH v1 11/14] cxl/extent: Handle DC Release Capacity events
Message-ID: <ayBs14nWa-XheRIb@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-12-anisa.su@samsung.com>
 <aw3rLA_9Edd97CxL@aschofie-mobl2.lan>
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
In-Reply-To: <aw3rLA_9Edd97CxL@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 01:31:24PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:35AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Replace the ack-all stub for Release Capacity chains with the real
> > teardown.
> > 
> > Similar to add capacity events, Release Capacity records arrive as a
> > More-chain and are staged in mds->dc_chain until the chain closes;
> > a chain whose closing record never arrives is dropped by the 20s
> > watchdog without a response.
> > 
> > A tag group is one logical allocation, so a well-behaved fabric manager
> > is expected to release all members of a tag group together.  However,
> > CXL r4.0 Section 8.2.10.9.9.4 permits the host to issue an "unsolicited
> > release" of extents not corresponding to any event.  So as a generous
> > policy, the kernel releases all members of a tag group upon receiving a
> > Release Capacity record containing any member of the group.
> > 
> > Extents are matched to what the host owns by DPA range and tag.  An
> > extent not matching any host-owned extent is acknowledged for release
> > so the device knows the host is not using it.  An extent that overlaps
> > owned capacity without matching any host-owned extent by tag and DPA is
> > left out of the response so the device keeps the capacity for the host
> > and must retry.
> 
> Should this also mention that an extent is left ouf of the response
> when the cache invalidation fails and if -EBUSY (dax_region's unbind
> already owns teardown).
> 
Yes, added to commit message.

> snip
> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> snip
> 
> > +int cxl_resolve_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
> > +		       struct cxl_region **cxlrp,
> > +		       struct cxl_dc_tag_group **groupp)
> > +{
> > +	u64 start_dpa = le64_to_cpu(extent->start_dpa);
> > +	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
> > +	struct cxl_endpoint_decoder *cxled;
> > +	struct cxl_dax_region *cxlr_dax;
> > +	struct dc_extent *dc_extent;
> > +	struct cxl_region *cxlr;
> > +	struct range dpa_range;
> > +	unsigned long idx;
> > +	uuid_t tag;
> > +
> > +	*cxlrp = NULL;
> > +	*groupp = NULL;
> > +
> > +	dpa_range = (struct range) {
> > +		.start = start_dpa,
> > +		.end = start_dpa + le64_to_cpu(extent->length) - 1,
> > +	};
> 
> 
> Same as Sashiko here wrt a release record w length 0 or a wrapped end.
> 
fixed in v2: length 0 or wrapped around end is refused with -EINVAL and
cxl_rm_pending() drops them from the response so they are not acked for
release.

> 
> > +
> > +	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
> > +	if (!cxlr)
> > +		return -ENXIO;
> > +
> > +	cxlr_dax = cxlr->cxlr_dax;
> > +	if (!cxlr_dax)
> > +		return -ENXIO;
> 
> 
> Same as Sashiko and Richard here wrt releases acknowledged while the
> region is being torn down.
> 
In v2, groups are found from the host-wide tag group list instead of
through cxlr->clxlr_dax, which gets cleared by teardown.
cxl_rm_pending() acquires cxl_rwsem.region read lock while teardown
acquires write lock. So one must finish before the other.

> 
> > +
> > +	import_uuid(&tag, extent->uuid);
> > +
> > +	/* RCU keeps entries live during the walk; teardown happens later. */
> 
> 
> Is above comment accurate? The group is freed w kfree() so does RCU keep
> dc_extent->group live?  (I think) same as a Sashiko raised issue.
> 
No more deferred release in v2, so this comment is also gone.

> 
> > +	scoped_guard(rcu) {
> > +		xa_for_each(&cxlr_dax->dc_extents, idx, dc_extent) {
> > +			if (dc_extent->cxled != cxled)
> > +				continue;
> 
> 
> Can this lookup miss an extent whose tag group belongs to another
> region? W the 2-regino tag group raised in Patch 6, every member is
> stored in the first regions dc_extents.
> 
Since v2's lookup now goes through every group of the memdev, an extent
whose group lives in another region is found.

> 
> > +			if (!range_overlaps(&dc_extent->dpa_range, &dpa_range))
> > +				continue;
> > +			if (!range_contains(&dc_extent->dpa_range, &dpa_range))
> > +				return -EINVAL;
> > +			if (!uuid_equal(&dc_extent->group->uuid, &tag))
> > +				return -EINVAL;
> > +			*cxlrp = cxlr;
> > +			*groupp = dc_extent->group;
> > +			return 0;
> > +		}
> > +	}
> > +	return -ENXIO;
> > +}
> > +
> > +/**
> > + * cxl_release_tag_group() - tear a tag group down for a device release
> > + * @cxlr: region owning the group
> > + * @group: the group to release
> > + *
> > + * The caller acknowledges the group to the device as a whole; the group is
> > + * dropped without a Release DC of its own.
> > + *
> > + * Return: 0 when the group is gone, negative when the caller must leave it
> > + * intact and let the device retry.
> > + */
> > +int cxl_release_tag_group(struct cxl_region *cxlr,
> > +			  struct cxl_dc_tag_group *group)
> > +{
> > +	int rc;
> > +
> > +	/*
> > +	 * Invalidate CPU caches for the region before releasing the capacity
> > +	 * back to the device so it cannot reassign the range while stale
> > +	 * cached data lingers.  On failure do not release: leave the tag
> > +	 * group intact and let the device retry.
> > +	 */
> > +	rc = cxl_region_invalidate_memregion(cxlr);
> > +	if (rc)
> > +		return rc;
> 
> 
> On a host without cache invalidation support, like a guest without
> CONFIG_CXL_REGION_INVALIDATION_TEST, this always fails, so every
> device-initiated release is held forever and each Release Capacity chain
> WARNs. Teardown on the same host releases anyway, as raised on patch 6.
> 
> What is the policy we want here?
> 
For v2:
cxl_dax_region_probe() refuses to bring up a DC dax region at all if
!cpu_cache_has_invalidate_memregion(), specifically the existing extent
scan from probe checks it.

For device-initiated release, if cache invalidation, we hold onto the capacity
and wait for the device to retry.

For region teardown, we release regardless because region teardown
can't be refused. Then we're basically screwed but realistically cache
invalidation shouldn't fail if it's supported?

> > +
> > +	/*
> > +	 * An unbinding dax region has already collected the group's devres
> > +	 * teardown; let that finish the release rather than race it.
> > +	 */
> > +	if (!rm_tag_group(group))
> > +		return -EBUSY;
> > +	return 0;
> > +}
> > +
> >  /* The group's device may already be visible: readers walk the xarray under RCU */
> >  static void cleanup_pending_dc_extent(struct dc_extent *dc_extent)
> >  {
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index 0fa501f5800c..c3236fe9e7c5 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> > @@ -1747,6 +1747,109 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
> >  				    pending, total_accepted);
> >  }
> >  
> > +/*
> > + * Tear @group down and queue every member on @acks.  Members are queued
> > + * before rm_tag_group() frees them; on failure nothing is queued and the
> > + * group stays intact for the device to retry.  Returns the number queued.
> > + */
> > +static int cxl_release_group(struct cxl_region *cxlr,
> > +			     struct cxl_dc_tag_group *group,
> > +			     struct list_head *acks)
> 
> 
> Tidying up needed here. We've got several release group functions now
> that are not so crisp in what they actually do:
> 
> memdev_release_group()   sends a Release DC for the group
>                          (maybe cxl_send_group_release())
> cxl_release_group()      tears the group down and queues its extents
>                          for the chain's Release DC
>                          (maybe cxl_queue_group_release())
> cxl_release_tag_group()  flushes caches, then tears the group down
>                          (maybe cxl_flush_rm_tag_group())
> rm_tag_group()           only tears the group down
>                          (maybe cxl_rm_tag_group())
> 
Applied your suggestion for cxl_send_group_release() and
cxl_rm_tag_group().
Rather than invalidate the region's cachelines for each tag group, v2
has cxl_rm_pending() process the entire pending release list in one go,
then invalidate the cachelines once for all tag groups, so
cxl_flush_rm_tag_group() is not applied.

for cxl_release_group() (which you suggested renaming to
cxl_queue_group_release()), I renamed to stage_group_release(), since
it's static to mbox.c and is consistent with other stage_*() helpers for
adding capacity.

> > +{
> > +	LIST_HEAD(members);
> > +	int cnt, rc;
> > +
> > +	cnt = stage_group_release(group, &members);
> > +	if (cnt < 0)
> > +		return cnt;
> > +
> > +	rc = cxl_release_tag_group(cxlr, group);
> > +	if (rc) {
> > +		drop_extent_group(&members);
> > +		return rc;
> > +	}
> > +
> > +	list_splice_tail(&members, acks);
> > +	return cnt;
> > +}
> > +
> > +/*
> > + * Flush a staged Release chain.
> > + *
> > + * A tag group is one logical allocation: naming any extent of a group
> > + * releases the whole group, and members the chain did not name go back as
> > + * an unsolicited release (CXL r4.0 9.13.3).  Each extent is decided on its
> > + * own, so a group that refuses teardown, or an extent that overlaps owned
> > + * capacity without naming an owned extent, is held for the device to retry
> > + * while the rest proceed.  Extents the host is not tracking at all (no
> > + * region, no dax region, or nothing owned in range) hold no capacity here
> > + * and are acknowledged as named.
> > + *
> > + * Everything released is acknowledged together in the Release DC response
> > + * once the chain is flushed (split across More-chained commands when the
> > + * list outgrows the mailbox payload), so a sharable tag is always returned
> > + * whole (CXL r4.0 8.2.10.9.9.4).
> > + */
> > +static int cxl_rm_pending(struct cxl_memdev_state *mds)
> > +{
> > +	struct list_head *pending = &mds->dc_chain.pending_extents;
> > +	struct device *dev = mds->cxlds.dev;
> > +	struct cxl_extent_list_node *pos, *tmp;
> > +	LIST_HEAD(acks);
> > +	int cnt = 0, rc;
> > +
> > +	/* cxl_resolve_extent() -> cxl_dpa_to_region() walks every decoder's dpa_res */
> > +	guard(rwsem_read)(&cxl_rwsem.region);
> > +	guard(rwsem_read)(&cxl_rwsem.dpa);
> > +
> > +	/* Untracked first, before a teardown below makes a sibling look untracked */
> > +	list_for_each_entry_safe(pos, tmp, pending, list) {
> > +		struct cxl_dc_tag_group *group;
> > +		struct cxl_region *cxlr;
> > +
> > +		if (cxl_resolve_extent(mds, pos->extent, &cxlr, &group) != -ENXIO)
> > +			continue;
> > +		list_move_tail(&pos->list, &acks);
> > +		cnt++;
> > +	}
> 
> 
> Should the owned groups get a Release DC of their own? That way a bad
> untracked entry can only cuase its own cmd to be rejected.
> 
Hm... it didn't seem worth it to me to issue N mailbox commands + 1 for
any untagged capacity since this is all done under the cxl_rwsem.region
lock.

v2 tries to minimize the blast radius by allocating the response payload
before tearing any groups down, so -ENOMEM can't strand the capacity. if
the device refuses the mailbox itself, we report an err, but it's
recoverable: we ack the next attempt to release that range since we've
already torn down the group.

Let me know if you disagree.

Thanks,
Anisa
> snip to end
