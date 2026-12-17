Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538955;
	b=X6N6tcE43SwCpZ/tlM62VdjOulMVJ6mHIockugXb24P/9SYrXPfaV5ExDHNGqxJqpklG
	 Rqt7ICX+SmanO0upYAZFkNZJCy+9BjycpRlkwBeMqq8HVyqkbTJ6PVE7R9LGRlngPGhtZ
	 v8+lbT9K8xg5VWBrTVLrCYWkI8+D2ixdw4waWyFFA2OW64D7ucUXINbgFtbxCGGBfuiq1
	 V1owNnAttBDN7hjWuxHWo5wJ58mZRUnLUFeWMoJEdAAGNdB6PHcYYmLnkdAJIs2nQtLkl
	 FnPuM1+Zz8Zy4T9ib+lSL9dURzSHBs/vAy0ode5djCCV+J+gc2A7mmji6o7HmVmdyWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tpy8PPpFipj8vapFnIovoYRg6muaS8EKxlvzjqNa/DA=;
	b=baIO5x9oPtKwCiY3jtY5ykL/NqPaNCvkJtoBp2u1ZenvSW+LivOsoobds19qZNAlb4CC
	 hlp2bk56lGTp2ncd7U9Tzy/Xrxh9mkLf11vJzLW5UfE/RG3/AcPFCNSS3TkswR0y6KXCR
	 i2zatqs6L+jl59lWa4erTmwVb+GBe4c0AvRGuMxJI49M/7EDKxO31kHQ92yCCll1iiriY
	 xt+aoo2jtLXijvo9BY3WgUldumJZ9Jutmz0BfonI7Lhz1Ypf+ESzpzUobk7mCROv5ijy/
	 OihOhjksH72PJLubIGoK9cpHDYh1xo3WqMcF+ojkv/hTRrafnRfNVIWS6f47pymVocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LriRvyCd;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AED8606A31D
	for <nvdimm@lists.linux.dev>; Thu, 17 Dec 2026 20:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AED8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LriRvyCd
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0634667aaso8231605ad.0
        for <nvdimm@lists.linux.dev>; Thu, 17 Dec 2026 12:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797538954; x=1798143754; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tpy8PPpFipj8vapFnIovoYRg6muaS8EKxlvzjqNa/DA=;
        b=LriRvyCdgEbMFhPcKUPPAjE+MjdQ6rPyo3D0ZoYMtFukxFKBDo/SfFR3avKFOSnpGK
         Xjz7gBjVpi4wOBLI5aujV3v16jKACWE3/BowYwsamWYquntITT9D3EueV7xVYVAoRlUL
         hLZqTA0E3OHsPAlfC12vFQg1HfiKJ8ovHMvNr2W0+aGE8q8UQlS6pk1avxlvTkIsyvuN
         7e2oM9A6ldX5ajEZibJqazhM0pqHI4pRzp6AMO91NoXrv4s6oFu4rkzDGbtv6FlHJ9Tn
         sOi1/qmWzYhlIDp7RAQJ9H08gDO/1BnbJjJyubx2ggFx+tLmo3eGBVcxvrU7Fbq+DvB1
         VbUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538954; x=1798143754;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpy8PPpFipj8vapFnIovoYRg6muaS8EKxlvzjqNa/DA=;
        b=udCpQqlGKxyCHykI2QLvQYKZsxPPqqFb/nrODFneGQLhs2Oz06ddZhG/falJ5v5D72
         2bUZz5Vs5c4iQ5SrG5+qXBp03nw5np0tY93Wg1+F/LFaz1su39Kc6eBuvRRoha7+YK5O
         qop+ydrBhHjzmubo0lFeVnuSwO21XCKduifpEDSQ9AnmA8zqri/xnrXLmDDWn0c3i067
         bm9Z1sKo0z1xbSEGuuXE5l8auavl4ew/XrxRCBNW5EPek4/NgjI5Ds6dhGJ+eu8Lwnxx
         zaxRwGRbzs0qORtzngIHTPAQRdojTtl1b3qunLFmyePRL4+TdGk2skelZ9TfudX7sqIB
         YTRQ==
X-Forwarded-Encrypted: i=1; AL+hErFqsdwOtfrMLvxJzcbvymLC0+05SrlBofGLTnEuf/khvM/1obfqb+SRFt8fA1UtNlwtj7en/yo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGlaXCq2pr7wPAFXL4OUJl+VJD1G+mIX4MwYITK0Z3OAh8tIa+5
	II+c3z84iJPEHsZbCDc0cW23PxRn/n+J1TaBB0Gi09bfxbwlUqzT9z3q
X-Gm-Gg: AZFdTZfD+TuUUwnAha6YD9oCiCJ98ebqxdqT7iMzpnBVIgMgybs+Dp4X2kN5FmLm9jA
	yHA2qJ9qC3t+/fkqTqLavam+ms4TganI4vukOXSoLSLI5bSG++X4FgaZAK4QWw0V5i1HO3YHln8
	y5wizb3u1FgtiSDjGgPiRnMzvHX2hmFyjPrGG/FXAmSt7Li80lpx+1+oHIUfwjmQnLtPVUmpYHO
	iJ+pYkiaLIEQzrH2sG7GmUbxI262OzGbttGcUHSY3FPfg7EfUK1qMM15IzikaIgPDd9DXS1rTWs
	4uTf79BAoPbchr3I2LxSY14t9LCGOmm/+oaMZuFe1M0J5fVFL5MIW6vw1CczIncJ8B30J1nK5Bt
	Fu3ZI6Zg1tD7fK0cTLUmoX8KcbYQXreDNwZYRzfxiR6cdypdufEnYaSjRpw0A2rATkWWQlYO5Or
	+yYHfEpjYDpUIHCmOJJngJKCt/NGvmLMAYrrdS3lMqc1bbh4FrZ9Sd0ih44IJZM2G8xHLEJV+R6
	WtY+WPWoAZzmNvSc0U1IbLhE7XIcIqy2WJqdTJ7UfnifqVWrDwk9p2xjEDmoH8PKnOqNUXvKzkq
	A2BK4+/tb9SidgtcGOuQ6gwGsPHEzz9K45AIvda089xZr9140oUvKyM=
X-Received: by 2002:a17:902:ef4c:b0:2f5:540f:cc0d with SMTP id d9443c01a7336-2f5540fd33amr15280205ad.36.1797538953926;
        Thu, 17 Dec 2026 12:22:33 -0800 (PST)
Received: from localhost ([116.73.142.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b20sm85680205ad.20.2026.12.17.12.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:22:33 -0800 (PST)
Date: Fri, 18 Dec 2026 01:52:30 +0530
From: Shaikh Kamaluddin <shaikhkamal2012@gmail.com>
To: Alison Schofield <alison.schofield@intel.com>
Cc: linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, dave.jiang@intel.com,
	dave@stgolabs.net, jonathan.cameron@huawei.com,
	vishal.l.verma@intel.com, ira.weiny@intel.com,
	dan.j.williams@intel.com, benjamin.cheatham@amd.com
Subject: Re: [ndctl PATCH] cxl/test: Add ELC MCE alias retirement tests
Message-ID: <ayREhuZz-B7ylx_p@acer-nitro-anv15-41>
References: <20260906041844.13891-1-shaikhkamal2012@gmail.com>
 <arLv1oHxpiNCrgnw@aschofie-mobl2.lan>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <arLv1oHxpiNCrgnw@aschofie-mobl2.lan>

On Tue, Sep 22, 2026 at 02:15:02PM -0700, Alison Schofield wrote:
> On Sun, Sep 06, 2026 at 09:48:44AM +0530, Shaikh Kamaluddin wrote:
> > ELC alias retirement depends on the error severity and on whether
> > vendor-specific MCE rules consider the reported address usable. Add
> > regression coverage for these decisions to cxl-elc.sh.
> > 
> > Inject MCE records through the mce-inject debugfs interface and verify
> > the resulting bank status and alias-offlining messages in dmesg. Test
> > corrected and uncorrected errors on Intel, and exercise the poison,
> > deferred, and legacy bank-4 cases required by AMD address validation.
> 
> Hi Shaikh,
> 
> Thanks for taking this on. I ran it both ways: on a pre-fix kernel it
> fails on the corrected case, and with 6e7ab3c8107c ("cxl/mce: Avoid
> alias page retirement for corrected errors") applied the Intel cases
> pass. So it does detect the regression it was written for.
>

Hi Alison,

Sorry for delay response.
Thanks for running it against both Kernels.

> I do have a scope question about the vendor-specific coverage.
> 
> The cxl tests in this repo exercise behavior controlled by the cxl_test
> mock topology. CPU vendor, MCA bank layout, and SMCA capability aren't
> properties cxl_test controls. Should the test matrix depend on them?
>

No, I agree it shouldn't. Those cases test mce_usable_address() and the
vendor MCA decoding, not anything in the CXL driver. They also make the
result depend on the host (or the QEMU -cpu model) instead of the
cxl_test topology, so the same test can cover different paths, or skip,
on different machines.

> Looking at cxl_handle_mce(), I see these decision points:
> 
> if (mce_is_correctable(mce))			/* 1 */
> 	return NOTIFY_DONE;
> if (!mce_usable_address(mce))			/* 2 */
> 	return NOTIFY_DONE;
> spa = mce->addr & MCI_ADDR_PHYSADDR;
> if (!cxl_resource_contains_addr(p->res, spa))	/* 3 */
> 	return NOTIFY_DONE;
> if (spa >= p->res->start + p->cache_size)	/* 4 */
> 	spa_alias = spa - p->cache_size;
> else
> 	spa_alias = spa + p->cache_size;
> pfn = spa_alias >> PAGE_SHIFT;
> if (!pfn_valid(pfn))				/* 5 */
> 	return NOTIFY_DONE;
> ...
> if (!memory_failure(pfn, 0))			/* 6 */
> 	set_mce_nospec(pfn);
> 
> This patch mostly exercises 1 and 2. Point 2 is where the arch-specific
> MCE policy lives. Points 3 through 6 are driven by the cxl_test topology.
> 
> Could we keep this test focused on the behavior cxl_test controls and go
> deeper on those cases instead? Can we test both alias directions, the
> boundary between them, and an SPA outside the ELC region.
> 

Agreed. For v2 I'll drop the vendor dispatch, bank discovery, has_bank(),
non_b4_bank and the AMD matrix, and cover:

  - corrected error in the cache half: no alias offlining (keeps the
    regression check for 6e7ab3c8107c)
  - uncorrected, cache half: alias at spa + cache_size
  - uncorrected, upper half: alias at spa - cache_size
  - boundary: start + cache_size - PAGE_SIZE and start + cache_size
  - uncorrected SPA outside the region: no alias offlining

Each injected SPA and its alias will both be taken from offline lsmem
ranges.

To get past mce_usable_address() on both vendors without per-vendor
records, I'd set the Poison bit (bit 43) in both injected records:
0x9c00080000000080 (corrected) and 0xbc00080000000080 (uncorrected).
Intel ignores that bit for the usable-address check; AMD requires it.

The downside is that on AMD a corrected record with Poison set is not
something real hardware reports. Software injection accepts it, and
the correctable filter still rejects it as expected, but it's a
synthetic encoding. The alternative is to run the MCE subtest only on
Intel and skip it elsewhere. Which would you prefer?


> That would mean dropping the vendor dispatch, bank discovery, has_bank(),
> non_b4_bank, and the AMD matrix from this patch.
> 
> I don't think that analysis should be thrown away. It looks like useful
> coverage of the arch-specific MCE handling. Could we treat that as separate
> follow-on work and discuss the appropriate test mechanism and home with the
> x86 MCE maintainers rather than making it part of v2?
>

Yes. v2 will contain only the cxl_test-focused cases above. I'll take the
vendor-specific matrix (Intel corrected/uncorrected, AMD poison/deferred,
legacy bank-4 DRAM ECC) to linux-edac separately and ask the x86 RAS
maintainers where coverage of mce_usable_address() should live and how
they'd prefer it to be exercised.

> More feedback on the cxl test appropriate pieces inline -
> 
> > 
> > Derive the ELC SPA and its alias from cxl-list output, select offline
> > test addresses from lsmem, and discover available MCA banks dynamically.
> > Use a distinct SPA for each case and clean up modules loaded by the test.
> > 
> > Suggested-by: Ben Cheatham <benjamin.cheatham@amd.com>
> > Suggested-by: Alison Schofield <alison.schofield@intel.com>
> > Signed-off-by: Shaikh Kamaluddin <shaikhkamal2012@gmail.com>
> > ---
> > Testing:
> > The test was run under virtme-ng with cxl_test configured for Extended
> > Linear Cache operation:
> > 
> > Intel, GenuineIntel:
> > --------------------
> > 
> > 1. vng -v -r ./arch/x86/boot/bzImage --disable-kvm --qemu-opts='-cpu Skylake-Server-v4,+mce,+mca -m 4G -machine q35,cxl=on -object memory-backend-ram,id=cxl-mem0,size=512M -device pxb-cxl,bus_nr=12,bus=pcie.0,id=cxl.0 -device cxl-rp,port=0,bus=cxl.0,id=root_port0,chassis=0,slot=0 -device cxl-type3,bus=root_port0,volatile-memdev=cxl-mem0,id=cxl-mem-device0 -M cxl-fmw.0.targets.0=cxl.0,cxl-fmw.0.size=512M'
> > 
> > 2 . Go to ndctl-main directoy with this patches 
> > 
> > env NDCTL="$PWD/build/ndctl/ndctl" 
> > DAXCTL="$PWD/build/daxctl/daxctl" 
> > CXL="$PWD/build/cxl/cxl" 
> > ./test/cxl-elc.sh
> > 
> > RESULT:
> > --------
> > 
> > PASS Intel corrected: alias no
> > PASS Intel uncorrected: alias yes
> > CXL ELC MCE validation passed for GenuineIntel: 2 cases
> > -----------------------------------------------------------------
> > 
> > AMD, AuthenticAMD legacy MCA: 
> > -----------------------------
> > 
> > 1. vng -v -r ./arch/x86/boot/bzImage --disable-kvm --qemu-opts='-cpu EPYC-Milan -m 4G -machine q35,cxl=on -object memory-backend-ram,id=cxl-mem0,size=512M -device pxb-cxl,bus_nr=12,bus=pcie.0,id=cxl.0 -device cxl-rp,port=0,bus=cxl.0,id=root_port0,chassis=0,slot=0 -device cxl-type3,bus=root_port0,volatile-memdev=cxl-mem0,id=cxl-mem-device0 -M cxl-fmw.0.targets.0=cxl.0,cxl-fmw.0.size=512M'
> > 
> > 2. Go to ndctl-main directoy with this patches  
> > env NDCTL="$PWD/build/ndctl/ndctl" 
> > DAXCTL="$PWD/build/daxctl/daxctl" 
> > CXL="$PWD/build/cxl/cxl" 
> > ./test/cxl-elc.sh
> > 
> > RESULT:
> > ---------
> > PASS AMD plain corrected: alias no
> > PASS AMD plain uncorrected: alias no
> > PASS AMD poison-only (invalid encoding): alias no
> > PASS AMD deferred without poison: alias no
> > PASS AMD deferred with poison: alias yes
> > PASS AMD uncorrected with poison: alias yes
> > PASS AMD bank-4 non-memory poison (invalid encoding): alias no
> > PASS AMD legacy bank-4 corrected DRAM ECC: alias no
> > CXL ELC MCE validation passed for AuthenticAMD: 8 cases
> > 
> >  test/cxl-elc.sh | 313 +++++++++++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 312 insertions(+), 1 deletion(-)
> > 
> > diff --git a/test/cxl-elc.sh b/test/cxl-elc.sh
> > index cfa09cb..bd600b4 100755
> > --- a/test/cxl-elc.sh
> > +++ b/test/cxl-elc.sh
> > @@ -8,6 +8,30 @@ rc=77
> >  
> >  set -ex
> >  
> > +mce_inject_loaded=0
> > +
> > +cleanup()
> > +{
> > +	local status=$?
> > +	local cleanup_status=0
> > +
> > +	trap - EXIT ERR
> > +	set +e
> > +
> > +	if ((mce_inject_loaded)); then
> > +		modprobe -r mce-inject || cleanup_status=1
> > +	fi
> > +
> > +	modprobe -r cxl_test || cleanup_status=1
> > +
> > +	if ((status == 0 && cleanup_status != 0)); then
> > +		status=1
> > +	fi
> > +
> > +	exit "$status"
> > +}
> > +
> > +trap cleanup EXIT
> >  trap 'err $LINENO' ERR
> 
> 
> Don't need EXIT trap and status rewrite here.
> The cxl tests generally use the ERR trap and unload explicitly. For a
> multi-module example, cxl-dax-hmem.sh has an unload() helper using:
> modprobe -r ... 2>/dev/null || true
> 
> Could we follow that pattern here and leave the test result coming from
> err()/do_skip()?
> 
> 

Sure. v2 drops cleanup() and the EXIT trap, and adds an unload() helper
following cxl-dax-hmem.sh. It's called at the end of the test and
before each do_skip.


> >  
> >  check_prereq "jq"
> > @@ -85,10 +109,297 @@ compare_bases()
> >  	((cxlrd_hpa == ep1_hpa - ep1_size)) || err "$LINENO"
> >  }
> >  
> > +mce_skip()
> > +{
> > +	echo "SKIP CXL ELC MCE subtest: $*"
> > +	return 0
> > +}
> > +
> 
> 
> Please use do_skip() here.
> 
> As written, a prerequisite failure returns 0, so meson reports PASS even
> if none of the MCE coverage ran. I think this test needs to be
> all-or-nothing: if its prerequisites aren't available, the test should
> SKIP rather than PASS with cases omitted.
> 
> 

Agreed. mce_skip() goes away. Each missing prerequisite (non-x86,
mce-inject, mce tracepoint, not enough offline ELC addresses) will call
unload and then do_skip, so the modules aren't left loaded on the skip
path.


> > +dmesg_count()
> > +{
> > +	dmesg | grep -F -c -- "$1" || true
> > +}
> > +
> > +wait_for_dmesg()
> > +{
> > +	local pattern="$1"
> > +	local previous="$2"
> > +	local count
> > +
> > +	for _ in {1..50}; do
> > +		count="$(dmesg_count "$pattern")"
> > +		((count > previous)) && return 0
> > +		sleep 0.1
> > +	done
> > +
> > +	return 1
> > +}
> 
> 
> Do we want to count matches across the whole ring buffer?
> 
> What happens if the ring buffer wraps between the before and after
> samples? Also, are messages left by an earlier run something the
> negative checks need to account for?
> 
> cxl-translate.sh has the pattern of recording a start time and looking
> at messages since that point. Could a scoped log window work here?
> 
>

You're right. Counting across the whole buffer breaks if it wraps, and
messages from an earlier run with the same address could make a
negative check pass or fail for the wrong reason. v2 drops the global
counts. Injection is confirmed with the mce_record tracepoint (more on
that below). For the alias decision, v2 records a start point before
each case, following cxl-translate.sh, and only looks at messages
logged after it.


> > +
> > +address_is_offline()
> > +{
> > +	local address="$1"
> > +	local range start end
> > +
> > +	while read -r range; do
> > +		[[ "$range" == *-* ]] || continue
> > +		start=$(( ${range%%-*} ))
> > +		end=$(( ${range##*-} ))
> > +		((address >= start && address <= end)) && return 0
> > +	done < <(echo "$lsmem_json" | jq -r \
> > +		'.memory[] | select((.state | ascii_downcase) == "offline") |
> > +		 .range')
> 
> 
> With set -x, doesn't this expand the JSON into the trace each time this
> is evaluated?
> 
> Could the offline ranges be parsed once and then iterated?
> 
>

Yes, it does. v2 parses the offline ranges once into an array of
start/end pairs and walks that array, so the JSON appears in the trace
only once.


> > +
> > +	return 1
> > +}
> > +
> > +find_offline_spas()
> > +{
> > +	local nr_spas="$1"
> > +	local range start end low high candidate alias spa_string alias_string
> > +	local page_size region_end cache_end i
> > +	local stride=0x10000
> > +
> > +	lsmem_json="$(lsmem --json --bytes --output RANGE,STATE)"
> > +	page_size="$(getconf PAGESIZE)"
> > +	region_end=$((region_hpa + region_size))
> > +	cache_end=$((region_hpa + elc_size))
> > +	inject_spas=()
> > +	alias_spas=()
> > +
> > +	while read -r range; do
> > +		[[ "$range" == *-* ]] || continue
> > +		start=$(( ${range%%-*} ))
> > +		end=$(( ${range##*-} ))
> > +
> > +		low=$start
> > +		((low < region_hpa)) && low=$region_hpa
> > +		high=$((end + 1))
> > +		((high > cache_end)) && high=$cache_end
> 
> 
> Doesn't limiting high to cache_end mean every injected SPA comes from
> the first half of the ELC region?
> 
> If so, aren't we only exercising:
> 
> spa_alias = spa + p->cache_size;
> 
> and never:
> 
> spa_alias = spa - p->cache_size;
> 
> Could we select addresses from both halves? Are there other useful
> boundary cases?
> 
> 


Yes, v1 only exercised the spa + cache_size direction. In v2 each case
picks its SPA by offset into the region, and both the SPA and its alias
must be offline:

  - start                      -> alias start + C
  - inside the lower half      -> alias spa + C
  - start + C - PAGE_SIZE      -> alias start + 2C - PAGE_SIZE
  - start + C                  -> alias start
  - inside the upper half      -> alias spa - C
  - start + 2C - PAGE_SIZE     -> alias start + C - PAGE_SIZE
  - an SPA outside the region  -> no alias offlining

plus the corrected-error case in the lower half for the 6e7ab3c8107c
regression check.


> > +		((low < high)) || continue
> > +
> > +		# Stay away from the first pages of the hotplugged range.
> > +		candidate=$((low + stride))
> > +		candidate=$((
> > +			(candidate + page_size - 1) / page_size * page_size
> > +		))
> > +		inject_spas=()
> > +		alias_spas=()
> > +		for ((i = 0; i < nr_spas; i++)); do
> > +			candidate=$((candidate + (i > 0 ? stride : 0)))
> > +			alias=$((candidate + elc_size))
> > +			((candidate < high && alias < region_end)) || break
> > +			address_is_offline "$alias" || break
> > +			printf -v spa_string '0x%x' "$candidate"
> > +			printf -v alias_string '0x%x' "$alias"
> > +			inject_spas+=("$spa_string")
> > +			alias_spas+=("$alias_string")
> > +		done
> > +		((${#inject_spas[@]} == nr_spas)) || continue
> > +		return 0
> > +	done < <(echo "$lsmem_json" | jq -r \
> > +		'.memory[] | select((.state | ascii_downcase) == "offline") |
> > +		 .range')
> > +
> > +	return 1
> > +}
> > +
> > +discover_mca_banks()
> > +{
> > +	local path name
> > +
> > +	for path in \
> > +		/sys/devices/system/machinecheck/machinecheck0/bank[0-9]*; do
> > +		[[ -e "$path" ]] || continue
> > +		name="${path##*/}"
> > +		printf '%s\n' "${name#bank}"
> > +	done | sort -n -u
> > +}
> > +
> > +has_bank()
> > +{
> > +	local wanted="$1"
> > +	local bank
> > +
> > +	for bank in "${mca_banks[@]}"; do
> > +		[[ "$bank" == "$wanted" ]] && return 0
> > +	done
> > +
> > +	return 1
> > +}
> > +
> > +select_mce_parameters()
> > +{
> > +	local bank
> > +
> > +	vendor="$(awk '/^vendor_id/{ print $3; exit }' /proc/cpuinfo)"
> > +	readarray -t mca_banks < <(discover_mca_banks)
> > +	((${#mca_banks[@]})) || return 1
> > +
> > +	case "$vendor" in
> > +	GenuineIntel)
> > +		test_bank="${mca_banks[-1]}"
> > +		test_case_count=2
> > +		;;
> > +	AuthenticAMD)
> > +		# The usable-address corrected-error case is the legacy bank-4 DRAM
> > +		# ECC encoding (XEC 8). It is not valid for an SMCA bank.
> > +		grep -qw smca /proc/cpuinfo && return 1
> > +		has_bank 4 || return 1
> > +		non_b4_bank=
> > +		for bank in "${mca_banks[@]}"; do
> > +			[[ "$bank" == 4 ]] || non_b4_bank="$bank"
> > +		done
> > +		[[ -n "$non_b4_bank" ]] || return 1
> > +		test_case_count=8
> > +		;;
> > +	*)
> > +		return 1
> > +		;;
> > +	esac
> > +}
> 
> 
> The above host specfic funcs should move out of this test.
> 
>

Agreed. discover_mca_banks(), has_bank() and select_mce_parameters()
are removed from v2, along with the vendor matrix, per your earlier
comment.


> > +
> > +inject_mce()
> > +{
> > +	local status="$1"
> > +	local bank="$2"
> > +	local mce_inject=/sys/kernel/debug/mce-inject
> > +
> > +	echo sw > "$mce_inject/flags"
> > +	echo "$status" > "$mce_inject/status"
> > +	echo 0x80 > "$mce_inject/misc"
> 
> 
> That 0x80 needs a comment.
> 
> 
>

Will add:

	# MCi_MISC: address LSB (bits 5:0) = 0 and address mode
	# (bits 8:6) = 2 (physical), so mce_usable_address() accepts
	# the address at page granularity.

> > +	echo "$inject_spa" > "$mce_inject/addr"
> > +	echo "$bank" > "$mce_inject/bank"
> 
> Also isn't the write to "bank" what triggers the injection? If so,
> could that ordering get a comment too, since it needs to remain last?
> 
> 
>

Yes, the write to bank triggers the injection. Will add:

	# Writing the bank triggers the injection; keep it last.


> > +}
> > +
> > +run_mce_case()
> > +{
> > +	local name="$1"
> > +	local status="$2"
> > +	local bank="$3"
> > +	local expect_alias="$4"
> > +	local index="$5"
> > +	local alias_msg bank_msg status_tag
> > +	local alias_before bank_before
> > +
> > +	inject_spa="${inject_spas[$index]}"
> > +	alias_spa="${alias_spas[$index]}"
> > +	alias_msg="Offlining aliased SPA address0: $alias_spa"
> > +	status_tag="${status#0x}"
> > +	bank_msg="Bank $bank: $status_tag"
> 
> 
> Does this depend on status already being written as exactly 16 hex
> digits to match __print_mce()?
> 
> Would formatting it explicitly be safer? like -
> 
> printf -v status_tag '%016x' "$status"
> 
> 
>

Yes, it relied on that. With the tracepoint below, the bank message
match goes away and status is compared numerically. Wherever a string
match is still needed, I'll use printf '%016x' as you suggest.



> > +	alias_before="$(dmesg_count "$alias_msg")"
> > +	bank_before="$(dmesg_count "$bank_msg")"
> > +
> > +	inject_mce "$status" "$bank"
> > +	wait_for_dmesg "$bank_msg" "$bank_before" || err "$LINENO"
> > +
> > +	if [[ "$expect_alias" == "yes" ]]; then
> > +		wait_for_dmesg "$alias_msg" "$alias_before" || err "$LINENO"
> > +	else
> > +		(($(dmesg_count "$alias_msg") == alias_before)) || \
> > +			err "$LINENO"
> > +	fi
> 
> Wondering about checking dmesg at all. Would an mce_record tracepoint give
> us a more reliable indication that the injection occurred? cxl-poison.sh
> and cxl-events.sh already have examples of using tracefs. (Which would 
> make irrelevant my comments about dmesg log checking earlier.)
>

Agreed. v2 confirms each injection with an mce:mce_record event
(bank/status/addr), following cxl-poison.sh.

For the alias decision there's no tracepoint I can use: cxl_handle_mce()
has none, and memory_failure() returns before memory_failure_event for
the offline aliases the test uses. So that check stays on the driver's
"Offlining aliased SPA" message, scoped to the window after the
injection. Open to a better signal if you have one.

> Stopping here for now. Will pick up again in a v2 that's been trimmed.
>

Thanks. I'll send the trimmed v2 with these changes.

--Shaikh 

> -- Alison
> 
> 
> 
> 
> > +
> > +	echo "PASS $name: SPA $inject_spa, alias $alias_spa, bank $bank, alias $expect_alias"
> > +}
> > +
> > +run_intel_mce_cases()
> > +{
> > +	run_mce_case "Intel corrected" 0x9c00000000000080 \
> > +		"$test_bank" no 0
> > +	run_mce_case "Intel uncorrected" 0xbc00000000000080 \
> > +		"$test_bank" yes 1
> > +}
> > +
> > +run_amd_mce_cases()
> > +{
> > +	# Mirror the full AMD matrix documented with the kernel fix. The two
> > +	# poison-only records have UC=0 and Deferred=0, so they are not valid
> > +	# architectural records. Keep them as software-injection robustness
> > +	# coverage and expect the corrected-error filter to reject them.
> > +	run_mce_case "AMD plain corrected" 0x9c00000000000080 \
> > +		"$non_b4_bank" no 0
> > +	run_mce_case "AMD plain uncorrected" 0xbc00000000000080 \
> > +		"$non_b4_bank" no 1
> > +	run_mce_case "AMD poison-only (invalid encoding)" \
> > +		0x9c00080000000080 "$non_b4_bank" no 2
> > +	run_mce_case "AMD deferred without poison" 0x9c00100000000080 \
> > +		"$non_b4_bank" no 3
> > +	run_mce_case "AMD deferred with poison" 0x9c00180000000080 \
> > +		"$non_b4_bank" yes 4
> > +	run_mce_case "AMD uncorrected with poison" 0xbc00080000000080 \
> > +		"$non_b4_bank" yes 5
> > +	run_mce_case "AMD bank-4 non-memory poison (invalid encoding)" \
> > +		0x9c00080000000080 4 no 6
> > +	run_mce_case "AMD legacy bank-4 corrected DRAM ECC" \
> > +		0x9c00000000080000 4 no 7
> > +}
> > +
> > +test_mce_alias()
> > +{
> > +	local region_json
> > +
> > +	[[ "$(uname -m)" == "x86_64" ]] || {
> > +		mce_skip "x86_64 is required"
> > +		return 0
> > +	}
> > +	command -v lsmem >/dev/null 2>&1 || {
> > +		mce_skip "lsmem is unavailable"
> > +		return 0
> > +	}
> > +
> > +	region_json="$(echo "$json" | jq -c --arg region "$region" \
> > +		'.[] | select(.region == $region)')"
> > +	region_hpa="$(echo "$region_json" | jq -r '.resource // empty')"
> > +	region_size="$(echo "$region_json" | jq -r '.size // empty')"
> > +	elc_size="$(echo "$region_json" | jq -r \
> > +		'.extended_linear_cache_size // empty')"
> > +
> > +	[[ "$region_hpa" =~ ^[0-9]+$ ]] || err "$LINENO"
> > +	[[ "$region_size" =~ ^[0-9]+$ ]] || err "$LINENO"
> > +	[[ "$elc_size" =~ ^[0-9]+$ ]] || err "$LINENO"
> > +	((elc_size > 0x10000 && region_size >= elc_size * 2)) || \
> > +		err "$LINENO"
> > +
> > +	select_mce_parameters || {
> > +		mce_skip "no supported MCA bank configuration for $vendor"
> > +		return 0
> > +	}
> > +
> > +	if [[ ! -d /sys/module/mce_inject ]]; then
> > +		modprobe mce-inject || {
> > +			mce_skip "mce-inject module is unavailable"
> > +			return 0
> > +		}
> > +		mce_inject_loaded=1
> > +	fi
> > +	[[ -d /sys/kernel/debug/mce-inject ]] || {
> > +		mce_skip "mce-inject debugfs interface is unavailable"
> > +		return 0
> > +	}
> > +
> > +	find_offline_spas "$test_case_count" || {
> > +		mce_skip "offline lsmem range lacks enough ELC test addresses"
> > +		return 0
> > +	}
> > +
> > +	case "$vendor" in
> > +	GenuineIntel)
> > +		run_intel_mce_cases
> > +		;;
> > +	AuthenticAMD)
> > +		run_amd_mce_cases
> > +		;;
> > +	esac
> > +
> > +	echo "CXL ELC MCE validation passed for $vendor: $test_case_count cases"
> > +}
> > +
> >  find_region
> >  retrieve_info
> >  compare_sizes
> >  compare_bases
> >  
> > +# Check before injecting the expected machine-check messages.
> > +check_dmesg "$LINENO"
> > +test_mce_alias
> >  check_dmesg "$LINENO"
> > -modprobe -r cxl_test
> > 
> > base-commit: 15e932c4e1318a9608ad9b799ad83a32a8b5970d
> > -- 
> > 2.43.0
> > 
