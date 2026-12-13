Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122197;
	b=VP16n36iHCwwVwLZX2zdrCwuGWIuMfsnYxjO/VMzXmKAQShfZy29z1AAd32WBzKgLzHv
	 Bg9YQcAyZk4e1eCnMSJSLSCvXgp3gBFBHaOK7cHg3I/P2JexkdXRZvnhr2JdpPxNIIZOx
	 JkW+L3oOJvFwc3Ku3r5OV8lBd1E3BZ8iwfYW4kBWjyWFHgtbHX2s82853hus3DRkEZK/5
	 Eikk2BAgLX8F0qUcjPiJs5vLdiXqNI+yttdpoZPBj/WFQYxuAsscEEwmWDtXcO/rsFnTL
	 fnP4yyi66CegfQ6+nDYU8ICKEXacBJ+tVbSCMtjKPYaV4AuJBRiuVgbiQ+zhy46HQGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
	b=aa2cbuAV5UtO6QdyWOTJYPn3OiTd5A4kG9DNchtLkvnUvw+TxwTvjsTdoyVWxHhJKZK7
	 TbjpomjaEABg/VuAd/PBlS7X8ZX/xmayYqwkCy4ArbpeSIcK/lMS80LejGEZqYA1uX6UU
	 A1pVb6ePSYg23EEchEUjxNzFqFDellB/0f7GSvnnTZMcDpNw8Wanbp+tbmgxifu23WG/b
	 nRQs4cCFNmn95jhCdsxkisB+yAlb00hui8cqZvglUi/Xp49d9TZq8KUPXfH90RXybReuG
	 bmsZjNzzUegEJJ9xr7OTZTB5nnNwzLHngzgd2CN7EDdUsf5CvEUyasfCXFS7xGjrFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xP4+ydR+;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C15C606A32D
	for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 00:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C15C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xP4+ydR+
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f47b6d9f93so15409855ad.1
        for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 16:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122196; x=1797726996; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=xP4+ydR+jQWDQMy1gGbxurwV3FqlPYushcRwxCBCrpg4wvhUZPmbW55fOPteSgWuLB
         TcdVVrPQBaiMG+IjdGNs4g1NmiBNjliZw6HxLrxKEu7HJhdTO5P+ASLDQ2Wiok07nt5Y
         bSiBwkzjRL6yHFyl4qsNyXdD5yPZgLMIqMFO8SluTKiVlh5zbuYoifmOlnaK4RkS0x0D
         eIo2YlrxaY1k3vvlWk7TPUG/MX8AQ0qNtIdAkvMYTD5VUiaD3c1FytRZRHfKbO2VaMgw
         l4fAJt9X15shSo3BscAXoSK88RjszKswH67lfJ+7B5Y6PyzpkcdYl2lPwq1q7wQGq9fY
         DqGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122196; x=1797726996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=JheLJEUyXsDmb8UwvmksPJcBedNZPhBjL+8nzbXIn3QQSOGczPDDYuOAlL8iT8YRYa
         0dr91+dFzey9O8ZAu1a+AXYzVsszIMUpXXU7Z47xEFh2AaZ55jvfcE6ssO97Hy2KyUYJ
         rPTlNdL80SakuAfZpl5Dmg9V94HRbLYFNhPJ32MpiuoxMPc6kX7DUvRzG3hqZKaT6N5K
         KFZWDxZieMUFDb4R9nXIpr/YDlHwXdJ1pWLIeVqyedvj8PKCSdVmOyIocFD8tr7VBsah
         o4+kcD/aZ52KH4bxRw8Rk9/TDySYX4WxGtFLrB4XlXyjDvQfyUZCz7BeMi/Owro+LQdd
         Nlsw==
X-Forwarded-Encrypted: i=1; AL+hErH6H13ldtoQ6J9Jh6czXARD+5DsiDxT6AXOmT+hySO4srOvvY7sGgUPZNVlzxreTr0+/tQOCdo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHcz7FOAlS8bnpv+1h2H+vvzfZyrnqMr9po/zEqw23vu49tBEHl
	HjqIX9Z/GBrFpiFSLbz3jvMK5DurLYCMR1d+QRb59b5SFmJlkMP1Tztd
X-Gm-Gg: AZFdTZdSR/tV4VppQGblJblYNsO1tQHzf6YE4gYSyu1rBD2AI/TBTaov0qfrmG8M8Xp
	Ltz84d91ZIb9kCztN/Ebp0mv18RuW6LwZabqPyhNPeOE2saoC2e/VSpGxRKNvBp57QxttY+mVQ/
	Mhwsp6gZj/KaZGbt21idXqLVnkZ/rrWcwsvT8Tk4ngHbZnhoB0e6qio81LGSfLVl46xnAsnjQiO
	3yN7tFj4mPzap8RrWLq8pBoHlwv2uZxfzyt+wxYsdMJp19Z9jWZOlgjsrXkFnsm/ZqQyenUfsC+
	963nl98Qn4uZ8rMG+mZyaREIV/Cq5EmxlpbHyuiNISMekcWb7lz0IywrqfZK62rJaih7KMYbOPg
	SI9GKBgxAdVzKDO7MkIMoJpAQ399e3fa+ujkK8Z4x1V4kVQYWqKL2isd8RvQhI50psImYN2jGFg
	xv2QjWWI1fxS9Zfkg5++Zffjat41UAHYHHxg7jkDQd2XuMX5kxTDUE7vp6gkB2mezX7GrY4MmGo
	Ya/a1SsEu60d51lpbhqQzyPoJLPPo4mZtYYZIy7BHHOyG3ASXXBBzqhvfxu5jA/TQ87laBgdKYN
	4YF3yVwM+GenfKuMpAr1ycWkOTCrj8/k39F9Cfw5Z50jhdyMXTU=
X-Received: by 2002:a17:902:d548:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f4a93e8df3mr16571885ad.18.1797122196483;
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c04dsm9360165ad.62.2026.12.12.16.36.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sun, 13 Dec 2026 08:36:11 +0800
Message-ID: <20261213003611.85837-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
References: <20261212150819.32498-1-dingf3ng@gmail.com> <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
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

On Sat, 2026-12-12, Jeff Layton wrote:
> I don't think you want a separate errseq_t for this.
>
> What we should do instead is just take a sample of the inode's errseq_t
> before doing the synchronous write and then check for errors vs. that
> sample after doing the writeback.

That's better, struct file stays as it is. I'll do that in v2.

I think the sample has to be advanced, though. If nobody has seen an older
error yet, errseq_sample() returns 0, and errseq_check() against 0 would fail
every synchronous write until somebody calls fsync(). With
errseq_check_and_advance() on the local sample, only the first one fails.
fsync() still returns the error, because f_wb_err has not moved.

> The main difficulty is that the vfs_fsync_range() call in
> generic_write_sync needs a mechanism to tell the ->fsync() op not to
> check_and_advance because you plan to do it yourself for that case.

Would a flag in the datasync argument be OK? It already reaches every
->fsync(), and the filesystems could pass it on to
file_write_and_wait_range() and file_check_and_advance_wb_err(), which have
about 35 callers. But many filesystems test datasync as a bool, so they
would have to mask the flag, or an O_SYNC write would turn into O_DSYNC
there. Or do you have something else in mind?

By the way, QEMU can hit this bug. Since 10.0, with aio=io_uring and
cache=writeback, it sends plain writes, RWF_DSYNC writes and fsync on the
same open file. When I made a plain write fail in writeback, the next
RWF_DSYNC write returned EIO, its retry worked, and the fsync returned 0.

Ding Feng
