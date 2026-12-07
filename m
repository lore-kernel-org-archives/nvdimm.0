Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654443;
	b=Lgh33x3uwueWfPIB2zUBNQeUcY3ei3cvcG/cSBpxshP8AHH35FQ6lzVc+EQkM+Vrd5Qm
	 0pR7gkUvFtIA14mrrGVth0sTN643yDvqQP3QhH7H2ZnFZMGBsEo5ggEKk9uPEVmdV+YT2
	 YyFhUy6hZzmy/MFoumXBjZ2qgU3YmX7drYlQao7YYJWQTeSiOduttogOHjgDVBI0UmWUt
	 FuV3wkp2kq0HFogN2axImQhheDaRQkWqExY9fSf7w7JnljPgcwFqT08auZwZ1mImU1jMt
	 VZvTyRTekdXmvI3+puWmn+9IpLpyBptmDbZj0WrVRTTPWWbQa7YRzyliWvhuEuLdyAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
	b=EHZuWSlg8DEQic53XRkJYIQ92IQa+gbmpO03hWC2YBec0QF5wqGp+lclwNeG3QIAjt6i
	 3dOvvchhlZbAIhF380g4ZgXVyD3Y4tHvfOfJucYHaKwZdcX2WQeaQF3qNULkwnw2qwK3M
	 unvMl/y0UCXfFCjTO7hW6HpCBURVTJsd093RxKiZ9jgupDkPfNwgSfXa2/zvkbENqgseu
	 3FpBIZM6jkh0OUFXJmpw5V6a9ERgKlO5RQJGJpe3hq25gSs3SkTA6LsUVArQrxQ+lM2MY
	 0RJJQj8jZBMhKqR2qpbEN/xsGcwIj1ouaM2atXObmdFCTbPWd94exdK/T8NvN5deOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YgYBiDz9;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A151606A324
	for <nvdimm@lists.linux.dev>; Mon,  7 Dec 2026 14:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A151606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YgYBiDz9
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce138f05715so1242180a12.0
        for <nvdimm@lists.linux.dev>; Mon, 07 Dec 2026 06:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654442; x=1797259242; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=YgYBiDz9FX1EnB1jyXEPEwmDNhbNNsU9/E4wmONFhWXGnXzd2JequyGAPxDerUseRN
         Z/IaKkuooQ8CGJ+2kNcclc4EyWxkqRS0OF9bZM1AknWQan1Ng9bn7B6Ms6iUMCEyiA7N
         LeL93VTzP8SZdYjeZzEZThH/e/bEi6sbiQxMHsA/+srwQXVFh9TQLDljy7q4yOak7kUN
         DSc/4HqVfizWpgGnrMxfCqXUrNm66GlQi2FmEqaGi0VP/HAcmicbyb4rRSlaTvDGGPi5
         iIikiXs/34yRzp8UAiJXq6KwglTmWM5iA4VJ1PbMATh0ZR02Z80Gqo6F9CRpezbSLCQ+
         8Urg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654442; x=1797259242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=LKlaJ2LcMFJBHCPtW4yq54kaKkgnT5R5t09sGtuDNVqyJKDArDvZeGNkhSP+0mbrML
         jp7MyTOH46oQIHp6BmxUtrHradcSVMeU+z6mH/nP66KzUdgxh1BiCP0F9Ebfw8A2ChhH
         UqI9J5LxCISHzOTzt3hdETTs0i/NU16E6rHBahuhhf7MEN7lf1o1jCwnbHm/2ixW6oQn
         DT8z/l29Rfb8k0kTdQ3NDImu6jTvwCwC/+q7QDlDH15o2ERlMCYBRid7pwNLaGYYekcW
         INuXAtpNKphaE4jiQdwGwjk2CKhr28YTYtV1RgS1D9g0tQwf5PZfFNt4/XYJhjBtrRWD
         bitQ==
X-Forwarded-Encrypted: i=1; AL+hErG5JEidcSKc/emHlAgmCR77pkJlHDMhoJJMYmxGQJFf+4fk0/ICJy3oZ3fiew+i80pbEutKtgA=@lists.linux.dev
X-Gm-Message-State: APuU4Z8WqPuwIcufG3e+YL4VuxqfAEoa0Kt8EzqNAgUzjLEOZMnxiEj9
	D9yfx7QNhcjmp8zInKda1kL6to9mKChPoAVIq8+3miMoflpTLoPu5ZQbVPECxiE4Sws0/AmjY9T
	5vTn+dN/i5xU2/rOIweqT8T9xGw==
X-Received: from pgcjt10-n2.prod.google.com ([2002:a05:6a02:8b0a:20b0:cd8:baff:81d8])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:9684:b0:417:df56:5b7c with SMTP id adf61e73a8af0-417df565c68mr3864505637.16.1796654442213;
 Mon, 07 Dec 2026 06:40:42 -0800 (PST)
Date: Mon,  7 Dec 2026 14:40:35 +0000
In-Reply-To: <axMgXKkaFfD7OKoG@chrisdown.name>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-2-suseendranb@google.com> <axMgXKkaFfD7OKoG@chrisdown.name>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207144037.2079479-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 01/11] mm/cma: clamp multi-range search to 4G and
 honor memblock flags
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Chris,

Thanks for testing this, catching Mike's 4 GiB fix in mm-new, and
carrying the pared-down flags fix in your series [1].

I'll drop this from v1 of the extmem series.

[1] https://lore.kernel.org/all/d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name/

Thanks,
Suseendran
