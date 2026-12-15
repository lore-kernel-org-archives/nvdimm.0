Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298159;
	b=ZmHBtUpC0KT65K8pjL8He7emgdjDB1Q4wsBjTIuDE/ePFi+ITo/hkLjrq21MifDUc1iF
	 qpv4g9luLxDA3zEusSNpsjZwMtmKPVBa8IhDkNKFcceOjFsxCGUWLgkwq7q30/mh6jXaZ
	 SfcBwy/sim1SnWi4g4LhkR5NUO7Ze57kRk6A2/JRwOqIr7oDD1aIVYzTgd/BxeGOe5igp
	 BuxnM4Poeui039Ys+dByzc3QVGT6sFFomo0EaF9tZpOY8km02Uq+s+kAXXAUY9s2VjflC
	 m7VYSDHHxGQwWnDn+r96fhLTxyGkTXDaoNrARjCMzJuduyfEiz8A6rUzbgUNzx5bQ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Oe3nd4Jvnam9YPbSco8/sNmIcg6UdLREkyvYRet8LyA=;
	b=AOzWVxWRbcTu38sR6VFNFMbTlbA08wsGhTy8KDS8zF1wp6H2NG80k0nQFalvZMrCSI/w
	 st2YQL6/mrPd9dlLes0mtBSAU7ZheblaMpHZQUbCf4pbGA+0WHKAuJ6mylVQVpUdNq6Mx
	 9LjBBxTY1bkK268UDdmTsCI7cwOzN2hKIGS2jKUmgVUUly6vC5byzYTPAcq8aDGg/HYZ8
	 tlqZVYjiQf3DrSMJ0/0ZML0Apl8KJrTq8Jlm+dqcHul81g65h3V2N/iWOeaVJNmvNaojq
	 0UxvvEZUR7HRVWR3sTATAzJtksSfIMXYCpI8B7ue47ormAfo44Ex9rFVW7QbD17U1Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXubWiah;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673C9606A31F
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 01:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXubWiah
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so447184eec.1
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 17:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298158; x=1797902958; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Oe3nd4Jvnam9YPbSco8/sNmIcg6UdLREkyvYRet8LyA=;
        b=lXubWiahtqe2g1VmmWwBE7zMDYLVKsCT3nd0cewIMuaFVFl1Zb/vi3NK0Ilk6AI3AC
         SVfX/QQft1hb3AD2dGwAlBSg8KIQXxPVwR014RinhT11THQVh+TZIippYXswhBVoWU2q
         LYxY8ALrs3gMEihhjkMfNDmSOSdTqc01TP+BM4IFnqp6/syW7siTHEAIoM9QhDYvZItJ
         91ylULWEXYHBp3iPNth7WEYLGg8G+9GYdZNR63tfHod0piivd7grS3IF4tFEJ55BXJFY
         KzQ/w4bvcn5/Tkeh+/h4mJWoIa0pWukl/k7LA3vNHk57zA2uVgRItDMvlliNncoQEhRY
         YZAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298158; x=1797902958;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oe3nd4Jvnam9YPbSco8/sNmIcg6UdLREkyvYRet8LyA=;
        b=ud5oHYv5TFTL7Q+5obwink91DGpmdRQ5Ysm/TStHthSR4VZMsBMOIxjf9dvLlhrG6M
         fsXth3XrUCwfNIlvKL4FNv41ch34PspwL7hGiZ3VY59bGjz4r10jd1abtLbP02yFg8bN
         Y3k+mSSSZxJE5A1/2KlHwhWS2WwwLTfeEhNCkTTPHxdSa5YjzARftxTpd/+jrOL4iTHV
         68zt40xcEEXfVZ1wT+m1X5r5Ay29SoSKUPk2wZYwCnJL6j9EnW9c7M8Wp6f7dt2sEmPF
         WPDft9MFBmsQaj4hU3vyxQIiETPm7h5oLA3F8F6UXB9elaaeSbCrPtVjA4+59U3WypiK
         PztA==
X-Forwarded-Encrypted: i=1; AL+hErEr1KHzyRWOC7EZgasQ81FeooIkVxVNqu1GPrRT9nftnRDcgCPX39c3u6mTjyUuOdCh+2b1cZA=@lists.linux.dev
X-Gm-Message-State: AB4q+uE29c924S7WAWGL7Bzu3kmul/+Uv6tnzcdkqJ4NybObPqTOgFnY
	77Veu2e5GbMHzrsLc2POxkJS96l+4wZwvZO2NWVOLvUsthuQA6TFKJWt
X-Gm-Gg: AZFdTZda/xNvWO9K/pq8ARNVyIymB3HXFQ2101DaP+Qb1Y5Hi6Q33uUQ/H9KEWa7ZIo
	PQVpRF7Go6nqWs7pl53HPatY+ZFG2VSgu/eOzyVF5+fcAWCNyFKkRgTch8shEy2zKOYgCPjHXDH
	s7471FTv1PUvrbRPi5LDw9NjEGQ0kTRmJN4FtZoSCzynT979B5LYwQNRsI1to+lzKsoSpWPvZ9Y
	BNOEx7lqNfaNXdlgMETMrGmy9DgFPN8TEChiXKLz2yWFqgvnitf8VHMkIMyB9CiP1YmgLuKypkJ
	wz8RF+v7SEBJK+7qUj6LLpG8Ajv0doLKjqPUWKV1eKI19jiNOKgNPPZNwW7MwnJixhXuhH0unSg
	GfdfXYugNNr+7ky+xFCq42QW62iH/ZrtHZ5aOs8noqlc3UzWV7E6UQPCRgVRUN0EkFVL6zqOnD1
	FwRxiuGo9VIvTpkuvJlmD0SjAnwc42oBHs2Z+XqbVAaGKAz9RNu5EtlnmcIRCS6GUw5wgJJFMn0
	h5eR5bpGZbRYAP6py4HyW4odklwU1Y9EjAnLCjgbo9QpXPHLD/eSdNHb3qqU0bWm4T/mifBRYn6
	r9Stgxbj/xJscV/dpUPPjJ3KqfQUYLNP+i5cqmMOqga2bXTPxYXi1Xy+Xbo=
X-Received: by 2002:a05:7300:7496:b0:387:6059:8c31 with SMTP id 5a478bee46e88-389fc941d63mr11418025eec.21.1797298158463;
        Mon, 14 Dec 2026 17:29:18 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm798004eec.29.2026.12.14.17.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:29:18 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 10:30:54 +0900
To: Alison Schofield <alison.schofield@intel.com>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v1 00/14] DCD CXL Series: Dynamic Capacity extent handling
Message-ID: <ayCYToK61fHxEy-R@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <aw4u7uT-0QW8DHob@aschofie-mobl2.lan>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw4u7uT-0QW8DHob@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 06:20:30PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:24AM +0900, Anisa Su wrote:
> 
> snip to chat about testing only:
> 
> > Testing
> > =======
> > Build: every patch of the series builds drivers/cxl and drivers/dax
> > with CONFIG_CXL_REGION=y and =n.
> > 
> > NDCTL cxl_test:
> > - no regressions
> > - cxl-dcd.sh also passing although ndctl set is not posted with this series and
> > the tools/testing changes for mock DC regions is in the follow-up series
> 
> Hi Anisa,
> 
> The hardware testing here is great to see. A real DCD driven by a fabric
> manager over MCTP, covering a multi-extent chain, a repeated tag, an
> untagged extent on a shareable partition, unbind, an Add with no dax
> driver bound, and recovery after a reboot. 
> 
:)

> In addition to that I'd like to get something the CI can run. I get that
> nothing runs today without cxl-test changes, and some of the unit test
> depends on DAX, which is the next third of these patch sets.
> 
> Here are a couple of options that work w DCD still disabled for real devices:
> 
> cxl_test mocking:
> We could move the DC parts of the cxl_test mock into this series, with DCD
> enabled for mock memdevs only, so the add, release and recovery paths run
> against the mock and a test can check the tag_groupX.Y, untagged and
> extentX.Y devices and the responses the mock receives. This can exercise
> questions raised in this review: a tag spanning two regions, an Add response
> that fails, like an Add before the dax driver binds, a release during region
> teardown, and recovered extents that cross a decoder. (plus a few more)
> 
Made CXL half testable by itself.

Moved the 2 mock commits to this series. It also needs 4 CXL sysfs
patches (memX/dynamic_ram_1, tag_groupX.Y, extentX.Y, and
create_dynamic_rynamic_ram*_region root decoder attributes) so NDCTL can
create a DC region, check partition size, extent count/size/shared_extn_seq,
etc.

I'll send the NDCTL patches for this half with v2.

This does grow the series to 20 patches and the other half shrinks down
to 9. I was trying to keep both parts under 15ish?

> kunit tests:
> The kunit patches queued for 7.5 already adds a stub mailbox, which makes
> a quick* add for: Add and Release responses split across payloads with the
> More flag, extent list paging and generation retry, and the group
> checks, and a zero-length extent.
> 
> * quick may be unfair, but it's based on my recent experience using
> ai assistance for the cxl kunit series. Also I'd be willing to help out
> with any of these piece, cxl-test, cxl-dcd.sh, or kunit cases.
> 
I could add this to v3? But for v2, I've only added the mock stuff (as
described above), since it brings up the patch count to 20 + ndctl patches. Let's
see how that goes?

Thanks,
Anisa
> 
> -- Alison
> 
