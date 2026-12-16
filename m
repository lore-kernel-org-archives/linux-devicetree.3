Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415663;
	b=uJw4OhGDtliAFvWrrMa0c76H7Fhe051ETnNdS5H0pSV+Fk2Iywgsd/Np7WyWCt88eobG
	 a/ROaE/eBAVUwD0z64GEc78EK5AOiu57byfsXBG73ipcL07i5XIdnZPXAVDfctHF0V1Dw
	 yt3Z52yNvdVxPetT2it2xQrYRMBHugJqnfTw+aplE/LBXCDhYQ+vvdNywJrHsL0DEGGCk
	 5yVdPHecPoiuM/SMVOiEq7IR7hdWqAmxbGTcXZw/B53C7tURW1qANIqqcsK73oUCHZ98d
	 jwSmgTyuKHrxAeNAAzI5x4BwEBDjGk6BaIn3d1JhSEyzBmUjqNOJKCmXvXzhjsC7NBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=krhVtdBt53KXR3KxySg6kBnoJzfQSiItgPETphq+mzw=;
	b=E/yDljZLuFJHOZgY4h6vTB/jsrDkCeIpqZ4GHjNQ1gQb2UhwsFCYjepcYN4xymwFeOp2
	 RH+7Dx+33XqpuNaNxx8gZ5kYc/amzxZuMMhbTIRjhUxWHD99/NbjcJbd0ls6/mmdsWpxs
	 wg3KOVzFRX5iYmz6123ZdllfdPcGw6bsONj35fPXF8zWfV1f72Ua7O3Zu8sLdsggUh7YP
	 u7IxSOt+xPedCOKUIrngboJm/4QiFjEtT17v4VHmurc6w2ythSaHFNRqr6dsvINAGx7r1
	 wQzXe9YMwij1J0m/JEkdIOO++QWyIHWXNLP/D8KaaLjIfia8wp6S+bF2hV2geqfVkjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jq4onYQV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC1C606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jq4onYQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A861F00936;
	Wed, 16 Dec 2026 10:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415663;
	bh=krhVtdBt53KXR3KxySg6kBnoJzfQSiItgPETphq+mzw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jq4onYQVcdEyI4G0rNbFl+pD91qIMzySvMEPacRLqyapE6BNwCf6SA+ogKyD8e7B6
	 CexL8K/Ti4Z5QXE6tg6tZ6+Zj/w3u8kHbxGbH9cd4I/rUc8eGFBujrz9UVGZ42/PiR
	 BE8/yri/b52tMXpIDOnKbnrM+Is9tO5zjqc9e8o6bbwtTLrWqflCdEltqrJvPMl1SN
	 CtWp5reLCCNuuHSOS7HZ0BvlmcdsW/V8UBUjlqI8Y/cqD97IjAJQgU98Fr15/GADFJ
	 8iojzgX5FViDVS0zdW0qfzADYYpe7Mvfy8dOLBeYuAqND0x5nOpifMu3NW4OznZTsM
	 hM6R/PtIeJ82w==
Message-ID: <sashiko-outbox-272696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the
 IOMMU on timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216095343.2504526-9-midgy971@gmail.com>
References: <20261216095343.2504526-9-midgy971@gmail.com>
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
Date: Wed, 16 Dec 2026 10:07:42 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] accel/rocket: TOCTOU race and UAPI -EAGAIN in
  rocket_ioctl_create_bo()
- [Medium] accel/rocket: unsynchronized iommu_unmap() races with
  rocket_core_reset()
- [Medium] accel/rocket: BO alloc and DMA-map thrashing on -EAGAIN retry
  in create_bo
- [Medium] accel/rocket: rocket_reset() resets core if
  pm_runtime_get_if_active() fails
- [Medium] accel/rocket: shared IOMMU/NPU IRQ stays unmasked during
  rocket_core_reset()
--

commit b549a7429cb9362cbac313efa6d61eeb309937f4
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Reset the NPU before detaching the IOMMU on timeout

This commit reorders rocket_reset() to assert the NPU core reset before
detaching the IOMMU group, adds a runtime PM guard around
rocket_core_reset(), and makes rocket_ioctl_create_bo() return -EAGAIN
while a core reset is pending.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 8f802df3e0f14..7ce991771fc2e 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> @@ -94,6 +96,18 @@ int rocket_ioctl_create_bo(struct drm_device *dev, voi=
d *data, struct drm_file *
>  	if (ret)
>  		goto err;
> =20
> +	/*
> +	 * Don't program the IOMMU while a reset is pending on any core:
> +	 * rocket_core_reset() asserts the AHB/AXI lines and concurrent IOMMU
> +	 * MMIO can be lost.  Fail with -EAGAIN so userspace retries.
> +	 */
> +	for (i =3D 0; i < rdev->num_cores; i++) {
> +		if (atomic_read(&rdev->cores[i].reset.pending)) {
> +			ret =3D -EAGAIN;
> +			goto err_remove_node;
> +		}
> +	}
> +
>  	ret =3D iommu_map_sgtable(vm->domain,
>  				rkt_obj->mm.start,
>  				shmem_obj->sgt,

[Severity: Medium]
Can iommu_map_sgtable() still race with rocket_core_reset() across this
unlocked reset.pending check?

Because rocket_reset() now asserts the core reset while the IOMMU is still
attached to rk_domain->iommus and runtime-PM active, a concurrent BO
creation can pass the loop and issue IOMMU MMIO while srst_a/srst_h are
asserted:

CPU0                              CPU1
rocket_ioctl_create_bo()
  atomic_read(reset.pending) =3D=3D 0
                                  rocket_job_timedout()
                                    atomic_set(&core->reset.pending, 1)
                                    rocket_reset()
                                      rocket_core_reset(core)
                                        reset_control_bulk_assert(...)
  iommu_map_sgtable(vm->domain, ...)
    rk_iommu_map_iova()
      rk_iommu_zap_iova()
        rk_iommu_zap_lines()      <-- MMIO while reset is asserted

Returning -EAGAIN from DRM_IOCTL_ROCKET_CREATE_BO also exposes a new
undocumented error in the UAPI that breaks callers without a retry loop
and fails allocations for unrelated clients on other cores.  Serializing
rocket_core_reset() against IOMMU map/unmap in-kernel (for example with an
rw_semaphore) would close the race without changing the UAPI.

[Severity: Medium]
Does checking reset.pending here cause repeated full BO allocation and
DMA-map teardown on every -EAGAIN retry?

By this point rocket_ioctl_create_bo() has already run
drm_gem_shmem_create(), drm_gem_shmem_get_pages_sgt() (allocating backing
pages and calling dma_map_sgtable()), and drm_mm_insert_node_generic().
Userspace wrappers such as libdrm's drmIoctl() retry immediately on
-EAGAIN, so every client on the device will thrash page allocation and
DMA mapping in a tight loop until rocket_reset() completes.  Checking
before allocation, or blocking on an in-kernel reset lock around
iommu_map_sgtable(), would avoid this.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 454d465a39e37..288bd6452fd2f 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -424,13 +424,22 @@ rocket_reset(struct rocket_core *core, struct drm_s=
ched_job *bad)
>  	scoped_guard(mutex, &core->job_lock) {
>  		put_job_ref =3D core->in_flight_job;
> =20
> -		iommu_detach_group(NULL, core->iommu_group);
> -
>  		core->in_flight_job =3D NULL;
>  	}
> =20
> -	/* Proceed with reset now. */
> +	/*
> +	 * Reset first: a wedged AXI master would make the IOMMU detach stall
> +	 * time out.  Hold a runtime PM reference while asserting the reset
> +	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
> +	 * also wipes the page-table base, so the domain is detached below to
> +	 * force re-attach.
> +	 */
> +	pm_active =3D pm_runtime_get_if_active(core->dev) > 0;
>  	rocket_core_reset(core);
> +	if (pm_active)
> +		pm_runtime_put_autosuspend(core->dev);
> +
> +	iommu_detach_group(NULL, core->iommu_group);
> =20
>  	if (put_job_ref)
>  		pm_runtime_put_autosuspend(core->dev);

[Severity: Medium]
Should rocket_core_reset() run unconditionally when
pm_runtime_get_if_active() returns 0?

If the timed-out job completed in rocket_job_handle_irq() before
job_lock is acquired, put_job_ref is false and autosuspend can already be
in RPM_SUSPENDING or RPM_SUSPENDED.  pm_runtime_get_if_active() returns 0
immediately without waiting for an in-progress suspend or resuming the
device:

CPU0                              CPU1
rocket_reset()                    rpm_suspend()
                                    rocket_device_runtime_suspend()
                                      clk_bulk_disable_unprepare(...)
  pm_runtime_get_if_active() =3D=3D 0
  rocket_core_reset(core)
    reset_control_bulk_assert(...)
                                    rockchip_pd_power(pd, false)
                                      rockchip_pmu_set_idle_request(...)
                                        <-- concurrent reset & PD idle

Asserting srst_a/srst_h while clocks are gated or while the power domain
runs its NIU idle handshake can fail the handshake or leave the reset
incomplete.  When pm_active is true and put_job_ref is false, the PM
reference is also dropped before iommu_detach_group().  Holding a
pm_runtime_resume_and_get() reference across both reset and detach (or
skipping reset when suspended after synchronizing with runtime PM) would
avoid this.

[Severity: Medium]
Does moving rocket_core_reset() ahead of iommu_detach_group() leave
concurrent iommu_unmap() calls racing with the reset?

Previously, iommu_detach_group() removed the core's IOMMU from
rk_domain->iommus before srst_a/srst_h were asserted.  Now the IOMMU
stays attached and runtime-active during rocket_core_reset(), while
neither rocket_gem_bo_free() nor the err_unmap path in
rocket_ioctl_create_bo() synchronizes with the reset.  Closing a BO
handle on the same VM during recovery can call iommu_unmap() ->
rk_iommu_zap_iova() -> rk_iommu_zap_lines(), issuing MMIO while the reset
lines are asserted; since rocket_gem_bo_free() is void, it cannot return
-EAGAIN.

[Severity: Medium]
Can the shared IOMMU/NPU interrupt fire during rocket_core_reset() now
that iommu_detach_group() runs afterward?

Before this change, iommu_detach_group() -> rk_iommu_disable() cleared
RK_MMU_INT_MASK under iommu->lock before resetting the core.  Now only
the NPU PC interrupts are masked before synchronize_irq(), leaving
RK_MMU_INT_MASK and the shared core->irq line enabled while both
core->dev and iommu->dev remain runtime-active:

CPU0                              CPU1 (<hardirq>)
rocket_reset()
  rocket_core_reset(core)
    reset_control_bulk_assert(...)
                                  rk_iommu_irq()
                                    rk_iommu_read(RK_MMU_INT_STATUS)
                                      <-- IOMMU MMIO during reset
                                  rocket_job_irq_handler()
                                    rocket_pc_readl(INTERRUPT_RAW_STATUS)
                                      <-- NPU PC MMIO during reset

An IOMMU fault or bus error from the wedged AXI master arriving after
synchronize_irq() can invoke both shared handlers on another CPU while
srst_a/srst_h are asserted, dropping IOMMU command writes or reading
bogus PC status.  Disabling core->irq across rocket_core_reset() would
prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095343.2504=
526-1-midgy971@gmail.com?part=3D8
