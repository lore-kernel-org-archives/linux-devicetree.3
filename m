Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410162;
	b=DPTUIjZwdwrzkDJEdSWmpYPx21ODAFTS/sl9unetGCFbKNSsPBw48pzMhKZIOalp8eZc
	 BDZx3AF9Yz1bz0pwFhgF6UkyC1sSikvF0P6t2V9WpXTta9NkKbxcXQoCAU2p0UJwKDcS6
	 Uyk7RdZBLFF2Xmc9rUMX20RwifUr2wYH0jCXYdhY1n8SrGkd64+VX5dd5+BphsD7kj6iv
	 jiAXIGwYHfOEc7jA788aAIiJhyVDFfJ83z2pFkTCssn0WyDxFHJrAAy3h6ZJ3kbgkATsh
	 rb81DwtPnvehzjgYAXSnO3nxtKJBcK90MA3PeaRCu/As8bpc70Q5oJwqNkDCHPsQaGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=putpm4UhUIktYjFSLcYu5QEzcCcX7MZnpdyWUM6WZ1c=;
	b=ocE6gs3GDaPvFTwkFxjPoU0ssUwE62RG7a7cm1AHl+BSrjZSr7wAU/J3CMaimkjeepMh
	 7JFi/lp8NzpvJbPQF6bDU9LSyeKd6xyEQraOfr3WM+aUp4U4i+S4AG+e1WJKVV2G9bF4D
	 /IyVRyzt+p7YS7i77WXL+5LrJj90nT7HWGFlgsp5h2YCvSJLLpyD3arMT82mgO6U6iL9M
	 Q+7IrVwLg71GnePix/1XRYSh1mOQyaX7D8mS0GbhIfEjQbYe+gLh90+oOI3jg48QBuwpU
	 mxv7KXMYVkXlVi+oS9EwN6XSC2oONjPBnVfYAjIzgHSfzXNNwTBrxJ/+NqnsldGIkzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCAofuy0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A666D606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCAofuy0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 176541F01562;
	Wed, 16 Dec 2026 08:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410162;
	bh=putpm4UhUIktYjFSLcYu5QEzcCcX7MZnpdyWUM6WZ1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dCAofuy0MjxmFXdv1gGJE5FaFr4hWkQsc9VG8mJq1FCLRXO56SGDnRiBMZyDRhh5h
	 cgSrd8IaixAgbTRD11/OSx0ZXvU065TnyG8ydxwC8aZoqZPf8EP4ffIBVUg+Z7u/L2
	 5pGrMTBZuhLHJa3+7K/pu/uRuKBGH0vKi3e7QPqlPN3gPFLE3HlRQFrFWstq6ddwip
	 gN0q1KXMOo2s7U8Q5/wrO9Jq7gy03grext47q+HM8P45kCW7ILtkzEWm7lZJ2ErSbF
	 C9sNXk4aNlONX2bi5tV3r7wowKXSSzOfIsARb6rIlH2D8vuqn7ArdLejlwOtvpvcXr
	 ngnBqjxw1vEaw==
Message-ID: <sashiko-outbox-272523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the
 IOMMU on timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-10-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-10-midgy971@gmail.com>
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
Date: Wed, 16 Dec 2026 08:36:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: concurrent IOMMU/NPU MMIO accesses during
  rocket_core_reset()
--

commit c2bc1d581de840f4b9a239bfc9cf456ad3875508
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Reset the NPU before detaching the IOMMU on timeout

This commit moves iommu_detach_group() out of core->job_lock and after
rocket_core_reset() in rocket_reset() so the NPU AXI master is reset before
the IOMMU stalls transactions.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 454d465a39e37..9bc66dbdc36e0 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -424,14 +424,18 @@ rocket_reset(struct rocket_core *core, struct drm_s=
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
> +	 * time out.  The reset also wipes the page-table base, so the attached
> +	 * domain is dropped below to force re-attach.
> +	 */
>  	rocket_core_reset(core);
> =20
> +	iommu_detach_group(NULL, core->iommu_group);
> +
>  	if (put_job_ref)
>  		pm_runtime_put_autosuspend(core->dev);

[Severity: Medium]
Can rocket_core_reset() now race with concurrent IOMMU and NPU MMIO accesses
while the AHB/AXI reset lines are asserted?

Before this patch, iommu_detach_group() unlinked the IOMMU from
rk_domain->iommus and masked RK_MMU_INT_MASK before rocket_core_reset() ran.
With the detach moved after the reset, the IOMMU stays attached to the
client's domain and runtime-PM active across the 10 us reset pulse:

CPU0                              CPU1
rocket_reset()                    rocket_ioctl_create_bo()
  rocket_core_reset()               iommu_map_sgtable()
    reset_control_bulk_assert()       ...
    udelay(10)                          rk_iommu_zap_iova()
                                          pm_runtime_get_if_in_use() > 0
                                          rk_iommu_zap_lines()
                                            <-- MMIO write during reset
    reset_control_bulk_deassert()
  iommu_detach_group()

Because RK_MMU_INT_MASK also stays enabled on the shared IRQ line, an IOMMU
fault interrupt can similarly enter rk_iommu_irq() and
rocket_job_irq_handler() while srst_a and srst_h are held asserted.

Issuing MMIO accesses to the IOMMU or NPU register block while their reset
lines are asserted violates hardware reset sequencing and can stall the SoC
interconnect or trigger an SError.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D8
