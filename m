Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833878;
	b=NIWGBhoYX9DFtrYIdtKFju3mUBgBxPtxoMfi3y/M1+ozRpyaKhW6bSGB67iusVMZaloK
	 2Nltvlnrsh9cSDr8T0YXDBE97svmetqwIWBGXklDjpK+gAQrbSOqTJIoqooFf8aYohew1
	 zeVjGkT28VnaChA4BOfUruMQG9QUBN1XTKUWkjflWssSxrcxmwSnDbsOIp328sd4GTSY9
	 9PUFh/1tlYPHbdcTPGAJ3NPAdptPAhmhWPttG7IABx9WlGa2aeNSf78HgKtk2tjsPYBJo
	 dqVxPzUOtWgX6XKWfPw/p68PE6lwqqUI/MU7WYOE6AhrvWhoSpGgk/fVOed4QFxHAAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tei0z63Z/mHK4nUcc/hJZPj+z7NkCvJzXzHgbvwu9j4=;
	b=h9xhB2TjR4wgitJ7V7mcjzjkNw4Pj53+2TpcyVQvsnVE7rAVKb4lZ/42B4j9PyPVQaNs
	 k9O4S/xYtFav8OmjHa0tTXr8+Q+4eWyQ9rz0RpKdsZTyNWdbF11pkka/GBzxQHm8d19/Q
	 LRqA24+SPhNCmxUglhxu9tqD3rIySQH8DoDaPphX+AnR5UQtl8p4QOZmeyniXDspC6w1r
	 TUraMo49UvYZw8xXKWVm9EeNzJ71TC6K3h4uMp8Jjw9iw0uUyN3iR2QN8OwHri2A8SZA0
	 sGeYzGnX5aibhh60Nx9Ujv08DuGZGB2oROkNiCDfPjwdTMZcfOnXYKCgu655TdnGAlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yG5HyNza;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85D9606A688
	for <nvdimm@lists.linux.dev>; Fri,  1 Jan 2027 20:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85D9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yG5HyNza
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so57395915e9.1
        for <nvdimm@lists.linux.dev>; Fri, 01 Jan 2027 12:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798833876; x=1799438676; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tei0z63Z/mHK4nUcc/hJZPj+z7NkCvJzXzHgbvwu9j4=;
        b=yG5HyNzaBrq+FeAEY2/ojAZr1YwwJwk7nYeKWS9HEY/en5751BAjFQRKHN7vpFhs/P
         XtTkj+l2cGug7d6wW6rON1kiPaG1Xob3B0r5O0VvQwfaALFKAexpMD6Y7vNn3wl9G5p7
         f/HGgxgsG1K5M1ROvHx40FQdUaoe6JA1Z8Lgq8mtXBx+gnDlvfXKz2YIKeo0TBAIrm+p
         XkkRnw3Wjurk4XWbvBb0tgzTOMP2op/wceY5if4W/G29d6tDtPu/B9WKfW0awssuf7c/
         /VBAj7jEFA6w5F0vUg5wUrKLu8WfpgrU6jiuiAVS9ua3GJEUFJC3Rg4+BH3CiJOLtTBf
         6Drw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833876; x=1799438676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tei0z63Z/mHK4nUcc/hJZPj+z7NkCvJzXzHgbvwu9j4=;
        b=qjK+l2ABgD7pquZ4qx2if1BNOf9Xiq1s/fKGMJDZNQuHARBCUvl6TDSaBZzIqrVIk2
         YCHKWwD7S3qbefTOdYYR5LCKZX+0xkrqITwU3vltjZOSSNteHAAUZ0vPQC8qn8ZC3sHY
         inhLS6ZgvKNYoq8OuECWdAsfsK6/IwZU4rlgD9UBkHKrV3xzxlbX1g88NqIK6Hhdf7zU
         UPGE5ENfvPqmEQOoGYeVgr0Hooq7hlXSz7TiJPy+RNE2gzPDG0JSttBeI/NcyogTApY5
         KsZ/tyb5Gdg/gUHLWp90ubm1t2/g6r5HtVZ/NC+FLeKzx1kEt1a4nYZkYeEh2COtv4L1
         dxmQ==
X-Forwarded-Encrypted: i=1; AL+hErHIeH/saZ/HkRdNldzy3wqB75cE9nl/vsd5C+/Z3tn7dmBLe17g2yD6EjjAxbXKMxRwE+84dbA=@lists.linux.dev
X-Gm-Message-State: AB4q+uH3q6uYHJc2KFi1WXhZhwadC5aP0qsFUDMM3oWf8tMilQq9MvAO
	4KEjNvdOSS4Agruv9QQRRckrX5CD+9CvDG0dV7CmyqE/aJaOdGKMZXE=
X-Gm-Gg: AZFdTZcGOVOCxKIWN5m3fyOoRTj1PVIeZj70aez8NtVVmzUCE/mNMNSF7aEh9Qa3dI1
	DS4T3RfVTPLbD3/fb/EtU1U8scjKb1wD2Dj93WInpvdqMC+/HcVHVeU7iaVat9Pi0W5yaco+3i1
	kdIqhghFJGB4y8xLceTzbHMXncdRMtR7UG/bpt5tDMBVYEej5pTRF9ZrfZhgUCzyNRuWFI83cLB
	VkUyVtGhCQRLb7dbr1Zj17Bx3Y5RLRsDzRTYDnbjlwvhkpF6VoumOcihonuDnn+9hBSXDp1CCgK
	sC2inRTizojCM7r5/E19UZjvbcLsaWAO4yXTcxI1ZNkKSvtAIEoBzUmD414E19aNIoK6VWgQsf/
	ZJ4J8jIoqzAEMhBpfZE8puT6/gU15IL7NEGu7fcEaFOJBd//ruoyi2WxAyjcfFn6laipVk12Dzt
	lj1haallxroUdMT2q1PEryXyj4h+dueMhwX1ckGiI43XIlPKNatml35CoRxecmxQJoV9VUhpqdz
	QB2oTqk+RX4H15t5QgQVt6iwrFVcTlVB5257LJzl2V7tDOw+NR5nLQlyirKRQFlZ2wRK3h6pEIG
	jAKYek39dGzZHfwPXYEDLrpYQpwby0Sb/j0PlbJ/9p6PTRogszGVHIk3pW4MZHaVmvZIfFxmN0X
	J+w1dHwQI
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr492888225e9.7.1798833875997;
        Fri, 01 Jan 2027 12:04:35 -0800 (PST)
Received: from localhost ([2a01:e0a:1234:700:d3e9:f438:a583:5cbf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm135338925e9.1.2027.01.01.12.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:35 -0800 (PST)
From: Theo Brigitte <theo.brigitte@gmail.com>
To: Coly Li <colyli@fygo.io>
Cc: linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	nvdimm@lists.linux.dev,
	Jens Axboe <axboe@kernel.dk>,
	NeilBrown <neil@brown.name>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Zheng Qixing <zhengqixing@huawei.com>,
	Vishal Verma <vishal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Hannes Reinecke <hare@kernel.org>
Subject: Re: [PATCH v2 24/32] badblocks: return the actual number of bytes written by badblocks_show()
Date: Fri,  1 Jan 2027 21:02:45 +0100
Message-ID: <20270101200247.4102426-1-theo.brigitte@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101181141.463524-25-colyli@fygo.io>
References: <20270101181141.463524-25-colyli@fygo.io>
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

> When an output line does not fit in the remaining buffer space,
> snprintf() truncates the output but returns the length of the
> complete output line. Adding that length to len can make
> badblocks_show() return PAGE_SIZE or more even though the write
> stays within the buffer.
>
> For example, with six bytes left in a 4 KiB page, a ten-byte output
> line contributes only five bytes of text. badblocks_show() returns
> 4100 instead of 4095. Sysfs warns and clamps the count, while
> configfs rejects a null_blk badblocks read with -EIO in this case.
>
> Use scnprintf() to count the bytes actually written. Stop at
> PAGE_SIZE - 1 when only space for the terminating NUL remains.
> This preserves the existing truncation of the last output line.

I ran into the same problem while adding md bad block metrics to the
Prometheus node_exporter, which would read the bad_blocks file on every
scrape. Since commit f71cc65c01bd ("sysfs: upgrade OOB write by buggy
.show hook into WARNing"), a plain read of a long list panics a machine
that runs with panic_on_warn=1.

I tested this on top of 4282ca8931bb in a QEMU VM, with a RAID1 array on
two brd devices and up to 400 bad ranges added through sysfs:

  patches 1-23: with 400 ranges, reading bad_blocks triggers
                "OOB write or bad count 4108 at rdev_attr_show",
                and a panic with panic_on_warn=1
  patches 1-24: no warning and no panic with panic_on_warn=1
  patches 1-32: same as 1-24

The 4095 bytes that user space reads are the same with and without this
patch. Lists of 0, 1 and 300 ranges fit in the page and read the same
before and after. I did not test the other patches of the series
specifically.

The test was written and run with the help of an AI assistant (Claude
Code).

Tested-by: Theo Brigitte <theo.brigitte@gmail.com>
