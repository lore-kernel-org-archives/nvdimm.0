Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046945;
	b=jbyKxMmndi2/sqFEhF5KQ0/aKDakvC4DAO3+v1TzLCSn18SqBwy//obfEpr/koFqUrwF
	 YgP9Ejs08H08vjEjtOYe+g4/VafXVS48dPbeXW05wKoJ1Kfmu5GysPECWkG2IBMNj+Rcy
	 fqcWeuWs3YZNdlQhT7hD7kkNWYW3ymoY/xCV0u3WmFLu3WI+ybCKnhOy6DQrv4KYzvfcn
	 SS9A3FxbPCJ37YECUDssJ0/adQPur0GAlqLMVf05ykR7u7s+qwwp5HgaZP8h+6G+jqhlE
	 E8/p4d67OAtyVMvmYwOZoRmsVRJet4i+f3rSVZHFjBEB0l1DQTR61UcMZIObwKLOzPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046945;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=fODRESsbZGee00Fnn6L9iXTxJbVxXKT+PM136+LX5Cw=;
	b=U+0N4AW6eY6uZbNs7eqJ35NcIlwBYdNYzpdRliIZW7noRjBLYiAojGqP6ao62tkztxl8
	 Ypa4eX86+rvvHSwOqdaKpDHMOe6/7ecJSQzLRCqAkb6ylbokc+qMq2hFyqLiadwXoPhrA
	 3VI37L5hTqY+QLeo6ugKphkXINK8bPk8cJD6c++TAyLhbGUi57LgJKrWAooFGgo/kYXTb
	 C2Rhex9C4oio4ilkTsg0UELb9L3oKZvzLk21lQfAcUaD5u02gw5tU4SRwQkFYZq0eSgGo
	 1d9pLhuJOPHYB3Abvp8HUR/v72ynmy+3TbUQ/UpAemmB9OIM8YNuPKGBshjRBVaHRtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=j6Phc9ld;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hKlKhec4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ns65GQRc;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=u4v691iw;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEF7606A320;
	Mon, 30 Nov 2026 13:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEF7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=j6Phc9ld;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hKlKhec4;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ns65GQRc;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=u4v691iw
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D036C22856;
	Mon, 30 Nov 2026 13:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796046943; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fODRESsbZGee00Fnn6L9iXTxJbVxXKT+PM136+LX5Cw=;
	b=j6Phc9ldfy1hHNOO3qZXkSA0XPf/KqOUvKnDcCptPNOH4m4e826WAHJofVfMPr5EtGH4ez
	ooCC0zljzzxjoiSUl81ocJGiCoqrXNvXK+EKzr5k8VmXbsm1pM27/84UbFSq/xiBUFQUPe
	OPg8vJ9ZMxNh8O3YkXubfvzi3NrWNP8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796046943;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fODRESsbZGee00Fnn6L9iXTxJbVxXKT+PM136+LX5Cw=;
	b=hKlKhec4udbNVrC5aryc4a6FxbULQ5aR5/rnDH1sSZk5TMeYqgdv9nosRUqfC/KyDktz9P
	gCGyqxMw8kfZcwCQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796046941; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fODRESsbZGee00Fnn6L9iXTxJbVxXKT+PM136+LX5Cw=;
	b=ns65GQRcLFyWuX8qrEzSauh5wkBOcFu1/kJyihLPLcSQYgXG9AdcmxVbzhDIhEXu8meJzP
	G7WYw1qTAnwC3g4rjoBJMoxFs2aiBrpIs2pVAsSOGAILjCLeOpHkOLCHdCw387U8hoEdw9
	8+l52C2nYTTdIVlCRRbZGxIYujRhrqc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796046941;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fODRESsbZGee00Fnn6L9iXTxJbVxXKT+PM136+LX5Cw=;
	b=u4v691iwICChY2u6UAKv1tPXle8Ant4gFDhxoTFzOVyX+S2SsFsXoWF7mj2zMWEXnkTvLj
	Zd0yu62md2RjWaAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 64FA513408;
	Mon, 30 Nov 2026 13:55:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id d09UD12ADWvRbgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 13:55:41 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 67D345138C; Mon, 30 Nov 2026 14:55:40 +0100 (CET)
Date: Mon, 30 Nov 2026 14:55:40 +0100
From: Jan Kara <jack@suse.cz>
To: Sourav Panda <souravpanda@google.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
Message-ID: <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com>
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
In-Reply-To: <20261130012354.1894611-4-souravpanda@google.com>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCPT_COUNT_TWELVE(0.00)[23];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[kernel.org,intel.com,gmail.com,redhat.com,zeniv.linux.org.uk,suse.cz,linux.alibaba.com,lists.linux.dev,vger.kernel.org,kvack.org];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.30

On Mon 30-11-26 01:23:52, Sourav Panda wrote:
> vfs_fallocate() returns -ENODEV for anything that is not a regular file
> or a block device, before it looks at f_op->fallocate.  Let a character
> device through when its driver implements ->fallocate().  All other
> character devices keep returning -ENODEV, and since no character device
> in the tree implements ->fallocate() today, nothing changes for existing
> drivers.
> 
> The first user is device-dax, in a later patch, where punching a hole
> releases device memory.  An ioctl could do that too, but
> madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> through ->fallocate() lets an allocator release part of a device-dax
> mapping with the madvise() call it already uses for shmem.
> 
> The permission and sanity checks in vfs_fallocate() are unchanged and
> still run before the driver is called.
> 
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  fs/open.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..0f31caf9e7597 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
>  	if (S_ISDIR(inode->i_mode))
>  		return -EISDIR;
>  
> -	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +	/*
> +	 * Character devices that implement ->fallocate() (device-dax uses it
> +	 * for discard, see drivers/dax/device.c) are allowed through; all other
> +	 * character devices keep -ENODEV.
> +	 */
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +	    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))

I think you can just add S_ISCHR() check here. If ->fallocate isn't set,
we'll return EOPNOTSUPP a few conditions below. Yes, the error would change
from ENODEV to EOPNOTSUPP but I don't think that really matters and if
we're going to support fallocate() for char devices, then better keep it
consistent with e.g. block devices.

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
