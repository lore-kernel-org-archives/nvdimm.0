Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332160;
	b=SbXabId3CsI+0ddekikmwj5L/J5enBEMT4/ZFBxqifn1UaTzDK9AkPa0cEjLzngyQrAZ
	 4wPbb/xThzQOMc9j9Kmov5PJ+J2BUwBwcBymqlnfURPiQtS0x79BH52ZUMjFHoQo86LGa
	 SbDwQLwXIV/0jCa0Wxu4gYLQ7LonJ/fnUB7wMu0NQW1TaNgg+9as9Y4GOFClv4MHfusNH
	 QaNFWRk5d6Z77C5oEnwSdZC/FcFdK2/Fv15vVaJyFCX06Y1xtP20empufl1yrBbfOrg4j
	 APaoIdMDrCPNefY3jWWAB8iKeE5+JQduLc3MUIlPdMMckKdAfzsSdbN6D+5lvWbAKqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TgEr6/4h3lDD24YF4NU72ydjMb9HRle3AKNWsxm7YYE=;
	b=iT7kprNstdFsZiPTfCzMJi66rPC2c43mZBvP8xGkap4gINxo+tYDjB3jiCmtUVjptlR+
	 9DVpMqEhAFzGHMoEdWGDrVxx2ulbqvCz2O3lE1cFseSZbt8dkGnFv1ub/BEbYGPmgJ1JS
	 JNETjs/LuJv3SR52R7eZtzf+kx9+iYSBaT7DdcOkGvR2A6iOXjiXWSAlw+/+wbKAJ35yC
	 0FzCHdGkHMMk4tXCS9645Bb3Jau3+PvGcPgTeyAt705ocC4TecwFF5EVGeo/AY8qvEh94
	 8RwU9JxN8cMvweP6mcS4TCmNARUnT7V52p/4vTyxYYk7bWM/OJjD1+GL/agt4q+pxDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/7q3OIc";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3D7606A32D
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 21:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/7q3OIc
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdab938dc83so127374a12.3
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 13:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796332159; x=1796936959; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TgEr6/4h3lDD24YF4NU72ydjMb9HRle3AKNWsxm7YYE=;
        b=b/7q3OIcbr6Oky1qLTNrfcSVR9etvo5YC8SeX6gA29WALkwh4KC4Uk08ck/USGREhI
         x4+TjJX5t1Vg9IqxV30J/w1zLO5EHrjJdLCODEMm81Txr572d+ICnc9BrbYg6A3NPRi9
         /YLp6lBPEJvjUttngNqBZ4ouaDJYLjTdG2m/5nZcFb9ysSigRGMhR3Y+rgiUra9me2zU
         bLZTm9flR80vLzmUv2ivVJqfzXTBpcmZP0n15AQ7SVGyOQs97jqyU8n4mbuI8xORK+9y
         BVE8yF11pMsrVV8CLB69BLj4GEF6vZ+DEQr1PWeeLNB7qaFHZ5+MddHjwi9grvUC30Cn
         TKzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332159; x=1796936959;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TgEr6/4h3lDD24YF4NU72ydjMb9HRle3AKNWsxm7YYE=;
        b=w3FGIjs9lwZknwRryhyU/rDt0kqR4iviq2RaQFmMiNspleSJ3UiEMH9GIoAJO8AUVB
         47Oo62Xp5K/keJOvwihnacChVIjbwnoHVOV3gZK/duUz5TadyD0bxLdRsqO70Qc92EQQ
         Umo+K1rY7jXi8wt7Lf7Af6v2yF1Lor4b2AeVI5nAkt/5P53xgEPvM4e0zWvFnsDM6RhL
         hG337vLFwLK62FU0iXTl7t+MjiEPYLcDl14g5J1mrfEHwTg+t3kLU8nU3P1XAOYp/Wqy
         iqlT768iUpLfPLoLe/ujtGHHmtJfgwlC8KFKnfGUXOBxA7V3mOWTN4oxGZuNh9DrEmA0
         NCsw==
X-Forwarded-Encrypted: i=1; AL+hErGbhYZEXk34RrJufbJ7iWMPgLHHJEvdTeG+fZx+Q9SKAUv+9gsJ01+t7gCJ67ga7unec2t5lA4=@lists.linux.dev
X-Gm-Message-State: APuU4Z+b8oK9E35Y30hx2WGhInh4OBrYuxdpZFRav8pN4i2CYbEo1WWf
	XV4EfzIPrj/tND+OgZrcDTShXmAjyS77aM9hhl4nSrScZA/VLaYhhb85j2RRZ1Uo
X-Gm-Gg: AZFdTZf7dGbxy13/Z2zs2Cg0Yeb1Mc5DjyfVyJOG/wUulDyekAK0jMT9VmM0t4MCJ3+
	+Quq2UusP5vQSBaxlpQCdvQ0TaA+elRxOjpY/yzmmDjcDqsfnEiezoL1uU3C44eOv74O7V94eVg
	EXfwk52BCBt5WvxcNdIZUQN0cuFJSBfTpuB3XYs6N9oBf3UsTS8pKv67SO8nwj/XTL7QPYnZbKw
	Ps1u9Gir0xVXLZXuk8BOa1C4uLeYR2FN6s6JrzqesYa7uw5HP6hwmEz35RRh/eZUTHhBv42X47z
	LZltkH4hIBC+rk2gt2ZTa/q2cxFF66NNljVDdnXaB87uCK34qS7gLOq338pH9Qb4An4jDPEq153
	TsIR3aq0gbpP0234T1uQ454DYrVmfRO123g8H+cCiq49GKKLt2cyM+5RMC/fjuukWIkIqTs4jru
	ou8RZS3xEkAaEcXmt5gORi5M+BXob0VoDEBythE8oUFJZ57YDaRuEBTDSA9fgzbY+fhHEbCGOqL
	N5gbsdY16MuaO/ymQpW5uGir65rOxRV+Hf9ahsIEWBtqCMtbb1EiLNhEXu3Y/H/iT5YJzNSce5F
	aFXUoC8o0JwbzWVwXB1jG9s3iQ==
X-Received: by 2002:a17:90b:5346:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b41c9bbe00mr42387506a91.66.1796332159286;
        Thu, 03 Dec 2026 13:09:19 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm340977a91.6.2026.12.03.13.09.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:09:18 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 4 Dec 2026 06:11:11 +0900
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
Subject: Re: [PATCH v1 02/14] cxl/port: Add dynamic capacity options to
 endpoint decoder mode
Message-ID: <axHa740VyWaeqiJC@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-3-anisa.su@samsung.com>
 <awXZItm1EwH2Qd5i@aschofie-mobl2.lan>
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
In-Reply-To: <awXZItm1EwH2Qd5i@aschofie-mobl2.lan>

On Tue, Nov 24, 2026 at 10:36:18AM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:26AM +0900, Anisa Su wrote:
> > Endpoints can now carry a dynamic ram partition following the
> > persistent memory partition. A DC partition is further described by
> > two properties reported in its CDAT DSMAS entry: shareable and
> > read-only.
> > 
> > Expand the decoder mode to accept 'dynamic_ram', 'dynamic_ram_shared',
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
> 
> snip
> 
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
> > +static inline bool cxled_dcd_enabled(struct cxl_endpoint_decoder *cxled)
> > +{
> > +	struct cxl_memdev_state *mds = cxled_to_mds(cxled);
> > +
> > +	return mds && cxl_dcd_supported(mds);
> 
> Same as Jonathan here.  It is mds, not cxlds, that is NULL for a Type-2
> device, so maybe:
> 
>   /* Type-2 devices have no memdev state, so @mds is NULL for them */
> 
Yep, reworded. Thanks!

> 
> > +}
> > +
> > +const char *cxl_dc_mode_name(bool shareable, bool read_only);
> > +int cxl_dc_mode_parse(const char *buf, bool *shareable, bool *read_only);
> 
> cxl_dc_mode_parse() is only called from mode_store() in port.c, here and
> for the rest of the series. Can it be static in port.c, with no
> core.h declaration?
> 
Yes, changed to static and dropped from core.h.

Thanks,
Anisa
> snip to end
> 
> -- Alison
> 
