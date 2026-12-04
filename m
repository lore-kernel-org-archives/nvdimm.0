Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345126;
	b=yEnWMXqqOkBXYw7T0JNC+9xRzW0t/eTEkqu1uaT5HALYWqJEqFE4UZy3HHp2+lyPUBUR
	 RF9eVa6t1pM372ZIEo5W8Ovi+OD9kBKxgSXdZSANykNKvCOB0C1PgwRyBiRFcjUAq+gma
	 zRPEnwr0GlynyInPkzyr+K6WThC+oZZ3m2t3LDz687CmdE8KTrNqLIv+/oUbIAXIa+ss3
	 Cn8a15TCGx6ks7pF5L6KTuW2ngjQIIdkjk/uFTvEuYjIrg3wDAs5uVZ2bb5G7hBbAMSZm
	 DacTAlxAn9X3z4ez3Mk2xhLBXdQCC5ho2SlcOQqw7099pDWg0s1j+hvfdZbsKt+rdjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vxePQlhuO/XBwz/Sg6zyCj4JUVJUZSEHwy89HxcysVo=;
	b=jHJ2Ay7mG5LCwNS6wF/tMZR7M2iBd2FOLeyUMEJPvxQzWy0m1STluhV/6UYJxAzLjZrg
	 diLBAqrLOzih8Les9At4X7qffTTTyEHjrPKuqd0TDh3hI547XjKJ9d+opVmuIwS0JtrE9
	 1A4NnMwJ2HbfW+fsMYIfd+8gVEaBaTyCIvHfTfi/pspCZvn5og6IcqBx5MH5gUQweD8IM
	 7xeXUQp8kRDKp6zHM2mb9bij8Y2JzTn28K1EtLAJCV9HhPVlBRFsXbNQOEbovESH4eA7D
	 7hJxd+KLh6oI6aMy2QKXHxJSUTIt6W0izMZdcsvyuXVB9ZeNYNToQTqmot9cKkSfffQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkEzkBFV;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BBF606A322
	for <nvdimm@lists.linux.dev>; Fri,  4 Dec 2026 00:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6BBF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkEzkBFV
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f020d0169eso2533365ad.0
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 16:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345125; x=1796949925; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxePQlhuO/XBwz/Sg6zyCj4JUVJUZSEHwy89HxcysVo=;
        b=NkEzkBFVhWiX15hH/UyPZxOpGWPIDcblyEf6Ol9dyi4tUncu21vnQYDmOH0ALM0MLO
         FltX0Lz8rYLzlAWe8V1yPUVd81gePEd4sBqXf8l/zvECZ/AGAKp4XxX3tRfNTeNyGpW0
         qTvV1aBuLTgzBC2d0bAH4t/WVwaZaB4f6kgzu5yufrrjFC9qJ2oamTX8z1EjG8peDz0P
         wkz4IQFdyloV4F9U9H371ySc8E1V5W6QBisgrhvarxzOZkkfkl6JmTQnPnSUZsxE4GQ0
         Le+NAX5cherIGaMFIleYCg0SxZ0ZaOb7061Uq84p5Lhi5+vQbeYQxR67J3fjb7mj2DfN
         k+LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345125; x=1796949925;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vxePQlhuO/XBwz/Sg6zyCj4JUVJUZSEHwy89HxcysVo=;
        b=HWMDqvECkr9iWDS7UppU8ZHfDxGtyea1gcpB7vNm0sWdo6FEginIqfC2KPfbyizIXM
         sVIKxhn4iKo7LEKzOTnzqx3WOzVQZ0dl/tIPfAwkGSCWCZwxTW1II+zCX9qGIWTonsPY
         EXgVFNvp4pIcAthXu03fpJ0yFUFd9Q2u8pFG6HrdS8pTIfd9y+TBGEcfdcLwUf4HtQM7
         Knx5YIguLpND198AaKErA/yNVhtaIbMHNwrYlLi7J5PaAoC6T8L1uCd9IzLaZboiclEj
         4CfXQxNiri431tUwvFIrasG7EHeTTt1HgctMXviQoO0uz4p8u/T4IJK/yDchv5tFhGKP
         3z2A==
X-Forwarded-Encrypted: i=1; AL+hErGGqytBf6QV03ZcKGuXTdEmwwfnY19hBJnLMfsKFkrEMchuSkMJhpBAbie5yx1gf2Nq9eIPeUk=@lists.linux.dev
X-Gm-Message-State: APuU4Z9CEIOm31vMZ8eX4QYF2nIgE1QXtwk59Gm2LhFarGJ1u2Qv+YNJ
	slwgh8oYedKVVr0aPlwkmWqO0fSUHhAVfpDdyS4SN6Iwd1eWXmGwctOOuiJZORvw
X-Gm-Gg: AZFdTZe2tfsUD70HpTeGCAGwYbqpmRXAhHCYksmLgAnV1t4oJ0i5gFzbPoG6FTkPgzj
	pz4ftJwzT7YefYGzQa8h7hjJU+SbQCHAHcp36gpE9S+zpBMeeAydi0EuW/ueUCvaRcSnkZIleCs
	1ii88j0NPOutO0HpUlkAN7QtM/nTU/Y7/GIHTwfgci7yM3TCtOTxECRN/iBQjLL/3kxrL9bj9bQ
	idNQUT3fIyXnRXVnaN/sGT/wcI2MSFFh59YAbmRXVX9R/DBR8RX1NM99aofsPUr4nVifpz2xH8x
	ECYhBwgHFDVLJu+VBYMPt87OW9rrv0qemA0FGsoJ+KzzyVk8MDRbn0jzWJAmAO4gdJaBApWAdSq
	rGmP1iCIjvd7WNeiaJ6eu17Z0pIjeyaFM+dqGoUXBrmmN5jT1QjJZgr9PGUcyTY4XW9RZdOpjso
	emXGV21lJfFURgrXk5V+j9EeiQuYKnh44G/LXCe4TAsO+GDkikAp8cwisutz9FgXxdb9VUCTYzH
	zK3keyXdM28HhHAtS//t/vD0z5gLjW7aGE00ZqzWh8AT/2e2pEOuyaXQ/J3t4/MNy9gW1PlfKVk
	96dsWuUEZDM8F7pqI0Z7y5nTZA==
X-Received: by 2002:a17:902:f710:b0:2e2:dfe4:adab with SMTP id d9443c01a7336-2f1ba148d38mr2570565ad.10.1796345124920;
        Thu, 03 Dec 2026 16:45:24 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2051485ad.48.2026.12.03.16.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:45:24 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 4 Dec 2026 09:47:18 +0900
To: sashiko-reviews@lists.linux.dev
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v1 04/14] cxl/mem: Introduce DC event handlers
Message-ID: <axINln4PQ8jBh-aG@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-5-anisa.su@samsung.com>
 <sashiko-outbox-198289@kernel.org>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-198289@kernel.org>

On Wed, Nov 04, 2026 at 11:18:43PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential issue(s) to consider:
> - [Medium] cxl/mem: incomplete chain abort on staging failure in handle_dcd_chain_event()
Fixed, see below.

> - [Medium] cxl/mem: missing chain abort in cxl_handle_dcd_event_records()
False Positive, see below

> --
> 
> commit 5ef1f10166c3a30ee58534de97a6b9ec5412cf04
> Author: Ira Weiny <iweiny@kernel.org>
> 
> cxl/mem: Introduce DC event handlers
> 
> This commit adds the event handling skeleton for Dynamic Capacity (DC) Add
> and Release event chains in the CXL mailbox driver. Chained records with the
> CXL_DCD_EVENT_MORE flag set are staged in mds->dc_chain until the closing
> record arrives, at which point Add chains are refused with an empty response
> and Release chains are acknowledged.
> 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index 13a68f5cef692..3acf5ace48dbc 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> [ ... ]
> > +/*
> > + * Drop the open chain.  An add chain is refused with an empty response so
> > + * the device can reclaim the offered capacity; a release chain is simply
> > + * dropped, the capacity stays with the host and the device may retry.
> > + */
> > +static void cxl_dc_chain_abort(struct cxl_memdev_state *mds)
> > +{
> > +	struct cxl_dc_event_chain *chain = &mds->dc_chain;
> > +	struct device *dev = mds->cxlds.dev;
> > +
> > +	if (chain->event_type == DCD_ADD_CAPACITY &&
> > +	    cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE,
> > +				 &chain->pending_extents, 0))
> > +		dev_dbg(dev, "Failed to refuse add chain\n");
> > +
> > +	clear_pending_extents(mds);
> > +}
> > +
> > +static int stage_pending_extent(struct list_head *pending,
> > +				struct cxl_extent *to_add)
> > +{
> > +	struct cxl_extent_list_node *node = kzalloc(sizeof(*node), GFP_KERNEL);
> > +	struct cxl_extent *extent;
> > +
> > +	if (!node)
> > +		return -ENOMEM;
> > +	extent = kmemdup(to_add, sizeof(*extent), GFP_KERNEL);
> > +	if (!extent) {
> > +		kfree(node);
> > +		return -ENOMEM;
> > +	}
> > +
> > +	node->extent = extent;
> > +	list_add_tail(&node->list, pending);
> > +	return 0;
> > +}
> > +
> > +static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
> > +				  struct cxl_event_dcd *event)
> > +{
> > +	struct cxl_dc_event_chain *chain = &mds->dc_chain;
> > +	struct device *dev = mds->cxlds.dev;
> > +	int rc;
> > +
> > +	/* Chained records share one event type (CXL r4.0 Table 8-229) */
> > +	if (list_empty(&chain->pending_extents)) {
> > +		chain->event_type = event->event_type;
> > +	} else if (chain->event_type != event->event_type) {
> > +		dev_warn_ratelimited(dev, "DC %s record inside an open %s chain; dropping the chain\n",
> > +				     cxl_dcd_evt_type_str(event->event_type),
> > +				     cxl_dcd_evt_type_str(chain->event_type));
> > +		cxl_dc_chain_abort(mds);
> > +		chain->event_type = event->event_type;
> > +	}
> > +
> > +	rc = stage_pending_extent(&chain->pending_extents, &event->extent);
> > +	if (rc) {
> > +		cxl_dc_chain_abort(mds);
> > +		return rc;
> > +	}
> 
> [Severity: Medium]
> If stage_pending_extent() fails with -ENOMEM on a non-terminal record in a
> chain (where event->flags has CXL_DCD_EVENT_MORE set), what prevents the
> remaining records of that aborted chain from being processed as a new chain?
> 
Fixed in v2. If stage_pending_extent() fails with -ENOMEM, mark the
entire chain with a flag to discard.

Add bool discard to struct cxl_dc_event_chain:
+ * @discard: a record failed to stage; refuse the chain when it closes
...
struct cxl_dc_event_chain {
	struct list_head pending_extents;
	u8 event_type;
+	bool discard;
};

Set chain->discard to true if staging fails in handle_dcd_chain_event():
	if (chain->discard ||
	    stage_pending_extent(&chain->pending_extents, &event->extent))
		chain->discard = true;

> cxl_dc_chain_abort() sends CXL_MBOX_OP_ADD_DC_RESPONSE (for DCD_ADD_CAPACITY)
> and empties chain->pending_extents via clear_pending_extents(). However,
> cxl_mem_get_records_log() continues iterating through payload->records[i] and
> passing subsequent records of the same chain into
> cxl_handle_dcd_event_records() -> handle_dcd_chain_event().
> 
> Because handle_dcd_chain_event() checks list_empty(&chain->pending_extents) to
> determine whether a chain is open, the next record in the aborted chain sees an
> empty list and starts staging the remainder of the chain as a fresh operation.
> When the closing record (More=0) arrives, a DCD_RELEASE_CAPACITY chain will
> send CXL_MBOX_OP_RELEASE_DC for only the trailing subset of extents instead of
> dropping the chain, and a DCD_ADD_CAPACITY chain will send a duplicate
> CXL_MBOX_OP_ADD_DC_RESPONSE.
> 
> Should struct cxl_dc_event_chain track an aborted state until the closing
> record with CXL_DCD_EVENT_MORE cleared is consumed?
> 
> > +
> > +	if (event->flags & CXL_DCD_EVENT_MORE) {
> > +		dev_dbg(dev, "more bit set; delay processing of extent\n");
> > +		return 0;
> > +	}
> > +
> > +	/* Nothing is tracked yet: refuse every add, acknowledge every release */
> > +	if (event->event_type == DCD_ADD_CAPACITY)
> > +		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE,
> > +					  &chain->pending_extents, 0);
> > +	else
> > +		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC,
> > +					  &chain->pending_extents,
> > +					  list_count_nodes(&chain->pending_extents));
> > +	clear_pending_extents(mds);
> > +	return rc;
> > +}
> > +
> > +static void cxl_handle_dcd_event_records(struct cxl_memdev_state *mds,
> > +					 struct cxl_event_record_raw *raw_rec)
> > +{
> > +	struct cxl_event_dcd *event = &raw_rec->event.dcd;
> > +	struct cxl_extent *extent = &event->extent;
> > +	struct device *dev = mds->cxlds.dev;
> > +	uuid_t *id = &raw_rec->id;
> > +	int rc;
> > +
> > +	if (!uuid_equal(id, &CXL_EVENT_DC_EVENT_UUID))
> > +		return;
> > +
> > +	dev_dbg(dev, "DCD event %s : DPA:%#llx LEN:%#llx\n",
> > +		cxl_dcd_evt_type_str(event->event_type),
> > +		le64_to_cpu(extent->start_dpa), le64_to_cpu(extent->length));
> > +
> > +	switch (event->event_type) {
> > +	case DCD_ADD_CAPACITY:
> > +	case DCD_RELEASE_CAPACITY:
> > +		rc = handle_dcd_chain_event(mds, event);
> > +		break;
> > +	case DCD_FORCED_CAPACITY_RELEASE:
> > +		dev_err_ratelimited(dev, "Forced release event ignored.\n");
> > +		rc = 0;
> > +		break;
> > +	case DCD_REGION_CONFIGURATION_UPDATED:
> > +		dev_dbg(dev, "Region configuration updated event ignored.\n");
> > +		rc = 0;
> > +		break;
> > +	default:
> > +		rc = -EINVAL;
> > +		break;
> > +	}
> 
> [Severity: Medium]
> What happens if a DCD_FORCED_CAPACITY_RELEASE,
> DCD_REGION_CONFIGURATION_UPDATED, unknown event_type, or non-DC UUID record
> arrives in the DCD log while mds->dc_chain.pending_extents is non-empty?
> 
The spec does not permit this. Per r4.0 Table 8-229, records grouped
together by "More=1" shall be continuous... "with no unrelated records
between them, and shall contain the same DC event type"

No need to fix unless a real device with this issue emerges.

> Currently, the check for an open chain is only performed inside
> handle_dcd_chain_event(), which is only called for DCD_ADD_CAPACITY and
> DCD_RELEASE_CAPACITY. If another event record arrives in the middle of an open
> chain, cxl_handle_dcd_event_records() does not call cxl_dc_chain_abort(mds).
> 
> As a result, an interrupted Add chain is not refused when broken by the
> intervening record, and if the next chain shares the same event_type as the
> interrupted one, handle_dcd_chain_event() sees chain->event_type ==
> event->event_type and merges the stale extents from the broken chain into the
> new chain.
> 
> Should cxl_handle_dcd_event_records() abort any open chain when receiving
> these non-chain records?
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261104230445.66625-1-anisa.su@samsung.com?part=4
