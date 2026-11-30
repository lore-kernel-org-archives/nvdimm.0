Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064095;
	b=nadlrMg3rxroH1RYeJJ+hG6+bskX/uw8kIcqPHhrUz7i9TGwvJJ4ngxLEosJUYRThwKy
	 Qy/v4axOBGoW9wRAbSPQYIGvescPj8qcOvioOUipXqfz4YBxCYWOpz/Qmzd2pVQcvww5s
	 OoyzsIsluwx0xXNUg7gtleTw5w58A5CzqQnx7BDbsfxQyss0mMuo+R804YJpJus6Y64Yh
	 UNAwXRycJkHdfJUFpa6EA+B+cjSQ+R8RnwDu3lZZZpbzKg7xaxu5SMMQ2cKjPh7TJTxGw
	 ini3s7q5zcGI8DfGgMT08aZ0tQIuHbvDue0dsA+batND19nEnPM+IqAvcV9GmZeVJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
	b=EUCDyVdcTxzpVpu9TEchIRlaqi1OJbtvBGbnI49JnA6jVRI29t8oZ60uRtASU1n00BC1
	 fQBu78qXN4xXXzlt5zMMBmZ3bW9Sn4102RxIDCW/5/xX39u4qqD4N75dicCcg7JFZH08l
	 KZu5IId03Kbrro+tiWu4hzh0l6ngYJwIQiYsEejCWuWtZqYwmMQLDt6UovfPk0xxMxBPl
	 G6tp2d8dOoFLw+q9eQpEElcoDekz6K4HoG7vxvZNjd0DcDB20nTqUh3li/jfXT/UG49zD
	 SpbtPDcGmt/AS5e3kT+3NuGT8yQvkTCUxxA1LMXPK6FCIzwGz+Bglog+A3w20i+/X9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rkjV6p0S;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB57F606A31C
	for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 18:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB57F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rkjV6p0S
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso3536669137.3
        for <nvdimm@lists.linux.dev>; Mon, 30 Nov 2026 10:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796064093; x=1796668893; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
        b=rkjV6p0SAOTxkaSqm+Q/zZ0viQ9BlTr3tMQ2hYUiy4vtZQzNQsovZ/qw+fpXrbuoK1
         1LQWpxE9O/a0tS9/9zG7bATW12aLuNgpVyk/lQJhCy9v7GyqmeKQzTHsCZE1XW6nf9/I
         PwXIbngJsceANpZ7130hs3bQQp1ZkHliyAvp+ABv/5sscHnOIzhk0dcS6QSIwlLcqFq1
         LD/M6p0sjDNbRoJ3hW7ox5uqNSKN6w2BLJ8V2AtEmCO8/ywR99yO04uznK3frZ/wKnPo
         hzpGKkH0IcDJHwFG5F/XIVNbjfZ/SlKKn/6Oe59Gy6G9auy8/HJKXDG9Bpc/d7G7E+iQ
         Ax5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064093; x=1796668893;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
        b=ymAjFKgGCQM+xkDV1Jf+XRw2wvp/h9pl6iPDJQRUpOSqSKc/cuHoibyGAb96s8hlAG
         s9DP6Z239HS3xYOBOwbWj9AQM8mody9t1ZcwF4e0WLd8Kbbv4kG54YfgMEtpqox080IH
         +OQNplfECDnzUPm2Q3kPzhAO+8bAWUgfAdUmaHz3sM8D4IlFCFPm17zGdVY4xa4Fm070
         40hvAA/Kt6cHdJpS4udcY77p7jD+EacHfagj+1Gm42j9VP83zNaVwkaqP1NzNURnYAgL
         N/H864UvIfPu2YJtTyUbLOHUURB1kc/SB2k0NgNdxgnD/SnVeUhtdCh+Xu4tPshow5L4
         lMHw==
X-Forwarded-Encrypted: i=1; AL+hErGWUmd+uWO6S2NnUk2NyX9CMCvtcBn17tKyoKft9AiWZ4BjKhS4n+812BFqVdkud8hRSj/0UAQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z//OT6GyNNEGT5FzPgsfbuh3b/zZf5E3mHrlfbwCNLzJatEWquK
	MDZakQSWPrVOZ/SgJMV7wXsxH/v4mMkk3UXlXIZynQ1yuH3LU9abu7ixBmNI2edNDnU=
X-Gm-Gg: AZFdTZf3L27wYaFUm+wvCCQEO62t7WbM6UTLotC+jvtpzPvDnCkOZpM4MVXBka70C07
	ZIUbWTG18uGVBltG6h9v2hN340WqEvVdxtI+s8HY69JZl9vkIIClsrqY0HVOp1py4pmFR0W2nS4
	3eiIWAvM3bva5oNI4/E/izsjTUpBUZBS+zkYlmbnxL03wJJyWgSvb2r6zjMvyU6rTtht5YhLb9q
	EgklOCyOZaeDVd7g+yLVJYWQusaBPcLI+w5ldBPNp5iaXsWhHSihzjKNuEbVud1uICy8hcEABT1
	6zywnycW5fGMj1PvAKPfNahTOZYDEUZqWzWARz+9yNR1hCCN2ivb9L6rFCYZjkccc9iAbtaAOv8
	jHAaTxG+n79IP7c0dVU5jaqRlTs9Dw8ybIp9LntRTrsMw1h+KS0THOf/ULcv9VnCoRwRvDJn5lX
	dGEBrxGX42LKEDGz88RwDrmDx8LvwAnOxK/LpoCgOe9yeZ1LiYvuQ0nj19bWu+22aBdTASd3XyQ
	yKTcoRPjokO4Zi/t3P/A+Bf8PRWC9lOjfo2r8rCHinbygq7RCKme0Y4FY8M46opbY7CBpTfz7lQ
	bgwt/NNrBHOMnvXKkwVQP/57K2M0ersx3v7KTaAgWGueaEUH9VaAnGGuMRUB8pamZmhW8MR63Aj
	CkEIAkAQ=
X-Received: by 2002:a05:6102:2ad4:b0:7a7:196a:84ea with SMTP id ada2fe7eead31-7d744311a7fmr20975026137.34.1796064093365;
        Mon, 30 Nov 2026 10:41:33 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b081csm299192426d6.7.2026.11.30.10.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:41:32 -0800 (PST)
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 00/60] Private NUMA nodes
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
 Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
In-Reply-To: <awcbCkFUNfBp3ANM@yury>
References: <20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net>
 <awMdeK8O-5mffg2m@yury>
 <179537469194.412063.13456998694958645706.b4-reply@b4>
 <awNavE8dAGr-amfQ@yury>
 <179542121527.412063.3452837736734095837.b4-reply@b4>
 <awcbCkFUNfBp3ANM@yury>
Date: Mon, 30 Nov 2026 13:41:30 -0500
Message-Id: <179606409008.412063.14078709203102662193.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-25 12:29 -0500, Yury Norov wrote:
> > 
> > Patch count is not what we want to be optimizing for here.
> > 
> > Your branch carries the same code (+3 lines net actually).
> 
> Line count is neither the metrics.
> 

Right, i'm pointing out it doesn't appreciably reduce complexity.

It's the same code just shuffled around.

> > It also broke get_mempolicy(MPOL_F_MEMS_ALLOWED) - it now returns
> > memoryless nodes even if the system doesn't have a private node.
> >
> > > The more important thing is that N_MEMORY and the proposed N_MEMORY_NOALLOC
> > > is a disjoint, contrary to N_MEMORY and N_MEMORY_COMMON.
> > 
> > The proposal here is not novel - version 5 was also disjoint:
> > https://lore.kernel.org/linux-mm/20260720193431.3841992-5-gourry@gourry.net/
> 
> Alright, this is the important piece of information, and it's not
> highlighted in the cover letter at all.
> 
> For the next iteration, please use the [PATCH v7] tag to highlight that
> there's some history and background for the current design.
>

I recently shifted my workflow to use b4 prep branches and didn't
realize it didn't pick up the versioning, this will get fixed.

> >    N_MEMORY and N_MEMORY_PRIVATE are mutually exclusive states.
> > 
> > I moved away from that because it changes the definition of N_MEMORY.
> > 
> > The subset model is easy to understand
> > 
> > N_MEMORY               - a node has memory
> >  -> N_HIGH_MEMORY      - subset of N_MEMORY
> >  -> N_NORMAL_MEMORY    - subset of N_MEMORY
> >  -> N_MEMORY_COMMON    - subset of N_MEMORY
> >  -> N_MEMORY_PRIVATE   - subset of N_MEMORY
> >                          (COMMON and PRIVATE partition N_MEMORY)
> >  -> N_MEMORY_<FEATURE> - subset of N_MEMORY
> >                          all N_MEMORY_COMMON
> > 			 some N_MEMORY_PRIVATE
> > 
> > It's additive. Users pick the set of nodes they want for their purpose
> > and don't have to cobble sets together or remember special helpers.
> > Users don't even need to know about private nodes most of the time
> > (mempolicy being the one major exception here).
> 
> Do you support private nodes for HIGH_MEMORY? 
>

no in-tree architecture supports NUMA=Y and HIGHMEM=y

> 
> Does it mean that COMMON and PRIVATE is disjoint in this model(s)?

Yes

> If so, the COMMON is excessive.

No.  COMMON is the set of nodes that don't include private.

i.e. the set of nodes services / walkers / etc should use by default
unless that service explicitely has been made to support private memory.

Without common, anywhere you touch N_MEMORY needs to explicitly exclude
N_MEMORY_PRIVATE.  Rather than make everyone know that, you have them
walk N_MEMORY_COMMON instead.

> 
> I didn't understand the N_MEMORY_<FEATURE> passage. Can you please
> elaborate on the 'all this, some that' part?
> 

consider COMPACTION

compaction.c walks N_MEMORY_COMMON by default after the first set of
conversions.  This means private memory is never touched by compaction.

Later we introduce N_MEMORY_COMPACTION and compaction.c walks
N_MEMORY_COMPACTION.

A private-memory node-owner then registers the node with compaction
support and compaction.c is allowed to walk / touch that node's memory
because the feature gets turned on.

COMMON nodes are automatically opted into every feature (because they're
common memory - the kernel manages the memory by default).


> If common and private is a disjoint, you need a single flag to cover
> both states. Or I miss something on it?
> 
> Also, it looks like the 'COMMON' memory is one that available to MM
> allocator and other API. Maybe N_MEMORY_MM then, if you still need the
> name?

N_MEMORY_(MEMORY_MANAGEMENT) lol

N_MEMORY_MANAGED but that's equally confusing. this can be adjusted
whenever in the series, since it's a big find/replace.  I'm not attached
to any specific name.

-- 
~Gregory

