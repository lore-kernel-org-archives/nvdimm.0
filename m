Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335648;
	b=Q92H+scGl7Q/5pgE7nBdtsTPVse0oyWut4mRiNBHp0jdYQpnEW3xPupS3TaFEw5SU/yE
	 lRMnyhsL08rwstUkAOKdVyrGDk7Lfx45xEgk38z4E+UxPfnuTFsS3pMOyxM4TXiRvnEx8
	 caeY2ZfWXbhz23GDpll4G6vpHVK7kBBWTnlGriKuvxE4KuupxO/dlO50y5kpYZVO8L676
	 /KqGKtdeGH5J8jXe/Rwn3IRfYsOd9blWK3cxJc/qBtpD+YvH5/3GRj7Z6OHUlbrV3VOpe
	 ErIdVHWUJlxx4ujuXsgcq/ykzHIcNxa5P1GVL0HTFztRscr+R/8bJFiK3hIjrKemRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YUlUKTbZdxbsPEqUhCIz1w7mTmvcUPxb69+Vq7EsCVs=;
	b=EgWrNfIrAj8pOy1damPjG29m3UhsknlXek2GT6Ueq28ztcU5CttXguD3OEZQGjDTlgXM
	 E4Ss9s4kyTpRKMk6H32RI8ucrfRD9FUztn1+gTWi43l0E7L1HouLUSTxWOQdADDDNEwPY
	 mcWusxF/2RnGfHh/0BNx+gOWR+duh70RSwj+dsqvcC1NeS4/EDU+0Y21UXIhuekN6v8w8
	 2uQvJL15t1n2rD+u0xsoTWUyQzT2KUk40TgWgQU8giDGWd49ptCUoa9sYMYlT/RwTirqK
	 5rThLfqzNHh1ggZlVhiOsgXKchw8X4nzLt5X6AYW33BnIAUuyiOochT1+Z5I45gfczw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpPTUZAe;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B1B606A332
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 22:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B1B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpPTUZAe
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so44349a91.3
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 14:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335647; x=1796940447; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YUlUKTbZdxbsPEqUhCIz1w7mTmvcUPxb69+Vq7EsCVs=;
        b=SpPTUZAe2VAnbAcJaDMIjXOvbFL1b+vAkT5iTN4yzSfhEMnEvujfWrRdgySaJfmRd2
         XKjL91yM1Qy/jf6Z2xti9sk9jM73kHdMryVd5R9al4OffNKGP/kirtKxV9WUuKapYBZh
         NOCBoQb2LR47f8l8uQH0NWf08Fe0YXtNYN3ih1KOsPiuROtQ0J+KG0LgqtfLYb6P7P9y
         VK7Jkmsh+VK/z+xcfOaUW++8Nkqd6MkJKVP8uc43bl3OELjmrXM+RIMTjxueqz1v/1U/
         JFIC6saQOS9Om7aQn+ED514+8qrjhwhPkJe3sMAGrTybHrqbzkEofjLgSipkU5LQVHD1
         PZeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335647; x=1796940447;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YUlUKTbZdxbsPEqUhCIz1w7mTmvcUPxb69+Vq7EsCVs=;
        b=SwIqtOHTuTyQMOpkQZPP/iw7INku2sDW3jW0gGmZabnCNCoIjn2elLbz+Idue3EzUO
         O+USOuA6WG7Tbh+f2m1AzXjnQgP/IVvXeQNBxqtnVgsiSC3XTfMg3HndgcB9rKo7OP8I
         CeikHXHew94TUeHkWZrmkT17ISTvPIjNXHbNKb6N6skTEAmyw4zfcPP3My+f/bBJJYuQ
         0awmYHtKGzHLZHkx585cu/L9g1xtsT0UAzGZ/e8OER32oABSKCQN3070q451HFyKlQ52
         q5+Sot4OjnYqtp21WUW5joV5AOHexPlbKnCXTEyE5tdsvpbGzd42aZJnh0hVuYViunWD
         fAkw==
X-Forwarded-Encrypted: i=1; AL+hErHZAOspKGIJ+DhxVpSOYdJ8oQD20XXPm/Wx9Rr4q7PMjm4E5oSXKZc5x8N2g0h7fc3ciMyddAA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+HUJ2Lzv3ziS+9IpH/mCVVGS9KOBhujUCZi/UeKE+9gslgFsse
	MsjM7lyfmygGJJlcbGTuBQOIuAKbR8vqlION4Fct2O8Zg8x+sUYkBjuB
X-Gm-Gg: AZFdTZfpCRMt7WSORwWO78QBorjDh/cd9/4qQw8SC1MlIWg8HmyJaCLhm9raDKy3qkT
	zc09emAesB0tukH6xyNP+DcM68HuGNH4uNQHChU5EE2CRqtIGZOoseaD9ElHcHuY7SgQt7R97K1
	z6UuMs6m3FWlhDIGjBNjXep+xY+7fV5JiJsH1arDJQs65lu2tXgiV/qbas2vSufyczDggcu04XD
	vqsknmVBey2rsyEvJPdFjMlDfKjoiXPXGJb7rDOHPqUIGgz3DNoMPP8poVC77c3LGk5VHJI1FdG
	3lwPcTXzPuUwr8BwRdBCohTTrLMyN5Wc5H0JpGfCUyZHxlSsM5MpifPGJl0pbCyX5zXxc0YH+vl
	eZLtlGWxxi1RAn3C3tjT7DZ2YD+PoCkLRySLAZq+W8ZWZ9MmkzTxe3e7ki6q4xR1XCIzRve/mwE
	0J0r2dFrrMcUWxJklOCIj/1naK9q9iVw+hur2msew+cTI0hU5L/dovQr4JH4NYnro3VSASf7LCK
	dYc//eWw25pA0wo+olPLbdAVaKRHKLLCmnZA5ZKmGyVU9zyKpAeD68sOesIef5l8ZpbFUAOKo9c
	bCLepJpj+hVNFqBrdCVwphgYpg==
X-Received: by 2002:a17:90b:4ccb:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b41c8d95e5mr44921204a91.18.1796335646815;
        Thu, 03 Dec 2026 14:07:26 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm6175370a91.5.2026.12.03.14.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:07:26 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 4 Dec 2026 07:09:18 +0900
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
Subject: Re: [PATCH v1 03/14] cxl/region: Add dynamic DAX region support
Message-ID: <axHojujenTt1yelZ@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-4-anisa.su@samsung.com>
 <awXdpbmU0HSXK_uB@aschofie-mobl2.lan>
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
In-Reply-To: <awXdpbmU0HSXK_uB@aschofie-mobl2.lan>

On Tue, Nov 24, 2026 at 10:55:33AM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:27AM +0900, Anisa Su wrote:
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
> > rather than IORESOURCE_DAX_KMEM, so the DAX devices on it bind to
> > device_dax and not to kmem.
> > 
> > Indicate 0 byte available capacity until such time that capacity is
> > added.
> 
> Is "until such time that capacity is added" describing this series?
> dax_region_avail_size() returns 0 for every DCD dax_region.
> 
> Maybe just say the available size is always 0 here, and leave the
> change to the series that makes extents usable?
> 
> This paragraph also seems to repeat the one above it. Maybe drop or 
> fold in.
> 
Reworded to one paragraph that just mentions 0-size seed device for DC
regions:
A dynamic region has no capacity when it is created, so the DAX device
that cxl_dax_region_probe() creates for every region gets size 0
instead of the region size: a seed that claims no capacity, as the
device has not offered any yet.  Its dax_region reports 0 bytes
available and is created with IORESOURCE_DAX_DCD rather than
IORESOURCE_DAX_KMEM, so the DAX devices on it bind to device_dax and
not to kmem.
> > 
> > While DCD is disabled, auto region creation and the region 'target'
> > write refuse endpoint decoders on a DC partition with -ENXIO, as the
> > decoder 'mode' write already does. The sysfs entries for manual region
> > creation follow in a separate patch.
> 
> No later patch in this series adds the manual creation files.
> Maybe just drop comments about what this phase now doesn't do.
> 
Okie dropped all references to manual creation.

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
> > ---
> >  Documentation/ABI/testing/sysfs-bus-cxl |  5 ++-
> >  drivers/cxl/core/region.c               | 60 ++++++++++++++++++++++---
> >  drivers/cxl/core/region_dax.c           |  6 +++
> >  drivers/cxl/cxl.h                       |  4 ++
> >  drivers/dax/bus.c                       | 10 +++++
> >  drivers/dax/bus.h                       |  1 +
> >  drivers/dax/cxl.c                       | 17 ++++++-
> >  7 files changed, 93 insertions(+), 10 deletions(-)
> > 
> 
> snip
> 
> > diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> > index f4a9839c73d2..fc9139ce358f 100644
> > --- a/drivers/cxl/core/region.c
> > +++ b/drivers/cxl/core/region.c
> > @@ -495,6 +495,11 @@ static int set_interleave_ways(struct cxl_region *cxlr, int val)
> >  	int save, rc;
> >  	u8 iw;
> >  
> > +	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM && val != 1) {
> > +		dev_dbg(&cxlr->dev, "Interleaving and DCD not supported\n");
> > +		return -EINVAL;
> 
> perhaps sync this msg with devm_cxl_add_dax_region() messaging,
> which emits: "Interleaving DC not supported"
> 
Synced, and from your feedback below, the interleave_ways != 1 check was moved
from devm_cxl_add_dax_region() to construct_region(). And now both read
"Interleaving DC not supported".

> 
> snip
> 
> > @@ -2737,6 +2765,8 @@ void kill_regions(struct cxl_root_decoder *cxlrd)
> >   * @cxlrd: root decoder
> >   * @id: memregion id to create, or memregion_free() on failure
> >   * @mode: mode for the endpoint decoders of this region
> > + * @shareable: dynamic region: its partitions must be shareable
> > + * @read_only: dynamic region: its partitions must be read-only
> >   * @type: select whether this is an expander or accelerator (type-2 or type-3)
> >   *
> >   * This is the second step of region initialization. Regions exist within an
> > @@ -2748,7 +2778,8 @@ void kill_regions(struct cxl_root_decoder *cxlrd)
> >  static struct cxl_region *devm_cxl_add_region(struct cxl_root_decoder *cxlrd,
> >  					      int id,
> >  					      enum cxl_partition_mode mode,
> > -					      enum cxl_decoder_type type)
> > +					      enum cxl_decoder_type type,
> > +					      bool shareable, bool read_only)
> 
> match kernel-doc to this order of params.
> 
oops, fixed!

> snip
> 
> > diff --git a/drivers/cxl/core/region_dax.c b/drivers/cxl/core/region_dax.c
> > index de04f78f6ad8..47c9c52a3902 100644
> > --- a/drivers/cxl/core/region_dax.c
> > +++ b/drivers/cxl/core/region_dax.c
> > @@ -84,6 +84,12 @@ int devm_cxl_add_dax_region(struct cxl_region *cxlr)
> >  	struct device *dev;
> >  	int rc;
> >  
> > +	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM &&
> > +	    cxlr->params.interleave_ways != 1) {
> > +		dev_dbg(&cxlr->dev, "Interleaving DC not supported\n");
> > +		return -EINVAL;
> > +	}
> > +
> 
> Not sure probe is the right place to refuse an interleaved auto region?
> Look at if refusing for ways != 1 for a DC partition in construct_region().
> IIUC that would refuse before anything is assembled.
> 
Agreed, v2 now checks interleave_ways != 1 in construct_region() instead of
here.

Thanks,
Anisa
> snip to end
> 
> -- Alison
> 
