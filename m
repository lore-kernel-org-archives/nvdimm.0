Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304523;
	b=lPoeCiMep542ZdNuT6+2szz0dp4HG3TIn/il/z35yCBUvWjygWd6jxLeJ5nQoL28c9Am
	 JtLsezhjZ/T7E8QpcdYqYdJy+y8zMIuVAYofoyqBGG/rfnvT6aJ+MoeZsGdhITItw3By+
	 yjQXleb0Ibquhz1j4CRhyuyc3PERCr9WizMQQqVP+OVxZimUK/yaWE64FGQ0qd6/naPmX
	 ZAusDqxW1ri5ZBJyZJJHKTdtakgSnQN9Djx8k0HzlgRDUQl9s+BFBZoNQ29wZJBjHEnmh
	 qMzL1+KNcyR5WH/cuutU60ilqLYk0Tk7BOp6k1OPv84NVwZBI4RjhB8sDyeEj6lZFxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304523;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TMA085o39awE2LfIqPyMxndPQQX12uO4C0H1wCtF4l8=;
	b=LnCJMdyZMGNpfY6OQKzHvB7GiIhxlygdtz7Tg+EEiMiOk5ZbqiAcizQ4EftG8/Dx75PQ
	 paowa5bELCmopMKt7Xok0qR1DuAfJH2Q00uzU/IUwCjpAEu/mNM44ChRUAf/1yFimUKki
	 ptwoDsICrxBKVooMM89HmyDkiVO3Uv4U88IjLHDi1+4qOPIZd0Z2ppRmhQVWB0h94KI22
	 UlVWmgmME/mu2qY5X2MbMJSOxt2MKBdv2ZBb1qtgsgwNuG0gY2LUY/sS9MgR4EGIM3UHS
	 CgEo3EGI5cifugfnsL2AjGtD1uFHtduVK6iwSaKhEKRogJnFnLxfgpSzGIRpztiC/bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Rcp970l/";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214D5606A327
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 03:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214D5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rcp970l/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797304522; x=1828840522;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TMA085o39awE2LfIqPyMxndPQQX12uO4C0H1wCtF4l8=;
  b=Rcp970l/R9/6IVzSEDnwTuvX/DkLwjVr00UlmsFdS1gxCBaHeeeDX+Zi
   BxziF8lMN/Gx8XsGdcuNGBX1OBRUEOMjmUkCcZTwnPht6jzFcHLZXySXV
   dLzNAogyCq6MkCpdrHK5tj5MaItz87vk20mASEJzpDqS96lUv5EK4vchZ
   7aDiG5UOwxwjAEAqIroouAfDi6JrJpOrTW3/RqUDoD8nRPDi3X/lLA6ye
   meiFf6g7MBk/AtvkP0h3HBswVX2nm2UoIy4tVHdGhhqU/kGlPPObZzk3p
   UYRPTVrGtbEzUfGNlWrg+Tc4oeQGBlzErls5thnSruBnWsN725CDujpdn
   A==;
X-CSE-ConnectionGUID: BfPRDBhxRp2GioiXYKa7Bg==
X-CSE-MsgGUID: SrKxGFO8RvWLXjAKp48qfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6223639"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6223639"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 19:15:22 -0800
X-CSE-ConnectionGUID: eOv1ftSTR5KIV4eqXybpLQ==
X-CSE-MsgGUID: 0J/wvbOXRmeEM9YXRO/hCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="18573675"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO localhost) ([10.125.110.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 19:15:21 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>
Subject: [ndctl PATCH 2/2] contrib: improve Fedora release scripts
Date: Mon, 14 Dec 2026 19:15:10 -0800
Message-ID: <5cbcc482a5146a1d7da50ff413302df24d0d122c.1797303947.git.alison.schofield@intel.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make several improvements based on preparing the ndctl v86 Fedora
builds.

- Drop default shell tracing to make progress messages easier to follow.
- Preserve the original spec across failures and retries.
- Validate spec generation and changelog updates.
- Correct the checks for staged and unstaged changes in dist-git.
- Validate stable branch selection before building or submitting updates.
- Improve Koji task monitoring and error reporting.
- Report partial submissions and restore dist-git to main on failure.
- Drop obsolete cleanup steps and remove the release tarball.
- Update the documentation and clarify the scope of --check.

Signed-off-by: Alison Schofield <alison.schofield@intel.com>
---
 contrib/fedora/01-prep_build            | 187 +++++++++++---
 contrib/fedora/02-do_build_local_checks | 118 +++++----
 contrib/fedora/03-do_build_push         |  20 +-
 contrib/fedora/04-do_build_branches     | 304 +++++++++++++++++------
 contrib/fedora/05-do_submit_updates     | 120 ++++++---
 contrib/fedora/06-cleanup               |  40 ++-
 contrib/fedora/README.md                | 317 +++++++++++++++++-------
 contrib/fedora/common.sh                |  71 ++++++
 contrib/fedora/config.local.example     |   3 +-
 9 files changed, 870 insertions(+), 310 deletions(-)

diff --git a/contrib/fedora/01-prep_build b/contrib/fedora/01-prep_build
index 11e97fbf8dd9..7e2dab8c6756 100755
--- a/contrib/fedora/01-prep_build
+++ b/contrib/fedora/01-prep_build
@@ -1,4 +1,4 @@
-#!/bin/bash -eEx
+#!/bin/bash -eE
 #
 # 01-prep_build <version>
 #
@@ -11,14 +11,29 @@
 # by tag from GitHub, so the local upstream branch does not matter).
 # The dist-git clone must be on 'main' -- that is checked automatically.
 #
-# TESTABLE WITHOUT BUILDING: run with --check to verify setup only:
+# USAGE:
+#   ./contrib/fedora/01-prep_build vNN
+#
+# OPTIONAL CHECK: --check verifies config.local, that you are in the upstream
+# repo and that dist-git is on 'main', then stops before Kerberos, the
+# download or generating a spec:
 #   ./contrib/fedora/01-prep_build --check vNN
 #
+# FILES LEFT FOR 06-cleanup:
+#   ndctl-NN.tar.gz           - release tarball, in the upstream repo root
+#   ndctl.spec.src            - spec generated by Meson, in the upstream repo root
+#   $DISTGIT/ndctl.spec.orig  - unmodified copy of ndctl.spec from before the run
+#
+# RE-RUNNING: each run composes ndctl.spec afresh from ndctl.spec.orig, which
+# is never modified once made, so a re-run neither replaces the backup nor
+# adds a second %changelog entry.  WARNING: a re-run replaces ndctl.spec, so
+# any manual edits made to it since the last run are lost.
+#
 # AFTER THIS SCRIPT: Review ndctl.spec in the dist-git directory before
-# proceeding.  The spec should show the new Version, a bumped Release, and a
-# new %changelog entry.
+# proceeding (the commands are printed at the end).  The spec should show the
+# new Version, Release 1, and one new %changelog entry.
 # If something looks wrong, restore with:
-#   cp $DISTGIT/ndctl.spec.orig $DISTGIT/ndctl.spec
+#   cp "$DISTGIT/ndctl.spec.orig" "$DISTGIT/ndctl.spec"
 #
 # NEXT STEP: ./contrib/fedora/02-do_build_local_checks <version>
 #
@@ -42,8 +57,10 @@ if [[ ! "$ver" ]]; then
 	exit 1
 fi
 
-srcfile="ndctl-${ver#v}.tar.gz"
+UPSTREAM_ROOT="$(cd "$SCRIPTS_DIR/../.." && pwd)"
+srcfile="$UPSTREAM_ROOT/ndctl-${ver#v}.tar.gz"
 srcdir="ndctl-${ver#v}"
+src_spec="$UPSTREAM_ROOT/ndctl.spec.src"
 
 # --- Pre-flight checks ---
 # These run even with --check, so you can test your setup at any time.
@@ -57,6 +74,19 @@ if $check_only; then
 	exit 0
 fi
 
+# Scratch space for the extracted release and the spec being composed, and
+# the new spec staged in dist-git until it replaces ndctl.spec
+work="$(mktemp -d)"
+new_spec=""
+cleanup()
+{
+	rm -rf "$work"
+	if [[ $new_spec ]]; then
+		rm -f "$new_spec"
+	fi
+}
+trap cleanup EXIT
+
 # --- Kerberos authentication ---
 # Acquire a Kerberos ticket for Fedora if not already authenticated.
 # Reads the Fedora username from ~/.fedora.upn if present.
@@ -71,13 +101,13 @@ fi
 download_release()
 {
 	if ! wget "https://github.com/pmem/ndctl/archive/$ver.tar.gz" -O "$srcfile"; then
-		printf "ERROR: failed to download sources for %s\n" "$ver"
+		printf "ERROR: failed to download sources for %s\n" "$ver" >&2
 		exit 1
 	fi
 	# Re-verify Kerberos before going further -- needed for fedpkg new-sources
 	if ! klist | grep FEDORAPROJECT; then
-		printf "ERROR: not authenticated with FEDORAPROJECT.org\n"
-		printf "authenticate using 'kinit <user>@FEDORAPROJECT.ORG'\n"
+		printf "ERROR: not authenticated with FEDORAPROJECT.org\n" >&2
+		printf "authenticate using 'kinit <user>@FEDORAPROJECT.ORG'\n" >&2
 		exit 1
 	fi
 }
@@ -87,50 +117,127 @@ download_release()
 # We extract it here and save it as ndctl.spec.src for use in compose_spec.
 get_src_spec()
 {
-	tar xvf "$srcfile"
-	pushd "$srcdir" || exit 1
+	tar xf "$srcfile" -C "$work"
+	pushd "$work/$srcdir" || exit 1
 	meson setup build
 	meson compile -C build rhel/ndctl.spec
 	# Save extracted spec alongside the tarball (in upstream repo dir, not dist-git)
-	cp build/rhel/ndctl.spec "$SCRIPTS_DIR/../../ndctl.spec.src"
+	cp build/rhel/ndctl.spec "$src_spec"
 	popd || exit 1
-	rm -rf "$srcdir"
+}
+
+# --- Spec checks ---
+# changelog_line: set 'line' to the line number of the one %changelog
+# directive in a spec, or exit.  Mentions of it in comments do not count.
+changelog_line()
+{
+	local spec="$1" n rc=0
+	n="$(grep -c -E '^%changelog[[:space:]]*$' "$spec")" || rc=$?
+	if ((rc > 1)); then
+		printf "ERROR: could not read %s\n" "$spec" >&2
+		exit 1
+	fi
+	if [[ $n != 1 ]]; then
+		printf "ERROR: expected exactly one %%changelog line in %s, found %s\n" "$spec" "$n" >&2
+		exit 1
+	fi
+	line="$(grep -n -E '^%changelog[[:space:]]*$' "$spec")"
+	line="${line%%:*}"
+}
+
+# changelog_entries: print the number of %changelog entries after line $2
+changelog_entries()
+{
+	awk -v start="$2" 'NR > start && /^\* / { n++ } END { print n + 0 }' "$1"
 }
 
 # --- Compose the Fedora spec ---
 # Combines:
 #   - spec body (everything above %changelog) from the upstream spec (ndctl.spec.src)
-#   - %changelog section from the existing Fedora spec (ndctl.spec.orig)
-# Bumps the Version and Release fields using rpmdev-bumpspec.
-# All file operations happen inside DISTGIT.
+#   - %changelog section from the existing Fedora spec (ndctl.spec.orig), with
+#     a new entry added by rpmdev-bumpspec on a temporary copy
+# ndctl.spec.orig stays byte-identical to the spec it was copied from.  The
+# new spec is checked, then renamed over ndctl.spec, so a failure at any
+# point leaves ndctl.spec as it was.
 compose_spec()
 {
-	local src_spec="$SCRIPTS_DIR/../../ndctl.spec.src"
 	local orig="$DISTGIT/ndctl.spec.orig"
 	local out="$DISTGIT/ndctl.spec"
+	local bumped="$work/ndctl.spec.bumped"
+	local src_line orig_line bumped_line first old_entries new_entries
+	local version release
 
-	# Save the current dist-git spec as .orig before touching anything
-	if [ -f "$out" ]; then
-		mv "$out" "$orig"
+	if [[ -f "$orig" ]]; then
+		# Left by an earlier run.  It is still this release's starting
+		# point if that run stopped before replacing ndctl.spec, or if
+		# it replaced it and nothing was committed since.
+		git -C "$DISTGIT" show HEAD:ndctl.spec > "$work/ndctl.spec.head"
+		if ! cmp -s "$orig" "$out" && ! cmp -s "$orig" "$work/ndctl.spec.head"; then
+			printf "ERROR: ndctl.spec.orig matches neither ndctl.spec nor the ndctl.spec\n" >&2
+			printf "committed in dist-git; it may be left from an earlier release.\n" >&2
+			printf "Make sure ndctl.spec is the spec to start from, then remove the backup\n" >&2
+			printf "and re-run:\n" >&2
+			printf "  rm %s\n" "$orig" >&2
+			exit 1
+		fi
+		printf "Composing from the existing backup: %s\n" "$orig"
 	else
-		test -f "$orig"
+		if [[ ! -f "$out" ]]; then
+			printf "ERROR: %s not found\n" "$out" >&2
+			exit 1
+		fi
+		cp "$out" "$orig"
 	fi
-	rm -f "$out"
-	test -f "$src_spec"
+	if [[ ! -f "$src_spec" ]]; then
+		printf "ERROR: %s not found; the Meson spec step did not produce it\n" "$src_spec" >&2
+		exit 1
+	fi
+	changelog_line "$src_spec"
+	src_line="$line"
+	changelog_line "$orig"
+	orig_line="$line"
 
-	# Bump version and add a %changelog entry in the .orig file
-	rpmdev-bumpspec -c "release $ver" -n "${ver#v}" "$orig"
+	# Bump version and add a %changelog entry in a copy of the backup
+	cp "$orig" "$bumped"
+	rpmdev-bumpspec -c "release $ver" -n "${ver#v}" "$bumped"
 
-	# Find the line where %changelog starts in each file
-	local src_split
-	src_split="$(grep -n "%changelog" "$src_spec" | cut -d':' -f1)"
-	src_split="$((src_split - 1))"
-	local orig_split
-	orig_split="$(grep -n "%changelog" "$orig" | cut -d':' -f1)"
+	# It must have added exactly one new leading entry for this version
+	changelog_line "$bumped"
+	bumped_line="$line"
+	first="$(sed -n "$((bumped_line + 1))p" "$bumped")"
+	old_entries="$(changelog_entries "$orig" "$orig_line")"
+	new_entries="$(changelog_entries "$bumped" "$bumped_line")"
+	if cmp -s "$orig" "$bumped" || [[ $first != "* "*" - ${ver#v}-1" ]] ||
+		((new_entries != old_entries + 1)); then
+		printf "ERROR: rpmdev-bumpspec did not add one %%changelog entry for %s-1 to\n" "${ver#v}" >&2
+		printf "a copy of %s; the first entry is now:\n" "$orig" >&2
+		printf "  %s\n" "$first" >&2
+		printf "If the backup is already at version %s, inspect it with:\n" "${ver#v}" >&2
+		printf "  grep -E '^(Version|Release):' %s\n" "$orig" >&2
+		printf "  sed -n '/^%%changelog/,/^\$/p' %s\n" "$orig" >&2
+		exit 1
+	fi
 
 	# Take the spec body from upstream, append our %changelog
-	head -n +"$src_split" "$src_spec" > "$out"
-	tail -n +"$orig_split" "$orig" >> "$out"
+	new_spec="$(mktemp "$DISTGIT/.ndctl.spec.XXXXXX")"
+	head -n "$((src_line - 1))" "$src_spec" > "$new_spec"
+	tail -n +"$bumped_line" "$bumped" >> "$new_spec"
+
+	version="$(sed -n 's/^Version:[[:space:]]*//p' "$new_spec")"
+	release="$(sed -n 's/^Release:[[:space:]]*//p' "$new_spec")"
+	if [[ $version != "${ver#v}" || $release != "1%{?dist}" ]]; then
+		printf "ERROR: %s has Version '%s' and Release '%s';\n" "$src_spec" "$version" "$release" >&2
+		printf "expected one Version '%s' and one Release '1%%{?dist}'\n" "${ver#v}" >&2
+		exit 1
+	fi
+
+	if [[ -f "$out" ]]; then
+		chmod --reference="$out" "$new_spec"
+	else
+		chmod 644 "$new_spec"
+	fi
+	mv -f "$new_spec" "$out"
+	new_spec=""
 }
 
 # --- Main sequence ---
@@ -145,21 +252,25 @@ compose_spec
 
 # Upload the new tarball to the Fedora lookaside cache.
 # This also updates the 'sources' file and '.gitignore' in dist-git.
-(cd "$DISTGIT" && fedpkg new-sources "$OLDPWD/$srcfile")
+(cd "$DISTGIT" && fedpkg new-sources "$srcfile")
 
 cat <<- EOF
 
 	ndctl.spec has been composed in: $DISTGIT/ndctl.spec
+	The previous spec is saved, unchanged, in: $DISTGIT/ndctl.spec.orig
 
 	ACTION REQUIRED: Review the spec and confirm it looks correct:
-	  grep -E "^Version|^Release" $DISTGIT/ndctl.spec
+	  grep -E "^Version|^Release" "$DISTGIT/ndctl.spec"
 	  Expected: Version: ${ver#v}  Release: 1%{?dist}
 
-	  Also check the top %changelog entry looks right:
-	  head -30 $DISTGIT/ndctl.spec
+	  Check the new entry at the top of %changelog:
+	  sed -n '/^%changelog/,/^\$/p' "$DISTGIT/ndctl.spec"
+
+	  Review every change against the original:
+	  diff -u "$DISTGIT/ndctl.spec.orig" "$DISTGIT/ndctl.spec"
 
 	If something looks wrong, restore the original:
-	  cp $DISTGIT/ndctl.spec.orig $DISTGIT/ndctl.spec
+	  cp "$DISTGIT/ndctl.spec.orig" "$DISTGIT/ndctl.spec"
 
 	If it looks good, proceed with:
 	  ./contrib/fedora/02-do_build_local_checks $ver
diff --git a/contrib/fedora/02-do_build_local_checks b/contrib/fedora/02-do_build_local_checks
index 54482fec23ee..ca9fc699c7df 100755
--- a/contrib/fedora/02-do_build_local_checks
+++ b/contrib/fedora/02-do_build_local_checks
@@ -1,24 +1,23 @@
-#!/bin/bash -eEx
+#!/bin/bash -eE
 #
 # 02-do_build_local_checks <version>
 #
-# PURPOSE: Sanity-check the dist-git workspace state before committing or
-# pushing anything.  Verifies that ndctl.spec has been modified and that
-# the sources and .gitignore files have been staged by 'fedpkg new-sources'.
+# PURPOSE: Check the dist-git workspace state left by script 01 before
+# anything is committed or pushed: ndctl.spec differs from the index and has
+# nothing staged against HEAD, and 'sources' and '.gitignore' are staged as
+# modified (or added) against HEAD by 'fedpkg new-sources'.  This step runs no
+# build, and leaves the index and working tree as it found them whether it
+# passes or fails.
 #
 # RUN FROM: upstream ndctl repo root
 #
-# TESTABLE WITHOUT BUILDING: run with --check to verify setup only:
+# USAGE:
+#   ./contrib/fedora/02-do_build_local_checks vNN
+#
+# OPTIONAL CHECK: --check verifies config.local, that you are in the upstream
+# repo and that dist-git is on 'main', then stops before the workspace checks:
 #   ./contrib/fedora/02-do_build_local_checks --check vNN
 #
-# NOTE ON MOCK BUILDS: fedpkg mockbuild is intentionally skipped here.
-# Mock requires local environment setup (mock group membership, Fedora build
-# root configs) that is fragile and painful to maintain for a quarterly
-# workflow.  Script 04 runs a scratch build in Koji instead, which uses
-# Fedora's actual build infrastructure and is more reliable.  If the scratch
-# build fails, nothing will have been pushed to any stable branch yet, so
-# recovery is clean.  See README for details.
-#
 # If this script passes, the workspace is ready to commit and push.
 # If it fails, something went wrong in script 01 -- do not proceed.
 #
@@ -58,55 +57,78 @@ fi
 # These verify that script 01 completed successfully and left dist-git in
 # the expected state before we commit anything.
 
-trap "unwind" ERR
-unwind()
+# diff_status: set 'status' to the 'git diff --name-status' letter for one
+# dist-git path (empty if unchanged).  Exits on a Git error.
+diff_status()
 {
-	# If ndctl.spec was accidentally staged during a partial failure,
-	# unstage it so the workspace is back to a clean state
-	if git -C "$DISTGIT" ls-files --cached ndctl.spec | grep -q ndctl.spec; then
-		git -C "$DISTGIT" reset HEAD ndctl.spec
-	fi
-}
-
-# check_cached: verify a file is staged in the dist-git index.
-# sources and .gitignore are staged by 'fedpkg new-sources' in script 01.
-check_cached()
-{
-	local file="$1"
-	test -f "$DISTGIT/$file"
-	if [[ "$(git -C "$DISTGIT" ls-files --cached "$file")" == "$file" ]]; then
-		printf "  OK (staged):    %s\n" "$file"
-		return
-	else
-		printf "ERROR: Expected '%s' to be staged in dist-git but it is not.\n" "$file"
-		printf "Did 'fedpkg new-sources' run successfully in script 01?\n"
+	local out
+	if ! out="$(git -C "$DISTGIT" diff --no-renames --name-status "$@")"; then
+		printf "ERROR: 'git diff --name-status %s' failed in %s\n" "$*" "$DISTGIT"
 		exit 1
 	fi
+	status="${out%%$'\t'*}"
 }
 
-# check_modified: verify a file has unstaged modifications in dist-git.
-# ndctl.spec should be modified but not yet staged -- it gets staged in script 03.
+# check_staged: verify a file is staged as modified or added against HEAD,
+# and is present in the working tree.  A staged deletion is rejected, even if
+# the file was recreated in the working tree.
+# sources and .gitignore are updated and staged by 'fedpkg new-sources' in
+# script 01.
+check_staged()
+{
+	local file="$1"
+	diff_status --cached HEAD -- "$file"
+	case "$status" in
+	M | A)
+		if [[ -f "$DISTGIT/$file" ]]; then
+			printf "  OK (staged):    %s\n" "$file"
+			return
+		fi
+		printf "ERROR: '%s' is staged but missing from the dist-git working tree.\n" "$file"
+		;;
+	D)
+		printf "ERROR: '%s' is staged for deletion in dist-git.\n" "$file"
+		;;
+	"")
+		printf "ERROR: Expected staged changes to '%s' in dist-git but there are none.\n" "$file"
+		;;
+	*)
+		printf "ERROR: '%s' has an unexpected staged change (%s) in dist-git.\n" "$file" "$status"
+		;;
+	esac
+	printf "Did 'fedpkg new-sources' run successfully in script 01?\n"
+	exit 1
+}
+
+# check_modified: verify a file differs from the index and has nothing
+# staged against HEAD.
+# ndctl.spec is updated by script 01 and staged by script 03.
 check_modified()
 {
 	local file="$1"
-	test -f "$DISTGIT/$file"
-	if [[ "$(git -C "$DISTGIT" ls-files --modified "$file")" == "$file" ]]; then
-		printf "  OK (modified):  %s\n" "$file"
-		return
-	else
+	if [[ ! -f "$DISTGIT/$file" ]]; then
+		printf "ERROR: %s/%s not found\n" "$DISTGIT" "$file"
+		exit 1
+	fi
+	diff_status --cached HEAD -- "$file"
+	if [[ $status ]]; then
+		printf "ERROR: '%s' already has staged changes in dist-git; script 03 stages it.\n" "$file"
+		printf "Review them with: git -C %s diff --cached %s\n" "$DISTGIT" "$file"
+		printf "Unstage them with: git -C %s restore --staged %s\n" "$DISTGIT" "$file"
+		exit 1
+	fi
+	diff_status -- "$file"
+	if [[ $status != M ]]; then
 		printf "ERROR: Expected '%s' to be modified in dist-git but it is not.\n" "$file"
 		printf "Did script 01 run successfully and update the spec?\n"
 		exit 1
 	fi
+	printf "  OK (modified):  %s\n" "$file"
 }
 
-printf "Checking dist-git workspace state in: %s\n" "$DISTGIT"
+printf "Checking dist-git workspace state (no build is run) in: %s\n" "$DISTGIT"
 check_modified "ndctl.spec"
-check_cached "sources"
-check_cached ".gitignore"
-
-# Uncomment to re-enable local build checks (see note above about mock):
-# (cd "$DISTGIT" && fedpkg mockbuild)   # full mock build -- slow but thorough
-# (cd "$DISTGIT" && fedpkg lint -i)     # RPM lint checks
+check_staged "sources"
+check_staged ".gitignore"
 
 printf "\nAll checks passed. Proceed with:\n  ./contrib/fedora/03-do_build_push %s\n" "$ver"
diff --git a/contrib/fedora/03-do_build_push b/contrib/fedora/03-do_build_push
index d9df4248e96f..cafeef959eb4 100755
--- a/contrib/fedora/03-do_build_push
+++ b/contrib/fedora/03-do_build_push
@@ -1,22 +1,24 @@
-#!/bin/bash -eEx
+#!/bin/bash -eE
 #
 # 03-do_build_push <version>
 #
 # PURPOSE: Commit the updated spec/sources in dist-git and push to the 'main'
 # branch on Fedora dist-git.  This is the single push that makes the new
-# version available for all stable branches to merge from.
+# version available for script 04 to copy to the stable branches.
 #
 # RUN FROM: upstream ndctl repo root
 #
-# TESTABLE WITHOUT BUILDING: run with --check to verify setup only:
+# USAGE:
+#   ./contrib/fedora/03-do_build_push vNN
+#
+# OPTIONAL CHECK: --check verifies config.local, that you are in the upstream
+# repo and that dist-git is on 'main', then stops before committing anything:
 #   ./contrib/fedora/03-do_build_push --check vNN
 #
-# IMPORTANT: This script pushes to dist-git 'main' only.  Script 04 handles
-# merging and pushing to stable branches (f42, f43, f44).  Pushing to main
-# first is critical -- script 04 copies the release files *from main*, so if
-# this step is accidentally done on a stable branch, the other branches would
-# get the old version.
-# (Ask me how I know.  See README: "Script ran on the wrong branch".)
+# IMPORTANT: This script pushes to dist-git 'main' only.  Script 04 copies
+# ndctl.spec, .gitignore and sources from main to each stable branch and
+# pushes them.  Pushing to main first is critical -- script 04 copies the
+# release files *from main*.
 #
 # NEXT STEP: ./contrib/fedora/04-do_build_branches <version>
 #
diff --git a/contrib/fedora/04-do_build_branches b/contrib/fedora/04-do_build_branches
index 46171f7271e7..d7bd57b9df68 100755
--- a/contrib/fedora/04-do_build_branches
+++ b/contrib/fedora/04-do_build_branches
@@ -1,4 +1,4 @@
-#!/bin/bash -eEx
+#!/bin/bash -eE
 #
 # 04-do_build_branches <version>
 #
@@ -9,7 +9,9 @@
 #
 # RUN FROM: upstream ndctl repo root
 #
-# TESTABLE WITHOUT BUILDING: run with --check to verify setup only:
+# OPTIONAL CHECK: --check verifies config.local and lists the branches that
+# would be built, selected exactly as a real run selects them (no fetch).
+# It does not check which branch either repo is on, and builds nothing:
 #   ./contrib/fedora/04-do_build_branches --check vNN
 #
 # USAGE:
@@ -18,11 +20,18 @@
 #   num_stable=3 ./contrib/fedora/04-do_build_branches vNN # build 3 stable branches instead of 2
 #
 # ENVIRONMENT VARIABLES:
-#   br          - if set, only build this one branch (skips scratch build and main)
+#   br          - if set, only build this one stable branch, e.g. f44 (skips
+#                 scratch build and main)
 #   num_stable  - number of stable branches to build, newest first (default: 2)
 #                 Check https://endoflife.date/fedora for the current stable set;
 #                 use 3 only during the transition window when a new Fedora is out
 #                 but the oldest release has not yet gone EOL.
+#   scratch_timeout - minutes to wait for the scratch build (default: 120)
+#
+# BRANCH SELECTION:
+#   Stable branches are dist-git's origin/fNN remote-tracking branches, newest
+#   first.  The script stops if fewer than num_stable exist; refresh them with
+#   'git -C "$DISTGIT" fetch origin'.
 #
 # HOW BRANCHES GET THE NEW VERSION:
 #   For each stable branch, the release files (ndctl.spec, .gitignore, sources)
@@ -33,19 +42,35 @@
 #   copy works identically whether or not the branch has diverged, and is a
 #   no-op if the branch already has the files (safe to re-run).
 #
+# SCRATCH BUILD WAIT:
+#   Koji is polled every 30 seconds.  Only a closed (successful) task releases
+#   the gate; failed or canceled stops the script.  It also stops after 20
+#   consecutive failed Koji queries, or when scratch_timeout runs out.  A
+#   stopped wait does not cancel the task: check it before re-running.
+#
 # IF THE SCRATCH BUILD FAILS:
 #   Fix the spec in dist-git main, commit and push, then re-run from the top.
 #   Nothing will have been pushed to any stable branch yet.
 #
-# IF A BRANCH BUILD FAILS:
+# IF A STABLE BRANCH CANNOT BE SUBMITTED:
+#   The script stops at the first stable branch it cannot prepare, push or
+#   submit, and switches dist-git back to main.  It lists the builds already
+#   submitted, which are not complete until Koji says so, and the branches
+#   not attempted, then prints a br=fNN retry for each remaining branch.  If
+#   the build submission itself failed, the build may exist anyway: check
+#   Koji before retrying that branch.
+#
+# IF A BRANCH BUILD FAILS IN KOJI:
 #   Check the Koji task URL printed in the output for the build log.
-#   Fix the issue, then retry just that branch: br=<branch> $0 <version>
+#   Fix the issue, then retry just that branch:
+#   br=f44 ./contrib/fedora/04-do_build_branches vNN
 #
 # CHECK BUILD STATUS:
 #   Koji:  https://koji.fedoraproject.org/koji/packageinfo?packageID=ndctl
 #
 # NEXT STEP (after all builds are green in Koji):
 #   ./contrib/fedora/05-do_submit_updates <version>
+#   with the same br or num_stable as this run; the script prints the command.
 #
 
 SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
@@ -60,8 +85,9 @@ if [[ "$1" == "--check" ]]; then
 fi
 
 ver="$1"
-: "${num_stable:=2}"   # how many stable branches to build (newest first)
-: "${br:=""}"          # if set, build only this one branch
+: "${num_stable:=2}"        # how many stable branches to build (newest first)
+: "${br:=""}"               # if set, build only this one branch
+: "${scratch_timeout:=120}" # minutes to wait for the scratch build
 
 if [[ ! "$ver" ]]; then
 	printf "Usage: %s [--check] <version>  e.g. vNN\n" "$0"
@@ -69,13 +95,25 @@ if [[ ! "$ver" ]]; then
 	exit 1
 fi
 
+if [[ ! $scratch_timeout =~ ^[1-9][0-9]{0,3}$ ]]; then
+	printf "ERROR: scratch_timeout=%s is not a number of minutes (1-9999)\n" "$scratch_timeout"
+	exit 1
+fi
+
 # --- Pre-flight checks ---
 load_config
 preflight_check "$ver"
 
+# Resolve the branches once, before anything is submitted
+select_branches
+
 if $check_only; then
-	printf "Stable branches that would be built (num_stable=%s):\n" "$num_stable"
-	git -C "$DISTGIT" branch -r --list origin/f* | cut -d'/' -f2 | sort -Vr | head -"$num_stable"
+	if [[ $br ]]; then
+		printf "Branch that would be built (br=%s; skips the scratch build and main):\n" "$br"
+	else
+		printf "Stable branches that would be built (num_stable=%s):\n" "$num_stable"
+	fi
+	printf "%s\n" "${branches[@]}"
 	printf "Pre-flight checks passed (--check mode, stopping here).\n"
 	exit 0
 fi
@@ -83,53 +121,103 @@ fi
 # Collect "branch: task URL" lines for the final summary
 build_summary=()
 
+# --- submit_build ---
+# Submit a Koji build from dist-git without waiting and set 'taskid'.
+# Fails if fedpkg fails or does not report exactly one task.
+submit_build()
+{
+	local label="$1" out rc=0
+	shift
+
+	out="$(cd "$DISTGIT" && fedpkg build --nowait "$@")" || rc=$?
+	if [[ $out ]]; then
+		printf "%s\n" "$out"
+	fi
+	if ((rc)); then
+		printf "ERROR: fedpkg build for %s failed (exit %d); see its output above.\n" "$label" "$rc"
+		return "$rc"
+	fi
+	taskid="$(sed -n 's/^Created task: \([0-9][0-9]*\)$/\1/p' <<< "$out")"
+	if [[ ! $taskid =~ ^[0-9]+$ ]]; then
+		printf "ERROR: fedpkg build for %s did not report one Koji task ID.\n" "$label"
+		printf "Check https://koji.fedoraproject.org/koji/packageinfo?packageID=ndctl\n"
+		printf "before submitting it again.\n"
+		return 1
+	fi
+}
+
 # --- fedpkg_build_wait ---
-# Submit a build and poll Koji every 30 seconds until it completes.
+# Submit the scratch build and poll Koji every 30 seconds until it completes.
 # Used ONLY for the scratch build, which acts as a gate: it must pass before
 # anything is pushed to stable branches.
-# On failure: prints the Koji task URL and exits 1.
+# On failure: prints the Koji task ID, URL and last state, and exits 1.
 fedpkg_build_wait()
 {
-	# Poll up to 20 times (20 x 30s = 10 minutes) before giving up
-	local timeout=20
+	local url deadline remaining out rc next state="(none yet)" failures=0
 
-	(cd "$DISTGIT" && fedpkg build --nowait "$@") | tee /tmp/fedpkg-build-out
-	taskid="$(grep -E "^Created task: [0-9]*" /tmp/fedpkg-build-out | cut -d':' -f2 | tr -d ' ')"
+	submit_build "the scratch build" --scratch || exit
+	url="https://koji.fedoraproject.org/koji/taskinfo?taskID=$taskid"
+	deadline=$(($(date +%s) + scratch_timeout * 60))
 
-	printf "Waiting for Koji task %s...\n" "$taskid"
-	printf "  Task URL: https://koji.fedoraproject.org/koji/taskinfo?taskID=%s\n" "$taskid"
+	printf "Waiting for Koji task %s (up to %s minutes)...\n" "$taskid" "$scratch_timeout"
+	printf "  Task URL: %s\n" "$url"
 
 	while true; do
-		sleep 30
-		koji taskinfo "$taskid" > /tmp/fedpkg-build-state || true
-		if [ -f /tmp/fedpkg-build-state ]; then
-			state="$(grep -E "^State: .*" /tmp/fedpkg-build-state | cut -d':' -f2 | tr -d ' ')"
-			if [ -z "$state" ]; then
-				timeout=$((timeout - 1))
-				if ((timeout == 0)); then
-					printf "ERROR: timed out waiting for Koji state after 10 minutes\n"
-					printf "Check manually: https://koji.fedoraproject.org/koji/taskinfo?taskID=%s\n" "$taskid"
-					exit 1
-				fi
-				continue
-			fi
-			case "$state" in
-			closed)
-				printf "Task %s completed successfully.\n" "$taskid"
-				break
-				;;
-			open)
-				continue
-				;;
-			failed)
-				printf "ERROR: Koji task %s failed.\n" "$taskid"
-				printf "Check: https://koji.fedoraproject.org/koji/taskinfo?taskID=%s\n" "$taskid"
+		remaining=$((deadline - $(date +%s)))
+		if ((remaining > 0)); then
+			sleep $((remaining < 30 ? remaining : 30))
+			remaining=$((deadline - $(date +%s)))
+		fi
+		if ((remaining <= 0)); then
+			printf "ERROR: Koji task %s did not finish within %s minutes (last state: %s).\n" \
+				"$taskid" "$scratch_timeout" "$state"
+			printf "The task was not canceled.  Check it before re-running: %s\n" "$url"
+			exit 1
+		fi
+
+		# Bound each query so a hung koji cannot outlast the deadline
+		rc=0
+		out="$(timeout $((remaining < 120 ? remaining : 120)) koji taskinfo "$taskid")" || rc=$?
+		next=""
+		if ((rc == 0)); then
+			next="$(sed -n 's/^State: *//p' <<< "$out")"
+		fi
+		if [[ ! $next ]]; then
+			failures=$((failures + 1))
+			printf "  Koji query for task %s failed (%d of 20)\n" "$taskid" "$failures"
+			if ((failures == 20)); then
+				printf "ERROR: no state for Koji task %s after 20 tries (last state: %s).\n" \
+					"$taskid" "$state"
+				printf "The task was not canceled.  Check it before re-running: %s\n" "$url"
 				exit 1
-				;;
-			esac
+			fi
+			continue
 		fi
+		failures=0
+		if [[ $next != "$state" ]]; then
+			printf "  Task %s state: %s\n" "$taskid" "$next"
+		fi
+		state="$next"
+
+		case "${state,,}" in
+		closed)
+			printf "Task %s completed successfully.\n" "$taskid"
+			return 0
+			;;
+		free | assigned | open)
+			;;
+		failed | canceled)
+			printf "ERROR: Koji task %s %s.\n" "$taskid" "${state,,}"
+			printf "Check: %s\n" "$url"
+			exit 1
+			;;
+		*)
+			printf "ERROR: Koji task %s is in unrecognized state '%s'.\n" "$taskid" "$state"
+			printf "Check: %s\n" "$url"
+			exit 1
+			;;
+		esac
 	done
-	rm -f /tmp/fedpkg-build-out /tmp/fedpkg-build-state
 }
 
 # --- fedpkg_build_nowait ---
@@ -139,10 +227,8 @@ fedpkg_build_nowait()
 {
 	local label="$1"
 
-	(cd "$DISTGIT" && fedpkg build --nowait) | tee /tmp/fedpkg-build-out
-	taskid="$(grep -E "^Created task: [0-9]*" /tmp/fedpkg-build-out | cut -d':' -f2 | tr -d ' ')"
+	submit_build "$label" || return
 	build_summary+=("$label: https://koji.fedoraproject.org/koji/taskinfo?taskID=$taskid")
-	rm -f /tmp/fedpkg-build-out
 }
 
 # --- prepare_and_build_branch ---
@@ -151,52 +237,131 @@ fedpkg_build_nowait()
 #
 # The file copy replaces the old 'git merge main --ff-only' approach -- see
 # "HOW BRANCHES GET THE NEW VERSION" in the header for why.
+#
+# Runs as a condition, where errexit does not apply, so every step is
+# checked.  On failure, returns that step's status with 'step' naming it.
 prepare_and_build_branch()
 {
-	local branch="$1"
-	(cd "$DISTGIT" && fedpkg switch-branch "$branch")
+	local branch="$1" rc=0
+
+	step="switch dist-git to"
+	(cd "$DISTGIT" && fedpkg switch-branch "$branch") || return
 
 	# Copy the release files directly from main.  Works whether or not the
 	# branch has diverged from main.
-	git -C "$DISTGIT" checkout main -- ndctl.spec .gitignore sources
-	git -C "$DISTGIT" add ndctl.spec .gitignore sources
+	step="copy the release files to"
+	git -C "$DISTGIT" checkout main -- ndctl.spec .gitignore sources || return
+	git -C "$DISTGIT" add ndctl.spec .gitignore sources || return
 
 	# Commit only if the copy actually changed something.  Makes this
 	# idempotent: safe to re-run on a branch that was already prepared.
-	if git -C "$DISTGIT" diff --cached --quiet; then
+	step="commit the release files on"
+	git -C "$DISTGIT" diff --cached --quiet || rc=$?
+	if ((rc == 0)); then
 		printf "  %s already has the release files; nothing to commit\n" "$branch"
+	elif ((rc == 1)); then
+		git -C "$DISTGIT" commit -m "release $ver" || return
 	else
-		git -C "$DISTGIT" commit -m "release $ver"
+		return "$rc"
 	fi
 
-	(cd "$DISTGIT" && fedpkg push)
+	step="push"
+	(cd "$DISTGIT" && fedpkg push) || return
+
+	step="submit the build for"
 	fedpkg_build_nowait "$branch"
 }
 
+# submit_cmd: the 05 command for this run's selection, so that 05 checks and
+# submits the branches built here rather than its own default selection
+submit_cmd()
+{
+	local sel=""
+
+	if [[ $br ]]; then
+		sel="br=$br "
+	elif [[ $num_stable != 2 ]]; then
+		sel="num_stable=$num_stable "
+	fi
+	printf "%s./contrib/fedora/05-do_submit_updates %s" "$sel" "$ver"
+}
+
+# branch_failed <index> <status>: stop after stable branch <index> failed.
+# Switch dist-git back to main, report what was submitted and what was not,
+# print the retries, and exit with the failure's status.
+branch_failed()
+{
+	local i="$1" rc="$2" branch="${branches[$1]}" line b on_main=true
+	local -a rest=("${branches[@]:i+1}")
+
+	(cd "$DISTGIT" && fedpkg switch-branch main) || on_main=false
+
+	printf "\nERROR: could not %s %s; stopping.\n" "$step" "$branch"
+	printf "Builds submitted (not complete until Koji shows them complete):\n"
+	for line in "${build_summary[@]}"; do
+		printf "  %s\n" "$line"
+	done
+	if ((${#build_summary[@]} == 0)); then
+		printf "  none\n"
+	fi
+	printf "Failed:        %s\n" "$branch"
+	printf "Not attempted: %s\n" "${rest[*]:-none}"
+	# A failed or ambiguous fedpkg build may still have created a task.
+	if [[ $step == "submit the build for" ]]; then
+		printf "The %s build may have been submitted anyway.  Check\n" "$branch"
+		printf "https://koji.fedoraproject.org/koji/packageinfo?packageID=ndctl before retrying it.\n"
+	fi
+	printf "Fix the problem, then retry each remaining branch:\n"
+	for b in "${branches[@]:i}"; do
+		printf "  br=%s ./contrib/fedora/04-do_build_branches %s\n" "$b" "$ver"
+	done
+	if [[ ! $br ]]; then
+		printf "When every build is complete in Koji, submit the updates for all of them:\n"
+		printf "  %s\n" "$(submit_cmd)"
+	fi
+	if ! $on_main; then
+		printf "\nERROR: could not switch dist-git back to main.  Before retrying, run:\n"
+		printf "  (cd \"%s\" && fedpkg switch-branch main)\n" "$DISTGIT"
+	fi
+	exit "$rc"
+}
+
+# build_stable_branches: prepare and build each selected stable branch in
+# order, stopping at the first failure
+build_stable_branches()
+{
+	local i
+
+	for i in "${!branches[@]}"; do
+		printf "  Preparing and building %s...\n" "${branches[i]}"
+		prepare_and_build_branch "${branches[i]}" || branch_failed "$i" "$?"
+	done
+}
+
 # print_summary: show all fired builds and the next step
 print_summary()
 {
-	printf "\n=== Builds submitted (running in parallel in Koji) ===\n"
 	local line
+
+	printf "\n=== Builds submitted (running in parallel in Koji) ===\n"
 	for line in "${build_summary[@]}"; do
 		printf "  %s\n" "$line"
 	done
 	printf "\nAll builds: https://koji.fedoraproject.org/koji/packageinfo?packageID=ndctl\n"
+
 	printf "\nWhen all builds show green (state 'complete'), submit the bodhi updates:\n"
-	printf "  ./contrib/fedora/05-do_submit_updates %s\n" "$ver"
+	printf "  %s\n" "$(submit_cmd)"
+	if [[ $br ]]; then
+		printf "If this retried a branch from a full run, submit that run's branches\n"
+		printf "together instead: run 05 without br, with the num_stable that run used.\n"
+	fi
 }
 
 # --- Single branch mode ---
 # If 'br' is set, prepare and build only that branch, then exit.
 # Skips the scratch build and main.  Useful for retrying a failed branch.
 if [[ $br ]]; then
-	if ! git -C "$DISTGIT" branch -l "$br" | grep -q "$br"; then
-		printf "ERROR: branch '%s' not found in dist-git\n" "$br"
-		printf "Available branches:\n"
-		git -C "$DISTGIT" branch -l
-		exit 1
-	fi
-	prepare_and_build_branch "$br"
+	build_stable_branches
 	(cd "$DISTGIT" && fedpkg switch-branch main)
 	print_summary
 	exit 0
@@ -210,22 +375,17 @@ fi
 # re-run.  Nothing has been pushed to any stable branch yet at this point.
 printf "Step 1: scratch build to verify spec builds cleanly (this one waits)...\n"
 (cd "$DISTGIT" && fedpkg switch-branch main)
-fedpkg_build_wait --scratch
+fedpkg_build_wait
 
 # Step 2: fire the real build on main (becomes rawhide / next Fedora).
 # No bodhi update needed for rawhide -- bodhi creates one automatically
 # when the build completes.
 printf "Step 2: submitting main (rawhide) build...\n"
-fedpkg_build_nowait "main (rawhide)"
+fedpkg_build_nowait "main (rawhide)" || exit
 
 # Step 3: prepare and fire builds for the stable branches, newest first.
-printf "Step 3: submitting builds for %s stable branches...\n" "$num_stable"
-git -C "$DISTGIT" branch -r --list origin/f* | cut -d'/' -f2 | sort -Vr | head -"$num_stable" > /tmp/fedpkg-branches
-while read -r branch; do
-	printf "  Preparing and building %s...\n" "$branch"
-	prepare_and_build_branch "$branch"
-done < /tmp/fedpkg-branches
-rm -f /tmp/fedpkg-branches
+printf "Step 3: submitting builds for %s stable branches...\n" "${#branches[@]}"
+build_stable_branches
 
 (cd "$DISTGIT" && fedpkg switch-branch main)
 
diff --git a/contrib/fedora/05-do_submit_updates b/contrib/fedora/05-do_submit_updates
index 4d3421a028cd..4f2d256db894 100755
--- a/contrib/fedora/05-do_submit_updates
+++ b/contrib/fedora/05-do_submit_updates
@@ -1,4 +1,4 @@
-#!/bin/bash -eEx
+#!/bin/bash -eE
 #
 # 05-do_submit_updates <version>
 #
@@ -8,7 +8,9 @@
 #
 # RUN FROM: upstream ndctl repo root
 #
-# TESTABLE WITHOUT SUBMITTING: run with --check to see what would be done:
+# OPTIONAL CHECK: --check verifies config.local and previews the build NVR
+# for each stable branch, selected exactly as a real run selects them.  It
+# does not query Koji or submit anything:
 #   ./contrib/fedora/05-do_submit_updates --check vNN
 #
 # USAGE:
@@ -18,7 +20,7 @@
 #   bz=12345 ./contrib/fedora/05-do_submit_updates vNN     # attach a bugzilla
 #
 # ENVIRONMENT VARIABLES:
-#   br          - if set, only submit for this one branch
+#   br          - if set, only submit for this one stable branch, e.g. f44
 #   num_stable  - number of stable branches (default: 2; match what 04 used)
 #   bz          - bugzilla number to attach to the bodhi updates (optional)
 #   rel         - RPM Release number (default: 1; only differs if the spec was
@@ -31,13 +33,22 @@
 #   end users -- a Koji build alone does not.
 #
 # BRANCH NOTES:
-#   Bodhi updates are submitted for stable branches (fNN) only.  Rawhide/main
-#   is skipped: bodhi creates rawhide updates automatically when the build
-#   completes -- do not submit one manually.
+#   Bodhi updates are submitted for stable branches (fNN) only, selected from
+#   dist-git's origin/fNN remote-tracking branches as in script 04.  br=main
+#   and br=rawhide are rejected: bodhi creates rawhide updates automatically
+#   when the build completes -- do not submit one manually.
 #
 # IF A BUILD IS NOT COMPLETE YET:
 #   This script checks each build in Koji before submitting anything and will
-#   tell you which builds are not done.  Wait and re-run.
+#   tell you which builds are not done, or could not be looked up.  Wait and
+#   re-run.
+#
+# IF A SUBMISSION FAILS:
+#   Submissions are made one branch at a time.  The script stops at the first
+#   failure, switches dist-git back to main and lists what was submitted.
+#   Check Bodhi before retrying a branch with the printed command, which
+#   repeats a non-default rel and any bz:
+#   br=f44 ./contrib/fedora/05-do_submit_updates vNN
 #
 # CHECK UPDATE STATUS:
 #   Bodhi: https://bodhi.fedoraproject.org/updates/?packages=ndctl
@@ -62,7 +73,7 @@ ver="$1"
 
 if [[ ! "$ver" ]]; then
 	printf "Usage: %s [--check] <version>  e.g. vNN\n" "$0"
-	printf "  --check: show what would be verified and submitted, do nothing\n"
+	printf "  --check: preview the build NVRs only; query and submit nothing\n"
 	exit 1
 fi
 
@@ -70,15 +81,8 @@ fi
 load_config
 preflight_check "$ver"
 
-# branch_list: the stable branches to operate on (or just $br)
-branch_list()
-{
-	if [[ $br ]]; then
-		printf "%s\n" "$br"
-	else
-		git -C "$DISTGIT" branch -r --list origin/f* | cut -d'/' -f2 | sort -Vr | head -"$num_stable"
-	fi
-}
+# Resolve the branches once; both passes below use this same list
+select_branches
 
 # nvr_for_branch: the expected build NVR, e.g. ndctl-85-1.fc44 for branch f44
 nvr_for_branch()
@@ -87,11 +91,31 @@ nvr_for_branch()
 	printf "ndctl-%s-%s.fc%s" "${ver#v}" "$rel" "${branch#f}"
 }
 
+# shell_word: print a value as one shell word, quoted only if it needs it
+shell_word()
+{
+	if [[ $1 =~ ^[A-Za-z0-9._,:+-]+$ ]]; then
+		printf "%s" "$1"
+	else
+		printf "%q" "$1"
+	fi
+}
+
+# A printed retry must repeat a non-default rel, so that it checks the same
+# builds in Koji, and any bz, so that its update is linked to the same bugs.
+retry_env=""
+if [[ $rel != 1 ]]; then
+	retry_env+="rel=$(shell_word "$rel") "
+fi
+if [[ $bz ]]; then
+	retry_env+="bz=$(shell_word "$bz") "
+fi
+
 if $check_only; then
 	printf "Would verify these builds in Koji, then submit bodhi updates:\n"
-	while read -r branch; do
+	for branch in "${branches[@]}"; do
 		printf "  %s -> %s\n" "$branch" "$(nvr_for_branch "$branch")"
-	done < <(branch_list)
+	done
 	printf "Pre-flight checks passed (--check mode, stopping here).\n"
 	exit 0
 fi
@@ -120,19 +144,27 @@ fi
 # This all-or-nothing check avoids submitting a partial set of updates.
 printf "Step 1: verifying builds in Koji...\n"
 not_ready=0
-while read -r branch; do
+for branch in "${branches[@]}"; do
 	nvr="$(nvr_for_branch "$branch")"
-	state="$(koji buildinfo "$nvr" 2>/dev/null | grep -E "^State:" | cut -d':' -f2 | tr -d ' ')" || true
+	rc=0
+	info="$(koji buildinfo "$nvr")" || rc=$?
+	if ((rc)); then
+		printf "  LOOKUP FAILED: %s (koji exit %d; see its message above)\n" "$nvr" "$rc"
+		not_ready=1
+		continue
+	fi
+	state="$(sed -n 's/^State: *//p' <<< "$info")"
 	if [[ "$state" == "COMPLETE" ]]; then
 		printf "  OK:        %s (%s)\n" "$nvr" "$state"
 	else
-		printf "  NOT READY: %s (state: %s)\n" "$nvr" "${state:-not found}"
+		printf "  NOT READY: %s (state: %s)\n" "$nvr" "${state:-unknown}"
 		not_ready=1
 	fi
-done < <(branch_list)
+done
 
 if ((not_ready)); then
-	printf "\nERROR: one or more builds are not complete in Koji.\n"
+	printf "\nERROR: one or more builds are not complete in Koji, or could not be looked up.\n"
+	printf "Nothing was submitted.\n"
 	printf "Check: https://koji.fedoraproject.org/koji/packageinfo?packageID=ndctl\n"
 	printf "Wait for the builds to finish and re-run this script.\n"
 	printf "(If a build has a Release other than %s, re-run with rel=<N>.)\n" "$rel"
@@ -140,18 +172,36 @@ if ((not_ready)); then
 fi
 
 # --- Step 2: submit bodhi updates ---
+# One branch at a time, so a failure can leave some branches submitted.
 printf "Step 2: submitting bodhi updates...\n"
-while read -r branch; do
-	if [[ "$branch" != f* ]]; then
-		printf "  Skipping %s (rawhide/main gets its bodhi update automatically)\n" "$branch"
-		continue
-	fi
+submitted=()
+for i in "${!branches[@]}"; do
+	branch="${branches[i]}"
 	printf "  Submitting bodhi update for %s...\n" "$branch"
-	(cd "$DISTGIT" && fedpkg switch-branch "$branch" && fedpkg "${updcmd[@]}")
-done < <(branch_list)
+	if ! (cd "$DISTGIT" && fedpkg switch-branch "$branch" && fedpkg "${updcmd[@]}"); then
+		rest=("${branches[@]:i+1}")
+		on_main=true
+		(cd "$DISTGIT" && fedpkg switch-branch main) || on_main=false
+		printf "\nERROR: bodhi submission failed for %s.\n" "$branch"
+		printf "  Submitted:     %s\n" "${submitted[*]:-none}"
+		printf "  Not attempted: %s\n" "${rest[*]:-none}"
+		printf "The %s update may still have been created.  Check\n" "$branch"
+		printf "https://bodhi.fedoraproject.org/updates/?packages=ndctl before retrying:\n"
+		for branch in "${branches[@]:i}"; do
+			printf "  br=%s %s./contrib/fedora/05-do_submit_updates %s\n" "$branch" "$retry_env" "$ver"
+		done
+		if ! $on_main; then
+			printf "\nERROR: could not switch dist-git back to main.  Before any manual\n"
+			printf "step, run: (cd \"%s\" && fedpkg switch-branch main)\n" "$DISTGIT"
+		fi
+		exit 1
+	fi
+	submitted+=("$branch")
+done
 
-(cd "$DISTGIT" && fedpkg switch-branch main)
-
-printf "\nAll bodhi updates submitted.\n"
+printf "\nAll bodhi updates submitted: %s\n" "${submitted[*]}"
 printf "Check status at: https://bodhi.fedoraproject.org/updates/?packages=ndctl\n"
-printf "\nFinal step: ./contrib/fedora/06-cleanup\n"
+
+(cd "$DISTGIT" && fedpkg switch-branch main)
+
+printf "\nFinal step: ./contrib/fedora/06-cleanup %s\n" "$ver"
diff --git a/contrib/fedora/06-cleanup b/contrib/fedora/06-cleanup
index 45c972112821..d7cd8eaa26d3 100755
--- a/contrib/fedora/06-cleanup
+++ b/contrib/fedora/06-cleanup
@@ -1,26 +1,42 @@
-#!/bin/bash -eEx
+#!/bin/bash -eE
 #
-# 06-cleanup
+# 06-cleanup [<version>]
 #
 # PURPOSE: Remove temporary files generated during the build process.
-# Safe to run at any time after script 01 has completed.
+# Safe to run at any time after script 01 has completed, and safe to run
+# again: files that are already gone are skipped.
 #
 # RUN FROM: upstream ndctl repo root
 #
+# USAGE:
+#   ./contrib/fedora/06-cleanup vNN    # temporary specs and the vNN tarball
+#   ./contrib/fedora/06-cleanup        # temporary specs only
+#
 # What gets removed:
-#   ndctl.spec.src        - upstream spec extracted by script 01 (meson output)
+#   ndctl.spec.src            - upstream spec extracted by script 01 (meson output)
 #   $DISTGIT/ndctl.spec.orig  - backup of previous Fedora spec made by script 01
-#   $DISTGIT/*.src.rpm    - any local source RPMs from mock builds
-#   $DISTGIT/results_ndctl/   - mock build output directory
-#   $DISTGIT/copr-out/    - COPR build output directory
+#   ndctl-NN.tar.gz           - release tarball downloaded by script 01, only
+#                               when a version is given (vNN or vNN.M)
 #
 # NOTE: ndctl.spec itself is NOT removed -- it is the live Fedora spec file
-# tracked in dist-git.
+# tracked in dist-git.  Neither are config.local and the tarballs of other
+# releases.
 #
 
 SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
 # shellcheck source=common.sh
 source "$SCRIPTS_DIR/common.sh"
+
+# --- Argument handling ---
+# Validate before anything is removed.  The version names exactly one tarball.
+ver_re='^v[0-9]+(\.[0-9]+)?$'
+if (($# > 1)) || { (($# == 1)) && [[ ! "$1" =~ $ver_re ]]; }; then
+	printf "Usage: %s [<version>]  e.g. vNN or vNN.M\n" "$0"
+	printf "  <version>: also remove the ndctl-NN.tar.gz downloaded by script 01\n"
+	exit 1
+fi
+ver="${1:-}"
+
 load_config
 
 # Upstream repo root (two levels up from contrib/fedora/)
@@ -31,8 +47,10 @@ rm -f "$UPSTREAM_ROOT/ndctl.spec.src"
 
 # Remove temp files from dist-git
 rm -f "$DISTGIT/ndctl.spec.orig"
-rm -f "$DISTGIT"/*.src.rpm
-rm -rf "$DISTGIT/results_ndctl"
-rm -rf "$DISTGIT/copr-out"
+
+# Remove this release's tarball from upstream repo root
+if [[ "$ver" ]]; then
+	rm -f "$UPSTREAM_ROOT/ndctl-${ver#v}.tar.gz"
+fi
 
 printf "Cleanup complete.\n"
diff --git a/contrib/fedora/README.md b/contrib/fedora/README.md
index 62ea51e1dc0c..41e026388e99 100644
--- a/contrib/fedora/README.md
+++ b/contrib/fedora/README.md
@@ -4,12 +4,12 @@
 
 These scripts live in `contrib/fedora/` in the upstream ndctl repo and automate
 the process of building and publishing a new ndctl release to Fedora.  They are
-meant to be run in order, once per release (~quarterly), from your upstream ndctl
-clone — not from the dist-git clone.
+meant to be run in order, once per release, from your upstream ndctl clone —
+not from the dist-git clone.
 
 The general flow is:
 1. Download the new upstream sources and compose a new spec file
-2. Sanity-check the dist-git workspace before pushing anything
+2. Check the dist-git workspace state before pushing anything (no build)
 3. Commit and push the spec/sources to dist-git `main`
 4. Fire off Koji builds for main and each stable Fedora branch
 5. After the builds are green, submit the bodhi updates
@@ -32,16 +32,38 @@ cp contrib/fedora/config.local.example contrib/fedora/config.local
 # edit config.local and set DISTGIT to your dist-git clone path
 ```
 
-`config.local` is excluded from git and from release tarballs (see
-`.gitattributes`).  It is specific to your machine and never committed.
+`config.local` is specific to your machine and never committed: it is listed
+in `.gitignore`, so a normal `git add` skips it.  Separately, `.gitattributes`
+marks all of `contrib/fedora` export-ignore, which keeps these scripts out of
+release archives.
 
-You can verify your setup at any time without doing any real work by running
-any script with `--check`:
+The scripts read `DISTGIT` from `config.local`.  The manual commands in this
+README use `$DISTGIT` too; to set it in your own shell, source the same file
+from the upstream root:
 
 ```bash
-./contrib/fedora/01-prep_build --check vNN
+. contrib/fedora/config.local
+echo "$DISTGIT"
+```
+
+Scripts 01-05 take an optional `--check` that runs their pre-flight checks
+and stops before doing any real work.  What each one verifies is listed under
+that script below, for example:
+
+```bash
+./contrib/fedora/01-prep_build --check vNN          # stops before generating a spec
 ./contrib/fedora/04-do_build_branches --check vNN   # also prints branch list
-./contrib/fedora/05-do_submit_updates --check vNN   # also prints the NVRs it would verify
+./contrib/fedora/05-do_submit_updates --check vNN   # previews the NVRs, no Koji query
+```
+
+### Debugging
+
+The scripts do not trace the commands they run.  To trace one, run it through
+bash with `-x`; the flags on the script's `#!` line are not applied that way,
+so pass `-eE` too:
+
+```bash
+bash -eEx contrib/fedora/04-do_build_branches --check vNN
 ```
 
 ---
@@ -52,7 +74,7 @@ These scripts operate across two separate git repos:
 
 | Repo | Purpose | Typical location |
 |---|---|---|
-| **upstream** (this repo) | ndctl source code; where scripts live | `~/src/ndctl` |
+| **upstream** (this repo) | ndctl source code; where scripts live | `~/git/ndctl` |
 | **dist-git** | Fedora packaging repo (fedpkg clone) | `~/fedora-pkgs/ndctl` |
 
 **All scripts are run from the upstream repo root.**  They use `$DISTGIT` (from
@@ -70,6 +92,18 @@ Fedora dist-git uses separate branches per release:
   submit bodhi updates so the package reaches users.
 - `f41` and older — EOL, do not build.
 
+**Stable branch selection (scripts 04 and 05):** the stable branches are
+dist-git's `origin/fNN` remote-tracking branches, newest first.  Both scripts
+take the newest `num_stable` (default 2), or only `br=fNN`, and resolve that
+list once, before doing anything; `--check` shows the same selection.  They
+stop if fewer than `num_stable` branches exist, if `br` names a branch that
+does not exist, or if `br` is not an `fNN` name (`br=main` and `br=rawhide`
+are rejected).  Neither script fetches.  To refresh the remote-tracking
+branches:
+```bash
+git -C "$DISTGIT" fetch origin
+```
+
 **Scripts 01-03 always operate on dist-git `main`.**  Script 04 then fans out
 to stable branches by **copying the release files (`ndctl.spec`, `.gitignore`,
 `sources`) from `main`** and committing them on each branch.  This means the
@@ -117,36 +151,69 @@ the Fedora lookaside cache.
 downloaded from GitHub by tag; your local upstream tree is not used).
 The **dist-git** clone must be on `main`.
 
-**Test without building:**
+**Optional check** (`config.local`, upstream repo, dist-git on `main`; stops
+before Kerberos, the download or generating a spec):
 ```bash
 ./contrib/fedora/01-prep_build --check vNN
 ```
 
+**Run:**
+```bash
+./contrib/fedora/01-prep_build vNN
+```
+
+It leaves `ndctl-NN.tar.gz` and `ndctl.spec.src` in the upstream repo root and
+an unmodified copy of the previous spec in `$DISTGIT/ndctl.spec.orig`; script
+06 removes them.
+
+Before replacing `ndctl.spec`, it checks the composed spec: exactly one
+`%changelog` line in each input, exactly one new entry for `NN-1`, and
+Version `NN` with Release `1%{?dist}`.  If any check fails, `ndctl.spec` and
+the backup are left as they were and nothing is uploaded.
+
+**Re-running:** each run composes `ndctl.spec` from `ndctl.spec.orig`, so the
+backup is never replaced and no second `%changelog` entry is added.  A re-run
+does replace `ndctl.spec`, so any manual edits made to it since the last run
+are lost.
+
 **After this script:** Review the spec in dist-git before proceeding:
 ```bash
-grep -E "^Version|^Release" $DISTGIT/ndctl.spec
-head -30 $DISTGIT/ndctl.spec
+grep -E "^Version|^Release" "$DISTGIT/ndctl.spec"   # Version: NN, Release: 1%{?dist}
+sed -n '/^%changelog/,/^$/p' "$DISTGIT/ndctl.spec"  # one new entry at the top
+diff -u "$DISTGIT/ndctl.spec.orig" "$DISTGIT/ndctl.spec"
 ```
 If something looks wrong, restore the original:
 ```bash
-cp $DISTGIT/ndctl.spec.orig $DISTGIT/ndctl.spec
+cp "$DISTGIT/ndctl.spec.orig" "$DISTGIT/ndctl.spec"
 ```
 
 ---
 
 ### 02-do_build_local_checks \<version\>
 
-**Purpose:** Sanity-check that dist-git is in the right state before committing
-anything — confirms `ndctl.spec` was modified and `sources`/`.gitignore` were
-staged by `fedpkg new-sources`.
+**Purpose:** Check the dist-git workspace state left by script 01 before
+committing anything.  This step runs no build.  Staged changes are compared
+with HEAD, and unstaged changes with the index:
+- `ndctl.spec` has unstaged changes and nothing staged (script 03 stages it)
+- `sources` and `.gitignore` are staged as modified (or added) by
+  `fedpkg new-sources` and present in the working tree.  A staged deletion
+  fails the check, even if the file was recreated in the working tree.
+
+It never stages or unstages anything, so the index and working tree are left
+as they were whether it passes or fails.
 
 **Run from:** upstream repo root
 
-**Test without building:**
+**Optional check** (same setup checks as 01; skips the workspace checks):
 ```bash
 ./contrib/fedora/02-do_build_local_checks --check vNN
 ```
 
+**Run:**
+```bash
+./contrib/fedora/02-do_build_local_checks vNN
+```
+
 If this script passes, dist-git is ready to commit and push.  If it fails,
 something went wrong in script 01 — do not proceed.
 
@@ -160,16 +227,19 @@ branches to copy from.
 
 **Run from:** upstream repo root
 
-**Test without building:**
+**Optional check** (same setup checks as 01; commits and pushes nothing):
 ```bash
 ./contrib/fedora/03-do_build_push --check vNN
 ```
 
+**Run:**
+```bash
+./contrib/fedora/03-do_build_push vNN
+```
+
 **Important:** This pushes to dist-git `main` only.  Script 04 handles the
 stable branches.  Pushing to `main` first is critical — script 04 copies the
-release files *from main*, so if this push somehow lands on a stable branch
-instead, the other branches won't get the new version.  See "Script ran on
-wrong branch" in Common Problems.
+release files *from main*.
 
 ---
 
@@ -181,7 +251,9 @@ the script prints their URLs and exits without waiting.
 
 **Run from:** upstream repo root
 
-**Test without building (also prints branch list):**
+**Optional check** (`config.local` and the branch selection above; lists the
+branches a real run would build, without fetching; it does not check which
+branch either repo is on):
 ```bash
 ./contrib/fedora/04-do_build_branches --check vNN
 ```
@@ -204,22 +276,45 @@ num_stable=3 ./contrib/fedora/04-do_build_branches vNN
 ```
 
 **What it does:**
-1. Scratch build on `main` — the gate; this one WAITS for the result.
+1. Selects the stable branches (see Branch Strategy) before submitting
+   anything.
+2. Scratch build on `main` — the gate; this one WAITS for the result.  It
+   prints the task URL, then polls Koji every 30 seconds.  Only `closed`
+   releases the gate; `failed` or `canceled` stops the script, and so does
+   an unrecognized state.  `free`, `assigned` and `open` keep it waiting.
    Nothing is pushed to any stable branch until it passes.
-2. Fires the real `main` (rawhide) build with `--nowait`
-3. For each stable branch: copies `ndctl.spec`, `.gitignore`, `sources` from
+3. Fires the real `main` (rawhide) build with `--nowait`
+4. For each stable branch: copies `ndctl.spec`, `.gitignore`, `sources` from
    `main`, commits, pushes, and fires the build with `--nowait`
-4. Prints all Koji task URLs and exits
+5. Prints all Koji task URLs and exits.  The builds run in parallel in Koji;
+   the script does not wait for them.
+
+Every build submission must succeed and report one Koji task ID, or the script
+stops.  The scratch wait also stops after 20 consecutive failed Koji queries,
+or once `scratch_timeout` minutes have passed; each query is limited to two
+minutes, so a hung query cannot outlast that.  Stopping does not cancel the
+task: check it at the printed URL before re-running.
+
+If a stable branch cannot be prepared, pushed or submitted, the script stops
+there and switches dist-git back to `main`.  It lists the builds already
+submitted (still building, not yet complete), the branch that failed and the
+branches not attempted.  It then prints a `br=fNN` retry for each remaining
+branch, and the script 05 command for the whole run.  See "A stable branch
+build was not submitted" below.
 
 **Environment variables:**
 
 | Variable | Default | Purpose |
 |---|---|---|
-| `br` | (unset) | Build only this one branch |
+| `br` | (unset) | Build only this one stable branch (`fNN`) |
 | `num_stable` | `2` | How many stable branches to build |
+| `scratch_timeout` | `120` | Minutes to wait for the scratch build |
 
 **After this script:** watch the builds at the printed Koji URLs.  When all
-show green (state `complete`), run script 05.
+show green (state `complete`), run the script 05 command it prints.  That
+command carries the same `br` or `num_stable`, so 05 submits the branches
+this run built.  After a `br` retry of one branch from a full run, run 05
+without `br` instead, with the `num_stable` that run used.
 
 ---
 
@@ -232,11 +327,19 @@ it before it reaches the stable repo.  A Koji build alone does not reach users.
 
 **Run from:** upstream repo root
 
-**Test without submitting (shows the NVRs it would verify):**
+**Optional preview** (`config.local` only, then prints the NVR expected for
+each stable branch.  It does not query Koji, so it cannot tell whether the
+builds are done):
 ```bash
 ./contrib/fedora/05-do_submit_updates --check vNN
 ```
 
+**Before submitting:** wait until every build from script 04 shows `complete`
+on the Koji page.  To check one build by hand:
+```bash
+koji buildinfo ndctl-NN-1.fc44 | grep ^State
+```
+
 **Normal usage (after all builds are green):**
 ```bash
 ./contrib/fedora/05-do_submit_updates vNN
@@ -244,10 +347,25 @@ it before it reaches the stable repo.  A Koji build alone does not reach users.
 
 **What it does:**
 1. Checks every expected build (e.g. `ndctl-85-1.fc44`) is `COMPLETE` in Koji.
-   If any is not ready, it lists them and exits without submitting anything —
-   wait and re-run.
-2. Submits a bodhi update for each stable branch.
-   Rawhide/main is skipped — bodhi creates its update automatically.
+   A failed lookup, such as `No such build`, is reported separately from a
+   build that is still running.  If any build is not ready, it lists them and
+   exits without submitting anything — wait and re-run.
+2. Submits a bodhi update for each selected stable branch, one at a time.
+   Rawhide/main never gets a manual update — bodhi creates it automatically.
+
+If a submission fails, the script stops, switches dist-git back to `main`,
+lists the branches already submitted and those not attempted, and prints a
+`br=fNN` command for each remaining branch.  Those commands repeat a
+non-default `rel` and any `bz`.  The failed submission may still have been
+created, so check Bodhi before retrying.
+
+Each update gets these notes, with `vNN` replaced by the version:
+```
+Update to ndctl vNN.
+
+See the upstream release notes for details:
+https://git.kernel.org/pub/scm/utils/kernel/ndctl/ndctl.git/tag/?h=vNN
+```
 
 **Bodhi update type:** a version with a dot (e.g. `vNN.M`) is submitted as a
 `bugfix`; otherwise `enhancement`.
@@ -256,43 +374,33 @@ it before it reaches the stable repo.  A Koji build alone does not reach users.
 
 | Variable | Default | Purpose |
 |---|---|---|
-| `br` | (unset) | Submit for only this one branch |
+| `br` | (unset) | Submit for only this one stable branch (`fNN`) |
 | `num_stable` | `2` | How many stable branches (match what 04 used) |
 | `bz` | (unset) | Bugzilla number to attach to the updates |
 | `rel` | `1` | RPM Release number, if the build wasn't `-1` |
 
 ---
 
-### 06-cleanup
+### 06-cleanup \[\<version\>\]
 
 **Purpose:** Remove temporary files from both the upstream repo and dist-git.
+Safe to re-run; files that are already gone are skipped.
+
+**Run** (after the bodhi updates are submitted; script 05 prints this):
+```bash
+./contrib/fedora/06-cleanup vNN
+```
+Without a version, only the temporary specs are removed.
 
 **What it removes:**
 - `ndctl.spec.src` (upstream repo) — extracted upstream spec from script 01
 - `$DISTGIT/ndctl.spec.orig` — backup of the previous Fedora spec
-- `$DISTGIT/*.src.rpm` — local source RPMs from mock builds
-- `$DISTGIT/results_ndctl/` — mock build output
-- `$DISTGIT/copr-out/` — COPR build output
+- `ndctl-NN.tar.gz` (upstream repo) — release tarball from script 01, only
+  for the version given (`vNN` or `vNN.M`).  Any other argument is rejected
+  before anything is removed.
 
 `ndctl.spec` itself is NOT removed — it is the live Fedora spec tracked in
-dist-git.
-
----
-
-## Local vs Scratch Builds
-
-Script 02 has `fedpkg mockbuild` and `fedpkg lint` commented out.  Local mock
-builds are fragile — they depend on your local environment, mock group
-membership, and locally installed Fedora build root configs, all of which are a
-pain to maintain for a quarterly workflow.
-
-Instead, script 04 runs a **scratch build** in Koji as its first step.  A
-scratch build runs in Fedora's actual build infrastructure using the exact same
-environment as a real build.  If it passes, the spec is good.  This is more
-reliable than a local mock build and requires zero local setup.
-
-The scratch build is intentionally the first thing script 04 does.  If it
-fails, nothing has been pushed to any stable branch yet, so recovery is clean.
+dist-git.  Neither are `config.local` and the tarballs of other releases.
 
 ---
 
@@ -329,28 +437,53 @@ To recover:
 2. Fix `$DISTGIT/ndctl.spec`
 3. Commit and push the fix:
    ```bash
-   git -C $DISTGIT add ndctl.spec
-   git -C $DISTGIT commit -m "fix spec for vNN"
-   (cd $DISTGIT && fedpkg push)
+   git -C "$DISTGIT" add ndctl.spec
+   git -C "$DISTGIT" commit -m "fix spec for vNN"
+   (cd "$DISTGIT" && fedpkg push)
    ```
 4. Re-run script 04 from the top — it will run a new scratch build first
 
 ---
 
+### A stable branch build was not submitted
+
+Script 04 stops at the first stable branch it cannot prepare, push or submit.
+Builds it lists as submitted are still running in Koji; watch them there.  If
+the build submission itself failed, the build may exist anyway, so first check
+https://koji.fedoraproject.org/koji/packageinfo?packageID=ndctl.  Then fix the
+problem and retry the failed branch and each branch not attempted, using the
+commands it printed:
+```bash
+br=f44 ./contrib/fedora/04-do_build_branches vNN
+br=f43 ./contrib/fedora/04-do_build_branches vNN
+```
+When every build is complete, run the script 05 command printed with the
+failure, once for the whole set.
+
+---
+
 ### "Build already exists" error in Koji
 
-Koji refuses to build an NVR that was already built.  The branch's spec is
-still at the old version — usually meaning the release files never made it to
-that branch.  Since script 04 copies the files from `main` itself, this
-normally only happens if the push to `main` (script 03) landed somewhere else.
-Check the branch and main:
+Koji refuses to build an NVR that already has a build.  Check which NVR the
+error names.
+
+If it is the new version (e.g. `ndctl-NN-1.fc44`), an earlier submission went
+through: for example, one that reported a failure but still created the task,
+or a retry of a branch that was already submitted.  There is nothing to
+rebuild.  Check its state, and once it is `COMPLETE` continue with script 05:
 ```bash
-git -C $DISTGIT log --oneline main | head -3     # should show "release vNN"
-git -C $DISTGIT log --oneline <branch> | head -3
+koji buildinfo ndctl-NN-1.fc44 | grep ^State
 ```
-If `main` is missing the release commit, see "Script ran on the wrong branch"
-below.  Once main is correct, retry the branch:
-`br=<branch> ./contrib/fedora/04-do_build_branches vNN`
+
+If it is an older version, the branch never got the release files.  Script 04
+copies them from `main`, so check that `main` has the release commit:
+```bash
+git -C "$DISTGIT" log --oneline main | head -3     # should show "release vNN"
+git -C "$DISTGIT" log --oneline f44 | head -3
+```
+If `main` is missing it, finish scripts 01-03 first.  Once main is correct,
+retry the branch:
+`br=f44 ./contrib/fedora/04-do_build_branches vNN`
 
 ---
 
@@ -365,14 +498,25 @@ that diverged branches work the same as clean ones.  No action needed.
 
 ### Bodhi update not submitted for a branch
 
-Retry just that branch (script 05 verifies the build then submits):
+First check https://bodhi.fedoraproject.org/updates/?packages=ndctl: a failed
+submission may still have created the update.  If it is not there, retry just
+that branch (script 05 verifies the build then submits), with the same `rel`
+and `bz` as the failed run, if any.  The retry commands script 05 printed
+already include them:
 ```bash
-br=<branch> ./contrib/fedora/05-do_submit_updates vNN
+br=f44 ./contrib/fedora/05-do_submit_updates vNN
 ```
-Or fully manually:
+Or fully manually (`--type=bugfix` for a `vNN.M` release; add `--bugs=NNNN`
+if the run used `bz`), then switch dist-git back to `main` for the next
+release:
 ```bash
-git -C $DISTGIT checkout <branch>
-cd $DISTGIT && fedpkg update --request=testing --type=enhancement --notes=release-vNN
+cd "$DISTGIT"
+fedpkg switch-branch f44
+fedpkg update --request=testing --type=enhancement --notes="Update to ndctl vNN.
+
+See the upstream release notes for details:
+https://git.kernel.org/pub/scm/utils/kernel/ndctl/ndctl.git/tag/?h=vNN"
+fedpkg switch-branch main
 ```
 
 ---
@@ -380,24 +524,5 @@ cd $DISTGIT && fedpkg update --request=testing --type=enhancement --notes=releas
 ### An unexpected rawhide update appeared in bodhi
 
 Not a problem.  Bodhi automatically creates an update for rawhide when the
-main build completes — nobody submits it, and script 05 deliberately skips
-rawhide for this reason.
-
----
-
-### Script ran on the wrong branch
-
-If scripts 01-03 ran while dist-git was on a stable branch (e.g. `f43`) instead
-of `main`, the new version commit landed on that branch only.  `main` still has
-the old version, and script 04 copies from `main`, so it would propagate the
-old version.
-
-To fix: copy the files from the branch where the commit landed onto `main`:
-```bash
-git -C $DISTGIT checkout main
-git -C $DISTGIT checkout f43 -- ndctl.spec .gitignore sources
-git -C $DISTGIT add ndctl.spec .gitignore sources
-git -C $DISTGIT commit -m "release vNN"
-git -C $DISTGIT push
-```
-Then proceed normally with script 04.
+main build completes — nobody submits it, and script 05 never submits one
+for rawhide for this reason.
diff --git a/contrib/fedora/common.sh b/contrib/fedora/common.sh
index 6a4705e8d72d..49b61a9c085c 100644
--- a/contrib/fedora/common.sh
+++ b/contrib/fedora/common.sh
@@ -80,3 +80,74 @@ preflight_check()
 	printf "  Dist-git branch: %s\n" "$(git -C "$DISTGIT" rev-parse --abbrev-ref HEAD)"
 	printf "=========================\n"
 }
+
+# select_branches: set the array 'branches' to the stable branches to work
+# on, from dist-git's origin/fNN remote-tracking branches (no fetch).  With
+# $br set, that one branch; otherwise the newest $num_stable, newest first.
+# Exits if Git fails or the selection cannot be made, so callers resolve
+# the list once and use the same array throughout.
+# shellcheck disable=SC2034,SC2154  # br and num_stable in, branches out
+select_branches()
+{
+	local refs ref n newest
+	local -a avail=() sorted=()
+
+	branches=()
+	if ! refs="$(git -C "$DISTGIT" for-each-ref --format='%(refname:strip=3)' refs/remotes/origin/)"; then
+		printf "ERROR: could not list the remote-tracking branches in %s\n" "$DISTGIT"
+		exit 1
+	fi
+	while IFS= read -r ref; do
+		if [[ $ref =~ ^f[0-9]+$ ]]; then
+			avail+=("${ref#f}")
+		fi
+	done <<< "$refs"
+	if ((${#avail[@]})); then
+		if ! newest="$(printf '%s\n' "${avail[@]}" | sort -rn)"; then
+			printf "ERROR: could not sort the stable branches\n"
+			exit 1
+		fi
+		while IFS= read -r n; do
+			sorted+=("f$n")
+		done <<< "$newest"
+	fi
+
+	if [[ $br ]]; then
+		if [[ ! $br =~ ^f[0-9]+$ ]]; then
+			printf "ERROR: br=%s is not a stable branch; use a name like br=f44\n" "$br"
+			if [[ $br == main || $br == rawhide ]]; then
+				printf "main (rawhide) is built by the full 04 run, and Rawhide gets its\n"
+				printf "bodhi update automatically; it needs no manual submission.\n"
+			fi
+			exit 1
+		fi
+		for ref in "${sorted[@]}"; do
+			if [[ $ref == "$br" ]]; then
+				branches=("$br")
+				return 0
+			fi
+		done
+		printf "ERROR: origin/%s not found in %s\n" "$br" "$DISTGIT"
+		printf "To refresh the remote-tracking branches: git -C %s fetch origin\n" "$DISTGIT"
+		exit 1
+	fi
+
+	if [[ ! $num_stable =~ ^[1-9][0-9]*$ ]]; then
+		printf "ERROR: num_stable=%s is not a positive number\n" "$num_stable"
+		exit 1
+	fi
+	if ((${#sorted[@]} == 0)); then
+		printf "ERROR: no origin/fNN branches found in %s\n" "$DISTGIT"
+		printf "To refresh the remote-tracking branches: git -C %s fetch origin\n" "$DISTGIT"
+		exit 1
+	fi
+	if ((${#num_stable} > 3 || num_stable > ${#sorted[@]})); then
+		printf "ERROR: num_stable=%s, but only %d stable branches found in %s: %s\n" \
+			"$num_stable" "${#sorted[@]}" "$DISTGIT" "${sorted[*]}"
+		printf "Select fewer with num_stable=%d or one with br=%s, or refresh the\n" \
+			"${#sorted[@]}" "${sorted[0]}"
+		printf "remote-tracking branches: git -C %s fetch origin\n" "$DISTGIT"
+		exit 1
+	fi
+	branches=("${sorted[@]:0:num_stable}")
+}
diff --git a/contrib/fedora/config.local.example b/contrib/fedora/config.local.example
index 0bb38dae9449..638e080df6d8 100644
--- a/contrib/fedora/config.local.example
+++ b/contrib/fedora/config.local.example
@@ -1,7 +1,8 @@
 # contrib/fedora/config.local
 #
 # Local machine configuration for the ndctl Fedora packaging scripts.
-# This file is NOT committed to git (see .gitattributes).
+# config.local is listed in .gitignore, so a normal 'git add' skips it.
+# (.gitattributes separately keeps contrib/fedora out of release archives.)
 #
 # SETUP: Copy this file to config.local and fill in your paths.
 #   cp config.local.example config.local
-- 
2.37.3

