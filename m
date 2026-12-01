Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147038;
	b=soyq0wf5xfXtAzlnBiUHJNi3o3JwjDCik6PqDnf3TbdBmR3P49YjZGbUmWu6CDZGla4I
	 SAIoun4b1iqkmWs1YKpViXKgO1qWsopFLGFVJlYYQqGVQlNVfsRO5Uj71lM9SOZw201fO
	 eezoi8FmpHWGSu9EhWVd+6KIPIEDwfFz+NK7gVSA20qmXF+NtzK1lVic8UPYvckWm0YUc
	 wN54CYFmNSf9ZhcqCusnFWkRbowZvVmtVyCW9h8cNuw8feFs12j0fARNyoyCX3ABNqLn3
	 x2kKORiTHTozd7Y3HNuaRzR2ReF2/YkuQQD1S4jMYKUqHohgIWtgHpUIweeWVVhrOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q/2pQoeSXIThvDPDH+yH5+zdtb7GUfIhyna4xnXmd6Y=;
	b=F+ihr4aiBpQbFGKYeFj0dK1HPEGl9f9+RrsHEV81xggLl9rFSs7s1mlbsuqUwgB7nvWC
	 +aXi94l7TbSC3bNnWwLPmefGL1wJFc8qpD/j7jM9o+rZVsVkXoiSLoI2ntg222+8qN6YH
	 alRscvXiGXgqOXGpIzSXNYYFz0CK0Cq5gy7LYHDcyScm0EO9lZZJHzYBIAo9CdT7Wo+sy
	 FlUaty9co5HgiEXEaAnP82uFlkpW1BwLnJltH3IvtWU90Jpb/ZoSQcFfNFjfMeL2hjepr
	 4oBEmQ0PbOFIjF6cnRyI3VkSFMNAhNfi7/R6ap42JYCRbeE/g2RH8cX6wcLy1KTfsRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=aVs9g6Ok;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC24606A689
	for <nvdimm@lists.linux.dev>; Tue,  1 Dec 2026 17:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC24606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=aVs9g6Ok
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949dcf80821so842194785a.0
        for <nvdimm@lists.linux.dev>; Tue, 01 Dec 2026 09:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796147037; x=1796751837; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/2pQoeSXIThvDPDH+yH5+zdtb7GUfIhyna4xnXmd6Y=;
        b=aVs9g6OkkSeL4S1OhPdcOHTIeKVymfXBW98J7oWmlfW0+FD1T75usfLBkesPKKfhc+
         ArSVEhg5L6QC+YvnIFSFZ739XqhYCVb6lTyFYhcTS2TW8pfb2yvIluOOXZT116Mz+3hg
         j8hVk3tuU1aM7CxBMHWfQ0au7D+GoBExiNTizsSqCDib6ddVHU84rgxuKwhImUE/I3I4
         3IE1cZ0JwlQEmDFRm89xDcaQSs/Fy8F08b85GZOvdRlODT1NkfXnACFkeYHKNmklDnST
         y5/gkRuUQCPpO3gxF7kYA5H2VmZGgmjx19AQ8MrHULIdEhmswHoYVHs2rnpBWdT7bl1S
         EdAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147037; x=1796751837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/2pQoeSXIThvDPDH+yH5+zdtb7GUfIhyna4xnXmd6Y=;
        b=PIfOPblRmgNouS2TNzvpnDwFmBlZweMuPwjnO/d0aefRdsNQa5zrKYbR/4nR6atFkM
         cS/tUPl2806Xjb6gSx46OP3I066fwI/+3NKBvRpUngQLiVZTyifNmVqnrS6N5uL/m6ih
         Pq9SOdB3MENy7PvJxZgj2gahP71EWUXCV1vtkqFVc/PDpf41dRVNNtLMd0yZgTmoPJzj
         tdVig433vL0G4AHVcioZo3GU+xjIKjLnpZKlojVKpH8bq/0U7PEBsE5RKe3bUurv46BS
         fCtv29rj9oHrgnjD4xBHsNC8jXSzySAbSVyLIbA0+ot3mKD4weQfA241WEuFcbpf6K43
         ZvRg==
X-Forwarded-Encrypted: i=1; AL+hErFgHXY22S/HlXFuHb7p1BwTVJIRd++0tjz8BUGm/Cc3xfI7rq1GW6wGPdFqtiC/uM37jUSsdOw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/NQcGgOYXDQhuUxdqkEvNAqnA/UBFACPWJHu6e6dKgAO1CDWHc
	A2jMCh7mqu7BHCz+UUFQCC62uEv47pll0K/FGI3pG6xY9B6sM/Gd4pwYuDSAyrt5uDQ=
X-Gm-Gg: AZFdTZdQK4C7fdS/9LzoVzLczKdqx0Kajwsvta08AkrOq7LmOUmFCY9URAwPCq4wqR0
	rUNkAURGBn3MumHgk+jOdlj3Xa7tOcq7bpFCwVcwiM3YQc3kuWRed4RkUW1IUAoUE49tTm9yYil
	+b7vKPKQc5hz7Y0ZAQ6h2T5LXLXiZIEIFFFwMfR9nzAgPXsY2XEqZ3Ex19ek9BlebZ3QW0/QBwD
	zGsvVgRFLsAsz+f9/WANjtgaFdmnexng/cpRGzfx6k21linX1vULssM2PwEx0wdVhCGX8N4Gyb5
	MorP/v+IXCzQIyQsNR+q3Zz0IDNhAmx98eCT9i41WZisxP0ZgWk6NXun3+L/FosobUk45Qqe97h
	6As5lbnHC37VW8a3NvdmC7lZiIzW9zOlNFZpgeTufyWy5yuv4wMDeMq1jeH/YRI6O9SJ0a2LXKB
	HaAtMzQx7qtTthrKHea/RsHpqR9J8VKqb9Al5pzjhrC1UlDgWVtSU0QeYd4HaqWQycqugTTtxf1
	Msdn+MCDavkp7gZXZv0HWlAGr2dj4+9LXQAfo484424yDdi2+xjhv2x3lc3/DWbdWRC7nZnG5Es
	qgwefDmynbE0d0nDYdGiWU1cPoQhMCyG6a8z9YjvWooBDAORW3/M6gjl3gOs/tFsrCq8FG4H1G6
	njU/hu7DE+Ageku/RoA==
X-Received: by 2002:a05:620a:460d:b0:93f:4d4e:ff6b with SMTP id af79cd13be357-949ba81a543mr6791660585a.12.1796147036948;
        Tue, 01 Dec 2026 09:43:56 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a017cfb46sm1840863585a.28.2026.12.01.09.43.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:43:56 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: djbw@kernel.org,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] fsdax: check the mapped length for all dax_iomap_direct_access() callers
Date: Tue,  1 Dec 2026 17:43:23 +0000
Message-ID: <20261201174324.5991-2-amit@modal.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201174324.5991-1-amit@modal.com>
References: <20261201174324.5991-1-amit@modal.com>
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

dax_direct_access() may map fewer pages than asked for, e.g. when a
device-mapper target ends the range early. dax_iomap_direct_access()
checks the length only for callers that also ask for a pfn, so the
dax_iomap_copy_around(), dax_unshare_iter(), and
dax_range_compare_iter() methods may use memory outside the device's
returned range. Additionally, dax_iomap_iter() passes
dax_iomap_copy_around() the remaining length of the write instead of the
length the device mapped.

Thus, unshare, dedupe, and copy-on-write writes which cross these
boundaries can read/write to out-of-range data and corrupt it.

Check the length in dax_iomap_direct_access() for every caller, and
limit the length that dax_iomap_iter() passes to dax_iomap_copy_around()
to the mapped range, so that these out-of-range operations fail with an
error instead.

Authored with the use of an AI coding assistant (Claude Opus 5.5).

Fixes: e28cd3e50f30 ("fsdax: output address in dax_iomap_pfn() and rename it")
Fixes: ff17b8df224b ("fsdax: introduce dax_iomap_cow_copy()")
Cc: stable@vger.kernel.org
Signed-off-by: Amit Prasad <amit@modal.com>
---
 fs/dax.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..0bb029e6a1eb 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1281,11 +1281,13 @@ static int dax_iomap_direct_access(const struct iomap *iomap, loff_t pos,
 		rc = length;
 		goto out;
 	}
-	if (!pfnp)
-		goto out_check_addr;
 	rc = -EINVAL;
 	if (PFN_PHYS(length) < size)
 		goto out;
+	if (!pfnp) {
+		rc = 0;
+		goto out_check_addr;
+	}
 	if (*pfnp & (PHYS_PFN(size)-1))
 		goto out;
 
@@ -1688,18 +1690,19 @@ static int dax_iomap_iter(struct iomap_iter *iomi, struct iov_iter *iter)
 			break;
 		}
 
+		map_len = PFN_PHYS(map_len);
+		map_len -= offset;
+		if (map_len > end - pos)
+			map_len = end - pos;
+
 		if (cow) {
-			ret = dax_iomap_copy_around(pos, length, PAGE_SIZE,
+			ret = dax_iomap_copy_around(pos, map_len, PAGE_SIZE,
 						    srcmap, kaddr);
 			if (ret)
 				break;
 		}
 
-		map_len = PFN_PHYS(map_len);
 		kaddr += offset;
-		map_len -= offset;
-		if (map_len > end - pos)
-			map_len = end - pos;
 
 		if (recovery)
 			xfer = dax_recovery_write(dax_dev, pgoff, kaddr,
-- 
2.54.0

