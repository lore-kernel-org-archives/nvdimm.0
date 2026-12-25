Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235846;
	b=wjItyM3FjWfHEavYo9r5Ytf6i+3uYYZ45xsx3YT0Rwxclgq6FORjd90l1+/Ky2VksIU+
	 XRoudgtEse2fNzTYwxYg53I7DT6upSduBrN4LjThq/T0/q1EfcufjXrXr8Qoo2sIIowSg
	 mERDepMempABkkdfTP/FFAQe99mn0Wrf1GMpdlZjT+kcHBc7VCWXFZZ4NTGjolE+pQTKa
	 0E0TX/Hzii9V9tjlJgd6+cFCgJVHZWodtKDoC4YTiZ5SlUwKXCSz8x7VWUOJkPqH2k2+L
	 qIe2WxWOolDsMXv9meWMqGPyTEqvF43UerOkeUCeioicNYG6I+zr6jKetraUqtdXUzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kdyksmGyanFQK+YUvk20457h4WrRbAWFQpBaOzGYaKE=;
	b=TKElLTYm9H7NUYo0SwVhsE9KH4o3R2WKwhW/m6nFCodNV+BfErA86LvT8U7Q8d72yuFP
	 lHZ3PtWS0mjG/fMva2V8ocQ7CBfzxbxbkGO4zeJCupTW5NPd66Zy8BYuXRideoLgjzZFe
	 1RrFoTRrrayLjDkhnrpZINRzwqCQhLPbeaoUpYN/usSSGDLMN3UdkjiY/gfyDFA3JMWCF
	 bYzN25J882oxXDUXD1H79xBJ1Yo4izucOWGxDjiste8y7UqrXG1YUQ05z8FCPf3+FI3HE
	 1p/BNCuPu9CTT59zD0X0+WJpDS4z3swxCE+MO5dXDtamr+Fvc/z+8kfAGNWN3TSdVaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=GkVwNch2;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853A6606A31F
	for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 21:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=GkVwNch2
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-95157d59e0cso410100685a.2
        for <nvdimm@lists.linux.dev>; Fri, 25 Dec 2026 13:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798235845; x=1798840645; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdyksmGyanFQK+YUvk20457h4WrRbAWFQpBaOzGYaKE=;
        b=GkVwNch2GBrrnFF396Mx2K877C9L1fdPExxYMd1P3sK3B7czwZmEEGD/Vt61RGKwUP
         7hcEXgbJli1cSGXfOPuyx7fi0Pr+KEiPL+VspgMMqT6AX22Odd5hxgsfwHkS9rfpqS5Z
         e0PU92k6ZWfban5uzrUcyUivtCtM4x5vkG9QKngArClpTVSoo4J7o8evJvAMCuCXB3B1
         ZpXpEmn07epUaHK0R11DD3fklKq+uLko5JMLYzmhoGWDgI2VfYvFEYcP1bZzFSkOosky
         lPaao2yAl6xwG/QOh2UHZ0u3K8LVjOGscojJsctV7IqI2xv5RM+hAZJbLaX+UAJMtTJZ
         GGYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235845; x=1798840645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kdyksmGyanFQK+YUvk20457h4WrRbAWFQpBaOzGYaKE=;
        b=Tqef+gOaMGyc3KqQKzBLxyJHIXfK5vFifQ5drkDd0M3QkSmNic26jPdTYiBpjbSabT
         2/pg9KvpmLHXGnTSR5dwbhj1RVl+8oYCk1jJZS8sMQEK+A0DL8nH20QIjZOO8Yk3mIFY
         dHcgTE1McyZKAO10V0LejiQcAYkDkXAgAad0gLMgjr2BbS5q40MqgCowWu94dQYGJH31
         /ePpxB0TETcZ4eu3xB0MirX4kU+CqW1A5CBrACA3KPgpnvmYluiih4piwA2GenK/nDx8
         Vt2CK1fLOJS8vL53ybkNXIhodc5QXkrFa4onSxxcXC59VoyLzgPSHzmvJL77RRIbNT9S
         1pFQ==
X-Forwarded-Encrypted: i=1; AL+hErEjdBf+fAomOKphoDJiSjnLz+auOCU1N2terVc8yhMOulS/4JTr9TIS6r3TPu56p6KiHkL4nPY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFSQ+6ku9sFaKUnqYeXjysILfZcTrutsmxE0uDpdCM2jgWY/uN+
	LHOgNGOjCQCCiSQGDFOl5bdm97R2KAuLF4BxFaZBC3ARxSQ+hx/55Yox7SPkvrKB3pk=
X-Gm-Gg: AZFdTZfTqXz3/auP3KkyAmRj8As7B08U4kh6tTByYJM7XHDEKiyF0VpM/KyBKbsC/q3
	H7xfbEpeAsq7F9p9fl8yxn/U4356b5eLQa24up54jqsPIdSL/bJAtmPm0q5v860Y2ELeOwY+gW/
	NJY/ERQQYZdbApP4MK6Zbt774RuzDiG26jBX8JWA5JSKHcUhjQIXSaP3GuYigK+YnyLd+3Yc1oc
	LLvQRkpTA/MXvkCxCHgUReiU7guD5rqxkGIfDsLnkEZUVl/mLQ+0IZfxlWaFA9Wj6fYhua+1Euu
	PgG7eEnXExpQpGK7wF/FvXq7GN+qVvhRKeAGxvwx+NwKoM9dDchKJbCYJ3IwNVCjohjBxZ6FGxC
	VkBI3CKOVKGQyQ2pO7XpUJc+OpVnQi+e9l5sZvKDYJPxpnFea6+q87IYz+y4ZTnR+Rhd6vAq72R
	plaRDt+kny3EX7zMjOWoEfxldre+/gsy0/7DOElfGLvV70hDoHJQBMtaD6fCjDGAybpMvHZSZdJ
	vzkca6IC+uPwmZK9cd9hdmY/Wy7jygDQFyQOYNzpYoW1BjDO2ugZpB4OmnDrDCNOKK0vD/Z+ono
	Ky4c+WF4kvI1AyM2Q+GzsE8eBy0ABJwntCozMd1I7getdSlOljmbWMRiY1WV6IdCOSzSr7gmqqt
	b0U8hRUPXEOzruvI15dtCkPcuvJR0kb2y8iShc/W3aaPcQa4A1b1fZazdqo71
X-Received: by 2002:a05:620a:f03:b0:954:1230:ead9 with SMTP id af79cd13be357-9562b268451mr2421811285a.19.1798235845322;
        Fri, 25 Dec 2026 13:57:25 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm1192338785a.0.2026.12.25.13.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:57:25 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: apopple@nvidia.com
Cc: sashiko-reviews@lists.linux.dev,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v2 1/2] fsdax: check the mapped length for all dax_iomap_direct_access() callers
Date: Fri, 25 Dec 2026 21:57:18 +0000
Message-ID: <20261225215718.997734-1-amit@modal.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ax-QkV11-bHXryqT@nvdebian.thelocal>
References: <ax-QkV11-bHXryqT@nvdebian.thelocal>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 2026-12-14 at 17:52 +1100, Alistair Popple <apopple@nvidia.com> wrote...
> Admitedly that is also a pre-existing problem, but as you can reproduce would
> you mind testing the below fix instead which should be more suitable for stable.

Tested and incorporated your fix into a v3
(https://lore.kernel.org/nvdimm/20261225214906.860966-1-amit@modal.com/).

As-is, it lost stores when XFS CoWs a block that another mapping still
has writable (e.g. a non-shared block still covered by the CoW fork).
dax_insert_entry() used to unmap the range before the copy, so v3 now
unmaps it first.

Apologies for the late reply!

Amit
