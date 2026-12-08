Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721896;
	b=SAIzgO7FOPvHA/hMeUkf8nBGt54HvS+fSUgEmEqM3liGXg+eWESHSQSynfuTF/xh3Ztu
	 ygrhdMA/swi+sOIVSwMvI9dBWPSyrwMSxiU04nsmXFp4ooW/LkKWm+VYq2sZjTV5tRUWL
	 pXwZQtsv0dvXP2u5oC7fI37qRliIPm9rrR4+dIWvr3pjhT8a7aRTI5q8IkuWX8TIOfZRF
	 ZCOClmbe/eR2pu1Tpqk0mykwIsJqumPEO/5XjqvorV1Y5HU4ENa83yFMIvjNgmAXb1Sr7
	 FdasGU8uGZ2XOhHS4kno83unNpg3JmIIOcFImVhSIsD1at1AuOL1nvFac0pivlMyeHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1/9kuc2rPzr/9DpelIy+CYKZDCkwOKqaA5DhnWfz9nY=;
	b=ebVZiH9lOTjhUZFcIJio08xP1h8dg171aIRdEEeXcowuRxwkla9I6L3TIf+PodoUMyO7
	 kGe0/gkcKH3Y+linemNAhPIH0Yw6i1tJQJwWfyhM86b5ptT6EC/FzYb9yaJ8lXuiHiUWY
	 E6HCG2qoTcfee7WXBHeqN0UFpHKdI5CGeslrfMcLCfo25XIfHTXHHqP0O8dRHLr2NCU9p
	 nQpv5A4rD40WTsRSLL0sP6U5XHzIoEoRDZkaVsNnG6K9cl8DnCH+MYE5lkwANOJ4AIibe
	 1er0Oh9U2afejHViJ/wq3D7yaifLUjjD7fumf89Mfosokm7AVt6Q9SDR90BGgBUKzPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhiSmJg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFF4606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhiSmJg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5241F0092B;
	Tue,  8 Dec 2026 09:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721896;
	bh=1/9kuc2rPzr/9DpelIy+CYKZDCkwOKqaA5DhnWfz9nY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IhiSmJg5RRphptTDFAwPvOWYSeT7BXLUMij1Gxhc1x0u5FenqgrnKz2uit9E0tFNM
	 hZJyhLkVLJeE+9E/Yu7Kp/ngDUrYqSoWXgOAE6goBJ0EvjLczwJfDYa2tpRDhwUEgr
	 bjiHnr7p1UrS9fkUuM/9CP8h9Qtn14plMzuKfER77a9mA5rz3qL862R2bEQFcgIJP7
	 fn3AENeAxzzJffM11puKquAcvCwwdSTr8A+g6M8LbfNxRzCWJgS6dg68pWdXgQKDrE
	 Ocqr983A+4l4cq4H5uNNWfo4grTWEQEVGNe952hG9u0LHSm5z4DdRRNjERSBr1vWsl
	 l3ucLQrJ1274g==
Message-ID: <sashiko-outbox-256074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 2/2] block: implement NVMEM provider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-block-as-nvmem-v15-2-3beab20f0f95@oss.qualcomm.com>
References: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
 <20261207-block-as-nvmem-v15-2-3beab20f0f95@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 09:24:55 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] block: blk_nvmem_reg_read() races with unlocked
  set_init_blocksize()
- [High] block: blk_nvmem_add() leaves fixed-layout cells blocked by
  fw_devlink
- [High] block: ABBA deadlock from unconditional open_mutex lock in
  add_disk_final()
- [Medium] block: blk_nvmem_reg_read() omits inode_lock_shared and
  invalidate_lock
- [Medium] block: bdev_open() misses whole-disk vs. partition NVMEM
  exclusion
- [Medium] block: add_disk_final() races with exclusive opens before
  blk_nvmem_add()
- [Medium] block: race in add_disk_final() allows exclusive open before
  blk_nvmem_add()
--

commit 0f570227216fb2b13ac93db0787b27546a9f49a5
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

block: implement NVMEM provider

This commit adds a read-only NVMEM provider for block devices and partitions
whose device tree node describes an NVMEM layout.  Reads are served from the
block device page cache and exclusive opens of NVMEM-backed block devices
are rejected with -EBUSY.

> diff --git a/block/bdev.c b/block/bdev.c
> index e0a3dbb06837f..4abb6ed5463ba 100644
> --- a/block/bdev.c
> +++ b/block/bdev.c

[ ... ]

> @@ -994,6 +1008,8 @@ int bdev_open(struct block_device *bdev, blk_mode_t =
mode, void *holder,
>  	if (!try_module_get(disk->fops->owner))
>  		goto abort_claiming;
>  	ret =3D -EBUSY;
> +	if (holder && bdev_is_nvmem(bdev))
> +		goto put_module;
>  	if (!bdev_may_open(bdev, mode))
>  		goto put_module;
>  	if (bdev_is_partition(bdev))

[Severity: Medium]
Does checking bdev_is_nvmem(bdev) only on the opened bdev miss mutual
exclusion between a whole disk and its partitions?

Because blk_nvmem_add() never claims bdev via bd_prepare_to_claim(),
disk->part0->bd_holder stays NULL.  When a partition is an NVMEM provider,
an exclusive open on disk->part0 sees bdev_is_nvmem(disk->part0) =3D=3D fal=
se
and succeeds; conversely, when disk->part0 is an NVMEM provider, an
exclusive open on a child partition (existing or added via
BLKPG_ADD_PARTITION) never checks bdev_whole(bdev) and succeeds, letting a
filesystem, md, or dm claim the backing storage.

Checking bdev_whole(bdev) for partitions and checking for active NVMEM
partitions when opening disk->part0 would close both directions.

> diff --git a/block/blk-nvmem.c b/block/blk-nvmem.c
> new file mode 100644
> index 0000000000000..2482726e99710
> --- /dev/null
> +++ b/block/blk-nvmem.c

[ ... ]

> +static int blk_nvmem_reg_read(void *priv, unsigned int from,
> +			      void *val, size_t bytes)
> +{
> +	struct block_device *bdev =3D priv;
> +	struct address_space *mapping =3D bdev->bd_mapping;
> +	loff_t pos =3D from;
> +
> +	/* the device may have shrunk since the NVMEM device was registered */
> +	if (pos + bytes > bdev_nr_bytes(bdev))
> +		return -EIO;
> +
> +	while (bytes) {
> +		struct folio *folio;
> +		size_t offset, len;
> +
> +		folio =3D read_mapping_folio(mapping, pos >> PAGE_SHIFT, NULL);

[Severity: High]
Can read_mapping_folio() here race with set_init_blocksize() on a
non-exclusive open?

Because blk_nvmem_add() does not increment bdev->bd_openers,
blk_nvmem_reg_read() populates and reads bdev->bd_mapping while bd_openers
is 0.  When udev or blkid opens the device non-exclusively,
blkdev_get_whole() or blkdev_get_part() sees bd_openers =3D=3D 0 and calls
set_init_blocksize() without inode_lock, filemap_invalidate_lock, or
kill_bdev():

CPU0                              CPU1
blk_nvmem_reg_read()
  read_mapping_folio(mapping, ...)
    do_read_cache_folio()
      reads mapping->flags /
      sets AS_EIO atomically
                                  bdev_open() (bd_openers =3D=3D 0)
                                    blkdev_get_part()
                                      set_init_blocksize()
                                        i_blkbits =3D ...
                                        mapping->flags =3D ...  <-- data ra=
ce

set_init_blocksize() calls mapping_set_folio_min_order(), which performs a
non-atomic read-modify-write on mapping->flags that can lose atomic flag
updates such as AS_EIO.  If the device size alignment changed while
bd_openers was 0 (for example via bdev_resize_partition()), it also mutates
i_blkbits underneath cached folios without truncating them, which can
trigger WARN_ON(bh->b_size !=3D blocksize) in fs/buffer.c or out-of-bounds
bitmap accesses in fs/iomap/buffered-io.c when ifs_alloc() reuses a smaller
iomap_folio_state.

[Severity: Medium]
Does calling read_mapping_folio() without inode_lock_shared(BD_INODE(bdev))
and filemap_invalidate_lock_shared(mapping) break page-cache invalidation
and block-size changes?

read_cache_folio() expects mapping->invalidate_lock to be held (as
blkdev_read_iter() does).  Racing with non-exclusive invalidating
operations such as blkdev_fallocate() or blk_ioctl_zeroout() lets
blk_nvmem_reg_read() refill stale uptodate folios between
truncate_bdev_range() and the underlying zeroout I/O, leaving the page
cache incoherent.

In addition, if set_blocksize() raises the block size above PAGE_SIZE under
CONFIG_TRANSPARENT_HUGEPAGE while read_mapping_folio() holds a newly
allocated order-0 folio, folio_alloc_buffers() returns NULL and
create_empty_buffers() causes a NULL pointer dereference on bh->b_state.

[ ... ]

> +	/*
> +	 * The block device owns the firmware node but never binds a driver to =
it,
> +	 * so the consumers of the cells would wait for a driver that never sho=
ws up.
> +	 * Flag the node as initialized without one, like the other non-drv pro=
viders.
> +	 */
> +	fwnode_dev_initialized(dev_fwnode(dev), true);

[Severity: High]
Does flagging only dev_fwnode(dev) with FWNODE_FLAG_INITIALIZED leave child
cells under a fixed-layout block device node blocked by fw_devlink?

When the parent controller binds, __fw_devlink_pickup_dangling_consumers()
sets FWNODE_FLAG_NOT_DEVICE on non-bus descendants, including the
fixed-layout block device node and its child cell nodes.  Because
device_add(&bdev->bd_device) already sets dev->fwnode->dev to
&bdev->bd_device (which has no bus and stays in DL_DEV_NO_DRIVER),
nvmem_layout_create_device() cannot claim fwnode->dev when reusing that
node.

When a consumer referencing a child cell is added,
fw_devlink_create_devlink() resolves sup_dev to &bdev->bd_device via
fwnode_get_next_parent_dev(), bypassing fwnode_ancestor_init_without_drv():

drivers/base/core.c:fw_devlink_create_devlink() {
	if (fwnode_test_flag(sup_handle, FWNODE_FLAG_NOT_DEVICE))
		sup_dev =3D fwnode_get_next_parent_dev(sup_handle);
	...
	if (sup_dev) {
		if (sup_dev->links.status =3D=3D DL_DEV_NO_DRIVER &&
		    fwnode_test_flag(sup_handle, FWNODE_FLAG_INITIALIZED)) {

Because sup_handle is the child cell node rather than sup_dev->fwnode,
FWNODE_FLAG_INITIALIZED is false and a DL_STATE_DORMANT device link to
&bdev->bd_device is created.  Consumers then stall until
deferred_probe_timeout expires, or fail to probe permanently if added after
fw_devlink_drivers_done() or when deferred_probe_timeout is 0.

> +	nvmem =3D nvmem_register(&config);
> +	if (IS_ERR(nvmem)) {
> +		dev_err(dev, "Failed to register NVMEM device (%pe)\n", nvmem);
> +		fwnode_dev_initialized(dev_fwnode(dev), false);
> +		return;
> +	}
> +
> +	bdev->bd_nvmem =3D nvmem;
> +}

[Severity: Medium]
Can blk_nvmem_add() register an NVMEM provider on a disk that already has
an exclusive holder?

In add_disk_final(), bdev_add() and disk_uevent(disk, KOBJ_ADD) run before
disk->open_mutex is acquired.  If an exclusive opener claims disk->part0 in
that window, blk_nvmem_add() does not check bdev->bd_holder or
bdev->bd_holders and still sets bdev->bd_nvmem on the exclusively claimed
disk, allowing that holder to call BLKBSZSET (set_blocksize()) concurrently
with blk_nvmem_reg_read().

> diff --git a/block/genhd.c b/block/genhd.c
> index 69204d44adae1..510fa2272d2ec 100644
> --- a/block/genhd.c
> +++ b/block/genhd.c
> @@ -417,6 +417,10 @@ static void add_disk_final(struct gendisk *disk)
>  		 */
>  		dev_set_uevent_suppress(ddev, 0);
>  		disk_uevent(disk, KOBJ_ADD);
> +
> +		mutex_lock(&disk->open_mutex);
> +		blk_nvmem_add(disk->part0);
> +		mutex_unlock(&disk->open_mutex);
>  	}
> =20
>  	blk_apply_bdi_limits(disk->bdi, &disk->queue->limits);

[Severity: Medium]
Does calling blk_nvmem_add(disk->part0) after bdev_add() and
disk_uevent(disk, KOBJ_ADD) allow an exclusive opener to slip in before
bd_nvmem is set?

CPU0                              CPU1
add_disk_final()
  bdev_add(disk->part0, ...)
  disk_uevent(disk, KOBJ_ADD)
                                  bdev_open(disk->part0, holder)
                                    mutex_lock(&disk->open_mutex)
                                    bdev_is_nvmem() =3D=3D false
                                    bd_finish_claiming()
                                    mutex_unlock(&disk->open_mutex)
  mutex_lock(&disk->open_mutex)
  blk_nvmem_add(disk->part0)
    bdev->bd_nvmem =3D nvmem  <-- exclusive holder already active
  mutex_unlock(&disk->open_mutex)

Unlike add_partition(), which holds disk->open_mutex across bdev_add() and
blk_nvmem_add(), add_disk_final() announces disk->part0 while bd_nvmem is
still NULL.  An exclusive opener winning this race defeats whole-disk
NVMEM exclusivity, can invoke set_blocksize() concurrently with unlocked
reads in blk_nvmem_reg_read(), and causes subsequent nested exclusive opens
by the same holder to fail with -EBUSY.

[Severity: High]
Does unconditionally acquiring disk->open_mutex here introduce an ABBA
deadlock for drivers that hold a driver lock across device_add_disk()?

Previously, add_disk_final() only acquired disk->open_mutex inside
disk_scan_partitions(), which disks with GENHD_FL_NO_PART or
GD_SUPPRESS_PART_SCAN skip.  Now disk->open_mutex is always taken after
bdev_add() and disk_uevent(disk, KOBJ_ADD), even when CONFIG_BLK_NVMEM is
disabled and blk_nvmem_add() is an empty stub.

In drivers/s390/block/dcssblk.c, dcssblk_add_store() holds
dcssblk_devices_sem across device_add_disk() on a GENHD_FL_NO_PART disk,
while dcssblk_release() acquires dcssblk_devices_sem under disk->open_mutex
when udev or blkid closes the device:

CPU0                              CPU1
----                              ----
lock(&dcssblk_devices_sem)
                                  lock(&disk->open_mutex)
lock(&disk->open_mutex)
                                  lock(&dcssblk_devices_sem)

 *** DEADLOCK ***

CPU0: dcssblk_add_store() -> device_add_disk() -> add_disk_final()
CPU1: bdev_release() -> blkdev_put_whole() -> dcssblk_release()

Similarly, ublk_ctrl_start_dev() holds ub->mutex across add_disk() with
GD_SUPPRESS_PART_SCAN set to avoid blocking on I/O under ub->mutex, which
can now stall behind bdev_release() -> sync_blockdev() holding
disk->open_mutex.  Only taking disk->open_mutex when CONFIG_BLK_NVMEM is
enabled and dev_of_node() is present would avoid locking unrelated disks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-block-as-n=
vmem-v15-0-3beab20f0f95@oss.qualcomm.com?part=3D2
