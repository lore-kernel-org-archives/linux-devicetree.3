Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399247;
	b=DirgTDFP526kzSUm4jUdxQxtKwiZMZK0Hk3Wk7OElMGkh9EG8yxBNjnC6/nTnORnv4UP
	 uXwXCxJOGArnULQCNDHB7FEUkj86LShjvEQlQQGOknbykXyCiYofuookQ0pkiE0oAe2xm
	 FVQyaKqXm3w5ZWEDBaKiAV2p9klj/bAulL5Q3sRwawbmK3Fyue5+x7vxG9MEZxk75/8M+
	 6GG/1lU41FYxxAZF1Hq8GSRYT3pdo0jWv0KLk+MmrdnS0/M9WZtm7epBjatlcbVHJ54Ek
	 tdd9ShmidNruUApR981t5PNjXH90/uU77acSdQIcwVw9T99tc4i3t4W68guXN3LH/sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bvwBL9kq76Cf1CUluWeMU6BVUtLh74xo+NuFjiFMW68=;
	b=icnbs9x5ZsMOdQJDsvkVRTuX2Gn1iaiD1i8COTsq6nsf68/gpufg2YgxnoA3nbZzVtAx
	 2lu0qTbz1SOvjrBLW7svq1Phi1KyEtylCYwK6jZ0txqBkl/ucBgHe5yyCedr0IzmXT13e
	 ULZqqOSCUkYQGklVwgES6qlPjhJG8b84Cfn56ZBPWukX1UarkGddlRGPzFRIbPjXOE1/F
	 X7Vs5fYlc8FWtG3Y24tENDkJU9MUEQ5FBhX1EtUUKj5UxDHicq5T6IV7kYeyg1j7LQWRU
	 R+VOQlVm5MLUGiGaZrr6BBk+zTkO63pweDJA5hmrYtFwC4UQTBMqrvBmhZM2a3dGOow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FB76B/LC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9634606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB76B/LC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E3581F01566;
	Wed, 16 Dec 2026 05:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399247;
	bh=bvwBL9kq76Cf1CUluWeMU6BVUtLh74xo+NuFjiFMW68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FB76B/LCAdkO/mnLqHebpjbRfGQRpWOzvt+P0xprSz/6vH8wQbDEMuhV2hn1d4pmW
	 USN11eGLzD2BG+Gzo+edwiMxPBHZzrxJ5KNKGZerccSJnzLRHNw/C8rYEUoWhmGBYg
	 TxT91WsMSGZ6zWi6TjfKz8plM1/DiVrWm0MNt1tgJ6uEntGYBSKEQ4MbEnFKitG7xr
	 zr/cEKQ1eOjd6GKSNxSPWHU7q3w2bJ68f4oAI/fE1OKy3Gk1yd/CkT4uHLgZ1SfqhR
	 4UO33fJnUigb/2/aU1Q92QpxyoRVUiqvaPNKn4QaPhRzCxgPm03D9mYZtlOcUeFYPN
	 kwERBkKYkTetg==
Message-ID: <sashiko-outbox-272172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v26 3/8] coresight: tmc: add a function to switch the
 ETR to a free etr_buf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-3-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
 <20261216-enable-byte-cntr-for-ctcu-v26-3-56c63b2edb47@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 05:34:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] coresight: tmc: full-buffer DMA sync held under
  raw_spin_lock_irqsave on switch
- [Medium] coresight: tmc: missing dma_sync_single_for_device() on ETR
  buffer switch
- [Low] coresight: tmc: data race on drvdata->sysfs_buf in
  tmc_etr_get_sysfs_buffer()
--

commit f33d25b76ce8ff586dbffb6cdb97b0b3c97958a7
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: tmc: add a function to switch the ETR to a free etr_buf

This commit adds tmc_etr_switch_buf_node() to stop the ETR, swap
drvdata->sysfs_buf and drvdata->etr_buf to a free node in etr_buf_list,
and restart the ETR under drvdata->spinlock.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index c32cec14477d7..d9073d3890a28 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
> @@ -1224,6 +1224,76 @@ static void __tmc_etr_disable_hw(struct tmc_drvdat=
a *drvdata)

[ ... ]

> +struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
> +{
> +	struct etr_buf_node *nd, *curr_node =3D NULL, *picked_node =3D NULL;
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&drvdata->spinlock, flags);

[ ... ]

> +	__tmc_etr_disable_hw(drvdata);

[Severity: Medium]
Should the DMA cache sync run outside drvdata->spinlock and after
restarting the ETR?

__tmc_etr_disable_hw() calls tmc_etr_sync_sysfs_buf() ->
tmc_sync_etr_buf() -> etr_buf->ops->sync() before returning.  On
non-coherent platforms with multi-MB buffers, that runs
dma_sync_single_for_cpu() over up to etr_buf->size bytes (plus two
O(nr_pages) scans in tmc_pages_get_offset() in ETR-SG mode) while
drvdata->spinlock is held with hard IRQs disabled, including on
PREEMPT_RT.

Because this also runs before __tmc_etr_enable_hw(), the ETR stays
stopped for the full cache invalidation on every buffer switch, widening
the trace blackout window.  Capturing TMC_RRP, TMC_RWP, and TMC_STS
before switching to picked_node and running etr_buf->ops->sync() on
curr_node->sysfs_buf after __tmc_etr_enable_hw() and
raw_spin_unlock_irqrestore() would avoid both.

> +
> +	/* The switched out buffer is free again once it has been read */
> +	curr_node->free =3D true;
> +	curr_node->pos =3D 0;
> +	curr_node->reading =3D true;
> +	picked_node->free =3D false;
> +	drvdata->sysfs_buf =3D picked_node->sysfs_buf;
> +	drvdata->etr_buf =3D picked_node->sysfs_buf;

[Severity: Low]
Does updating drvdata->sysfs_buf here while in CS_MODE_SYSFS introduce a
data race with tmc_etr_get_sysfs_buffer()?

When a second CoreSight source enables the same active ETR sink in sysfs
mode, tmc_etr_get_sysfs_buffer() sees CS_MODE_SYSFS under
drvdata->spinlock, jumps to out, unlocks, and then reads
drvdata->sysfs_buf unlocked:

CPU0                               CPU1
tmc_etr_get_sysfs_buffer()         tmc_etr_switch_buf_node()
  raw_spin_lock_irqsave(...)
  CS_MODE_SYSFS -> goto out
  raw_spin_unlock_irqrestore(...)
                                     raw_spin_lock_irqsave(...)
                                     drvdata->sysfs_buf =3D ...
  return drvdata->sysfs_buf;  <-- data race

Snapshotting sysfs_buf =3D drvdata->sysfs_buf under drvdata->spinlock in
tmc_etr_get_sysfs_buffer() and returning that local variable would close
the race.

> +
> +	if (__tmc_etr_enable_hw(drvdata)) {

[Severity: Medium]
Does picked_node->sysfs_buf need a dma_sync_single_for_device() before
restarting the ETR?

Flat buffers from tmc_etr_alloc_flat_buf() are allocated with
dma_alloc_noncoherent(..., DMA_FROM_DEVICE), which zeroes the memory on
the CPU without syncing it for the device.  On reuse,
tmc_etr_sync_sysfs_buf() also transfers ownership to the CPU and writes
a 16-byte barrier packet into the buffer via
tmc_etr_buf_insert_barrier_packet() whenever etr_buf->full is set.

On non-coherent arm64 platforms, those dirty CPU cache lines are only
cleaned by dma_sync_single_for_device().  Without it, dirty lines can
evict to DRAM while the ETR is actively writing and silently corrupt the
captured trace data, as well as violate DMA API ownership rules.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-enable-byt=
e-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com?part=3D3
