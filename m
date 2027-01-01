Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827106;
	b=AKgUEjQSG5/iZLq7SdnSvsPQiyWXlF2gsq9JEP3MEuwmA41qjT2/wCiZ5ovK2z0gwXTZ
	 M28tpLwVyw4GpehInWJiXQMWC89qJCjqefCCzjPNzOow89lHAc/ukSNcWzsOzRhjDvXV4
	 up6TqiuW3wl4lJ0rTnJW+lSNlYhG15Iw1ve+84vFpHLFufNVrMgD4K1r1A0vdYyn2Dg1v
	 wDKjB5y/3fEwVRQR4Y3mwvEONj8648n22rlsEgADZz6CStcvzj5inhbktNK/hto+qXBPO
	 NuEWZT2ZXNFDIMJf3jptIXoWl4Zog/DpzitJ8hJakv2Z1PpXHqglRyA9ci7PHx8j1Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827106;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VQglAVDUS5WpEGCLDer2VfLyHfEspy6B7lZmt/Vk6gY=;
	b=sgDrUec91h4nnOcE1ghcyBXH/DhkBrNvz+q4pv7ELUzyBUtUiNXPb3qDNXilZU10eHEA
	 +gV68irntoG87J2IYQcHmCHCiKUp9dxRGkTXSLMGgSiBu0q4D2YD4U97K1FxK8jkJtecH
	 aMsqKCH/EZIQgHvB8Oe6r02QFlcIZ7OU7Gfk45RxR09hKDD0VC1eCWGuZwK+h6HHefD9g
	 BRJo4HPZAdGJHZinaQXg7yl763LBkCrJX+hIpGD88oUMJ/TWHM8g0LF9mi/vC/6PtyER9
	 z+j7td2j4EYwHRK60NtVwBMB1y9GcV96LetN5+w7wR4l4l0qfDLIUDKPlrfii7XmEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1A1606A684;
	Fri,  1 Jan 2027 18:11:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CF631F000C4;
	Fri,  1 Jan 2027 18:11:43 +0000 (UTC)
From: Coly Li <colyli@fygo.io>
To: linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	nvdimm@lists.linux.dev
Cc: Jens Axboe <axboe@kernel.dk>,
	NeilBrown <neil@brown.name>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Zheng Qixing <zhengqixing@huawei.com>,
	Vishal Verma <vishal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Hannes Reinecke <hare@kernel.org>
Subject: [PATCH v2 00/32] badblocks: fixes and improvements
Date: Sat,  2 Jan 2027 02:11:09 +0800
Message-ID: <20270101181141.463524-1-colyli@fygo.io>
X-Mailer: git-send-email 2.47.3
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

Recently I received a number of bug reports and patches for the
badblocks API. While reviewing these patches, I realized that several
of the reported issues share a common cause. This prompted me to take
a closer look at the badblocks implementation and address these issues
more systematically.

When I rewrote the badblocks range-handling algorithms in 2023, I
treated bb->shift only as an alignment requirement and overlooked the
fact that it defines the block size used by the badblocks table.

The badblocks API takes sector ranges as input, while the badblocks
table stores offsets and lengths in blocks. When bb->shift is positive,
each block spans 1ULL << bb->shift sectors. The alignment requirements
follow from this difference in units.

For example, with bb->shift set to 3, sectors 10 through 24 touch
blocks 1 through 3. Setting or checking this range must include all
three blocks. Clearing the same range can only clear block 2, since
sectors outside the request in blocks 1 and 3 may still be bad.

Patches 0001-0003 restore the conversion from sectors to blocks in the
set, clear and check paths. Patch 0003 also fixes a problem that
predates my rewrite. When bb->shift was positive, badblocks_check()
returned the offset and length of the first overlapping bad range in
blocks. It now converts both values back to sectors and updates the
caller's output parameters only after validating the seqlock read.

On MD arrays with a nonzero bad block log shift, affected kernels
may already have written incorrect block offsets and lengths to
disk. This patch set corrects the unit conversion but does not
attempt to identify or repair previously recorded bad ranges.

Patch 0004 checks this conversion for overflow. Since badblocks_check()
returns the entire overlapping bad range, the range may start before
the data area of an MD member. Patch 0005 trims the range before MD
subtracts data_offset to avoid unsigned underflow.

Patches 0006 and 0007 fix overflow and truncation of sector counts
when reading and writing bad block ranges through sysfs. Patch 0008
checks for overflow when calculating the end of a sector range.
Patch 0009 limits bb->shift so that even the maximum record length
of BB_MAX_LEN blocks fits in sector_t when converted to sectors.
Patch 0010 makes badblocks_set() reject ranges whose last block
does not fit in the 54-bit record offset field. It also rejects
ranges whose exclusive end would overflow sector_t after rounding
up to a whole block.

Patch 0011 serializes MD bad block log shift changes with table
updates. It also prevents a superblock reload from resetting the
shift to zero and changing the meaning of existing records. Patch
0012 fixes sector offset and length overflow when MD loads the bad
block log. Patch 0013 fixes block size overflow when RAID1 and
RAID10 retry failed writes. Patch 0014 fixes truncation of bad
range lengths during RAID1 resync. Patch 0015 limits both the range
passed to rdev_set_badblocks() and the number of sectors reported
as skipped to the remaining resync range, bounded by the end of the
array and the user-configured sync_max.

Although patches 0014 and 0015 both modify min_bad in
raid1_sync_request(), I kept them separate because they address
different bugs introduced in different kernel versions. The
truncation issue was introduced in v6.15, while the missing
resync range check dates back to v3.1.

Patch 0016 documents the units used by the API and the table, and
when the block size can be changed. Patch 0017 clarifies the return
values of badblocks_set(), badblocks_clear() and badblocks_check().

Patch 0018 cleans up try_adjacent_combine(). In patch 0019, I
simplified ack_all_badblocks() to acknowledge records and compact
the badblocks table in a single pass, avoiding repeated calls to
memmove().

Patches 0020-0028 address other issues I found while working on
these fixes. Incorrect updates to bb->changed and bb->unacked_exist
can cause MD to rewrite the bad block log unnecessarily or leave
records unacknowledged after a metadata update. These patches also
fix the byte count returned by badblocks_show(), fully initialize
the badblocks structure and preserve the caller's IRQ state.

Patch 0029 limits null_blk badblocks reads to the 4096 bytes that
configfs allows for text attributes, avoiding a spurious -EIO on
systems with larger pages. Patch 0030 makes pmem count only complete
healthy pages before the first bad sector in a DAX recovery write.
If the first page contains poison, recovery proceeds one page at a
time.

Patch 0031 updates the copyright and authorship information in
block/badblocks.c to reflect the history of the implementation.

Since the rewrite, I have continued to maintain the badblocks code
and respond to bug reports and patches on the linux-block mailing
list. Recently I have been slow to respond to some of them because
I was not on the To: list. Patch 0032 adds a BADBLOCKS entry to
MAINTAINERS and lists me as the maintainer so that contributors can
find my current email address and send patches and bug reports
directly to me.

I have organized the series into five groups for review.

  0001-0017  Fix conversions between sectors and blocks, validate
             input ranges, fix related MD data_offset and shift
             handling, and document the block size and API return
             values.
  0018,0019  Clean up try_adjacent_combine() and simplify
             ack_all_badblocks().
  0020-0028  Fix state-flag updates, structure initialization,
             badblocks_show() length accounting and IRQ state handling.
  0029,0030  Fix configfs reads in null_blk and DAX recovery in pmem.
  0031,0032  Update authorship and maintainer information.

To make the changes easier to review, I have tried to address each
issue in a separate patch, even when several issues share the same
underlying cause. I have also added comments and examples where the
range handling may be difficult to follow.

For stable kernels, I recommend backporting the related fixes
together so that the badblocks API and its callers agree on the
units and limits of bad ranges. The commit messages of patches
0007 and 0012 list the prerequisites for older kernels.

When backporting commit d301f164c3fb to older kernels, also
backport commit 1958092941a7 and patch 0014 where applicable,
to avoid introducing the large-range infinite loop and RAID1
resync length truncation issues.

This patch set leaves some issues unaddressed:

1, RAID1 and RAID10 error handling and recovery:

  - In narrow_write_error(), RAID1 and RAID10 use the array sector
    to calculate the first retry length. As a result, a retry can
    cross a bad block boundary on the member device.

  - During reshape, RAID10 can submit a write retry using
    new_data_offset but record the failure using data_offset,
    marking the wrong sectors as bad.

  - During resync, raid1_sync_request() limits good_sectors to the
    current barrier unit but does not apply the same limit to
    min_bad. RAID1 can therefore mark sectors bad on recovery
    targets beyond the range protected by the current barrier.

  - RAID1 and RAID10 limit each resync request to 128 sectors.
    When bb->shift is 8 or greater, no single request covers a
    whole bad block. Since badblocks_clear() only clears whole
    blocks, a block can remain marked bad even after successive
    recovery writes have successfully rewritten all its sectors.

2, MD metadata handling and initialization:

  - MD can keep more bad block records in memory than fit in the
    on-disk log. MD writes only bblog_size sectors, but
    ack_all_badblocks() can acknowledge all records, including
    those that MD did not write to disk.

  - If super_1_load() fails while loading the bad block log,
    read_rdev() restores the original superblock page but does
    not restore the badblocks table. A failed superblock reload
    can therefore leave a changed block size or a partially
    populated badblocks table.

  - During a clustered superblock reload, super_1_load() skips
    loading the bad block log if the in-memory badblocks table
    is not empty. Even when the block size remains unchanged,
    the local table may miss bad blocks recorded by another
    node.

  - On clustered arrays, does_sb_need_changing() does not check
    rdev->badblocks.changed. If only the bad block log has changed,
    md_update_sb() can cancel the metadata update without writing
    the log or acknowledging the new records.

  - md_update_sb() checks whether any badblocks table has changed
    before calling sync_sbs(). A record inserted after this check
    can be written to disk but remain unacknowledged because
    any_badblocks_changed is still zero.

  - DM-RAID ignores the return value of md_rdev_init() for both
    array members and the journal device. If badblocks_init()
    fails to allocate the table, DM-RAID continues with an
    uninitialized badblocks seqlock. Patches 0001 and 0002 expose
    this problem by taking the lock before checking whether
    badblocks are disabled.

3, Badblocks API and synchronization:

  - For ranges rejected by the checks in patch 0010,
    badblocks_store() still returns -ENOSPC instead of -EINVAL,
    even when the table is empty. The bool return value of
    badblocks_set() does not distinguish an invalid range from a
    full table. Since the range is rejected without modifying the
    table, only the reported error is wrong. I plan to change the
    return type of badblocks_set() from bool to int so it can
    return a specific error code.

  - When the table is full, _badblocks_set() rejects all requests,
    including duplicate requests and acknowledgment updates that
    need no additional table entry.

  - In badblocks_check(), prev_badblocks() and prev_by_hint() can
    read different values of bb->count during the same search if
    a concurrent writer removes records. The inconsistent search
    bounds can lead to an out-of-bounds read before read_seqretry()
    detects the concurrent update.

  - In badblocks_show(), handling a corrupted record can result
    in multiple read_seqretry() calls for a single read_seqbegin(),
    which is inconsistent with the read-side locking annotations.

4, Code cleanup:

  - Patches 0009 and 0011 duplicate the calculation of the upper
    bound on bb->shift in badblocks_shift_valid() and
    md_set_badblocks_shift(). A shared constant would keep the
    badblocks API and MD from accepting different shifts if the
    limit changes.

  - The local variable sectors in front_merge(), front_clear() and
    front_splitting_clear() holds a block count. The update_sectors
    labels in _badblocks_set(), _badblocks_clear() and
    _badblocks_check() also refer to ranges in blocks. I plan to
    rename them to blocks and update_blocks, respectively.

I also plan to revisit the synchronization mechanism used by
badblocks_check() and badblocks_show(), including the possibility
of using RCU.

I found these issues while reviewing and testing the badblocks fixes.
To keep this series focused on the badblocks API, I have deferred
them to future patch sets.

All review comments are welcome. I hope this patch set helps improve
the correctness and reliability of the badblocks API.

Thanks in advance for your review.

Coly Li
---
v2: I revised the series based on Sashiko's review comments and
    folded related fixes into the patches that introduce the unit
    conversions. The main changes are:
  - In patches 0001 and 0002, check bb->shift and convert the range
    under the write seqlock. Keep the sector range checks outside
    the lock.
  - Fold patches 0004 and 0018 from v1 into patch 0003. Return early
    for an empty range, check bb->shift after read_seqbegin() and
    retry the conversion and lookup if the sequence changes. Do not
    update the caller's output parameters on a failed seqlock read.
  - Add patch 0004 to check for overflow when converting lookup
    results back to sectors. Leave the output parameters unchanged
    if either the offset or the length overflows.
  - Add patch 0005 to clamp the start of the bad range to the MD
    member's data_offset and shorten the range accordingly.
  - In patch 0006, check bb->shift inside the seqlock read section.
    If conversion to sectors overflows, log the record's block
    offset and length and skip the record.
  - In patch 0007, reject ULLONG_MAX as a sector count because
    sscanf() also stores this value for an overflowing %llu field.
  - In patch 0008, return -EINVAL instead of -ENOSPC when the sum
    of the start sector and length overflows in badblocks_store().
  - In patch 0009, limit bb->shift so that the length of any record
    can be represented in sectors.
  - Add patch 0010 to check that the last block fits in 54 bits and
    the exclusive end of the rounded range fits in sector_t before
    inserting any part of the range into the table.
  - Add patch 0011 to serialize MD shift changes with table updates.
    Use the superblock shift even when the log is already loaded
    and reject a different shift if the table is not empty.
    Set ExternalBbl under the same write seqlock so that a concurrent
    insertion cannot miss the unacknowledged_bad_blocks notification.
  - Add patch 0012 to check both the offset and length for overflow
    when converting MD bad block log entries to sectors.
  - Add patch 0013 to keep the block size and retry counts in
    sector_t when narrowing write errors in RAID1 and RAID10.
  - Add patch 0014 to use sector_t for min_bad in raid1_sync_request().
  - Add patch 0015 to clamp min_bad to the remaining resync range
    using the lower of the array size and mddev->resync_max.
  - In patch 0016, document that changing the block size requires
    holding the write seqlock and checking that the table is empty.
    Explain why writers must disable local interrupts.
  - Add patch 0017 to document how badblocks_set() and
    badblocks_check() report invalid input and conversion failures.
    Clarify that badblocks_check() leaves its output parameters
    unchanged when returning zero. Document when badblocks_clear()
    fails and when it succeeds without changing the table.
  - In patch 0025, initialize the entire badblocks structure with
    memset() in __badblocks_init().
  - In patch 0030, count only complete pages before the first bad
    sector and recover a poisoned page separately.
  - In patch 0031, limit my copyright notice to 2025-2026 and
    record the 2023 rewrite in the authorship history.
v1: initial version.
    https://lore.kernel.org/all/20261229133343.253158-1-colyli@fygo.io/


Coly Li (32):
  badblocks: convert sectors to block units in _badblocks_set()
  badblocks: convert sectors to block units in _badblocks_clear()
  badblocks: convert sectors to block units in badblocks_check()
  badblocks: check for overflow when converting lookup results to
    sectors
  md: clamp badblock ranges that start before data_offset
  badblocks: fix sector length overflow in badblocks_show()
  badblocks: fix sector length truncation in badblocks_store()
  badblocks: check for sector range overflow before block conversion
  badblocks: validate the shift count before converting sector ranges
  badblocks: reject block ranges exceeding the record offset limit
  md: serialize bad block log shift changes with table updates
  md: fix sector offset and length overflow when loading the bad block
    log
  md/raid1-10: fix block size overflow when narrowing write errors
  md/raid1: fix bad range length truncation during resync
  md/raid1: limit bad ranges to the remaining resync range
  badblocks: document the units used for bad block ranges
  badblocks: clarify the return values of the badblocks API
  badblocks: clean up try_adjacent_combine()
  badblocks: compact the table in one pass in ack_all_badblocks()
  badblocks: rename badblocks_update_acked() to
    badblocks_update_unacked()
  badblocks: stop clearing unacked_exist in badblocks_show()
  badblocks: avoid marking the table changed on a no-op clear
  badblocks: avoid setting unacked_exist for an ignored request
  badblocks: return the actual number of bytes written by
    badblocks_show()
  badblocks: fully initialize the badblocks structure in
    __badblocks_init()
  badblocks: preserve the caller's IRQ state in _badblocks_clear()
  badblocks: preserve the caller's IRQ state in ack_all_badblocks()
  badblocks: avoid marking the table changed for a no-op front merge
  null_blk: avoid spurious -EIO when reading badblocks via configfs
  pmem: fix DAX recovery stride around poisoned pages
  badblocks: update copyright and authorship information
  MAINTAINERS: Add Coly Li as maintainer for badblocks

 MAINTAINERS                   |   7 +
 block/badblocks.c             | 506 ++++++++++++++++++++++++----------
 drivers/block/null_blk/main.c |   4 +-
 drivers/md/md.c               |  77 +++++-
 drivers/md/md.h               |  20 +-
 drivers/md/raid1-10.c         |   7 +-
 drivers/md/raid1.c            |  14 +-
 drivers/md/raid10.c           |   6 +-
 drivers/nvdimm/pmem.c         |  15 +-
 include/linux/badblocks.h     |  31 ++-
 10 files changed, 497 insertions(+), 190 deletions(-)

-- 
2.47.3

