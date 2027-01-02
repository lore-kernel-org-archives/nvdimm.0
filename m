Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851544;
	b=UapwBjdWSpmRskMfbrBadNMzHt5n5vp01DORLaADy9n2w9d2u9ybYOt80eEkyjpXBFu1
	 mpXT5m81tcFZ9zCzI36soSiZmS0Mtja+G/rGNf6l0UT5rw5fgTm0+a6rvN9ZkqTohtqKI
	 hpulg5gSPob1sH1aLO5VVAuewCQzZ5sGMTr2hK1kWNIaWtcznxMev+/EdnpYoem3+9f5a
	 Dc8Q4MP9Ck6uZyGDGAcCIT93hZ6ci7v31X6mOXZ40kw1lxGkHhZAPdK18lUc2u+6p/MU7
	 uzabza8yPNO545cDw2mwCBKhhiOUg+vXyM6PD5hlshxpBB+fdIZeBoUZwaIzlovEl7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851544;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uAPt7AifBkVC/mpFIG+w99ulqgK4eXr4fveTfHUvvHE=;
	b=4oJzCqN65uYKYCD5Q8jOxm3vzUzuy7rqfRtckoY2Svo+oP1rvRl3EkuoYdHuhdTm4zBj
	 2UGV35/R9XoT0Zs5kVhVZqceRi3qa4uhdXe/vausZsgZTFsnUW6zan0RuE7DX+vF9ZR/N
	 Zuj/JQxBeLU7+tPkk762tIAd5AcYH5wO1JlknQh1XpDIFbEb2hyxOuTI/Qbbvc1cybgEM
	 pwBqcXZpTu8evMVLd1tZz/7pJauViTMUIAPx1tHvecFMrYOM5gBSriUfVJHHqowXbm3Oo
	 80z7naIR8XjiUe5RtuFvb3sadprYaHTucQrrVLp5L1A+yL2OPzxZ9mcL4uwpDCW3BXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQuo7Rqy;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39930606A683;
	Sat,  2 Jan 2027 00:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39930606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQuo7Rqy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798851543; x=1830387543;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uAPt7AifBkVC/mpFIG+w99ulqgK4eXr4fveTfHUvvHE=;
  b=hQuo7RqyPJ0SS/LQMlLGr3u5TNao3qIYVp8TelKz3up9Q01MRp4HmXiT
   AX2ULZ6oVxrMYbw5aiQ6lkpBBYTc9UDDiNGTRH1X1HCYCORfmnqpFu9b3
   0tof4MNJQLPon2Tv7gu8QFg2kT/9fDJjmaDRjiAUHx0eqFDcEAmBKGbUN
   CS5xD6y6d1+bWQlX/F8JWDvshIF5A61jmZQL+7jnV8msVD7fblSzvWnnt
   nKdhabQtI/tuVeayZmi5lpXsqrzOWZe6hP02G8vYY9oKPFDDZJ6l//gj8
   JVJuhNmFF4dP4SQ/xFTokiG3iTeL6KwBufUKbP4tkXG4RYEMJdaNW76KB
   A==;
X-CSE-ConnectionGUID: dA4E8eYuSn+eRsVRDiqiyQ==
X-CSE-MsgGUID: +hRBl+v4QSeJO5S8OoZ8tQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7694613"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7694613"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 16:59:02 -0800
X-CSE-ConnectionGUID: JFP+NNnwRKqDVSQGfCyOgA==
X-CSE-MsgGUID: zrnvZx43RleUhWd5XbAZlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21641140"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 01 Jan 2027 16:59:00 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjnST-0000000016F-0O1i;
	Sat, 02 Jan 2027 00:58:57 +0000
Date: Sat, 2 Jan 2027 01:58:44 +0100
From: kernel test robot <lkp@intel.com>
To: Coly Li <colyli@fygo.io>, linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org, nvdimm@lists.linux.dev
Cc: oe-kbuild-all@lists.linux.dev, Jens Axboe <axboe@kernel.dk>,
	NeilBrown <neil@brown.name>, Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>,
	Zheng Qixing <zhengqixing@huawei.com>,
	Vishal Verma <vishal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Hannes Reinecke <hare@kernel.org>
Subject: Re: [PATCH v2 06/32] badblocks: fix sector length overflow in
 badblocks_show()
Message-ID: <20270102015759.KVgZF3Pd-lkp@intel.com>
References: <20270101181141.463524-7-colyli@fygo.io>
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
In-Reply-To: <20270101181141.463524-7-colyli@fygo.io>

Hi Coly,

kernel test robot noticed the following build warnings:

[auto build test WARNING on axboe/for-next]
[also build test WARNING on linus/master next-20261229]
[cannot apply to linux-review/Coly-Li/badblocks-convert-sectors-to-block-units-in-_badblocks_set/20261229-213319 nvdimm/libnvdimm-for-next nvdimm/dax-misc v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Coly-Li/badblocks-convert-sectors-to-block-units-in-_badblocks_set/20270102-021110
base:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git for-next
patch link:    https://lore.kernel.org/r/20270101181141.463524-7-colyli%40fygo.io
patch subject: [PATCH v2 06/32] badblocks: fix sector length overflow in badblocks_show()
config: sparc64-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102015759.KVgZF3Pd-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 485b3a68b5d0ba37f4ac754eb6e55f1223025ddb)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102015759.KVgZF3Pd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102015759.KVgZF3Pd-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> block/badblocks.c:1497:9: warning: expecting seqlock 'bb->lock' to be held at start of each loop [-Wthread-safety-analysis]
    1497 |         while (len < PAGE_SIZE && i < bb->count) {
         |                ^
   block/badblocks.c:1487:8: note: seqlock acquired here
    1487 |         seq = read_seqbegin(&bb->lock);
         |               ^
   1 warning generated.


vim +1497 block/badblocks.c

9e0e252a048b0b Vishal Verma 2015-12-24  1469  
9e0e252a048b0b Vishal Verma 2015-12-24  1470  /**
9e0e252a048b0b Vishal Verma 2015-12-24  1471   * badblocks_show() - sysfs access to bad-blocks list
9e0e252a048b0b Vishal Verma 2015-12-24  1472   * @bb:		the badblocks structure that holds all badblock information
9e0e252a048b0b Vishal Verma 2015-12-24  1473   * @page:	buffer received from sysfs
9e0e252a048b0b Vishal Verma 2015-12-24  1474   * @unack:	weather to show unacknowledged badblocks
9e0e252a048b0b Vishal Verma 2015-12-24  1475   *
9e0e252a048b0b Vishal Verma 2015-12-24  1476   * Return:
9e0e252a048b0b Vishal Verma 2015-12-24  1477   *  Length of returned data
9e0e252a048b0b Vishal Verma 2015-12-24  1478   */
9e0e252a048b0b Vishal Verma 2015-12-24  1479  ssize_t badblocks_show(struct badblocks *bb, char *page, int unack)
9e0e252a048b0b Vishal Verma 2015-12-24  1480  {
9e0e252a048b0b Vishal Verma 2015-12-24  1481  	size_t len;
9e0e252a048b0b Vishal Verma 2015-12-24  1482  	int i;
9e0e252a048b0b Vishal Verma 2015-12-24  1483  	u64 *p = bb->page;
9e0e252a048b0b Vishal Verma 2015-12-24  1484  	unsigned seq;
9e0e252a048b0b Vishal Verma 2015-12-24  1485  
9e0e252a048b0b Vishal Verma 2015-12-24  1486  retry:
9e0e252a048b0b Vishal Verma 2015-12-24  1487  	seq = read_seqbegin(&bb->lock);
69ac6de4ac8179 Coly Li      2027-01-02  1488  	if (bb->shift < 0) {
69ac6de4ac8179 Coly Li      2027-01-02  1489  		if (read_seqretry(&bb->lock, seq))
69ac6de4ac8179 Coly Li      2027-01-02  1490  			goto retry;
69ac6de4ac8179 Coly Li      2027-01-02  1491  		return 0;
69ac6de4ac8179 Coly Li      2027-01-02  1492  	}
9e0e252a048b0b Vishal Verma 2015-12-24  1493  
9e0e252a048b0b Vishal Verma 2015-12-24  1494  	len = 0;
9e0e252a048b0b Vishal Verma 2015-12-24  1495  	i = 0;
9e0e252a048b0b Vishal Verma 2015-12-24  1496  
9e0e252a048b0b Vishal Verma 2015-12-24 @1497  	while (len < PAGE_SIZE && i < bb->count) {
69ac6de4ac8179 Coly Li      2027-01-02  1498  		sector_t bb_start = BB_OFFSET(p[i]);
69ac6de4ac8179 Coly Li      2027-01-02  1499  		sector_t bb_length = BB_LEN(p[i]);
69ac6de4ac8179 Coly Li      2027-01-02  1500  		sector_t start_sect, len_sect;
9e0e252a048b0b Vishal Verma 2015-12-24  1501  		int ack = BB_ACK(p[i]);
9e0e252a048b0b Vishal Verma 2015-12-24  1502  
9e0e252a048b0b Vishal Verma 2015-12-24  1503  		i++;
9e0e252a048b0b Vishal Verma 2015-12-24  1504  
9e0e252a048b0b Vishal Verma 2015-12-24  1505  		if (unack && ack)
9e0e252a048b0b Vishal Verma 2015-12-24  1506  			continue;
9e0e252a048b0b Vishal Verma 2015-12-24  1507  
69ac6de4ac8179 Coly Li      2027-01-02  1508  		/*
69ac6de4ac8179 Coly Li      2027-01-02  1509  		 * Skip records whose sector offset or length would wrap
69ac6de4ac8179 Coly Li      2027-01-02  1510  		 * when converting from blocks.
69ac6de4ac8179 Coly Li      2027-01-02  1511  		 */
69ac6de4ac8179 Coly Li      2027-01-02  1512  		if (check_shl_overflow(bb_start, bb->shift, &start_sect) ||
69ac6de4ac8179 Coly Li      2027-01-02  1513  		    check_shl_overflow(bb_length, bb->shift, &len_sect)) {
69ac6de4ac8179 Coly Li      2027-01-02  1514  			if (read_seqretry(&bb->lock, seq))
69ac6de4ac8179 Coly Li      2027-01-02  1515  				goto retry;
69ac6de4ac8179 Coly Li      2027-01-02  1516  
69ac6de4ac8179 Coly Li      2027-01-02  1517  			pr_err("%s: corrupt record: bb_start=%llu, bb_length=%llu\n",
69ac6de4ac8179 Coly Li      2027-01-02  1518  			       __func__, (unsigned long long)bb_start,
69ac6de4ac8179 Coly Li      2027-01-02  1519  			       (unsigned long long)bb_length);
69ac6de4ac8179 Coly Li      2027-01-02  1520  			continue;
69ac6de4ac8179 Coly Li      2027-01-02  1521  		}
69ac6de4ac8179 Coly Li      2027-01-02  1522  
69ac6de4ac8179 Coly Li      2027-01-02  1523  		len += snprintf(page + len, PAGE_SIZE - len, "%llu %llu\n",
69ac6de4ac8179 Coly Li      2027-01-02  1524  				(unsigned long long)start_sect,
69ac6de4ac8179 Coly Li      2027-01-02  1525  				(unsigned long long)len_sect);
9e0e252a048b0b Vishal Verma 2015-12-24  1526  	}
9e0e252a048b0b Vishal Verma 2015-12-24  1527  	if (unack && len == 0)
9e0e252a048b0b Vishal Verma 2015-12-24  1528  		bb->unacked_exist = 0;
9e0e252a048b0b Vishal Verma 2015-12-24  1529  
9e0e252a048b0b Vishal Verma 2015-12-24  1530  	if (read_seqretry(&bb->lock, seq))
9e0e252a048b0b Vishal Verma 2015-12-24  1531  		goto retry;
9e0e252a048b0b Vishal Verma 2015-12-24  1532  
9e0e252a048b0b Vishal Verma 2015-12-24  1533  	return len;
9e0e252a048b0b Vishal Verma 2015-12-24  1534  }
9e0e252a048b0b Vishal Verma 2015-12-24  1535  EXPORT_SYMBOL_GPL(badblocks_show);
9e0e252a048b0b Vishal Verma 2015-12-24  1536  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
