Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089885;
	b=ZwJADgbAdSAx55aPzovKvaKdQxnCFge7xbxWc2M6dr0w8/8h550tatr1kEWHuipBdqxj
	 ezd4tN+bvH9oKsYd+jEzgbw1gVGMGjbwf3Rm/lxkIls5iKs6GmcZFFwq6+QNRPygC9BcF
	 j5ZuhJ+02tNNedIOaDmGYKz3lGEy4d6cxcF94U8JdLVlxV5Xq9mJfeBmiN9s7wJbINiNn
	 wHQLNpNr2Ift5oze1nlPpI5KlPVEa74o161pR2hSVnV8ek8JhGtslISJc0hJFgg+aWla/
	 6nIHqrJAOBIljwbmZvK3abubMU7DO6hMh//JywzZAv/nqOqy4AHycZAIfBABDSH37wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089885;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fHUmnMfdZidbZaFT+va7GKA2FtkHqY9fa/EsPQKeWsQ=;
	b=MgRMjfLGTt3ZABiADiiZsk8ola+g6q3SQPxS2pt9ipeJjKAiJ2soyriqjGMzs2cib6ZS
	 lhcyGgBPLjodfjz2tzS5cqQjBCRgN4OUcf4dyFMBWgrG6ZAXNf3wkCZB740CxCXNxWWlE
	 MpGnsSDGUq0e5iG/xm4hPNJ8lNjswKG/6xzKZAFVsPsAmTL8eVK396OH1/0++0tmYTw+Z
	 pP0gurL9TZtzruC/LR2VUE3XhWgTiHdOU+l0rz78uzUo+L1n8w5uqqEkl0g6cxWy5gvnO
	 SlqR0/tmW6SotxHpfuKzubhmcPWHALOwq2xjbhbS0V6RlBf1ABQHcZpGdeS2ImshNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmZQt98Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC608606A329
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmZQt98Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821851F00936;
	Sat, 12 Dec 2026 15:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089885;
	bh=fHUmnMfdZidbZaFT+va7GKA2FtkHqY9fa/EsPQKeWsQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GmZQt98QT7Yn/e46Q8z4Q2h2+NsIlsTdq2SQCevJQ04D5yn3sx/RvSURV6mMSnBO0
	 Z6/8jPIsYqYgDtmSikFexIGVnTtd9cfQr3Dxx/AiHCEpt0spggBTQox3hXHNguFq9X
	 +MB3mWI9t/b6YIcJvnlpuOjZG7cRSZygicu5cqkbVA6WtZPkz7slX42739W6t5Y2Ju
	 ysfsmlL6XYMTzK00Vic3MBwBOi5tZDJX7JiVnCVhHpkWOd3HcV/yXYL1SKh33L5mKh
	 WFDUQNqzghHVodQ2+lALsWDySGqRWPctUV0QVPIi67WLKlFJoOmU1IKtfhzWhm7neJ
	 odrR716+V13+Q==
Message-ID: <sashiko-outbox-265743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 2/2] block: implement NVMEM provider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-block-as-nvmem-v17-2-ffddcc5eeb74@oss.qualcomm.com>
References: <20261211-block-as-nvmem-v17-0-ffddcc5eeb74@oss.qualcomm.com>
 <20261211-block-as-nvmem-v17-2-ffddcc5eeb74@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 15:38:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] block: blk_nvmem_del() waits on throttled bios before
  blk_throtl_cancel_bios()
- [Medium] block: bdev_del_partition() and bdev_disk_changed() lack
  NVMEM busy checks
--

commit 9ee9d61abafd04ae399d24b49b1f9d9f1e25ca5f
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

block: implement NVMEM provider

This commit adds a read-only NVMEM provider for block devices and partitions
whose device tree node describes an NVMEM layout, serving reads via
bdev_rw_virt() while refusing exclusive opens and partition resizes.

[ ... ]

> diff --git a/block/genhd.c b/block/genhd.c
> index 251a5b07baff9..92f173e4e8813 100644
> --- a/block/genhd.c
> +++ b/block/genhd.c

[ ... ]

> @@ -736,6 +742,7 @@ static void __del_gendisk(struct gendisk *disk)
>  		blk_freeze_acquire_lock(q);
>  	xa_for_each_start(&disk->part_tbl, idx, part, 1)
>  		drop_partition(part);
> +	blk_nvmem_del(disk->part0);
>  	mutex_unlock(&disk->open_mutex);

[Severity: Medium]
Can blk_nvmem_del() and drop_partition() stall disk removal when a concurre=
nt
NVMEM read is throttled by blk-throttle?

nvmem_reg_read() holds nvmem->srcu across blk_nvmem_reg_read(), which submi=
ts
a REQ_OP_READ bio via bdev_rw_virt() without REQ_META or REQ_SWAP.  In
submit_bio_noacct(), blk_throtl_bio() runs before bio_queue_enter() and does
not check GD_DEAD, so a reader in a throttled cgroup can sleep in
submit_bio_wait() while still holding nvmem->srcu:

CPU0 (del_gendisk)                 CPU1 (NVMEM reader)
                                   nvmem_reg_read()
                                     srcu_read_lock(&nvmem->srcu)
                                     blk_nvmem_reg_read()
                                       bdev_rw_virt(..., REQ_OP_READ)
                                         submit_bio_noacct()
                                           blk_throtl_bio()  <-- queued
                                           wait_for_completion()
__del_gendisk()
  lock(&disk->open_mutex)
  __blk_mark_disk_dead(disk)
  drop_partition() / blk_nvmem_del()
    nvmem_unregister()
      synchronize_srcu(&nvmem->srcu)  <-- stalls until throttle expires
  ...
  blk_throtl_cancel_bios(disk)

Because blk_throtl_cancel_bios(disk) runs later in __del_gendisk(),
del_gendisk() stalls holding disk->open_mutex and set->update_nr_hwq_lock f=
or
the full throttle delay.  Cancelling throttled bios before blk_nvmem_del(),
or bypassing blk-throttle for NVMEM reads, would avoid this.

> diff --git a/block/partitions/core.c b/block/partitions/core.c
> index d609c424331b7..167bddb59d629 100644
> --- a/block/partitions/core.c
> +++ b/block/partitions/core.c

[ ... ]

> @@ -520,6 +525,8 @@ int bdev_resize_partition(struct gendisk *disk, int p=
artno, sector_t start,
>  		goto out_unlock;
> =20
>  	ret =3D -EBUSY;
> +	if (bdev_is_nvmem(part))
> +		goto out_unlock;
>  	if (partition_overlaps(disk, start, length, partno))
>  		goto out_unlock;

[Severity: Medium]
Should bdev_del_partition() and bdev_disk_changed() also check for active
NVMEM partitions?

Because blk_nvmem_add() does not open the block device, part->bd_openers and
disk->open_partitions stay 0.  bdev_del_partition() (via BLKPG_DEL_PARTITIO=
N)
and bdev_disk_changed() (via BLKRRPART) only check those counters, so both
proceed to drop_partition() -> blk_nvmem_del() -> nvmem_unregister().

That clears nvmem->ops in nvmem_disconnect(), permanently breaking existing
in-kernel NVMEM consumers with -ENODEV.  For BLKPG_DEL_PARTITION, erasing t=
he
partition from disk->part_tbl also makes bdev_overlaps_nvmem() return false,
bypassing the exclusive-open and resize checks.

Returning -EBUSY from bdev_del_partition() when bdev_is_nvmem(part) is set,
and from bdev_disk_changed() when !invalidate and any partition has bd_nvmem
set, would close both gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-block-as-n=
vmem-v17-0-ffddcc5eeb74@oss.qualcomm.com?part=3D2
