Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336490;
	b=iHAj0JlKYVZ53Ge855zXXU5N8jfLDz0k14VHboiPQNI2Dnq08XArwBecguzo2DxtYfU7
	 2rzsccQKxj1lWia0x/VrwmyyF7Hk955N3u5kHK7LJZhpPWsSRRWrnxnhJEG62fMJvn0XS
	 kI5n4LGUd/9JQ8r8ZW69DvuJtw0Cy+ovc05LEYjKgUA5VNYo3U1DrKY72jSdyJu9uzZlU
	 uIvBJh3m2tqhOIWy4KuXAeY4idV5TQibwyS7bYlQoMcgfrjCGBOgiEiJzsdryDKb8jJJN
	 0z4RjTxnJ/qBRqRv8nX/M638C4UI9+jGyFdbxfctImTrpd42UbQFhuA+54unWyf+d9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h5thXo3RAkU0p3gWaKcokQMEUK80fnpYrC44exh3Yh4=;
	b=IHomLKKjC58NQF/3GcAGcprNqiqf3nXqs/TepL3HnbdJSKFebsz6zkOidm0cH1iHTanF
	 LJFwNR53cWi4gZzjQKONBOmp1COaRSOdxt4C9pP/BhMUaiTXsWavJTj2iJwX2jxWmlA7R
	 SIbF0ts/KdvcMd6nqmFTR89FgarC42FWwyCCdrV5venCU01PWThyS2OQH4vGe8hfq1fNq
	 ldFdM+n5M/uSvHZhY5YfdUsROlbKGm5MgBckvs/vCCMw4vhwjO4pLbMwdEy4l6eqWl2kV
	 xq2+C0IVk5ZCQYCE4NQQa+2RXNXrv9dysJXGM5WmSO6S0L5GFGR5Quo8VvxiX01sMTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qZ/rIo/P";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F56A606A32D
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 22:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F56A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZ/rIo/P
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cded3aee68bso170148a12.0
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 14:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336489; x=1796941289; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h5thXo3RAkU0p3gWaKcokQMEUK80fnpYrC44exh3Yh4=;
        b=qZ/rIo/PhZmUvrTij+7grOFvJeRewzaiLSoawkqFKU4yLCvIqTnxYHu7129nHp0mQ/
         WicwaxSdiK0kvi7nxGbK1gZMARARZ8lfPTAtH/OZoss2nS221GyTsgoIdwyp9A1yFffz
         DyS+Awzo1Amru1UxbjSKKT8T6Je8WpCKgRNebeRpepIS9dgQctH5DQeDJyHIQZFgD4j+
         pYvG8a87L1/4G4NjbIO48nTrOfrOc4mUFHyQNhmY2amwWooUOSuLlvqVJX/F42Hu/CzN
         51TCf1HCdSGKfLSnKabvX67EBdj3PyehCsz+5dtyNycX5oc3+Frkm9JJTgDe4Tf1QR0u
         smEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336489; x=1796941289;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h5thXo3RAkU0p3gWaKcokQMEUK80fnpYrC44exh3Yh4=;
        b=ukicRAJcgDL2JzwolGyJJ5G2ou/1ri6cp2AACL9uE4ewpJUYgqj4VQZ8m+Fdu5TlaI
         TbgI5ZCMUIJ7TQ9WgEvJ9pW/FSPZpmGvcK/N0W1z0KUz4MzO3gx1q41tHN5NYBfwG6oT
         XjXDrbvSC7Zi5G4RzZKZyLcPayjf/zCMVtW9i1+tMp8dLkP+x16eLe02sE1MDJ+3faDk
         k2qUAVIN53qRR8e2m2mX6PoMgrMfWdrIUyPxvPXyRCw9IwNzoESos+FMOhK3bANEa88G
         R1oI0G/ydJ5bYuQyLW2mJPCNKDqIc0UMpu4bxa9Gb4hExidhYvKbIQ1t31hQPiwEfSeB
         0CkA==
X-Forwarded-Encrypted: i=1; AL+hErEAJiZQBiNGQRAPNInULq6VA1lu9Ux/Ulxtd0UeBPUrDH7h2f9JsHEcyrA2t8c3Sj+Y6XtcXNw=@lists.linux.dev
X-Gm-Message-State: APuU4Z8N2zD77NMoP0+LVnlBjFFlshCytvZUeTNKDES6Cgh31mTxJHFk
	tOyJjRz0HYXlQOJMaH2iLiJkH/aTJ9mgm3W/fLcsud0p9vAbI2voUtF+
X-Gm-Gg: AZFdTZe75HIRJXhK5nU/uE7UkucEuo3UfulkNkwX+yse2iBzPj0TeivXfJQGNNw+exw
	HOfiuwLVurTRPoI/8a7+uhjZTySyeMZAHfyX9WpH65+jnCIeBfyxXyu2vb6g84CUmIzIo4DI1dg
	9ruYXmZk3diFX3p//1fXQnweZQ3Vn7l68bmWD68iPkiETHEf3mgJVjtJVg6o2av3mOkC+NfNdT/
	+bGwb3eoW7AxrZ/avZ32nXszhxV7j1CAgI1tReSlSWNhrr8wfhxAevt4nGW5U+DWnkAEaIYRSS7
	rzC62pWa1WIVVdMVdMZrqSH2anUUzDpSd0joX2s5dIiCAh9R2S+0nLQ4R9qHAp82e8xik4V/k+d
	zhsRKhEMdcDcRgKnf7nXyZO9Z/oO0hLIELFHFvwQhYIYU4BqUwrqKwUkUGq22370LrV0J2TrpZf
	m/1IDAX5FyVEso/ZhceInt+L5/cWgesZCKKiFWSdUE3HadZ9ZcTzfZI2qT4sAweHLhjbg4GE370
	8DCmMi0sJRQBPRzzQ0nsRfTXEvvzpCgEtRioq31W1RtCGmThL6Tnppd6yGKTR3j7yurJmvYz26+
	B4tyS3EGkhII+SFVJc0T2IDAmA==
X-Received: by 2002:a17:90b:2f4e:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b5cb8698d9mr1817537a91.38.1796336489010;
        Thu, 03 Dec 2026 14:21:29 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm704932a91.3.2026.12.03.14.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:21:28 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 4 Dec 2026 07:23:21 +0900
To: Jonathan Cameron <jic23@kernel.org>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v1 03/14] cxl/region: Add dynamic DAX region support
Message-ID: <axHr2aCZTl7qOGCK@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-4-anisa.su@samsung.com>
 <20261117023201.5eee045c@jic23-hlaptop>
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
In-Reply-To: <20261117023201.5eee045c@jic23-hlaptop>

On Tue, Nov 17, 2026 at 02:32:01AM +0000, Jonathan Cameron wrote:
> On Thu,  5 Nov 2026 08:02:27 +0900
> Anisa Su <anisa.su887@gmail.com> wrote:
> 
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > CXL DAX regions must allow memory to be added or removed dynamically
> > to support DCD. In addition to the quantity of memory available, the
> > location of the memory within a DC partition is dynamic, based on the
> > extents offered by a device.  CXL DAX regions must accommodate the
> > dynamic movement of this memory in the management of DAX regions and
> > devices.
> > 
> > Introduce the concept of a dynamic DAX region. A dynamic region
> > carries the shareable and read-only properties of the partitions it
> > decodes, fixed when the region is created: every endpoint decoder
> > attached to it must point at a partition with exactly those
> > properties, and the region's 'mode' reports the matching selector.
> > 
> > A dynamic region has no capacity when it is created, so the DAX device
> > that cxl_dax_region_probe() creates for every region gets size 0
> > instead of the region size: a seed that claims no capacity the device
> > has not offered yet.  Its dax_region is created with IORESOURCE_DAX_DCD
> no capacity has not been offered?   no capacity as the device
> has not offered any yet. perhaps.
Yeah oops awkward wording. Combined with Alison's feedback:

A dynamic region has no capacity when it is created, so the DAX device
that cxl_dax_region_probe() creates for every region gets size 0
instead of the region size: a seed that claims no capacity, as the
device has not offered any yet.  Its dax_region reports 0 bytes
available and is created with IORESOURCE_DAX_DCD rather than
IORESOURCE_DAX_KMEM, so the DAX devices on it bind to device_dax and
not to kmem.

> > rather than IORESOURCE_DAX_KMEM, so the DAX devices on it bind to
> > device_dax and not to kmem.
> > 
> > Indicate 0 byte available capacity until such time that capacity is
> > added.
> > 
> > While DCD is disabled, auto region creation and the region 'target'
> > write refuse endpoint decoders on a DC partition with -ENXIO, as the
> > decoder 'mode' write already does. The sysfs entries for manual region
> > creation follow in a separate patch.
> > 
> > Additionally, dynamic regions complicate the range mapping of dax
> > devices. There is no known use case for range mapping on dynamic
> > regions. Avoid the complication by preventing range mapping of dax
> > devices on dynamic regions.
> > 
> > Interleaving is deferred for now.
> > 
> > Based on an original patch by Navneet Singh.
> > 
> > Signed-off-by: Ira Weiny <iweiny@kernel.org>
> > Co-developed-by: Anisa Su <anisa.su@samsung.com>
> > Signed-off-by: Anisa Su <anisa.su@samsung.com>
> > Tested-by: Wonjae Lee <wj28.lee@samsung.com>
> > Tested-by: Junhee Park <jh9934.park@samsung.com>
> > Tested-by: Heesoo Kim <habil.kim@samsung.com>
> 
> A few small things inline. 
> 
> > @@ -2411,6 +2432,7 @@ static size_t store_targetN(struct cxl_region *cxlr, const char *buf, int pos,
> >  	if (sysfs_streq(buf, "\n"))
> >  		rc = detach_target(cxlr, pos);
> >  	else {
> > +		struct cxl_endpoint_decoder *cxled;
> >  		struct device *dev;
> >  
> >  		dev = bus_find_device_by_name(&cxl_bus_type, NULL, buf);
> > @@ -2422,8 +2444,14 @@ static size_t store_targetN(struct cxl_region *cxlr, const char *buf, int pos,
> >  			goto out;
> >  		}
> >  
> > -		rc = attach_target(cxlr, to_cxl_endpoint_decoder(dev), pos,
> > -				   TASK_INTERRUPTIBLE);
> > +		cxled = to_cxl_endpoint_decoder(dev);
> > +		if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM &&
> > +		    !cxled_dcd_enabled(cxled)) {
> > +			dev_dbg(dev, "DCD not enabled\n");
> > +			rc = -ENXIO;
> > +			goto out;
> > +		}
> > +		rc = attach_target(cxlr, cxled, pos, TASK_INTERRUPTIBLE);
> >  out:
> >  		put_device(dev);
> Could tidy this up whilst here and use a __free() for the put device.
> Entirely up to you though.
> 
Good point, dropped the out: label

> >  	}
> 
> > @@ -3808,10 +3845,18 @@ static struct cxl_region *construct_region(struct cxl_root_decoder *cxlrd,
> >  	if (part < 0)
> >  		return ERR_PTR(-EBUSY);
> 
> There are quite a few cxled->part[part] lookups in this function. Perhaps
> a local variable for that is worth introducing?
> 
Added local variable const struct cxl_dpa_partition *dpa_part to use for the
lookups.

Thanks,
Anisa
> >  
> > +	if (cxlds->part[part].mode == CXL_PARTMODE_DYNAMIC_RAM &&
> > +	    !cxled_dcd_enabled(cxled)) {
> > +		dev_dbg(&cxled->cxld.dev, "DCD not enabled\n");
> > +		return ERR_PTR(-ENXIO);
> > +	}
> > +
> >  	do {
> >  		cxlr = __create_region(cxlrd, cxlds->part[part].mode,
> >  				       atomic_read(&cxlrd->region_id),
> > -				       cxled->cxld.target_type);
> > +				       cxled->cxld.target_type,
> > +				       cxlds->part[part].shareable,
> > +				       cxlds->part[part].read_only);
> >  	} while (IS_ERR(cxlr) && PTR_ERR(cxlr) == -EBUSY);
> >  
> >  	if (IS_ERR(cxlr)) {
> 
> 
