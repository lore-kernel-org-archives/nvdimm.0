Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296699;
	b=aDyOaXIMNmt5vXjvu1pdWb7LZLJ/kH1eWxsBbobiOzLcUajuAvIKmzjG1sF9mrJDocpZ
	 iOwRaBrV54LUNBOAEr2Qkw4P3xuUTZvfMtmB2BSZdTsJaALknpVGQGJWvs4TOwTy0qOHo
	 MwNGmAyJ0hIUigwa+CAK70nH1sGOLiUrnNgxlTjeWOei9gxONSblgkMNTof0JXbjxSJ+p
	 HfcZ3E8EHaSs6FRCeDTu9z+wVSVr3xt6jSLEPpRW6qDbcZ/y53qZqv2oOXzBlm8dYoyDE
	 3SptPb8m37FRECna9m3Coz/Yia7SMJZWH1701Hfmp8Ng/GqizBwScuUPYG+lecq6HIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cXdZt3abkek6W+Zf6YbeznyDmGowVM6ieW4ooDxgPIE=;
	b=v6vpzHDLg2xvJMVH5HmAX7G1KvGHsNhS0aF7J3rWnMD/epBE3Dk2uV5c0RIVjpE5TuTC
	 wKLd8Z5vFJuBW3NT6+oi6A07YQuTHwc6pp1pFtfVW3Tu3JbNTineRvzJYaznDdqP90hSo
	 tqJ46jnuJEoNRRjhGgHg7hwZYIYQfyNou8qNzOt0Tv9Jj/QKn3RbFkc2vMvPjfb3gAenm
	 3N8/HZJddA2rOl5vr/gVqDu/4XwWuU+PFCGkCNTjf9nJR8N8ut84KZjTZnWAe3jtdp2vJ
	 EkGsVQs8cE9s2BbaFLHsmroE78kFPWlmcyrfJ0Q8zN4+DGiRUw8gitXPNq34gFg6cPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJtZPM1v;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD11606A31F
	for <nvdimm@lists.linux.dev>; Tue, 15 Dec 2026 01:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJtZPM1v
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389abda70cbso268260eec.0
        for <nvdimm@lists.linux.dev>; Mon, 14 Dec 2026 17:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797296698; x=1797901498; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cXdZt3abkek6W+Zf6YbeznyDmGowVM6ieW4ooDxgPIE=;
        b=cJtZPM1v4MN4U5ULXs43azYm2J2XMOpOryy1B/rEF8OK7QJisuCcPHM6U9W88aYp7t
         d/k3pAL87O7JA53BPv2RmHtJvOQeRa6xh/PFohNEXXV+zulCQukUFlmw2ZvMYd7B53mq
         +uRab15a6oZpSlHgnjwu0RVC9SpKOVJH1+X+sd7hP8cvTDdxD9Q3ZFlvsf/RflesiReV
         p2GtmzAkdOoirhkLqiP+gATlSdE/8v1YQMyXeCcCWU51VLPHizKp4NnmWLbHia545KfE
         ES6aIkQ4HJEcq07LXnZVpUudQyqdnvx/N4hCxd+LYZVOzS1vUuUhafbdMmDipjXNSu9T
         01Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296698; x=1797901498;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXdZt3abkek6W+Zf6YbeznyDmGowVM6ieW4ooDxgPIE=;
        b=lsb6zcE+dlJrqKWD3ERvcwvUeoAjyQaxyOLP1SUvHuHt+1j+iCVFPih+oc2qkpyL/t
         GYZ+XtPT67W8sGE/wJYS/uJdKL0QstQUBkNcEd2Ma2/6H8aVjf2yU9+mheFX0BMsrn95
         DxbzgoECHZ4WzKMt8RppKFoMgrLLWdkIeqkLobyDPaSCuTty4yS1URLo5Lv9ZQ+uNvdB
         0jHlnMqFemaBzSMPGJt6K+a0OXF1GBABlWMZlgnfdbPz/E/LVyguOflgd4VApZj6AvMg
         VMjHPduBB1YmOWCvo1yp4kNrwKsq+TudG98LS5xxBAK7nmuhbJ0BksFlmRMtMXA/OPWA
         xkeA==
X-Forwarded-Encrypted: i=1; AL+hErER0MZGnWfoHe/r/osJfhCn9hjdmpGQNblARtTvCFODUmkxTXfWUDay4VE9XLrZltdiMW+ByvI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFOV8KP46pDeyu1yQVAK0Dy49kxeODUAPXWUpJgR2J3nA0xcakH
	4Rg2686HZJcqBOeMmFVTxUJgrxZ1BD97Y6IQRku+Q//XXVVxy1P1AzYq
X-Gm-Gg: AZFdTZc0nqtYfvtEOpKQFqu+vDSMye7yJ3bcnCUU6CFq1lu58ZzMAnluafRi46gl2QN
	de2eG/u+2/csTgqDJB4/cq6tG0PcPi+++uJgqSmHsggyrqYI10NyvVsb2kNgqb8E+6S6xnB8Qmt
	KevXkoMMwXYg4LM8BcfvaEmY7CK1scTwa8RHfr6/p2rU+59IyOmpnZOW2X3/pCqOkQM46JXY2wO
	Z0TCZxxXC1rKhtfezQ/LqATAizV6RVas6DJl/ZL6jIy/YLiKSlMpxhrLmDMf6EZSg8rzOV9PZgP
	q2IaicagxfUuBmSLQqTSiq7mtD/kCxesqzvQ32mnEbKHKlIblIyADcxxDaDunFrmpoAoTU8AiiH
	bbvmYCv5ZiU1oavoHTKie3XPbgnjMQDIpCHIM0rwtIw8T4vJbB91meiqpM+f7dz82iCs1nH/6bL
	7hoqtZN3LBso3vLHWjpd5QxhAW6QuJ6Jioj47SHMamyMo/Wy1urnL31JToo1SMiYqVF/Qx+qAIH
	fSE/zBFmaaKmVCZOvlMbvpxbnGTONT417B4P4tBMdaKQ3oXmuEwQSlrjhUOisliIhveHGhS+s+0
	7nLNw4Hp9qG6cPWAhuEFW90r3/6rFzkvYWlDAidEHAMNjXSxAERJQXQGlfM=
X-Received: by 2002:a05:7300:542:b0:389:9758:295f with SMTP id 5a478bee46e88-38a40b4e207mr624606eec.29.1797296697885;
        Mon, 14 Dec 2026 17:04:57 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm719940eec.26.2026.12.14.17.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:04:57 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 10:06:33 +0900
To: Alison Schofield <alison.schofield@intel.com>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v1 00/14] DCD CXL Series: Dynamic Capacity extent handling
Message-ID: <ayCSmVueSGaawz57@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <aw4bopwSt4cxdttI@aschofie-mobl2.lan>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw4bopwSt4cxdttI@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 04:58:10PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:24AM +0900, Anisa Su wrote:
> > As discussed previously, the remaining DCD series will be split for
> > reviewability. I made the following split:
> 
> Describing the split is important, yet I'd still like a blurb for 
> those not reading the history. ie  - say what Dynamic Capacity Devices are,
> what the kernel cannot do with them today, then what this half adds (as
> you write below).
> 
Makes sense, will add to v2 cover letter.

> 
> > 
> >     DCD CXL Core half (current series) enables:
> >         - pointing an endpoint decoder at a DC partition
> >         - creating dax_cxl region for DCD (0-sized until resources added)
> >         - processing Add / Release Capacity events
> >         - sending DC Add/Release Response back to the device.
> > 
> > DCD stays disabled here too. The follow up:
> > 
> >   DCD DAX Series:
> >                 - create dax_resources from accepted extents
> >                 - build DAX devices from tag groups
> >                 - prevent opening devdax w/write permission on read-only partition
> >                 - expose tag_groups / extents in sysfs,
> >                 - create_dynamic_ram*_region root decoder files for manual region creation
> >                 - tools/testing/cxl additions for DCD
> >                 - enable DCD
> > 
> > 	^ NDCTL set goes with this one
> > 
> > Nothing in this series is reachable at runtime as posted: with
> > dcd_supported false no DC partition exists, the decoder mode store
> > refuses the dynamic_ram modes, no DC region can be created, and no
> > DCD event is ever read.  The intent is to get the extent handling
> > reviewed on its own while the DAX side follows.  Testing below is done
> > with the full series.
> > 
> 
> I'll start a separate thread on testing this series (since nothing
> here is reachable).
> 
> 
> 
> > Patch Organization
> > ==================
> >    1: (helper) region search returns the endpoint decoder for a DPA.
> >    2: Add dynamic_ram* endpoint decoder modes.
> >    3: Set up DC DAX region: 0-size seed device, with 0 HPA until extents
> >       are added as children
> >  4-5: Set up event handler pipeline with stubbed add/release logic
> > 6-10: Add Capacity: Fill in add logic, introduce cxl_dc_tag_group /
> >       dc_extent objects, verify extent alignement, shared_extn_seq,
> >       check tag uniqueness, etc.
> >   11: Release Capacity: release tag groups as a whole, send Release
> >       DC response.
> >   12: Recover existing extents when a DC region's dax_region probes
> >   13: Rrace event for Dynamic Capacity event records.
> >   14: Documentation of the extent handling.
> > 
> > It will probably be useful to read over patch 14 (documentation) first
> > which explains how tags/shared extent sequence #s are handled.
> > 
> > 
> > [RFC] Sysfs interface
> > =====================
> > Since the sysfs interface spans both series, it's described here as
> > a whole so the decoder modes in patch 2 can be read in context. The
> > whole section is RFC, but especially endpoint decoder mode and the
> > root decoder create region files.
> > 
> > Memdev partition (exposed in follow up series):
> >         memX/ram/{size,qos_class}
> >         memX/pmem/{size,qos_class}
> >         memX/dynamic_ram_1/{size,qos_class,shareable,read_only}
> > 
> > Currently, only 1 DC partition is supported, but multiple would look
> > like this:
> >         memX/dynamic_ram_1/{size,qos_class,shareable,read_only}
> >         memX/dynamic_ram_2/{size,qos_class,shareable,read_only}
> >         ...
> >         memX/dynamic_ram_8/{size,qos_class,shareable,read_only}
> > 
> > dynamic_ram_X tells users which index they are looking at.
> > 
> > * Endpoint decoder mode (patch 2):
> >         decoderX.Y/mode/{dynamic ram |
> 
> s/dynamic ram/dynamic_ram
> Note this is correct as 'dynamic_ram' in actual ABI file, just not
> here for reader.
> 
> 
> >                          dynamic_ram_shared |
> >                          dynamic_ram_ro |
> >                          dynamic_ram_shared_ro}
> > 
> > The code exists in the current series, but is not exposed because
> > dcd is turned off. It is necessary to keep in the current series
> > rather deferred for the follow up because extents need a parent
> > DAX_CXL region that is dc-capable, which requires an endpoint decoder with
> > dynamic_ram* mode
> > 
> > A decoder's DPA is allocated from a DC partition by writing one
> > of dynamic_ram, dynamic_ram_shared, dynamic_ram_ro or
> > dynamic_ram_shared_ro to decoderX.Y/mode. We only support 1 DC
> > partition today, so it must match the partition's read_only
> > and shareable attributes exactly. But for multiple, the intent
> > is to iterate over DC partitions and find the first one that
> > matches. If none match, it's refused with -ENXIO.
> 
> Code returns -EINVAL from cxl_dpa_set_part(), the same for an
> unknown string. -ENXIO is only from mode_store() we DCD disabled.
> 
Yes, thanks for correcting that

> 
> > 
> > So users can specify "I want to use the shareable partition", or
> > "I want to use the read_only partition".
> > 
> > But if there were a device with multiple DC partitions that have
> > the same shareable/read-only attributes, the user will not be
> > able to select the specific partition.
> > 
> > So the other choice is to have dynamic_ram_{1-8} as the possible
> > modes (so in this series with only the first partition enabled,
> > the only choice would be dynamic_ram_1).
> > 
> > * Root decoder create files & region mode (in follow-up series):
> >         decoder0.0/create_dynamic_ram_region |
> >                    create_dynamic_ram_shared_region |
> >                    create_dynamic_ram_ro_region |
> >                    create_dynamic_ram_shared_ro_region
> > 
> >         regionX/mode/{dynamic ram |
> >                       dynamic_ram_shared |
> >                       dynamic_ram_ro |
> >                       dynamic_ram_shared_ro}
> > 
> > The decoder0.0/create_dynamic_ram_* fixes the region's mode at creation,
> > and every endpoint decoder attached must match the same mode.
> > 
> > The alternative is to have a single file:
> >         decoder0.0/create_dynamic_ram
> > 
> > which will create regionN with no mode. The mode is set when endpoint
> > decoderX.Y is written to target0 by inheriting the decoder's mode.
> > 
> > Tag Groups & Extents (in follow-up series)
> > 
> >   dax_regionX/tag_groupX.Y/{uuid,size}
> >                           /extentX.Y/{offset,length[,shared_extent_seq]}
> 
> Should directory layout be described here?
> 
Sorry is this asking if directory layout belongs in the cover letter at
all or somewhere else?

> 
> > 
> >   dax_regionX/untagged/{uuid (0000-000....)}/
> >                         extentX.Y/{offset,length}
> > 
> > Accepted capacity appears under the region's dax_regionX grouped by tag.
> > Under each tag_groupX.Y directory, is the group's UUID, combined size
> > of all extents in the group, and each extentX.Y in the group.
> > Each extentX.Y shows its offset, length, and if shared: shared_extn_seq.
> 
> 
> The attribute is shared_extent_seq in the tree above and shared_extn_seq
> here. Match those.
> 
Everything should read "shared_extn_seq" in v2

> A couple of things to tidy up:
> 
> 1) Some patches are authored as anisa.su887@gmail.com but signed off
> as anisa.su@samsung.com. Those need to match.
> 
Fixed for v2

> 2) shareable vs sharable both are valid spelling, but using only one spelling
> lets a single grep find every place that deals with it. CXL subsystem already
> follows CDAT here and uses shareable, so I think as the second comer, DCD
> should do same. There is a mismash now of uses, please make all shareable.
> 
v2 says "shareable" everywhere

Thanks,
Anisa
> 
> -- Alison
> 
> > 
> > Untagged extents appear under a general "untagged" directory, with
> > UUID = null uuid and *no size*, since each untagged extent is its
> > own logical allocation.
> > 
> > Git Info:
> > =========
> > Based on v7.4-rc1.
> > 
> > GitHub branches:
> >   this series:  https://github.com/anisa-su993/anisa-linux-kernel/tree/dcd-cxl-v1
> >   DAX series:   https://github.com/anisa-su993/anisa-linux-kernel/tree/dcd-dax-v1
> > 
> > NDCTL:
> > https://github.com/anisa-su993/anisa-ndctl/tree/dcd-v8
> > 
> > Testing
> > =======
> > Build: every patch of the series builds drivers/cxl and drivers/dax
> > with CONFIG_CXL_REGION=y and =n.
> > 
> > NDCTL cxl_test:
> > - no regressions
> > - cxl-dcd.sh also passing although ndctl set is not posted with this series and
> > the tools/testing changes for mock DC regions is in the follow-up series
> > 
> > Hardware: a DCD with one sharable, writable 128 GiB DC partition:
> > [   26.524021] cxl_core:cxl_get_dc_config:2377: cxl_pci 0000:0b:00.0: Read 1/1 DC partitions
> > [   26.524024] cxl_core:cxl_dc_check:2327: cxl_pci 0000:0b:00.0: DC partition 0 start 0x0 size 0x2000000000 blk_size: 0x10000000
> > [   26.524028] cxl_core:cxl_dev_dc_identify:2473: cxl_pci 0000:0b:00.0: Returning partition 0 0x0 size 0x2000000000
> > [   26.524031] cxl_core:cxl_configure_dcd:778: cxl_pci 0000:0b:00.0: Adding dynamic ram partition; 0x0 size 0x2000000000
> > [   26.524036] cxl_core:add_dpa_res:468: cxl_pci 0000:0b:00.0: DPA(dynamic_ram_1): [mem 0x00000000-0x1fffffffff flags 0x200]
> > 
> > Test the following driven by a fabric manager over MCTP from the platform BMC (Initiate
> > Dynamic Capacity Add and Release, prescriptive and tag-based):
> > 
> > - FMAPI Add (one More-chain): Tag_A{extent_1}, Tag_B{extent_2-4}
> >         - extents 2-4 with shared seq num 0, 1, 2
> > 
> > - Create DAX device from extent 1 and try mmap:
> >         anisa@cxlqual:~/ndctl$
> >         sudo python3 - <<'EOF'
> >         import mmap, os
> >         dev, size = "/dev/dax0.1", 0x80000000
> >         fd = os.open(dev, os.O_RDWR)
> >         m = mmap.mmap(fd, size)
> >         m[0:8] = b"DCDHEAD!"                # first page
> >         m[size - 8:size] = b"DCDTAIL!"      # last page
> >         m.close(); os.close(fd)
> >         fd = os.open(dev, os.O_RDONLY)
> >         m = mmap.mmap(fd, size, prot=mmap.PROT_READ)
> >         print(m[0:8], m[size - 8:size])
> >         m.close(); os.close(fd)
> >         EOF
> >         b'DCDHEAD!' b'DCDTAIL!'
> >         anisa@cxlqual:~/ndctl$
> > 
> > Try to add a tag that is already committed:
> > [ 1119.080597] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x4801
> > [ 1119.080646] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > [ 6606.397305] cxl_core:cxl_mem_get_event_records:2053: cxl_pci 0000:0b:00.0: Reading event logs: 10
> > [ 6606.397322] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x0100
> > [ 6606.397359] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > [ 6606.397427] cxl_core:cxl_handle_dcd_event_records:1955: cxl_pci 0000:0b:00.0: DCD event add : DPA:0xb0000000 LEN:0x10000000
> > [ 6606.397439] cxl_pci 0000:0b:00.0: Tag 1b2c3d4e-5f60-4718-9a2b-3c4d5e6f7081: dropping group, tag already committed (firmware/orchestrator bug)
> > [ 6606.397451] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x4802
> > [ 6606.397484] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > [ 6606.397491] cxl_core:cxl_clear_event_record:1092: cxl_pci 0000:0b:00.0: Event log '4': Clearing 27
> > [ 6606.397497] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x0101
> > [ 6606.397536] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > [ 6606.397544] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x0100
> > [ 6606.397569] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > 
> > Reject untagged extent on sharable partition:
> > [ 6820.356969] cxl_core:cxl_handle_dcd_event_records:1955: cxl_pci 0000:0b:00.0: DCD event add : DPA:0xc0000000 LEN:0x10000000
> > [ 6820.356981] cxl_core:cxl_validate_extent:341: cxl_pci 0000:0b:00.0: DC extent DPA [range 0x00000000c0000000-0x00000000cfffffff] (DCR:[mem 0x00000000-0x1fffffffff])(00000000-0000-0000-0000-000000000000)
> > [ 6820.356993] cxl_pci 0000:0b:00.0: DC extent DPA [range 0x00000000c0000000-0x00000000cfffffff]: sharable-partition extent has null tag (firmware bug)
> > [ 6820.357003] cxl_core:cxl_realize_group:1612: cxl_pci 0000:0b:00.0: Tag 00000000-0000-0000-0000-000000000000: dropping group, failed to add extent DPA:0xc0000000 LEN:0x10000000
> > [ 6820.357013] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x4802
> > [ 6820.357046] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > [ 6820.357053] cxl_core:cxl_clear_event_record:1092: cxl_pci 0000:0b:00.0: Event log '4': Clearing 28
> > [ 6820.357059] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x0101
> > [ 6820.357099] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > [ 6820.357105] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x0100
> > [ 6820.357130] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > 
> > Unbind dax_cxl driver releases extents:
> > [ 6922.815346] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x4803
> > [ 6922.815824] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 1ms
> > [ 6922.815830] cxl_core:unregister_tag_group:737:  extent0.2: DAX region rm extent HPA [range 0x0000000080000000-0x000000008fffffff]
> > [ 6922.815858] cxl_core:unregister_tag_group:737:  extent0.3: DAX region rm extent HPA [range 0x0000000090000000-0x000000009fffffff]
> > [ 6922.815866] cxl_core:unregister_tag_group:737:  extent0.4: DAX region rm extent HPA [range 0x00000000a0000000-0x00000000afffffff]
> > [ 6922.935361] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x4803
> > [ 6922.935542] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 1ms
> > [ 6922.935547] cxl_core:unregister_tag_group:737:  extent0.1: DAX region rm extent HPA [range 0x0000000000000000-0x000000007fffffff]
> > 
> > Refuse add extents while dax_cxl not bound:
> > [ 7064.900283] cxl_core:cxl_handle_dcd_event_records:1955: cxl_pci 0000:0b:00.0: DCD event add : DPA:0xc0000000 LEN:0x10000000
> > [ 7064.900296] cxl_core:cxl_validate_extent:341: cxl_pci 0000:0b:00.0: DC extent DPA [range 0x00000000c0000000-0x00000000cfffffff] (DCR:[mem 0x00000000-0x1fffffffff])(55555555-5555-5555-5555-555555555555)
> > [ 7064.900313] cxl_core:__cxl_dpa_to_region:3137: cxl decoder9.0: dpa:0xc0000000 mapped in region:region0
> > [ 7064.900320] cxl_pci 0000:0b:00.0: DC extent DPA [range 0x00000000c0000000-0x00000000cfffffff]: dax driver not ready, refusing
> > [ 7064.900327] cxl_core:cxl_realize_group:1612: cxl_pci 0000:0b:00.0: Tag 55555555-5555-5555-5555-555555555555: dropping group, failed to add extent DPA:0xc0000000 LEN:0x10000000
> > [ 7064.900337] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x4802
> > [ 7064.900370] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > [ 7064.900377] cxl_core:cxl_clear_event_record:1092: cxl_pci 0000:0b:00.0: Event log '4': Clearing 33
> > [ 7064.900384] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x0101
> > [ 7064.900453] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 1ms
> > [ 7064.900461] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x0100
> > [ 7064.900486] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > 
> > ------ Reboot --------
> > 
> > Read previously accepted extents on reboot:
> > [   26.570494] cxl_pci:cxl_event_config:801: cxl_pci 0000:0b:00.0: Event config : BIOS DCD supported
> > [   26.872701] cxl_core:cxl_bus_probe:2412: cxl_pmu pmu_mem0.0: probe: 0
> > [   27.514742] cxl_pci:__cxl_pci_mbox_send_cmd:264: cxl_pci 0000:0b:00.0: Sending command: 0x4801
> > [   27.514797] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 0ms
> > [   27.514826] cxl_core:cxl_read_extent_list:2546: cxl_pci 0000:0b:00.0: Got extent list 0-3 of 4 generation Num:10
> > [   27.514829] cxl_core:cxl_read_extent_list:2570: cxl_pci 0000:0b:00.0: Processing extent 0/4 [range 0x0000000000000000-0x000000007fffffff] (e5407b12-9a68-4c31-8d5e-2f0916bd73a4) seq 0
> > [   27.514833] cxl_core:cxl_read_extent_list:2570: cxl_pci 0000:0b:00.0: Processing extent 1/4 [range 0x0000000080000000-0x000000008fffffff] (1b2c3d4e-5f60-4718-9a2b-3c4d5e6f7081) seq 0
> > [   27.514836] cxl_core:cxl_read_extent_list:2570: cxl_pci 0000:0b:00.0: Processing extent 2/4 [range 0x0000000090000000-0x000000009fffffff] (1b2c3d4e-5f60-4718-9a2b-3c4d5e6f7081) seq 0
> > [   27.514838] cxl_core:cxl_read_extent_list:2570: cxl_pci 0000:0b:00.0: Processing extent 3/4 [range 0x00000000a0000000-0x00000000afffffff] (1b2c3d4e-5f60-4718-9a2b-3c4d5e6f7081) seq 0
> > [   27.514843] cxl_core:cxl_validate_extent:341: cxl_pci 0000:0b:00.0: DC extent DPA [range 0x0000000000000000-0x000000007fffffff] (DCR:[mem 0x00000000-0x1fffffffff])(e5407b12-9a68-4c31-8d5e-2f0916bd73a4)
> > [   27.514849] cxl_core:__cxl_dpa_to_region:3137: cxl decoder9.0: dpa:0x0 mapped in region:region0
> > [   27.514852] cxl_core:cxl_add_extent:570: cxl decoder9.0: Add extent [range 0x0000000000000000-0x000000007fffffff] (e5407b12-9a68-4c31-8d5e-2f0916bd73a4)
> > [   27.514855] cxl_core:cxlr_add_extent:496: cxl_dax_region dax_region0: Alloc new tag group
> > [   27.514873] cxl_core:online_tag_group:842:  extent0.1: dc_extent HPA [range 0x0000000000000000-0x000000007fffffff] (e5407b12-9a68-4c31-8d5e-2f0916bd73a4)
> > [   27.514875] cxl_core:cxlr_notify_extent:470: cxl_dax_region dax_region0: Notify: type 0 tag e5407b12-9a68-4c31-8d5e-2f0916bd73a4
> > 
> > 
> > Anisa Su (5):
> >   cxl/port: Add dynamic capacity options to endpoint decoder mode
> >   cxl/mem: Add 20 second timeout for stalled DC event chains
> >   cxl/mem: Enforce tag-group semantics
> >   cxl/extent: Enforce cross-region tag uniqueness
> >   Documentation/cxl: Document DCD extent handling
> > 
> > Ira Weiny (9):
> >   cxl/core: Return endpoint decoder information from region search
> >   cxl/region: Add dynamic DAX region support
> >   cxl/mem: Introduce DC event handlers
> >   cxl/extent: Handle DC Add Capacity events
> >   cxl/mem: Drop misaligned DCD extent groups
> >   cxl/extent: Validate DC extent partition
> >   cxl/extent: Handle DC Release Capacity events
> >   cxl/region: Read existing extents on region creation
> >   cxl/mem: Trace Dynamic capacity Event Record
> > 
> >  Documentation/ABI/testing/sysfs-bus-cxl       |   30 +-
> >  .../driver-api/cxl/linux/cxl-driver.rst       |  181 +++
> >  Documentation/driver-api/cxl/maturity-map.rst |    2 +-
> >  drivers/cxl/core/Makefile                     |    2 +-
> >  drivers/cxl/core/core.h                       |  105 +-
> >  drivers/cxl/core/extent.c                     |  754 ++++++++++++
> >  drivers/cxl/core/hdm.c                        |   21 +-
> >  drivers/cxl/core/mbox.c                       | 1073 ++++++++++++++++-
> >  drivers/cxl/core/memdev.c                     |    4 +-
> >  drivers/cxl/core/port.c                       |   55 +-
> >  drivers/cxl/core/region.c                     |   74 +-
> >  drivers/cxl/core/region_dax.c                 |  131 +-
> >  drivers/cxl/core/trace.h                      |   79 +-
> >  drivers/cxl/cxl.h                             |  121 ++
> >  drivers/cxl/cxlmem.h                          |   84 ++
> >  drivers/cxl/pci.c                             |   20 +-
> >  drivers/dax/bus.c                             |   23 +
> >  drivers/dax/bus.h                             |    1 +
> >  drivers/dax/cxl.c                             |   40 +-
> >  include/cxl/event.h                           |   37 +
> >  tools/testing/cxl/Kbuild                      |    5 +-
> >  21 files changed, 2792 insertions(+), 50 deletions(-)
> >  create mode 100644 drivers/cxl/core/extent.c
> > 
> > 
> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> > -- 
> > 2.43.0
> > 
