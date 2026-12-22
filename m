Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925817;
	b=F+hyBrsXOEnwmdy5DPx/WQMBUFQK7FJepTQm4k8T8NCFjbHaBjoEf7MD68zqqlQiPky2
	 q73UISbEAcrp6OL+qfgxDCzz3dHQpZFzwEmaFtdbzEkm4UGaGF3L93eZAgqFogj+aYXLY
	 CBN4MopOtndxaDOLvfQlms9DDVqTRBEvNT/OAQnnIWhfw/Iuqt8wSRfwMDb3Ic9RUCnDz
	 EBIUW00eVvWcHrQvTMUXwhm05s6w+W0a88EjmujfB2+UJPjvqev/kJbKGYC4c13ma8HV7
	 7uB0shORYBD0l4lYiDSGA8WDTOqPbXhdIFRZ6LaEjd/wbTQzynH/FoZbWfyO05p4E+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925817;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iPnrtKiMn8GnFqnrEq46DlS+wSyPwFF59QwS1YkP7fE=;
	b=f0azgxpaMKIdLyc6hXHtbBSNmN5ATpiFjcEl1GVXF34EOrGZro2BD9NS0VIZ3b9qHPHE
	 YbEcXC17NF1S+9bw6ME5ZBeYrlPcPOiVd0e/HNLGOmzu/SGhiSi1bOf6j6/+dj4BAfyN3
	 ylzn2TRI4Tx56LsMvmatuBs9btgcNr/GDIQJFaBu8a/BUN1Cx673njqGxo7M4R3kaTfgq
	 c3On6cg+CDnt+hnmurMh9ZJre/mnP9ox2o4OxnG0f/9Far3o+zWylnqG+sTYacKSUO5rJ
	 pq/EWUU6obHxJBRXLxP2RE6bK/TKGIvLMMlX32JInREWae56kTOZYyjfo71X+UYgHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kq7t3yje;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8179A606A336
	for <nvdimm@lists.linux.dev>; Tue, 22 Dec 2026 07:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8179A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kq7t3yje
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=iPnrtKiMn8GnFqnrEq46DlS+wSyPwFF59QwS1YkP7fE=;
	b=kq7t3yjeqm+tYjXH/YdyIadoy/NHar0e+6DNxgib8slukkMUPdAjb7S8KSrgG9
	zy2Ls4X9k7z16R/uMS4NnB4q4dgiqaBq3WUVhZw3ghtXM9i8e+Qcg6HMb3/L5q1B
	Di3rWU4kXSsSrO7/P1hicOSvwwaUaIUnc482UbA0gJbTI=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgB3JByyKyprszjAAA--.14951S2;
	Tue, 22 Dec 2026 15:50:10 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wC35KSvKyprcaodAQ--.59750S2;
	Tue, 22 Dec 2026 15:50:08 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Ira Weiny <iweiny@kernel.org>, Len Brown <lenb@kernel.org>,
 nvdimm@lists.linux.dev, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH] acpi/nfit: register shutdown_dimm_notify before taking init_mutex
Date: Tue, 22 Dec 2026 15:50:07 +0800
Message-ID: <179792580793.243262.7865154376873012493@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgB3JByyKyprszjAAA--.14951S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7tF4kCF4fXrW7uw1kGw13CFg_yoW8Kr4xpa
	18K3sxCryIqr4xuw4qyw40yFyruas7CFW7Z34UX347ZF43u3s8tFnrtF17AFWUJrZxCayF
	vF18t3WruFWDAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
	rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jdqXLUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUJCGspRzUiGwABsO

acpi_nfit_init() acquires acpi_desc->init_mutex and calls
acpi_nfit_register_dimms(), which registers shutdown_dimm_notify() via
devm_add_action_or_reset().  If devm_add_action_or_reset() fails to
allocate the devres action node, it synchronously invokes
shutdown_dimm_notify(), which calls mutex_lock(&acpi_desc->init_mutex)
and self-deadlocks.

Register shutdown_dimm_notify() once during initial nvdimm_bus setup in
acpi_nfit_init() right after devm_add_action_or_reset(acpi_nfit_unregister)
and before acquiring acpi_desc->init_mutex.  Because acpi_desc->dimms
and init_mutex are already initialized by acpi_nfit_desc_init(),
synchronous fallback on allocation failure can safely acquire
init_mutex, LIFO teardown order before acpi_nfit_unregister() is
preserved, and repeated _FIT notifications no longer register duplicate
devm actions.

Fixes: ba9c8dd3c222 ("acpi, nfit: add dimm device notification support")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/acpi/nfit/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/nfit/core.c b/drivers/acpi/nfit/core.c
index 591d2608374f..c1adf9ff35e0 100644
--- a/drivers/acpi/nfit/core.c
+++ b/drivers/acpi/nfit/core.c
@@ -2111,8 +2111,7 @@ static int acpi_nfit_register_dimms(struct acpi_nfit_desc *acpi_desc)
 					nvdimm_name(nvdimm));
 	}
 
-	return devm_add_action_or_reset(acpi_desc->dev, shutdown_dimm_notify,
-			acpi_desc);
+	return 0;
 }
 
 /*
@@ -3097,6 +3096,11 @@ int acpi_nfit_init(struct acpi_nfit_desc *acpi_desc, void *data, acpi_size sz)
 		if (rc)
 			return rc;
 
+		rc = devm_add_action_or_reset(dev, shutdown_dimm_notify,
+				acpi_desc);
+		if (rc)
+			return rc;
+
 		rc = acpi_nfit_desc_init_scrub_attr(acpi_desc);
 		if (rc)
 			return rc;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

