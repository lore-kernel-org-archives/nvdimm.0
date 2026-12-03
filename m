Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330561;
	b=AgUeV3eEnh9jkxLRliNjMk0VtDAgqeP5OTgGSXyhYXVig2NlZC20MZOjRmbeElcQecwT
	 dOqFfcUnICG916o0vGeeuUSfLb6ikcEzIHaQMhBsSqsJ2kWlXBStfkPyvdMW7B0PNmkHz
	 0xNsEE7+LlFpTkpXc2Wkk/B7u2yD7TOL8gHnM87h/UWjPMkhqC54B+lPqfpXNUhu9ZrYB
	 BD+LUdz3JIEGeJbRvW3mct3FjOd4ZJ5l/1c4e2CmCiUIyB3Vu2v3mDfjT9o8D4xm8GFZ2
	 cOjg4avpC+KsjEDVHunNH6ZZC9b2V3rZamRG0Ozek6qxnYutfPPPFZDzvFKVenzzCAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4zGJAGOLR0EBRp/iPw3zUeOLFLQ23r8bOrSQ8jbKsis=;
	b=aO7Rp3N/O2eXzfWYSd7HkP3ltvtV9UJr7g/GJQeAnNa04J1LLuopa7GSmR8J3BAL2+sn
	 ZVE5djpZczyxDitDwrGqrt7giKWjmySkFL0rh8RT53gM4gTfipvUlH/UYvRjT2H4J6bAv
	 MMe4CfSAka+7C41WfAapWQPwz7O+/Qa8efChn1hPKxW5IykIG0gS107oAtHj/aZL/Yqr3
	 tHl3nU2m7MGS4RUNqe6HhNW6rPua/gcwjKqDQwmSvl7OfVsx9M8fI5i5JQcZC8yIMl3ch
	 I30ZawOO8vQcwIOK0UPR8as94q+CsBk4qeFveWzEKof4SO5+mUIXPxtpVveAqFtCiUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0jm+rX9;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6021606A335
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 20:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6021606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0jm+rX9
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04bea9a93so2923095ad.3
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 12:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796330560; x=1796935360; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4zGJAGOLR0EBRp/iPw3zUeOLFLQ23r8bOrSQ8jbKsis=;
        b=f0jm+rX92wQ4hYOReDaPJ+tGTW9J/0JTZxRd3LBb6aIjUa+fw3HheT5JHRBWDZnGE0
         U7Vee3b+AaGnwoOisX9bNMmaVkHM4QBFp8+Hn6MERaAua2UWPPPuuCFeCGmOUGCE6dPS
         I5Vlk87ZQA2wBJ5RqLE16KqJ1q4UPvS7jsy5+IZ3ses4UB7nECAD1Cs3kZom5yg5nK+K
         AwHwXjHfKqmTqPv9zqKQYlEXXrQ0NQMtLio8HbpGyW60tLcvA1pJvnEhNs4edNuRKr5y
         ehaUPXBVdeZ9v5/TrDojXrc/HsmwVdoEs0ENh9Eo9up8vaklKKg254B4fCse20pZNjIG
         rOlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796330560; x=1796935360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4zGJAGOLR0EBRp/iPw3zUeOLFLQ23r8bOrSQ8jbKsis=;
        b=hYW+bD0eUR4oiCd/kOsQwUYL6p30KN+Ef7ejjaL/xtjy9c3etZSlR+pJxmbiIbViDr
         ISd+hmtf60gRLyqmuFMaPT7FdSAZr1c0iJ6ATqAos6G/Bv1Yi3dsJcIkn90S/6MVJ1JH
         RPgPPdj6JSfRlvWVhXMb57fT9u4LbUHJh9Usc2pxT5rEp3Eqg8pnYUyYUKp6WwW4LQPP
         46sSl1bPS3RyMq8wchYCSQchLfNmff34Pr1uUwX7ncyUuR42n4jzbqgOiq5P6t3wMVUB
         gKOMm+a2vlcBzc/z4Aijl7uer3dw/q5fL9uUCHn5tD7bJ0so57uAv+t0TSicQf+vB3oY
         RAqw==
X-Forwarded-Encrypted: i=1; AL+hErFnud3hklj7emNHmNZFpXpX57xWI2zV1Mgr1D0L4Iv8s5iOwlo2urrn7EfCuOGA978/b9CEO00=@lists.linux.dev
X-Gm-Message-State: APuU4Z+95SW1mWOBPJyI95pI7fYEI2ac1d5omkCjrF8H2TG4KE0XQ9Hv
	Y1fmcnXWWwBGR3Llb/8N7ElHTEffjlDDTDiazf0+wLbEipUzQHRlTIka
X-Gm-Gg: AZFdTZela+n557F0qG0qqpyHr+yfWpXWpSWXiMYInKGejF74ogwlo9Il5Q+ONg+YBAV
	CDRPeKS9ZSiMvOMICKjlv7ewptqSb5oInOXltLufBtht1El3krnPaai1TFSCPEB3a5zvo7+5dUc
	OMYEHPQFBSvWOTDExclREDqy5237N5EGOdlpnSrKeloYEGRd/KzDGROfBi+43+a7KN5RZZq9FIT
	nOg4/EwfP+BDGKON44GqhjYGw19LZPD8exQ9U13iycqtPIW/SRDDKbJPeAXiprqP7ya9up5XHp9
	qPlKf0JkmITAtnwRW4VufzvBajq3yujTUPipOYwi1b+UbT+0pWHQ8ZDV/mIAEcWS3NIXl1XV8Ez
	xekNPLeqP5CVhTOJ2be1U7aFrZ17efgBcWJiFISliyMsMhtxSWTnrQiDw27Ak+iWPcS1lTUwm75
	w8i7/MebzLUH7Vr460NxMxw7fsB03JRl7FBsZFBR7Sr7UNCf4DGklFdCf+xYSP9EXUw3t9u1qgW
	zzr2QL2/jHyKwQ0zh/Sw4e9xC0XqbFQyG3feZKe562Ukji+lLapyP/TKPD188oDRQQZSRpGuOLt
	xn/K2Ey4DyPqEG/AFdikcrZbVA==
X-Received: by 2002:a17:903:19cb:b0:2e9:3dd0:c8d with SMTP id d9443c01a7336-2f03f1cf44emr500404205ad.14.1796330559906;
        Thu, 03 Dec 2026 12:42:39 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79422f6sm269265ad.53.2026.12.03.12.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:42:39 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 4 Dec 2026 05:44:32 +0900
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
Subject: Re: [PATCH v1 02/14] cxl/port: Add dynamic capacity options to
 endpoint decoder mode
Message-ID: <axHUsOUuIjPpFTrL@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-3-anisa.su@samsung.com>
 <20261117022228.43725ce7@jic23-hlaptop>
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
In-Reply-To: <20261117022228.43725ce7@jic23-hlaptop>

On Tue, Nov 17, 2026 at 02:22:28AM +0000, Jonathan Cameron wrote:
> On Thu,  5 Nov 2026 08:02:26 +0900
> Anisa Su <anisa.su887@gmail.com> wrote:
> 
> > Endpoints can now carry a dynamic ram partition following the
> > persistent memory partition. A DC partition is further described by
> > two properties reported in its CDAT DSMAS entry: shareable and
> > read-only.
> > 
> > Expand the decoder mode to accept 'dynamic_ram', 'dynamic_ram_shared',
> Time to argue about bikeshed colors.
> 
> So we want the subtle distinction between shared and shareable?
> Shared implies it is happening, shareable that it might.
> 
> I don't really care either way.
> 
Went with shareable for v2.

> > 'dynamic_ram_ro' and 'dynamic_ram_shared_ro'. cxl_dpa_set_part()
> > selects the first dynamic ram partition whose properties match exactly.
> > 
> > DCD may be disabled during validation after the DC partition(s) were
> > added to the DPA layout, so a decoder may only be assigned to a DC
> > partition while DCD is enabled for its memdev. Add a helper,
> > cxled_dcd_enabled(), to check cxl_dcd_supported().
> > 
> > Signed-off-by: Anisa Su <anisa.su@samsung.com>
> > Tested-by: Wonjae Lee <wj28.lee@samsung.com>
> > Tested-by: Junhee Park <jh9934.park@samsung.com>
> > Tested-by: Heesoo Kim <habil.kim@samsung.com>
> > ---
> >  Documentation/ABI/testing/sysfs-bus-cxl | 25 +++++++----
> >  drivers/cxl/core/core.h                 | 23 ++++++++++-
> >  drivers/cxl/core/hdm.c                  | 21 ++++++++--
> >  drivers/cxl/core/port.c                 | 55 ++++++++++++++++++++++---
> >  4 files changed, 105 insertions(+), 19 deletions(-)
> > 
> > diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
> > index 7352dbd70bc7..bcbc44fea6db 100644
> > --- a/Documentation/ABI/testing/sysfs-bus-cxl
> > +++ b/Documentation/ABI/testing/sysfs-bus-cxl
> > @@ -339,22 +339,29 @@ Description:
> >  
> >  
> >  What:		/sys/bus/cxl/devices/decoderX.Y/mode
> > -Date:		May, 2022
> > -KernelVersion:	v6.0
> > +Date:		May, 2022, November, 2026
> > +KernelVersion:	v6.0, v7.5 (dynamic_ram)
> >  Contact:	linux-cxl@vger.kernel.org
> >  Description:
> >  		(RW) When a CXL decoder is of devtype "cxl_decoder_endpoint" it
> >  		translates from a host physical address range, to a device
> >  		local address range. Device-local address ranges are further
> > -		split into a 'ram' (volatile memory) range and 'pmem'
> > -		(persistent memory) range. The 'mode' attribute emits one of
> > -		'ram', 'pmem', or 'none'. The 'none' indicates the decoder is
> > -		not actively decoding, or no DPA allocation policy has been
> > -		set.
> > +		split into a 'ram' (volatile memory) range, 'pmem' (persistent
> > +		memory) range, and dynamic capacity ranges. The 'mode'
> > +		attribute emits one of 'ram', 'pmem', 'none', or a dynamic
> > +		capacity selector: 'dynamic_ram', 'dynamic_ram_shared',
> > +		'dynamic_ram_ro' or 'dynamic_ram_shared_ro', composed from the
> > +		shareable and read-only properties of the partition the decoder
> > +		points at. The 'none' indicates the decoder is not actively
> > +		decoding, or no DPA allocation policy has been set.
> >  
> >  		'mode' can be written, when the decoder is in the 'disabled'
> > -		state, with either 'ram' or 'pmem' to set the boundaries for the
> > -		next allocation.
> > +		state, with 'ram', 'pmem', or one of the dynamic capacity
> > +		selectors to set the boundaries for the next allocation. A
> > +		selector picks the first dynamic capacity partition whose
> > +		shareable and read-only properties match it exactly, and is
> > +		accepted only while the driver has dynamic capacity enabled
> > +		for the device.
> >  
> >  
> >  What:		/sys/bus/cxl/devices/decoderX.Y/dpa_resource
> > diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
> > index 8a81be004d00..24fbb5718abc 100644
> > --- a/drivers/cxl/core/core.h
> > +++ b/drivers/cxl/core/core.h
> > @@ -6,6 +6,7 @@
> >  
> >  #include <cxl/mailbox.h>
> >  #include <linux/rwsem.h>
> > +#include <cxlmem.h>
> >  
> >  extern const struct device_type cxl_nvdimm_bridge_type;
> >  extern const struct device_type cxl_nvdimm_type;
> > @@ -18,6 +19,25 @@ enum cxl_detach_mode {
> >  	DETACH_INVALIDATE,
> >  };
> >  
> > +static inline struct cxl_memdev_state *
> > +cxled_to_mds(struct cxl_endpoint_decoder *cxled)
> > +{
> > +	struct cxl_memdev *cxlmd = cxled_to_memdev(cxled);
> > +
> > +	return to_cxl_memdev_state(cxlmd->cxlds);
> > +}
> > +
> > +/* Type-2 devices have no memdev state; nothing else leaves @cxlds NULL here */
> 
> Seems like an odd comment given cxlds isn't visibly used in here.
> Perhaps needs to refer to it via a specific path?
> 
Oops, meant to say mds is NULL for Type-2. Reworded to:
"Type-2 devices have no memdev state, so @mds is NULL for them".

> > +static inline bool cxled_dcd_enabled(struct cxl_endpoint_decoder *cxled)
> > +{
> > +	struct cxl_memdev_state *mds = cxled_to_mds(cxled);
> > +
> > +	return mds && cxl_dcd_supported(mds);
> > +}
> 
> 
> > diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
> > index f3705ea44db7..9b71b58d4e36 100644
> > --- a/drivers/cxl/core/port.c
> > +++ b/drivers/cxl/core/port.c
> > @@ -203,6 +203,40 @@ static ssize_t target_list_show(struct device *dev,
> >  }
> >  static DEVICE_ATTR_RO(target_list);
> >  
> > +/* Dynamic capacity selectors: the flags name one kind of DC partition */
> > +static const struct {
> > +	const char *name;
> > +	bool shareable;
> > +	bool read_only;
> > +} cxl_dc_modes[] = {
> > +	{ "dynamic_ram",		false,	false },
> > +	{ "dynamic_ram_shared",		true,	false },
> 
> This rather highlights the disconnect in naming. 
> 
Yep, renamed all to shareable

Thanks,
Anisa
> > +	{ "dynamic_ram_ro",		false,	true },
> > +	{ "dynamic_ram_shared_ro",	true,	true },
> > +};
> > +
> 
> 
