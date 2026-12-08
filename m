Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774336;
	b=Nqdc7ybnPKTAb184qPYPZIrj1++oEvKnPyGVopi3bZImh0xv+W//oSn5b+/1Klfie7tL
	 eAY6/5ekanmO4DEGuY1MO6Ns1sMEvV53fGVCbE9diDLAcuJmsuLnWnlbkcjEGuEshpAC6
	 4YZadBHMVduUCTEjmA+O8/sq98lPerKvmu/4dRFHvbT8EqR7IXbxtH29a+enjd1VtJVPR
	 Jy7U/wdaiCR7RXKuyDIO4egP/iQ5yzeKZWVjGjoGHInEpvOVeaFGFlYEwLMCVjSeWym/K
	 ipoyX6VS1r3t5Vw0/Kqiz7/OX0S3ye5eQTh/TVu9/g/wR9rhL1/sH203wYXqK/LW4Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774336;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MxWOSkuthGtWJBud7TT5Eo3oYE2GyLJaZSxrHg/9UnE=;
	b=s6HPNe3uMqBV+1PGLGJoMa/j6r+CCbhNlUjDWb3xlG9kmP3AZ//jAKueocfnmHn2u6Vu
	 3sq73515mKXwRuU+OC6xAb9WsYbqk8+nO1+DRePhGAOvMDKYAy2B8CANwrAoT4AWeFV1M
	 CEnbdepZP8tiBp0Bu3mjRVoHDCysAHRN6j9Q8GoOLZcGU+95x6RgrjB0wWQlDw/7Hmtrb
	 J3/BnSbwi7gmgz6t1KML9L4W/l7k7QrGuKwa85O94+J9gN5rYTpBPMfyc3oK1XBkAcL7z
	 24odFeeNrS3QboMER/bNx+eXUoBCpwV+eFMf6+D2XL4wqBTLCD6O6eKbsJKChrJHDCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W1K0MK18;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0883D606A330
	for <nvdimm@lists.linux.dev>; Tue,  8 Dec 2026 23:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0883D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W1K0MK18
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796774339; x=1828310339;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=MxWOSkuthGtWJBud7TT5Eo3oYE2GyLJaZSxrHg/9UnE=;
  b=W1K0MK183nftCy1XnDBOEnfTd3jES8+DVez0/ebg3SSsWl+OdyAn4Z1y
   JZKj4E3KFIDneR+t22WLynjRkPbyCQccgMOGLtNnpX5jGBjiigF9eMhio
   2Ie6NWC6U+Be5Y+8ew1Dv4tBaxdxnx5xmq5A6mGibJyWeldZqOdkvUXyH
   E2JIYPRWmHIRvw42H6Drm5EfgCJ8Tv4xaw4jnFIPc859QdvTGtoLYoxfo
   vCEkLCD/Gn5BWctRBfVL3+ADeaV3Q+hiMYtEg91RllgLxTeOUcYhaA9hI
   hGyTFn9k7Hck1/IQNRWkDRmFhCNuG6UJl2sUdk/1Ur2OpKEMd35/5BqZe
   w==;
X-CSE-ConnectionGUID: iuj+T/A+QTyLQiuu2ble7Q==
X-CSE-MsgGUID: IzDZFGMlRD2GN0RfM7YQPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5623085"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5623085"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:58:58 -0800
X-CSE-ConnectionGUID: GBNgv13XTLmhJhFaCX6+SQ==
X-CSE-MsgGUID: +sAkqA+AQBqolmND4KPgHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15026411"
Received: from gmitchel-mobl2.amr.corp.intel.com (HELO [10.125.108.214]) ([10.125.108.214])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:58:55 -0800
Message-ID: <af6e7982-e4e6-4aa8-9f37-269741f586c0@intel.com>
Date: Tue, 8 Dec 2026 16:58:53 -0700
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
Subject: Re: [PATCH 0/2] Update Vishal Verma's maintainer entries and email
To: Vishal Verma <vishal.l.verma@intel.com>, nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
 Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal@kernel.org>
References: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 2:28 PM, Vishal Verma wrote:
> My Intel email will stop working soon.
> 
> Update .mailmap to point at my kernel.org address. Move myself from M:
> to R: roles for NVDIMM, DAX, and CXL.
> 
> I expect this can go in via the NVDIMM tree with acks from CXL.
> 
> Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
> ---
> Vishal Verma (2):
>       mailmap: Update Vishal Verma's email address
>       MAINTAINERS: Move Vishal Verma to reviewer for CXL, DAX and LIBNVDIMM
> 
>  .mailmap    |  2 ++
>  MAINTAINERS | 10 +++++-----
>  2 files changed, 7 insertions(+), 5 deletions(-)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261208-b4-vishal_maint_update-c08da63badbf
> 
> Best regards,
> --  
> Vishal Verma <vishal.l.verma@intel.com>

For the series,
Acked-by: Dave Jiang <dave.jiang@intel.com>
