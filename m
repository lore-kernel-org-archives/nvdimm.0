Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038044;
	b=wZURuKbJ+KZB+6rEQTBjknN9hebMaNCxPjXVmbEoFgS/zGegKBxHxIh+QSk7imFtd6N5
	 MGXIFQCBsE96PElrhpUyeFsKZzE7NmL1rZbz8rexB2SgUUX5XTne9OKapnNaILB0WtKZx
	 iehofXbSVmNO8e3K7B6YgrZAFi6r4+HWn5fYq+X7UmoSgLzRszeWbfbyuiBh3H5cRW9+K
	 Wv5lPMbI3HzTfjiqdI5XVtiTssmSiRLMOUTh2/gzwNaedfE4+KJ77QZjYSWYXeWEJ5Mbe
	 7tdVbrpALDSQAw1XzsvLjXi7KlpSGCV2/izXBmjI30wVnFiXIPQX7Y1YACaxBIimLOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038044;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=2p+oNDyufvEwigDWywLt6p6ke+elMXkrkxrW0wTTKaA=;
	b=AuNZy49Nk2RfTWmOZsNCl6BpvtkYQfHwUSb7/76VYQ/t1URbNNvA5NIklZuF9VJVSV9t
	 ++50RXtq3xhYWeC+SLQaiIFV7rWEkmAl0G5HcEdYcNLlGLmvGbA06G2WmzKuY1oRxk46C
	 KoBtOhZUuc/Qn4pCq3s5LeSZFzmHReOJ6hhniF+giRVUvK3v+YN3WzgKK++VWA/xi8aID
	 YiWE/Credz26LGfBf7drdBCFWtbPu3yRBlTmvQZ2TZ/BJH1xW1ndYgbyH/sikBPSY9Dub
	 A0BmYnA0Smd4M0ZbsbAYqreC9FwY8PsJy2Gr3kvOxXvS+GY0xvGLgOkiT94OMmvX6vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WF5Th2UV;
	arc=none smtp.remote-ip=91.218.175.161
Received: from mta0.migadu.com (out-161.mta0.migadu.com [91.218.175.161])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787EF606A325
	for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 01:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787EF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WF5Th2UV
X-Envelope-To: nvdimm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=2p+oNDyufvEwigDWywLt6p6ke+elMXkrkxrW0wTTKaA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797038041; v=1; x=1797642841;
 b=WF5Th2UVBT3Y8skwFaRAF/m4COPfA06MSwnE2SY4G3fayG1z7nkV4+J07cFyHlv8gnvrqj3k
 gSVwWqFP5zpAwpMcbB2tf1PzFQSYC1Bny7ie5UFspUFOJ1RwuxTxoOIGG6YjldzviaJetVS+JlT
 fKGmzuWKxvzoSCY/RE2+SbEQ=
X-Envelope-To: nvdimm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id fe50d6e2e627f754;
	Sat, 12 Dec 2026 01:14:01 +0000
X-Mizu-Trace-ID: fe50d6e2e627f754
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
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
In-Reply-To: <axxohCLVRc4D0KT0@aschofie-mobl2.lan>
Date: Sat, 12 Dec 2026 09:13:43 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Dan Williams <djbw@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Joao Martins <joao.m.martins@oracle.com>,
 nvdimm@lists.linux.dev,
 linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <6370255D-80BC-4E98-BAE5-DC5776B13EF4@linux.dev>
References: <20261024112555.2476001-1-songmuchun@bytedance.com>
 <40CEC9D8-05A0-417F-BBA3-4C05177F1274@linux.dev>
 <axxohCLVRc4D0KT0@aschofie-mobl2.lan>
To: Alison Schofield <alison.schofield@intel.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 12, 2026, at 05:17, Alison Schofield =
<alison.schofield@intel.com> wrote:
>=20
> On Fri, Dec 11, 2026 at 10:22:26PM +0800, Muchun Song wrote:
>>=20
>>=20
>>> On Oct 24, 2026, at 19:25, Muchun Song <songmuchun@bytedance.com> =
wrote:
>>>=20
>>> Only range sizes are currently validated against dev_dax->align. A
>>> dynamic device can therefore select a large-page alignment and =
allocate a
>>> range whose start is not naturally aligned.
>>>=20
>>> Sashiko found that memmap_init_zone_device() could then initialize =
the
>>> struct pages with a large-page order for a physical range that is =
not
>>> naturally aligned. A subsequent write to a userspace mapping then
>>> triggered a kernel panic in testing.
>>>=20
>>> The automatic resize path can also split a size-aligned request =
across
>>> arbitrary free gaps. When devices with different alignments fragment =
a
>>> region, this can extend a range by less than the device alignment. A =
later
>>> allocation then fails, leaving the failed resize partially applied.
>>>=20
>>> Initialize the device alignment before its first allocation. =
Validate both
>>> the start and size of allocated and adjusted ranges. Use the same
>>> aligned-gap iterator for free-space accounting and range allocation =
so the
>>> pre-check and allocation path cannot diverge. Skip unusable gaps and
>>> serialize size validation with alignment updates.
>>>=20
>>> Static Device DAX already has a pre-populated pgmap whose full range =
was
>>> validated against memremap_compat_align(). Its usable data range may =
begin
>>> after namespace metadata, so require only dev_dax->align for static
>>> devices. Dynamic Device DAX builds its pgmap from the allocated =
ranges and
>>> must continue to satisfy both alignments.
>>>=20
>>> Fixes: 6d82120f4156 ("device-dax: add an 'align' attribute")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>>=20
>> Just a ping on this bugfix. Thanks!
>=20
> Hi Muchun,

Hi,

>=20
> I dragged my feet on this hoping for other tags, but I was able to =
test it
> today, so tagging myself and applying.
>=20
> The test today was w QEMU only but I do have a test case drafted to =
add to
> the ndctl unit test suite. I'll cc you on that for review when =
posting.

Thanks.

>=20
> I applied with two small edits. I updated the commit log to explain =
that
> the old resize path could succeed and leave misaligned ranges. Also, =
moved
> the to_alloc assignment below the shrink check so it=E2=80=99s only =
computed when
> growing the device.

Make sense.

>=20
> Tested-by: Alison Schofield <alison.schofield@intel.com>
> Reviewed-by: Alison Schofield <alison.schofield@intel.com>

Thanks for your review and testing.

Muchun

>=20
> Applied to libnvdimm-for-next:
> https://git.kernel.org/nvdimm/nvdimm/c/01cd4a8c05a0
>=20
> -- Alison
>>=20
>>=20

