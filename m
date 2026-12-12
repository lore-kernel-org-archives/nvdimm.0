Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037120;
	b=iB+UQzgcPuqkIA993h+VSoa704jd5Sa4HnkKGugJs62fcp1c6qNdeBibfFMKKfwZwupK
	 sx1kFn97piYT62hK3EyED+Bje5dgbL0mMU+dKJ1On4+5JBHVp1+OQnlatmD+Dx+0r9m+a
	 o0kJgbNePjY7EKA1d3jy8OmPWn929QeoSM3gQvpJ8+xDu7S3fllAiw6SMZFizzdXtzaoJ
	 o0XhIszpw6cjwYRSGIraoAA1pNVH6uP6DmrySDaXNxx4RFq11Yp4yu/EAIGdDNPY3xqYM
	 NeqygFCfFyB7Fy2IsnuKqjcBAFlexAe/G7EkJnLTc/RXPpJ4rjolvezBdk6L5WuzLYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=IOawts4u2kYJaAfjMRa9XYl1/A16wwFQt2V8E09vHOM=;
	b=5KCksmWwbQI9IiczhxKkRph5b+2/guu++Uu411eWIn/U6rrAGIB72g75DMHElS6hn4Vk
	 mjgizrDgHhw1P3u5KVLcMaayMQ7sB4t7BscOc4sQqJ634JvD3z/MJ5hx+lHSZcsj5U08c
	 e/HrlJRyfnkfNbgzIMF+Eb2BurlfS2Y1Qhxq/qVxVwvWwrfVYgLdZaExGWKbb1p8IHWxO
	 ntKOANHBu2CVhNgYJRC34qakg9BRzEmViiRRrngM2PQktTE7mx6m5bEuaKRBU1DXoOsd8
	 5Q4ZTlehXsO9OSJRTZVAeABm9pH1rJGqLYaexrMarhnzyph3EiHy/SfvQceaXz/fTZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS8FoQSU;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95F2606A31A
	for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 00:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS8FoQSU
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3464526eec.0
        for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 16:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037119; x=1797641919; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IOawts4u2kYJaAfjMRa9XYl1/A16wwFQt2V8E09vHOM=;
        b=jS8FoQSUOLY1nikzbTJ5i0gR8iA5qdV2m8YtU6kiyqvcdDtWT335/IgirKKqWQKJ1Y
         e3SZNY5ZwXEN2tB7+iagzsODqusox43LJfYFOhyeawHRZaRzUY2kTmdUoRp/R+lY0aSa
         pt2EA8u3koAlWv85+ECyvROXLmulx0YwALxrYF0CuPf52jdNTtb7pdNQD7kI8uKtAFzB
         4ICY/ZC+M5qvGd+lXj1S/BZss5Y7wvrdqr/lflJocTViH3lgOc8/lQcBB/73sfVzYiEz
         DZy5jxLopTH69L6/ctIP22+eblIXmOxbTn0MjVvJfhBtuqpBymZ2Q58BsRq9JJ9VK7xC
         dxsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037119; x=1797641919;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IOawts4u2kYJaAfjMRa9XYl1/A16wwFQt2V8E09vHOM=;
        b=0NMiIpJZKpgd7+Y9u2QijH1uXKG7lJJaQNcdc2RqoSB3dxDltu4ZkOU9STt8eLM++M
         qqBmrzAQRwzBYrbMN3h/Vge4HnVjYDqgbBVrXsggmW5V3v4Z3DO+6Rt3DTWlocty2MQr
         xeSG/W3x4cOCyeTGevsUkZ6U6XZw4vmbpVj3xC8Djiqxprk40Zus+pwaRbwGYAQ3e7G/
         Dvu7xq3KUowxz0OR5exrE3u5qDv5/AHUK4lnW63dJnlUaDoRJvjZn1w+8HLYkAUMjzsZ
         VyV6O3YoMW0701DKz54w3j54QC7ycJ4HQB1bHv3V2biXTLiv6aOy4y/1u2EA1MLiMnpv
         wTCg==
X-Forwarded-Encrypted: i=1; AL+hErHFd92wrxcfrU7J5n0D7eRsj33vQX1GKMUm5kk6lTp2grSbj3L3+FMl+mgJ7T8h5jXC8l7GeTY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEpDwq/BDEBlzX/rVriCAiE9DuS/QpZSATfiB2zUxcdM4enChTC
	T7dNxL9gVX2qIbwDUXmEqseSk1ctCQT3XBcFAa7nVI6kvQmz5UE8xMLf
X-Gm-Gg: AZFdTZfWop4iNJ/tL6sk8ejzzdlT/HFRszOtQbVzJZjiW/tQIpPNzdAk2S2u6GEflFf
	QBlMvUY+QoqZ3O0vTVhzBeX8x4VnyibnpVjPwRdTO2zaho2BnjWjiBr/ql0uhjRlnTu40QPmoNb
	ayu0UkYcsUuD30vmM/AyhckybCvilWMSAavINBG409/KK3tRKht/3TlScZ1kpLVCYHb0PSXxgNB
	np7KlKnomg1U8rc88oBInCnbcJJWw4fN02ze+80pzQI2a3qtwwdAd6IJW/xEzulVbut6q3L0sEX
	ZC2A44F+E9Amsnmyfzhiy/qqEeZBZJD1+aDEbBgZlZHvrzw8xwWgBXV9cUZ48ctEQhhFJGJ8nkM
	0w9DhBstQxDT3DDCHBQx4VBCclXD+CehGszUlE/U17NzYf3fPPq9qrml9t3E4n6ZSiq38UDtIPM
	smzSo7bzhF6p1QbiPpn/BL6SV7EYnkHAK1el6/A7XRCCSRd5gei03TJ1BeaJdPIVsnt4SURrXR7
	dMX+kPNNqscfTg3Y/YPH6YNfy1DXxkyq5m/U01HS8b83rWQLvzaJL0JPeuQiZlKDQ2J6m8UpgwE
	44k3X6iOLQ97EFPsTFJpQ6pxuJJ4vcnJOXtZmAyfswK57ksD+UPUPsp72bcxFRYa6otAFwozAMh
	hypFt
X-Received: by 2002:a05:7300:72cf:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-389e344f8bfmr4892574eec.1.1797037118542;
        Fri, 11 Dec 2026 16:58:38 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm1097151eec.19.2026.12.11.16.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:58:38 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 12 Dec 2026 10:00:18 +0900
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
Subject: Re: [PATCH v1 06/14] cxl/extent: Handle DC Add Capacity events
Message-ID: <axycopUbSgi03QsY@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-7-anisa.su@samsung.com>
 <aw3UgdnTGgHXHpQ-@aschofie-mobl2.lan>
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
In-Reply-To: <aw3UgdnTGgHXHpQ-@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 11:54:41AM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:30AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Replace the refuse-all stub for Add Capacity chains in
> > handle_dcd_chain_event() with the real add pipeline.
> > 
> > DC Event Records can be grouped together with the 'More' flag. The
> > previous commit completed the set up for holding onto extents in
> > the pending list until receiving the last event record of the group,
> > marked by 'More'=0.
> > 
> > This commit fills in the logic for processing the pending list and
> > adds basic validation for extents before they are added to the
> > device model as a child of the cxlr_dax region. More complete
> > checks for tags/sequence numbers/alignment are added in subsequent
> > commits.
> 
> "The previous commit", "This commit" and "subsequent commits" depend on
> the series order. How about-
> 
>   DC Event Records can be grouped together with the 'More' flag, and
>   extents are held in the pending list until the last record of the
>   group (More=0) arrives.
> 
>   Process the pending list, with basic validation of each extent before
>   it is added to the device model as a child of the cxlr_dax region.
> 
Reworded to ^

> The tag, sequence number and alignment checks can then be described in
> their own changelogs.
> 
> > 
> > For each tag that appears in the pending list:
> > 1. Extract all extents in the pending list with that tag to a
> > local list.
> > 
> > 2. The spec requires that shareable extents are ordered by
> > shared extent sequence number, which "instructs each host
> > on the relative order these extents must be placed in adjacent
> > virtual address space" (r4.0 Section 9.13.3 Figure 9-23
> > Shared Extent List Example). Otherwise, retain arrival order.
> > 
> > Thus the tag group is stable-sorted by shared_extn_seq; for non-sharable
> > extents every key is 0 and the stable sort preserves arrival
> > order.
> > 
> > Individual extents are checked for the following:
> > 1. The extent's DPA range fully resolves to an endpoint decoder.
> > 
> > 2. Doesn't overlap or repeat a previously accepted extent; the device
> > rejects a DPA range reported twice in an Add response (r4.0 Section
> > 8.2.10.9.9.3, Invalid Physical Address).
> > 
> > A tag group is one allocation, and for sharable capacity the host
> > must accept all of it or none (r4.0 Section 8.2.10.9.9.3, otherwise
> > the device returns Invalid Extent List). So an extent failing any of
> > these checks drops its whole group.
> > 
> > Upon passing these checks, extents are "onlined" together as a
> > tag group:
> > 
> > online_tag_group() registers a tagged group as a tag_groupX.Y device
> > under cxlr_dax->dev and a struct device per dc_extent under it.
> > 
> > A single "untagged" device is registered under cxlr_dax when
> > accepting the first untagged extent. All future untagged extents
> > will be registered under it.
> > 
> > A group that fails to online is dropped from the Add response.
> > 
> > Once the pending list has been fully processed, send the
> > DC_ADD_RESPONSE.
> 
> 
> There's no DC_ADD_RESPONSE. Code uses CXL_MBOX_OP_ADD_DC_RESPONSE
> which spec alls Add Dynamic Capacity Response.
> 
Reworded to "Add Dynamic Capacity Response"

> 
> > 
> > Region teardown invalidates the region's cached lines and releases all
> > extents under it.
> > 
> > Based on an original patch by Navneet Singh.
> > 
> > Signed-off-by: Ira Weiny <iweiny@kernel.org>
> > Co-developed-by: John Groves <John@Groves.net>
> > Signed-off-by: John Groves <John@Groves.net>
> > Co-developed-by: Anisa Su <anisa.su@samsung.com>
> > Signed-off-by: Anisa Su <anisa.su@samsung.com>
> > Tested-by: Wonjae Lee <wj28.lee@samsung.com>
> > Tested-by: Junhee Park <jh9934.park@samsung.com>
> > Tested-by: Heesoo Kim <habil.kim@samsung.com>
> > ---
> >  drivers/cxl/core/Makefile     |   2 +-
> >  drivers/cxl/core/core.h       |  33 +++
> >  drivers/cxl/core/extent.c     | 513 ++++++++++++++++++++++++++++++++++
> >  drivers/cxl/core/mbox.c       | 248 +++++++++++++++-
> >  drivers/cxl/core/region.c     |   2 +-
> >  drivers/cxl/core/region_dax.c |  78 +++++-
> >  drivers/cxl/cxl.h             |  87 ++++++
> >  drivers/cxl/cxlmem.h          |   2 +
> >  drivers/dax/bus.c             |  13 +
> >  tools/testing/cxl/Kbuild      |   5 +-
> >  10 files changed, 974 insertions(+), 9 deletions(-)
> >  create mode 100644 drivers/cxl/core/extent.c
> > 
> > diff --git a/drivers/cxl/core/Makefile b/drivers/cxl/core/Makefile
> > index ce7213818d3c..208917ad8aac 100644
> > --- a/drivers/cxl/core/Makefile
> > +++ b/drivers/cxl/core/Makefile
> > @@ -15,7 +15,7 @@ cxl_core-y += hdm.o
> >  cxl_core-y += pmu.o
> >  cxl_core-y += cdat.o
> >  cxl_core-$(CONFIG_TRACING) += trace.o
> > -cxl_core-$(CONFIG_CXL_REGION) += region.o region_pmem.o region_dax.o
> > +cxl_core-$(CONFIG_CXL_REGION) += region.o region_pmem.o region_dax.o extent.o
> >  cxl_core-$(CONFIG_CXL_MCE) += mce.o
> >  cxl_core-$(CONFIG_CXL_FEATURES) += features.o
> >  cxl_core-$(CONFIG_CXL_EDAC_MEM_FEATURES) += edac.o
> > diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
> > index 24fbb5718abc..759f2c47d765 100644
> > --- a/drivers/cxl/core/core.h
> > +++ b/drivers/cxl/core/core.h
> > @@ -40,6 +40,8 @@ int cxl_dc_mode_parse(const char *buf, bool *shareable, bool *read_only);
> >  
> >  #ifdef CONFIG_CXL_REGION
> >  
> > +int cxl_region_invalidate_memregion(struct cxl_region *cxlr);
> > +
> >  struct cxl_region_context {
> >  	struct cxl_endpoint_decoder *cxled;
> >  	struct range hpa_range;
> > @@ -75,12 +77,42 @@ int devm_cxl_add_dax_region(struct cxl_region *cxlr);
> >  int devm_cxl_add_pmem_region(struct cxl_region *cxlr);
> >  void kill_regions(struct cxl_root_decoder *cxlrd);
> >  
> > +int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
> > +		   u16 seq_num);
> > +int online_tag_group(struct cxl_dc_tag_group *group);
> > +bool rm_tag_group(struct cxl_dc_tag_group *group);
> > +void discard_tag_group(struct cxl_dc_tag_group *group);
> > +int cxl_dax_untagged_add(struct cxl_dax_region *cxlr_dax);
> >  #else
> >  static inline u64 cxl_dpa_to_hpa(struct cxl_region *cxlr,
> >  				 const struct cxl_memdev *cxlmd, u64 dpa)
> >  {
> >  	return ULLONG_MAX;
> >  }
> > +
> > +static inline int cxl_add_extent(struct cxl_memdev_state *mds,
> > +				 struct cxl_extent *extent, u16 seq_num)
> > +{
> > +	return -ENXIO;
> > +}
> > +
> > +static inline int online_tag_group(struct cxl_dc_tag_group *group)
> > +{
> > +	return 0;
> > +}
> > +
> > +static inline bool rm_tag_group(struct cxl_dc_tag_group *group)
> > +{
> > +	return true;
> > +}
> > +
> > +static inline void discard_tag_group(struct cxl_dc_tag_group *group) { }
> > +
> > +static inline int cxl_dax_untagged_add(struct cxl_dax_region *cxlr_dax)
> > +{
> > +	return 0;
> > +}
> > +
> >  static inline
> >  struct cxl_region *cxl_dpa_to_region(const struct cxl_memdev *cxlmd, u64 dpa,
> >  				     struct cxl_endpoint_decoder **cxled)
> > @@ -182,6 +214,7 @@ long cxl_pci_get_latency(struct pci_dev *pdev);
> >  int cxl_pci_get_bandwidth(struct pci_dev *pdev, struct access_coordinate *c);
> >  int cxl_port_get_switch_dport_bandwidth(struct cxl_port *port,
> >  					struct access_coordinate *c);
> > +void memdev_release_group(struct cxl_dc_tag_group *group);
> 
> 
> These global in cxl_core should carry cxl_ prefix.
> Referring to:
> online_tag_group()
> rm_tag_group()
> discard_tag_group()
> memdev_release_group()
> 
> Same for the exported is_dc_extent() and for struct dc_extent, which is
> next to struct cxl_dc_tag_group.
> 
Oops, cxl_ prefix added to all the above. discard_tag_group() was
dropped. It originally handled cleanup of tag groups that were built but
failed to online, but that's covered by cxl_rm_tag_group() in v2.

> >  
> >  static inline struct device *port_to_host(struct cxl_port *port)
> >  {
> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> 
> snip
> 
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
> 
> Same comment as Sashiko here wrt the deferred release of an extent device.
> 
Yes, made teardown synchronous in v2.

> 
> > +/*
> > + * Stage 1 of the add pipeline: pure, no allocation.  Resolve the extent
> > + * to its region/endpoint decoder and ext_range, and verify the range
> > + * fits in the resolved endpoint decoder's DPA resource.
> > + *
> > + * Caller must hold cxl_rwsem.region and cxl_rwsem.dpa for read:
> > + * cxl_dpa_to_region() walks every decoder's dpa_res.
> > + * On success, @out_cxled / @out_cxlr_dax / @out_ext_range carry the
> > + * resolved handles consumed by the rest of the pipeline.
> > + */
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
> > +
> > +	ed_range = (struct range) {
> > +		.start = cxled->dpa_res->start,
> > +		.end = cxled->dpa_res->end,
> > +	};
> > +	if (!range_contains(&ed_range, &ext_range)) {
> 
> 
> This lets an extent with a length of 0 through, and it shouldn't.
> A start_dpa + length that wraps gets through the same way.
> 
> Patch 8 fixes it in cxl_extent_dc_partition(). Should that check
> be done now, in this patch?
> 
Yes, v2 checks that here.

> snip
> 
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
> 
> 
> Same as Sashiko here wrt duplicate or overlapping extents inside one
> group. There is a check later, shared_extn_seq, but it doesn't catch
> repeeated DPA ranges and is skipped for groups not shareable.
> 
Fixed in v2. cxlr_dax_classify_extent() now checks against everything
else that is pending, not just what's already been accepted and onlined.

> 
> > +		if (entry->cxled != cxled)
> > +			continue;
> > +		if (range_contains(&entry->dpa_range, ext_range))
> > +			return CXL_EXT_DUPLICATE;
> > +		if (range_overlaps(&entry->dpa_range, ext_range))
> > +			return CXL_EXT_OVERLAP;
> > +	}
> > +	return CXL_EXT_NEW;
> > +}
> 
> snip
> 
> > +/*
> > + * Stage 4: insert @dc_extent into the pending tag group.  All extents in
> > + * one More-chain group share a UUID — enforced here as the group is
> > + * either being created (first extent) or appended to.  On any failure
> > + * the dc_extent is freed.
> > + *
> > + * Returns 0 on success, <0 on error.
> > + */
> 
> cxlr_add_extent() and cxl_add_extent() differ by one letter but do
> different things. This one inserts an already-built dc_extent into the
> pending tag group. Maybe tag_group_insert_extent() ?
> 
Renamed!

> 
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
> > +
> > +	if (!*group) {
> > +		dev_dbg(&cxlr_dax->dev, "Alloc new tag group\n");
> > +		*group = alloc_tag_group(cxlr_dax, &dc_extent->uuid);
> > +		if (IS_ERR(*group)) {
> > +			rc = PTR_ERR(*group);
> > +			*group = NULL;
> > +			kfree(dc_extent);
> > +			return rc;
> > +		}
> > +	} else {
> > +		dev_dbg(&cxlr_dax->dev, "Append dc_extent to tag group\n");
> > +	}
> > +
> > +	dc_extent->group = *group;
> 
> 
> Same as Sashiko here wrt a tag group spanning two regions.
> 
v2 refuses the tag group if its extents span multiple regions.

> snip
> 
> > +/*
> > + * Region teardown, a devres action on the dax_region device: the host gives
> > + * the group's capacity back to the device.  Flush the region's cached lines
> > + * first; once the Release DC goes out the device may reassign the range.
> > + * devres order puts the DAX devices created after the group ahead of it.
> > + */
> > +static void dc_tag_group_teardown(void *_group)
> > +{
> > +	struct cxl_dc_tag_group *group = _group;
> > +
> > +	/* Exclude a release flush, which holds the lock for read */
> > +	guard(rwsem_write)(&cxl_rwsem.region);
> 
> 'Release flush' here means processing a staged release chain, right?
> That arrives in Patch 11. The next time flushes CPU caches. I think
> this comment may fit better in patch 11 and also use a word other
> that 'flush' for processing a chain.
> 
Yeah whoops, this comment didn't make much sense here. In v2, this
function os collapsed into cxl_rm_tag_group() and
cxl_release_tag_group() renamed to cxl_flush_rm_tag_group() per ur
suggestion in patch 11.

> 
> > +	cxl_region_invalidate_memregion(group->cxlr_dax->cxlr);
> > +	memdev_release_group(group);
> 
> 
> The function comment block says flush must happen before Release DC
> but the return value of cxl_region_invalidate_memregion() is ignored.
> 
v2 still ignores the value of invalidate since region teardown can't be
blocked. cxl-driver.rst now documents this.

On the flip side, in v2 cxl_dax_region_probe refuses a DC region if
!cpu_cache_has_invalidate_memregion() except for
CXL_REGION_INVALIDATION_TEST for cxl_test

> 
> > +	unregister_tag_group(group);
> > +}
> 
> 
> snip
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
> 
> 
> The nr_extents seeding here and in discard_tag_group(), and the
> "nr_extents--; if (!nr_extents) free_tag_group()" sequence used in all
> five release and unwind paths, could be small tag_group_get() /
> tag_group_put() style helpers.
> 
Rather than all the mess from that, v2 has a synchronous teardown, so
there aren't multiple places decrementing nr_extents

> snip
> 
> 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> 
> snip
> 
> > +/*
> > + * Realize a tag @group: assign each extent its dax-side @seq_num and add it
> > + * via cxl_add_extent(), then online the resulting tag group.  Returns the
> > + * number of accepted extents (>= 0) with @group left holding them for the
> > + * caller to splice, or a negative errno on failure with @group untouched for
> > + * the caller to drop.
> > + */
> > +static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> > +			     struct list_head *group)
> > +{
> > +	struct device *dev = mds->cxlds.dev;
> > +	struct cxl_extent_list_node *pos;
> > +	struct cxl_dc_tag_group *tag_group;
> > +	int group_cnt = 0;
> > +	u16 seq_num;
> > +	int rc;
> > +
> > +	lockdep_assert_held(&cxl_rwsem.region);
> > +	lockdep_assert_held(&cxl_rwsem.dpa);
> > +
> > +	/* Each extent gets a dense dax-side seq_num, 0..n-1 */
> > +	seq_num = -1;
> > +	list_for_each_entry(pos, group, list) {
> > +		seq_num++;
> > +		rc = cxl_add_extent(mds, pos->extent, seq_num);
> > +		if (rc < 0) {
> > +			dev_dbg(dev,
> > +				"Tag %pUb: dropping group, failed to add extent DPA:%#llx LEN:%#llx\n",
> > +				tag,
> > +				le64_to_cpu(pos->extent->start_dpa),
> > +				le64_to_cpu(pos->extent->length));
> > +			goto err_discard;
> > +		}
> > +		group_cnt++;
> > +	}
> 
> 
> Not clear separate seq_num is needed, and the set of a u16 to -1 is odd.
> At the cxl_add_extent() call seq_num always equals group_cnt. Can this
> just pass group_cnt instead?
> 
yes, v2 passes group_cnt directly to cxl_add_extent(). Since seq_num is
defined as u16 in the spec, a check is added to see if the list length >
U16_MAX (which it really should not be)

> snip
> 
> > +/*
> > + * Drive the pending Add-Capacity records through cxl_realize_group() one
> > + * tag group at a time, moving each group that realizes onto the accepted
> > + * list.
> > + */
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
> 
> Same as Sashiko and Richard here. Until it changes, a later offer of the
> same range is dropped as "already accepted", and once host-wide tag
> tracking is added later in the series, a re-offer of the same tag is
> refused as "tag already committed".
> 
v2 fixes this and sends the AAdd rsp before anything is onlined. A group
that fails to online is then given back via Release DC.

> snip
> 
> > diff --git a/drivers/cxl/core/region_dax.c b/drivers/cxl/core/region_dax.c
> 
> snip
> 
> > @@ -57,11 +74,14 @@ static struct cxl_dax_region *cxl_dax_region_alloc(struct cxl_region *cxlr)
> >  	if (!cxlr_dax)
> >  		return ERR_PTR(-ENOMEM);
> >  
> > +	xa_init_flags(&cxlr_dax->dc_extents, XA_FLAGS_ALLOC1);
> > +	ida_init(&cxlr_dax->tag_group_ida);
> >  	cxlr_dax->hpa_range.start = p->res->start;
> >  	cxlr_dax->hpa_range.end = p->res->end;
> >  
> >  	dev = &cxlr_dax->dev;
> >  	cxlr_dax->cxlr = cxlr;
> > +	cxlr->cxlr_dax = cxlr_dax;
> 
> 
> I think this will let an Add event online a group on a cxl_dax_region
> w no driver bound, ie before the dax_cxl probe or after an unbind.
> It looks like that is gated in patch 12 for recovery. Could the gate
> be in this patch?
> 
That gate represents "has the dax driver scanned for existing extents",
so I would have to bump that patch in front of this one, but that patch
re-uses the functions to stage/process extents and send the add
response established in this patch. I could add a placeholder gate here?

> snip
> 
> 
> > +/*
> > + * The dax_region's driver may probe, and its extent scan run, before
> > + * devm_cxl_add_dax_region() returns, so the untagged device is registered
> > + * on first use instead.  Callers are serialized by the memdev's
> > + * dc_chain.lock; a DC region has a single memdev behind it.
> > + */
> 
> 
> Comment seems ahead of code. extent scan is in patch 12.

Whoops, moved to the extent scan patch.
> 
> snip
> 
> > +/**
> > + * struct dc_extent - A single dynamic-capacity extent surfaced to the host.
> > + *
> > + * One per device-stamped extent.  Multiple dc_extents that share a tag
> > + * (see &struct cxl_dc_tag_group) form a single logical allocation, but
> > + * each dc_extent has its own HPA range.
> > + *
> > + * @dev: device representing this extent; child of its tag_groupX.Y
> > + *	device, or of the dax_region's untagged device for a null tag.
> > + * @group: tag group that this extent belongs to; shared across siblings.
> > + * @cxled: endpoint decoder backing the DPA range.
> > + * @dpa_range: DPA range this extent covers within @cxled.
> > + * @hpa_range: HPA range that @dpa_range decodes to, relative to
> > + *	       cxlr_dax->hpa_range.start.
> > + * @uuid: tag uuid (matches @group->uuid).
> > + * @seq_num: 0..n-1 assembly-order index within the tag group.  For a
> > + *	     sharable partition the order follows the shared_extn_seq given
> > + *	     by the device; for a non-sharable partition, where
> > + *	     shared_extn_seq is reserved, the order is the order in which
> > + *	     extents arrive.  Either way @seq_num forms a dense range 0..n-1.
> > + * @rcu: rcu_head for the kfree_rcu() deferred free in dc_extent_release(),
> > + *	 so RCU readers walking the tag group's extents finish safely.
> > + */
> 
> 
> From Documentation/doc-guide/kernel-doc.rst
> It asks for the members right after the brief description, with the longer
> description after the members, like this:
> 
>   /**
>    * struct struct_name - Brief description.
>    * @member1: Description of member1.
>    * @member2: Description of member2.
>    *
>    * Description of the structure.
>    */
> 
Re-written to follow the right format 

> snip
> 
> > + * struct cxl_dc_tag_group - A tagged dynamic-capacity allocation.
> > + *
> > + * Container for the &struct dc_extent siblings that share a tag.  A
> > + * tagged group is a tag_groupX.Y device under the dax_region and the
> > + * parent of its extentX.Y devices; untagged extents, each a group of
> > + * one, sit under the region's untagged device instead.  The group
> > + * exists to keep tag-scoped invariants (atomic add, atomic release,
> > + * ordered carve by seq_num) in one place.
> > + *
> > + * @dev: device representing a tagged group; child of cxlr_dax->dev.
> > + *	Holds the group's memory: the last dc_extent release drops the
> > + *	final reference.  Never registered for an untagged group.
> > + * @cxlr_dax: back reference to parent region device.
> > + * @uuid: tag identifying this allocation; same across all member dc_extents.
> > + * @dc_extents: xarray of &struct dc_extent in this group, indexed by the
> > + *		dc_extent's @seq_num (0..n-1, dense).  See &struct dc_extent
> > + *		for how seq_num is sourced for sharable vs non-sharable
> > + *		allocations.
> > + * @nr_extents: live count of dc_extents in the group; the group is freed
> > + *		when the last dc_extent device is released.
> > + */
> 
> Same as the struct dc_extent comment above. Put members first, then the
> description.
> 
Also re-written to follow the right format.

Thanks,
Anisa

