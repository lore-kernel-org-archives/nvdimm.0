Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868532;
	b=cCLJuEza+9jfiYWao1FI+prXCTBruaT/ZexeIBH0u9bKsatioTZVRQdkp+Q/lxh+sRZY
	 sxPufonnd5JTHo3XuBwckzN/1lI1KFczjs6+QAAg0sPEuUz/ogTQg6xPNJ9jENYezRhvL
	 8MRXCJMQzZrQTS+eemHtSZeATyJ77EPxkcMsLNZhR+IxUc5Ue/mV0lS7MYr656+v2bn+y
	 349fXkbb4jrWb7fbaqoaiErv65l0/YavksnYBrCaq6IUJooGXt1ho4Qp8NwS8OzMNiDUb
	 TCBgKfKAWAYvMCz34eAYQlQhYfMdv8Q8kIHA67Qo0uEE6nhw1rcCCj6qp3Cu6O6g74g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mEBH9E3FnJiFilOxrhvZ+xc2D0Wnm/vjXh495iNowEM=;
	b=vrZe/W5e6IMnpOJN5YB6Eq7y19rWs941CXOrL5c6AVmR9tQmAHGfz+079zE6TAW+eVX+
	 Ru6B2Dps9Dkv4T2UFoSQVvv/A4Z12YyCA1dDv9Mm6XR3hNzc4WI5pbt4BVuOTd0XXVUo9
	 AKGgxo+HJ8boQN+nEM/32JiOnnLptXXdkyLXkpafbrpHR5cIJJh3cpijXcqmElfP5Dd/0
	 +oHVap3fUNBAu8wCoRx54nLyZpw4ADVNRazxbNJ0ZheXV09egUVsKm1vn09z+FL6SjL/j
	 O3vwiOjQ/uu3H2//EcmEpOTSzKMOPhN7TMlOrWgWdZzMabK4gB3/QqQ5zA6rsXYeMmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s98HwkLq;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA84606A333
	for <nvdimm@lists.linux.dev>; Mon, 21 Dec 2026 15:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA84606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s98HwkLq
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ac0618b8fso1828002eec.1
        for <nvdimm@lists.linux.dev>; Mon, 21 Dec 2026 07:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868531; x=1798473331; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mEBH9E3FnJiFilOxrhvZ+xc2D0Wnm/vjXh495iNowEM=;
        b=s98HwkLqwEEHKk2C99UNSopSLT3x59VGFllEFQp2L7h5FsNpPo9WGgZng/Jtsw1FRN
         u3oyiNPJ7zRSqqJEMaAlfgqxoPEdgmPP8OFbN/ENsP1NAZ0fxa94V39hlyKM3CQ9ceLo
         8qoeVD2a0vseRNY5fNeZzCMRfViskWFApMXZ26bpf2oINozwe8gQOsQuSduEIPaMq1v2
         /Ep8IoriBJU+GQwwNRA6jTQX7Hz8VaAesiaUc/xGXO5yr1JQRrhaXkw2C/dHixg3Xu6V
         bPbWFLZQm5vQ8Eq7isWRlEdxTuQ0XMiaU7AxUotVaSq2FG1kh9D6ixlx/TnMeJQn9iuV
         Ui1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868531; x=1798473331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEBH9E3FnJiFilOxrhvZ+xc2D0Wnm/vjXh495iNowEM=;
        b=rkSwStZNRCVwxduVQH2Z91q/NmG2Ao+ohKoINPKRLTtGdPhU7ljmB3Uts0zB9sccG+
         1IK86A2kkNCZbD27CdkoyTuEgLThqzoJkWlSezbw0NaPI8uuH8tB5HOZcXGipT0KinIW
         y3CrWNZrnHOkORu1DStRopo9zI7YrCjuc6HGsPFqu11iRh7IGDr1h4i4XTU3iXM5NcKl
         69670ijuB8/LJCUJcNN/BlZnMGq9ELL9Iyxt0UChciXDIPgIObr4wEOTSBECCIykWA0y
         d0VxUrtJFx9dDuP8yTvH0+F8DpK9UXd25f/Bo/S/RG5RhiYPLCXuCWlZIdgakXpLPhj4
         wU0w==
X-Forwarded-Encrypted: i=1; AL+hErGy5CN/RydWuBjz+w5Tb5A+kM5m2kbpuyJLHmYP6kpclu5SHx45O3gNmxA097M/83nJ92bU/O4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHvfa+udTPo3Vz5VsQQsIxBesCStSJVaq9l0ed7IvyFbYe3j3HB
	woQ/hsaUYY9F7Lu6+zNvh5NzSYxm8gegEgjsqsQvM4gk8UHTCJ4RN8za
X-Gm-Gg: AZFdTZfmZ3KWkuUI543kG7yeJXl4cFsGXEAdkgEP3heGw59co1aKdS/XkSgQi5JMQqV
	BNFX5ppOMZTSpOUzvTqcH8dzGs3K3Bquq6HidWTkM2CcsE3DubgM5g3Z0qDFiWfa1XvdC63Mp0U
	yQIBC0btgu2tTEd0CP4nHKha4wtZ2HSlmLPPmb1/idKBZUbhNsVeKWOvmEGpYhj86Fd8+2IqXxC
	Tp+5oMi51IZprnTO58yPNBo4lQAFrhFRjyeUr1uTWPZTI0uoeUPRXMrHDa5HuYZmzztYhcanVwx
	uzrkbIGPtluA4uff9VrMu3Fe/xb4ffL1VWZcatoPrTNu8Y0HKYV1T1AtJ46Dkantp8AHyXhF4ms
	l98RMIRfY43kyS149xbNFZYqYHQHmNTpVIfX+6IRqbjChOpY9gkGz3DBJAt+SgjLfpE7fKj9Xy2
	8Z8BL8PobmBOCbYiEZX5C6eaX89WsZgisrntsQKb0hW85u22zYu9WkPm4BbE//MVQoirMTJ+86k
	J+bQUWpLj12C4lHHx901sxwRl1jcS18I5EPdGNAMB32Alb1r8SnHxhS5dXyk5XGzNQrZ0RhQKLF
	WGwjqsCnu58m4AXj32HSV2sLXQwpqY+8WhHNqVMzoWbF0PLKEQW1ORAd73HqyOY6ZBW5KofNXFl
	akj8TXW1aFpYCVVl8h9vfLfc4PC0M6jGbN9CWfQ==
X-Received: by 2002:a05:7301:3806:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38a9c838aa6mr10595277eec.0.1797868530936;
        Mon, 21 Dec 2026 07:55:30 -0800 (PST)
Received: from ub-linux711.fyre.ibm.com ([170.225.223.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm25919728eec.29.2026.12.21.07.55.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:55:30 -0800 (PST)
From: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
To: djbw@kernel.org,
	vishal.l.verma@intel.com,
	dave.jiang@intel.com
Cc: ira.weiny@intel.com,
	nvdimm@lists.linux.dev,
	Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
Subject: [PATCH] nvdimm: document @len in nd_uuid_store() kernel-doc
Date: Mon, 21 Dec 2026 07:55:17 -0800
Message-ID: <20261221155518.209153-1-chelsyratnawat2001@gmail.com>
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

scripts/kernel-doc warns that a parameter of nd_uuid_store() is not
described:

Warning: drivers/nvdimm/core.c:219 function parameter 'len' not
described in 'nd_uuid_store'

Add the missing @len description. The parameter is currently unused.

No functional change.

Signed-off-by: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
---
 drivers/nvdimm/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvdimm/core.c b/drivers/nvdimm/core.c
index 34bd886c04a6..7144b0227a01 100644
--- a/drivers/nvdimm/core.c
+++ b/drivers/nvdimm/core.c
@@ -210,6 +210,7 @@ EXPORT_SYMBOL_GPL(to_nvdimm_bus_dev);
  * @dev: container device for the uuid property
  * @uuid_out: uuid buffer to replace
  * @buf: raw sysfs buffer to parse
+ * @len: length of @buf
  *
  * Enforce that uuids can only be changed while the device is disabled
  * (driver detached)
-- 
2.43.0

