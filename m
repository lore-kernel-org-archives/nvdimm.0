Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273469;
	b=TGFbs73JI7ZF6TPs7BaiaE04qVC0mxF/qsT7SzlMwK0jblM0mh38Duz32HdzY8M1wUER
	 PGQlcJmEWLBw2d+eyHTztu5Bmg43OtDdiQAUBGnCmZXlkqn8GCZ43IBS/8mM2KVYJ+Zr8
	 wcuLBGL/pnLusIwJdGehn8JJVaNKwS8eWg6Ull7m0d0V5SLPNd/n4F4bty1VjGWCDTD7k
	 3wvFDb1dBTDWzeIMdPcPI75k3bgvRrRuiBCkamjxEr9rRz15LlS878++BWi/IeA9bUBph
	 W1Me27tv1fcUXhsY1yuRL/tk4P4yj2jf8sjrl0JvcR5C2OrqosxQGhCZW/fHtobzLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=VpABDVfMYEmPtW4R2VkuPwqbG4Use8HbdQ3m6sYm3ZE=;
	b=XEPIekPJrbKiTPIQcCdazevd1QA9QG0dCuUlDenLA59xbo3U2Q2c7DzbyUHvwLG7gX8i
	 dZH0ede2QjxImXfVANQSsFDBDdzaWCcQ/zS0pvW+f6b48+YhHENOxatJFzz5GD0YS5wjY
	 D8oI1Xd7E6GZMr6g39PXhC0b40pV3CMONx/+WRMdAKD7cUtfbFfbs6sZc/hjHSz56fFRq
	 62Abv7B2IAqq+dLecNfpMv9e4ZaFVNKILLSw/RrLUxb+Tj8nv9BzTzwQTkhrbABERml2N
	 KyitARsR9ubkGgF/H9F348UhcRDFKThPQZ2M3c6JvBlNQFc1y2jDcHvHMDlmSjfO5Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARIXXdab;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73D2606A324
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 18:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73D2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARIXXdab
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1465306b3a.3
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 10:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273468; x=1797878268; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VpABDVfMYEmPtW4R2VkuPwqbG4Use8HbdQ3m6sYm3ZE=;
        b=ARIXXdab7fWDtnErkhsithLVKDomeLJfLfiv7cQfD08S8pLxr8PSckVr1fBwVISjrH
         LgTJ2A7HPpNxYtOstq3OE6RxLEclDoyJpAiYN4x1WpBKN/aE2+YoRaMOPib1+1/dwcUj
         7UDt+xdbeFaQ4/Ul9RoyXgIN+u16OW3aSeclcZr3nJjVKl0qPfmy0zVisSPqCx5V+q7J
         NNDn3mPGLV/7D2cDJGFy3Hc62okqg1apQ4XCYOghfJ5ecb5ycElTkWVP9xNo8WP+dv5E
         ElaWz6mwHTgpyND2n0FjoAgku/mX3vk19uw1XoznYqiv3+fnPYS7ITefp8YAYYr5S+UX
         R8aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273468; x=1797878268;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VpABDVfMYEmPtW4R2VkuPwqbG4Use8HbdQ3m6sYm3ZE=;
        b=aJ59hMthEcRLt/eZnx1vTGBJP2i+n15+pC3pawWuW+jtYME7KSy0hngK/tUzn0/Dpp
         drf4CGDI5y2KPHn2Rem/zImLe1tf2lczPLcM5SDJ5bIcR5L6U6ZgSHTNwFXO510Tmne1
         PyaACNq7ORWCveGBKOt2amBMQzDxnNSaxU+OS/4Z3/kLPCfhm+5ROiGWc0xUIzahSl2O
         U0rkD7OGLUf6kIDZZJXQL/uckeSaELDtwrKEEeXyVN1rzebwD7YkKyIrTqlb18BkAhgj
         kRPMKP0Sjc/ydOY46c0gxKBy5ulB73FsK3Q/07AqexG9lPWwy1VbLu2n6+VGdrIdrGyK
         gNSQ==
X-Forwarded-Encrypted: i=1; AL+hErGJOEcdVliPHfykTY3aylQyOKri2v8Cl7U6xUTTlc91mfzwKtlVXlUnbOoiGuG9bzC1bQJY5EQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHrYhgQanttBhkecmXvf1MNaBqtL5pUuJJqUE5ln4zrSgXbMj1p
	tMUoPu4yKrKJdZjzgA+gJKQNnzrTi0kHr88vRG7sdUNIQbGssPfrQL+X
X-Gm-Gg: AZFdTZd1+W45qSVDrIhu86HIBI20lEOctCv94auMRyG1cQ4Bv9VBIlL2BOMpN+RWExb
	EIChjVjn67GvNsmT0fBfM1R4dtbpKMZAp2vQeZnY3JP3ZlbpU0witOf5DrOKkK+e4G5iwjfhBMY
	YCKXQ9k5XiSYP7NsAXA+TC3+sThXhul/ldVSt6GdZWN23HLZ8Z1kCf81b2juN/bq0eWXEye0f1o
	c9ibU/1EGDZlRAxQ9r6xJSuNtEQlSAXpZxwWSODLnvU3eqYVA0RxieFHSBFyLSwdZ4nRjxVxePC
	j1TB1EPiVYbG53ZZXCC9RLOTOZSAfsnElbQkEF0ajQERZ4clE31ztFbmHFb8m17ShseCgCUj3S/
	cLCcVE//qahrD//HmvfDr0YzeGj0T9LpRTTLW9lx7nDFwSJA2L9wfwR7YuCkn22Cy9C3U7zPniT
	Rmj0RgR315DClDbvKtFryzSjjYdvkeOn1sENcxxvj1SfmDlWpNgD1p4RZv8i0D2oHYu4i9fkKEj
	kKVdxM9GwzNGqN7kBzLZK0Ih1Z9lCWX5OX/Z1W1wawDILKUApckZGuKhVm/rVm24L+8CX1xME6K
	08NyVFn6iKrXh9T7g0R6h4FpQWhOnHdnU5IEt3mDRNV90ir8pFRPauBTmYTkBm/nD7hzKc7CtVE
	3pL22
X-Received: by 2002:a17:90b:394c:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b8e0680827mr6051637a91.32.1797273467961;
        Mon, 14 Dec 2026 10:37:47 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e4fasm4299169b3a.23.2026.12.14.10.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:37:47 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 03:39:24 +0900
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
Subject: Re: [PATCH v1 09/14] cxl/mem: Enforce tag-group semantics
Message-ID: <ayA33Ed1-nmjuWnC@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-10-anisa.su@samsung.com>
 <aw3gc1ObD_K05Rn0@aschofie-mobl2.lan>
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
In-Reply-To: <aw3gc1ObD_K05Rn0@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 12:45:39PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:33AM +0900, Anisa Su wrote:
> > The previous commits added validation for individual extents.  Add
> > two group-level checks to cxl_validate_group():
> 
> 
> "The previous commits" depends on the series order.
> How about something like this "Individual extents are validated as
> they are added, but some rules apply to a tag group as a whole."
> 
Reworded to your suggestion.

> 
> > 
> >   - Sequence integrity (cxl_check_group_seq): sharability is taken from
> >     the group's DC partition attribute (cxl_group_is_shareable).
> > 
> >     For a sharable partition, extents have a shared_extn_seq number,
> >     which must be 0..n-1 for a tag. Any gaps or duplicate values are an
> >     error.
> > 
> >     The field is reserved for non-sharable extents, and
> >     cxl_validate_extent() rejects a non-zero value there when the group
> >     is realized.  Therefore, cxl_check_group_seq only applies to
> >     sharable groups.
> 
> 
> Table 8-30 says field shall be 0, not reserved.
> 
Reworded to say shared_extn_seq is 0, not reserved.

> > 
> >   - cxl_check_group_partition: verify tagged allocations
> >     don't span DC partitions.
> 
> 
> Func names in changelog read better w parens.
> Use parens, or describe the checks without naming the helpers.
> 
Added parens

> 
> > 
> > Each check drops the whole group on violation.
> > 
> > Tag uniqueness checks land in a subsequent commit.
> 
> 
> This depends on the series order too. Perhaps drop or say
> "Tag uniqueness is enforced separately."
> 
Reworded to your suggestion

> snip
> >  drivers/cxl/core/mbox.c | 138 ++++++++++++++++++++++++++++++++++++++--
> snip
> 
> 
> > +/*
> > + * For tagged groups, reject allocations that span DC partitions.  A tag
> > + * is an allocation identity; the partition's CDAT DSMAS entry is what
> > + * tells the host which attributes (sharable, writable, coherency)
> > + * apply.  Untagged groups are skipped — the spec does not define a
> > + * cross-chain identity for them.
> > + */
> > +static int cxl_check_group_partition(struct cxl_memdev_state *mds,
> > +				     const uuid_t *tag,
> > +				     const struct list_head *group)
> > +{
> > +	struct device *dev = mds->cxlds.dev;
> > +	const struct cxl_dpa_partition *first_part = NULL;
> > +	u64 first_dpa = 0;
> > +	struct cxl_extent_list_node *pos;
> 
> 
> Reverse fir tree order please.
> 
See below
> 
> > +
> > +	if (uuid_is_null(tag) || list_empty(group))
> > +		return 0;
> > +
> > +	list_for_each_entry(pos, group, list) {
> > +		struct cxl_extent *extent = pos->extent;
> > +		struct range ext_range = (struct range) {
> > +			.start = le64_to_cpu(extent->start_dpa),
> > +			.end = le64_to_cpu(extent->start_dpa) +
> > +				le64_to_cpu(extent->length) - 1,
> > +		};
> > +		const struct cxl_dpa_partition *part;
> > +
> > +		part = cxl_extent_dc_partition(mds, extent, &ext_range);
> > +		if (!part)
> > +			return -ENXIO;
> 
> 
> Maybe the partition can be looked up once per extent?
> With cxl_group_is_shareable() and cxl_validate_extent() this is up to
> three lookups, and an extent outside every DC partition is logged twice.
> 
See below
> 
> > +
> > +		if (!first_part) {
> > +			first_part = part;
> > +			first_dpa = ext_range.start;
> > +			continue;
> > +		}
> > +
> > +		if (part != first_part) {
> > +			dev_warn_ratelimited(dev,
> > +					     "Tag %pUb: extents span DC partitions (DPA:%#llx and DPA:%#llx), firmware bug\n",
> > +					     tag, first_dpa, ext_range.start);
> > +			return -EINVAL;
> > +		}
> > +	}
> > +	return 0;
> > +}
> 
> 
> Should this also catch the 2 region case raised in patch 6?
> 
The current function, cxl_checkk_group_seq(), and
cxl_group_is_shareable() were consolidated to cxl_validate_extent(),
since the partition is known from the decoder and cxl_validate_extent()
does the decoder lookup.

> 
> 
> > +
> >  /*
> >   * Realize a tag @group: assign each extent its dax-side @seq_num and add it
> >   * via cxl_add_extent(), then online the resulting tag group.  Returns the
> > @@ -1460,7 +1573,7 @@ static void extract_tag_group(struct list_head *pending,
> >   * the caller to drop.
> >   */
> >  static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> > -			     struct list_head *group)
> > +			     struct list_head *group, bool shareable)
> >  {
> >  	struct device *dev = mds->cxlds.dev;
> >  	struct cxl_extent_list_node *pos;
> > @@ -1475,7 +1588,12 @@ static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> >  	/* Each extent gets a dense dax-side seq_num, 0..n-1 */
> >  	seq_num = -1;
> >  	list_for_each_entry(pos, group, list) {
> > -		seq_num++;
> > +		/* Sharable: device-assigned dense 0..n-1; otherwise by arrival */
> > +		if (shareable)
> > +			seq_num = le16_to_cpu(pos->extent->shared_extn_seq);
> > +		else
> > +			seq_num++;
> > +
> >  		rc = cxl_add_extent(mds, pos->extent, seq_num);
> 
> 
> Is shareable branch above needed? The group is already sorted by
> shared_extn_seq and checked to be 0..n-1, so seq_num++ gives each
> extent its shared_extn_seq anyway.
> 
Dropped. This function is renamed to cxl_build_tag_group(), which only
validates and stages the group before the Add Response. Onlining is done
in cxl_online_group() once the mailbox response is sent.

Thanks,
Anisa
> 
> >  		if (rc < 0) {
> >  			dev_dbg(dev,
> > @@ -1517,11 +1635,19 @@ static int cxl_realize_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> >   * added, or a negative errno if it must be dropped.
> >   */
> >  static int cxl_validate_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> > -			      struct list_head *group)
> > +			      struct list_head *group, bool shareable)
> >  {
> >  	struct device *dev = mds->cxlds.dev;
> >  	struct cxl_extent_list_node *pos;
> >  
> > +	/* Sequence-number integrity */
> > +	if (cxl_check_group_seq(dev, tag, group, shareable))
> > +		return -EINVAL;
> > +
> > +	/* Partition equality (skipped for null UUID) */
> > +	if (cxl_check_group_partition(mds, tag, group))
> > +		return -EINVAL;
> > +
> >  	/* Alignment gate — drop the group if any member fails */
> >  	list_for_each_entry(pos, group, list) {
> >  		if (!cxl_extent_dcd_aligned(pos->extent)) {
> > @@ -1559,6 +1685,7 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
> >  	while (!list_empty(pending)) {
> >  		struct cxl_extent_list_node *first;
> >  		LIST_HEAD(group);
> > +		bool shareable;
> >  		uuid_t tag;
> >  		int cnt;
> >  
> > @@ -1581,13 +1708,14 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
> >  		 * the stable sort maintains arrival order.
> >  		 */
> >  		list_sort(NULL, &group, extent_seq_compare);
> > +		shareable = cxl_group_is_shareable(mds, &group);
> >  
> > -		if (cxl_validate_group(mds, &tag, &group)) {
> > +		if (cxl_validate_group(mds, &tag, &group, shareable)) {
> >  			drop_extent_group(&group);
> >  			continue;
> >  		}
> >  
> > -		cnt = cxl_realize_group(mds, &tag, &group);
> > +		cnt = cxl_realize_group(mds, &tag, &group, shareable);
> >  		if (cnt < 0) {
> >  			drop_extent_group(&group);
> >  			continue;
> > -- 
> > 2.43.0
> > 
