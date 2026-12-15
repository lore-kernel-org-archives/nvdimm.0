Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304522;
	b=WTcFypDTc3vI1cnxy6apU2W0N1C6lc4pgG8soRqoBYkzhsu4DlqnFy2/HnQ3Lbt+gF9h
	 PcQem8dL3XPG/Sq7dhXyEXHYTOvaftAB283F3Og8sjfBf83rc164IA2FXmEDN28Nqjrxi
	 oln2vd4ai9SDTkdI1aXqVV7nM+/t0gqBq5giiA8KCNR1dimrok5pU5uTHf6fXZ3POwoJb
	 PVbunLwOdlqubdi9vjZbd8Gg+hL/puTMsWzPpiO2eDJecxYnWxwqEQcoF3SOegj+zhHtB
	 100oGXjspQx86Hj3LY8vwXZ3PeHgZPRm2O8pksvarKigAsHpXWg+rlYKPOAC6t/cIqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JJv7nHl/SBvrlValo2Dhr7fSUjC1RMndNTDqOYYs8Wk=;
	b=px8PBKGWK3zwCzJl1Fu48LJk57WReSs2EgLB/A0w2DAstMSCLZjvi/Gyj1r4AFYHYgUy
	 0gNzQh94NnKJiY9yb9vdUGeLkCRvNtNMCl+tJviSk8WUqHXKWwffCBU2e4UimL+BN6g4x
	 Kgd5z+i8fMUU6704qN+r8pvHgw0Nw61Xc0FW1VQ+ijo6BKGDo8bG/HAEkTTZsKMa4boJc
	 ISQY2jZdCXSPTpownawT76yC9r8Z4GEE7ElGsZVYKH7Nk8+cd7A3W+jUXwFw6i8cbJdxZ
	 PszieqJCBAW7CiTgCQOX1b8iKPxZGch1k8elr6rhF/57+LB5xsZUe0xr1uNv2Lnd4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BJHHqkoV;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727FB606A329
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 03:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727FB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BJHHqkoV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797304522; x=1828840522;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=JJv7nHl/SBvrlValo2Dhr7fSUjC1RMndNTDqOYYs8Wk=;
  b=BJHHqkoVflDTVqo5Xd8W/p50FbLpc1bYFsUh9Px2Dl2W9Uj8HH6M92Cw
   GviEz52A6nV+nDwyftceyio1Kmf91Fuu0ycqwQSf2M8F1+FU2nk2OAxN/
   ZC3J546YWbcBY4EOHEHN30iYl9O+r8VRvDWsdlaaKmWeEY/nu+TmLtJQ4
   d6bSc9tn5mBxucrkkUt0xlIGz6kE7g4QTv2rhc57mG4J8ILoCEnQgNZTm
   ljZnZuzUOUGJOIzaQU5s2ZbMzXIwqBGj4CwWuLBMJDoyW0Q8e/NXp/UI8
   jrNLmRC7ZpxXCiRvoOp1EfbyIB97891EAZHLzv7SeP7/uVuw23il6/vIi
   Q==;
X-CSE-ConnectionGUID: CGjTyXfXTtO30IjIVxP0xQ==
X-CSE-MsgGUID: vStmDCHgQRKVYUWVszde+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6223638"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6223638"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 19:15:21 -0800
X-CSE-ConnectionGUID: dKi371WHQQuRo2vd9biYNQ==
X-CSE-MsgGUID: WSJNsPiBTceLuAgvngrvXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="18573666"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO localhost) ([10.125.110.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 19:15:20 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>
Subject: [ndctl PATCH 1/2] contrib: add missing Fedora Bodhi update script
Date: Mon, 14 Dec 2026 19:15:09 -0800
Message-ID: <2d8531035bc90dbe71a778c37eef2157351b2eb7.1797303947.git.alison.schofield@intel.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <cover.1797303947.git.alison.schofield@intel.com>
References: <cover.1797303947.git.alison.schofield@intel.com>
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

The Fedora release scripts document a step 05 that verifies the Koji
builds and submits the Bodhi updates for the stable branches, but the
script itself was never committed. Steps 03 and 04 end by printing a
command that does not exist in a fresh checkout, so the documented
workflow cannot be followed past step 04.

Add 05-do_submit_updates as it was run for the v86 release.

Fixes: 548dc38e83d0 ("contrib: add Fedora release scripts")
Signed-off-by: Alison Schofield <alison.schofield@intel.com>
---
 contrib/fedora/05-do_submit_updates | 157 ++++++++++++++++++++++++++++
 1 file changed, 157 insertions(+)
 create mode 100755 contrib/fedora/05-do_submit_updates

diff --git a/contrib/fedora/05-do_submit_updates b/contrib/fedora/05-do_submit_updates
new file mode 100755
index 000000000000..4d3421a028cd
--- /dev/null
+++ b/contrib/fedora/05-do_submit_updates
@@ -0,0 +1,157 @@
+#!/bin/bash -eEx
+#
+# 05-do_submit_updates <version>
+#
+# PURPOSE: Verify the Koji builds from script 04 completed, then submit bodhi
+# updates for the stable branches.  Run this after all builds show green in
+# Koji (script 04 prints the URLs to watch).
+#
+# RUN FROM: upstream ndctl repo root
+#
+# TESTABLE WITHOUT SUBMITTING: run with --check to see what would be done:
+#   ./contrib/fedora/05-do_submit_updates --check vNN
+#
+# USAGE:
+#   ./contrib/fedora/05-do_submit_updates vNN              # all stable branches
+#   br=f44 ./contrib/fedora/05-do_submit_updates vNN       # one branch only
+#   num_stable=3 ./contrib/fedora/05-do_submit_updates vNN # match what 04 built
+#   bz=12345 ./contrib/fedora/05-do_submit_updates vNN     # attach a bugzilla
+#
+# ENVIRONMENT VARIABLES:
+#   br          - if set, only submit for this one branch
+#   num_stable  - number of stable branches (default: 2; match what 04 used)
+#   bz          - bugzilla number to attach to the bodhi updates (optional)
+#   rel         - RPM Release number (default: 1; only differs if the spec was
+#                 re-released at the same version, e.g. a spec-only fix)
+#
+# WHAT BODHI IS:
+#   Bodhi is Fedora's update gating system.  Submitting an update moves the
+#   build into 'updates-testing' so users can install and karma-test it before
+#   it reaches the stable repo.  This is what actually delivers the update to
+#   end users -- a Koji build alone does not.
+#
+# BRANCH NOTES:
+#   Bodhi updates are submitted for stable branches (fNN) only.  Rawhide/main
+#   is skipped: bodhi creates rawhide updates automatically when the build
+#   completes -- do not submit one manually.
+#
+# IF A BUILD IS NOT COMPLETE YET:
+#   This script checks each build in Koji before submitting anything and will
+#   tell you which builds are not done.  Wait and re-run.
+#
+# CHECK UPDATE STATUS:
+#   Bodhi: https://bodhi.fedoraproject.org/updates/?packages=ndctl
+#
+
+SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+# shellcheck source=common.sh
+source "$SCRIPTS_DIR/common.sh"
+
+# --- Argument handling ---
+check_only=false
+if [[ "$1" == "--check" ]]; then
+	check_only=true
+	shift
+fi
+
+ver="$1"
+: "${num_stable:=2}"   # how many stable branches (should match script 04)
+: "${bz:=""}"          # optional bugzilla number
+: "${br:=""}"          # if set, submit for only this one branch
+: "${rel:=1}"          # RPM Release number (almost always 1 for a new version)
+
+if [[ ! "$ver" ]]; then
+	printf "Usage: %s [--check] <version>  e.g. vNN\n" "$0"
+	printf "  --check: show what would be verified and submitted, do nothing\n"
+	exit 1
+fi
+
+# --- Pre-flight checks ---
+load_config
+preflight_check "$ver"
+
+# branch_list: the stable branches to operate on (or just $br)
+branch_list()
+{
+	if [[ $br ]]; then
+		printf "%s\n" "$br"
+	else
+		git -C "$DISTGIT" branch -r --list origin/f* | cut -d'/' -f2 | sort -Vr | head -"$num_stable"
+	fi
+}
+
+# nvr_for_branch: the expected build NVR, e.g. ndctl-85-1.fc44 for branch f44
+nvr_for_branch()
+{
+	local branch="$1"
+	printf "ndctl-%s-%s.fc%s" "${ver#v}" "$rel" "${branch#f}"
+}
+
+if $check_only; then
+	printf "Would verify these builds in Koji, then submit bodhi updates:\n"
+	while read -r branch; do
+		printf "  %s -> %s\n" "$branch" "$(nvr_for_branch "$branch")"
+	done < <(branch_list)
+	printf "Pre-flight checks passed (--check mode, stopping here).\n"
+	exit 0
+fi
+
+# --- Build the bodhi update command ---
+# Updates with a dot in the version (e.g. vNN.M) are bugfixes; others are enhancements.
+updcmd=("update" "--request=testing")
+if [[ $ver == *"."* ]]; then
+	updcmd+=("--type=bugfix")
+else
+	updcmd+=("--type=enhancement")
+fi
+
+notes="Update to ndctl $ver.
+
+See the upstream release notes for details:
+https://git.kernel.org/pub/scm/utils/kernel/ndctl/ndctl.git/tag/?h=$ver"
+
+updcmd+=("--notes=$notes")
+
+if [[ "$bz" ]]; then
+	updcmd+=("--bugs=$bz")
+fi
+
+# --- Step 1: verify every build is COMPLETE in Koji before submitting anything ---
+# This all-or-nothing check avoids submitting a partial set of updates.
+printf "Step 1: verifying builds in Koji...\n"
+not_ready=0
+while read -r branch; do
+	nvr="$(nvr_for_branch "$branch")"
+	state="$(koji buildinfo "$nvr" 2>/dev/null | grep -E "^State:" | cut -d':' -f2 | tr -d ' ')" || true
+	if [[ "$state" == "COMPLETE" ]]; then
+		printf "  OK:        %s (%s)\n" "$nvr" "$state"
+	else
+		printf "  NOT READY: %s (state: %s)\n" "$nvr" "${state:-not found}"
+		not_ready=1
+	fi
+done < <(branch_list)
+
+if ((not_ready)); then
+	printf "\nERROR: one or more builds are not complete in Koji.\n"
+	printf "Check: https://koji.fedoraproject.org/koji/packageinfo?packageID=ndctl\n"
+	printf "Wait for the builds to finish and re-run this script.\n"
+	printf "(If a build has a Release other than %s, re-run with rel=<N>.)\n" "$rel"
+	exit 1
+fi
+
+# --- Step 2: submit bodhi updates ---
+printf "Step 2: submitting bodhi updates...\n"
+while read -r branch; do
+	if [[ "$branch" != f* ]]; then
+		printf "  Skipping %s (rawhide/main gets its bodhi update automatically)\n" "$branch"
+		continue
+	fi
+	printf "  Submitting bodhi update for %s...\n" "$branch"
+	(cd "$DISTGIT" && fedpkg switch-branch "$branch" && fedpkg "${updcmd[@]}")
+done < <(branch_list)
+
+(cd "$DISTGIT" && fedpkg switch-branch main)
+
+printf "\nAll bodhi updates submitted.\n"
+printf "Check status at: https://bodhi.fedoraproject.org/updates/?packages=ndctl\n"
+printf "\nFinal step: ./contrib/fedora/06-cleanup\n"
-- 
2.37.3

