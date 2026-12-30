Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619307;
	b=1hsUDd9m+gwSIK1grHWWe+OebnsMteaA9r17r5mK0oSZ9iCMz6iSmjngYrwh1iRcNqNC
	 08bRiJnsfqRpJd/aKnXPLRb9nN5zZYjN/vtIXF3aC6VEWcU52/3yIEuoZ5uXnxJZUWIZ8
	 9pAGTUeAu4p4Y4BeTtOjiTUAk/cfBzwAqNiLRjWJVNJXfmeOHPoInqkxBR7aeo9W7Iuap
	 tfAntAlIb4lrwL9Y2iJazo2SimdxgEizUASSaevYJJgRF/6ZPHuJnNpog3v4wDtnh9rIf
	 RmHF92X5Dzr/hSHlWux4S5Xf7koyrPIehclGwyJXumoaYlVKzDi/juimTecM8X0+JPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619307;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:Feedback-ID:X-Zoho-CM-AccountID:
	 X-ZohoMailClient;
	bh=UUJvfM4x+Gz3a/+u4KtIJDroyZY/ltcM+i4ilndzMgA=;
	b=Nnn903w3cC6hJxAYD1TNhrr0VrAyBe/EcTsVPCiUSEEc94BR2ALm1Nh1+H50t5nEjDaZ
	 K5ya+65jeQSnnLu72WNcx95ADx6q0F97GjERiOzDkLnK8TmqKzGpcWM/x28FMIT+8fG4t
	 bUoVxKS2coTb6KEGglvVXV0X6Mv2eVWZ1HJHsPDY58Tc9ZiacMfWo8qTE3J/4ySd9K6Fo
	 zJOtRBm1f8MVHe1A+LjzjTrdrPUL2zrYchevJBTHe0MfHLlsYD8FEJAwjW/81jCsRQMRb
	 uB2RIgk8JxXpHDUrLacefQFpfEf4AasHitIQgcaJsmV1GryEOGwFzAt+37Nyd2qGfzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=R6CBq211;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.91
Received: from sender6-pp-o91.zoho.com (sender6-pp-o91.zoho.com [165.173.180.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AEC606A31F
	for <nvdimm@lists.linux.dev>; Wed, 30 Dec 2026 08:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64AEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=R6CBq211
ARC-Seal: i=1; a=rsa-sha256; t=1798619306; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=d2BpGdyQy5civHk3tBNykJ/5ICXfYZOu196GEhFpb+vQvvRg2JdcEWmFo7zev6V7ucGXi4u9aTnpUOHxjHEa6c+nGuU+wsiEQ0gLBPHh/y2TJLKk8uwJl1kpg0vo7pL1hP813WgXasw6VdzTabeua+bqVPbT/ofSaYmsxfUB9mQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798619306; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=UUJvfM4x+Gz3a/+u4KtIJDroyZY/ltcM+i4ilndzMgA=; 
	b=Wy+gokiEM0uKXfE/sguU5+3jVdFF+qRjNTnilDR1RGglxE/SDOMjErSxNR0y5rVm/5ec4JPeJXblseoAu4jH3lE/QKHlK5QuN9rD2OYSPmL02fjGpbKZfljt/3WWmMfNSk9E1NLuG1qZ7c8dbEwB+BdpKPFl/XDAugGQvS/P4uY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=ming.li@zohomail.com;
	dmarc=pass header.from=<ming.li@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=R6CBq211tNNjCeREjElkEqnMOaQVze1OSe55JsQ7qulqIXGg2XKIExFEOTrAtO2aRG4J1JZlmqwYYPlN1xl/7NDvEwJ/nA/aqpxmSUTr6I/f7fIWBcr/mseegM8+hTflgDNqKec9p4Z7KsP2eMCTHdzVtrdThCrkNlFRr7BF2cI=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=UUJvfM4x+Gz3a/+u4KtIJDroyZY/ltcM+i4ilndzMgA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179861930427594.2024094491394;
	Wed, 30 Dec 2026 00:28:24 -0800 (PST)
Message-ID: <2c1c969e-28a7-4ded-9090-0c93f8752bd0@zohomail.com>
Date: Wed, 30 Dec 2026 16:28:21 +0800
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
Subject: Re: [PATCH 1/1] test/cxl-topology.sh: add support of 2-level switch
 topology
From: Li Ming <ming.li@zohomail.com>
To: dave@stgolabs.net, jic23@kernel.org, dave.jiang@intel.com,
 alison.schofield@intel.com
Cc: linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev
References: <20261230082355.4161237-1-ming.li@zohomail.com>
In-Reply-To: <20261230082355.4161237-1-ming.li@zohomail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Feedback-ID: zu0801122723f896ab534501baf4412fc7000050408fe9b4e447f7caa5f5b0847a9208603099dcc53190dd7d:ZohoMail
X-Zoho-CM-AccountID: abd763e7b9fa23acf4f42a44f9876d2d993e05abdb9290f9ccb1008c977bf7f0
X-ZohoMailClient: External

It is a ndctl patch, I forgot to change patch subject prefix from [PATCH] to [ndctl PATCH]. Please feel free to review it in the meantime. I will fix the subject prefix in v2.

Ming

On 12/30/2026 4:23 PM, Li Ming wrote:
> The CXL mock infrastructure now supports a 2-level switch topology,
> but cxl-topology.sh does not cover the new topology.
>
> Update cxl-topology.sh to support the 2-level switch topology and
> extend the test coverage to devices behind second-level switches.
>
> Signed-off-by: Li Ming <ming.li@zohomail.com>
> ---
>  test/cxl-topology.sh | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/test/cxl-topology.sh b/test/cxl-topology.sh
> index 7d4e4eb..c475591 100644
> --- a/test/cxl-topology.sh
> +++ b/test/cxl-topology.sh
> @@ -48,10 +48,10 @@ count=$(jq "length" <<< $json)
>  root=$(jq -r ".[] | .bus" <<< $json)
>  
>  
> -# validate 2 or 3 host bridges under a root port
> +# validate 2, 3 or 4 host bridges under a root port
>  json=$($CXL list -b cxl_test -BP)
>  count=$(jq ".[] | .[\"ports:$root\"] | length" <<< $json)
> -((count == 2)) || ((count == 3)) || err "$LINENO"
> +((count == 2)) || ((count == 3)) || ((count == 4)) || err "$LINENO"
>  bridges=$count
>  
>  bridge_filter()
> @@ -92,6 +92,7 @@ check_host_bridge()
>  check_host_bridge ${bridge[0]} 2 $LINENO
>  check_host_bridge ${bridge[1]} 2 $LINENO
>  ((bridges > 2)) && check_host_bridge ${bridge[2]} 1 $LINENO
> +((bridges > 3)) && check_host_bridge ${bridge[3]} 1 $LINENO
>  
>  # validate 2 switches per root-port
>  json=$($CXL list -b cxl_test -P -p ${bridge[0]})
> @@ -148,7 +149,7 @@ count=$(jq "[ $decoder_sort | .[3] |
>  	select(.nr_targets == 2) ] | length" <<< $json)
>  ((count == 1)) || err "$LINENO"
>  
> -if (( bridges == 3 )); then
> +if (( bridges == 4 )); then
>  	count=$(jq "[ $decoder_sort | .[4] |
>  		select(.pmem_capable == true) |
>  		select(.size == $decoder_base_size) |
> @@ -161,7 +162,7 @@ fi
>  json=$($CXL list -b cxl_test -M)
>  count=$(jq "map(select(.pmem_size == $pmem_size)) | length" <<< $json)
>  ((bridges == 2 && count == 8 || bridges == 3 && count == 10 ||
> -  bridges == 4 && count == 11)) || err "$LINENO"
> +  bridges == 4 && count == 14)) || err "$LINENO"
>  
>  # Test that switch port decoders have complete target list enumeration
>  # Validates a fix for multiple decoders sharing the same dport.


