Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248305;
	b=S+ebzJZdOg2Ek8fd3UKgWk39NnfOzKgu8SLQ38+FtFAW4hxYFClEo4l/7VytIKu1YlDK
	 oO32ILb11rbqESNwTjZQzNH5xxYBU7ZDRdh/dzwGytgsNviol0+WFxhendXoXYTM351hZ
	 ym5EEPdKE6MwCxZePMqqkQXTgE3Tg5cSES8upKSzkmhdQBTgUCtaDwR5827FV8hAmT1O3
	 pUb/q8zUuHxe9xIjcz7JDgxVa+PnaMDB25rG5uQzNlv1kymgPlmUhyN5uvxGv6DDxsZE9
	 /a3uvSIzPBP10b6+ZsIyGOXP6nb+442x1ghkg8OfSzmmLVYlN3Al7mBTL6ln2MUsqsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248305;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eH+1EkzqCmVwRa9F9HJ4r0Tl0a0KgJponcdehnea/8k=;
	b=BoXG5xiS+PViWMxnSWvJfOmKNZBYKG0mg1EN/7a8VjWLZm/bDvy6rstDznh9M8Hlb7ns
	 mIzbeGrXSFsBQIWV6/MREykMHR7fF0FwVPXuYG5I1GFXtQ/2o2gdkYaOiaspLc03RgTGC
	 ++YwaCkadg8R06/OH9SCMgMPX/cC3E1k4/XtTWKJjA+BXy2raAjBmrj7JvpKZB3QOwyW6
	 uQvGaCyFqI/gWw+//kZzoyTychcxOiZJVXPfWE57DzQO07j2lrs4tTNIzOqkeAvzVWm+h
	 P36puocQ0wKGcCtWbCmFP6ePEIvAb8NjjTPh23PeRt9+3um75vIpd4oNEAcTKT1o29A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXip3P5r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3CF606A31D;
	Mon, 14 Dec 2026 11:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXip3P5r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DEF01F01563;
	Mon, 14 Dec 2026 11:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248305;
	bh=eH+1EkzqCmVwRa9F9HJ4r0Tl0a0KgJponcdehnea/8k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kXip3P5r1rDHf+D+6dF4goSJy+Ga5Zi9BHQy4nDTZJ6xAtIE0aazI36CJHT7ZnXpE
	 FImSD7t9IlpOCcNLpvTYJmTP9dasbb/DKlNLQ2IEuybao910YmIu5bGROml4CA/QGF
	 w4c6IZ3imfCY/aDgzSgFcpdZQD+YPgNoghRc98r/k8aZY9X/mN93SiKB1wyShy8SDI
	 9a5mKLf0pneWwY/mTblmWFmOutH/vrNIv7Z8u8w+yAHdfMwYnaT8l5H1jCGOgHGptS
	 CE10hk1NgkE2hQrXBjJHJ+I/GKC/Zgw9dAsrJ6GUh7x6t1tc9DB7r3giWA5Roo8q7z
	 oKYfa4XNtFquA==
Date: Mon, 14 Dec 2026 12:38:17 +0100
From: Christian Brauner <brauner@kernel.org>
To: Sourav Panda <souravpanda@google.com>, Jan Kara <jack@suse.cz>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, iweiny@kernel.org, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
Message-ID: <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com>
 <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
 <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>

On Mon, Nov 30, 2026 at 10:08:28AM -0800, Sourav Panda wrote:
> I was trying to keep the errno unchanged for existing character
> devices, but being consistent with block devices makes more sense.

I'd keep what you had. I'd rather not change the error for all other
character devices. EOPNOTSUPP might cause userspace to "emulate it" and
that makes no sense for e.g., a tty.
