Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995009;
	b=23LCufC4wZkkeUysPImV+HcWi7HcWA5TIL8+LIaJ0FF5nHpHOOAUCUsDCRLwX152v+MR
	 QjjalnwzXGv5geHKFjg4bhZk0biL9qpSAvU9LMFSedk5x0pUaszljCeZkZ6+ig/D1uB7v
	 s4qPocSZWhsFMJLwvYQda4k9iBH5st0+luV8IYLAy6UyZPgab3HUW5sLVxF/iwr7tfDbq
	 1xfVup4UXMKxmnOfKnuIttwFaplDAGBLVz3iQWOw/FVS/tmZOlzzS8Vh6T8c4dNd2D/o1
	 snRkTzXKrKjLoP7wdJrkUfrT7nCW/Y6iGu8H/TJGe5Q4gDU+M41lKaFfiiryykRlsmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fn6iXz/JLMF3su+DuDrEnEo03mWHlFPwOB9QxK4ibp0=;
	b=p990LARE1w9geL2kT9Sm86d+gflzAJxAq2Qk9m1H4P1tzHUnOOZjYZ9cCo0bIvFK5ms3
	 4jO6ny2Xehqnrzx37r0n4Hg6NzM1h15qjqyS4o8WgYWCVbLdBRuPCIBLV3z4BNJ1xGbNZ
	 bkfEff5pzYfWJUzW8ktIZNksUylOGe5Hsgsq8aMCEC16ec8D15wfVkZRTFb3K5Lo1fbAD
	 MePRRLSyb1/ufzUlYdYXHr/11StXJrTzBgR+T+0yId/d/6m+uobxVmmR/elM2u6OyuaWD
	 82PxHUP/sHkFuvo5V5Vr+aca8y4GXxu0fgFedV45K8zZxsHauD/BESOoO9C49Nh0VeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Nl1CfZXh;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3BD606A331
	for <nvdimm@lists.linux.dev>; Sun, 29 Nov 2026 23:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3BD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Nl1CfZXh
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jd3KX1qq6z1XM311;
	Sun, 29 Nov 2026 23:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1795995006; x=1798587007; bh=fn6iXz/JLMF3su+DuDrEnEo03mWHlFPwOB9
	QxK4ibp0=; b=Nl1CfZXhWsXAUP53gDlCOODPkWjvRkA8mtDqj9+JCpT2AXKI7k2
	Wv1sHC4czUCGFNCY20/qQqYyDWsDvCi2eqDoXUbvviHaz/eLkPfxHvnESLXhK8Bz
	goDCVBUwRbozNxZi+SAT7gKsAgGTV1D9SWjHyG27pj1r9W0OGWb7SvpLGizuV28F
	3QA7S1pWp7wZIO7odi1UuMDHY1Suo+n88LkPsO2y+K2XZDC2k1UiuQajGvbEhgYC
	45Wu2LeW3U1ZlltYBSmxc8grMa+trTU3z/Wrbt2hEENRqRaE5RiYsLav4v9iv751
	qNjGAhcip5USLCQbJUiodshCcil7KKtNOwQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 2NKJ5KN_pASF; Sun, 29 Nov 2026 23:30:06 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jd3KV0q9Wz1XM5kD;
	Sun, 29 Nov 2026 23:30:06 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>
Cc: nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bart Van Assche <bvanassche@acm.org>,
	Dan Williams <dan.j.williams@intel.com>
Subject: [PATCH] dax/bus: Fix size_store() error path locking
Date: Sun, 29 Nov 2026 15:29:57 -0800
Message-ID: <1c8cdb292623bfb846b1b8c7256a1002f7eedd6b.1795994997.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

If down_write_killable(&dax_dev_rwsem) fails, size_store() jumps to the
err_dev label and calls up_write(&dax_dev_rwsem) on a rwsem it does not
hold. Jump to err_region instead such that only dax_region_rwsem is
released on that error path. This locking bug was detected by the Clang
thread-safety analyzer.

Cc: Dan Williams <dan.j.williams@intel.com>
Cc: Vishal Verma <vishal.l.verma@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>
Cc: Alison Schofield <alison.schofield@intel.com>
Cc: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org
Fixes: c05ae9d85b47 ("dax/bus.c: replace driver-core lock usage by a loca=
l rwsem")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/dax/bus.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index e40c25401cf0..fc83be5d6663 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1129,11 +1129,10 @@ static ssize_t size_store(struct device *dev, str=
uct device_attribute *attr,
 	}
 	rc =3D down_write_killable(&dax_dev_rwsem);
 	if (rc)
-		goto err_dev;
+		goto err_region;
=20
 	rc =3D dev_dax_resize(dax_region, dev_dax, val);
=20
-err_dev:
 	up_write(&dax_dev_rwsem);
 err_region:
 	up_write(&dax_region_rwsem);
