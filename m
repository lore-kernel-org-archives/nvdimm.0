Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174448;
	b=Hlv4UZyMn8pHO7dqz35NWbomHSR0XVfz5QJzg7qYyPWCL3TelNN4aunPm5Pzrxi+KimN
	 HbWJYsDPVHRBxOLv7fh2RXBK09TynaHuFRdrJG0Rem9lbdqNrwJGiPg1ZXm8oAE4ou+26
	 YA0Ks6hWBSboUYp9OGp+NcCwTRcCjy461RL5hVsnvNPD9WZFRuNfj8nRBXLu0P6tW/33q
	 veFHtKDsxpKnaJNGdJsJBpAOLSaWsBM6afcFXtaJRN/oHcsQZ50lUjfaMKtHATmbaek+I
	 MIRB+m6ATVtg8q5/HXv1psqazMs/2gkidBwftV2jhYezp1uBuaJUArBd0ln0/ku3dmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
	b=zeuqhLd6Hk/dn+xFrT8oRZaWy2KfuJyvv7FeR2WHKfqQkMXwYN20J2PaUyI9X5XiUGwu
	 S24ZdFKO8F6pFZRwHjLTNHq0zXMGSSdTxbuwH8ZWCqDCo9saLbEDAYotMpLlu60RfEqmx
	 aopXMmvJN9qrt5U5Kt9wSWkKBMkgLfx65PBIUa7OgOHwJC6RktyewT9UKT/i/XACGrgTJ
	 0d0K+emFpqIZnT2w0XsCzEoHl1A0kLJMxc4u8UTYf6AMeeCI3U8D6eIbsdd32s1sMfpJ/
	 kQXqc2SjPQlj7Wu9C+jRamy7sDe5WOwxwuEQWMdC6j/r5LojT7aqmL+Rc3UYf56Zajg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZj7sUMQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCB6606A32E
	for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 15:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BCB6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZj7sUMQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso2776815eec.1
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 07:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174447; x=1797779247; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
        b=FZj7sUMQQTBqcQKI7+6+j/dJjroWZqLDqbPq5qnI0Cl7kEfJDrMEBJyVvP9x0DZsDa
         gev4Zw8L1OErXyYBq+cQroUV0bDVNmplUn9JG1Yo9NB/L6Y01ZtmX3k2RcmRg7wmBT2x
         yxucgQe/q2DfSUQmWii60/5avRbvcFZdwzt0LL7DvjAqEvYVB//osIDEYLkxbK8+QU5j
         0O5WssuHFyN6OQHCXUJLBwu2Uh6cEde9MMoySaGXEgZBmd9D2ZQWKMDhah5AUvXCyyrm
         2aAwThIhk2c/SEtbcUkTKLfSXmB+xps0fhcvFN5AwEbS4sbkY7RxjhGh04O+rfmNrSQD
         FaZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174447; x=1797779247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
        b=it6xaQ8HvcuG/8zFkqBpo26GcI4PyeYpzUv1rjj/pHzj+lAwx+y9LmL0CUM5SwZM9e
         ZTy/85YqAGqrt6rl7eZLl5Eh+9ZQZ2b8Jm2p8Fm0Iq/c7YN6GNQc89HnuBvmoqLU0pRb
         aVJoA3GR8lHTt9geG9PbPWiYJ6aR1Y4zlnnBP2fovWmfnlHBaky8y1sitbG2wAoTMM/U
         iOdoTyo2nT7qWb1R454/4SLel4HCrJe6Oz7JdCdrafW2uUHigDP2oKrElyE570R6wzLP
         zMn58FnAmY4/FMykLrHpxDWeWhlXc7s6qTlIN4w3tvdKa/6D4gy6ceTFzlbW4Z0R7Lws
         /tyQ==
X-Gm-Message-State: AB4q+uFToHmVWJH0XLo+/U+VlTkmtMtS/HBsVBrJFdY/X0QMlIYRNwHW
	i7198aeqv8HDwfqShJvC7dhDIUaEWOrFJVsR0zkcOVmx1FK280h5gGRCvOKavg==
X-Gm-Gg: AZFdTZeEb7ePvrcbBeurWD64wobBYYmqt5j5EzvkJzf6w/nA0vT2fAn4o4gU7yEIBM1
	giwDA1W2Bs4EPlan6V/ze/qNc9ecpSYRCL56jd49zFFrOdF5XMIc4lgaqp4P4TbWAqGfF0VuFka
	02sPZ0FrwbxTe60Q3Uqm2jgqB5dxdZsB41cQMT/CWYtyyu9Hwg9o2Z71u4D05tCLubVuokz7Nvr
	cc7LOTqpyUT8h0M4MReOEGQNL6fHYWZs3NIM9LySZvGjHhj6r2IozzDsOpJj1j2bC5jOL/i5bO9
	oehm5gsyEy9HJSEqTQ0Faafl78JxOSpwFk0C7wf9pW5bJ7FwEmN5uCSCj8KVoxS3x99AarWFrVt
	05Dnt45SypUouH0C8HlYwdIxUpzqhs1y/F6EGFwSzItZbGBQYlBeOHCXaJ34h/KvPIpCJLIh9kZ
	mWlOULIPrBIVv0PvTuRQpXINDEX2cOcQM2mSkG6uku2Q7YEmg4Vbw3LGZSq7TRwlV0hTV5A99Oo
	uydVdRGwr3izOP59SSbYdFx4bDsXCD5f7Bw6ne0mkZrRFVcEzgv1hW+gQZDHQci58uxJeHdwgcx
	NEmyrqE7o5FrebNAGQjBp98fPwkhwQj5WzFo4586kLsNwzKzNsSI8Sg=
X-Received: by 2002:a05:7300:1486:b0:381:761b:f335 with SMTP id 5a478bee46e88-389f4c1b4bamr6581295eec.6.1797174447055;
        Sun, 13 Dec 2026 07:07:27 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:26 -0800 (PST)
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
Subject: [PATCH 0/3] dax/bus: fix error handling in __devm_create_dev_dax()
Date: Sun, 13 Dec 2026 20:37:14 +0530
Message-Id: <cover.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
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

While testing DAX paths on powerpc as part of HVO generalization series [1], we
came across these issues in the error handling path of __devm_create_dev_dax().
These fixes addresses memory leaks in it's error handling path (which are
unrelated to that other HVO series).

[1]: https://lore.kernel.org/linuxppc-dev/qzfluc4f.ritesh.list@gmail.com/

Ritesh Harjani (IBM) (3):
  dax/bus: Fix dev_dax range leak when device_add fails
  dax/bus: fix device name leak in __devm_create_dev_dax() error paths
  dax/bus: fix self-deadlock when devm_add_action_or_reset() fails

 drivers/dax/bus.c | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

--
2.39.5

