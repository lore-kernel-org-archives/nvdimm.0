Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350171;
	b=nM7S1JWvA3da6GFLF2KH92k3stLHVhDuVJGfS7RBUJNfEKuKOKjJDbNxVqc60XUIAcUN
	 YZIZ9Cz6gtHDK02Amu9oKR79VEKlL5Bf4x0IvXuG1QM+91LdEDj6rHsE64j+Em656JxK6
	 GDjGX3i3cpzsx87Y2CSoDb4Z2OnJJfhQ9/L02FlWn15EW5q/Sl5z9NCHY51mvFRpalZgN
	 vFMBlk0B/2HXZCT1W77z9JuPVGnALU+OBc+CHVRd8c5+1lKF5MWgJy9HtQms00ecFoF+B
	 +4qd3oohjmakBuTb9M0EAeQRv/jvX6E4cHyn0V5cSGG7Er2fHDxQ7YHv+BGO92yVlog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350171;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=nwP0Na7op3bfNoJzYsCcii3AJY8NKIMJCtT4NqDFN44=;
	b=tBL+KhcVmBJW3XxUTIB0SFw6Bnmnf330ofzH7/rtsVRGP8jjdiictSlCgsWAho/O0QyU
	 ERWuTZdIQTBTtCWNa1nlEPMYoZdqHvGtLpIo7wRuBX7NFRwsthCW8STOpaqZAggBgxnUh
	 vgmKkYXFj92z+rB94CBWJ7qd387mf4dBV6Sf8vV2o2d9Fj2Vp0tA5HFyLsInO5Zb4G6HG
	 i4oCy7O3HwHh6kcdjxoiYSp4DW8OHYegkDOpJpnwBDgYsfdlqcKkv6e5SZYUkywOz+Doh
	 SH226nmVVlZ5gbdLtA6oonP/VcgevjXZ9qTahwzn8C6qmwwqMruhVYWNxpijkCaA8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KKc4clCG;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B15606A322
	for <nvdimm@lists.linux.dev>; Fri,  4 Dec 2026 02:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B15606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KKc4clCG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=nw
	P0Na7op3bfNoJzYsCcii3AJY8NKIMJCtT4NqDFN44=; b=KKc4clCG6m8EJwkhqW
	VUhcb9/unjTLJZp7DhDgoNWnZp6HXh9G/4BqfncjT4Vz8pbst2YQ43tjPESkasZ0
	I3tRJjPfZwj6g37QNE069HcSBdNPOdZTPrjM8KXNLwV/cEtN/D54Ogf3w76jzr3h
	nDonUcWX8rBWwK12uu3Ntw1kw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXt8rKIBJrzx0cMQ--.14847S2;
	Fri, 04 Dec 2026 10:09:14 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>,
	nvdimm@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] nvdimm: add missing prompt for NVDIMM_KMSAN
Date: Fri,  4 Dec 2026 10:09:11 +0800
Message-ID: <179635015160.74470.1493242467117928008@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wDXt8rKIBJrzx0cMQ--.14847S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw1ruFWruF45Wr43Jw4DCFg_yoW8Xw45pa
	9xta48A3srtF4rK397A3y8W3y5Gas7GFy5GFy5C34UZrn8ZayIvr4Dt342vFyxArn7A34j
	v3yYg34YvayUA37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMSoGrUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gqZYmsSIMpuTwAA3t

NVDIMM_KMSAN has help text asking users to choose whether to allow a
larger struct page reservation, but its boolean has no prompt, default
enabling value or selecting user.

Add a prompt under the existing KMSAN dependency. Keep the default off
and retain the warning about persistent namespace capacity.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: c91d71363084 ("nvdimm: Support sizeof(struct page) > MAX_STRUCT_PAGE_SIZE")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
With real Clang 18 and KMSAN and LIBNVDIMM enabled, Kconfig ignored an
explicit NVDIMM_KMSAN=y before this change and accepted it afterwards.
Without that request the default remained off. This was a configuration
test; no target binary was built.

 drivers/nvdimm/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvdimm/Kconfig b/drivers/nvdimm/Kconfig
index 44ab929a1ad54dcc94b2ee1f0aa45643311440d2..7db8fb321279c81565816226737c6dd93788df20 100644
--- a/drivers/nvdimm/Kconfig
+++ b/drivers/nvdimm/Kconfig
@@ -122,7 +122,7 @@ config NVDIMM_KEYS
 	depends on (LIBNVDIMM=ENCRYPTED_KEYS) || LIBNVDIMM=m
 
 config NVDIMM_KMSAN
-	bool
+	bool "Support KMSAN debug builds with oversized struct page"
 	depends on KMSAN
 	help
 	  KMSAN, and other memory debug facilities, increase the size of

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

