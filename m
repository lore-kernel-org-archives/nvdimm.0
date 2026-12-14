Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272738;
	b=IDBCkBSkHFavSBgRBVtjg7aMsedHWUKD8PG8vJ5SdUQCqDRlXT5Sh6Gc44JN6rqRyVcd
	 UgmmjlnEhbSDkDyB0AmHSLr7XqKi3MB/Ld2vGMYyxOYjK6E/z6k7vmmpm/g4K7wzdhkPu
	 x5zUE81cvMPC/PIZQ/Fm53UyQlwc9iZz8jTWJet5FzFks3pIqGJf7rCvES2ooGLFqDJ6A
	 AKbmzw60B6an33io02T67Zv8ToGT9h0OtXpnthw/jbeT19EKuE4OBcY3lTlhz+qoYrxuS
	 ILeZxUPFvkzuSnPSzRikH5B1nLYkYKjd2etw7Uu0sKyMH23aGuNgyEsdonyDtj9WUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=GmISz21ARu7lzjY/oAf6LhSJXCnZ26Me1hw3jQRhZEQ=;
	b=A+KM1scFlMkwBbztHrqDV5mQboyH4+w4LAedAOHBH8gvAteK1t6ln43ZBxnjGnrPoJej
	 pk2XMe/KC9GTXhme30jpaOX9L6MLwL6PGeP5OUYNVSZBpvk1lsgbys5ihV1DUP5c1Td9P
	 AZwWdK9dSCmP6Qryo7B9yTAoItcSRlv7zBEnRB3SOM6SoRKaC2hc3rcd/DwpEOFSRI5eP
	 X9/+j4j3M0WNw/CASDJxGG8rPdpInOL66zNP+u+ESBJ3kuguwtdPU2hcoHHr4XIjEZIDW
	 bpvJddYVWFQPELiUjUWjtfz2ST4lPqfRwW9ADGH7eD9bBzbBottiCoMBH0hQ4dUWYxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHMpbby7;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64751606A31F
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 18:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64751606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHMpbby7
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0464dd6b6so18155765ad.1
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 10:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272737; x=1797877537; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GmISz21ARu7lzjY/oAf6LhSJXCnZ26Me1hw3jQRhZEQ=;
        b=QHMpbby7RPhpjfQjNsFiPa/v3qmINC0UnR+kS/CFHfEHE3XMBvkm+VsPI7r8jRYc2/
         WudL3ZJBwW2W3Pj4mftlfRhzeKnhZLHuyRU9wdKpgZSIdM7qYecwQ2RueCSX1AlCBWOH
         99ZpTLxOFuTJe+XlR2yCdKLyiFhJxyJFW1N7Lc4B3HDBEvPVKbHSkj5SXEB9sbKnsk6q
         rKu53uR8F7W3YnPyZIcDOn0qziU82QeHIp2iPUAuVTsKRJXUjlnEwVn73jlgUcbYJvOV
         /mqi6wNwXDEaLNDzKaWoWmiGTEHeRmmxhbekxXbN84ETLQBjjlFNLWnx25rR2remO/M2
         UVHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272737; x=1797877537;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GmISz21ARu7lzjY/oAf6LhSJXCnZ26Me1hw3jQRhZEQ=;
        b=c/83yHLF+4O4mpwZ2Bh+3gMfBxE3Gey+Trwg8x9xC9xF9vurzTO4J5pW7x2oCRE1d9
         LLFZ4yC86YLG/5YlESuzbt5tOUIIzxSg9j1ZSXpeaf7pHhwE6BZ/0TEL0iX2bnGbcoOr
         DQTM4NewuXeaOG/4xjmtdN+SFzMMwa13WW/qEkg8LyeFo1gacfER5QJ3H0fhsPfXgqMy
         JK8eJ273V+3PBGs3XSmYk/YpkH3U0TBmfM/mDMyjLgkuUT4GikOXclyhIF4kxqss437m
         feOhEIyZy81e9bkMNEFa54TeqAJAESYW3OjxXb9TOny8UIn48tt5CVXL3p5+TsSUco/e
         zzBA==
X-Forwarded-Encrypted: i=1; AL+hErEzgVS4mDumbdBbD05S0tn2lIxkJFOk4cp48c+OCXsVPCqD0SzAPlOHBDTY9LhmveYIDHDyVWg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGmG6Iy4B+oRVNseaqKw+A67/M+n7d29Raeqvur86bH81iS9yNo
	oxjRKlMGy4lJ8a4tS8t+b7EWZtuoWbljuW3hAUFg5sUqFnR7i64fefhj
X-Gm-Gg: AZFdTZe71zetLZF4VlClMPqhg7IdwZJjCV3eBXaLd5SOJFgTrzbkOa6RcI29w2x6Mir
	GsyXFokGr20KAZ4YP0R59HnlEcb40JyoCP/W39WwmjN760gUwAM9V3gnQQ+6bDsUEyiRjXg9QOl
	gG/g1BLVVqEOGdRduwJq39UIOOoM3RUCt/Ob+R+/CvYUL+WGJC2LkuOcuY/7mY+c4RD851EwEFU
	hJy46DEmvHqrktwJAfYOCFUP0/IzkfdpDoZh2N0575N7gunzGq6P2KaFM3ALpleQ/280Nwjy1A2
	JXWtz1YeUAnq+Rry0BOPfz9J2jURO2LUenbM85g/ndG8t+Ixhql2JlhvxPPFH0dZ0T5X54ZlkUD
	Z+V8+l8ENsiEF52iyBsxOMkkhjR0F0iFJiSfR6T203fRWaeG3mElPX+03D11gXNX9mRwUBbILcw
	D7kYby+XF+E6C3DkbhoFMnU7hnkvRUX5gy23S87RIuJY308WNrQtH4yGyBU5UqHZw0gwl+7GVJ8
	DxJfKfKeUeRovnr1k71hN2O1bo+ChpHMwkT8nmmRZFMy7tnIJYxS5aOPWyap5AgRfe/jVHYqknC
	pk3MqllLz6Xidp4I7vPuecrcsw/4TjK9GcNiw8aGzC1yY6yc580UhpxRxpc=
X-Received: by 2002:a17:902:db09:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f4a93df0d9mr57072615ad.48.1797272736636;
        Mon, 14 Dec 2026 10:25:36 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f501c5c546sm1693015ad.76.2026.12.14.10.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:35 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 03:27:12 +0900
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
Subject: Re: [PATCH v1 08/14] cxl/extent: Validate DC extent partition
Message-ID: <ayA1APN-FIxUohMr@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-9-anisa.su@samsung.com>
 <aw3Y1zVAP3Ay_ucb@aschofie-mobl2.lan>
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
In-Reply-To: <aw3Y1zVAP3Ay_ucb@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 12:13:11PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:32AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Extend cxl_validate_extent() — the per-extent check of the add pipeline
> > to check partition membership.
> > 
> > Resolves an extent's DPA to its containing DC partition.  Sharability is
> > a property of the partition (part->shareable), taken from its CDAT DSMAS
> > entry.
> > 
> > An extent from a sharable partition must carry a non-null tag, since hosts
> > sharing the allocation key on that tag.  A null tag there is a device
> > firmware bug; reject the extent.
> > 
> > A non-sharable extent must carry 0 in shared_extn_seq (CXL r4.0 Table
> > 8-230); a non-zero value is rejected the same way.  The dense 0..n-1
> > check for sharable groups follows in the next commit, once the whole
> > tag group is collected.
> 
> "follows in the next commit" loses meaning after merged. Maybe: "The
> dense 0..n-1 check for shareable groups needs the whole tag group, so it
> is done at the group level."
> 
Reworded to your suggestion.

> > 
> > Based on patches by John Groves.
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
> >  drivers/cxl/core/core.h   | 12 +++++++
> >  drivers/cxl/core/extent.c | 70 +++++++++++++++++++++++++++++++++++++++
> >  2 files changed, 82 insertions(+)
> > 
> 
> snip
> 
> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> snip
> 
> > +const struct cxl_dpa_partition *
> > +cxl_extent_dc_partition(struct cxl_memdev_state *mds,
> > +			struct cxl_extent *extent,
> > +			struct range *ext_range)
> > +{
> > +	struct cxl_dev_state *cxlds = &mds->cxlds;
> > +	struct device *dev = mds->cxlds.dev;
> 
> 
> Since cxlds is right above, perhaps "struct device *dev = cxlds->dev;"
> 
cxl_extent_dc_partition() was consolidated to cxl_validate_extent(), so
this no longer applies :(

> 
> > +
> > +	/*
> > +	 * A device-side error could cause end < start, which range_contains()
> > +	 * would treat as contained in any partition.
> > +	 */
> > +	if (ext_range->end < ext_range->start) {
> > +		dev_err_ratelimited(dev,
> > +				    "DC extent DPA %pra (%pU) has invalid length (firmware bug)\n",
> > +				    ext_range, extent->uuid);
> > +		return NULL;
> 
> 
> start_dpa of 0 survives above length check and is rejected below.
> Should it be rejected above as not a valid length?
> 
Yes, since this function is consolidated to cxl_validate_extent(), the 0
length/wraparound checks live there.

> 
> > +	}
> > +
> > +	for (int i = 0; i < cxlds->nr_partitions; i++) {
> > +		struct cxl_dpa_partition *part = &cxlds->part[i];
> > +		struct range partition_range = {
> > +			.start = part->res.start,
> > +			.end = part->res.end,
> > +		};
> > +
> > +		if (part->mode != CXL_PARTMODE_DYNAMIC_RAM)
> > +			continue;
> > +
> > +		if (range_contains(&partition_range, ext_range))
> > +			return part;
> > +	}
> > +
> > +	dev_err_ratelimited(dev,
> > +			    "DC extent DPA %pra (%pU) is not in a valid DC partition\n",
> > +			    ext_range, extent->uuid);
> > +	return NULL;
> > +}
> > +
> >  /*
> >   * Stage 1 of the add pipeline: pure, no allocation.  Resolve the extent
> >   * to its region/endpoint decoder and ext_range, and verify the range
> > @@ -133,6 +178,8 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
> >  {
> >  	u64 start_dpa = le64_to_cpu(extent->start_dpa);
> >  	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
> > +	struct device *dev = mds->cxlds.dev;
> > +	const struct cxl_dpa_partition *part;
> >  	struct cxl_endpoint_decoder *cxled;
> >  	struct cxl_region *cxlr;
> >  	struct range ext_range = (struct range) {
> > @@ -140,6 +187,29 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
> >  		.end = start_dpa + le64_to_cpu(extent->length) - 1,
> >  	};
> >  	struct range ed_range;
> > +	uuid_t uuid;
> > +
> > +	import_uuid(&uuid, extent->uuid);
> > +
> > +	part = cxl_extent_dc_partition(mds, extent, &ext_range);
> > +	if (!part)
> > +		return -ENXIO;
> > +	dev_dbg(dev, "DC extent DPA %pra (DCR:%pR)(%pU)\n", &ext_range,
> > +		&part->res, &uuid);
> > +
> > +	if (part->shareable) {
> > +		if (uuid_is_null(&uuid)) {
> 
> 
> Is the partition lookup needed here?  The decoder containment check
> below already implies it, since a region's decoder sits inside its
> partition, and cxlds->part[cxled->part] gives the same part.
> 
Yeah the extra partition lookup isn't needed. v2 drops
cxl_extent_dc_partition() and uses cxlds->part[cxled->part] directly.

Thanks,
Anisa
> 
> > +			dev_err_ratelimited(dev,
> > +					    "DC extent DPA %pra: sharable-partition extent has null tag (firmware bug)\n",
> > +					    &ext_range);
> > +			return -ENXIO;
> > +		}
> > +	} else if (le16_to_cpu(extent->shared_extn_seq)) {
> > +		dev_err_ratelimited(dev,
> > +				    "DC extent DPA %pra (%pU): non-sharable partition but shared_extn_seq=%u (firmware bug)\n",
> > +				    &ext_range, &uuid, le16_to_cpu(extent->shared_extn_seq));
> > +		return -ENXIO;
> > +	}
> >  
> >  	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
> >  	if (!cxlr || !cxlr->cxlr_dax)
> > -- 
> > 2.43.0
> > 
