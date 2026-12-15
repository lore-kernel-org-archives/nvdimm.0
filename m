Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366375;
	b=ffOcvCX3KPO5dfwDohXYX9PgCxVs/LTqCDKLQE2lKF0uMQ32lE4l1Vktx4q2ONhHGUIi
	 d3EhVA2Z0HH4YaZ0c1D0Qiuqd3N3b4sZxMZPOU+4aBF/6HpW7O5UBxIRplEptj8pGlqCJ
	 /fqKoCRbwYux+R504YdGESpwAeISgyuy/eCIAXsu4GScSH9HEv+JGLuZeEVTGLL6Kb4wJ
	 mZ1+qAkyDVfT9XJ3fcPblkn/xBH4XiuestQ3Xd36stivX434rB1C+s20ggZgQAhMaCqlq
	 2Di++jMn0VmS75HE5vLz/2PkC8RTNQgHNhSVKjrRrcUYj/QFyYajp/Tk3SDI3MAROOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=UG4mqxaEmLbJn321aWuTo0Lr7zmq7YaG8Z6INcPU52w=;
	b=pWjtouZqeA80Gbp6iG5Cx2BfyyG+jC4l8+sZxgM0AX4KVblogp6eqsOCnorZUYJzBWIH
	 1tdK2M1Lu8rpJ8iM3xGPubYK1hTW+wCXctHG9bjOoHaibmOl2F0YLQPai/0x848ovmmoC
	 N5gZV0AnSQ0OFRPB1b0rZ4UGPTpNJndLAFFf1/DXqZXkwOHWIm3k/7Ubpu6+jhCCVu+A5
	 b3xBtkLXVaYgzjH30n1FkrPsOQTfHoAsv2TZRoJEacplvaFGARYiEih6W1NqWFEj7TCDv
	 1aQcTBfTptmYjvMF8SOLZwMWbJLypbJS2/dLK4SGGztBKbZxrGuAUpF38FJy9bd76uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=p5+ZYs8r;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD1F606A321
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 20:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=p5+ZYs8r
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56026665960so14800381cf.2
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 12:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366374; x=1797971174; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG4mqxaEmLbJn321aWuTo0Lr7zmq7YaG8Z6INcPU52w=;
        b=p5+ZYs8r38AqdjifMxivXegXDZ5LhAdOL10+9tHn/BB+kgbvXAZkH5Lv8mwbobrClu
         nLAzrXHZQoXWfdTB6LinjAW1o8n6La4UdGHx325QfPUquU+CGKFZjYpxlXO9r9JAAezN
         FNYE2ZkC7oiiaTMVLr7n28JlEIei+ERpRoMJa8rTK44OrAxtWdfvPzlczEt1JGOI9Jk1
         b+NjeUqNXjIGgeqV/xMHuwIP7KAHdae5aYFAjoo6Vq8NWdNvALlPz8gQCS59D/f+38uu
         W3fAPcz8MOgQx2yq3R8W+744LhFkSgTPe/Ddq5okNgIKevTaY/Lw6ooTZ/4h0BzaZHCq
         osxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366374; x=1797971174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UG4mqxaEmLbJn321aWuTo0Lr7zmq7YaG8Z6INcPU52w=;
        b=YOcA5ZQPXPTdTshZyZaYiCFlpu/LCBqxpJ/Gbr07HhQ3d3Ldoq/hPa4iKC1VdC/Tzo
         Z9rv8W8eqeHV/NzH+R/PLQpRYDdplOhotObeLtXprezIUrCLQkU94nJ4MUuc6CY5gXhH
         ayg48oJQ32K2I+HjvqB7woxmYOrlqZPBrxD1qkyMV53ZZZnb/SAb51RgahlZ4MBFlROs
         6/E6Y3MmR4qwzbGsITKJ4Hx22PRHV7bFkiB+/tUr3kSMhHtmeWfVCRQh4zRv6gM6tmXx
         FKKt5DSrPtpaTYqxpqoFj+qwrumUkJ6pPBBUw8xOc46n0p05fmHPuEBwPu+PSpinIY3/
         sxlA==
X-Gm-Message-State: AB4q+uGL0w4T3fATnQyjvdoJ33tnzFtYQmOSIIGMBewjUzecbuwaWsK/
	8JduLPIa7Q73XgMDEVH6iUDKEaGa0wL6/cyfT6OGhZ/B/h7JvMpkBtRjaIfw5W/BOWB3aFN8s0j
	naUiT
X-Gm-Gg: AZFdTZfHg7336XyawCzKEHLJUVmTNII7br1B6ZXxRY8XkM+vJOjhGSaZjDjAMZnMGin
	csJRQKn5biFMCpS+16AWVWiHgWnWD3iFVOlyAMdJWEwN9cdSZd8os3jQdEVnPctR4tpdKf0m7yk
	TP8I3gLdbSjXwiTuirE8fRrawHi/tj4YDQ1pdj5pfh8s/qSqB5XKqA9NcEDRWaF5P/tottY6E7S
	bA37t/TG4g1JWsPvciunBpIkwgJvP1nnsvQ+o2Jy5GQHFUZOqecxYHZGzYbNoE41KmkejS+yDoX
	WYGR+/h3jOP4a4Lul/NANA3gWuFpA4KwG1+2xpW+6vFinpRHkVhXaSqRYcF0ERwF3mgAR8wnXZw
	SThnkqjgPlLJULF8aJW7mbjsPXEUma8ncCx3eTW01kfC06wAtxbxDhPMBikvPWmcjQCvqHuHG/5
	QTtz/eh7/OONwOBxaTCqi8Yq2Y7XLmUbRHOnC3nFM6ueqQXAPT9BMJmehcGMpmWws0H95A8EeGq
	5xRA3sM+lMJnaRW+hRkWGuPBf7sc4DimqK1Tr68XIAr2gRfRT8AUHdFPGGliYMnm/rtNF7B4O2V
	qKQEvApIv+oQKTcw3GwBXMPL8uYDy+nRfKf9ZW9kA9+Nx6zMn91+Lk7ivUmoon4mr3NBWTvfQmw
	eZWpy6RI=
X-Received: by 2002:a05:622a:1a96:b0:55f:2513:fa33 with SMTP id d75a77b69052e-5603dd9e4bemr9482911cf.42.1797366374019;
        Tue, 15 Dec 2026 12:26:14 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:13 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:50 -0500
Subject: [ndctl PATCH v2 4/7] daxctl: unplug memory atomically when
 reconfiguring to devdax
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-4-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

'reconfigure-device -m devdax' on a system-ram device offlines its
memory (with --force) and then unbinds kmem, whose remove path calls
remove_memory() on each range. If another agent onlines a block between
the offline and the unbind, remove_memory() fails and the range stays
in use until reboot.

When the kernel provides daxX.Y/state, unplug the device before the
unbind: always with --force, and without it only when no block is
online, keeping the refusal to reconfigure a device with online memory.
A block onlined between that check and the unplug is offlined and
removed with the rest rather than left behind. If the unplug fails,
fall back to the per-block path.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/device.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/daxctl/device.c b/daxctl/device.c
index cd26de2..7dcb5e4 100644
--- a/daxctl/device.c
+++ b/daxctl/device.c
@@ -914,6 +914,33 @@ static int reconfig_mode_system_ram(struct daxctl_dev *dev)
 	return dev_online_memory(dev);
 }
 
+/*
+ * Unplug before kmem is unbound so no agent can online a block in between.
+ * Without --force only a fully offline device is unplugged; a block onlined
+ * after that check is offlined by the unplug.
+ */
+static bool try_unplug_memory(struct daxctl_dev *dev,
+		struct daxctl_memory *mem)
+{
+	const char *devname = daxctl_dev_get_devname(dev);
+	enum daxctl_kmem_state state;
+	int rc;
+
+	state = daxctl_dev_get_kmem_state(dev);
+	if (state == DAXCTL_KMEM_UNKNOWN)
+		return false;
+	if (state == DAXCTL_KMEM_UNPLUGGED)
+		return true;
+	if (!param.force && daxctl_memory_is_online(mem) != 0)
+		return false;
+
+	rc = daxctl_dev_set_kmem_state(dev, DAXCTL_KMEM_UNPLUGGED);
+	if (rc < 0 && param.verbose)
+		fprintf(stderr, "%s: unplug failed: %s\n", devname,
+			strerror(-rc));
+	return rc == 0;
+}
+
 static int disable_system_ram_device(struct daxctl_dev *dev)
 {
 	struct daxctl_memory *mem = daxctl_dev_get_memory(dev);
@@ -925,7 +952,7 @@ static int disable_system_ram_device(struct daxctl_dev *dev)
 		return 1;
 	}
 
-	if (param.force) {
+	if (!try_unplug_memory(dev, mem) && param.force) {
 		rc = dev_offline_memory(dev);
 		if (rc < 0)
 			return rc;

-- 
2.56.1

