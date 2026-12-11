Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998970;
	b=g3aemN5Ui4zfTk/hRxQI3yFDlkkdIcZQ5G30znP2knBWcGrByWNcaDw1YrIjAeZdv7La
	 ss64CQmND76LRPyD85T2EOuJ701LZWe4vixvvZ54b0Pu5JYzwDW8n/NfwaFTr37OC3AnB
	 B+PWp37+6XlsHthwvO97XP9NUgQNCfU+3nTB4yjKcwNQLDRMVCTUG98z7XnIFseb7In88
	 7Qoqg8GoRN8Vkw7mIj/q9xdTU4WGDTfDBGgUVBnlPXyiuY2LgEHwLR6aqXpHYnwFc4VRL
	 WCqxgPgMyRzyzTBLiHCAKr+asyjc7ghSZVc9RHj32Ka9hg0VovyTxA0AyrWqT/Q3WnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998970;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=zA5JZIHd0w8XnPpSip7w2cp10Xqw1Jom6paYKZ9qjss=;
	b=jPJZdpQFOKlmAo7/YmGfiBxOFWaMCcnGgUn+Pl3oxnIwlgyAyyMT4+unf499DBd4Dolx
	 HpQgRFzfiIamxp0XXsvZP6yxMiFVTMV+Nux0l5xZKVnJuoHs8N2xyY6k1IOwHXMlb3Ybx
	 GcQLhLMP/AFVl7rc/kEH3oJ3HX4mueClssIUQBGGIYFALasSCLMrw0PFKSXAo8BftuHGQ
	 03xsBTyMwfutjnUNbXu2YF3Edv/uPeBR2XU7PewjltcZy5JM6qL/UJnHRy4co6yLoaL45
	 Lf7Ns8U2CUbItzVSLmnDfgqnBHJLCVlWjOE39GQEFj70gv0fe/hbmVgzWyHlXisXP7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wL6fQLnb;
	arc=none smtp.remote-ip=91.218.175.149
Received: from mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15F9606A327
	for <nvdimm@lists.linux.dev>; Fri, 11 Dec 2026 14:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wL6fQLnb
X-Envelope-To: nvdimm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=7pPga/VG1o4Ora8rK6YF5UMYLJGkRW/PUwQsPY00TEI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796998966; v=1; x=1797603766;
 b=wL6fQLnbUos+QEdUkw/cSB/1MqCr9yonDKPbOhgmyqWM+nqBzaLrOOYlaatgEiv6BPGfbQ3B
 vke9qljOQLXryMauSlqY/VnkklG7dVjHvz/uF9TimEQSGK075ezVyB6KiJ03vwuiRmoXVtCTQGN
 2Aj3KNuG7HKi6o2Krhl52MhQ=
X-Envelope-To: nvdimm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8827179ebfec24bd;
	Fri, 11 Dec 2026 14:22:46 +0000
X-Mizu-Trace-ID: 8827179ebfec24bd
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v5] dax/bus: Fix Device DAX range alignment validation
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261024112555.2476001-1-songmuchun@bytedance.com>
Date: Fri, 11 Dec 2026 22:22:26 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Dan Williams <djbw@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Joao Martins <joao.m.martins@oracle.com>,
 nvdimm@lists.linux.dev,
 linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <40CEC9D8-05A0-417F-BBA3-4C05177F1274@linux.dev>
References: <20261024112555.2476001-1-songmuchun@bytedance.com>
To: Muchun Song <songmuchun@bytedance.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Oct 24, 2026, at 19:25, Muchun Song <songmuchun@bytedance.com> wrote:
> 
> Only range sizes are currently validated against dev_dax->align. A
> dynamic device can therefore select a large-page alignment and allocate a
> range whose start is not naturally aligned.
> 
> Sashiko found that memmap_init_zone_device() could then initialize the
> struct pages with a large-page order for a physical range that is not
> naturally aligned. A subsequent write to a userspace mapping then
> triggered a kernel panic in testing.
> 
> The automatic resize path can also split a size-aligned request across
> arbitrary free gaps. When devices with different alignments fragment a
> region, this can extend a range by less than the device alignment. A later
> allocation then fails, leaving the failed resize partially applied.
> 
> Initialize the device alignment before its first allocation. Validate both
> the start and size of allocated and adjusted ranges. Use the same
> aligned-gap iterator for free-space accounting and range allocation so the
> pre-check and allocation path cannot diverge. Skip unusable gaps and
> serialize size validation with alignment updates.
> 
> Static Device DAX already has a pre-populated pgmap whose full range was
> validated against memremap_compat_align(). Its usable data range may begin
> after namespace metadata, so require only dev_dax->align for static
> devices. Dynamic Device DAX builds its pgmap from the allocated ranges and
> must continue to satisfy both alignments.
> 
> Fixes: 6d82120f4156 ("device-dax: add an 'align' attribute")
> Cc: stable@vger.kernel.org
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

Just a ping on this bugfix. Thanks!

