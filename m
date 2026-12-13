Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145033;
	b=xoTLK9Bu2rTTe1+l9IeEVjbWwAS4J5+mSXKCxK8OgGbOsSxwx12YsqZQpe5OIxn9CCrN
	 woTd+1xnzwPRvSBllQRgl3pZRgZmcoq3B6JbKECl5Zm/Nuh6UWuF1w2pk0SWWyi+kp7xi
	 I2G0uwCGrWhltkP6Bakq57TV0uinvK5qLQOrYpmMjZwVTuncBBt2jskSsL4IdsHQ0+GDL
	 wF0VmKzBotxlOntOlicoa8/UK7Z0fnd17qSnFMYxiZfjL2DMxt72Uf8vuMUgm59HQQuTX
	 mLISckk748RIMTRHIxmPGmcIN637mo6KIcI1Xpdo3oPH0oDLPlarA+3RLlXDZIjFUvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145033;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=w458KZnQWwZ79kORi9zQtij4E8tp0Gl2+vIbbXKDOg8=;
	b=zc4R5lX4jiRA+8kTTDWPDoOkCwz51Vuse8SuM0srDpcJkHPuw05tV2Iyer78OYGOOVoe
	 ZhQ6rE5cFv8tdnZyBB1g+ICQrJ2lQXNkp9AMFcyLozg7tRZlaLgtDqg+qIA61ggLk+ZLO
	 PQpaMl2nfjBpdzLGeEHNaNPdzxkEsNJfjBpTdRM96Gx/gBJNox8fOMiH4k7HeDUmwVOnI
	 /83w9Gh/D4dFLI4ZkmKST/iz34OgqVpRIFcfXOdBIPA2bFp44l5tjr0gnD/3n/eHwJfTa
	 v0M5eAR7CW6t68nRa0GgSZ4+GMstJbFAJ1+hlLglZmFGtShmOWc7jWOKUcFtaDtAirg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RWsHh69o;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED93A606A31D
	for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 06:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED93A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RWsHh69o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=w4
	58KZnQWwZ79kORi9zQtij4E8tp0Gl2+vIbbXKDOg8=; b=RWsHh69oeWD+RuKRfg
	3SFTJrOz+/oJzpXtWol/IeiLsMIgeC40tXGpDC4H/VUZu1z30pWmQhi3+xXhCYNk
	b3h3lEhj6bAfs24/QqOPCnl5Gflw0PKemXo6PHvaWtYNlNh/JNhTQS6TGNfSh/Qn
	7f1m6nhkJiSFypzYbhxIC52Bk=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wC3fs6pQR5rO0pxOA--.25606S2;
	Sun, 13 Dec 2026 14:56:42 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Alison Schofield <alison.schofield@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>,
	Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	nvdimm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvdimm: Make PMU cpumask attribute group static to fix leak
Date: Sun, 13 Dec 2026 14:56:41 +0800
Message-ID: <20261213065641.372-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wC3fs6pQR5rO0pxOA--.25606S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JFy7ZF18ZrWDtFWkuw45ZFb_yoW7Kr4fpF
	y8GrWYg3y5K3WxWa9rJ3yDW3W0g34vkayqg347Aw1SyF17Jw4xZryUCFWYvF4rCFykWr17
	t3yqyryUurW2kFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOKsUUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC9ArcymseQao9uAAA3z

From: Yi Lu <amatri@whu.edu.cn>

create_cpumask_attr_group() dynamically allocates three objects for the
"cpumask" sysfs file: a struct perf_pmu_events_attr, the attribute
pointer array, and the attribute_group. However,
nvdimm_pmu_free_hotplug_memory() only frees the pointer array and the
attribute_group, leaking the struct perf_pmu_events_attr on every NVDIMM
PMU unregistration and on perf_pmu_register() failure.

Dynamic allocation is unnecessary here because the sysfs show callback
retrieves the per-device struct nvdimm_pmu via dev_get_drvdata(dev), so
all NVDIMM PMU instances can share a static cpumask attribute group just
like the format and events groups in nd_perf.c.

Define the cpumask attribute with DEVICE_ATTR_RO(cpumask) in a static
attribute_group, assign it directly in register_nvdimm_pmu(), and remove
create_cpumask_attr_group() along with its error path and teardown
kfree() calls.

Compile-tested with CONFIG_LIBNVDIMM=y and CONFIG_PERF_EVENTS=y.

Fixes: 0fab1ba6ad6b ("drivers/nvdimm: Add perf interface to expose nvdimm performance stats")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Suggested-by: Alison Schofield <alison.schofield@intel.com>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v2:
  - Replace dynamic cpumask attribute group allocation with a static
    DEVICE_ATTR_RO(cpumask) and static attribute_group, removing
    create_cpumask_attr_group() and its teardown frees (Alison).

v1: https://lore.kernel.org/r/20261209032904.411-1-cod2643377464@163.com

 drivers/nvdimm/nd_perf.c | 64 ++++++++--------------------------------
 1 file changed, 13 insertions(+), 51 deletions(-)

diff --git a/drivers/nvdimm/nd_perf.c b/drivers/nvdimm/nd_perf.c
index 9e497ca..d7b0e55 100644
--- a/drivers/nvdimm/nd_perf.c
+++ b/drivers/nvdimm/nd_perf.c
@@ -115,8 +115,8 @@ ssize_t nvdimm_events_sysfs_show(struct device *dev,
 	return sprintf(page, "event=0x%02llx\n", pmu_attr->id);
 }
 
-static ssize_t nvdimm_pmu_cpumask_show(struct device *dev,
-				       struct device_attribute *attr, char *buf)
+static ssize_t cpumask_show(struct device *dev,
+			    struct device_attribute *attr, char *buf)
 {
 	struct pmu *pmu = dev_get_drvdata(dev);
 	struct nvdimm_pmu *nd_pmu;
@@ -125,6 +125,16 @@ static ssize_t nvdimm_pmu_cpumask_show(struct device *dev,
 
 	return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(cpumask_of(nd_pmu->cpu)));
 }
+static DEVICE_ATTR_RO(cpumask);
+
+static struct attribute *nvdimm_pmu_cpumask_attrs[] = {
+	&dev_attr_cpumask.attr,
+	NULL,
+};
+
+static const struct attribute_group nvdimm_pmu_cpumask_group = {
+	.attrs = nvdimm_pmu_cpumask_attrs,
+};
 
 static int nvdimm_pmu_cpu_offline(unsigned int cpu, struct hlist_node *node)
 {
@@ -178,42 +188,6 @@ static int nvdimm_pmu_cpu_online(unsigned int cpu, struct hlist_node *node)
 	return 0;
 }
 
-static int create_cpumask_attr_group(struct nvdimm_pmu *nd_pmu)
-{
-	struct perf_pmu_events_attr *pmu_events_attr;
-	struct attribute **attrs_group;
-	struct attribute_group *nvdimm_pmu_cpumask_group;
-
-	pmu_events_attr = kzalloc_obj(*pmu_events_attr);
-	if (!pmu_events_attr)
-		return -ENOMEM;
-
-	attrs_group = kzalloc(2 * sizeof(struct attribute *), GFP_KERNEL);
-	if (!attrs_group) {
-		kfree(pmu_events_attr);
-		return -ENOMEM;
-	}
-
-	/* Allocate memory for cpumask attribute group */
-	nvdimm_pmu_cpumask_group = kzalloc_obj(*nvdimm_pmu_cpumask_group);
-	if (!nvdimm_pmu_cpumask_group) {
-		kfree(pmu_events_attr);
-		kfree(attrs_group);
-		return -ENOMEM;
-	}
-
-	sysfs_attr_init(&pmu_events_attr->attr.attr);
-	pmu_events_attr->attr.attr.name = "cpumask";
-	pmu_events_attr->attr.attr.mode = 0444;
-	pmu_events_attr->attr.show = nvdimm_pmu_cpumask_show;
-	attrs_group[0] = &pmu_events_attr->attr.attr;
-	attrs_group[1] = NULL;
-
-	nvdimm_pmu_cpumask_group->attrs = attrs_group;
-	nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR] = nvdimm_pmu_cpumask_group;
-	return 0;
-}
-
 static int nvdimm_pmu_cpu_hotplug_init(struct nvdimm_pmu *nd_pmu)
 {
 	int nodeid, rc;
@@ -249,14 +223,6 @@ static int nvdimm_pmu_cpu_hotplug_init(struct nvdimm_pmu *nd_pmu)
 		return rc;
 	}
 
-	/* Create cpumask attribute group */
-	rc = create_cpumask_attr_group(nd_pmu);
-	if (rc) {
-		cpuhp_state_remove_instance_nocalls(nd_pmu->cpuhp_state, &nd_pmu->node);
-		cpuhp_remove_multi_state(nd_pmu->cpuhp_state);
-		return rc;
-	}
-
 	return 0;
 }
 
@@ -264,10 +230,6 @@ static void nvdimm_pmu_free_hotplug_memory(struct nvdimm_pmu *nd_pmu)
 {
 	cpuhp_state_remove_instance_nocalls(nd_pmu->cpuhp_state, &nd_pmu->node);
 	cpuhp_remove_multi_state(nd_pmu->cpuhp_state);
-
-	if (nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR])
-		kfree(nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR]->attrs);
-	kfree(nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR]);
 }
 
 int register_nvdimm_pmu(struct nvdimm_pmu *nd_pmu, struct platform_device *pdev)
@@ -296,9 +258,9 @@ int register_nvdimm_pmu(struct nvdimm_pmu *nd_pmu, struct platform_device *pdev)
 	/* Fill attribute groups for the nvdimm pmu device */
 	nd_pmu->pmu.attr_groups[NVDIMM_PMU_FORMAT_ATTR] = &nvdimm_pmu_format_group;
 	nd_pmu->pmu.attr_groups[NVDIMM_PMU_EVENT_ATTR] = &nvdimm_pmu_events_group;
+	nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR] = &nvdimm_pmu_cpumask_group;
 	nd_pmu->pmu.attr_groups[NVDIMM_PMU_NULL_ATTR] = NULL;
 
-	/* Fill attribute group for cpumask */
 	rc = nvdimm_pmu_cpu_hotplug_init(nd_pmu);
 	if (rc) {
 		pr_info("cpu hotplug feature failed for device: %s\n", nd_pmu->pmu.name);
-- 
2.43.0

