Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366373;
	b=2lSa7WWyl1lBr+Tms4ggkeaK4zHYyHZxILyxlGZcGR5Qku/nr+SlVt/yygC4SZK2X2EC
	 gV9v/fcTGyeh4WTHmfPPcfJ+DgOnownzwH5b+EiK5qjqoPhGNUIxn6qNKYfzVL3znnu6t
	 hJ+rcjbhCzd8OsdTT0ho/RJTGRaCCxQNYjS38Any/He0aHc41j/boKyM/55t756y4Gc4y
	 84kioArswZzBYg++Ki40eueFaKeKHrP9blgLMIGbuhp2FfVG5D0HA2w1iBRCoTEbHusHW
	 nyufJnRJBUBw4RlT0ud1GovN4fIqRulh5eD6mQMFWM7nFHm/gLVnNXvv3b9sKpBzbNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=QJMah3IsnOAlRgK8xoN0pFL14h1EO1YqnBw+0kM4ETY=;
	b=4JwmThRKzPbEjhmULxL0miWujLrv2DntGDpDzuT5DxAego0AwSTsBgNAh0fpKtsBPC0T
	 4CRUGKpomlIGxYcAFrxcpyoLxcfC3nMVm/QjPgt9ccLzigdPPeZh8r3qeRZ/gOSx8HLtR
	 B70D4LSF0nud9A2Ifsy3TGCOdXnmrv2m90lM5M1JWIN7UqGDQihhCpk3Itj60pBqZV21u
	 TcDa+YtDI0kNvETjCvJ1aNLO6wB7G0ItX0r82Uz0N+CnEKoAb2SuWsZ9WFDqjbfFjvb2T
	 sI2QLfnINAQZpuew0mmSGxYsX6h2966ve5A+c79BpCXuolhpK8W8fLPxG8Ioi6bsFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=dFz7n+rT;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6F4606A31D
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 20:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B6F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=dFz7n+rT
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92123971d1bso9631426d6.1
        for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 12:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366372; x=1797971172; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QJMah3IsnOAlRgK8xoN0pFL14h1EO1YqnBw+0kM4ETY=;
        b=dFz7n+rT6vZ7PP7jc/Xj77kYrIUf5USf8tMbjAfmBh5N+rU2Fr+9th23nRznSk9muN
         sTJSFZEpFOJj52aOckWD20mOMS4+dQ6P2iFP3HdweLJwCQwym0KLinP5zDaPn8CrdEil
         +i29FIdiDp1sVj1iJ1rio1jqGzL6B5NtL4jYIT5O+aPe4BDQDKmqkk70bCyQm7q7Yn3e
         GxF9CagSQEHM5qciErFOjla7EUku88OkIJTu0OqcEWkXBbFupuIHRebxMeRzfJ0z+4g7
         UTOWUyI4DGpI7R+eafFYjqCfTlp4rmk9QBeoaZlj5szaFytuSCEG+xjcwvQ8tb2mvRJU
         bryw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366372; x=1797971172;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QJMah3IsnOAlRgK8xoN0pFL14h1EO1YqnBw+0kM4ETY=;
        b=istnCQ2apWvVUK5AvZpUCpQ/L7NXaiT9rZUfnGjzLsNtGScJ4tK5NMNCqcEVA+8Ubr
         DOtmhxxF7xKzMTBsuAGqmUdvQEXyqorEB+p0iO5YNmv8zIzBngcn7vIaEGuyX9LV9dBU
         FkEBREaskvvNQca0HAAf7bJTKQWrzo/8QWBBNnD6OwXqgsncFYAsd6ajEAB8OzpaE8VU
         cHuktuqCa0uYyfxj7nm7JyO/Ak2umE4dATxEedwzTv/pSiqgPglyYVBx2htoKfkfXaIx
         jE9wIpI7C/QnB7haygSbz2u2MOX4tdaJTzGLvKJdPbCc8/CDZKkH6Y3E0E7W92o6Umao
         zMOQ==
X-Gm-Message-State: AB4q+uEULRpXP/Fej7GemjfoZrmGVxyoxpucP4/b+wJsveXSR3cwWroQ
	KHjw+thRK8fqCp3rD1gUvv7474S4PRepIf0dUwrWy4/kcPEj/ggOeNOUyDPpGC5DJ3A=
X-Gm-Gg: AZFdTZfVMRO6dwDmim8+lBQWCimh1t4Na/05T0iHcdND+F9Q7CzdXKtl8DqGqjgMnXT
	JL1DflX1FglgsDsj5W1uSNc3n1BAjilTyxoOjApfIy6XHX2I79S8XAVRrre4WWULScqDV2vmeNy
	ZME16pDuuOK63phQSK++ntSW89LAwYeBhR8UCF75m8ftxOLGys71BAqLlO4OPqoV4jJgpivZ0uO
	DGb/5RLGJXxVoSPTRDS3VHvMCMW5JsM+J+GFuit/7yXrtbPwZSJ0udo0azJf6+LYDBnDraUvbVb
	TuD8PAMDKmkVNDBnobraOVqSKGiw2YKof9KsfL5Uz/0OzwC64Fud6xKu92QflOMnN4wMrcQdj8b
	gx93Az6SDeXJWE44kUbmXlFO2EDnhIwiTSm1+XTgw39d+GU8KBB+Rv1hD3Gr5SN9G34bv2vbEj3
	tTlJhQOMrftvXB73uI7FR6lV8VCu0wpoglSlLqVtC8K+gyr4NBHw6L/eWmE1Zw4/+yyYc96Duk4
	gZ9sUf00dbOWcWQ8b7QgnKftkPGyOb48Qw+Wi9kIatBk6Uphb42tHmyPlJN6B3eIq4I83W4aARx
	VID/Ohrcwwb3IV1wl0jajOoDvOiGAzIyehU8DLbTpLZP4zz3quKkgJmf1sEoiueGmlBPONlgYs+
	xEBqrYQ==
X-Received: by 2002:a05:6214:5909:b0:923:b677:d3b8 with SMTP id 6a1803df08f44-924358bcafemr7632386d6.25.1797366371978;
        Tue, 15 Dec 2026 12:26:11 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:11 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Subject: [ndctl PATCH v2 0/7] daxctl: use dax kmem atomic whole-device
 hotplug
Date: Tue, 15 Dec 2026 15:25:46 -0500
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/0WOsQ6CMBRFf6V5s4/QUtAwaVwcHdyMQ22fUgVq2
 oIYwr8bZHC6N/cM544QyFsKULIRPPU2WNdCycSKga5Ueye0BkoGIhUFFzxHowYda+wCzRWfDTW
 oomusxnflakJDvdWEqVlLTibjmzyFFYOXp5sdfqYztEbHel6Pu9P+AJeFh+76IB1n3cxu3jUYK
 0/q/yDlheBSyE0iZSbkGjneXef9Z7tE0lKEafoCojSOt9cAAAA=
X-Change-ID: 20261215-daxctl-use-dax-kmem-atomic-whole-device-0d741ed31850
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Use Linux 7.3's dax_kmem daxX.Y/state interface (2a6f2aef1126) to
plug and online or unplug a whole device atomically. This avoids
racing udev or kernel auto-online block by block, especially between
offlining memory and unbinding kmem.

Use the interface in online-memory and when reconfiguring to devdax.
Keep offline-memory's existing behavior: it leaves the blocks present.
Use the new unplug-memory command to offline and remove them together.

On older kernels, existing commands keep their per-block paths.

'daxctl list' now reports 'hotplug_state' when the kernel exposes
it, or 'inconsistent' when the blocks disagree.

Onlining a device that kmem added offline requires an unplug and
re-add. If the re-add fails, retry online-memory to recover. On a
multi-range device, kernel success does not guarantee every range
was added.

Passed test/daxctl-devices.sh on a QEMU NVDIMM guest (Linux 7.4-rc7).
Also verified that atomic --no-movable writes 'online_kernel' and
that per-block fallback rejects a mixed-zone result. In earlier v2
testing with the attribute removed, the original cases passed and the
new case failed as expected, or skipped with a pre-7.3 version override.

This series applies on top of the three libdaxctl zone fixes:
https://lore.kernel.org/linux-cxl/20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net/

v1: https://lore.kernel.org/r/20261016214248.443247-1-gourry@gourry.net/

Changes in v2:
- 0/7: rebased on top of other --no-movable fixes 
- 2/7: Write 'online_kernel' for --no-movable so auto-movable cannot
  choose ZONE_MOVABLE (Alison, v1 2/6).
- 3/7: Replace v1's offline-memory behavior change with unplug-memory
  so existing scripts still leave blocks present (Alison).
- 4/7: Unplug before unbinding kmem in reconfigure-device to close
  the teardown race without script changes.
- 6/7: Document the check-before-unplug race window and failed re-add;
  show hotplug_state in list examples (Alison).
- 7/7: Run the new case last, require state on 7.3+, and exercise stale
  states; check block removal in sysfs (Alison).

---
Gregory Price (7):
      libdaxctl: add dax kmem atomic hotplug state accessors
      daxctl: online whole-device memory atomically when available
      daxctl: add unplug-memory to offline and remove memory atomically
      daxctl: unplug memory atomically when reconfiguring to devdax
      daxctl: report whole-device hotplug state in 'daxctl list'
      Documentation: describe atomic whole-device hotplug in daxctl man pages
      test/daxctl-devices.sh: cover dax kmem whole-device hotplug state

 Documentation/cxl/cxl-list.txt                     |   3 +-
 Documentation/daxctl/daxctl-list.txt               |  24 +++
 Documentation/daxctl/daxctl-offline-memory.txt     |   7 +-
 Documentation/daxctl/daxctl-online-memory.txt      |  12 +-
 Documentation/daxctl/daxctl-reconfigure-device.txt |  10 +
 Documentation/daxctl/daxctl-unplug-memory.txt      |  76 ++++++++
 Documentation/daxctl/meson.build                   |   1 +
 contrib/ndctl                                      |   2 +
 daxctl/builtin.h                                   |   1 +
 daxctl/daxctl.c                                    |   1 +
 daxctl/device.c                                    | 210 ++++++++++++++++++++-
 daxctl/json.c                                      |  53 +++++-
 daxctl/lib/libdaxctl-private.h                     |   9 +
 daxctl/lib/libdaxctl.c                             |  71 ++++++-
 daxctl/lib/libdaxctl.sym                           |   6 +
 daxctl/libdaxctl.h                                 |  18 ++
 test/daxctl-devices.sh                             | 119 ++++++++++++
 17 files changed, 616 insertions(+), 7 deletions(-)
---
base-commit: 2c408592a373c93be2c111f13db8f160245a0781
change-id: 20261215-daxctl-use-dax-kmem-atomic-whole-device-0d741ed31850

Best regards,
--  
Gregory Price (Meta) <gourry@gourry.net>

