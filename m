Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798094965;
	b=VFQwONraPDaZEer9mkZk7/pL2NBKbJE1iG5lpPVkT7lmQUBXwHfZd6zPGSOGk7S16Mgn
	 zz6VY4gUxFFiTRZlbb0w7qTV/dKRf/1Dd2JfgwJrqOJHMzwcaEwLws2cmAVMxJlDnED5W
	 WfSpUR4zNBSKUEOVXVOR2L7zW110iy7AzA1Hllxq2J3czjVb0o/EpKpTwaglAELBZkZFk
	 DwrSIfOSn85W/tG47yfucd91l1eVNSP25C9JQ8tRtsI9f/xXGis9RhQvbTwYqbQqGg7xw
	 /3HKW4oocOLEmp+WImeXnkZrHqqJbGCaGOQFF/BsVDB8pagNhBajeaFTe/pSe3dpXJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094965;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DR4x0ubBJpeN4iBH9auTluc7eBIJjhQHoPR4BgOwSS0=;
	b=krVLFuRqp7qo5ssBrrYNwPF0b67xY18QcVJcX+eyBV02XwC0Hew9Yd1qv5jgTd5Am6p/
	 c/RMqdjS54HM+XHjdzaLhJeYHw/aLB2ZRASlNSg1WOYMCe2R+KGQk71gAXY7A097Ijpe+
	 M+9DZS7QSkxgoVwFdI+eSsHkGjVYm0BHZZgds4JV67DXP4W72sIsBxmIZa1bieelQIJNS
	 S2tj9oZrrlfP7KRl1owlhT2Bjg92ZhZS4nwG719LO2XAONzM0tEE3QZ2pOQjVvvM1V7F0
	 G1CgZXuUBBobSIO4kK8Er5bfL8tFpCL2kNx3Gy/CN012jgbej/AyZTW2bE0EYgEHEbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKYPkUfu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34882606A31A;
	Thu, 24 Dec 2026 06:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKYPkUfu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798094964;
	b=w17Rcm2w4izSgTmWzdFjSwDLsZyJR+awy85mjPzTBPshlm5+W02UHbkhv+Iz9Sd9d7oT
	 bZ23fjH2PMW1CQ5kPmQLfHr4jQEogeuB/MdphVrOGTcL4DfkCHR0cpxzKrp/KEejQWMNC
	 S/25+LfxqPVLScKkZVxFBbsiSjV2GcIBpsuKmgG5B312Hr/wKBC6sLbUUr1gnBMc3u5y/
	 DGsnhTZGwDhyOBgFbDTPMRu3QT9LC/6GW+DZJDCbyrVFVSIQuyVc9DnOT2rkbdug32LoI
	 j0MPXZTALjdwBz2nJ40jMiKb+DzZnEP5EhgSeEgx4uKPJnVqN1TktTSlKQmvfQ9Hjmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798094964;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DR4x0ubBJpeN4iBH9auTluc7eBIJjhQHoPR4BgOwSS0=;
	b=ndCNxGssqmXddu8gS3YcM+9RSMQjJSK7EI0UwzUgu6XEIQ3hqVsRCeIxRtZsjcFsjrGr
	 CiZhoHjikA8Xu3IcdYBiXlCPo46mzzqSioVX+ChL5Mr9s15Tr48aAJjjG3qgdZjCPAw9y
	 KTG+x8uWgcz2uZ2Te+t1LVXJgfMZA3nrTqE4aPLXou6G5arRK/DnkWnfDgK1Vki8Getfe
	 58waY0PMF+uJekmal287AQTGrxbqDtXwIJsgX7WWp9GuiWClbvgbQx8FA0UuSpfQ386Zl
	 tRtBZOW6juW220Siv01aSTzd9P/Y9zC0CXUIzLVRJr1wCmKTwjrZgcC0C4IpTlAIwnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1306C1F000D9;
	Thu, 24 Dec 2026 06:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798094964;
	bh=DR4x0ubBJpeN4iBH9auTluc7eBIJjhQHoPR4BgOwSS0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BKYPkUfuPjxWPC0jNireezc9N01fjw5+E85Ro9sFPjy2SwxUspAbvQID4lAxywKh2
	 LgDtLSqJb93CDtAnCE9f8fm5exMZXGb3FfohhuXbBvT5i5hMgsWQ5Pb38OKUqt4Jrt
	 QL1cFsXp5zdqCRCsW9kb43NHNt/Oe90icS0W+EakLpWg2dy40yTRHltzZXSriM8+os
	 EltT+9vYS+auP9tKq0klEeROexmu8cuJ9Olnirs8JVMDt4MpSQmo/ltQow1cTPJsW+
	 QlQoLYQrubiYxhjhb79ASnFcGZmsESIJwOs3nbvyPalfN0M7RKYAhUXGIUumGIJVNk
	 QLijas325FOhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99BE2573C2;
	Thu, 24 Dec 2026 06:49:23 +0000 (UTC)
From: Shubhakar Gowda via B4 Relay <devnull+shubakargowdaps.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 06:49:19 +0000
Subject: [PATCH RFC v2] ACPI: NFIT: core: Finish the tracked scrub once ARS
 is idle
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
Message-Id: <20261224-nfit-ars-scrub-spa-v2-1-ca7450026645@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NzQ6CMBCEX4Xs2TW0AiaeTEh8AK+GQ2kXWCM/6
 QLREN7dgneP32RmvgWEPJPAJVrA08zCfRdAHyKwjelqQnaBQcc6U1or7Coe0XhBsX4qUQaDOqH
 EJSqNnU0hDAdPFb/30wfcbzkUv1Cm8kl23O62WsMy9v6zq2e1l/9ZZoUKT+fSURqEKqNr3Rp+H
 W3fQrGu6xeVouVwywAAAA==
X-Change-ID: 20261221-nfit-ars-scrub-spa-24e4d4150dc5
To: Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal@kernel.org>, Dan Williams <djbw@kernel.org>, 
 Ira Weiny <iweiny@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Len Brown <lenb@kernel.org>
Cc: nvdimm@lists.linux.dev, linux-acpi@vger.kernel.org, 
 Shubhakar Gowda <shubakargowdaps@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798094962; l=9002;
 i=shubakargowdaps@gmail.com; s=20261221; h=from:subject:message-id;
 bh=cp35B1qS25bBmJacHxPmg4Nc8lazbmtNoSN13zfqCog=;
 b=y4TFM0Wz93Vcjq7C666+i54ntCABLc2AQnC0Bx813E/oMdTBbLypJp5V1/+5DLl630fjCPLze
 SezgMz7egwMAHv5EoN2OxwScFCv+cg+nJS50SLVKhheHf51hTSM6oIt
X-Developer-Key: i=shubakargowdaps@gmail.com; a=ed25519;
 pk=XDfsxk/9EW/oYTxPllKS5sE2KyGwxHXWXFJQAO3cpq4=
X-Endpoint-Received: by B4 Relay for shubakargowdaps@gmail.com/20261221
 with auth_id=1947
X-Original-From: Shubhakar Gowda <shubakargowdaps@gmail.com>
Reply-To: shubakargowdaps@gmail.com
Content-Transfer-Encoding: 7bit

From: Shubhakar Gowda <shubakargowdaps@gmail.com>

A short scrub is started with ND_ARS_RETURN_PREV_DATA, which per ACPI
(Start ARS, Flags Bit[1]) makes the firmware "return data from a
previous scrub, if any, without starting a new scrub". ARS is system
scope and only the results of the most recent scrub are kept, so the
data returned can belong to a different SPA range than the one that was
requested. ars_complete() however only completes the scrub tracked in
acpi_desc->scrub_spa if the range reported by Query ARS Status overlaps
and covers that SPA, and otherwise leaves scrub_spa set.

On a platform with NVDIMM-N and two SPA ranges the firmware is busy
with its own ARS at nfit init time, so the scrubs are deferred to
acpi_nfit_scrub(). Afterwards Query ARS Status keeps returning range 2
(64G), the last scrub, even for the short scrub of range 1:

  ARS: range 1 ARS start short (0)    <- scrub_spa = range 1
  (ARS Status: range 2, 64G, status 0)
  ARS: range 2 ARS start short (0)    <- WARN, scrub_spa still range 1
  nd_region region1: scrub start while range 1 active
  WARNING: drivers/acpi/nfit/core.c:__acpi_nfit_scrub+0x37a/0x3a0 [nfit]

so the next ars_start() trips dev_WARN_ONCE() (fatal with
panic_on_warn), and NVDIMM_REVALIDATE_POISON is never sent for the
region of range 1.

__acpi_nfit_scrub() only gets past its -EBUSY and -ENOSPC checks when
ARS is not running anymore, so a scrub started by the kernel is over
even if its results could not be matched to scrub_spa. Finish the
tracked scrub at that point, with the same bookkeeping and notification
as ars_complete() (factored out into ars_finish()), instead of carrying
it over to the next ars_start().

Only do so if the status query succeeded (or reported that no ARS has
run yet). On any other error nothing is known about the state of ARS, so
leave scrub_spa alone as before. This also makes ars_complete_all()
redundant, as it could only ever act on scrub_spa: remove it.
ars_complete(), which still checks the reported range, is kept for the
synchronous short scrub in ars_register().

This patch and its analysis were produced with the help of an AI coding
assistant (Devin).

Fixes: d3abaf43bab8 ("acpi, nfit: Fix Address Range Scrub completion tracking")
Signed-off-by: Shubhakar Gowda <shubakargowdaps@gmail.com>
---
Still sending as RFC: I could reproduce this on one platform only. The
other platform I tried reports the requested range for short scrubs and
never hits it; it was checked with a test shim that emulates the first
platform's behaviour. The explanation in the commit message comes from
debug traces and the ACPI Start ARS / Query ARS Status description. I
have not tested panic_on_warn or other firmware.

A smaller alternative would be to only clear acpi_desc->scrub_spa at the
same place (8 added lines). It silences the warning as well but does not
send NVDIMM_REVALIDATE_POISON for the unmatched range, so I preferred
finishing the scrub through the common helper. Happy to switch if you
prefer the smaller change.
---
Changes in v2 (thanks to the automated sashiko review of v1):
- Only finish the tracked scrub when the status query succeeded or
  returned -EAGAIN (no ARS this boot). Other query errors (-EIO, -ENOMEM)
  do not show that ARS is idle, so the scrub is not finished there.
  v1 could send NVDIMM_REVALIDATE_POISON and drop scrub_spa while a scrub
  was still running.
- Removed ars_complete_all(): it could only ever act on scrub_spa, so it
  is redundant next to the new check. ars_complete(), which still checks
  the reported range, is kept for the synchronous short scrub in
  ars_register().
- Added lockdep_assert_held() to ars_finish().
- Dropped the Link: tag (not publicly readable) and moved the test
  results out of the commit message.
- Rebased onto current mainline.

Testing. The shim is a test-only module parameter that overwrites the
range reported by Query ARS Status, to emulate firmware that returns one
global previous result (the real firmware of platform B does not):
- Platform A (2 ranges, reproduces on stock): module reload and cold boot
  cycles. Stock: "scrub start while range 1 active" in 3/3 runs (200 s
  after reload). v2: 0/4 runs, all ranges started and completed, scrub
  idle at the end (455-645 s).
- Platform B (12 ranges) with the shim: stock warned (1/1), v2 did not
  (0/1; 26 scrubs started and 25 completed when the 30 minute window
  ended). With the shim plus an injected -EIO from Query ARS Status while
  a scrub is tracked, v2 sent no completion while the error lasted,
  exactly like stock; the warning that stock gives when the next range is
  started follows as before.
- nfit_test in a VM (PROVE_LOCKING), one boot per case, same test hooks:
    case             stock           v1                 v2
    no error         6/6 complete    6/6 complete       6/6 complete
    range mismatch   WARN, 0 compl.  6/6, no WARN       6/6, no WARN
    -EIO while busy  WARN, 0 compl.  6 compl. DURING    0 compl., WARN
                                     the error (wrong)  (same as stock)
  After clearing the error and requesting a rescan, v2 behaves like
  stock.
- ndctl v84 unit tests on nfit_test, stock vs v2: identical results.
  create, inject-smart, monitor, label-compat, max_extent_ns, track-uuid,
  sector-mode, btt-check, rescan-partitions, pfn-meta-errors and
  btt-pad-compat pass; clear, pmem-errors, inject-error, btt-errors,
  nfit-security and daxdev-errors fail identically on both in the VM
  used; libndctl, dsm-fail and ack-shutdown-count-set are skipped.
- W=1 build of drivers/acpi/nfit clean, checkpatch --strict clean.
- Link to v1: https://patch.msgid.link/20261221-nfit-ars-scrub-spa-v1-1-37bde524e16e@gmail.com
---
 drivers/acpi/nfit/core.c | 50 ++++++++++++++++++++++++++++--------------------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/drivers/acpi/nfit/core.c b/drivers/acpi/nfit/core.c
index 81f6a825f5d..6e1344a97ff 100644
--- a/drivers/acpi/nfit/core.c
+++ b/drivers/acpi/nfit/core.c
@@ -2434,13 +2434,29 @@ static int ars_get_status(struct acpi_nfit_desc *acpi_desc)
 	return cmd_rc;
 }
 
+static void ars_finish(struct acpi_nfit_desc *acpi_desc,
+		       struct nfit_spa *nfit_spa)
+{
+	struct nd_region *nd_region = nfit_spa->nd_region;
+	struct device *dev;
+
+	lockdep_assert_held(&acpi_desc->init_mutex);
+
+	acpi_desc->scrub_spa = NULL;
+	if (nd_region) {
+		dev = nd_region_dev(nd_region);
+		nvdimm_region_notify(nd_region, NVDIMM_REVALIDATE_POISON);
+	} else {
+		dev = acpi_desc->dev;
+	}
+	dev_dbg(dev, "ARS: range %d complete\n", nfit_spa->spa->range_index);
+}
+
 static void ars_complete(struct acpi_nfit_desc *acpi_desc,
 		struct nfit_spa *nfit_spa)
 {
 	struct nd_cmd_ars_status *ars_status = acpi_desc->ars_status;
 	struct acpi_nfit_system_address *spa = nfit_spa->spa;
-	struct nd_region *nd_region = nfit_spa->nd_region;
-	struct device *dev;
 
 	lockdep_assert_held(&acpi_desc->init_mutex);
 	/*
@@ -2470,13 +2486,7 @@ static void ars_complete(struct acpi_nfit_desc *acpi_desc,
 	} else
 		return;
 
-	acpi_desc->scrub_spa = NULL;
-	if (nd_region) {
-		dev = nd_region_dev(nd_region);
-		nvdimm_region_notify(nd_region, NVDIMM_REVALIDATE_POISON);
-	} else
-		dev = acpi_desc->dev;
-	dev_dbg(dev, "ARS: range %d complete\n", spa->range_index);
+	ars_finish(acpi_desc, nfit_spa);
 }
 
 static int ars_status_process_records(struct acpi_nfit_desc *acpi_desc)
@@ -2810,17 +2820,6 @@ static int ars_register(struct acpi_nfit_desc *acpi_desc,
 	return acpi_nfit_register_region(acpi_desc, nfit_spa);
 }
 
-static void ars_complete_all(struct acpi_nfit_desc *acpi_desc)
-{
-	struct nfit_spa *nfit_spa;
-
-	list_for_each_entry(nfit_spa, &acpi_desc->spas, list) {
-		if (test_bit(ARS_FAILED, &nfit_spa->ars_state))
-			continue;
-		ars_complete(acpi_desc, nfit_spa);
-	}
-}
-
 static unsigned int __acpi_nfit_scrub(struct acpi_nfit_desc *acpi_desc,
 		int query_rc)
 {
@@ -2851,7 +2850,16 @@ static unsigned int __acpi_nfit_scrub(struct acpi_nfit_desc *acpi_desc,
 				query_rc);
 	}
 
-	ars_complete_all(acpi_desc);
+	/*
+	 * ARS is idle (-EBUSY and -ENOSPC returned above), so a scrub started
+	 * by the kernel is over even if its results could not be matched to
+	 * ->scrub_spa: a short scrub (ND_ARS_RETURN_PREV_DATA) may return the
+	 * results of an earlier scrub of a different range. Do not do this
+	 * if the status query itself failed, as then nothing is known about
+	 * the state of ARS.
+	 */
+	if (acpi_desc->scrub_spa && (!query_rc || query_rc == -EAGAIN))
+		ars_finish(acpi_desc, acpi_desc->scrub_spa);
 	list_for_each_entry(nfit_spa, &acpi_desc->spas, list) {
 		enum nfit_ars_state req_type;
 		int rc;

---
base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
change-id: 20261221-nfit-ars-scrub-spa-24e4d4150dc5

Best regards,
--  
Shubhakar Gowda <shubakargowdaps@gmail.com>


