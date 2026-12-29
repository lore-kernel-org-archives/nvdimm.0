Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551335;
	b=VPcT1FfASj5HCPh/6o74BVIBeRefTupIleThL4ZRXyUyn2Zkt1kXcHr4XbF5HaGw8sVG
	 X1ZAPcdIzCxY0VVEayGV+L0W1d3HJs8KmLY1ZS1KQHJVbj2sC0SsfUsNrRzTdpCacMe/p
	 7AivhxOJqcCtKS8IMGjUtKHhk1y+dL/6dGWfQdoBYVjV48pfAGHzcpVMS0S8DYzacrV/r
	 gB9o7VnLoVS+Y39lhSRiQecahIX75XCgs6OlWDHKp30gh4SSN3u1r0TjGNI2OGTuNfLoL
	 87bCbxN8Nfn8Lv5cLQSzJG1+LdxNIDskbVWIgKBW+QN0a5KSJJv89zfWjoCvUDoEKXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551335;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bep+68jdCz/QVnLElF6jBT0MeaHBjPHX7rCIdICymt0=;
	b=lRICnxy1AfU5TZkj9LF0peW1mYL/qwI/oVaMJKzkfZQdUuRInhU0k3iFafVCuU+lOBaw
	 jck4cA2h9OgxGlHRNUzvKKhwQ/afIlAahScE5V0VxRxeRYL6OYfs1tjXvzM6h137VINbd
	 4noSRZsBqVz4BQqi+3+fbOyM9fWnxGi1btTQN9xrTOC0WAYO9XF0Qa1b+FzwIkmpBH73z
	 y0fRzQS5sZ6WNME9XMoYx89+7Y1AVX1z87Ifp6VyUFmMvX7yucMK0fFb1CRuozODc1PPd
	 5kUH8VykmbZzp3bSoeRsxNSvA0KFg5B3r7r6OuBSfEIMn5Y6OcZwLX6IkvMb14PGfEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7505606A695;
	Tue, 29 Dec 2026 13:35:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81D801F000D9;
	Tue, 29 Dec 2026 13:35:31 +0000 (UTC)
From: Coly Li <colyli@fygo.io>
To: linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	nvdimm@lists.linux.dev
Cc: Jens Axboe <axboe@kernel.dk>,
	NeilBrown <neil@brown.name>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Zheng Qixing <zhengqixing@huawei.com>,
	Vishal Verma <vishal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 25/25] MAINTAINERS: Add Coly Li as maintainer for badblocks
Date: Tue, 29 Dec 2026 21:33:43 +0800
Message-ID: <20261229133343.253158-26-colyli@fygo.io>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229133343.253158-1-colyli@fygo.io>
References: <20261229133343.253158-1-colyli@fygo.io>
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

I rewrote most of the badblocks code several years ago. Since then,
I have continued to maintain the code and tried to respond promptly
to bug reports and patches on the linux-block mailing list.

Recently, I have been slow to respond to some badblocks bug reports
and fixes because I was not on the To: list. One reason is that
contributors do not always know who to send badblocks patches to.

This patch adds a BADBLOCKS entry to MAINTAINERS and lists me as
the maintainer. Contributors can then find my current email address
and send bug reports and patches directly to me so I can respond
promptly.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..8284cf959884 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4750,10 +4750,17 @@ F:	Documentation/ABI/testing/sysfs-class-backlight
 F:	Documentation/devicetree/bindings/leds/backlight
 F:	drivers/video/backlight/
 F:	include/linux/backlight.h
 F:	include/linux/pwm_backlight.h
 
+BADBLOCKS
+M:	Coly Li <colyli@fygo.io>
+L:	linux-block@vger.kernel.org
+S:	Maintained
+F:	block/badblocks.c
+F:	include/linux/badblocks.h
+
 BARCO P50 GPIO DRIVER
 M:	Santosh Kumar Yadav <santoshkumar.yadav@barco.com>
 M:	Peter Korsgaard <peter.korsgaard@barco.com>
 S:	Maintained
 F:	drivers/platform/x86/barco-p50-gpio.c
-- 
2.47.3

