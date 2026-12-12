Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088189;
	b=2JDfuTZFq59HWKjfYiZSYNCn3APTu1TKaBB0iMvjmp6dnKQoYUuzBFOpt2KyJjidNBEb
	 EcVyyE4JkocnwV9H7LJks+I/wiiUMh+1jsX89TgLjTXAizAlLjdEd9XOmF6VH0/4SzQn7
	 MFLlLFSd2KSdM0xUbf3clh+lqhVs8lN4ubg57TOVc8BJgtrk//OxLas34l4eYuprvc3e4
	 fH4EJb6weyVSHF44+Z4RV8LVl+ZhKUUkQfUFFN8SS2Idl6mgBxw/V9BDD5Pr5RbuGTejV
	 KY9CqehuDNbtuWTxMPCqNajnOHKqTGxeX9brSbo9Qkp+gt+ZrgwJkQT3naQReFN+D9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L5DOPFRwSUIQgCzDuW7tgFtguVqCEXmhg7gh5v/5wOI=;
	b=c7U3frwXp3laT8HYniYU8Qet+kBhU3aQU17HUZ+586btaAL/ucgWFEZY2X3jEeYbtXsh
	 OKdDPlFmiDwl3c/ybiojd9UKFI+TNWk/kRoobNxt6L/ksRSchrIXEnuBPffeUjJnbIzYU
	 VrJvQYBsLvZo79XNnH1YVcr2gfdZKa2CWbQJdNdz0snxUF+W7OazWpk4ZAK3e4aHnFKSx
	 YSAH0oo0ioayl2IY10rxg2QHMqW00mm8vlRKIG4cTwiX6BO2Dupc7EQGKMiOdVje1K8sJ
	 hN276vQjLTXOcIB+Hh/21gXhRy+97q2CVUHRZFyPZNOFs6pxTE3+kq2vCTLYBgLvLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wbv0CFFi;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F98606A31A
	for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 15:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wbv0CFFi
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b586179dso6314a12.1
        for <nvdimm@lists.linux.dev>; Sat, 12 Dec 2026 07:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088188; x=1797692988; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L5DOPFRwSUIQgCzDuW7tgFtguVqCEXmhg7gh5v/5wOI=;
        b=Wbv0CFFihuoLo9vd8wOqT7jOPIijzzu30YYrZedgNq512xtT14rblKQg338ojKVVgv
         JGiNdEKupsdbMRWK48VLOnHomciNKhjN5etxU1hbCx0cYteq9HnYakq42IeA/LihD46+
         m3+cfJji2OimmDFq5W/j6InIJfWs37FrAeNrWrZuvoTVLMv1SjnN+rinTgRaqNd/Mn5T
         /Ho8LdeFc6MqNqUGi8/RYJjP4QI2uc+roVN9LsddBzgqiD01KTCiKKlxLG0JEYN9Gukw
         o9zUN5tbouZlnJrSY3wNJFD2uKfPFpJFFyAKspIC52R86Pu/WzDB3Rm6W0gLquQPXuva
         9BDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088188; x=1797692988;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L5DOPFRwSUIQgCzDuW7tgFtguVqCEXmhg7gh5v/5wOI=;
        b=WF39NCdTwK3LgYbL15WA8nJffCtoQhRTuikUvz9cQXrQozVeQnOJAyVvgXyLAww08J
         Avdx23SqzyVmpwrIYizEbvdgmTlfhKNJ3CVKOoVgfXrH1vdDQAPMtTBtor9Grzoe6z/N
         LPNgAs5xlYTuMtedmZiM0SahMzBaCZS/TuWUoGi5g6FQmDoDWNoQUHm0BgyMfQrfLCzJ
         +TFmQWG/L2RNf61LiJBhN7KFYbfStQW4Mmos6itlcDYzLgUVCQymqJZLdvlBOJSOmD2H
         1YzgEuRJbC38GRGdJwpQktNSrzXtflq5DZay2xcT89MCmlZs0dpM5hcFSjd7BZ0Yt0GZ
         GMQg==
X-Forwarded-Encrypted: i=1; AL+hErH7pOWUEL9+ngKthMYLa+D0eO7ESbFXIQ3MQw7PggFkoCar3o43as6LqvbVpjnZmiYkP0FBs1A=@lists.linux.dev
X-Gm-Message-State: AB4q+uE2BbwUOmQAgAgV93V3BaewuxAWyQFmW6dF/jhhCzr98jlEDVee
	QSLCoh//XA4pNli4MXLaiyWBV+lYYnDPgrQ864oJpIS1Rid/YeQfAexs
X-Gm-Gg: AZFdTZfaE7UQOuMvdsm6lE3xSIP80g/tMZlhYJAXMsduKGH+JR6MbYYUKHV6l53BzRA
	GR7/UD8BCcmVE8K+AiXzau9S1lSx6E91IAw+XHlEXSlJf6V8+SO1BMyw02j78HfGY8b9jPL7tra
	DFgIj+K1lN+ogyzh6ul6i2SIhXZ9TEjW+5leW1N4WYMJqG2lzLbNkozViDMVZHEf0EP8Y/EhqpE
	7hbLvNgj0M3aDXnfmybFf0l/LetialmjxkdTY+vW+JmPdsFEUPX72BInnc7jLYoD0ElFQ+4wEfU
	RnzB/wlLEwsW0zb857UnieFple/XMB5z7sjrTO2hopflyJn7Y0xQXpuLFr19vkOn1WK652lxW+3
	ONFCqQdoNK0URMYzPyUvQqmU/L6nPjYjXbINd6+eH7RV4HXZ7nfJe74fJ/VqQoFDkje3Tx+EWsv
	Wh5sGG69rULNuEg1qTf5aNNbGsE/8vALx55WOx+xpjMciWZXU1dR1pi2nHShmaoNUbmmEhVAoJq
	EwLcFkFu9Tat+bZXOZUKz57VWqwYyWSs/E+sQxUe3gvFk0AHRsqE2ngwnsfu/va74/4OUUqcsid
	Evi+XlLxQyuPebvnBJm4Mw55meXnwTTfHr3WYJzcNRI+mBcOOjc=
X-Received: by 2002:a17:903:2441:b0:2ed:1cb7:79a2 with SMTP id d9443c01a7336-2f49acc62a5mr16873675ad.25.1797088187606;
        Sat, 12 Dec 2026 07:09:47 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61598sm4694005ad.6.2026.12.12.07.09.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 07:09:47 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: linux-fsdevel@vger.kernel.org
Cc: Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sat, 12 Dec 2026 23:08:17 +0800
Message-ID: <20261212150819.32498-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A synchronous write (O_SYNC, O_DSYNC, RWF_SYNC, RWF_DSYNC, or any write on
a sync mount or file) ends in the filesystem's ->fsync(), which advances
file->f_wb_err. A later fsync() on the same open file then returns 0, even
when the error belongs to an older write elsewhere in the file. The
application blames the synchronous write and is told by fsync() that all
data is safe, while the older data is lost.

write(2) promises that writeback errors "will be reported by a subsequent
fsync(2) (whether or not they were also reported by write())". Commit
e6005436f6cc ("NFS: Don't report ENOSPC write errors twice") states the
same rule for EIO.

Add a second errseq cursor, f_fsync_err: the value of f_wb_err that the
last file sync request reported. The next request returns the error if
f_wb_err has moved on since, whoever moved it. The requests are fsync,
fdatasync, msync, sync_file_range, and fsync through aio and io_uring.
vfs_fsync_range() returns the same as before to its in-kernel callers.

fsync() cannot tell whose data was lost, so it also fails once after a
synchronous write that failed and was then retried with success. Two
concurrent fsync() calls on one open file may both return the error.

An NFS client still does not repeat ENOSPC, EDQUOT and EFBIG in fsync()
after write() has reported them. As before, such an error can also hide an
EIO.

msync() on overlayfs and Coda syncs the underlying file directly, so their
->fsync() marks an error that it returns as reported on that file too.

Found with the help of our verification tool and the AI coding assistant
Claude. Claude was also used to write the patch, the tests and this text.

Link: https://lore.kernel.org/r/87fub75xxr.fsf@notabene.neil.brown.name
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
RFC because of the second cursor. In April 2017 [1] Jeff wrote "My feeling
here is that fsync should still report an error after a failed write, but
maybe that's wrong?". Neil found that a "well defined error-return point in
fsync feels like a nice design", but saw two ways to get it: write() fails
until fsync() is called ("probably bad"), or two counters in struct file ("I
don't like that much"), and went back to "Once is enough". In September, in
the thread in the Link, Jeff wrote that "write(2) should never advance your
errseq_t cursor, so only an fsync will 'clear' an earlier error", and Neil
wrote the text that is now in write(2). This patch is the two counters. If
once is enough after all, I can send a fix for write(2) instead.

No Fixes tag: before errseq_t, in v4.12, a synchronous write already cleared
AS_EIO for the next fsync(). The promise in write(2) came with v4.13.

A flag set by generic_write_sync() would be smaller, but an fsync() that runs
between the advance of f_wb_err and the setting of the flag would return 0.

struct file grows from 176 to 184 bytes in my x86_64 config, within the 192
bytes of its cache-aligned slab object.

Not fixed:
- fsync() on overlayfs: a synchronous write reports the error through the
  real file, and ovl_fsync() cannot tell an fsync() from an nfsd COMMIT.
  Only the first should repeat the error: when I let COMMIT repeat the error
  of a WRITE, the client dropped data that it now sends again. Should
  overlayfs record the error in its own file when the write fails?
- fsync() on eCryptfs: a synchronous write ends in ecryptfs_fsync() too.
- fsync() on Coda, if its cache is on a sync mount.
- In-kernel servers that sync a write and later flush the same file: ksmbd
  and the nvmet and target file backends.
- Errors that are not in wb_err, such as a failed flush of the disk cache, or
  a failed FSYNC reply from a FUSE server.

Tested on v7.4-rc5 in QEMU. On ext4, blkdebug fails every write to the first
block of a 32 KiB file. After a plain write to that block, sync(), and an
RWF_DSYNC write to another block that returns EIO, the next call returns:

                              before   after
  fsync                       0        EIO
  fdatasync                   0        EIO
  msync                       0        EIO
  sync_file_range             0        EIO
  aio fsync                   0        EIO
  io_uring fsync              0        EIO
  fsync through overlayfs     0        0

and the call after that returns 0. A raw block device gives the same for
fsync. One thread repeating a write to the bad block and fsync(), against
another repeating RWF_DSYNC writes on the same descriptor: fsync() returned
0 after hundreds of 3000 failed writes before, and after none with the patch.

Unchanged on ext4: a healthy file, fsync() with no synchronous write, a
second open file, a file opened after the error was reported, and repeated
RWF_DSYNC writes with no fsync().

On NFSv3, 11 sequences of plain, synchronous and direct writes to a server
with a bad block and a full disk, with default, write=eager, write=wait and
sync mounts, 13 runs on each kernel. fsync() now also returns the error after
write() returned EIO, unless ENOSPC hides it, and after a synchronous
O_DIRECT write, which returns success because nfs_file_direct_write() ignores
the error. No error that fsync() returned before is lost; with write=eager,
timing decides on both kernels whether write() or fsync() returns ENOSPC, and
whether ENOSPC hides an EIO. COMMIT after another client's failed stable
WRITE is unchanged, with ext4 and with overlayfs exported.

Also new:
- fsync() returns an error that was only reported to a loop device set up on
  the same open file.
- msync() on overlayfs returns EIO after a synchronous write that failed. An
  msync() after an fsync() that returned the error still returns 0.
- msync() over two files stops at the first one if it has such an error, as
  it does for any other error.

Not tested: other local filesystems, NFSv4 and DAX. Coda is only compiled.

The patch applies to v7.4-rc6.

[1] https://groups.google.com/g/linux.kernel/c/VN0zMe8swlw

Reproducer, on two existing 32 KiB files whose first block cannot be
written. Before the patch it prints:

  /tmp/bad-older-fsync: fsync: Input/output error
  /tmp/bad-older-write: RWF_DSYNC write at 16384: Input/output error; fsync: ok

  #define _GNU_SOURCE
  #include <errno.h>
  #include <fcntl.h>
  #include <stdio.h>
  #include <string.h>
  #include <sys/uio.h>
  #include <unistd.h>

  static void run(const char *path, int dsync_write)
  {
  	struct iovec iov = { "BBBBBBBB", 8 };
  	int fd = open(path, O_RDWR);

  	pwrite(fd, "AAAAAAAA", 8, 0);	/* the disk fails this block */
  	sync();
  	printf("%s:", path);
  	if (dsync_write)
  		printf(" RWF_DSYNC write at 16384: %s;",
  		       pwritev2(fd, &iov, 1, 16384, RWF_DSYNC) < 0 ?
  		       strerror(errno) : "ok");
  	printf(" fsync: %s\n", fsync(fd) < 0 ? strerror(errno) : "ok");
  	close(fd);
  }

  int main(void)
  {
  	run("/tmp/bad-older-fsync", 0);
  	run("/tmp/bad-older-write", 1);
  }

 Documentation/filesystems/vfs.rst |  6 +++++
 block/bdev.c                      |  1 +
 drivers/dax/device.c              |  1 +
 fs/aio.c                          |  3 ++-
 fs/coda/file.c                    |  3 +++
 fs/file_table.c                   |  2 ++
 fs/nfs/file.c                     | 12 ++++++++-
 fs/open.c                         |  1 +
 fs/overlayfs/file.c               |  6 ++++-
 fs/sync.c                         | 56 ++++++++++++++++++++++++++++++++++++---
 include/linux/fs.h                |  7 ++++-
 io_uring/sync.c                   |  2 +-
 mm/msync.c                        |  2 +-
 13 files changed, 93 insertions(+), 9 deletions(-)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index 1824462..54f58a3 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -720,6 +720,12 @@ request, subsequent requests on the same file descriptor should return
 0, unless further writeback errors have occurred since the previous file
 synchronization.
 
+A synchronous write (O_SYNC, O_DSYNC, RWF_SYNC, RWF_DSYNC, or any write on a
+sync mount or file) may also report a writeback error, possibly one of an
+earlier write.  It is not a file sync request, so the next file sync request
+should report the error again.
+fsync on a stacked filesystem does not do so yet.
+
 Ideally, the kernel would report errors only on file descriptions on
 which writes were done that subsequently failed to be written back.  The
 generic pagecache infrastructure does not track the file descriptions
diff --git a/block/bdev.c b/block/bdev.c
index f20f91b..ab1fba7 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -1033,6 +1033,7 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 		bdev_file->f_mode |= FMODE_WRITE_RESTRICTED;
 	bdev_file->f_mapping = bdev->bd_mapping;
 	bdev_file->f_wb_err = filemap_sample_wb_err(bdev_file->f_mapping);
+	bdev_file->f_fsync_err = bdev_file->f_wb_err;
 	bdev_file->private_data = holder;
 
 	return 0;
diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f488..978fad5 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -343,6 +343,7 @@ static int dax_open(struct inode *inode, struct file *filp)
 	filp->f_mapping = inode->i_mapping;
 	filp->f_wb_err = filemap_sample_wb_err(filp->f_mapping);
 	filp->f_sb_err = file_sample_sb_err(filp);
+	filp->f_fsync_err = filp->f_wb_err;
 	filp->private_data = dev_dax;
 	inode->i_flags = S_DAX;
 
diff --git a/fs/aio.c b/fs/aio.c
index 8cf0287..e73896f 100644
--- a/fs/aio.c
+++ b/fs/aio.c
@@ -1705,7 +1705,8 @@ static void aio_fsync_work(struct work_struct *work)
 	struct aio_kiocb *iocb = container_of(work, struct aio_kiocb, fsync.work);
 
 	scoped_with_creds(iocb->fsync.creds)
-		iocb->ki_res.res = vfs_fsync(iocb->fsync.file, iocb->fsync.datasync);
+		iocb->ki_res.res = vfs_fsync_request(iocb->fsync.file, 0,
+						     LLONG_MAX, iocb->fsync.datasync);
 
 	put_cred(iocb->fsync.creds);
 	iocb_put(iocb);
diff --git a/fs/coda/file.c b/fs/coda/file.c
index c9fba41..786a081 100644
--- a/fs/coda/file.c
+++ b/fs/coda/file.c
@@ -313,6 +313,9 @@ int coda_fsync(struct file *coda_file, loff_t start, loff_t end, int datasync)
 	host_file = cfi->cfi_container;
 
 	err = vfs_fsync(host_file, datasync);
+	/* msync() syncs host_file directly and must not repeat the error. */
+	if (err)
+		file_check_and_advance_fsync_err(host_file);
 	if (!err && !datasync)
 		err = venus_fsync(coda_inode->i_sb, coda_i2f(coda_inode));
 	inode_unlock(coda_inode);
diff --git a/fs/file_table.c b/fs/file_table.c
index 666104f..1e1841d 100644
--- a/fs/file_table.c
+++ b/fs/file_table.c
@@ -220,6 +220,7 @@ static int init_file(struct file *f, int flags, const struct cred *cred)
 	f->f_pos	= 0;
 	f->f_wb_err	= 0;
 	f->f_sb_err	= 0;
+	f->f_fsync_err	= 0;
 
 	/*
 	 * We're SLAB_TYPESAFE_BY_RCU so initialize f_ref last. While
@@ -366,6 +367,7 @@ static void file_init_path(struct file *file, const struct path *path,
 	file->f_mapping = path->dentry->d_inode->i_mapping;
 	file->f_wb_err = filemap_sample_wb_err(file->f_mapping);
 	file->f_sb_err = file_sample_sb_err(file);
+	file->f_fsync_err = file->f_wb_err;
 	if (fop->llseek)
 		file->f_mode |= FMODE_LSEEK;
 	if ((file->f_mode & FMODE_READ) &&
diff --git a/fs/nfs/file.c b/fs/nfs/file.c
index 38f830a..3004c12 100644
--- a/fs/nfs/file.c
+++ b/fs/nfs/file.c
@@ -734,6 +734,13 @@ static const struct vm_operations_struct nfs_file_vm_ops = {
 	.page_mkwrite = nfs_vm_page_mkwrite,
 };
 
+/* fsync() does not repeat these errors after write() has reported them. */
+static void nfs_write_reported(struct file *file, int error)
+{
+	if (error == -EDQUOT || error == -EFBIG || error == -ENOSPC)
+		file_check_and_advance_fsync_err(file);
+}
+
 ssize_t nfs_file_write(struct kiocb *iocb, struct iov_iter *from)
 {
 	struct file *file = iocb->ki_filp;
@@ -801,8 +808,10 @@ ssize_t nfs_file_write(struct kiocb *iocb, struct iov_iter *from)
 					iocb->ki_pos - 1);
 	}
 	result = generic_write_sync(iocb, written);
-	if (result < 0)
+	if (result < 0) {
+		nfs_write_reported(file, result);
 		return result;
+	}
 
 out:
 	/* Return error values */
@@ -815,6 +824,7 @@ out:
 	case -ENOSPC:
 		nfs_wb_all(inode);
 		error = file_check_and_advance_wb_err(file);
+		nfs_write_reported(file, error);
 		if (error < 0)
 			result = error;
 	}
diff --git a/fs/open.c b/fs/open.c
index bb484b0..c39aab6 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -947,6 +947,7 @@ static int do_dentry_open(struct file *f,
 	f->f_mapping = inode->i_mapping;
 	f->f_wb_err = filemap_sample_wb_err(f->f_mapping);
 	f->f_sb_err = file_sample_sb_err(f);
+	f->f_fsync_err = f->f_wb_err;
 
 	if (unlikely(f->f_flags & O_PATH)) {
 		f->f_mode = FMODE_PATH | FMODE_OPENED;
diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
index 7433220..4eb5f06 100644
--- a/fs/overlayfs/file.c
+++ b/fs/overlayfs/file.c
@@ -462,7 +462,11 @@ static int ovl_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 		return PTR_ERR(upperfile);
 
 	with_ovl_creds(file_inode(file)->i_sb)
-		return vfs_fsync_range(upperfile, start, end, datasync);
+		ret = vfs_fsync_range(upperfile, start, end, datasync);
+	/* msync() syncs upperfile directly and must not repeat the error. */
+	if (ret)
+		file_check_and_advance_fsync_err(upperfile);
+	return ret;
 }
 
 static int ovl_mmap(struct file *file, struct vm_area_struct *vma)
diff --git a/fs/sync.c b/fs/sync.c
index 4a84dd8..8931ac0 100644
--- a/fs/sync.c
+++ b/fs/sync.c
@@ -201,6 +201,49 @@ int vfs_fsync(struct file *file, int datasync)
 }
 EXPORT_SYMBOL(vfs_fsync);
 
+/**
+ * file_check_and_advance_fsync_err - get the error fsync still has to report
+ * @file:		file to check
+ *
+ * A synchronous write reports writeback errors through @file too, and the
+ * error may belong to an older write.  Find the error that was last reported
+ * through @file, and mark it as reported by a file sync request.
+ *
+ * Return: that error, or 0 if a file sync request has reported it before.
+ */
+int file_check_and_advance_fsync_err(struct file *file)
+{
+	int err;
+
+	if (READ_ONCE(file->f_fsync_err) == READ_ONCE(file->f_wb_err))
+		return 0;
+
+	spin_lock(&file->f_lock);
+	err = errseq_check(&file->f_wb_err, file->f_fsync_err);
+	file->f_fsync_err = file->f_wb_err;
+	spin_unlock(&file->f_lock);
+	return err;
+}
+EXPORT_SYMBOL(file_check_and_advance_fsync_err);
+
+/**
+ * vfs_fsync_request - vfs_fsync_range() for a file sync request of user space
+ * @file:		file to sync
+ * @start:		offset in bytes of the beginning of data range to sync
+ * @end:		offset in bytes of the end of data range (inclusive)
+ * @datasync:		perform only datasync
+ *
+ * Return: a writeback error that no file sync request has reported yet, or the
+ * result of vfs_fsync_range().
+ */
+int vfs_fsync_request(struct file *file, loff_t start, loff_t end, int datasync)
+{
+	int ret = vfs_fsync_range(file, start, end, datasync);
+	int err = file_check_and_advance_fsync_err(file);
+
+	return err ? err : ret;
+}
+
 static int do_fsync(unsigned int fd, int datasync)
 {
 	CLASS(fd, f)(fd);
@@ -208,7 +251,7 @@ static int do_fsync(unsigned int fd, int datasync)
 	if (fd_empty(f))
 		return -EBADF;
 
-	return vfs_fsync(fd_file(f), datasync);
+	return vfs_fsync_request(fd_file(f), 0, LLONG_MAX, datasync);
 }
 
 SYSCALL_DEFINE1(fsync, unsigned int, fd)
@@ -274,7 +317,7 @@ int sync_file_range(struct file *file, loff_t offset, loff_t nbytes,
 	if (flags & SYNC_FILE_RANGE_WAIT_BEFORE) {
 		ret = file_fdatawait_range(file, offset, endbyte);
 		if (ret < 0)
-			goto out;
+			goto report;
 	}
 
 	if (flags & SYNC_FILE_RANGE_WRITE) {
@@ -285,12 +328,19 @@ int sync_file_range(struct file *file, loff_t offset, loff_t nbytes,
 		else
 			ret = filemap_flush_range(mapping, offset, endbyte);
 		if (ret < 0)
-			goto out;
+			goto report;
 	}
 
 	if (flags & SYNC_FILE_RANGE_WAIT_AFTER)
 		ret = file_fdatawait_range(file, offset, endbyte);
 
+report:
+	if (flags & (SYNC_FILE_RANGE_WAIT_BEFORE | SYNC_FILE_RANGE_WAIT_AFTER)) {
+		int err = file_check_and_advance_fsync_err(file);
+
+		if (err)
+			ret = err;
+	}
 out:
 	return ret;
 }
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100..1b3d79d 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1246,8 +1246,9 @@ static inline int ra_has_index(struct file_ra_state *ra, pgoff_t index)
  * @f_pipe: specific to pipes
  * @f_pos: file position
  * @f_security: LSM security context of this file
- * @f_wb_err: writeback error
+ * @f_wb_err: writeback error last reported through this file
  * @f_sb_err: per sb writeback errors
+ * @f_fsync_err: value of @f_wb_err last reported by a file sync request
  * @f_ep: link of all epoll hooks for this file
  * @f_task_work: task work entry point
  * @f_llist: work queue entrypoint
@@ -1284,6 +1285,7 @@ struct file {
 	/* --- cacheline 2 boundary (128 bytes) --- */
 	errseq_t			f_wb_err;
 	errseq_t			f_sb_err;
+	errseq_t			f_fsync_err;
 #ifdef CONFIG_EPOLL
 	struct hlist_head		*f_ep;
 #endif
@@ -2677,6 +2679,9 @@ static inline int file_write_and_wait(struct file *file)
 extern int vfs_fsync_range(struct file *file, loff_t start, loff_t end,
 			   int datasync);
 extern int vfs_fsync(struct file *file, int datasync);
+int file_check_and_advance_fsync_err(struct file *file);
+int vfs_fsync_request(struct file *file, loff_t start, loff_t end,
+		      int datasync);
 
 extern int sync_file_range(struct file *file, loff_t offset, loff_t nbytes,
 				unsigned int flags);
diff --git a/io_uring/sync.c b/io_uring/sync.c
index ab7fa1c..dd8034e 100644
--- a/io_uring/sync.c
+++ b/io_uring/sync.c
@@ -78,7 +78,7 @@ int io_fsync(struct io_kiocb *req, unsigned int issue_flags)
 	/* fsync always requires a blocking context */
 	WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
 
-	ret = vfs_fsync_range(req->file, sync->off, end > 0 ? end : LLONG_MAX,
+	ret = vfs_fsync_request(req->file, sync->off, end > 0 ? end : LLONG_MAX,
 				sync->flags & IORING_FSYNC_DATASYNC);
 	io_req_set_res(req, ret, 0);
 	return IOU_COMPLETE;
diff --git a/mm/msync.c b/mm/msync.c
index 90b491a..775b18a 100644
--- a/mm/msync.c
+++ b/mm/msync.c
@@ -93,7 +93,7 @@ SYSCALL_DEFINE3(msync, unsigned long, start, size_t, len, int, flags)
 				(vma->vm_flags & VM_SHARED)) {
 			get_file(file);
 			mmap_read_unlock(mm);
-			error = vfs_fsync_range(file, fstart, fend, 1);
+			error = vfs_fsync_request(file, fstart, fend, 1);
 			fput(file);
 			if (error || start >= end)
 				goto out;
