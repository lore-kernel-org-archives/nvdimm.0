Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569369;
	b=R1QDBG8lsXiPvIgyb2WohlVtXV6iKFzYQ6T8yT06LmdunbjT3CmcKiTIUTOneFZp8HHc
	 4WUB2V2WWyoC1SnznNALqIiyecUQIH6qeEsbbJuFcPXxHLWnCAjYsF4D3dFjVaoy5oXAw
	 ZNKVOrtPtjTvAigbwG9gprzI27qoKJMzVcR8FhkV3iJ55QzYN4ZHvRa3azrpGHdqda/5Z
	 6abVtTBykHO0+Tx+2l/MwV8RbilX6xRpO8cBqRFk6OzVILgXd7vPnzqIbDtiN9NQZgRPI
	 I38jhJqoOAKK7LwzzPesJUGzeTP8zejXDauWjFiO0FDp8WbES5bHAiJzxavzXUNSpXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569369;
	h=DMARC-Filter:DKIM-Signature:To:Subject:References:Content-Type:
	 In-Reply-To:X-Lms-Return-Path:Content-Transfer-Encoding:Date:
	 Message-Id:Cc:From:Mime-Version;
	bh=ijCdWMatcCXnwXY7j72Ddd7fk+69sNeaiMHocKII3fQ=;
	b=UZkBepAza5ufQZ+y5HUycGppws2N9VecpKLb4LtTPfuJOf4D1lQ0cPMIk8XGgc8q7M5d
	 ojoE3EQ2gk/8Xchvh1AeJLBu/6qr+GAbCY7iY7bSuyo8m0w6CnfkHj/5/bHB3ZNV6V+I+
	 V6C5KD1ycPUBvWqvPIPnkBNtdDtnC+UD4oU0WJiBaJAvfUS5yYLBzR/nyuMKfNazFyGKW
	 9I4MxcxfpdVbBDGhyNV19krusuJWSBJHWDlvpZv+k+K3QJ36VkOPsPP1RcvoBCNgHcHwi
	 nYzLi0M/dzhU4p5I2xwfSC1pw3OWj/A+NhXJ4lQeg06792Zlm4gXD+dljvRb6NoMMNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=bT7r5wNF;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B023606A31F
	for <nvdimm@lists.linux.dev>; Sun,  6 Dec 2026 15:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B023606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=bT7r5wNF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796569363; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ijCdWMatcCXnwXY7j72Ddd7fk+69sNeaiMHocKII3fQ=;
 b=bT7r5wNFRCPpqk6QCIceOl0PVGOxkbU/aYbLBIJDAOUkjp/F39CeLvkgsrL3apJaCBcaZH
 4PBahj7fFz1cZlHzKhnOCaK4wVb1lWO5Z4sLBk5fbQz1yeuwtNnkxStHcclawE+I44xTOH
 DxWa53i//MapDHxhuR9QBleRujA/K4a3BPUDzQj8fbufcqMJ9cnpn54VXP6TNFs8Q6OHfy
 GdD6wCV8Jkvbr1T/FW/2oxCyJ8kn63t0IkjE2IWDOeSrOGz69eo4t5/XK3xoWWm5Btu7dT
 kHo9MhFsUol8i8Pb/wW+iaL7dPhDBnGHNMLd/VBFcfTIy6NXaF0MqHWksqLB3A==
To: "Alison Schofield" <alison.schofield@intel.com>
Subject: Re: [PATCH] dax/bus: avoid deadlock when reading mapping attributes
References: <20261030050639.3462-2-weiguixiong@bytedance.com>
	<axDSOfkSmZk6QBl8@aschofie-mobl2.lan>
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <axDSOfkSmZk6QBl8@aschofie-mobl2.lan>
X-Lms-Return-Path: <lba+16b157911+4c20e6+lists.linux.dev+weiguixiong@bytedance.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:02:39 +0800
Message-Id: <451788d5e97cba38274e663d2b7952c593e959be.e19995c7.8d63.48de.b345.af14b396801b@bytedance.com>
Cc: "Dan Williams" <djbw@kernel.org>, 
	"Vishal Verma" <vishal.l.verma@intel.com>, 
	"Dave Jiang" <dave.jiang@intel.com>, <nvdimm@lists.linux.dev>, 
	<linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, "Guixiong Wei" <weiguixiong@bytedance.com>
From: "Guixiong Wei" <weiguixiong@bytedance.com>
X-Mailing-List: nvdimm@lists.linux.dev
List-Id: <nvdimm.lists.linux.dev>
List-Post: <mailto:nvdimm@lists.linux.dev>
List-Help: <mailto:nvdimm+help@lists.linux.dev>
List-Subscribe: <mailto:nvdimm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nvdimm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nvdimm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0


> From: "Alison Schofield"<alison.schofield@intel.com>
> Date:=C2=A0 Thu, Dec 3, 2026, 10:22
> Subject:=C2=A0 Re: [PATCH] dax/bus: avoid deadlock when reading mapping a=
ttributes
> To: "Guixiong Wei"<weiguixiong@bytedance.com>
> Cc: "Dan Williams"<djbw@kernel.org>, "Vishal Verma"<vishal.l.verma@intel.=
com>, "Dave Jiang"<dave.jiang@intel.com>, <nvdimm@lists.linux.dev>, <linux-=
cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <stable@vger.kernel.o=
rg>
> On Fri, Oct 30, 2026 at 01:06:40PM +0800, Guixiong Wei wrote:
> > Reading a mapping's start, end, or page_offset attribute takes
> > dax_region_rwsem while holding a kernfs active reference. When
> > size_store() shrinks a device, it holds the rwsem while unregistering
> > mappings. Unregistration waits in kernfs_drain() for active references
> > to be released, so a concurrent attribute read can deadlock:
> >=C2=A0
> > =C2=A0 Reader =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 size_store()
> > =C2=A0 kernfs_get_active()
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0down_write(dax_region_rwsem=
)
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0device_unregister(mapping)
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0kernfs_drain()
> > =C2=A0 down_write(dax_region_rwsem)
> >=C2=A0
> > Setting range_id to -1 before unregistering does not break the cycle
> > because get_dax_range() checks it only after acquiring the rwsem.
> >=C2=A0
> > Use down_write_trylock() and restart the read on contention. Returning
> > from the show callback allows kernfs to drop the active reference, so
> > mapping unregistration can finish. Keep active protection throughout
> > the callback to preserve the existing teardown synchronization.
> >=C2=A0
> > The same inversion existed with the region device lock before it was
> > replaced by dax_region_rwsem, so the problem dates back to the
> > introduction of mapping devices.
>=C2=A0
> Hi Guixiong,
>=C2=A0
> Thanks for tracking this down. The change breaks the deadlock you describ=
e,
> but I=E2=80=99d like to see a revision before taking it. IIUC the trylock=
 and
> syscall restart can spin whenever the global dax_region_rwsem is contende=
d,
> even during ordinary reads of unrelated mappings. AIO and io_uring can al=
so
> turn the restart into -EINTR, so contention that previously caused a read
> to wait can now appear as an error.

Agreed. I will drop the trylock and restart_syscall().
>=C2=A0
> Please look at the approach in 79c61899b5ee ("net-sysfs: remove rtnl_tryl=
ock
> from device attributes")? It uses `sysfs_break_active_protection()` so th=
e
> callback can wait for the lock without blocking attribute removal. Would
> that work here with the lifetime of the mapping device and its parent, an=
d
> the range_id check under the rwsem? If the callback needs to retain activ=
e
> protection, please explain what it protects. Does get_dax_range() need th=
e
> write side of the rwsem?
Yes. get_device() on the mapping while the kernfs active reference is
still held, then break that reference, then take dax_region_rwsem for
read. The read side is enough. range_id is checked under the rwsem,
and the range fields are copied out before it is dropped. range_id < 0
returns -ENXIO, the existing error from get_dax_range().

The extra device reference keeps the mapping, and the mapping's
reference to its parent dev_dax, alive across put_device() in
unregister_dax_mapping(). That reference is dropped after the rwsem.
The callback does not need to keep the kernfs active reference.

>=C2=A0
> There also seesm to be another instance of the same lock inversion-
> unregister_dev_dax() holds the rwsem across device_del() and that can dra=
in
> a size, mapping, or align store that is itself waiting for the rwsem. Cou=
ld
> you confirm that path and say whether it can use the same fix or should b=
e
> handled in a follow-up?
Confirmed. device_del() drains those stores while dax_region_rwsem is
held, and the stores are waiting for that rwsem. The same sequence
applies there: pin the dev_dax, break active protection, then take
the rwsem. I would handle that as a follow-up. Please say if you want
it in this patch.

>=C2=A0
> Please include how you reproduced the hang and tested the fix.

=C2=A0 daxctl reconfigure-device --mode=3Ddevdax --force dax0.0
=C2=A0 daxctl disable-device dax0.0
=C2=A0 daxctl reconfigure-device dax0.0 -s 1G

Readers looped on mapping0/{start,end,page_offset}, which is what
daxctl list -M reads. size_store() returns -EBUSY while device_dax is
bound, so the device was disabled first. This then hung:

=C2=A0 daxctl reconfigure-device dax0.0 -s 0

=C2=A0 daxctl:=C2=A0 size_store -> devm_release_action -> device_unregister
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -> kernfs_drain
=C2=A0 readers: start_show / end_show / pgoff_show -> device lock

Thanks,
Guixiong
