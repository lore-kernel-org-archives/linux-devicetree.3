Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410588;
	b=DK+Lp6vaRh29qxewL68ctSk4Khm8QyuWhkz6l5EN6Iv0s9LGVnLFldaSlkXLsGgr25WA
	 bVB3VcifiMFsnb78kvl5+af7MVfXT2BPnAEZnar7vs2/jtk5U16CDD9Rhuh8GEqopGhBR
	 exsyCrxBiz+Bo55Lh7xFDTuk1KhoMKBigopVWZFggO/fdwMzBF6ytbGXYhcH6y99iypjJ
	 YW/hiVI6oht9F5LW/YQYCG7RtEwlmGzFe+61NdUYVHJHdxvxoQ4oV79TGybLYX2oUr61D
	 r0cjLbq2cJ9+zTt4+oPbPikQKveWDMLmqcemZ45kY5coCISlnIwWrkLDR/qbf3gvzJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IYFkZ8Z2+o5MedegGs0CvRmdPckUITTkjJM+bkXDaqY=;
	b=rS9s8bQiE6pwTSDrigS7DkKNo7V4yqEWT/06/nJ5xx6NtmIrvHuoIjsxfBj5Oz1yTVkL
	 zHdEwedAvmw+exmOQK5ZFbGn7g5aGerBzqrKFBF1XT8Lm8AKm4xLiHtvj9oRRPOW2nKl/
	 whLtBLfxtJNmQGIQKF8PXMRTbOMELMHNg2gSz2xSK8lVqMyFlick9M6/lL95vV4OotS4t
	 M11nLlVpQaKq0Pe3E+5XKQtKNP6QHo1rVvApCQ1BrJ0GvPoZeSN/QOyVOSwPK1TVLscAF
	 CqSvrLixab2t59XSKfkJuvely7WDcNeGtIIUjFfVQRhZQ8jcKUP0yfDuSQk27alKKPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d6edTRa/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A79606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6edTRa/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B20681F00936;
	Wed, 16 Dec 2026 08:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410587;
	bh=IYFkZ8Z2+o5MedegGs0CvRmdPckUITTkjJM+bkXDaqY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d6edTRa/AHVkzDDNDCOOTI3LVeUQg6um7ZXtyBcP8fdhXHpJYTUXyhfPXeUWfSNXT
	 8WYICuiRQsUHAFW75nj23a0Hb+S00ULQNDjt767Z320PrzuzgE121pWpDUZMB+9Vce
	 JSdK8k22Yg3jfbLudxIivcYKm4dU4ogFMTlcVHtDNDnpngLc05neooChLVWwj+Vs4P
	 ZTSsnf8punU3OtoRXfjITTjEUjE77PugGRPCWHZKcUfgCi9zxsW1Qps3DFW+cjCoPv
	 E1UVCPHXEHoE28l0XxlCIO5cgO34McHoT3BLxLxO+2pDzVl3c0aAyGlquoMNbZ+b1p
	 1mFWIw9kB+HDg==
Message-ID: <sashiko-outbox-272544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/13] accel: rocket: Keep the IOMMU domain attached
 across jobs
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-11-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-11-midgy971@gmail.com>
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
Date: Wed, 16 Dec 2026 08:43:07 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] accel/rocket: rocket_core_fini() detaches IOMMU with active DMA
  and IRQ
- [Medium] accel/rocket: IOMMU detach and VM put race with
  rk_iommu_resume()
- [Medium] accel/rocket: rocket_reset() races hardware reset with
  autosuspend
- [Medium] accel/rocket: rocket_job_run() triggers 3 rk_iommu handshakes
  on VM switch
- [Medium] accel/rocket: kept IOMMU domain adds IRQ-off per-page TLB
  zaps on BO ops
- [Low] accel/rocket: core->attached_vm pins closed clients' IOMMU page
  tables
- [Low] accel/rocket: duplicated attached_vm detach block and repeated
  comment
--

commit 551c5515d5e4a1bf6c2af69f5369e2ded6a9d3be
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep the IOMMU domain attached across jobs

This commit caches the attached rocket_vm on each core and keeps its IOMMU
domain attached across jobs, holding a kref on the VM and detaching only on
VM switch, timeout reset, or core teardown.

> diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/ro=
cket_core.c
> index 1d96db868c6e6..229f13d29136f 100644
> --- a/drivers/accel/rocket/rocket_core.c
> +++ b/drivers/accel/rocket/rocket_core.c

[ ... ]

> @@ -102,9 +103,20 @@ void rocket_core_fini(struct rocket_core *core)
>  {
>  	pm_runtime_dont_use_autosuspend(core->dev);
>  	pm_runtime_disable(core->dev);
> +
> +	/*
> +	 * Stop the scheduler before tearing down the IOMMU so an in-flight
> +	 * job can no longer touch the (about to be detached) domain.
> +	 */
> +	rocket_job_fini(core);
> +
> +	if (core->attached_vm) {
> +		iommu_detach_group(NULL, core->iommu_group);
> +		rocket_vm_put(core->attached_vm);
> +		core->attached_vm =3D NULL;
> +	}
>  	iommu_group_put(core->iommu_group);
>  	core->iommu_group =3D NULL;
> -	rocket_job_fini(core);
>  }

[Severity: High]
Can rocket_core_fini() detach the IOMMU while the NPU is still running DMA
and core->irq is still active?

rocket_job_fini() only calls drm_sched_fini() and stops core->reset.work;
it does not reset an already-running hardware job, clear
core->in_flight_job, or disable and synchronize core->irq (which is
devm-managed and stays armed until after rocket_remove() returns).

On sysfs unbind with a job in flight, iommu_detach_group() enters
rk_iommu_disable(), clearing RK_MMU_DTE_ADDR and disabling paging while
the NPU AXI master is active.  rocket_job_handle_irq() can also still fire
to submit later tasks of a multi-task job with paging disabled, signal
done_fence after drm_sched_fini(), and call pm_runtime_put_autosuspend()
after pm_runtime_disable().

[Severity: Medium]
Can iommu_detach_group() and rocket_vm_put() here (and in rocket_reset()
when put_job_ref is false) race with rk_iommu_resume() and trigger a
use-after-free or out-of-bounds read on rk_domain?

Because the domain now remains attached while idle, iommu->dev can enter
rk_iommu_resume() concurrently without holding group->mutex:

CPU0                               CPU1
rocket_core_fini()                 rk_iommu_resume() /* RPM_RESUMING */
  iommu_detach_group(...)            iommu->domain !=3D &rk_identity_domain
    rk_iommu_identity_attach()       rk_iommu_enable()
      WRITE_ONCE(iommu->domain,        rk_domain =3D to_rk_domain(domain)
                 identity_domain)
      pm_runtime_get_if_in_use()
        -> 0 (no wait)
  rocket_vm_put(attached_vm)
    rk_iommu_domain_free()
                                       read rk_domain->dt_dma
                                         <-- use-after-free

If rk_iommu_enable() reads iommu->domain after the WRITE_ONCE,
to_rk_domain() applies container_of() to rk_identity_domain instead,
causing an out-of-bounds read.  Holding a runtime PM reference across the
detach would synchronize with rk_iommu_resume().

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 9bc66dbdc36e0..41c4065c4f72e 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -349,9 +350,26 @@ static struct dma_fence *rocket_job_run(struct drm_s=
ched_job *sched_job)
>  	if (ret < 0)
>  		goto err_put_fences;
> =20
> -	ret =3D iommu_attach_group(job->vm->domain, core->iommu_group);
> -	if (ret < 0)
> -		goto err_put_pm;
> +	/*
> +	 * Keep the domain attached across jobs; re-attach only on change,
> +	 * to avoid the rk_iommu stall handshake on every job.  Hold a VM
> +	 * reference while attached so fd close cannot free the domain
> +	 * underneath us.
> +	 */
> +	if (core->attached_vm !=3D job->vm) {
> +		if (core->attached_vm) {
> +			iommu_detach_group(NULL, core->iommu_group);
> +			rocket_vm_put(core->attached_vm);
> +			core->attached_vm =3D NULL;
> +		}
> +
> +		ret =3D iommu_attach_group(job->vm->domain, core->iommu_group);
> +		if (ret < 0)
> +			goto err_put_pm;
> +
> +		rocket_vm_hold(job->vm);
> +		core->attached_vm =3D job->vm;
> +	}

[Severity: Medium]
Does calling pm_runtime_resume_and_get() before checking
core->attached_vm !=3D job->vm cause three rk_iommu handshakes on a VM
switch after autosuspend?

When the core autosuspends with VM A still attached and a job for VM B
arrives, pm_runtime_resume_and_get(core->dev) wakes the linked rk_iommu
and runs rk_iommu_enable() for stale VM A, iommu_detach_group() then runs
rk_iommu_disable() for VM A, and iommu_attach_group() runs
rk_iommu_enable() for VM B.  Before this patch, the same wakeup ran only
one handshake.

[Severity: Low]
Does holding a kref on core->attached_vm without detaching on runtime
suspend pin closed clients' IOMMU page tables indefinitely?

rk_iommu only frees L2 page tables in rk_iommu_domain_free().  After a
client closes its fd and the core autosuspends, rk_iommu_suspend() has
already disabled the MMU, yet core->attached_vm keeps up to 4 MiB of page
tables per core pinned until another client runs on that core.  Detaching
in rocket_device_runtime_suspend() would release those tables and also
avoid programming a stale VM on the next resume.

> @@ -388,7 +406,6 @@ static void rocket_job_handle_irq(struct rocket_core =
*core)
>  				return;
>  			}
> =20
> -			iommu_detach_group(NULL, core->iommu_group);
>  			dma_fence_signal(core->in_flight_job->done_fence);
>  			pm_runtime_put_autosuspend(core->dev);
>  			core->in_flight_job =3D NULL;

[Severity: Medium]
Does leaving the domain attached across idle and the 50 ms autosuspend
window turn GEM BO map and unmap into IRQ-disabled per-page MMIO TLB
shootdowns?

Previously, detaching here emptied rk_domain->iommus between jobs so
rocket_gem_bo_free() and rocket_ioctl_create_bo() skipped hardware TLB
zaps.  Now rk_iommu_zap_iova() sees pm_runtime_get_if_in_use() > 0 on
every attached active core and runs rk_iommu_zap_lines() with local IRQs
disabled under rk_domain->iommus_lock, issuing one RK_MMU_ZAP_ONE_LINE
MMIO write per 4 KiB page per MMU bank (1,024 writes per 4 MiB chunk per
bank) on unmap, and toggling clocks per scatterlist segment on map.

> @@ -434,7 +451,15 @@ rocket_reset(struct rocket_core *core, struct drm_sc=
hed_job *bad)
>  	 */
>  	rocket_core_reset(core);
> =20
> -	iommu_detach_group(NULL, core->iommu_group);
> +	/*
> +	 * The reset wipes the IOMMU page-table base, so drop the attached
> +	 * domain to force the next job to re-attach and reprogram it.
> +	 */
> +	if (core->attached_vm) {
> +		iommu_detach_group(NULL, core->iommu_group);
> +		rocket_vm_put(core->attached_vm);
> +		core->attached_vm =3D NULL;
> +	}
> =20
>  	if (put_job_ref)
>  		pm_runtime_put_autosuspend(core->dev);

[Severity: Medium]
Can rocket_core_reset() race with runtime autosuspend and
rk_iommu_suspend() when put_job_ref is false?

If the timed-out job completes in rocket_job_handle_irq() before
synchronize_irq(), it drops its runtime PM reference while leaving
core->attached_vm attached, so rocket_reset() runs with no runtime PM
reference held:

CPU0                               CPU1
rocket_reset()
  drm_sched_stop(&core->sched, bad)
  synchronize_irq(core->irq)
  put_job_ref =3D false (job finished)
  rocket_core_reset(core)          rocket_device_runtime_suspend()
    assert srst_a / srst_h           clk_bulk_disable_unprepare(...)
                                   rk_iommu_suspend()
                                     rk_iommu_disable(iommu)
                                       <-- MMIO stall during reset

Because iommu->domain is no longer &rk_identity_domain, rk_iommu_suspend()
now runs rk_iommu_disable() MMIO stall sequences while srst_a and srst_h
are being asserted and clocks are being disabled.

[Severity: Low]
The five-line if (core->attached_vm) detach, put, and NULL sequence is
duplicated in rocket_core_fini(), rocket_job_run(), and rocket_reset(),
and the new comment above if (core->attached_vm) repeats the second
sentence of the comment right above rocket_core_reset().  Could this
sequence be extracted into a shared helper?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D9
