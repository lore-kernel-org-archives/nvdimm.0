Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796784659;
	b=I+1/rGgoHGjR+XBP53T34Lulm/OoWO4GgbMaHleMMwg429D9C4JgGgPm8Qo3oBtc5E/i
	 KtaLSBYf83a5aqI0uSy3Y3/SaIAgLOnffWM8YcfsytsIMiTtXWrBk0ZCIzMxkjcaYyd+s
	 3ksk6d2e+5j9EHLBfTdhQ5dEwQnjLUBcifJ/DDzGqTqJyIzArsWW0Is/ItG9BfynTqJ/J
	 SLqD4+SdOjYxPkXqDg1RLAAmJga6HQbApqIK48zjrCBO0VSodJIBq939LMzS9obw1ug0K
	 twErEsr0Q5WWwEHxKlKsMRHdKSRODf3EDy7l4xTEkjFZT1+aecNz8hoiM4J4InE2f/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784659;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bUCKYc6NY7NoXgWs0bRT+3qtRL9l9OjZC/+Qy7o+Pmo=;
	b=1eZQpyCObXYOZNqXBqyQolwyq4I/aTM2LKqU0sTQEdywX8VQ8UpqEIyzasvsQ052kpdn
	 YTYpUtOvvNdtgKmPcKfuXKKjuOYbfTPjTyFiay/7L8tW9aOXuMvTFMzEdUYieSEiAiA0E
	 Yaf1JuetbiKjd+F4TgrlBD/NHa5jb3XXwu2d5upTJEE1H2r7b45zMn7qDtA1h91jDu5Y9
	 evwMog3/O4O7EQ9t13Q8BvLHv4lwJBf7K3zPKbV8X7WbVD98uE9RacdRHtPt330boteaj
	 d9QwfnYU81pR5qdmz2UiA7bjYe4WsT/SSaVWRiBrX8zUDTPGxGDwtUbvKyE1n0kmb/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdWreXzc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F10B606A31D;
	Wed,  9 Dec 2026 02:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdWreXzc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796784658;
	b=TWItdCHGLwkoRJI7edCMP06Xbfzy1Oe4IlFWBTbP6MVrt2FVoO4p9K9hcqObRUYyx/l+
	 lHvoaeQUm/YUUByd4uJRH5vqU0Mm1BInsiW0M5sKlCRBvD42rpB2Qx4cKdFnKt4XAayXK
	 3KUiacBcXns4KE1kPQTlLlyU/mR7hpBZFz9hGizhWSbTKrcVqQ8Hc5OxT8lss6GP6bTyj
	 xaUu3LUo402i3q2lPS/0lPdFvSVvMJNniGNOuNWtbqi65BDnADaowimWSah7QTFLnO4kN
	 B8zd4UEf/DqcckcGG2FBUWyBUld/Xhnq6saYC0eUvIUAmxIV5KFQUJ/dmItvKihLmxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796784658;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bUCKYc6NY7NoXgWs0bRT+3qtRL9l9OjZC/+Qy7o+Pmo=;
	b=LA8xypgmAUsGoFpmaoArMmPJd5xRM4YsOd4pddKCcXdVcQ9O3bo5c9VQm5guzxBoPUME
	 JxX8o4+GImoYvKCrEvt1QfoyEWo/Nvg24puvRniBOtV6D5otMjdWnihIyiLgvuY1sS1dx
	 jFoFKqiAm43oS/Pd9GFz8HuXXANN+RTOFxs3X9Cqs144DcVrF4pzYy42udrWyumqLeBte
	 PYvioMWr84kr7PnCcHm+2vJcVhRqsLizIcvSsG/StXHBxaPzSWC1LMocKaHRUZUkIH8ds
	 TJOu1kYbqhVkXVywrNzk3A8GzluoyFXqXa5HJb8wuTuK0TDIMhycdcIjnEsB/2YTdDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6BC81F00936;
	Wed,  9 Dec 2026 02:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784658;
	bh=bUCKYc6NY7NoXgWs0bRT+3qtRL9l9OjZC/+Qy7o+Pmo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NdWreXzcyY9udXm/ZDbziBlb5DLd3DStrHtsaLT0gxSX2oh11aW6CP8afl/3glQd1
	 sKnVNDv3V5R60LGOK5mfXCCIHE3OxKSJwO9Zbhntb/M88UWmnO83e/9RhtPemoocBE
	 Z3+XxVB8zzxi7TKEytc77aRrpMZ75s2iXqV1qdtocFe4vuIz/6J6IZ2lXz1n2FnY41
	 96E8ebq0IBaGLZcvsYOxs441Qr6MuNOqXxk1owMzaVIgjfrWelED9OYyGF01SIYweg
	 bWhTVKmi3EZP3OQLdkBnLivcRo4gYqncd2a5Fh4ABiJqjD6AHXrQaOGkbiIALiUo/k
	 jI6F3pmuMuBcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 451A8516C2;
	Wed,  9 Dec 2026 02:50:57 +0000 (UTC)
From: Junho Cha via B4 Relay <devnull+junho.cha.xcena.com@kernel.org>
Date: Wed, 09 Dec 2026 11:50:55 +0900
Subject: [PATCH] dax/device: Fail open of a disabled device
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-junhomax-fix-dax-open-disabled-device-v1-1-e00f57ea93b7@xcena.com>
X-B4-Tracking: v=1; b=H4sIAA7CGGsC/yWNwQ6CMBBEf4Xs2Y1Qo6C/Yjxs2wWWSEu6YEgI/
 27R0+RNJm82UE7CCo9ig8QfUYkhQ3UqwPUUOkbxmcGU5laZ8o7DEvo40oqtrOhzxokDelGyb/b
 os8Mx1nXZVNdLa6luILumxHn/+3m+/qyLHdjNh/xYWFJGmyi4/qhikk7CeSSdOcG+fwFs00c4q
 QAAAA==
X-Change-ID: 20261209-junhomax-fix-dax-open-disabled-device-7708153fba78
To: Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
 stable@vger.kernel.org, Junho Cha <junho.cha@xcena.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796784656; l=1661;
 i=junho.cha@xcena.com; s=20261113; h=from:subject:message-id;
 bh=IXGeCWQCikw4YZwFYL+jMAxjsWROOxxK4z4bFzfJbj4=;
 b=Xmu05akSZvWAcp0z+UeRSFHeWmOir5Yf+YUK0cWLO4C5DocufZkQTxUeCimXwRhLr9bNvzccc
 6Ay6G4XOAlbC3BFfegFLgwSVZLtvuqvOjZJSt807mERDBN9EJmb/b+S
X-Developer-Key: i=junho.cha@xcena.com; a=ed25519;
 pk=OkFm4PnuJSze1AVqDdvnpHO7nnDQIheH2qYwg2a6Dyc=
X-Endpoint-Received: by B4 Relay for junho.cha@xcena.com/20261113 with
 auth_id=1507
X-Original-From: Junho Cha <junho.cha@xcena.com>
Reply-To: junho.cha@xcena.com
Content-Transfer-Encoding: 7bit

From: Junho Cha <junho.cha@xcena.com>

Mapping a device-dax file opened after the device is disabled can
cause a NULL pointer dereference in __check_vma(). An existing open
keeps the cdev reachable, allowing dax_open() to succeed with NULL
private data from dax_get_private().

Return -ENXIO from dax_open() when dax_get_private() returns NULL.

Tested with cxl_test and dax0.0 held open across "daxctl
disable-device dax0.0". Before this change, a new open succeeded but
mmap() oopsed. With it, open fails with -ENXIO. Opening and mapping
an enabled device still work.

Fixes: 9567da0b408a ("device-dax: Introduce bus + driver model")
Cc: stable@vger.kernel.org
Signed-off-by: Junho Cha <junho.cha@xcena.com>
---
Also tested on CXL Type 3 hardware with a v7.0-based distro kernel
(open only). With a holder across disable, the new open succeeded
with the stock module and failed with -ENXIO with this change.
---
 drivers/dax/device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f4886fbaa..e5e3cd30362f 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -336,6 +336,9 @@ static int dax_open(struct inode *inode, struct file *filp)
 	struct inode *__dax_inode = dax_inode(dax_dev);
 	struct dev_dax *dev_dax = dax_get_private(dax_dev);
 
+	if (!dev_dax)
+		return -ENXIO;
+
 	dev_dbg(&dev_dax->dev, "trace\n");
 	inode->i_mapping = __dax_inode->i_mapping;
 	inode->i_mapping->host = __dax_inode;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261209-junhomax-fix-dax-open-disabled-device-7708153fba78

Best regards,
--  
Junho Cha <junho.cha@xcena.com>


