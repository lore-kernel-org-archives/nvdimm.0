Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142164;
	b=omDE935F2A16ZfStq/mFduFakr/rr/tZ2Tvtpe4UKakGILJ8XE5JXZsXGZoC4eoevV2I
	 6d7tnkoceMMOdPx4FkmdmwJzSmE5xMEkgvknwC07ob8fMFoPM8WlWWzjtzEuuRhUiT8d9
	 QDlr4wmvesI+ZWel2qBCf5LEzTWcEw4hfal8W09YWVq5jQFBqfe86fJMui0HFN3XBuN5D
	 IUsiVg+L9PYuOL96uZAQ9RHbg4fVo7d63tGkJdeO6h3o4A3aJBDlhtqDCiZJL8GUkHwLm
	 ydjcVee9bdDEMUs6wtp8418aCa1lOkZ6XpcQ16ripIgR3VAf8/tbrb2dhi31495Ur0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142164;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WGP110k2qT1UB+m8KMr45nMS1foOLjD5YrgwntYmoto=;
	b=IfEXWcwrOTR5x6Axu16rL17iTwI+A7Dk+rY7TlJSMC7K1ThWCTxBu6UPbm4iBh7EAdlZ
	 O40tA19gbboLIgwIFhgCjbj3XClAASwEe8Z/BRDtvx9PciMKW/fseJMfs3xHo3thp2kn2
	 4ZqnjQFhiYhgpDzGwZKeP7mOz8IyP0Je+kfcKv7VjBMLgGPOcYXCEv8qY3pWmOn/A3k8y
	 6ATPDTiPcqEFRSUzwuR6FTW3kueDRjT8rlepJ9S92/kQCdSCfS7edioVnnFPYj8Boos2l
	 A6K3dsv/foImONGxgIPlxM/ql8opVWeSQR7WXuqZZgTeQHlujayYiMwMR+TULi4jcEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TaSQ3Pux;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEBB606A6A5
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 16:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEBB606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TaSQ3Pux
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796142163; x=1827678163;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=WGP110k2qT1UB+m8KMr45nMS1foOLjD5YrgwntYmoto=;
  b=TaSQ3Puxatdtx1XrlKd9qp3QN16nm+3xlBJWax6xsB9wDPm6T/I+fI2M
   WgFgIPdvVyiePNbc4ZcdLJSuJtceOI6/RAksmpOU87SN26HvHBFliXsCz
   NdBbR4D6v0fET9GMKfeUUt79/HXPCfKWPlzhjbdhDCJYOOYkh9poq3lTK
   yLLwl1DmAd/eQfwbaOAO6c78v9wqEcaNbx7RMw3j3/xJywdvB/dtD6YtC
   YyHe3tciqv/66ne4lHtXWA/o3NPV46WX4Zt9WKxYhcB/PMJY3fLM/slo0
   fjiAeZrjiEn7IRFiK7AIDE8uAPNJYyQhaLDCSGvMM/6GYBiSazBd5OaXO
   A==;
X-CSE-ConnectionGUID: ql6tw+7jSm+4NavGWrxp+w==
X-CSE-MsgGUID: J3aqV2mPQhikXrBeEUCrYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4912791"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4912791"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:21:39 -0800
X-CSE-ConnectionGUID: deNWLigvSfO3/xpOvU0i3A==
X-CSE-MsgGUID: 7bDIBbT5QxeHnsgkw7StEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13769580"
Received: from gmitchel-mobl2.amr.corp.intel.com (HELO [10.125.111.29]) ([10.125.111.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:21:38 -0800
Message-ID: <fccda263-0e5f-42b2-8b62-f6ef2fc1b639@intel.com>
Date: Tue, 1 Dec 2026 09:21:37 -0700
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dax/bus: Fix size_store() error path locking
To: Bart Van Assche <bvanassche@acm.org>,
 Vishal Verma <vishal.l.verma@intel.com>,
 Alison Schofield <alison.schofield@intel.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org, Dan Williams <dan.j.williams@intel.com>
References: <1c8cdb292623bfb846b1b8c7256a1002f7eedd6b.1795994997.git.bvanassche@acm.org>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <1c8cdb292623bfb846b1b8c7256a1002f7eedd6b.1795994997.git.bvanassche@acm.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/29/26 4:29 PM, Bart Van Assche wrote:
> If down_write_killable(&dax_dev_rwsem) fails, size_store() jumps to the
> err_dev label and calls up_write(&dax_dev_rwsem) on a rwsem it does not
> hold. Jump to err_region instead such that only dax_region_rwsem is
> released on that error path. This locking bug was detected by the Clang
> thread-safety analyzer.
> 
> Cc: Dan Williams <dan.j.williams@intel.com>
> Cc: Vishal Verma <vishal.l.verma@intel.com>
> Cc: Dave Jiang <dave.jiang@intel.com>
> Cc: Alison Schofield <alison.schofield@intel.com>
> Cc: nvdimm@lists.linux.dev
> Cc: linux-cxl@vger.kernel.org
> Fixes: c05ae9d85b47 ("dax/bus.c: replace driver-core lock usage by a local rwsem")
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
>  drivers/dax/bus.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
> index e40c25401cf0..fc83be5d6663 100644
> --- a/drivers/dax/bus.c
> +++ b/drivers/dax/bus.c
> @@ -1129,11 +1129,10 @@ static ssize_t size_store(struct device *dev, struct device_attribute *attr,
>  	}
>  	rc = down_write_killable(&dax_dev_rwsem);
>  	if (rc)
> -		goto err_dev;
> +		goto err_region;
>  
>  	rc = dev_dax_resize(dax_region, dev_dax, val);
>  
> -err_dev:
>  	up_write(&dax_dev_rwsem);
>  err_region:
>  	up_write(&dax_region_rwsem);

