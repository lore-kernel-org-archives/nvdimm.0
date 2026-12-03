Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294397;
	b=e2mtcqvIicj0/nzb4icDg4sVHkIX4oVnKyJLjCE/GP4NYDRovWg6k/dKv1YAVTqLQsQm
	 RoWqL8CCGxNHacFU59Bet7kOyDstGdHo4iRyXo5Oy+4rezrLQJ+jG5+Jh/7WKbTZhWwlc
	 GIH05YyXlp6ZTM+BEgZFNyBHEZ0HC9dcUF4EI2+VMg5v/jwKOj/JMpun7bOFfKGmU2neN
	 b+6igoWestIrUnIZ3/3ZVNgUBpBaMyzTwBSkVYBruft5Hw7BJG/vqm22FPYmdl1ktCmRL
	 064UZeVrVH5zyMc3sSom3nstMtnDjkyWY/NhRG2bGrz9IVY1BwB9nCWY4VmjThYu7zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294397;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=zs44xswR1MFQOMroUYz8tzMyiafISZ0LJWHL1DZ52d0=;
	b=bjYu4PfU+jS5uL0tO3THwYo9WnqMZQuCiv5jlWw4Hyv+ANb9wwPU7MbWkcFKps4GFQqU
	 CWBho5OJA05QxphxdbKKmsWur+FuC/02yRcG9cjq7ei9o/S93bUOLRRofNBeroWLpNvr1
	 z/mQrvxR6mp7lVnPmZTuorDCZvNaZMzMnKdN2efJvLXpWzHzJkY2wWZkEqKUF9M2NTY7u
	 NaaH+SR2HN1Uf4I/v1pKvPP6NrkQgA85YavISFJPWarVJyKk09JwxZGpJWENkc8MUTYA8
	 jRDlvoPAM8kF7lbDaN2EVF7efR6ZITzR2VV59b0onCvK1qGW8fMg8aZlNF5a5kKITrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=e3uZmR3x;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TiL+zKcv;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=T9WmTJ+6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LmzPB6uK;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281CB606A322
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 10:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 281CB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=e3uZmR3x;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TiL+zKcv;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=T9WmTJ+6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LmzPB6uK
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DDFF134F57;
	Thu,  3 Dec 2026 10:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796294395; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:  in-reply-to:in-reply-to;
	bh=zs44xswR1MFQOMroUYz8tzMyiafISZ0LJWHL1DZ52d0=;
	b=e3uZmR3xQh13SnnM32nyT4leQuGAIQ2+iXkIhiW9zEmve6ucByeHNUpzaNdYh+AEliAlub
	0snK8e9N0DNPxvu/rOucmj+aJ5gnoCyiqn6Rz2qsETtep+kT0FgT0aFetxyb8Hga/UilaM
	lwy9J2UV1+5+Zm6OmNgCZhBKxwqZ2Ac=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796294395;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:  in-reply-to:in-reply-to;
	bh=zs44xswR1MFQOMroUYz8tzMyiafISZ0LJWHL1DZ52d0=;
	b=TiL+zKcvUJYdAt7dv7EAkwF4amF/ouW01PxNJbjLpsGaSeAiP4OdFFfVc/kdqkSez2QFj6
	NJgRdpQjMmkwDIBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=T9WmTJ+6;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=LmzPB6uK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796294394; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:  in-reply-to:in-reply-to;
	bh=zs44xswR1MFQOMroUYz8tzMyiafISZ0LJWHL1DZ52d0=;
	b=T9WmTJ+6ntbkPJDlzjqTYGApgnGxqifOc2OrMHtfPD3wYSiquKEomHc++l4kR71bkEhQfO
	hVROP6Ql2LxC2ukQZ0O5cnYDHRM0YhPhSHCp0j7iogak5rUzzh5a99tOM4BSaU7m6Le6AJ
	A1UThrygTYcUWz6YAKCEOYXNDNws+sw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796294394;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:  in-reply-to:in-reply-to;
	bh=zs44xswR1MFQOMroUYz8tzMyiafISZ0LJWHL1DZ52d0=;
	b=LmzPB6uKGMAVT9WRFdqdT6bExUi/iTAVBF9JbNdyxJQNOiBwXDZgf9+f5VryaGYiw3XqmF
	V/ts7q0s607qA6Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B3393134F6;
	Thu,  3 Dec 2026 10:39:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HN2VJfpGEWuvLAAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 03 Dec 2026 10:39:54 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 4C0EB8D7FC; Thu, 03 Dec 2026 11:39:54 +0100 (CET)
Date: Thu, 3 Dec 2026 11:39:54 +0100
From: Jan Kara <jack@suse.cz>
To: Ramon Nogueira <ramon@echophase.com>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shiyang Ruan <ruansy.fnst@fujitsu.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	linux-fsdevel@vger.kernel.org, nvdimm@lists.linux.dev, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, Alistair Popple <apopple@nvidia.com>
Subject: Re: [PATCH] fs/dax: do not replace existing shared DAX entry on read
 faults
Message-ID: <q3sijbzofypvmknyzwd6ueljld55kj7jd5g736af5vq7gk7d5x@ome65pz6af5k>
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
In-Reply-To: <CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	URIBL_BLOCKED(0.00)[suse.com:email,echophase.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.cz:dkim];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[13];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.cz:dkim,suse.com:email]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: DDFF134F57

Alistair is now taking care of DAX. Adding to CC.

On Fri 27-11-26 08:32:51, Ramon Nogueira wrote:
> Commit c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is
> shared") replaced the write-only cow check in dax_insert_entry() with
> shared = iter->iomap.flags & IOMAP_F_SHARED so that
> dax_associate_entry() receives shared=true on read faults of shared
> extents as well as CoW write faults.
> 
> However, unmap_mapping_pages() and XArray entry replacement were also
> switched from cow to shared. As a result, whenever a filesystem sets
> IOMAP_F_SHARED on DAX read faults (such as XFS on reflinked extents via
> xfs_read_iomap_begin()), every read fault on an already-populated entry
> zaps all mappings of this file for that range and replaces the XArray
> entry with an identical one.
> 
> Two processes (or distinct VMAs) reading the same page of a reflinked
> DAX file then ping-pong: each read fault unmaps the other VMA's PTE,
> causing repeated page faults, XArray entry lock contention, and TLB
> shootdowns. Furthermore, a PTE read fault hitting an existing shared PMD
> entry unmaps and overwrites the PMD entry with a PTE-flagged entry.
> 
> Keep shared for dax_associate_entry(), and restore cow = write && shared
> to gate unmap_mapping_pages(), entry replacement of existing real
> entries, and PAGECACHE_TAG_TOWRITE. First read faults on empty or zero
> entries still enter the insertion branch and pass shared=true to
> dax_associate_entry(), while subsequent read faults leave the existing
> PTE or PMD entry and other mappings intact.
> 
> Fixes: c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent
> is shared")
> Cc: stable@vger.kernel.org # v6.2+
> Signed-off-by: Ramon Nogueira <ramon@echophase.com>

This looks sensible to me so feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/dax.c | 20 +++++++++++---------
>  1 file changed, 11 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef..de3931788 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c
> @@ -1078,11 +1078,12 @@ static void *dax_insert_entry(struct xa_state
> *xas, struct vm_fault *vmf,
>  	bool write = iter->flags & IOMAP_WRITE;
>  	bool dirty = write && !dax_fault_is_synchronous(iter, vmf->vma);
>  	bool shared = iter->iomap.flags & IOMAP_F_SHARED;
> +	bool cow = write && shared;
> 
>  	if (dirty)
>  		__mark_inode_dirty(mapping->host, I_DIRTY_PAGES);
> 
> -	if (shared || (dax_is_zero_entry(entry) && !(flags & DAX_ZERO_PAGE))) {
> +	if (cow || (dax_is_zero_entry(entry) && !(flags & DAX_ZERO_PAGE))) {
>  		unsigned long index = xas->xa_index;
>  		/* we are replacing a zero page with block mapping */
>  		if (dax_is_pmd_entry(entry))
> @@ -1094,7 +1095,7 @@ static void *dax_insert_entry(struct xa_state
> *xas, struct vm_fault *vmf,
> 
>  	xas_reset(xas);
>  	xas_lock_irq(xas);
> -	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
> +	if (cow || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
>  		void *old;
> 
>  		dax_disassociate_entry(entry, mapping, false);
> @@ -1102,12 +1103,13 @@ static void *dax_insert_entry(struct xa_state
> *xas, struct vm_fault *vmf,
>  					vmf->address, shared);
> 
>  		/*
> -		 * Only swap our new entry into the page cache if the current
> -		 * entry is a zero page or an empty entry.  If a normal PTE or
> -		 * PMD entry is already in the cache, we leave it alone.  This
> -		 * means that if we are trying to insert a PTE and the
> -		 * existing entry is a PMD, we will just leave the PMD in the
> -		 * tree and dirty it if necessary.
> +		 * Only swap our new entry into the page cache on a CoW write
> +		 * fault, or if the current entry is a zero page or an empty
> +		 * entry.  If a normal PTE or PMD entry is already in the cache
> +		 * on a read fault, we leave it alone.  This means that if we
> +		 * are trying to insert a PTE and the existing entry is a PMD,
> +		 * we will just leave the PMD in the tree and dirty it if
> +		 * necessary.
>  		 */
>  		old = dax_lock_entry(xas, new_entry);
>  		WARN_ON_ONCE(old != xa_mk_value(xa_to_value(entry) |
> @@ -1120,7 +1122,7 @@ static void *dax_insert_entry(struct xa_state
> *xas, struct vm_fault *vmf,
>  	if (dirty)
>  		xas_set_mark(xas, PAGECACHE_TAG_DIRTY);
> 
> -	if (write && shared)
> +	if (cow)
>  		xas_set_mark(xas, PAGECACHE_TAG_TOWRITE);
> 
>  	xas_unlock_irq(xas);
> 
> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
> -- 
> 2.54.0 (Apple Git-157)
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
