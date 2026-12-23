Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994565;
	b=vil6yqS1eUe+82+/sTUyOUK28EbsoNZun1lqcJS1P4enMDq9366KNHwONL1ZDw6AvgFy
	 OP6LiLxKwOZLvymgtHMbN4SitcfpN/8V9llBJIGaxslb7oQLyjK3GbcQqgzrO4hvgPzfB
	 lDqFz2mMZHJ1e7lqztwQlezBXGZrpktE/N1Hf3eWHE/pkJ9AqKX1BD2HJwvCakJKxzr4S
	 uAAuWanXFAztwiVF7odEVvtW/7DMK1q5hurVzip68qVbTrRWqz20W7hmUfpJ1gDbK20ln
	 +/D2tsc43Jh2j9iBpX9HdmN9FOsH/c4ZBheM/c6wJP3GXVHOGYM98d6nxKgd04dnzqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994565;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Su1iK70/UoGvm0HxQY6yzxOXNvmqkywu3A1qc1sdXfo=;
	b=dxRbhS66EFetqA1v0HywjTx4Mspd9x8Y/zuSGUhdYre1bpxMQI7LxVdNmcQiVE0QEEvt
	 UwRYw1T8ZZTeJ+94zPPHFBXf7mXwz98zkY/FfqMl3Ln1uX2t/+hXZyyd4kTpJanK1RyH5
	 r874PjdOJdVI3htviW4SMLRIHRTPZEAx5PAlzouJ3et32TID0tKDbZSrBsODFIPbl5CYh
	 q/Sqls9OTwFVkzz1TVArpGKQTxcEewnY3qFNWTc5WjAXSG9x06ZDP2JVgVHkKNfPkF8OE
	 ZZLNXfNLCoTVrxgOuglogvJorBAmw8oMEML5C4XcKPiINmUjTOBW5uM8doxa6rnqzDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WGHtnmMm;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B362C606A338
	for <nvdimm@lists.linux.dev>; Wed, 23 Dec 2026 02:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B362C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WGHtnmMm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=Su1iK70/UoGvm0HxQY6yz
	xOXNvmqkywu3A1qc1sdXfo=; b=WGHtnmMmtFCMCK2BouwQptMsUKHPnfHXhoNYw
	47aXAUljtaPLQz3KkSxP6LLsYAUOqZWNZZFVCkdTBh2QyqaiWLwgCsdw73dqeCjj
	qPS+7OMp3jh83lpLHNB3F96DPKIJzXL3xmmdsMkU8SrQh8XcwcVUTRCYuINnrzcs
	+RE8Us=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAXDBc8OCtrEtGNAA--.57331S2;
	Wed, 23 Dec 2026 10:55:56 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.95])
	by mtasvr (Coremail) with SMTP id _____wB3f18yOCtrTcIfAQ--.3910S3;
	Wed, 23 Dec 2026 10:55:56 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Ira Weiny <iweiny@kernel.org>, Len Brown <lenb@kernel.org>,
 nvdimm@lists.linux.dev, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] acpi/nfit: register shutdown_dimm_notify per DIMM with
 devm_add_action()
Date: Wed, 23 Dec 2026 10:55:41 +0800
Message-ID: <179799454116.30141.9111426677119857050@whu.edu.cn>
In-Reply-To: <179792580793.243262.7865154376873012493@whu.edu.cn>
References: <179792580793.243262.7865154376873012493@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgAXDBc8OCtrEtGNAA--.57331S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWr45Jw48tw18KF4fJr4fZrb_yoWrZw13pF
	W0kas3Krs7Gr4aqa1fWw45GFW5A3s7C3WIvr48u347Zwsruw1DtFn7KFyUGFy5t39Iyayj
	vF1rJa4fCayUArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcIj6xkF7I0En7xvr7
	AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAI
	w28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr
	1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
	14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0x
	ZFpf9x07UzUDXUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYKCGsql+UVtgABsU

acpi_nfit_init() acquires acpi_desc->init_mutex and calls
acpi_nfit_register_dimms(), which registers shutdown_dimm_notify() via
devm_add_action_or_reset().  If devm_add_action_or_reset() fails to
allocate the devres action node, it synchronously invokes
shutdown_dimm_notify(), which calls mutex_lock(&acpi_desc->init_mutex)
and self-deadlocks (and would also call acpi_remove_notify_handler() ->
acpi_os_wait_events_complete() while holding acpi_notify_lock, or even
from kacpi_notify_wq during _FIT notifications).

Convert shutdown_dimm_notify() to operate on a single nfit_mem and
register it via devm_add_action() per newly added DIMM right before
acpi_nfit_add_dimm() (removing the unused devres action via
devm_remove_action() if acpi_nfit_add_dimm() fails before installing a
notify handler).  Because registration happens before
acpi_install_notify_handler() and without a synchronous fallback,
allocation failure cannot deadlock on init_mutex, acpi_notify_lock, or
kacpi_notify_wq.  Registering per nfit_mem after nfit_mem_init() also
guarantees devres LIFO teardown runs each DIMM's shutdown_dimm_notify()
before that nfit_mem is freed, even across subsequent _FIT updates.

Compile-tested only (no ACPI NFIT hardware available).

Fixes: ba9c8dd3c222 ("acpi, nfit: add dimm device notification support")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Changes in v2:
- Convert shutdown_dimm_notify() to a per-DIMM devres action registered
  via devm_add_action() right before acpi_nfit_add_dimm() (and removed
  via devm_remove_action() if acpi_nfit_add_dimm() fails).
- This avoids the LIFO devres UAF against devm-allocated nfit_mem
  entries, avoids skipping registration on subsequent _FIT updates
  after an OOM, and avoids ever invoking acpi_remove_notify_handler()
  synchronously under acpi_notify_lock / kacpi_notify_wq.

 drivers/acpi/nfit/core.c | 40 +++++++++++++++++++++++-----------------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/drivers/acpi/nfit/core.c b/drivers/acpi/nfit/core.c
index 591d26083..7d3f6ec8a 100644
--- a/drivers/acpi/nfit/core.c
+++ b/drivers/acpi/nfit/core.c
@@ -1944,26 +1944,25 @@ static int acpi_nfit_add_dimm(struct acpi_nfit_desc *acpi_desc,
 
 static void shutdown_dimm_notify(void *data)
 {
-	struct acpi_nfit_desc *acpi_desc = data;
-	struct nfit_mem *nfit_mem;
+	struct nfit_mem *nfit_mem = data;
+	struct acpi_nfit_desc *acpi_desc = nfit_mem->acpi_desc;
+	struct acpi_device *adev_dimm;
 
 	mutex_lock(&acpi_desc->init_mutex);
 	/*
 	 * Clear out the nfit_mem->flags_attr and shut down dimm event
 	 * notifications.
 	 */
-	list_for_each_entry(nfit_mem, &acpi_desc->dimms, list) {
-		struct acpi_device *adev_dimm = nfit_mem->adev;
-
-		if (nfit_mem->flags_attr) {
-			sysfs_put(nfit_mem->flags_attr);
-			nfit_mem->flags_attr = NULL;
-		}
-		if (adev_dimm) {
-			acpi_remove_notify_handler(adev_dimm->handle,
-					ACPI_DEVICE_NOTIFY, acpi_nvdimm_notify);
-			dev_set_drvdata(&adev_dimm->dev, NULL);
-		}
+	if (nfit_mem->flags_attr) {
+		sysfs_put(nfit_mem->flags_attr);
+		nfit_mem->flags_attr = NULL;
+	}
+	adev_dimm = nfit_mem->adev;
+	if (adev_dimm) {
+		acpi_remove_notify_handler(adev_dimm->handle,
+					   ACPI_DEVICE_NOTIFY,
+					   acpi_nvdimm_notify);
+		dev_set_drvdata(&adev_dimm->dev, NULL);
 	}
 	mutex_unlock(&acpi_desc->init_mutex);
 }
@@ -2033,9 +2032,17 @@ static int acpi_nfit_register_dimms(struct acpi_nfit_desc *acpi_desc)
 		if (mem_flags & ACPI_NFIT_MEM_NOT_ARMED)
 			set_bit(NDD_UNARMED, &flags);
 
-		rc = acpi_nfit_add_dimm(acpi_desc, nfit_mem, device_handle);
+		rc = devm_add_action(acpi_desc->dev, shutdown_dimm_notify,
+				     nfit_mem);
 		if (rc)
+			return rc;
+
+		rc = acpi_nfit_add_dimm(acpi_desc, nfit_mem, device_handle);
+		if (rc) {
+			devm_remove_action(acpi_desc->dev,
+					   shutdown_dimm_notify, nfit_mem);
 			continue;
+		}
 
 		/*
 		 * TODO: provide translation for non-NVDIMM_FAMILY_INTEL
@@ -2111,8 +2118,7 @@ static int acpi_nfit_register_dimms(struct acpi_nfit_desc *acpi_desc)
 					nvdimm_name(nvdimm));
 	}
 
-	return devm_add_action_or_reset(acpi_desc->dev, shutdown_dimm_notify,
-			acpi_desc);
+	return 0;
 }
 
 /*

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

