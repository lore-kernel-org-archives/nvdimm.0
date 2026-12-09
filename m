Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786959;
	b=cTIAAE0XykQpoEHlxJiRBvLpC8D+zr/fLExiAu4IfbO2LAdDEcmQPk8QekJbzo7ic6rf
	 a6b/Ocrg6p9pNtfXs5l+lWtLejiE8igHqe1o65nU5PTXw34E0P8V8pPC2nCE4Hj8yWWJc
	 SZi9Pjz2z00TGE8XRNptVsF8ofuQxQR6X/vumhptBLMe+66DMigKefGS3BaBr137/SHQu
	 5T5Kr5YXA9aI18u7D1oaC9yAX1nJF+1S/d6dE33gSbvVLtWErOWdEcAc5Iao2d/DwYkT9
	 8kaFzbkuUsJRxi8VD+k/MrU1vAAgExxmCV0UWOhRKqt52w/sA99zU/NSoGZnFFpJHTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786959;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=D++wdbaG8/7nIn0jg/gl90G0elIKVifBg6KXD+bpN2A=;
	b=eoDXVx/rf9MGNFe3jXBtQhRddVsYRM5VP+SP++GcAzL5zmYVuzmzUa8MJPYVyu1Ec3hY
	 olYX9UqrTvvmkScFNrpjO0FVI5lFIMQM+X6MnFQkGRvi+Y9HyGyQPBqUhfGueE4CfgNVY
	 l8755De7UKqqY3ydY4ox4gjjmyVBlSM+1am6aDS/6fexfzrWCwBu+bx6pgnTkPZublJt5
	 w9vVPz+3/0XTJBnWnLH8VC23GzQ3NBAXD/410L4vhUBcFpBp+rNjBSZOTjGrcJds+WGEK
	 q5FuVJ59sexWGldoIkduh2txK9ZQNIIBJP6h2PBWVPwbLDHdW+eU7GJ7mLNe/SLCFpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S5rG1kmR;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF6A606A333
	for <nvdimm@lists.linux.dev>; Wed,  9 Dec 2026 03:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF6A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S5rG1kmR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=D+
	+wdbaG8/7nIn0jg/gl90G0elIKVifBg6KXD+bpN2A=; b=S5rG1kmRIaxrYtv9fA
	32xQFHMnEzS7epycwghkJ9Ps7cN3r75ZycSc41r76zbFSYFhLst5/ljlwc4+6Ui6
	SPJhnJVOEnlxqSR0ESIlXicakcSLMePqJKuxff4uN4LUb+P9/4iKQxfLNZ/Q7zR+
	7hONNXLHp6WHPB+rVVsgs+P3I=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3X6IAyxhrezd8Ng--.15215S2;
	Wed, 09 Dec 2026 11:29:05 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	Ira Weiny <iweiny@kernel.org>,
	nvdimm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvdimm: Free cpumask event attribute on PMU teardown
Date: Wed,  9 Dec 2026 11:29:04 +0800
Message-ID: <20261209032904.411-1-cod2643377464@163.com>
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
X-CM-TRANSID:_____wD3X6IAyxhrezd8Ng--.15215S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxury5Xr1kGry8trW3AF1kXwb_yoW5GrW8pa
	yDGryY93y5G3WxW397G34093WrW340kFWq9ry2y34fZF13G3WxZry8GFWYvr4FkFykGw17
	t3yqyry293y3CFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j8Ma8UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0QHTwWsYywFqAgAA3T

From: Yi Lu <amatri@whu.edu.cn>

create_cpumask_attr_group() dynamically allocates three objects: a
struct perf_pmu_events_attr for the "cpumask" attribute (stored only via
attrs_group[0]), the attribute pointer array, and the attribute_group.
However, nvdimm_pmu_free_hotplug_memory() only frees the pointer array
and the attribute_group, leaking the struct perf_pmu_events_attr on
every NVDIMM PMU unregistration and on perf_pmu_register() failure.

Recover the struct perf_pmu_events_attr pointer from attrs[0] via
container_of() (matching nvdimm_events_sysfs_show()) and free it during
teardown. Both callers invoke nvdimm_pmu_free_hotplug_memory() only
after create_cpumask_attr_group() has succeeded, so attrs[0] is always
valid when cpumask_group is non-NULL.

Found by static analysis and compile-tested with CONFIG_LIBNVDIMM=y and
CONFIG_PERF_EVENTS=y.

Fixes: 0fab1ba6ad6b ("drivers/nvdimm: Add perf interface to expose nvdimm performance stats")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/nvdimm/nd_perf.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/nvdimm/nd_perf.c b/drivers/nvdimm/nd_perf.c
index 9e497ca..e3a986e 100644
--- a/drivers/nvdimm/nd_perf.c
+++ b/drivers/nvdimm/nd_perf.c
@@ -262,12 +262,21 @@ static int nvdimm_pmu_cpu_hotplug_init(struct nvdimm_pmu *nd_pmu)
 
 static void nvdimm_pmu_free_hotplug_memory(struct nvdimm_pmu *nd_pmu)
 {
+	const struct attribute_group *cpumask_group;
+	struct perf_pmu_events_attr *pmu_events_attr;
+
 	cpuhp_state_remove_instance_nocalls(nd_pmu->cpuhp_state, &nd_pmu->node);
 	cpuhp_remove_multi_state(nd_pmu->cpuhp_state);
 
-	if (nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR])
-		kfree(nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR]->attrs);
-	kfree(nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR]);
+	cpumask_group = nd_pmu->pmu.attr_groups[NVDIMM_PMU_CPUMASK_ATTR];
+	if (cpumask_group) {
+		pmu_events_attr = container_of(cpumask_group->attrs[0],
+					       struct perf_pmu_events_attr,
+					       attr.attr);
+		kfree(pmu_events_attr);
+		kfree(cpumask_group->attrs);
+	}
+	kfree(cpumask_group);
 }
 
 int register_nvdimm_pmu(struct nvdimm_pmu *nd_pmu, struct platform_device *pdev)
-- 
2.43.0

