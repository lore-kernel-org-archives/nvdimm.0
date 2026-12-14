Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273726;
	b=qp1HBVGKnjkjoaP0sffO1xpunSYVkMn/bXwNiNnpd0ElzD4qUzFveGF40CwM8sRrJrdj
	 WmpMu5mjoaavSx+SqtOx93JwHby8Mbiu0SXEftFT304FYKXvG4hX9ze0xzbzp4G+/tuo4
	 A5QBUFepL2kOUX656bLwPi6IIhaNwDkYsqZXr+UliOU7Gc0ijrHmQrqdmZqiDT+v9w6g2
	 omhP6YUs08h3dRWVaSyn+8WIqeojg86o1RVZJdPE3rE+NTSHNVzSp5KkJULZSpXpaDYnk
	 NFe0DCwa/EdBpSMkmS4Hvx5BpxUlrorBw4klX+B63+W0hbKeMgx/kscgT+byweqRrpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+Z4VZ/FSH/OoyLQrBVrLDnQeAyCbVmkY5swn3xvDCpw=;
	b=ICl4wnZw67oFJHyWAunXMH1KRcCDyyLdX84epcEfHHb8pwlJQNlUCzOuY/MDESYZm16r
	 7Mz81mmQ+723OTlmIt721Ppc8M0rnbqZMBfZiicc3DQAqKJsbqdZlu3cc8lWdAGMODLZs
	 VxUVylL4uSEa9o6wGD1K4xgTLakHTvbh/0haviCKlLWEiwRidX2dQvkfsoEghct2hy57U
	 8xhzIf1FDSyMgt5zdGrNMWtGiCLf1Wa03xMYjoTlaCgJv3EugQGtE48PF5bEl4a0xoL6t
	 58CuL1qwURp6CsvuW/Psv0dUBDBDLfotZFjXFvQuiMHiDIL07zc39jDHhuZwP3dc9PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PoPVox0/";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10491606A31F
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 18:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10491606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoPVox0/
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4662510c88.1
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 10:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273725; x=1797878525; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Z4VZ/FSH/OoyLQrBVrLDnQeAyCbVmkY5swn3xvDCpw=;
        b=PoPVox0/Ks8lpQU1KzgvBVpLRpOxuNVc+x/K6QLWP+2lVlETYTgFqTk+Sy4U6O7qrJ
         u+HowXa2XiKFyM8+F+uh3WdoFLzQdIzCLGc5OYc9vmw4VcM0b0F0srtkrCz5NsP+wpVU
         3dQvhImXK5rAvTkQRWKR6rxN31zPJY7cvGW0ChljKvZFdpWDo7yYQbQEwd26nTQNIZYH
         J/jmOp75V+AVpy0XyDHhVVLY4ZXkCWpaO4btq7lMzGBcKYF/86VCfFYfGCRb7qC2V2He
         zU0duqwSgSZNu9iIFJ4gGFAJM19v3lAggb0+4RXaCV57c+6sXv+29tsJ4BumycNRhpMr
         ltmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273725; x=1797878525;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+Z4VZ/FSH/OoyLQrBVrLDnQeAyCbVmkY5swn3xvDCpw=;
        b=ovQa3eQEIbWLKYeqx94UWAIxabLcHK9qJNm7RXx+bTXoCrcTXoJFDphpwVnQLWEGc1
         QRCUJ5c0munTWKbD2oAiDKAbc5q+CbX0MVSAaTDgW2Z4TR7TJ+PtWHnA8Mz/Z4RF9gin
         yYPunACq3pcs0CmhASP29BcL6yybQbOZrghKg0cN/P1K8f5uxzycMN9gY3gvVqMWFqiH
         o6msXyY1U1a7b2rfGASYH+H6cyHdtqJ7wMuWmg9EQmM/vS4zt4rRe9UVmWNO3Vw/5k62
         55RtEUJYxmbT9owfrtBaPxr3IbjPGBhZXzjmzmLwduh48KX6KaITOF0zTN6XPJ6PY3BE
         qTGw==
X-Forwarded-Encrypted: i=1; AL+hErFAL60iH6Z9D0WMYinCSq18DCYNOCGZcZDtuYxuFbMm1Vd05Lp+npfhO3Hj2sWThSLyg6bPhfA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+kb9q6aOfZSthXYpntZsh1WQOHYNf4xb4xqgLesyOQ1lloDkex
	F0VHDM8DoOT2iyzX3avCK8KEKo7Tf4o/qx27an7drVv3aTgCF9ggZLv9WAPIF1La
X-Gm-Gg: AZFdTZd9trx2uB13mTfuy4SOm5IV5/29B0u8T9R7ZTz9BRTLdyKoa3c85NpAGpR6WT/
	gNN7cw3+A4qokCUkFwWL4GUbR1e2K9+WDLizDpdqi4IqtJvIvTGyA3gWTagmdYXigAHGMuHT8dE
	ADgMOrbmaoGIiwhUtdb/1W7YHy+L6xudZwZ3yoafS3hwtaLV2MrQjPIXVICqDItyRIE6b/15cE8
	v7QrpoGh1UL1kK7s4Jv5NpuHTio6Ci4W0+rfzlj/XPyig9Ra0YKZHGJtzx5uHHK05eqXbOmkOeK
	VyEYXaK8Iok4bB5LjvJK2a7EThmlCjbPT0hlrnOkpGk2knTcx1hU109KiK+HmvAnJcEeFBNcvSk
	VEBxY7G6/ADJc67chTeP5F57zHS62TubUvKelrKeRF4O6+o9k0HFXuklw6D96uDXbmjXGafMm1i
	uLvBXUcBAlM34kh7Zg05S8dHtApUYaFoxqYulMriSg+KUhIYkspjXWuVm2vaNE7aq+7P3K9wcIv
	hX6nA0DxhBeYap6OYYggpJxPy8rodAgHgSrJ2KmPCs+vFSwwYmKlzh9f3uU6ATmHfwltyAF6Qh9
	+KPMqqS1CKz02ba7/l2A5LZsqorH9VST18UdCH+fBeeJr8KLLsLpuyQO1xg=
X-Received: by 2002:a05:7022:b193:10b0:191:444:425 with SMTP id a92af1059eb24-1b6250e1e39mr4826012c88.2.1797273724762;
        Mon, 14 Dec 2026 10:42:04 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b77c3f5e17sm2639788c88.1.2026.12.14.10.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:42:04 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 03:43:42 +0900
To: sashiko-reviews@lists.linux.dev
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v1 10/14] cxl/extent: Enforce cross-region tag uniqueness
Message-ID: <ayA43gmLERGHjxN1@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-11-anisa.su@samsung.com>
 <sashiko-outbox-198287@kernel.org>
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
In-Reply-To: <sashiko-outbox-198287@kernel.org>

On Wed, Nov 04, 2026 at 11:17:31PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> - [High] cxl/extent: same-chain tag group can span multiple regions in cxlr_add_extent()
Fixed in v2
> --
> 
> commit dccf3410f0df24895d72657ec87c46291cc4a6bc
> Author: Anisa Su <anisa.su887@gmail.com>
> 
> cxl/extent: Enforce cross-region tag uniqueness
> 
> This commit adds a host-wide registry of live non-null tag groups protected
> by cxl_tag_lock to enforce tag UUID uniqueness across regions and memdevs.
> During group validation, cxl_tag_already_committed() rejects groups whose tag
> UUID is already registered with -EEXIST.
> 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index a1d3e04a1e1b4..0fa501f5800c9 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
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
> [Severity: High]
> Can a single More-chain still create a tag group that spans multiple regions?
> 
> A single DC partition on a memdev can be decoded by multiple endpoint
> decoders attached to different regions (for example cxlr_dax0 and cxlr_dax1)
> by selecting the same DC partition mode via cxl_dpa_set_part() and allocating
> disjoint DPA ranges from the partition resource via cxl_dpa_alloc().
> 
> If a DCD Add Capacity More-chain arrives with two extents sharing the same
> non-null tag UUID whose DPAs fall into cxled0 (in cxlr_dax0) and cxled1 (in
> cxlr_dax1) on that same DC partition:
> 
> 1. In cxl_add_pending(), extract_tag_group() groups both extents together.
> 
> 2. In cxl_validate_group(), cxl_tag_already_committed(tag) returns false
> because the group has not been allocated or registered in cxl_tag_groups yet,
> and cxl_check_group_partition() returns 0 because both extents resolve to the
> same struct cxl_dpa_partition.
> 
> 3. In cxl_realize_group() -> cxl_add_extent() -> cxlr_add_extent(), the first
> extent allocates the tag group on cxlr_dax0 and registers the UUID, while the
> second extent resolves to cxlr_dax1 and dc_extent_build() computes
> dc_extent->hpa_range relative to cxlr_dax1->hpa_range.start.
> 
> 4. When cxlr_add_extent() is called for the second extent, it only checks
> uuid_equal() and does not check whether (*group)->cxlr_dax matches cxlr_dax:
> 
> drivers/cxl/core/extent.c:cxlr_add_extent() {
> 	if (*group && !uuid_equal(&(*group)->uuid, &dc_extent->uuid)) {
> 		kfree(dc_extent);
> 		return -EINVAL;
> 	}
> 
> 	if (!*group) {
> 		dev_dbg(&cxlr_dax->dev, "Alloc new tag group\n");
> 		*group = alloc_tag_group(cxlr_dax, &dc_extent->uuid);
> 		...
> 	} else {
> 		dev_dbg(&cxlr_dax->dev, "Append dc_extent to tag group\n");
> 	}
> }
> 
> As a result, online_tag_group() inserts the second extent into
> cxlr_dax0->dc_extents with an HPA offset computed from cxlr_dax1, and only
> pins and registers dc_tag_group_teardown on cxlr_dax0->dev. If cxlr_dax1 and
> cxled1 are later torn down while cxlr_dax0 remains active, the second
> dc_extent is not torn down and retains a dangling dc_extent->cxled pointer.
> 
> Should cxlr_add_extent() (or cxl_validate_group()) also verify that all
> extents in the group resolve to the same cxlr_dax region?
> 
Fixed in v2: cxlr_add_extent(), now tag_group_insert_extent(), refuses an
extent whose region differs from the group's

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261104230445.66625-1-anisa.su@samsung.com?part=10
