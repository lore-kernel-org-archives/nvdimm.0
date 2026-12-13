Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174453;
	b=jguKmYBZYJlT2LDZTQP7clq9HZmBvueq1xQ4RP7vtd2CvtMjqA2ZMyOlYbDDFnoXkMKW
	 KKtddokZwNDvxRNPjHen5xgaxku6vASlWvIN3B423uOagbs9VaZuESXu6UhgKRzXGvx5f
	 Nz5dzh1wC3a1QyAmCmWtsly0GZIXi6y20OM4FqfcVAectY18WPUlgzB9O9vtKCCOOtep5
	 NkZwrBdOLWAJo8GjAA1Ih+oaAZOYWUnXArPcuUVSzq1tcyGTO9MSI89emOnVqCVanXMAE
	 dXf8V7WtaYaFtjViUlDhtmF2iWqDshHOY4VpZ9vBVMPcgOwjf0lz6iyaEd4c4p94yIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
	b=DZJ0BrHcOK6xdqEyxX6F7eQek6qtiC57dzNU3Pm1R62TTB4GQfLLGW4PE6mEjrTCLUqT
	 zOnQAxgghjmtbyzZ86djfUotir+I+HqFBaqoa1nNON7pCJeZOzmaf5ztfZbtXCHUDQZo2
	 daIUrTIQxiZaLzUuWYkn0dBAh1RKm8ghpOkcFOe0k9WZfPN1tAsXyKJuh9rIuCD6N5LVr
	 e+YAkZabIlGqUZgHPlwiWTz4bkJruZ8gzv4ml6CjQjSjRisDsR/6xObD+/YmQLr85yYP4
	 vc6csegDEFS6yWb8pnnALImpF6UOSD/6z+fw5m8nK+qrENkjSwwsZLgHipvqhWFx3MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtO6XSAh;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB02606A327
	for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB02606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtO6XSAh
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so3462648eec.1
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 07:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174452; x=1797779252; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
        b=gtO6XSAhU471hvnNt3sJKhtVMU8+Dufly0GXWrLTOhYyIFF51Sgx03Iw1sHGZNFYLA
         59f2Jc3roIzB4mCsCwrv693YTX7MfryHaQuA5tHMdHMEnC3abIKk8H2YXLAw7JhBM6Ri
         HY7Bh2MV/3IT2JxXOQ8/rXNq8dQH91lF2K1i+fYYmATTO94Wya6hzJzAoAT3+WUk1Aml
         4g/8eNtqyZkosQnu0RYwz/yema4X09KsG86DpvzR0yd75BAhMUXcbt1Q2lSwnlBZ6Z5Y
         Hs9Wj/GAGZ5MgC3jQqLMYBVntUdf9M3Mt8hpiyX9QAWDouJmdi80cFueRubly3utt6Yf
         Bt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174452; x=1797779252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
        b=DwT/trMtzsPNw3RXWk5hDTU6ZZtp9Hr1yCr7VLbQX2c8QqVTMnAYmEAd/eGWVyLTU4
         MYIZzWOBwPd3LiWvZ/ejGIU9kJ7hTqbs5XRfSn2fFfRr0Xsu1u+VbYvKEtlu/LmLkgdg
         JKWzqzVPJfl3negZOmUPxidP71VBvMDoF0eDbikYqDvUg3jZTmfsWRhT30nGY8FobNE0
         KMhoE4oVpYlVM1fpNT4SqMEo6XuaOaaJ6JYn9PjQewA4X/CM1NSvLFGYZ0kWqpX9sr/r
         JnDEUv8Ys5rvwESdoZobvbKSzrb8TRbkhZGqcSa+kvzX1fzUYeTtcFua2Z2YeHRHvrDy
         Zlpg==
X-Gm-Message-State: AB4q+uGJjgDXA5gU/Da83I8zrO6YGsC2IlTeu5O1sWRqhdhS72F/CVbs
	5izurCqgMiSbHWT/4eV7oroplnnefW5WWmvzhfJODGe5Uh1sKwLsn1k3gW59Ng==
X-Gm-Gg: AZFdTZcJkLYwbLuqowFuFjnFhm64HwInELeGsXlIp4g+/dom/VpizjBSpTXzqt1t+rl
	YQFdF3AY06oMmDuliwHYemAoDNw3ZEjjj0/jZVlgk5QmEVosGEESOsT3PQWTWjyg4pjDHT5zRh3
	rUKSlZBqGFup5XxEJ2zFl3cKSjz3ZD7h6CdbPO+qFwat8dvw0QWaFrgVtGC2h6FeRb0rkVrEtjW
	D25KeS8HM0Z6Z1yn976Vpu8DLW2bGtZxtTAo98ZAz3CfSxJCI9iXsFbrJ2BHDFXP2bdyH24mANA
	cc9n+S/Mw5tZ2r86CEme4HblpWPnAaz5PrgsKMFuPGrdxwU36ZidguPwgyYDOQv4Vx6QZFJ9xDy
	y+f1LsLVDcISu5m7Wg4CJ+hYXOyIXwGk8GxSdLjwlVpzb9q8IpPfrKPW3TOBSZGAvCcyxZciwZx
	YPxrtXqAJKah0h7x2/f3ShiLTAVvyBqZrsZnCif/LKIkmDX8m6fF3YHy5N6H6VFWPa4AMbwEJsT
	4jaTNpz/F5fueLAB9EUg1J0tBek8m49yZCjJvT6z+gWnQhYiojpGXQQZL28oragDtiJZCaKDRxD
	YVD/AMycDVyGdZN8T/YOkewlaWx7Wmq8CQ==
X-Received: by 2002:a05:7301:688a:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389f642580bmr6021028eec.33.1797174451666;
        Sun, 13 Dec 2026 07:07:31 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:31 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 1/3] dax/bus: Fix dev_dax range leak when device_add fails
Date: Sun, 13 Dec 2026 20:37:15 +0530
Message-Id: <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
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

When device_add fails, we never release the ranges which are allocated
by alloc_dev_dax_range(). dev_dax_release() frees the id, the pgmap and
dev_dax, but not the ranges.

So let's explicitly call free_dev_dax_ranges() when device_add() fails.

Fixes: 6268d7da4d19 ("device-dax: Fix range release")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index b809e1a264af..83442430dc01 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1536,6 +1536,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	rc = device_add(dev);
 	if (rc) {
 		kill_dev_dax(dev_dax);
+		free_dev_dax_ranges(dev_dax);
 		put_device(dev);
 		return ERR_PTR(rc);
 	}
-- 
2.39.5

