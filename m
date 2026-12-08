Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757450;
	b=e7E0JyeW2pd/bQlTlYKVT9VWpL1X5vmR2O+MqtHMNmPtXUW7gFgN/bC3bHcsqiyR0jOG
	 RAvO3i/rT7wrMU361GfjTSrzUdIPy07RHAogZflR8aBX3SyvnByiJLnUy6hg4b9G0H+OB
	 tEwHX7XhExejetXWatJTA9Z6T7r05I1KlU5t2h4BtXBSbDjMaoWiPS1lnSQfnY5pwRiBo
	 OuzfdoFtZW7RM5GVzgC+aNC3NB5cYwqXYRAuTtHQzbs/pMru7kVWRT+yoEpspZJH0c2AX
	 P1oWj05oTd3YZDqNlS7rC4nRJcDCswulPET18BGL0ZjFWuHNIMtiO7AOCW8rAe+GTKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757450;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Csxk54D4TqbZdK5ehqfD0RXnRcHbxqqfAg21ouMagrw=;
	b=FppLLDK1WOdh73msLiruvQIWRZckwCBfgTx0Qlng0EyHMkcAcBtbnc/7OMvXctU/2l5j
	 B1xnzUmRuRa+KoO4DcGetuzxGZOScILEKeFJHfrUPMJit+TdhpFFE4/cLNBv4R9Omgd+0
	 oZbVfGxWk6OTbt+k4YH7peOCJlXJd5OM9zxIBlYEskLY6Yrc5B3N2D1y1RlcVo/nCCkhl
	 /EGRzarm+U3JQGFeNOly+DGDPgduu9/LkMphHqaHANblcGQ2WHMcmp1u0BwzWQZKOw9Ad
	 XnuumgZCLjhCIoTuZoiXq/sJ+3Gx5CVvyoANudiCZ0keeg/rWA6WTOpHShtt5v1syOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyvnAmt2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A95606A330;
	Tue,  8 Dec 2026 19:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyvnAmt2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 862F91F00A04;
	Tue,  8 Dec 2026 19:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757450;
	bh=Csxk54D4TqbZdK5ehqfD0RXnRcHbxqqfAg21ouMagrw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JyvnAmt25vUlYir+r65GeC3lKSyYc8BWOYbQjtWZtq0FyWT3ysQSd8zIBksjv0KuI
	 K+3vv3undqpz8nl6vpiDEchyE157fXKExMxGy0i6OYmwjNo/KFKsAfqDQ8yZTS2l10
	 85K9SOuTNJbEXfsGEkE7lRy8Kt6S++3ra7AWdHhbxcwhOuLey43hWBx3iEFArLL0Ez
	 oApomhScd7XLlxhzoiS/eQuizZfHxI2+gHbZMGoXnapQcnlNuGPIoneaU6uYrn05FW
	 7j8y17o+QGY1EvIKwtmEpQet3CNNby1bhyzlA/biWnos2KxpubD57x4Q0BIGYYWHLv
	 ihyD/A2XosnSA==
Date: Tue, 8 Dec 2026 19:17:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Alison Schofield <alison.schofield@intel.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
Subject: Re: [ndctl PATCH] test/cxl-region-sysfs.sh: test a mode change of
 an allocated decoder
Message-ID: <20261208191725.143a8dd2@jic23-hlaptop>
In-Reply-To: <20261207222913.669774-1-alison.schofield@intel.com>
References: <20261207222913.669774-1-alison.schofield@intel.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon,  7 Dec 2026 14:29:12 -0800
Alison Schofield <alison.schofield@intel.com> wrote:

> A CXL driver fix in upstream review [1] makes a write to an endpoint
> decoder's mode attribute fail with EBUSY when the decoder has a DPA
> allocation in a different partition. Without the fix, the write succeeds
> and the decoder's mode no longer describes the partition that holds its
> allocation.
> 
> Add a test case to backstop that fix.
> 
> [1] https://lore.kernel.org/linux-cxl/20261207221547.669415-1-alison.schofield@intel.com/
Could use a Link tag to formalize that.
> 
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>
Seems sensible.
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


> ---
> 
> Adjust check_min_kver() based on when kernel fix merges.
> 
> 
>  test/cxl-region-sysfs.sh | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/test/cxl-region-sysfs.sh b/test/cxl-region-sysfs.sh
> index a7b7268c9d41..6bd6c6afb6d1 100644
> --- a/test/cxl-region-sysfs.sh
> +++ b/test/cxl-region-sysfs.sh
> @@ -36,6 +36,16 @@ readarray -t mem < <($CXL list -M -d $decoder | jq -r ".[].memdev")
>  readarray -t endpoint < <($CXL reserve-dpa -t pmem ${mem[*]} -s $((256<<20)) |
>  			  jq -r ".[] | .decoder.decoder")
>  
> +# a mode write that would move an endpoint decoder's DPA allocation to
> +# another partition must fail and leave the mode unchanged
> +if check_min_kver "7.5"; then
> +	ep="/sys/bus/cxl/devices/${endpoint[0]}"
> +	if echo ram > "$ep/mode" 2>/dev/null; then
> +		err "$LINENO: mode change of ${endpoint[0]} with DPA allocated succeeded"
> +	fi
> +	[ "$(cat "$ep/mode")" = "pmem" ] || err "$LINENO: ${endpoint[0]} mode changed"
> +fi
> +
>  # instantiate an empty region
>  region=$(cat /sys/bus/cxl/devices/$decoder/create_pmem_region)
>  echo $region > /sys/bus/cxl/devices/$decoder/create_pmem_region

