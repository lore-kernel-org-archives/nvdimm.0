Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174462;
	b=NGxwZW4GaVhs5Qwkwv/Np4K3xChNM1p5mv1NYPg/ZRSsJ2+mhVNKjHBzXEwDltWlCR2i
	 KrzEOHX55+qxoMxhfTjJmPaZhqC1Lf2Ax0hdCDSeRBxtMHjAQrO2n4fF2HEK7i1EWH0mJ
	 fU2/H5ksXGoDStnlQ54FpncUjN1z+FB8maR6YnDKpbIXNhHmDTjI7W/aEmKrnSyA5FfuR
	 m2OHIu/mLHWXHa18pnatgwNwuilFwm4/00aNjAU+imsKamc7u3N47EqUwM37nolIth5qA
	 BZfJlgTrZ43Enqe9mh6iuaJyDPRSTYtQ187KqzFX/SGKFLDxNi42/ZG5EiHQ45Lo9YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
	b=NLe/wooQShsNr78UlpG69GotxFI66QnBzC1SUA492kGu9pgL/DnQo+qlNjA8+lCYusaD
	 BsmOHJLEBfh5D4lm7umq9dJDgsseqNcUBA8pN/j2omTfro8w6DBWhwjwB6r/QSqN/Zvob
	 faNvxNMnn2FqfUEXRhIJNiotAG8X99/xfDXcK1QyV8VW/UY3dZEAq6ic6fmQDWQAWCdZZ
	 P7SkEa7lt4by1pc6xMVvReE5xhw73pXBswMQ56HwwNsSFd8zHBbPQxAe8G/snHsat/9VT
	 pV4UXnlmNt9bPx7PaDIqx1UNqrdkDOHZKF6UjA+XWAB8q41TAtZuJlCJ+07DOjLyS9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLNzdd2E;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF35606A334
	for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 15:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF35606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLNzdd2E
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso40323eec.1
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 07:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174461; x=1797779261; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
        b=FLNzdd2Ev3IZTkKwNMi2QiZUMfyi+VG219CmRcTrryW+GijJliEWO0ZEse7+8HvnO+
         sG+HpJ0VrNnQoAoyqX1J0mQbLc/VR0oCF8JDibBb2KMDLCGnhR4GWYu6+u7k/K31Jimz
         PgGG3IEwvjkyL81PSPI3pzyP/2TK/Llrwo7ngynce+7MY0PGzmrwAja+64q+02EJ4tmO
         z8Mt30bPt1PwWzirnUt/jkPkM+ASq/oFMTOcgf8hByOd+Au7CuzRExQ+intmVTzTAKF4
         n8ZMEFd0zUxl6WzzeIVtmvlI667ZXmYY46JX/uSic6qLerqlJv7d6ZWOvczWAaqE33IZ
         34sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174461; x=1797779261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
        b=1bmdaFA7JrNxIKWufpG22ETHbkzY/qn8pv50a/RQZtvtZlgHREUouP/6ZE6bGmziUX
         RYTDTIt19bmXRW8RxS/c/QZ9wHRixOHCnyfcDtYZlTAj6ZflyF/pso0vWFupz5mcP30G
         pz9KevnZaoNZ6r6TL1una1Fp3OAtpWkmz3zS3iNei+NNf3pBixgvkFrFRx7EM3TTNwhU
         dr2mAkEBUJNyojOJ9BT1Zn02Xy0CQRjkzYG9J5Uaj6ciyanynMX6LiZPwEZ+QUB1r5IO
         ahPBYxSHbVs0iCDBkU/F8PcgBOLtHso2ww7TmZrAD/Y9LvaVF5l2Pbw2Z0RF4/JAh8fW
         RFKA==
X-Gm-Message-State: AB4q+uFHnU3LMvjvWn/LeHk/2cKfo25RXE7srowuBQu/ny0HijSCOXkT
	hm3TVyLPc3p/s/vvkQNRlAcS638j+XuZVtQyuRTNAt1SPzCmBQpMaZIrcQggXw==
X-Gm-Gg: AZFdTZeeKru7pBQ8WJPVchuG//Um1HiYL3KJPVpHL5s+kk0Oo4jgASRXeJ74l8xbxKu
	ssX3uFweW9GWX6BRhkwciezsQVzLXI2a6szl5C6M2cJbbCwdQzNCodEm1EIIUzCoqJRx1+aoqZ5
	TYqAPBX18LPqrVBwGem6Uun5ntWIUwnSxAaYCi8iHZ4gymJBZcijqhDnfIuHk+g8HiLCZFqk6E+
	Oh62ba0bokqweLrKLutS2TZP5IzzHAIIVS3VlBXmvK7Th4dOeNWSFGGxroq3xaC2X+N2PKsl5T/
	YyMQv6TRkOb2yXv/SL3uCGbwV/8ezDWZmUPEa1aO1pstI+gRnBM+/fgRTZHugwxhzJAq5IvAftB
	aUUkcO2SD+4Yot0FGXjg+57w/12GlaDUHuGxvN3BEbDMDYBq6injMxWj5DsWXjEN8VmeSV/0NKY
	DqnjkpF0zX7Fs6JvhHNRlaZs4w9CCSiUasgspYKdh0UtYxixYLFUSSSdoRA2hurWfdnbcxkIdJL
	PumbNnDLZK3XwzK7W2uG17D5mWPn5+GIqF5qNRpn32Ml+sHjJACCeM7Xe4Eq7S0pBncG1MyD9J6
	AaUXA9q//76QKbbpdT7kjYAqi7io5Xz/RiY=
X-Received: by 2002:a05:7300:2145:b0:388:1c1c:1daa with SMTP id 5a478bee46e88-389fc98da4dmr4930799eec.35.1797174460789;
        Sun, 13 Dec 2026 07:07:40 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:40 -0800 (PST)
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
Subject: [PATCH 3/3] dax/bus: fix self-deadlock when devm_add_action_or_reset() fails
Date: Sun, 13 Dec 2026 20:37:17 +0530
Message-Id: <2eb7b4c2051bce0d1e97903eee938e013cbdd4b3.1797170921.git.ritesh.list@gmail.com>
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

__devm_create_dev_dax() runs with dax_region_rwsem held for write and
registers unregister_dev_dax() with devm_add_action_or_reset(). When the
devres allocation fails, devm_add_action_or_reset() calls the action
right away and since commit 6f6544f27e41 ("dax/bus.c: fix locking for
unregister_dax_dev / unregister_dax_mapping paths") unregister_dev_dax()
takes dax_region_rwsem for write unconditionally. The task then waits
for a lock it owns and the bind never returns.

Use devm_add_action() and undo the registration by hand with the lock
held. Basically the same steps as unregister_dev_dax() and the rest like
the ranges and the last reference released by the common error exit.

Fixes: 6f6544f27e41 ("dax/bus.c: fix locking for unregister_dax_dev / unregister_dax_mapping paths")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index 7c750665ae74..be0f2bf23302 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1539,9 +1539,12 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 		goto err_put;
 	}

-	rc = devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, dev);
-	if (rc)
-		return ERR_PTR(rc);
+	rc = devm_add_action(dax_region->dev, unregister_dev_dax, dev);
+	if (rc) {
+		kill_dev_dax(dev_dax);
+		device_del(dev);
+		goto err_put;
+	}

 	/* register mapping device for the initial allocation range */
 	if (dev_dax->nr_range && range_len(&dev_dax->ranges[0].range)) {
--
2.39.5

