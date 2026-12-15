Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294407;
	b=dBigawB4X22KFh4xlqCtS/25DmwdzCsQobF08sbE+y+tz8z8YgxiTsZazebVvqu0gUZB
	 IEIoL5HASAP2Qe5WMyQe9IYHXgg8qy88dhdnD1jjW2mOUGoezZOWEKIwk9k6MGE9848cH
	 Z6iOM7QYnRzhRtsl/nOIznqHEkFgekp6kEMbCOyQ0crmNzWc0D7XXaOH9zmbTSGPsdRww
	 sGdCWFcLYuhgMx0DDY+M9h28oo1JCxyYc5XPQBK+uqDKRORTARkaJy44l/uRs6H224IoM
	 BBY6dpIz+tK1bEaB9XyMYhyzm7MKcaIo//s2SblpiD/uJMx7TOS+owMvY54V7tTgiCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vv6YiN3JtQieUsMhoHSw/mYZDurOIztHYrxfv7cbQGw=;
	b=quoT9+NW8i3XfdH4gzzI0dG4C/ADrF9F795UN2WgijrMhI+Ki7vx2xSNZVugedtvGa1+
	 h7dYT+C0KtIkT6/Q8SYfYhVL/18DAr6E8ywCo2NQGXMyNqKo2r2VedPEeySjJvGrEfWqd
	 U1G3YNDIfgOpB9iUCW3bLPjweEa+hrE+Wyg6E0OOjP3dpjZn0kB56ZN8ux0Nn3peTeZra
	 3sbPoxMjj+apfzO45Tnt80rl15zYVDiffeuekAqpjj1KOWMyuBMA+9Ipq3FxTDmpRyAwQ
	 afJoAcJTtQhzOrreXJBs1A1jEsn/z8hD8WVqC0QFZuxfWKJVfGwwMv0T1GET9zg0e4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lm02chWF;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF101606A31F
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 00:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF101606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lm02chWF
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2a394335so171774eec.1
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 16:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797294406; x=1797899206; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vv6YiN3JtQieUsMhoHSw/mYZDurOIztHYrxfv7cbQGw=;
        b=Lm02chWFlNMvMauN4Q3V73vCmxddwOTwnMr1Fh6e3fDxl3RpNrlcNF8n8a+W9SqzT0
         hQkltB8It6W75BAFcM5F06r+1TpCfoo9bV34EqsJsRYnDvZtkjsoMLrCRBFEtari5Rrf
         yi/SySMnE70si76U2xkzbq+UAkknOkleNOw2d5nlYT4RMzmlacPOeH/y21pXQiRFMuZX
         1TS7kpTXk2HgH6r1U2dqvLWlM9xiql4MiJGzCYiyCSYw+4texDB69kL/NiAjWSbB5sPi
         n1dsYn81ns8X5LtcSQbOfVcLjJNiSTdSwLD/SZZpriFmWNiLswQf6xVUafi2H6hFsZLS
         XumA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294406; x=1797899206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vv6YiN3JtQieUsMhoHSw/mYZDurOIztHYrxfv7cbQGw=;
        b=1lHTNCz4Qoqkca6p8ay6iDAt7zLX2OLzSVb51FpuRmhdpGEi7Cw2Arzp4yubr3slX9
         jXpB8MGbfAGFo/tGrQ3NxFoo3xWKdu9YwgGE3zHhykbc4A2XuQOr/w2xIcKHjCraLho0
         Xf89i8I6WGUCdRu7NTDHYH60NhZ7TzUj5Q4X4y242CIt4G+VUavoasDIf7UC7hlaVuoy
         OsYHmBGDUlPDS+QsDBZIRIwmXLeE2hcVSaQ1oi2esdOJ7ZLUo8OOshOMrvm7x2ZfvZjR
         R6dUT0/T5305yW3VGDJjcm3FOxga+LZM6Hsfa7YoEzgcXPZ1f48qdz8r2b1fZJdCrcUe
         pxAg==
X-Forwarded-Encrypted: i=1; AL+hErEzEh2bTDQxpTEnkYVwwto+OWgNp10wW+YqUx0JkKvc3HYlS6brlTJV4D3QjwgZiRXK8btNix4=@lists.linux.dev
X-Gm-Message-State: APuU4Z8UC6O4Qm8Re6PxV7RsFcl+1y22NC5Npcbb3Z0z4Uap8cbwRmg1
	xbkD6B6J8mFc1Z/JLsifWL+GBPDfTJr7i8BlLfCrF3wo0MrFViBD8Upi
X-Gm-Gg: AZFdTZeyGesDbQcDNNVJcLfI0FH8Ru0o25HW1YXMp7uFQPE4IIFCAo+1ynyIe+U1CNe
	F4phIgmpx5HcUwPXZKHzhPf9+Twg1PzcSLmd9Ad+QrgtbvNup3p86HmzJXK+gMAlq71w0b8ks8u
	QxRrirhlLc2DcX4sK+ytyMu4ZOzONZvGbjzaR/mqw5ilOnhX61H/uW7M8AGizz9cmaV2A3WDNGI
	qJMBWnVOO5WV7e0fO+XZlwKBpa41ltflKWD+652jG1qmyiHPbTVYx37MY9GVYJMtDm0NX/S1v1B
	cuL4hl3tbvI7trXEMtqyCuphQ2hloj2+f0H/PVAfwZGA+dkws+Yg8nILntRbHgaW2wTJq4TyynG
	HdEq5mD2JUjPHTMZ1zn87em/fG3B40w/zmMWgYRTkwZ90I3rAk10q8NTuOxfH5cVLdNThvJm8Se
	deyzWRowXyV9m+u9geHVprLvURlGHoWy4vk5bWzASyz85gEvjrPUz/zMLCQCIgKwlQA828FWaBK
	SbY45DNvFrPmWGurh+mHh9NReMTBiwjF3ud3h+YffVbjyvc9GZUfOjQhaR0i73j+kN9Mq241ue7
	CUXRz+y4Q3pyKDNHIA0cYZ6k2+580yCSn+6MACKpjK4X7wjKVps+u0Bof3k=
X-Received: by 2002:a05:7300:7304:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-389fc98423fmr8821292eec.32.1797294405857;
        Mon, 14 Dec 2026 16:26:45 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm486546c88.0.2026.12.14.16.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:26:45 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 09:28:21 +0900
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
Subject: Re: [PATCH v1 13/14] cxl/mem: Trace Dynamic capacity Event Record
Message-ID: <ayCJpf6meayotYjQ@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-14-anisa.su@samsung.com>
 <aw340jP4CUdEWisT@aschofie-mobl2.lan>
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
In-Reply-To: <aw340jP4CUdEWisT@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 02:29:38PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:37AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > CXL r4.0 section 8.2.10.2.1.6 defines the Dynamic Capacity Event Record.
> > User space can use trace events for debugging of DC capacity changes.
> 
> 'DC capacity' expands to 'Dynamic Capacity capacity', just write
> dynamic capacity changes.
> 
oopsie, changed to "dynamic capacity changes"

> snip
> 
> 
> > 
> > Add DC trace points to the trace log.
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
> >  drivers/cxl/core/mbox.c  |  4 +++
> >  drivers/cxl/core/trace.h | 76 ++++++++++++++++++++++++++++++++++++++++
> >  2 files changed, 80 insertions(+)
> > 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index a18b41ff5d23..c60c10d7bd31 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> > @@ -1041,6 +1041,10 @@ static void __cxl_event_trace_record(struct cxl_memdev *cxlmd,
> >  		ev_type = CXL_CPER_EVENT_MEM_MODULE;
> >  	else if (uuid_equal(uuid, &CXL_EVENT_MEM_SPARING_UUID))
> >  		ev_type = CXL_CPER_EVENT_MEM_SPARING;
> > +	else if (uuid_equal(uuid, &CXL_EVENT_DC_EVENT_UUID)) {
> > +		trace_cxl_dynamic_capacity(cxlmd, type, &record->event.dcd);
> > +		return;
> > +	}
> >  
> >  	cxl_event_trace_record(cxlmd, type, ev_type, uuid, &record->event);
> >  }
> > diff --git a/drivers/cxl/core/trace.h b/drivers/cxl/core/trace.h
> > index 64c6ce0878e2..d7b237203bb5 100644
> > --- a/drivers/cxl/core/trace.h
> > +++ b/drivers/cxl/core/trace.h
> > @@ -1108,6 +1108,82 @@ TRACE_EVENT(cxl_poison,
> >  	)
> >  );
> >  
> > +/*
> > + * Dynamic Capacity Event Record - DER
> 
> 
> "DER" in this comment is the DRAM Event Record's acronym; the other
> records use their own initials (GMER, MMER, MSER).  DCER?
> 
Applied "DCER"

> 
> > + *
> > + * CXL r4.0 section 8.2.10.2.1.6 Table 8-229
> > + */
> > +
> > +TRACE_DEFINE_ENUM(DCD_ADD_CAPACITY);
> > +TRACE_DEFINE_ENUM(DCD_RELEASE_CAPACITY);
> > +TRACE_DEFINE_ENUM(DCD_FORCED_CAPACITY_RELEASE);
> > +TRACE_DEFINE_ENUM(DCD_REGION_CONFIGURATION_UPDATED);
> > +
> > +#define show_dc_evt_type(type)	__print_symbolic(type,				\
> > +	{ DCD_ADD_CAPACITY,			"Add capacity" },		\
> > +	{ DCD_RELEASE_CAPACITY,			"Release capacity" },		\
> > +	{ DCD_FORCED_CAPACITY_RELEASE,		"Forced capacity release" },	\
> > +	{ DCD_REGION_CONFIGURATION_UPDATED,	"Region Configuration Updated" } \
> > +)
> 
> Inconsistent strings, suggest
> s/Region Configuration Updated/Region configuration updated
> 
Changed to "Region configuration updated"

> 
> > +
> > +TRACE_EVENT(cxl_dynamic_capacity,
> > +
> > +	TP_PROTO(const struct cxl_memdev *cxlmd, enum cxl_event_log_type log,
> > +		 struct cxl_event_dcd *rec),
> > +
> > +	TP_ARGS(cxlmd, log, rec),
> > +
> > +	TP_STRUCT__entry(
> > +		CXL_EVT_TP_entry
> > +
> > +		/* Dynamic capacity Event */
> > +		__field(u8, event_type)
> > +		__field(u16, hostid)
> 
> Is Host ID ever valid in any record the host receives. Table 8-229
> defines it only for Add Capacity Response and Capacity Released, and
> those are reported only to the FM. Drop field?
> 
Thanks for catching. Those 2 bytes are now reserved_1 in struct
cxl_event_dcd:

struct cxl_event_dcd {
	struct cxl_event_record_hdr hdr;
	u8 event_type;
	u8 validity_flags;
	__le16 host_id;
	u8 updated_region_index;
	u8 flags;
	u8 reserved1[0x2];
	struct cxl_extent extent;
	u8 reserved2[0x18];
	__le32 num_avail_extents;
	__le32 num_avail_tags;
} __packed;

And not copied by trace

> > +		__field(u8, updated_region_index)
> > +		__field(u64, dpa_start)
> > +		__field(u64, length)
> > +		__array(u8, uuid, UUID_SIZE)
> > +		__field(u16, sh_extent_seq)
> > +	),
> 
> 
> flags byte is missing above. That's where MORE bit is.
> Other record tracepoints in this file record validity_flags.
> 
Oopsie. Flag added to trace
> 
> > +
> > +	TP_fast_assign(
> > +		CXL_EVT_TP_fast_assign(cxlmd, log, rec->hdr);
> > +		__entry->hdr_uuid = CXL_EVENT_DC_EVENT_UUID;
> > +
> > +		/* Dynamic_capacity Event */
> > +		__entry->event_type = rec->event_type;
> > +
> > +		/* DCD event record data */
> > +		__entry->hostid = le16_to_cpu(rec->host_id);
> > +		/*
> > +		 * The Updated Region Index is only defined for Region
> > +		 * Configuration Updated events (Table 8-229); report U8_MAX
> > +		 * (not a valid index) for other event types where the field
> > +		 * is reserved.
> > +		 */
> > +		if (rec->event_type == DCD_REGION_CONFIGURATION_UPDATED)
> > +			__entry->updated_region_index = rec->updated_region_index;
> > +		else
> > +			__entry->updated_region_index = U8_MAX;
> > +		__entry->dpa_start = le64_to_cpu(rec->extent.start_dpa);
> > +		__entry->length = le64_to_cpu(rec->extent.length);
> > +		memcpy(__entry->uuid, &rec->extent.uuid, UUID_SIZE);
> > +		__entry->sh_extent_seq = le16_to_cpu(rec->extent.shared_extn_seq);
> > +	),
> > +
> > +	CXL_EVT_TP_printk("event_type='%s' host_id='%d' updated_region_index='%d' " \
> > +		"starting_dpa=%llx length=%llx tag=%pU " \
> > +		"shared_extent_sequence=%d",
> > +		show_dc_evt_type(__entry->event_type),
> > +		__entry->hostid,
> > +		__entry->updated_region_index,
> > +		__entry->dpa_start,
> > +		__entry->length,
> > +		__entry->uuid,
> > +		__entry->sh_extent_seq
> > +	)
> 
> Tidy up namings...
> sh_extent_seq in the entry, shared_extent_sequence in the output and
> shared_extn_seq in struct cxl_extent. Make the entry fields match the
> record fields?
> 
It should say "shared_extn_seq" everywhere now

Thanks,
Anisa
> 
> > +);
> > +
> >  #endif /* _CXL_EVENTS_H */
> >  
> >  #define TRACE_INCLUDE_FILE trace
> > -- 
> > 2.43.0
> > 
