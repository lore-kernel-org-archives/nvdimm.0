Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324677;
	b=PS/nzL711n4WkFCAuxzd3sGctNUAZ2FFl2wbo3grTh+bpiZlHKvmkKBoOpiOyQRm7u9a
	 awZOYYIeK8RRWaRUQBQ0CCs/V0i5xO/3tGj09Ae1fwoGB1OUQ+LaOaWmAXEYU90ES8XD4
	 7t37s3DK7h5uHrpPBoMW0BzY17gvpYCgIh/uNlti5Zmj6lALo1h/+W/mQdJ7YWJB99gmx
	 62yZry8P+lctjEyKWXIIYh3oGQxlGTUhrrgYTXmm1voZeh9dH3yrrI850Imld3u2X/0LP
	 VpvOGwS7eLHfp4udnOfUFvYQGrfKtZFZZmpKf8OdYSQZ9IQEgqGK5jSv5CyBS6TXHhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LmX7n893CHkMr451WipDkPZFa/Or/+SXYL23vfpjvlM=;
	b=vcWOWWU8jj8a/g1g+85+ZX4bEimwoQC6dkWiTnlLRxQGSnOOG+KbTW6aN3mPXIfW1Z4y
	 2TGSasD+LBRIREIglVZAzj9JX1rL/+2Ppk7C94JxBiTtxI+4Ws9G/6fz6+NBjYOD69Iam
	 xiDPlIep0c9ZCPJqRPVqvPpemDOyNYajxKfKNeDojRB60iibZ701V/x/EqLUVXt44Vzk0
	 UefJnYxyxwK1XzxiAY0pnP6eWL0g2w0FxaZZHDe9rjAcB3Ao7CCFdbKe9rPYxU1Dn9pzW
	 2Q59TSv/bzre1pPiOoR+3HuPiUFlWW+Hh2/+IssMdmzlydJgXFHi2DNXejhX6/1i+dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KU1/ApK5";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E8B606A322
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 19:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E8B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KU1/ApK5
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so100582b3a.1
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 11:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324676; x=1796929476; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LmX7n893CHkMr451WipDkPZFa/Or/+SXYL23vfpjvlM=;
        b=KU1/ApK5N9RS5S22teDpgAtFIRN+218o+3wy5tCcbZW3Euc5/vOgqBjMkw3KgtKgQ2
         1zHUCWvvCesEwxmqFzGoXWUzov+u7VZ1knGlAF0WuTOvk3ebQxcFEh31m0HYYk6ORAe7
         y7mHPBoA+vhLFe/tm2QvgjyX1WTwlIaozrgGBjeFlWnjrJBQZ3Z/kBeVCECkO87VkMzS
         2VrAWeOLHrG+EqMsySCHEMtK7W9VljHKq7ze0kgsFqdsEzmIRkNYrdS/EB3/+5yDn4dr
         wvc7mGc7v9dtYwUCAPKfPJSBy+2OXC2YMbBA7NX/tSPpJDSC1d6lYw3+gPgkz9T3Pslu
         CLSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324676; x=1796929476;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmX7n893CHkMr451WipDkPZFa/Or/+SXYL23vfpjvlM=;
        b=2PosHrUtAteX0wRLSUSqma7jWn/rW3287sx8XrCVEqqWupaBB+TtF6xpt0di1+GPoL
         lx0Ov2NJAUUGCok4AUx5aWlq6F2bqKts8F/aTFu5N/rHW4wG3fvW2wAKAuoRjMTBDXN5
         Te44So1TCqeSgmUBTVl2CcYj0yQZu+0QaLgprAUJfFYWdEadI2WRdO0xvb3AVw0yabfq
         6o/gJP0un1sff+BBB2pWRzMHYmLgBUTkw7UAuFoflXLmSIgcqfHxbtKkCJK1g/sZGDxu
         2FEaSRBpA04DsPkEYXiUEqp62CocA15kvdT7qBYdftbA2EpQc1AjEa/+cvyvd+rAOzYi
         LgXw==
X-Forwarded-Encrypted: i=1; AL+hErGlkLvkz+Rq6D6RH4fX8OfKX/+PGNEVgg8d+hOPG2VlS+52v3s8MAgB2y6Dj/tndo+XKWsPX/0=@lists.linux.dev
X-Gm-Message-State: APuU4Z/GbtjRVHcl2VuKNk9IOGHj0BR5KUCKRM3jZ9aGx+youGDdFmFc
	SNkwbpm1Mwfo3PQrX71epc6Jk6y+aCEec7mFWHbRedlUqI8uv9W+yYP7
X-Gm-Gg: AZFdTZdY1JIXdJ/sXHZ6Waa5NU0s2nNl2DetcGICuqeOoeo1uanU24RXQnyip5HlwBl
	sk5lG2M4VRUgCKZHQzU6zZPLUtnJ/4tEJCDDRu/Ac81Nc2x9xJorvktky1T0Ud07ZiNjG9p3jLa
	lNzJI9uqUmPqGp2yB2TG9knyyUJud5b6He7+CJ2uHe+Kb5aUp9gLxePU+qCLyYBG4PLnZGXM95b
	ORZC7+fOeYzQkOU59KNEhX+WO4gCtHO0PUz0WTi9fb+A0WdCYbW0R9S62MK7UKduBY8KVbYSAsm
	xWx8SQdqt/fstD0SG4kWolfi5W04m9skRKaBnz4jCdrIVO1V4xiZLJ0kUpDuzzVvwsthFu6gvpj
	YPctl0TT32yKdpsu2v0Qlcz6CD4lWcZxNJqVAEp3uEq5Owu18pbtW3YmrfcxCWhT9ee8OleXMmK
	dHOGz5PZ1wTMQaGMVZsOofjXkIBRYQZaVH+3hyiAI4hmqCFLmqc/qoa6lXSrMTWUi/9wMyAzmp9
	kaJ1l0RjDbaYJxZ5Tyd13ToDfMMBLu/QMqTuN4mZ42pZhaC7BxI9mK851qfIeeXvJiCbYWXQ5Ij
	0BD4kdDpbGdpptranBKurmMwxQ==
X-Received: by 2002:a05:6a00:4fcf:b0:8a0:5d6f:8a5b with SMTP id d2e1a72fcca58-8c87d70b055mr45082483b3a.50.1796324676191;
        Thu, 03 Dec 2026 11:04:36 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e996csm45923b3a.17.2026.12.03.11.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:04:35 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 4 Dec 2026 04:06:27 +0900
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
Subject: Re: [PATCH v1 01/14] cxl/core: Return endpoint decoder information
 from region search
Message-ID: <axG9sxqq19ZvihPw@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-2-anisa.su@samsung.com>
 <awXX5vNLxf2cef24@aschofie-mobl2.lan>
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
In-Reply-To: <awXX5vNLxf2cef24@aschofie-mobl2.lan>

On Tue, Nov 24, 2026 at 10:31:02AM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:25AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > cxl_dpa_to_region() finds the region from a <DPA, device> tuple.
> > The search involves finding the device endpoint decoder as well.
> > 
> > Dynamic capacity extent processing uses the endpoint decoder HPA
> > information to calculate the HPA offset.  In addition, well behaved
> > extents should be contained within an endpoint decoder.
> > 
> > Return the endpoint decoder found to be used in subsequent DCD code.
> > 
> 
> "subsequent DCD code" reads like a pointer to later patches. The previous
> paragraph already names the user, perhaps just -
> "Return the endpoint decoder so that DC extent processing can use it."
> 
> (already tagged)
> 
Reworded to your suggestion.

Thanks,
Anisa
