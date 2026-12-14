Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274727;
	b=PJ9MCBkm5ifa3CiUa42sBF6AT8PFHh7QetvRfPe8PrMXpFpRhBnVtJt7XfM46ReQEhdh
	 ljtM6dQsTJqbApUa54LdonA6nJFyDPtmybR51TtlNYZDVxQE7NLidBW0mNICq1KiQmMaC
	 bi4IKDt0KMfzCPTQvqL5vowtahzUXgDjJCHID4tCOGWx2t7VW6mDQQWX6tJfigdJwDOxT
	 fHgK+p+4E9R+Ri5PuKJS0bdv3p0kD+eAKJGwWo8CtcyOAeMoaBek37yzX+5Ljk9eoJsII
	 FGOrVU/zGqAuTWHgrlXA05Z85Vw3n2LXCO0XU4SIfYoQIIO2NFer1GGVtzxC48zgD7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=l6WAlb7pOHTNU6IJIme2CNo6BFas44S8xhVjOhntm/4=;
	b=uqmjeUpFry+UNR0HC7/z+gpJZb6we7XZk0HQfHDjPwm6bviLCRXUCj/2K1RtKCG0z13T
	 yuzadin7aQGpAmUcJTACB5pD3qBWX+jFWeNtPS1xIXsMQijoAGcHJfPAeF4MCetck4+z4
	 CpGs6TRKRQfAQZopCk2HVN4ckiAzr7r1wbsix/xrm+3ZAqfs0h0mcMi6SsGlcScHCZZ8v
	 +/NLJKGpBEYurd5+TDAOun0pzr5hASWItQyqH/ryYx/L/tBj1nFM5atqiJ6TyxAiYcill
	 pR8bIfI3NsNihn4w0OjZLGpBcD2o/xR5aJIPVRXo/TuBPbtQ/Iloqddo5e7egbTO0HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDPCB4E7;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB138606A321
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 18:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB138606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDPCB4E7
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so2330002a91.3
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 10:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274726; x=1797879526; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6WAlb7pOHTNU6IJIme2CNo6BFas44S8xhVjOhntm/4=;
        b=SDPCB4E7grqANTEy3CrYDkoP0sZ9TXx6PlHoFSkkFRZHtIPuCN7/rsTPnPfDHwS9Bt
         MaVmWe9czt6hDJLspyco69riAE/nmr1I7PdZ3dF51eT28QuHJghVR8r01fQ/SqtaQLQY
         ZRuqmoMbkD2HsSFdEl02J5O6s9dAt6je9T48DmTFUasfoPGO1oAfXkUp6eg37x9GBX0f
         f9vv56NRey5l2T+y9luYJdZz76/h9oYmLweLUoF1ug67jl+xUnjlSa4T1uwQgkkVRD5f
         GT7x0NQW6S73DyDCHy15uum4T+lGwweg2Iu0YCy8RYglB3vzDxuRZzaCRJ3P7NFjwAWZ
         +yIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274726; x=1797879526;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l6WAlb7pOHTNU6IJIme2CNo6BFas44S8xhVjOhntm/4=;
        b=ZiKiQZrRZsS4+7KI0NX2d4zsPJSsC99U9IPWGoWolkPKiyTJc5wl1uD2j3rFoXaIe4
         vYUxrIR9AXGBx8OR0WswzkP6ZqdrYr60GHvpzRihDahvCsy8BeCwLq7Ne2QMFUmmOC+X
         opp+OJCJeKojIFrAFY+tD4TGPbHj1MacMpe5oha03oFtYkAm9YmpsGpgRbbNuiizLfgK
         Exv/bNmT73HLPSk1BcIX7s7mV4i9wmOX2yOO6cyMEh3sPfGNV12/9DIfAFvhKhliDDyR
         VlUTKn2M7pGQiUrRiR9oOJV5ah1YVMRhRvJnwYGwvtTM8jYM5EsjXGcsmFhokJe0l1AS
         tOWQ==
X-Forwarded-Encrypted: i=1; AL+hErHEDcxQqpwKNE8O127FHBc9Tem92zKu//oEkSlbpQ5cradUXtfZau+qHMUZndbMcvKRKkXGn+g=@lists.linux.dev
X-Gm-Message-State: AB4q+uHndtFV+j/m7OoyJG19uyTSAHSD21dXgspJbifoN0ewg7eNXvTR
	KENqAMDERljNqAQEcaxAPQWX0k/1NQBEVlTMseQyXS0/Petb0cV4Eayl
X-Gm-Gg: AZFdTZeLBIwi9M9Yy6JMdM+GEXNFgRzuSInyTxVnxK6n1qbLrnn/NYzgQd+v14myUOK
	9BfzZ7WY32LVhhpgVeJwCb40MpjMriPrSEt9ozmMllyLhqjzcX+cIJuwuFFfgK9Ix4pVmxt8+go
	FNvyYoYklzJQHx2oiw0f5gMswbDarbErO+0huklrRAJcTYXBzl//aXiDbluYqg5QEdSeO+IVjVA
	PjNeAqiYwLBUwGPXrM2AZexvjyNLf/joXPZDlW6LaAqfHlpudWvHG0TE0oz9PDn9fs2zkvzYErr
	rG56A667HpdL/NN8M0jUrjc0mRTPFTVrOD2vopo7Zf78LpbAMIoRclV8U3kVEbD41r9+ehSj3+w
	TbJlSZKWLv/OSuxVs085hQNoDljRTJLjKFQAoeeSG3hRP3rnlJZc/zqg/DzV//n2LYZeFxpCv3V
	LUXrra1s3HGL+aLIl97cCwHMxn5/pYL+peghN5867Xby9iTBG9Moi9zR3AN61cuoK5uJX4zj43X
	QIBBcg9/5t5BpyAYhJE31/JByx/P/56/S44eH798qQfKVl2bhrYayVVXTIDYn5vml7ps2Pj6W6c
	fJ9HI1vw8j4lkXGw09IedzPSjXmh6mDr6sClXQIEHlmCP48OgDCpCYLkRos=
X-Received: by 2002:a17:90b:17c6:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b8e9fe1bbemr5024146a91.22.1797274725813;
        Mon, 14 Dec 2026 10:58:45 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5583c3sm1250755a91.1.2026.12.14.10.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:58:45 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 04:00:22 +0900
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
Subject: Re: [PATCH v1 10/14] cxl/extent: Enforce cross-region tag uniqueness
Message-ID: <ayA8xn5WaNU5bka0@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-11-anisa.su@samsung.com>
 <aw3kND2j37PJowuI@aschofie-mobl2.lan>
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
In-Reply-To: <aw3kND2j37PJowuI@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 01:01:40PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:34AM +0900, Anisa Su wrote:
> > A tag uuid identifies one allocation across all regions and memdevs,
> > but nothing checks a new group's tag against the allocations already
> > live on the host: cxlr_add_extent() only compares it with the chain
> > group being assembled.  The orchestrator owns tag allocation and is
> > responsible for global uniqueness, but if a firmware bug or other issue
> > causes a repeated tag, the kernel should also reject it.
> > 
> > Add a host-wide list of live tag groups with non-null uuids.  Null uuids
> > are skipped because untagged extents are not associated with a single
> > logical allocation.
> > 
> > Check the list during tag group validation and return -EEXIST if the tag
> > is already live on the host via cxl_tag_already_committed().  New tags
> > are inserted to the list via cxl_tag_register(), which inserts atomically
> > under cxl_tag_lock.
> 
> "is already live on the host via cxl_tag_already_committed()" reads as
> if the tag were live via that function.  Maybe better as ...
> 
>   Reject a group during validation if its tag is already live on the
>   host.  Register a tag when its group is allocated.
> 
> snip
> 
Reworded to your suggestion

> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> > index 334a97ab583d..4a59db823af4 100644
> > --- a/drivers/cxl/core/extent.c
> > +++ b/drivers/cxl/core/extent.c
> > @@ -6,6 +6,54 @@
> >  
> >  #include "core.h"
> >  
> > +/*
> > + * Host-wide list of live tag groups with non-null uuids: a tag uuid
> > + * identifies exactly one allocation across all regions and memdevs.
> > + * The orchestrator owns tag allocation; this rejects a repeated tag
> > + * from a firmware bug or other issue.  Untagged (null uuid) extents are
> > + * not tracked: they are not associated with a single allocation.
> > + */
> > +static DEFINE_MUTEX(cxl_tag_lock);
> > +static LIST_HEAD(cxl_tag_groups);
> > +
> > +static int cxl_tag_register(struct cxl_dc_tag_group *grp)
> > +{
> > +	struct cxl_dc_tag_group *g;
> 
> Everywhere else in extent.c a struct cxl_dc_tag_group pointer is called
> @group. Can cxl_tag_register() and cxl_tag_unregister() use @group too?
> 
Yep, replaced @grp with @group
> 
> > +
> > +	if (uuid_is_null(&grp->uuid))
> > +		return 0;
> > +
> > +	guard(mutex)(&cxl_tag_lock);
> > +	list_for_each_entry(g, &cxl_tag_groups, registry_node)
> > +		if (uuid_equal(&g->uuid, &grp->uuid))
> > +			return -EBUSY;
> > +	list_add_tail(&grp->registry_node, &cxl_tag_groups);
> > +	return 0;
> > +}
> > +
> > +static void cxl_tag_unregister(struct cxl_dc_tag_group *grp)
> > +{
> > +	if (uuid_is_null(&grp->uuid))
> > +		return;
> > +
> > +	guard(mutex)(&cxl_tag_lock);
> > +	list_del(&grp->registry_node);
> > +}
> > +
> > +bool cxl_tag_already_committed(const uuid_t *tag)
> > +{
> > +	struct cxl_dc_tag_group *g;
> > +
> > +	if (uuid_is_null(tag))
> > +		return false;
> > +
> > +	guard(mutex)(&cxl_tag_lock);
> > +	list_for_each_entry(g, &cxl_tag_groups, registry_node)
> > +		if (uuid_equal(&g->uuid, tag))
> > +			return true;
> > +	return false;
> > +}
> 
> 
> already_commited not really true. The list also holds groups still
> being assembled. Wondering if this check is needed, because 
> cxl_tag_register() arleady refuses dup tag under same lock.
> 
cxl_tag_already_committed() is dropped. v1 had a per-region xarray of
extents and a host-wide list of oneline tags, which could disagree. In
v2, that is replaced with a single list of online groups (no more
per-region xarray).
> 
> > +
> >  static struct cxl_dc_tag_group *to_dc_tag_group(struct device *dev)
> >  {
> >  	return container_of(dev, struct cxl_dc_tag_group, dev);
> > @@ -15,6 +63,7 @@ static void dc_tag_group_release(struct device *dev)
> >  {
> >  	struct cxl_dc_tag_group *group = to_dc_tag_group(dev);
> >  
> > +	cxl_tag_unregister(group);
> >  	xa_destroy(&group->dc_extents);
> 
> 
> Should the tag be unregistered when the group is torn down, rather than
> when its memory is freed? Thinking about deferred release in Patch 6.
> 
Yes, tags are now unregistered at teardown, rather than from the device
release.

> snip
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> snip
> 
> > @@ -1640,6 +1640,22 @@ static int cxl_validate_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> >  	struct device *dev = mds->cxlds.dev;
> >  	struct cxl_extent_list_node *pos;
> >  
> > +	/*
> > +	 * Cross-More-chain uniqueness.  A non-null tag seen in this group must
> > +	 * not already correspond to a committed tag group anywhere on this
> > +	 * host.  More=0 was supposed to close that allocation, and tag uuids
> > +	 * must be unique across all regions and memdevs (the orchestrator owns
> > +	 * assignment per spec).  Either constraint failing — same chain
> > +	 * redelivered, or two distinct allocations colliding on the same uuid —
> > +	 * is a firmware/orchestrator bug; reject the whole group.
> > +	 */
> > +	if (cxl_tag_already_committed(tag)) {
> > +		dev_warn_ratelimited(dev,
> > +				     "Tag %pUb: dropping group, tag already committed (firmware/orchestrator bug)\n",
> > +				     tag);
> > +		return -EEXIST;
> > +	}
> 
> Does spec require a tag to be unique across all memdevs of a host?
> Where is that section? If it's not 'per spec', let's say so.
> 
There may or may not have been an ECN in a workgroup that clarifies
this. I'll fwd to you

Thanks,
Anisa
> 
> > +
> >  	/* Sequence-number integrity */
> >  	if (cxl_check_group_seq(dev, tag, group, shareable))
> >  		return -EINVAL;
> > diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
> > index f7d7749d704c..79f5773f8f81 100644
> > --- a/drivers/cxl/cxl.h
> > +++ b/drivers/cxl/cxl.h
> > @@ -642,6 +642,8 @@ struct cxl_dax_region {
> >   *		allocations.
> >   * @nr_extents: live count of dc_extents in the group; the group is freed
> >   *		when the last dc_extent device is released.
> > + * @registry_node: anchor in the host-wide non-null-tag registry that
> > + *		enforces tag uuid uniqueness across all regions and memdevs.
> >   */
> >  struct cxl_dc_tag_group {
> >  	struct device dev;
> > @@ -649,6 +651,7 @@ struct cxl_dc_tag_group {
> >  	uuid_t uuid;
> >  	struct xarray dc_extents;
> >  	unsigned int nr_extents;
> > +	struct list_head registry_node;
> >  };
> >  
> >  bool is_dc_extent(struct device *dev);
> > -- 
> > 2.43.0
> > 
