Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338349;
	b=OvoWnYiPlDgvWHpLNZaa2Mq+Q/A0ngY0rL5Ibk6+vlI+NGpMm/U5IR2VcHPno2z4E8MD
	 3OtIDmp6HDAASegM01EcqR28Swq1wYCRsfNpouChi0FPf60RSWoMF+f152HrjwOE+tAMK
	 DXnLlVMpVTnsY6wXO+eoZ5/gAowoIPbwMDxQJi85o3oXCrn4qtwXQb28v+Fw5NAclVnM3
	 wzazM8rB2bsREUfhnuDVwmoWvKd7nPDObbnwpFelBLHEHMMif7KROph3gow1Z8zYCken6
	 vxDWAeeSBe+vgsbaoqHTzxVT3Td0NdyO6gxZkE4tGY6Xg65lcOA/JQ6UB+TOeXO4Xdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UPXMYjaYN2saBk+LkAW5dQIogjuXZTueFRjHb8mqFeI=;
	b=twvSUk7f5x6RPh5gByo1ZXQw/TwLYDmwXH5NEDBDdack3nRDfJ+owXnMgVTbpcKCr/2T
	 KF8DlLeqmuRA6q7FprnhDcxk2tXdKt8u4G4b/4PafKRqfmKKC943swR0/+tzb1Pos5J33
	 07kcokqX/2bxnvTfbJOhQIz3Eaj7LXhkORouVoy9PNfUFcOqOpD0YUDpu3RY0TlYthTEM
	 e/hxkaRxBOBM21yWgg9bdec2VuLlnPsj7+XMZMT/zg2Xdn7s6Z8c/GQ7LlvE/lmEzQ/86
	 1yXbV++rPCnUDNkW8uEYJZS+UlNaMrvlVgzH1RDLv6uT8YtxTd/bk7uzDsBIf59uSTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KXjgdAu+;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BBB606A32D
	for <nvdimm@lists.linux.dev>; Thu,  3 Dec 2026 22:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7BBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KXjgdAu+
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-843b6f8e2c7so547339a34.1
        for <nvdimm@lists.linux.dev>; Thu, 03 Dec 2026 14:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338348; x=1796943148; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UPXMYjaYN2saBk+LkAW5dQIogjuXZTueFRjHb8mqFeI=;
        b=KXjgdAu+lhtVpwf4qXp4DziTu4IB60JblB2doVmnAgobB1ABw8ibkizC/ApBNbhnHS
         nS8OdUMSfiE/tU1DE3fsoHcmt81oG5cFZm55jvfUZXGbNM78S7td+TQrChEeJ9dp4Bz3
         JZcz5SAJbQhoa/yhFCIT9n7vJBBu5fc9ZGNGeYdZMIquL9RiYiRwLrUM7Y3fJfz9DoXl
         vJ6te9sQUZWH+n94zr3PivYPyfDsC8kEHq5PGc8ZC7X0YgS25FSeRkQAeLS0tvNAXNzk
         NwkRwq6n3JI53gnxZdOtQRmZlVVynPvj9yEUyXSfWeuy4veD/MItLzFw30p1KNt3+sP3
         t7OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338348; x=1796943148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPXMYjaYN2saBk+LkAW5dQIogjuXZTueFRjHb8mqFeI=;
        b=aJnKZA/HVKLJSb+EcbjZimeAxXjAlUZWPJdmTdzLxbuYy42cFlFPzQclMDnAPQUT6O
         14BNjN/pw/+X0XQoUg+qQ1rXQJPIIv8oL/RgO/tyTZXkNkzEI9xtt7ZSrL4y4iExfT+C
         ZJUbE34yog9nDqxNRP3fMDxeVdX4VZYG7ohFxSPV8vaw00RYd7cZmJ5egf2zfc0LKv85
         NhNEFxCxWq4t4TJu6Vi+g8cEemGLwivCdP21JKtc1lJ4pDkI5Mcc9EDoSdEwjwCAoUfj
         i+M2p3k0kwSsNrGMYTOPRVBAgZj4EcjmWl64HP5tHZpExvMfNSe9UjAGS1ZmPcfLoud1
         NYWQ==
X-Forwarded-Encrypted: i=1; AL+hErFkuOLDzwnkyMtCD0DRrFlpG7YbkG6V7hzxXzU1Brvcz3Jm9ByIhtQPlQsXScee7sKfL2JMIHA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Fnw1pTga9aYdbqw6za/Jk/pOBR+lidMh7QZHWTmnC8kwNDNcF
	kaWxl3YYaxdWuyKrpCK7G227rZXk7HBnWBEHxvNj60RsvpsyMOA/MJA3
X-Gm-Gg: AZFdTZd7bxI+vYnVHTN60e0zllnQrLkzKK+F5ua2rPNG71DCryr6kFv60WErxJASBmC
	nuajmHQkWVhLGVrbCObLA67EdKiznTNIpqnKwri7bYrekNSdxAXJAFXJ74PX1PJzbIu/smRkqqA
	XMzZlSin3hWJsvzirztkKIH6t0BaC8MMNBFFO8VqzvnTwgs3n6cRxJqBTlewJ6laPeZn4R1oflr
	liVFWpiLevn7vL17I6dBTY2c2sSWKZQ9bMOcmBhD2X38nHzkUpao3bEYdgNcebQK567/gT1c+1Z
	HB4zTg7ATdn/sBIzW8RV+ZPhxW8QpZZFgBwv5AXB9NzxQ054hLhFALUMyI3vC+XxDrz2vJNUK9M
	9/NzqwDgJ5gDpZpv7/Sk1CfPj/ml2sKvytKOp2ElQTisY+zAJnk/0mWKKKtkXvWMlVxO872VfF1
	frc4Um4o9vuBroGYzGexuJNBc5PrPOfj1H7h1yolwumS5ItZPHdYy7geKbCINu6+Bi2HsVFZ49I
	xZDtbLlu0LHTlBD1+5hVMvE/kC+ydjOBPQJxGfU10B7irJ3hvAk9e1whj+X2QpQPvnC6DQOsb0g
	Y/ij+dJNG8uqfhHdeeAp6bo=
X-Received: by 2002:a05:6820:1382:b0:71b:911c:9d67 with SMTP id 006d021491bc7-71bf2063660mr118621eaf.42.1796338347699;
        Thu, 03 Dec 2026 14:52:27 -0800 (PST)
Received: from ise-alpha ([2620:0:e00:550a:642:1aff:fee8:511b])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm434226a34.16.2026.12.03.14.52.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:52:27 -0800 (PST)
From: Zijie Zhao <zzjas98@gmail.com>
X-Google-Original-From: Zijie Zhao <zijie4@illinois.edu>
To: Alison Schofield <alison.schofield@intel.com>
Cc: Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Ira Weiny <iweiny@kernel.org>,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org
Subject: [ndctl PATCH] test/security.sh: Test that malformed security commands are rejected
Date: Thu,  3 Dec 2026 16:52:25 -0600
Message-ID: <20261203225225.2972551-1-zijie4@illinois.edu>
X-Mailer: git-send-email 2.55.0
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

From: Zijie Zhao <zzjas98@gmail.com>

ndctl always writes complete commands to the nmemX/security attribute,
so the security tests never exercise the kernel's own checking of that
input. Add a test that writes commands with a missing key id, with a
key id longer than 10 characters, and with extra fields directly to the
attribute, and checks that each write fails with EINVAL and leaves the
DIMM's security state unchanged.

Run it before the freeze test, which must stay the last nvdimm security
test, and renumber the tests after it.

Without the kernel fix [1], nfit-security.sh and cxl-security.sh fail
in the new test: "update 12345678901" fails with ENOKEY instead of
EINVAL. With it, both pass.

[1] https://lore.kernel.org/all/20261203-b4-l936-v2-v2-1-75186c6af4aa@gmail.com/

Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The test was written with the help of an AI coding assistant
(Claude Opus 5.5). I have reviewed it.

 test/security.sh | 58 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 52 insertions(+), 6 deletions(-)

diff --git a/test/security.sh b/test/security.sh
index d3a840c..cc172eb 100755
--- a/test/security.sh
+++ b/test/security.sh
@@ -158,9 +158,53 @@ test_4_security_unlock()
 	remove_passphrase
 }
 
+# Write a malformed command to the security attribute and expect EINVAL.
+# ndctl only sends complete commands, so this exercises the kernel's own
+# argument checking.
+write_malformed()
+{
+	local attr="/sys/bus/nd/devices/$dev/security"
+	local out
+
+	if out="$(printf '%s\n' "$1" 2>&1 >"$attr")"; then
+		echo "'$1' was accepted, expected EINVAL"
+		err "$LINENO"
+	fi
+	if [[ "$out" != *"Invalid argument"* ]]; then
+		echo "'$1' failed with '$out', expected EINVAL"
+		err "$LINENO"
+	fi
+	sstate="$(get_security_state)"
+	if [ "$sstate" != "unlocked" ]; then
+		echo "Incorrect security state after '$1': $sstate expected: unlocked"
+		err "$LINENO"
+	fi
+}
+
+test_5_security_reject_malformed()
+{
+	local key
+
+	setup_passphrase
+	key="$(keyctl search @u encrypted nvdimm:"$id")"
+
+	# missing key ids
+	write_malformed "disable"
+	write_malformed "erase"
+	write_malformed "overwrite"
+	write_malformed "update $key"
+	# a single id longer than the old 10 character token limit
+	write_malformed "update 12345678901"
+	# extra fields
+	write_malformed "disable $key 0"
+	write_malformed "update $key $key 0"
+
+	remove_passphrase
+}
+
 # This should always be the last nvdimm security test.
 # with security frozen, nfit_test must be removed and is no longer usable
-test_5_security_freeze()
+test_6_security_freeze()
 {
 	setup_passphrase
 	freeze_security
@@ -178,7 +222,7 @@ test_5_security_freeze()
 	fi
 }
 
-test_6_load_keys()
+test_7_load_keys()
 {
 	if keyctl search @u encrypted nvdimm:"$id"; then
 		keyctl unlink "$(keyctl search @u encrypted nvdimm:"$id")"
@@ -242,17 +286,19 @@ echo "Test 3, security setup and erase"
 test_3_security_setup_and_erase
 echo "Test 4, unlock dimm"
 test_4_security_unlock
+echo "Test 5, reject malformed security commands"
+test_5_security_reject_malformed
 
 # Freeze should always be the last nvdimm security test because it locks
 # security state and require nfit_test module unload. However, this does
 # not impact any key management testing via libkeyctl.
-echo "Test 5, freeze security"
-test_5_security_freeze
+echo "Test 6, freeze security"
+test_6_security_freeze
 
 # Load-keys is independent of actual nvdimm security and is part of key
 # mangement testing.
-echo "Test 6, test load-keys"
-test_6_load_keys
+echo "Test 7, test load-keys"
+test_7_load_keys
 
 test_cleanup
 post_cleanup

base-commit: 15e932c4e1318a9608ad9b799ad83a32a8b5970d
-- 
2.55.0

