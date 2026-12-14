Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217500;
	b=iuQ5oUmWxRM9BgU5WV0E0Tcgz9Ebyd5urcKkShJH9HOywcYKVdzGI4wRkmxZoZlA/FbK
	 IABhfzgcE8oot2eGhy7+c1n/RyFAbiRtPW5jPzrDBVNhjxYKZ/K2PjI7mVCZgcR0YEoAA
	 N1iOPgiNxFwbsPxu2Qn5XZJndqO5Q000rXzg1HC5HRciBkqGhZ0+X5tmSrG6PkwKCWIXN
	 eX65uEWxU8Atq2R2Q8zdHr/vCE+kfp7GeQY0Vn0XA/PoioaL91DxWFmkaJReLSB45EjD9
	 J8qncrYRHcPKli5b92NdyaGe8dZKZpBf5TtZwFswmZsSNKMni3fwJ4mzwu968HCding==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=O/ddfc0P32atjTMFLobnUqgHqXx9l5erdVH7ln2K8rk=;
	b=CuwdjieiQKTiTHM87PD6t00ve/CXJp0H0vzeEDnD7n0OH6aX3V8pGzJP6Cpg3z2Q8HRX
	 dfYDisGiwAhq85H2AnAVnVtQ+OiSTQC6xZHpVeoKaiaVtklprgBnoBoru2Uj0Px4DVSEQ
	 vM/d+23CvUfoSM95HfdGYLp+UTQPBBd+4CcN5pWpn5awZ4bkZLlmT9/YhbRZ0KcdD35ZO
	 CuYGNufkOiS18Ns3vdQOrtMdGO9efNTbAcUxsfTokP3cqXp+ZfjHCRECbNS691f1MdGxw
	 WI8xFwpsU1DQy1SXzA/Wt7rYcgD9W7v7N/pjNCmJH3rXv1RMYTJb+JlQSJnzp4pvYrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c3Iago8O;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176B2606A6AC
	for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 03:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176B2606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c3Iago8O
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8642a91b400so4760852a34.3
        for <nvdimm@lists.linux.dev>; Sun, 13 Dec 2026 19:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217499; x=1797822299; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/ddfc0P32atjTMFLobnUqgHqXx9l5erdVH7ln2K8rk=;
        b=c3Iago8OE3+ufG3KxAgXCzGpJWON99sNQzfMFoNpNILqvZ2wYPIfoxpPDi3GoR/p1q
         rz+3mO7ABzxoKgLSz9HLiyu37SuZsUXOhpxgh61C/b9xh64SR8UAT5h5+MsBvxIcbM2s
         TCPPmaLsPH9KZWqY+m2/6yql7jjVzPEeM77GORnOrzdIr8XKbiX0tgMMlgOdhvOC74A6
         jzDCIysUAV3OlzrN3otJhQy61qoARsWQVy9pu8/fMHOYn4WORwDl5jhDoJmc9ink7/Fn
         QRI7sUAWO0+M+3FWG+Myw1w0XDhQbmEo+k0hwx4Kr4Ikc2Pwm5EC2B7qI4sjwchzyNlZ
         jiCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217499; x=1797822299;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/ddfc0P32atjTMFLobnUqgHqXx9l5erdVH7ln2K8rk=;
        b=21titmlsdlAC0fxkfGtZCVRGPKA9eGiyT6yZlgrSW57IqKXjqFLos7vQtL8L3Cra9b
         yuS2ll0PxRRiNxPr3petcABjZHqF7u2r6Qlf2NUu5YKzqlqkIJbRO2SNrhan5s9JjrZx
         Ze9+bpptm3sQ7JpUpiB0Y8qkv5ziDPRLRHiuLskBgesHF/4h+cV/eSaHDBsTqDRKgdnU
         k3IG+e42DNgrolow4+BCg4YRdDVy1GRG8HluJOUgs7tIgZdVevTTRaNtWavNuDfXg0Wz
         JHcN6xWX+DWq7GoDXrv2XaArm37haMccHQ46+x+TSPSvAa/2+AxIc0qk625Dd2jNfr88
         vi/w==
X-Forwarded-Encrypted: i=1; AL+hErHSLLk9h9uuLX925Ln10Wg+zkJ6yoszEFRF649GwLcs0dQPUpjAou45sdc/R7tmMDm9VUymCWo=@lists.linux.dev
X-Gm-Message-State: APuU4Z9B31vAq4byJUozDa7tTY8D3fBkRPuYmgJ3nAIL8PN89xg1r0Ye
	fsLrfSBV+T9Y0QvPxGn+FEA9EG8oXLR8c/WCcwsFX034RoiXmw3TDAlgr5ap+NxxUaF57ZCU+9w
	gpEXId74h/nWt18jsKZJIUDiNkQ==
X-Received: from iofi19-n2.prod.google.com ([2002:a05:6602:7053:20b0:9e9:e318:2af9])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:308c:b0:71a:df61:2f8 with SMTP id 006d021491bc7-71c5fc6444fmr5503794eaf.85.1797217498925;
 Sun, 13 Dec 2026 19:04:58 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:48 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-8-souravpanda@google.com>
Subject: [PATCH 7/7] selftests/dax: add devdax_discard tests
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a kselftest for hole punching on device-dax.  It needs a device
whose provider supports discard.

The test overwrites and discards data at the start of the device, so it
only runs when the device is named with DAXDEV=/dev/daxX.Y.  Without
DAXDEV it skips, as it does when the device cannot discard.

The test checks that bad arguments are rejected (unaligned or
out-of-range offsets and lengths, and modes other than PUNCH_HOLE |
KEEP_SIZE), that mmap() refuses an offset that is not aligned to the
device, that fallocate() and madvise(MADV_REMOVE) zero exactly the
requested range and leave its neighbours alone, and that data survives
close() and munmap().

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 tools/testing/selftests/dax/.gitignore       |   2 +
 tools/testing/selftests/dax/Makefile         |   3 +-
 tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
 3 files changed, 263 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/dax/.gitignore
 create mode 100644 tools/testing/selftests/dax/devdax_discard.c

diff --git a/tools/testing/selftests/dax/.gitignore b/tools/testing/selftests/dax/.gitignore
new file mode 100644
index 0000000000000..33e329fbff967
--- /dev/null
+++ b/tools/testing/selftests/dax/.gitignore
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+devdax_discard
diff --git a/tools/testing/selftests/dax/Makefile b/tools/testing/selftests/dax/Makefile
index 25a4f3d73a5ba..e218839319319 100644
--- a/tools/testing/selftests/dax/Makefile
+++ b/tools/testing/selftests/dax/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
-all:
+CFLAGS += -Wall -O2 $(KHDR_INCLUDES)
 
 TEST_PROGS := dax-kmem-hotplug.sh
+TEST_GEN_PROGS := devdax_discard
 
 include ../lib.mk
diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testing/selftests/dax/devdax_discard.c
new file mode 100644
index 0000000000000..42ce10663bb76
--- /dev/null
+++ b/tools/testing/selftests/dax/devdax_discard.c
@@ -0,0 +1,259 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Selftests for device-dax fallocate() discard (drivers/dax/device.c).
+ *
+ * Requires a discard-capable device-dax instance (for example, a virtio-pmem
+ * backed device-dax instance with VIRTIO_PMEM_F_DISCARD negotiated).
+ *
+ * The tests overwrite and discard data at the start of the device, so they
+ * only run when the device is named explicitly with DAXDEV=/dev/daxX.Y.  They
+ * skip when DAXDEV is unset, when the device cannot be opened, or when it
+ * reports discard_granularity == 0.
+ *
+ * Semantics under test:
+ *   fallocate(fd, PUNCH_HOLE|KEEP_SIZE, off, len)  discard
+ *   madvise(MADV_REMOVE)                           discard through a mapping
+ *   close() / munmap()                             preserves data (PMEM)
+ */
+#define _GNU_SOURCE
+#define _FILE_OFFSET_BITS 64
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/falloc.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <sys/sysmacros.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+
+#define DISCARD		(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE)
+
+static const char *daxdev(void)
+{
+	const char *p = getenv("DAXDEV");
+
+	return p && *p ? p : NULL;
+}
+
+static int sysfs_read(int fd, const char *attr, char *buf, size_t len)
+{
+	struct stat st;
+	char path[256];
+	ssize_t n;
+	int sfd;
+
+	if (fstat(fd, &st) || !S_ISCHR(st.st_mode))
+		return -1;
+	snprintf(path, sizeof(path), "/sys/dev/char/%u:%u/%s",
+		 major(st.st_rdev), minor(st.st_rdev), attr);
+	sfd = open(path, O_RDONLY);
+	if (sfd < 0)
+		return -1;
+	n = read(sfd, buf, len - 1);
+	close(sfd);
+	if (n < 0)
+		return -1;
+	buf[n] = '\0';
+	return 0;
+}
+
+static long long sysfs_num(int fd, const char *attr)
+{
+	char buf[64];
+
+	if (sysfs_read(fd, attr, buf, sizeof(buf)))
+		return -1;
+	return strtoll(buf, NULL, 0);
+}
+
+static int open_dev(void)
+{
+	return open(daxdev(), O_RDWR | O_CLOEXEC);
+}
+
+static int all_bytes(const unsigned char *p, size_t len, unsigned char v)
+{
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+	size_t i;
+
+	for (i = 0; i < len; i += page)
+		if (p[i] != v || p[i + page - 1] != v)
+			return 0;
+	return 1;
+}
+
+FIXTURE(dax)
+{
+	int fd;
+	uint64_t size;		/* device size */
+	size_t align;		/* device mapping alignment */
+	size_t granularity;	/* provider discard granularity */
+	size_t region;		/* test window: >= align and >= 4 * granularity */
+};
+
+FIXTURE_SETUP(dax)
+{
+	long long gran, sz, al;
+	uint64_t region;
+
+	if (!daxdev())
+		SKIP(return, "set DAXDEV=/dev/daxX.Y to opt in (overwrites device data)");
+	self->fd = open_dev();
+	if (self->fd < 0)
+		SKIP(return, "cannot open %s: %s", daxdev(), strerror(errno));
+	gran = sysfs_num(self->fd, "discard_granularity");
+	if (gran <= 0)
+		SKIP(return, "%s: discard_granularity <= 0", daxdev());
+	sz = sysfs_num(self->fd, "size");
+	al = sysfs_num(self->fd, "align");
+	ASSERT_GT(sz, 0LL);
+	ASSERT_GT(al, 0LL);
+	self->size = (uint64_t)sz;
+	if ((uint64_t)gran > self->size / 4 || (uint64_t)al > self->size)
+		SKIP(return, "%s: device too small for the test", daxdev());
+	region = 4 * (uint64_t)gran;
+	if (region < (uint64_t)al)
+		region = al;
+	region = (region + al - 1) / al * al;
+	if (region > self->size || (size_t)region != region)
+		SKIP(return, "%s: device too small for the test", daxdev());
+	self->granularity = (size_t)gran;
+	self->align = (size_t)al;
+	self->region = (size_t)region;
+}
+
+FIXTURE_TEARDOWN(dax)
+{
+	if (self->fd >= 0) {
+		close(self->fd);
+		self->fd = -1;
+	}
+}
+
+TEST_F(dax, invalid_arguments)
+{
+	size_t g = self->granularity;
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+
+	EXPECT_EQ(fallocate(self->fd, 0, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+	if (g > page) {
+		EXPECT_EQ(fallocate(self->fd, DISCARD, page, g), -1);
+		EXPECT_EQ(errno, EINVAL);
+		EXPECT_EQ(fallocate(self->fd, DISCARD, 0, g + page), -1);
+		EXPECT_EQ(errno, EINVAL);
+	}
+	EXPECT_EQ(fallocate(self->fd, DISCARD, self->size, g), -1);
+	EXPECT_EQ(errno, EINVAL);
+	EXPECT_EQ(fallocate(self->fd, DISCARD, self->size - g, 2 * g), -1);
+	EXPECT_EQ(errno, EINVAL);
+	EXPECT_EQ(fallocate(self->fd, FALLOC_FL_ZERO_RANGE, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+	EXPECT_EQ(fallocate(self->fd, FALLOC_FL_PUNCH_HOLE, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+}
+
+TEST_F(dax, mmap_rejects_unaligned_offset)
+{
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+	void *res, *hint, *p;
+
+	if (self->align <= page || self->size < self->align + self->granularity)
+		SKIP(return, "device align/size too small for unaligned offset test");
+
+	/* Obtain an align-aligned VA hint without relying on kernel placement. */
+	res = mmap(NULL, 2 * self->align, PROT_NONE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(res, MAP_FAILED);
+	hint = (void *)(((uintptr_t)res + self->align - 1) &
+			~(self->align - 1));
+	ASSERT_EQ(munmap(res, 2 * self->align), 0);
+
+	/* Page-aligned but sub-align offset must fail even with aligned VA. */
+	p = mmap(hint, self->align, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, page);
+	EXPECT_EQ(p, MAP_FAILED);
+	EXPECT_EQ(errno, EINVAL);
+	if (p != MAP_FAILED)
+		munmap(p, self->align);
+
+	/*
+	 * On align > granularity (e.g. 1 GiB align with 2 MiB discard),
+	 * a granularity-aligned offset is still unaligned for the device's
+	 * compound folio size and must fail.
+	 */
+	if (self->align > self->granularity) {
+		p = mmap(hint, self->align, PROT_READ | PROT_WRITE, MAP_SHARED,
+			 self->fd, self->granularity);
+		EXPECT_EQ(p, MAP_FAILED);
+		EXPECT_EQ(errno, EINVAL);
+		if (p != MAP_FAILED)
+			munmap(p, self->align);
+	}
+}
+
+TEST_F(dax, discard_reads_zero)
+{
+	size_t g = self->granularity;
+	unsigned char *p;
+
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, 0);
+	ASSERT_NE(p, MAP_FAILED);
+
+	memset(p, 0xa5, 3 * g);
+	ASSERT_TRUE(all_bytes(p, 3 * g, 0xa5));
+
+	/* explicit discard of the first granularity unit */
+	ASSERT_EQ(fallocate(self->fd, DISCARD, 0, g), 0);
+	EXPECT_TRUE(all_bytes(p, g, 0));
+	EXPECT_TRUE(all_bytes(p + g, 2 * g, 0xa5));
+
+	/* madvise(MADV_REMOVE) of the second unit goes through the same path */
+	ASSERT_EQ(madvise(p + g, g, MADV_REMOVE), 0);
+	EXPECT_TRUE(all_bytes(p + g, g, 0));
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0xa5));
+
+	/* the discarded range is still usable afterwards */
+	memset(p, 0x3c, g);
+	EXPECT_TRUE(all_bytes(p, g, 0x3c));
+
+	EXPECT_EQ(munmap(p, self->region), 0);
+}
+
+TEST_F(dax, close_preserves_data)
+{
+	size_t g = self->granularity;
+	unsigned char *p;
+	int fd2;
+
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, 0);
+	ASSERT_NE(p, MAP_FAILED);
+	memset(p + 2 * g, 0xee, g);
+
+	ASSERT_EQ(munmap(p, self->region), 0);
+	ASSERT_EQ(close(self->fd), 0);
+	self->fd = -1;
+
+	/* Reopening must observe previously written data until discarded. */
+	fd2 = open_dev();
+	ASSERT_GE(fd2, 0);
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED, fd2,
+		 0);
+	ASSERT_NE(p, MAP_FAILED);
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0xee));
+
+	/* Clean up with an explicit discard. */
+	EXPECT_EQ(fallocate(fd2, DISCARD, 2 * g, g), 0);
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0));
+	EXPECT_EQ(munmap(p, self->region), 0);
+	EXPECT_EQ(close(fd2), 0);
+}
+
+TEST_HARNESS_MAIN
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

