Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286055;
	b=lTvBGPYBZQIVaCqOTptL1qxVUpRNnYIj2V9HQBvpyUiL6ZUYqD1AmLpe3nvY2QXCjXOl
	 UDCjoabQGeGPWGp6i9im+dzUsPanHm9pGhD1cxO62EH0SNucOdgbQQNd3I1lTa+Atu/14
	 aI+87b13Enmy/Tyv9rzUuQeQemvvxgbbX/GWRAyeAQhdCaU5Bn2KqwFoK8p6ickuUDQjx
	 uJlenJesVCKYfL/YfgYCqjgeLo7X2EZ6K3F/fhtF5j+FAw6o9vU7ll7CHSIeWEXVZ3vre
	 rslbhJ6oB5mwn/paafKkuMpSLImO6G/m+bKFdSekgQbV5j69myaaXp/J78zbrFPsgZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Q3AZPhaRkxp40taiJ/xUrgblcLhmdWJ1OfMPeySsInY=;
	b=gKVVWAHajcQZIu2lMMBHFjnmM2417VjTK7e78Es8I4qZ9JlbSNnSMxeWTQcuSp2qN0x3
	 gBHErBcwu1Cr6QMdoC3kAWP4wUigq9I0ZABndGskw4OvzSjRKzVj4YwFoqF/KAPX6F54y
	 +9Ryjb3ZWqc6loK+eme5taTB8PTpxy0EIZQS3UUXo4gzjQ3vJtyaZLbZ9h5O3JG5wnh0M
	 Wnw3FnXyC9vkqi/vSsDjkP7MZ3OFlkxHo4+62Lq2J1OT2+hCOOm22gilIFzFc/JMSAqSk
	 DlWbWm0S/3ArNyAFqNyEmvMmVR2JR8dwRhUF8xqZEDXiO7ngPq5SGaVnhpyxtDxpJGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKki49d3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3518D606A32C
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 08:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3518D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKki49d3
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce104b9bc90so1304181a12.2
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 00:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286054; cv=none;
        d=google.com; s=arc-20260327;
        b=Ww4l9D7shMEEc3QMlxNdVi2gocyfRbvUs4IsttIhw3i7vN4tyzKH0jQI+bqIFvAXXW
         CxXBHhxedtblN3vo1+GLd0kE7DYopl/nKDjlKQfDn0s0T7Xv2ueNKq6qGgY7S+tLa2ZQ
         wG0A3t4k3kssgXZKcr433G6Bss27hlZZA9OqnAaIIzIn3Hd9CLYe5pzGMaddtAt869Ws
         RKnZL/cMw0BDgs8Fw+2rDbq8FskLrQAXxnrWJ8jbLfo/8ov2l04Onie3FLVFDPylxcdO
         cFRhtC7gAdyfXnaG/FkD/jI1iKu4x8Sdf2yqQ9Vb7qYclV4sPlTiM1MOU7+1Vyphwr03
         ePhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Q3AZPhaRkxp40taiJ/xUrgblcLhmdWJ1OfMPeySsInY=;
        fh=El7qGVFDMWPXxfJbDVQOMC8EPy8RGKn06lQfwK0+mB0=;
        b=reP86XQQ8aNioPyluF2azl4SIbz14VHrzMKpeWWj7V/0klFS1ZQR54zGcdZr/qmSqR
         JBhhNQE8SN3iI7+VQEecHFhRtLHfP1JfJwa9R8gAkbx5z1VniaPB5HsQhaNsoBk4DL4y
         TC7inSmElTTeL31AdCHtuFMX+s40CwHk2/jKmibEcV+aWKArPWTrh4GV27hXKJuyM6Fh
         KvCbFnfNcvw0bbeSa2Zv+xbG0Ewd29SfXk2e+qbSCmoX3PgVZ4TmgYFpY3/WvfdDalVp
         B6EdoGv3oetMqd7lIfn60VlCbsgAmkNhA7kp2ghpTOCJ0nRDuig8gtQH+QYhfFOxznua
         z3BA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796286054; x=1796890854; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3AZPhaRkxp40taiJ/xUrgblcLhmdWJ1OfMPeySsInY=;
        b=rKki49d3lEowrhGmC4WS/hq3sHMRnioBd9fG4UnhVzSKTQr/Siy5hh1MEMF8vzJ156
         O8h1mNJfasqiwsQVD2bhee2qqt8DFSAexEgjoY88drlmRSz/0t1UzHm3U2OJaCaVBTgb
         IkvSZllWGrknQUXtN42fqIpAgpFbQligUoEQHnFAtyPw7GxwEXVNaDouxz78wuSNziaF
         hHJsJdnDTpNH4nFeZH8Sj3Cep9NcufyOu5Vn2iavIst6VncdxO5vIEgAdKYv2EGHe0ax
         F5k23jFA1R2Qs4EQo2iHoUUGo7R2x+1tCxH0I1EpBmHEdJy8Xs+vooaOozmUZkTsHYTB
         V/bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286054; x=1796890854;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q3AZPhaRkxp40taiJ/xUrgblcLhmdWJ1OfMPeySsInY=;
        b=HXMIHcBNY6XbgUvzNL87OQbBFFjzLMPXNc1N1mpS6RU5YsJaAznlE5j+qw/d/Y3xfS
         Qi3eCeOVpqYs0EaB4erNySDIa6cnHr3Oa3xovthZpkDPCB5DOgFueXOG4F4/B5rMHAX/
         ZSkq5j3jKxOwk0d8w77E1WRMFGoUtvPxDZmHEtWBwHq2kzqp2jbhnlWHDZQpmAXJKzWA
         UMp+5LR6g343DKXT15W2CoxWUPbIR60a+LgkxaW/TVfHeqQS8dq+AMH1h1018xm97xCy
         dyEgm2grLag7dOTyiKHqe3h3hfbdJ+X621GP/BpNPhWoY6wILdRoDmR593j7Pgd57Hjh
         iGvA==
X-Gm-Message-State: APuU4Z/6t6LDkd1+fPsXztn0LVOvbqm/KGDYwy7elclD1KD4PGaG/t6d
	PtPf9AL8l7rRZIZ6ynO2qPSVSupBW+AgqVVK2PmA9TDbH6VkKdJfSFuKC9vE75bHDqqwGmZwFW/
	JYqw1cpEPgYoxCv2LoWwCZg3mwnjCCvJ1rXTp/mOhx5XfAuY=
X-Gm-Gg: AZFdTZfyIDy/9VJvrOz912K89EqSnx6cfb+LOtvhQToM0SwLSw2M3khZBmAlvtNrZpm
	dxP2GSQKOIU3XD0UMEsk8FlETaj3i/QTliv+j3V5HosnSZqpwTOmQCGaY30S1ELQ/knb7YuiQC5
	v643ndjojjZVzD1TxRldFOBuLc9uFMF95iDLrOgs3tx4hb1aZlZ3dOs+QgpNFIaUJEHJXyqbojP
	jbFJOtUWQsr8aSljl317MdbNfMJxqwGG/0lcNpM2ABJKSefre++qVeFBBFaBGxr7c9rvkG3hwzb
	hUa/MbCokApOyVsphkB7lY3Gg9ldAPuBdMqJj9TqyCI4ts6j3DrHPJwWRiVxaM4SoUjkMMzwN5a
	pC9QwKbrJLBGHJS1aTsRmMkjbUMVLAmaIfMDfeUDV0UEiJt+FeJF7wzaJ9Mw=
X-Received: by 2002:a17:90a:e705:b0:3a0:9640:803a with SMTP id
 98e67ed59e1d1-3b41c7e118emr43890677a91.5.1796286054241; Thu, 03 Dec 2026
 00:20:54 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <av9cAB4OckjjCQF_@aschofie-mobl2.lan> <20261203080856.214351-1-seven.yi.lee@gmail.com>
In-Reply-To: <20261203080856.214351-1-seven.yi.lee@gmail.com>
From: Yee Li <seven.yi.lee@gmail.com>
Date: Thu, 3 Dec 2026 16:20:18 +0800
X-Gm-Features: Aa3M54oR6kVbhVXFQ8TTt9uoznVIZMixqtM1lZ9c0ThDSBlVeCcFMLCdCMr8YpY
Message-ID: <CALX8JfSwEYVtkiPm9Sce_UyRTmLYxiOkRwXOGq8gor_NTDPK4Q@mail.gmail.com>
Subject: Re: [ndctl PATCH v2] cxl/filter: reject trailing characters in identifiers
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sorry, this CXL patch was threaded here by mistake.  Please ignore
