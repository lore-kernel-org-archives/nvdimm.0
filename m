Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366375;
	b=Xc1O6ZbaNidh054GOQ8ZI6wSrLcJcUTAUTu/n+hFCEmTiJCMQT8no9zu3AHYgM22H2SC
	 OB08i5pBaEfpnhEvIGRiYugmpmKia+t/EpAERKuux0HUU+/rUiZwFugs33tWN7SM4uy7u
	 gRheAHF675LHYCVpJwzVQ8RP1AXqqgShN9xFlLRJ26FzHqba4mOyiKPN7+StTv3R0hPT9
	 5dGQ/HChEkOw+iCoREyf1thbp2Qk0tOQ64DbiAQW+sVXih/ynfJLeKUiY38Nt2c+GUKwc
	 K/2UB+66ikvI5PtMG3aRDTlUkGhJL2qc+oTlyXwDJsSGN2XDkyMGpCrKKIcuaA1xTDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=MKk2rrrAy2JdTq/wyVn4HCJgDlGje4t9TTUFrg+QBz8=;
	b=1zvcmjVsZr7lD2D/d5uUiEHFhPRk71/Ee/svwn57mVh2EXd2gwC/91AvgPe04x54ErQF
	 Bj7dfS/Twjhg7/XjRL0TaDUZ9hKe3ufJfE5kQWnQHO+4xUBFcqngA9mZYM4z6AiOtYOEj
	 2mwfMVzRqqpxEjAU9P1xW/WipNuKvceuQFc82JS0RpjgPthvX0l3eFhWrhOIqwPV2R/33
	 0eJRig6xALhokcth2Q+gGqRvQwUl8SZGmEeoFIBlycyxzJ3EGwFIke89mEhkfpY8Gk8XK
	 NS8oBWNF/VKseMSXa2h+7W7fDgLbplUlb65MuUPuClZupCGcwm8H7KQJcQmcUsED2dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=t0EvXijL;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD703606A336
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 20:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD703606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=t0EvXijL
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92125687442so11013036d6.2
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 12:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366374; x=1797971174; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKk2rrrAy2JdTq/wyVn4HCJgDlGje4t9TTUFrg+QBz8=;
        b=t0EvXijLK9t8u9Zf5RM6dxZ529AktrBkiC3nxYLf/qrquucmqiX4uYX2lM247i7KXT
         Ms85VzFYR1Cm4JJUahghH+5RfowumK8AwSxCOz2tyFqWK1XnGUsX8Iz8JoJznBW/A7mV
         e1EbwGHXe6XjV5S0ga5J1r8NUuSfFTObbRMAEJvq6+G/m8WuDyZ7dRmwPsluWk/8SmkJ
         /Bbj1jZt7et3aCU+ctKKhoJhs3Sjh3V+h0qDg6jnG6tR8YFC3mujP8jM0WdECbFOVvWo
         Xsxwjypqq9+CFmJFvOJ5prJDDb5S4umEgwQbtmze0yuUOhR8MAy4rEoQ6X91WnLp5g2x
         jc3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366374; x=1797971174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKk2rrrAy2JdTq/wyVn4HCJgDlGje4t9TTUFrg+QBz8=;
        b=l//87cnioiMArzw/1W90S7rwvVUGAP9NzIXkn1CNQ8xQ0w5kyxvdHYjSaS73HmtarU
         FSnu4In99he1zyKBlTnijRI2396EJWxAUvc0A0AaFwo7JaBgK/YN+qSwv1xl07fH/f81
         DRgnJHj0KrY7dR4XKYwkLQc5GBzytK/wTDo0oR7KAygvHWl5KYKJPmA7ZL2aelQaS7Jh
         aquSI9WG4Jy19XYm5oEFaJHiD4kiSla0oHbIre16RU6Zm9cOr5kdDrPOvV4z5kYGOo5z
         8wIUexZ05K8n93If29COm1LPoGV1jcyG4fQ/jUxktEIuqTjxGneJDwAoGqLNVD9yhnig
         N6kQ==
X-Gm-Message-State: AB4q+uE3rosHk4hkDnYDwVlkd26BdAxJLv9EQmfdtC2ZePx6gzlHwReY
	u+wsSGzl/J5cdOQFjeNM/R5GnZp4d3s6zX8jPHMv/wF90uvMYe0s3E1QTrThrcwSUTc=
X-Gm-Gg: AZFdTZfuQbW3L3Mh0FaF/R33Kx585DE6exX7hntCQ0Sj5Zb+RjzFkpKTWz7hbjTHM7L
	o2H81PIeEbQmdPbme35pG1Q40F2fwlsG+h3OPJ3LqTmFxaVyibnlbj8O8V7oGE4qIVV/nsPxAPT
	Rh/LxQmTpN5nfnSdUopT8yZSV/IzZVkFR1qL3zwDpn23nfHWvvMf2uIrafy6TW0KjdDpgyTcj5+
	TVc64IR6a6cFP4YfB9IYE2By+YPsSg8oIwtCyb4qEqPZnnl8ofEI/qIjGBXWB4evzU3/aHA8K8k
	0IEhOcY9nZPLCWpdEbcCvTni24Fq3dmnk/SWX7XHwsKUXC7qopnG9a6jp2HSEdB+e3cAQNVKEJp
	LGp8b2wlHkOJ9KFInSmhAzwWfKkjEvNG/K9zOZmKfUcOjDSvDB8ZRFwr1/Nf6owdaoeqBxIpqtm
	ICmxVqurPNSFZ8oodbE20kJQhui6X70tOH7J9VaYYN1VAiri0YXOzEgdTocXaE0mRbqmiSISZTE
	CKqN/raBrsFds6kg98UlsaSPmK6diSRY61KubHoB99uvrEtM3JbjaGpSd2O94K0vPuj7XZcny72
	JaJJ2wKkLTeEvDikSECknoGAaNAGwt2oyBjnV9sngyOuqxKsUdZ1c2ieq+yDvYylP5bkJqjImd5
	C8xbdgQ==
X-Received: by 2002:a05:6214:262f:b0:923:e15b:d0 with SMTP id 6a1803df08f44-924363edde5mr3563176d6.7.1797366373518;
        Tue, 15 Dec 2026 12:26:13 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:13 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:49 -0500
Subject: [ndctl PATCH v2 3/7] daxctl: add unplug-memory to offline and
 remove memory atomically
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
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-3-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Offlining a system-ram device block by block and then unbinding kmem
leaves a window in which another agent (udev rules, auto_online_blocks)
can online a block again. The unbind then cannot remove that block and
the range stays in use until reboot.

When the kernel provides daxX.Y/state, writing 'unplugged' offlines
and removes all of the device's memory blocks in one operation, or
none of them. Add 'daxctl unplug-memory' to do that.

offline-memory keeps its documented behavior and leaves offlined
blocks present; scripts that hit the race can switch to unplug-memory.
The device stays in system-ram mode with no memory blocks until
'daxctl online-memory' adds them back. On kernels without the
attribute, unplug-memory fails and points at offline-memory.

Unplugging a node's last memory removes its sysfs directory, so treat
a missing node directory as zero blocks when the device is unplugged.
'daxctl list' likewise omits 'movable' for a device with no blocks.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/daxctl/daxctl-unplug-memory.txt | 76 +++++++++++++++++++++++++++
 Documentation/daxctl/meson.build              |  1 +
 contrib/ndctl                                 |  2 +
 daxctl/builtin.h                              |  1 +
 daxctl/daxctl.c                               |  1 +
 daxctl/device.c                               | 75 ++++++++++++++++++++++++++
 daxctl/json.c                                 |  6 ++-
 daxctl/lib/libdaxctl.c                        | 12 ++++-
 8 files changed, 171 insertions(+), 3 deletions(-)

diff --git a/Documentation/daxctl/daxctl-unplug-memory.txt b/Documentation/daxctl/daxctl-unplug-memory.txt
new file mode 100644
index 0000000..842298d
--- /dev/null
+++ b/Documentation/daxctl/daxctl-unplug-memory.txt
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: GPL-2.0
+
+daxctl-unplug-memory(1)
+=======================
+
+NAME
+----
+daxctl-unplug-memory - Offline and remove the memory for a device that is in system-ram mode
+
+SYNOPSIS
+--------
+[verse]
+'daxctl unplug-memory' <dax0.0> [<dax1.0>...<daxY.Z>] [<options>]
+
+EXAMPLES
+--------
+
+* Unplug the memory
+----
+# daxctl unplug-memory dax0.0
+unplugged memory for 1 device
+----
+
+* Add the memory back and online it
+----
+# daxctl online-memory dax0.0
+onlined memory for 1 device
+----
+
+DESCRIPTION
+-----------
+
+Unplug the memory of a device that has been converted to the system-ram
+mode by writing 'unplugged' to /sys/bus/dax/devices/daxX.Y/state. The
+kernel offlines and removes all of the device's memory blocks in one
+operation: either every block is removed, or none are and the device is
+left as it was. Once the blocks are gone, other agents (udev rules,
+/sys/devices/system/memory/auto_online_blocks) have nothing to online.
+
+Online memory is offlined as part of the unplug. This differs from
+'daxctl-offline-memory', which leaves the offlined blocks present.
+
+The device stays in system-ram mode with no memory blocks, and
+'daxctl list' reports its 'hotplug_state' as 'unplugged'.
+'daxctl-online-memory' adds the memory back and onlines it. If the
+device is already unplugged, print a message and do nothing.
+
+This requires a kernel with atomic whole-device hotplug support for
+dax kmem devices (/sys/bus/dax/devices/daxX.Y/state). On other kernels
+the command fails; use 'daxctl-offline-memory' instead.
+
+OPTIONS
+-------
+-r::
+--region=::
+	Restrict the operation to devices belonging to the specified region(s).
+	A device-dax region is a contiguous range of memory that hosts one or
+	more /dev/daxX.Y devices, where X is the region id and Y is the device
+	instance id.
+
+-u::
+--human::
+	By default the command will output machine-friendly raw-integer
+	data. Instead, with this flag, numbers representing storage size
+	will be formatted as human readable strings with units, other
+	fields are converted to hexadecimal strings.
+
+-v::
+--verbose::
+	Emit more debug messages
+
+include::../copyright.txt[]
+
+SEE ALSO
+--------
+linkdaxctl:daxctl-online-memory[1],daxctl-offline-memory[1],daxctl-reconfigure-device[1]
diff --git a/Documentation/daxctl/meson.build b/Documentation/daxctl/meson.build
index 7699e69..60228ab 100644
--- a/Documentation/daxctl/meson.build
+++ b/Documentation/daxctl/meson.build
@@ -30,6 +30,7 @@ daxctl_manpages = [
   'daxctl-reconfigure-device.txt',
   'daxctl-online-memory.txt',
   'daxctl-offline-memory.txt',
+  'daxctl-unplug-memory.txt',
   'daxctl-disable-device.txt',
   'daxctl-enable-device.txt',
   'daxctl-create-device.txt',
diff --git a/contrib/ndctl b/contrib/ndctl
index cae4b1b..b06ce35 100644
--- a/contrib/ndctl
+++ b/contrib/ndctl
@@ -595,6 +595,8 @@ __daxctl_comp_non_option_args()
 	online-memory)
 		;&
 	offline-memory)
+		;&
+	unplug-memory)
 		opts="$(__daxctl_get_devs -i) all"
 		;;
 	*)
diff --git a/daxctl/builtin.h b/daxctl/builtin.h
index a877944..d86fc8d 100644
--- a/daxctl/builtin.h
+++ b/daxctl/builtin.h
@@ -13,5 +13,6 @@ int cmd_disable_device(int argc, const char **argv, struct daxctl_ctx *ctx);
 int cmd_enable_device(int argc, const char **argv, struct daxctl_ctx *ctx);
 int cmd_online_memory(int argc, const char **argv, struct daxctl_ctx *ctx);
 int cmd_offline_memory(int argc, const char **argv, struct daxctl_ctx *ctx);
+int cmd_unplug_memory(int argc, const char **argv, struct daxctl_ctx *ctx);
 int cmd_split_acpi(int argc, const char **argv, struct daxctl_ctx *ctx);
 #endif /* _DAXCTL_BUILTIN_H_ */
diff --git a/daxctl/daxctl.c b/daxctl/daxctl.c
index 928814c..a060019 100644
--- a/daxctl/daxctl.c
+++ b/daxctl/daxctl.c
@@ -67,6 +67,7 @@ static struct cmd_struct commands[] = {
 	{ "reconfigure-device", .d_fn = cmd_reconfig_device },
 	{ "online-memory", .d_fn = cmd_online_memory },
 	{ "offline-memory", .d_fn = cmd_offline_memory },
+	{ "unplug-memory", .d_fn = cmd_unplug_memory },
 	{ "disable-device", .d_fn = cmd_disable_device },
 	{ "enable-device", .d_fn = cmd_enable_device },
 };
diff --git a/daxctl/device.c b/daxctl/device.c
index ade71ba..cd26de2 100644
--- a/daxctl/device.c
+++ b/daxctl/device.c
@@ -60,6 +60,7 @@ enum device_action {
 	ACTION_RECONFIG,
 	ACTION_ONLINE,
 	ACTION_OFFLINE,
+	ACTION_UNPLUG,
 	ACTION_CREATE,
 	ACTION_DISABLE,
 	ACTION_ENABLE,
@@ -121,6 +122,11 @@ static const struct option offline_options[] = {
 	OPT_END(),
 };
 
+static const struct option unplug_options[] = {
+	BASE_OPTIONS(),
+	OPT_END(),
+};
+
 static const struct option disable_options[] = {
 	BASE_OPTIONS(),
 	OPT_END(),
@@ -384,6 +390,9 @@ static const char *parse_device_options(int argc, const char **argv,
 		case ACTION_OFFLINE:
 			action_string = "offline memory for";
 			break;
+		case ACTION_UNPLUG:
+			action_string = "unplug memory for";
+			break;
 		case ACTION_DISABLE:
 			action_string = "disable";
 			break;
@@ -497,6 +506,7 @@ static const char *parse_device_options(int argc, const char **argv,
 	case ACTION_ONLINE:
 	case ACTION_DESTROY:
 	case ACTION_OFFLINE:
+	case ACTION_UNPLUG:
 	case ACTION_DISABLE:
 	case ACTION_ENABLE:
 		/* nothing special */
@@ -756,6 +766,50 @@ static int dev_offline_memory(struct daxctl_dev *dev)
 	return 0;
 }
 
+static int dev_unplug_memory(struct daxctl_dev *dev)
+{
+	struct daxctl_memory *mem = daxctl_dev_get_memory(dev);
+	const char *devname = daxctl_dev_get_devname(dev);
+	int rc;
+
+	switch (daxctl_dev_get_kmem_state(dev)) {
+	case DAXCTL_KMEM_UNKNOWN:
+		fprintf(stderr,
+			"%s: kernel lacks atomic hotplug (daxX.Y/state), use offline-memory\n",
+			devname);
+		return -EOPNOTSUPP;
+	case DAXCTL_KMEM_UNPLUGGED:
+		fprintf(stderr, "%s: memory already unplugged\n", devname);
+		return 1;
+	default:
+		break;
+	}
+
+	/* the kernel offlines and removes every block, or none */
+	rc = daxctl_dev_set_kmem_state(dev, DAXCTL_KMEM_UNPLUGGED);
+	if (rc < 0) {
+		fprintf(stderr, "%s: failed to unplug memory: %s\n",
+			devname, strerror(-rc));
+		return rc;
+	}
+
+	rc = daxctl_memory_num_sections(mem);
+	if (rc < 0) {
+		fprintf(stderr, "%s: failed to get number of memory sections\n",
+			devname);
+		return rc;
+	}
+	if (rc > 0) {
+		fprintf(stderr, "%s: %d memory section%s still present\n",
+			devname, rc, rc == 1 ? "" : "s");
+		return -ENXIO;
+	}
+	if (param.verbose)
+		fprintf(stderr, "%s: memory unplugged\n", devname);
+
+	return 0;
+}
+
 static int dev_resize(struct daxctl_dev *dev, unsigned long long val)
 {
 	int rc;
@@ -1091,6 +1145,9 @@ static int do_xline(struct daxctl_dev *dev, enum device_action action)
 	case ACTION_OFFLINE:
 		rc = dev_offline_memory(dev);
 		break;
+	case ACTION_UNPLUG:
+		rc = dev_unplug_memory(dev);
+		break;
 	default:
 		fprintf(stderr, "%s: invalid action: %d\n", devname, action);
 		rc = -EINVAL;
@@ -1202,6 +1259,7 @@ static int do_xaction_device(const char *device, enum device_action action,
 					(*processed)++;
 				break;
 			case ACTION_OFFLINE:
+			case ACTION_UNPLUG:
 				rc = do_xline(dev, action);
 				if (rc == 0)
 					(*processed)++;
@@ -1360,3 +1418,20 @@ int cmd_offline_memory(int argc, const char **argv, struct daxctl_ctx *ctx)
 			processed == 1 ? "" : "s");
 	return rc;
 }
+
+int cmd_unplug_memory(int argc, const char **argv, struct daxctl_ctx *ctx)
+{
+	char *usage = "daxctl unplug-memory <device> [<options>]";
+	const char *device = parse_device_options(argc, argv, ACTION_UNPLUG,
+			unplug_options, usage, ctx);
+	int processed, rc;
+
+	rc = do_xaction_device(device, ACTION_UNPLUG, ctx, &processed);
+	if (rc < 0)
+		fprintf(stderr, "error unplugging memory: %s\n",
+				strerror(-rc));
+
+	fprintf(stderr, "unplugged memory for %d device%s\n", processed,
+			processed == 1 ? "" : "s");
+	return rc;
+}
diff --git a/daxctl/json.c b/daxctl/json.c
index 8da91b1..cf81fe6 100644
--- a/daxctl/json.c
+++ b/daxctl/json.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 // Copyright (C) 2015-2020 Intel Corporation. All rights reserved.
+#include <errno.h>
 #include <limits.h>
 #include <string.h>
 #include <util/json.h>
@@ -79,7 +80,10 @@ struct json_object *util_daxctl_dev_to_json(struct daxctl_dev *dev,
 		if (jobj)
 			json_object_object_add(jdev, "total_memblocks", jobj);
 
-		movable = daxctl_memory_is_movable(mem);
+		/* an unplugged device has no zone */
+		movable = -ENXIO;
+		if (num_sections > 0)
+			movable = daxctl_memory_is_movable(mem);
 		if (movable == 1)
 			jobj = json_object_new_boolean(true);
 		else if (movable == 0)
diff --git a/daxctl/lib/libdaxctl.c b/daxctl/lib/libdaxctl.c
index df19c45..3a60f9a 100644
--- a/daxctl/lib/libdaxctl.c
+++ b/daxctl/lib/libdaxctl.c
@@ -1734,8 +1734,16 @@ static int daxctl_memory_op(struct daxctl_memory *mem, enum memory_op op)
 	}
 
 	node_dir = opendir(node_path);
-	if (!node_dir)
-		return -errno;
+	if (!node_dir) {
+		rc = -errno;
+		/* unplugging a node's last memory removes its directory */
+		if (rc == -ENOENT &&
+		    daxctl_dev_get_kmem_state(dev) == DAXCTL_KMEM_UNPLUGGED) {
+			dbg(ctx, "%s: unplugged, no blocks to count\n", devname);
+			return 0;
+		}
+		return rc;
+	}
 
 	/* Helpers may leave errno set even when a block is skipped. */
 	for (errno = 0; (de = readdir(node_dir)) != NULL; errno = 0) {

-- 
2.56.1

