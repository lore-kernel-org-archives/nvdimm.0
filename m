Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797049166;
	b=euoyeL+oxufNsRsB8bTbaeIq0bfhGhbH0ti47xtOPel3jTbEjwm5VQN0eHERITdxsHWx
	 gr47rNXSsRm4ycLMBhM9OZqVN9nfUSFG+tIm4DlkHMPBwI5fr1lP0CB61VPyB64h9gZ6/
	 njW9bgHcZovU1nF8gOMhixN1HyvS0k3zHDuziLY2YhD5uuqK12QEDsXJ5monRqSA2A1Po
	 j9M4RlIYDP+dmAN8v3euG9cMl8/Xb9vIdUmZ0LOAVw2adtfa8fimEbnCqwUXeddZKwLGB
	 jb4aDwOId6unQHaWi11iFdcY5jvSX7fmVRXRBuITQncWYS9xamOwHheQWz6usEYjpOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CChjZOTANgUbuA4GGBbNJLFxZkXsBsxgQHmxLqbQL/Q=;
	b=fQfp8v13P3CBvXbylnfmUJKynQfMgECh4gWPF5DwkOxXifM7JRSVFHxOIytP047RzYdg
	 bWZmatlrGCoMOrNQmfy32nGWAvDXHvuLFEx65buMkpg1VJgZUDvVjH6MGMSXRr9naO6Ld
	 Rg/p3Kmq3i5jWtzrf4Ah14HvyW5GjmDIWFaR4aRlvIqOy/hH+JVebltEoYALRShHEBVT8
	 Cxn/pRTYlJz1QyFBnH4yGVST6c5J9hwWsBMvrvz9ALZtHSQbLzRJe5WdAC6YHAyYaCclA
	 Ui5iNx04ksYKb4pk+H3lfOKMBTM9iFIn6lBQ+m1DG4mAKHIN2/RPxik1kozhpFcJIrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0MC2Dkc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD85F606A325
	for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 04:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD85F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0MC2Dkc
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so16834a12.1
        for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 20:19:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797049165; cv=none;
        d=google.com; s=arc-20260327;
        b=Ob5u0c6+JBy4nXIyn2NEphlKwashOQh6HndK5EBHwdwKRwOSG44qk37NYUP48wp7x2
         bXZA8q7JQvehNKa2F3KMFZxlJC6UaokzvoNfAiw31wB1NkAvegob7XsfPshauRYgZip4
         6GprJrOZvcIUd25+fnl1amekXQgNXJtzOCoN54jlZXzLcOpwLmXBcgSwDPSRxYYT22/h
         kj2Wij8oPlFqHpzC7kKuAYqkECe6zIP2yhLpWYZKuCKknvzX0YAqw7Ek3+yoC82BZ7Dh
         G0X9kihrPWQdcIYd8SPea9FlszBamUeLBfZXH/oftenbV2rdZPMFAaUjcRVHX2sp6mrx
         LOEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CChjZOTANgUbuA4GGBbNJLFxZkXsBsxgQHmxLqbQL/Q=;
        fh=2HBtaqPKY6LE2YJ3WjgIJz1yaEVV1bPpg3kL9m2bXAA=;
        b=OeCYodmOrpj3UaH2Z2a8w4tXuc7tGBzOyxepG330DrmsZvGtGBdWmOh1QNlcXJM7I2
         UoBL1BMhtoVv0Ddb2srpEJkWWXJFzb2tvL5od64qme+HLxarinOdLwZqyEoQmfQiA9B6
         uA+gKeI7RbG7hbLnA7lWq4XGkwxC2iqltZMvHhvxPLlOwNM3QkWpyhIaMX57P1Ec16R3
         d4DJavPQ1TD6MGyIjLq+c3/8snSAnL3AjYfNZ1NwvW4NMiBhIoGKuhNxGCc6vTpfFvdo
         ETUQ6927b4TjBgMczyn70c5kIcnQ6nWH6Zgrg4EJdRIRDEpyKguD0d77s9qhrgs86w15
         U5SQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797049165; x=1797653965; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CChjZOTANgUbuA4GGBbNJLFxZkXsBsxgQHmxLqbQL/Q=;
        b=q0MC2Dkc0fef52pRxLWpba36+6osR7lYrzs0Ji0iS7bKidbuDjRMBF+BCB42PYFd7r
         uvlitYvr4sGRYbU1MHgR9w7fWXKyFwdv974x8f+flSIbT3KsrPHnRwyx6dY9wJBboZWi
         C8xI5YBVJnETroY2jDJ9uVr421hZPbrITIdAzMXRK2mcSESZs79gTnbLkcwvKKSCscL2
         OhHsSu/JzzVYJD4bridPaMXWX2ONnSjj1OUD3y5oAOepsHQyPsOt0w49clfps6TBYZxc
         kVkN03bRs0WSIp6Y+Q+pBg6WMTNixUjyqmY8r3puEN9nIKzhyHNq6yPNEGcvtJxw+KmT
         32iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049165; x=1797653965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CChjZOTANgUbuA4GGBbNJLFxZkXsBsxgQHmxLqbQL/Q=;
        b=KoAbSqyhFcfmkGzJbPavx+RX5XdlbI1ows/wAawhkH60paY4Egk4rwv5BeWT1g8MqG
         7ubAMQUgmdBpaNG6nGtmskoc6Bh60j8Rp7ziD+q+CzWnsKGz87mJ8o4qoCYZZIhQ7TM+
         q4E1NWdYbb6QVz21zYwiqcvN8lRUQ3advhg+98Xusq7Jri+DAYDub7fY2ToHw+tGbJEw
         m8/QMHN0nxdmVC1iDWh2LoudXQ4KUfHCWfqyfmm3QgF6jvH3zkMmBUZlr3h23TANf9pT
         fg6sKse/Dyo/ZYhIwu2g16gp+iry64cdTSiZSUsryvoCBs/dgCxisiB2RpeFJsTwrLnK
         gZsQ==
X-Gm-Message-State: APuU4Z9CfS8KFul0gryDEu/O8SheCNm5UNR6CDiKusq6jGKGXC4L2+lV
	nClnTp0zp7zkpiCHl8EQDdDsWWbDIR0VX4NufwJnK1sufzgEn7TjD1fFgwy07zjA0/cq3/FFuIv
	bED8pKYw2zzNXRmmynKUhqE+utlQRPII=
X-Gm-Gg: AZFdTZeusIdCvAQeri/xIlt8q6XJFLMDn4fZ0mOjqJ7uzPByehAvL+OfHAoXWezPxNS
	hH/ZsffiWma+O9NuGKy5L03L/mD7UwEstNrQ2dnsG0CD2UaRQeUeM3iSq9MESzIr0RFsPU4/wJG
	JsvU46zcnJElvxg37iU7ZVGoIlyqYbtXJnYDGyk9DckwaJk7dDCmFr5aB6arX+bG5WKM4Coy2my
	h4jCLtn9/85XgywzPM9uJiZaaMa4Nr8I5R6/akY/uxT/Sb1gxNk/Du78nyAlT3o6H96zS5sqUMr
	y6DIn8gnSUKmLPZ2unTdikslF1HvjX5pc6fHtHVjv/pQ8USfXbvNDDgoDB7NcSIOKYr0WhHFiHx
	H4++OIRNmb3AeX3idYROGsIsxcoTLXsWFNyXbqFQNkMY6yONgZnY6EzShB0CO
X-Received: by 2002:a05:6a21:328d:b0:3e1:5858:36c4 with SMTP id
 adf61e73a8af0-422f4038356mr356392637.34.1797049164813; Fri, 11 Dec 2026
 20:19:24 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CALX8JfR2cBZtMyX=KJ28mX0r6u2LLUrsiC6xzfNVgAy6811Cyw@mail.gmail.com>
 <20261203082837.238868-1-seven.yi.lee@gmail.com> <axycNedbx0LgH4kg@aschofie-mobl2.lan>
In-Reply-To: <axycNedbx0LgH4kg@aschofie-mobl2.lan>
From: Yee Li <seven.yi.lee@gmail.com>
Date: Sat, 12 Dec 2026 12:18:42 +0800
X-Gm-Features: Aa3M54qWCEDFNjzXK3SDqmHIiDi3UIIZRl6oI_vr60zSL6WUbcPuxTrgFUT6p3c
Message-ID: <CALX8JfQMfQYdd4epzNr6tH66y8wYLmAeMunqWrqY2ocz3vd6=A@mail.gmail.com>
Subject: Re: [ndctl PATCH v2] cxl/filter: reject trailing characters in identifiers
To: Alison Schofield <alison.schofield@intel.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alison=EF=BC=8C

> Thanks for the v2 updates!
>
> Applied to NDCTL pending branch for v86
> https://github.com/pmem/ndctl/commit/58368eb

Thanks.

> In the future, when you send a new version, send it as an entirely new
> email. Do not thread it under the previous version. Adding a link to
> the previous version in the Changelog is helpful.

Got it, thanks for the reminder! Sounds like it follows the same workflow
as Linux kernel patches, so I'll follow that going forward.
