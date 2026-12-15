Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295427;
	b=mLvqWPryCzVzjKcilehaQ04Xm55i9+aURHvfGY8ZlxfMWiYzAILNFvzNVCrWcB4gde3n
	 sbBspPkPJ5+OgUjpcWhXk1J70tUyhpXOpCpFtbeQnsY9sbJptJxlxhdA27g0gfB3+Xdt3
	 C0o9HO4rMNYCuH2aUziKuecz5CW53TzMLb7OC0AhSYHM+qXRJuIsrTFP/dNkcU7S6sf+k
	 Rcr4+9wNYcuHg+lNhlCk4iML42MY//su1KySdLGO6BjxlFvweU01SiFDIoIepI+t8gm3Z
	 pg3gfd4dJSww45vPSr76nrLY4hOmRH/R1Eot9fKM18NamrrDKEQ9EU3DRiicDl9PTMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UnxN1uTudNE9c05A/98ey1s1G4lquSIgNONzvXVb9vo=;
	b=ICs2ZVvSm69z7/0fyDUugyaS2lMmptYWim9TKcf4+xtfRAZtN+gPaHO6RkB/X+EiuouK
	 Zb97ifRtbKTuIwA4JGEzPr8vxbfiMGCb+JPiNzhIJu4tZ5jduCLn0ASOmX1G/p7QKoE68
	 2P+Bhs6VPtXVWRUVpXgtyVWFXJJ28lLA7jG6e1gxD4jgJ+TxUd9Vtb4j+uptciwXi0usn
	 UFKsiitsUBirQVvls1O/b140n9QvRxeSjjVCn7mK9ICaEZOVNBNm918Hfp9TwuNjCrfMY
	 08ZnpZR2kvpqXoNje3ki4iPax0U426OFtFeKFtg2IeffB02OclSAa2OnwT6mHkVzkLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEC+DsoY;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D616606A331
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 00:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D616606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEC+DsoY
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so407892eec.1
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 16:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797295426; x=1797900226; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UnxN1uTudNE9c05A/98ey1s1G4lquSIgNONzvXVb9vo=;
        b=dEC+DsoYdkWP89aEjHbsR6EEAEk1/XD4QgnN0+TKIKdji/yePzZ4jJohU71QEQ3PiI
         7cHlszD80Faelq5VGOzcgJ0KWBObKQ5zuxMKSeHH02BAH/JUMXFT3X5IqwXwOuAAl/Fg
         ATWkWQdPxSbC75shHCUoS9AK4SQNoEjyHw3vGz76kPcveazf4Gzb/Wv8tHtrKFnXfMEk
         P5Viw+01a3SzGggQN22RERXhj9Acb6TcHAbzVNZhzs7DAuNYpFipELbOurMuK4BMieah
         wwWLV1PPAYpEvYTxN+Jp4WoJTQw7deRrJRhmOt/NhnNXBGGS1Ty98o7h6qSoedyoYWLH
         1J0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295426; x=1797900226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UnxN1uTudNE9c05A/98ey1s1G4lquSIgNONzvXVb9vo=;
        b=kwLOJJD0bf8Kthpj5b6LPsnnahoaY7czyJU1NIM8rJWF3xN2K9MEpo0hb3/Nbfelbp
         1j7Cpv6ELLF9zhitLA9NDR0gn17ydV/+ZAKCNBEsTYXdwBobyjRlb1rVIOnDd08vIaiv
         BXYcxkAINIBCafPhKcZ8L5CuunrLxIZURvuCx9ynk6UYNujDdAkLeb8GAn6El3Q8jmuG
         khzUl6mdFjCCpLutRpRTBJ6x0TamEBrHylFF/UVEFKF71ic2vF/jjO34oh/Gb8Sbeo1k
         5CBpS1k8GcEwL9ZB74m5vDl+5nwXp9nwxV3LYGS5qd8cQDDEANy93eLAysxS4i7+EO7d
         XFqA==
X-Forwarded-Encrypted: i=1; AL+hErFGaQsbfBS60xLmxYlh7246kcXYg1esCGlqq3q8qWS0cdziJawT3+lM7KoGLsJ1JVHSfu/xWkw=@lists.linux.dev
X-Gm-Message-State: AB4q+uEofwMc3LjYlgE4u1LqwbilFC3fWV1Qe2aN9Ob7qRcR2NqxKX9R
	0qKkvMhf9pF1VnHM1ka9SAnMDZJtzbC/cdo1ufmGYjlpshF1lJ26+cOf
X-Gm-Gg: AZFdTZc8tuFNUEEyx5QG0Da3Boj7lyHV2cRd6bGFfckX5T/AA2U4PVJpx38xX7Oo2D0
	yusISS3tCYqQimzF74RLk6tWIRmxZxCG1dkepO5YIs8Jfri0HHpokNU8fTizk67B73XgB87/EWP
	NxB1w8t4gEPM/vDFllKWHPzl5eFBZ/5lU5nt+ijT/BvPIi+AGMwmJcoXTjEXs5RfLR9DjnHglmi
	tzOfDHetSFVt/2JMDZrqBiDiT1giWD4PgaTOx2P/lkfPB3qGO+orWx2pS8L+WakrAm3TDH9J7Au
	yc20dI+Tq6I29l26uNZeevYwcrIzyhMobK56VWor4hB2OGEl2HdRkckkEoSxL6aW+XflTHseVrI
	c/E5xkLAkxnAmJMcNdb0VDJ+g7jiyVnpMB3oWdZJLIoFt4PAmi/9IWi2d8mtZn7hwz2xZp2735E
	BrWVGf8CvYmCGfU0cftHdVEw4GSdY0PTbkikwAafj6OC0BgaRyzhlYrtb7PhZWbj9XPKHrzSo2p
	jIY03OvVwWzCx+zgDwQZq+689/kJwqvbwXia2ny8jMlmDw13yb2vz/JZVAjFXVulFasp63unBNZ
	Ee5xwWtRJ783gErAeFwDgRzWTNlwaJeqIUN5XDaBEKrHitY0pUsy/RxW7LU=
X-Received: by 2002:a05:7300:8193:b0:389:b0dd:7f8e with SMTP id 5a478bee46e88-38a40b54f37mr496000eec.32.1797295425861;
        Mon, 14 Dec 2026 16:43:45 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm613779eec.7.2026.12.14.16.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:43:45 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 09:45:21 +0900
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
Subject: Re: [PATCH v1 14/14] Documentation/cxl: Document DCD extent handling
Message-ID: <ayCNoed9weUh-rZN@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-15-anisa.su@samsung.com>
 <aw3_wmEIKteDPJ5J@aschofie-mobl2.lan>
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
In-Reply-To: <aw3_wmEIKteDPJ5J@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 02:59:14PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:38AM +0900, Anisa Su wrote:
> > Add a "Dynamic Capacity Extents" section to cxl-driver.rst, describing
> > when CXL core accepts an offered extent and when a release request
> > is acknowledged.
> > 
> > Update maturity-map.rst to reflect initial support for "Extent add /
> > release event handling".  Overall DCD Support stays at [0] until the
> > DAX layer plumbing lands and extents become usable.
> > 
> > Signed-off-by: Anisa Su <anisa.su@samsung.com>
> > ---
> >  .../driver-api/cxl/linux/cxl-driver.rst       | 181 ++++++++++++++++++
> >  Documentation/driver-api/cxl/maturity-map.rst |   2 +-
> >  2 files changed, 182 insertions(+), 1 deletion(-)
> > 
> > diff --git a/Documentation/driver-api/cxl/linux/cxl-driver.rst b/Documentation/driver-api/cxl/linux/cxl-driver.rst
> > index 212df4fb8d63..28f6c0530c8a 100644
> > --- a/Documentation/driver-api/cxl/linux/cxl-driver.rst
> > +++ b/Documentation/driver-api/cxl/linux/cxl-driver.rst
> > @@ -654,6 +654,187 @@ from HPA to DPA.  This is why they must be aware of the entire interleave set.
> >  Linux does not support unbalanced interleave configurations.  As a result, all
> >  endpoints in an interleave set must have the same ways and granularity.
> >  
> > +Dynamic Capacity Extents
> > +========================
> > +
> > +A `Dynamic Capacity Device (DCD)` advertises capacity in `DC Regions`
> > +and surfaces individual chunks of that capacity to the host as
> > +`extents` (CXL r4.0 Section 9.13.3 "Dynamic Capacity Device (DCD)").
> > +Linux calls a DC Region a `DC partition` (see "DPA Partitions" above)
> > +so that "region" keeps its software meaning: a :code:`cxl_region` is
> > +the host-side object that maps DPA into a host physical address range,
> > +whereas a DC Region is a device-defined slice of DPA space.
> > +
> > +Accepting Extents
> > +-----------------
> > +Extents are made available to the host through DC Add events: the
> > +device sends one or more Dynamic Capacity Event Records (CXL r4.0
> > +Section 8.2.10.2.1.6, Table 8-229) to the host.  Each record carries
> > +one extent, which the host may accept or reject.  A device offering
> > +several extents sends one record per extent, chained with `More`: each
> > +record has the `More` flag set to announce another incoming record,
> > +until the last record, which carries `More=0` to mark the end of the
> > +chain.
> > +
> > +For each record received, the host stages the offered extent on a
> > +pending list.  When the chain closes the host knows that every extent
> > +of this add event has arrived, and the whole pending list is validated
> > +before anything is accepted.  A chain whose closing record does not
> 
> 
> The code validates and onlines one tag group at a time. Only the Add
> response waits for the whole list. Should the doc say that?
> 
v2 describes that validation is done per tag group. The 20 second
timeout is also dropped from documentation since its patch is dropped.

> > +arrive within 20 seconds is refused as a whole: the watchdog answers
> > +with an empty Add Dynamic Capacity Response so the device can reclaim
> > +the offer, and the staged extents are discarded.
> > +
> > +From the pending list, extents that share a (non-null) tag are
> > +extracted into a tag group so that each group can be validated as a
> > +unit; a group that is accepted becomes a :code:`struct
> > +cxl_dc_tag_group`.  A tag group is one logical allocation.  An untagged
> > +extent is an allocation of its own and becomes a single-member group.
> > +
> > +Group-level validation (:code:`cxl_validate_group()`,
> > +:code:`drivers/cxl/core/mbox.c`) drops the whole group if any check
> > +fails:
> > +
> > +* `Host-wide tag uniqueness`: a non-null tag must not already
> > +  correspond to a live :code:`cxl_dc_tag_group` anywhere on this host.
> > +  The orchestrator / Fabric Manager owns tag assignment (CXL r4.0
> > +  Section 9.13.3.1 "DCD Management by FM" and Section 7.6.7.6 "DCD
> > +  Management Command Set for LD-FAM"); the list in
> > +  :code:`drivers/cxl/core/extent.c` (:code:`cxl_tag_register()` /
> > +  :code:`cxl_tag_already_committed()`) catches firmware bugs and
> 
> 
> The section names a lot of static helpers and file paths that can go
> stale. The rules themselves stay valid. Maybe describe the rules and
> keep only the user-visible names, such as tag_groupX.Y, extentX.Y and
> untagged?
> 
Removed references to static helper names and file paths. Kept generic
terms and user-visible names (cxl_region, dax_region, tag_groupX.Y,
etc.)

> 
> snip
> > +* The extent's DPA range must lie within a DC partition of the memdev
> > +  (:code:`cxl_extent_dc_partition()`).  On a sharable partition the
> > +  extent must carry a tag; on a non-sharable one its shared extent
> > +  sequence must be 0.
> > +* The extent's DPA range must resolve to a CXL region via
> > +  :code:`cxl_dpa_to_region()`.  An extent with no owning region is
> > +  dropped, as is one whose :code:`dax_region` has not finished its
> > +  probe-time scan or has no driver bound (see Recovery below).
> 
> 
> There isn't a 'Recovery' section.
> 
Oopsie. Added "Recovery" section to v2 to describe the extent scan from
cxl_dax_region_probe()

> 
> snip
> > +Releasing Extents
> > +-----------------
> > +
> > +A release may be initiated by the device (a Release Capacity event) or
> > +by the host, for example when tearing down a region.  A host may also
> > +issue a Release Dynamic Capacity Response not associated with any
> > +event, an "unsolicited release", at any time (CXL r4.0 Section 9.13.3).
> 
> 
> The spec calls opcode 4803h "Release Dynamic Capacity" (8.2.10.9.9.4).
> This section says "Release Dynamic Capacity Response" four times.
> Suggest using the spec name.
> 
Now uses spec name

> 
> > +The host-initiated path runs :code:`dc_tag_group_teardown()` for each
> > +tag group of the region: it invalidates the region's cached lines,
> > +returns the group with its own Release Dynamic Capacity Response and
> > +unregisters its extents.  The device-initiated path goes through the
> > +release chain in :code:`drivers/cxl/core/mbox.c`.
> 
> 
> This says teardown always invalidates, but teardown releases even when
> the invalidation fails (raised on patch 6), while the device-initiated
> path below keeps the group when it fails (patch 11). Whichever policy
> is chosen, update the doc to state it for both paths.
> 
Docs updated for device-initiated release and host-initiated (region
teardown).

> snip
> 
> > +
> > +* The extent is resolved by :code:`cxl_resolve_extent()` to its CXL
> > +  region and :code:`cxl_dc_tag_group`.
> > +* An extent the host does not own is acknowledged so the device knows
> > +  the host is not using it: its DPA range resolves to no region, to a
> > +  region whose :code:`cxlr_dax` is not set up, or to a range that
> > +  overlaps nothing the host owns (for example, an extent left over
> > +  from a host crash that has not yet been re-claimed, or a duplicate
> 
> 
> s/re-claimed/reclaimed
> 
Applied.

Thanks,
Anisa
