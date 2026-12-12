Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037578;
	b=Fg3uxd9pbtn4dzhDaDeAPYkBFThnNvld72SzfTdGslC2iGvwKxWI6Ncf9KoUisbocUTC
	 t37+40L6OOo7WiUBF6qYLA4wto0xZUVttc7vNFjj8ZXyKJz7dTlYZHbdWuuklWHpmT3AJ
	 wakPsZU4vU2DvpGazUQOHUfs08VS96pun7Wdm/N4fYGA4JgJdLKdZO/XbfqFLjNl+g7Hr
	 a1BjpugyzPLDgypWhvRHhhBWse5zQ3THgeD8EQy+5cxZnEUpOt/ZanQez0rpicyniTxIs
	 HovQ3gT0htDMMr4Y85IrsX2q5rAoUrFM6PCsS3VmRv7vM6ctMusM+b2puF29I//kP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3mxVZ1vw8wdKH/Y5fNbrDIK1m7FSO/esP3dcPczPusw=;
	b=IYBUHo2hXOqz9VQ0+5I8ybE4UkJ8/Jc7R9UzshAFDdY+iSqucZRQCwYsJzFcYGJu4PFi
	 XatZjnILFRwE7uIHc2TjzQLgUl1wFUoOOUljflS95FXg5DtOZ3tLsWfOKIcm0sGpSMP5P
	 JJkhSNfXhvu5gqMmZcQhIaEJssnoc0FBFcwFTBjIQzBAYMfVWfDqQbR0ayzSd0JRYEoIY
	 uL1I5XRPSj8K50fJLbvZ8WiYlctKM/Tsd4sKUbDOw7bWRdrjw2GCwu8u1It9zFfy3wMD9
	 F1efoN1ppcyB5/PGUMH8uogVza6EOV7JKNh16QW5X/tAw49EmwuOcJEWJ3vGQ+cr6fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHPejq9C;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9601E606A31A
	for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 01:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9601E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHPejq9C
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so3221687eec.0
        for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 17:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037577; x=1797642377; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3mxVZ1vw8wdKH/Y5fNbrDIK1m7FSO/esP3dcPczPusw=;
        b=EHPejq9CwMDDxoxa0kPa1Ct3VM9hlR6ttQ8SJ+/BwB8I3SoFTfwLsr4AlvHD1ZY66s
         MItsPWHjoksmhV8YGH39UNJb6U3xMrZBsDVaU12iqEHoCdZtvHGtE1B+WzEwdW2cnE5C
         WIaZfpCeeTzTuzI5WC32PpP46P17ewFhAtMLpRnJ1np+ttMH+oGqWHxXrpCiUzc/e6em
         tROvkt/DQCGxvAxaCKaq2c8Uy0t9DzVrAIUD1hfVU1/m1ty2y9zeJOdBaD1c8WMcA01Z
         0haNKfGvIKFJ3QJGX/c2iRuN+ydstGzdfD//W2PqSbvH6SJ6/pYCkZ6qsH8+WTPRP6ZS
         7hQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037577; x=1797642377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mxVZ1vw8wdKH/Y5fNbrDIK1m7FSO/esP3dcPczPusw=;
        b=vndJgJtpxscjcARVzIyR2n2MaGAwZSMUPEnv8rrSwhyR328ym7Ay2u1o6mEYtCBLCf
         SKAQGWytQy6+iGl3L6xhWUCkFX5e12IKTyxTKJY8TOM7PmRS2tfoj6lTjdvGB2XXN+l4
         yktaoJOF6EljcMjKT+1fnF8CmMOLmNUZmgWhtwhncG/l9gIRpzls8veCzPcfsjFNJ6Cr
         5KVZW+rlTc2iUVOiGjRYDDzWEy8+1uLydAZ7PnWFcqKBiLDORoH4j7ykdEvM6UFseYE0
         GWayGEROJOIymc+YkMoqqWO4LDXkseCZC9KVr5E2yIkn5fiHvjvKgpc+wXelXWTATz2r
         bfIA==
X-Forwarded-Encrypted: i=1; AL+hErE/UV+xbsgSCzvoX2Q65fYbPc1y7n4kLlCzq1ZM5xHS9mcFcZK57AnuAsMvw5MnIE4+l8bpdW8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHDiOF+/M6GqY9jATdwN5c5ChGPpWpc9RdHHgFOXFN7mq6olb2q
	TNXfdhPCygMLNClBIT2FEQWYjYK7EtLQJdJjdn2XF0XaBot2GKCqqBVz
X-Gm-Gg: AZFdTZftDZlkQv+6jrYN43fiJ88ST1UnR27sl4kyJujTG2DlIdciVguKOv0ATTUo9+T
	AD6RYWx1TTmSCRCPBGdrHsM0RsU9gDX7JHz9qC9nqEy4cR7nzyCWvPBOMmMCC2zN0zFPHgvXOpx
	BwkswexIiU3BN+MGX0Rb0+CzJWQ1Cif2gXuaI+i0X5Q86rSxJpHnqh2sBdTznjODdVqrJofGXcB
	HGoVGI2fC2zZobaRvXS7lcF7TctOCPFklsx0kp/dCkUbT6lO2BonvyU1geN5F0q/6eLC9j5WrIJ
	+to0YnET+oIbshcybLiIV5tv5pZFssTnYs3NRKGn9uebZm50/nC+nyIsLoP6r1RkGC3ngXCiQ+G
	lBCQTrYonVjWQAvMq5JQW2T3cWja5bghQd3JE6fbROisxMfwrAEqY6IS1QW87mAFZK/Bv+NiXuS
	TeF21s6xOPSftp0/Mwrh5D1/KnjJx4FrP7gp9qknuftIJ5cOaOs2tsEDpoDZYr2TGZS0y627dYx
	ikpS+/LR+416l/8kVaTgS2pQv+qwji5avupxUqJyKqsvOf646Iseg9ULymiGfqc8ZNFFJjdHPFo
	gSt0LHvkKTD4SxEjRJMf/7PM+ENaGusnvEzzdmB7DkYPlQT5sB/tGQ3MPX0=
X-Received: by 2002:a05:7300:3b28:b0:377:678:2309 with SMTP id 5a478bee46e88-389e35ee342mr4616155eec.15.1797037576576;
        Fri, 11 Dec 2026 17:06:16 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm1794023eec.14.2026.12.11.17.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:06:16 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 12 Dec 2026 10:07:56 +0900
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
Subject: Re: [PATCH v1 07/14] cxl/mem: Drop misaligned DCD extent groups
Message-ID: <axyebG7JRqs6bqk-@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-8-anisa.su@samsung.com>
 <aw3VbRx9lB6kHsNA@aschofie-mobl2.lan>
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
In-Reply-To: <aw3VbRx9lB6kHsNA@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 11:58:37AM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:31AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Add an alignment gate, cxl_validate_group(), that cxl_add_pending() runs
> > before realizing a tag group: every extent in the group must have its
> > start_dpa and length aligned to the dax region's mapping granularity.
> > A misaligned extent makes the resulting dax device unusable, so drop
> > the whole group rather than accept a partial allocation that would
> > surface a broken dax_resource.
> > 
> > Based on patches by John Groves.
> 
> With one tiny cleanup below,
> 
> Reviewed-by: Alison Schofield <alison.schofield@intel.com>
> 
Sorry, dropped your rb because v2 uses HPA to check alignment with the
dax region. The check is moved into cxl_validate_extent(), where the
endpoint decoder for the extent is resolved, so we can get the HPA.

Thanks,

Anisa
> 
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
> >  drivers/cxl/core/mbox.c | 46 +++++++++++++++++++++++++++++++++++++++++
> 
> snip
> 
> > @@ -1395,6 +1397,19 @@ static int stage_pending_extent(struct list_head *pending,
> >  	return 0;
> >  }
> >  
> > +/*
> > + * Extents need to be aligned to dax region's mapping granularity.
> > + * Use PMD_SIZE, since cxl_dax_region_probe() calls alloc_dax_region with
> 
> s/alloc_dax_region with/alloc_dax_region()
> 
