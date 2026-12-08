Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767663;
	b=nlqHjvkKF40zSWKRFx6kxehG1Qs6zNqrPC0UjvEMNC9MFDbmHzk8G9LoyETurIbZ64Ua
	 9VWOnfSHL0w2nArthjR+FeT0VJN89t0gb/LAX8Q2GAWmgc47yw6TjrBSexj37gQ2rhixs
	 3Enx5MbaPaIjgM4vdXAyBSzj3bCTNxoRKF3OW6lVNgVuiyB2ZpZFqkoAAbClHjfQ78ld6
	 luS+uTZCgkAxuckOwHG4lAKXgdPIzwlaIMqtozUh3AR48vIByeo55N1uCi8YZ3I5c0C10
	 FwKwcTC7R/968bWpkHxyuiePswsZ+2WzzrEwCU7jlAhkcPTj3hAfPo3bHUkOeTnRODQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JVHgjPUJ/AB098+///d/5ajWikp613nQGK1Uz53spEc=;
	b=3G/4mZmIo0wbc5jI1pRHcQIg8ml3S40iDyc7gLID1Kj3QcptvdJSM6AaE6hxYyXFmTMd
	 ji9Q33GViTQdr9rKNKlneOGFZdkXE2GtrccMAmj+JZ7omhRkjw+J/bYn5hVS4VOzBs3L5
	 lq/afExHGZ7vFVXkegshKGy+/kFQ5BoDT/SEtYuXuBYtdqUF4wtynx/BkZm5FnWhCxKLS
	 KKy3ZnpWQPWd0MQY3Y+cOwmogHtm5PvhLvxPSD1dB/ZCwQENJI/FCq/OoCnF//K7EBQxX
	 452NomQYiczwKCDDZmnAMhi2b1nCQCJ7i5prSSa4O6YZm0eMsC1TVZ7GamsQmzmGF8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V66Iqc+P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3738606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 22:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V66Iqc+P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7DC1F0092B;
	Tue,  8 Dec 2026 22:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767662;
	bh=JVHgjPUJ/AB098+///d/5ajWikp613nQGK1Uz53spEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V66Iqc+PoJub1xVG2mGqHBV6cvXuCSGJybqD8WNflFjTtcnA00B56Gut9lTJg/Zj3
	 oxSdw5FkC3+ZpMevgMK7y4IJGlQh3nZTDlo9P2H/sMwScrjj4q1RFO4Yo5A7oT4/p2
	 zPb423ynnY23KHNN9HZF4D0BW0UyZnselH1bajiy6dFtxnNNf2jiOKSA2QYhChuSrN
	 bY8ve81/vXhoU8KFlmpzS2/b3/xbUMZEP76Wj80qbUQudD9pOsLGuYn/O+YBkxQxLh
	 PgU32i7AJNDrM1ozwsibDOhlx3jSvnjRwD3VlBOZvs8aTWn+csRtRSoLCcGK5dJwQx
	 0nY8hfRovO2oQ==
Message-ID: <sashiko-outbox-257589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 17/27] media: mali-vpu: handle firmware interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-18-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-18-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 22:07:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] media: mali-vpu: flush VPU MMU too late in
  mali_vpu_session_irq()
- [High] media: mali-vpu: UAF on open fds after mali_vpu_remove()
- [Medium] media: mali-vpu: DMA double-fetch in mali_vpu_fw_handle_rpc()
--

commit 429979f20a2e2737fb754d3503fac114adf17221
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: handle firmware interrupts

This commit registers the Mali VPU interrupt handler and dispatches
per-LSID firmware interrupts to a workqueue that services RPC requests
and firmware response messages for the active session.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c b/drive=
rs/media/platform/arm/mali-vpu/mali-vpu-probe.c
> index c7ac84e403048..0f8fed6d9f8cc 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c

[ ... ]

> @@ -259,7 +337,11 @@ static void mali_vpu_remove(struct platform_device *=
pdev)
>  	struct mali_vpu_dev *vpu_dev =3D platform_get_drvdata(pdev);
> =20
>  	video_unregister_device(vpu_dev->vdev_dec);
> +
>  	mali_vpu_fw_cache_cleanup(vpu_dev->fw_cache);
> +	devm_free_irq(vpu_dev->dev, vpu_dev->irq, vpu_dev);
> +	mali_vpu_irq_work_cleanup(vpu_dev);
> +
>  	v4l2_m2m_release(vpu_dev->m2m_dev);
>  	v4l2_device_unregister(&vpu_dev->v4l2_dev);

[Severity: High]
Can this leave open /dev/videoX file descriptors with dangling pointers
to vpu_dev and m2m_dev?

video_unregister_device() blocks new opens, but does not wait for
already open file descriptors to close.  mali_vpu_remove() then destroys
irq_wq, frees m2m_dev via v4l2_m2m_release(), destroys sched.lock, and
lets devres free vpu_dev and fw_cache when remove() returns.

When userspace later closes that file descriptor, mali_vpu_release() ->
mali_vpu_session_cleanup() dereferences the freed vpu_dev and calls
v4l2_m2m_ctx_release() -> v4l2_m2m_cancel_job(), which locks
m2m_dev->job_spinlock on freed memory.  Tying device teardown to
v4l2_device.release() would keep these structures alive until the last
open handle is released.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.c
> index 3608adc188e68..20da0db556624 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c

[ ... ]

> @@ -339,3 +378,38 @@ int mali_vpu_session_request_fw_load(struct mali_vpu=
_session *sess)
> =20
>  	return 0;
>  }
> +
> +void mali_vpu_session_irq(struct mali_vpu_session *sess)
> +{
> +	struct mali_vpu_fw_msg msg;
> +	bool flush_mmu =3D false;
> +	int ret;
> +
> +	mutex_lock(&sess->lock);
> +
> +	ret =3D mali_vpu_fw_handle_rpc(&sess->fw, &flush_mmu);

[Severity: Medium]
Does activating mali_vpu_fw_handle_rpc() here expose a double-fetch on
the shared DMA RPC page?

Unlike mali_vpu_fw_read_msg(), which snapshots messages into local
variables, mali_vpu_fw_handle_rpc() validates and re-reads fields
directly from firmware-writable fw->rpc.cpu.  In
MVE_RPC_FUNCTION_DEBUG_PRINTF, rpc_area->size is checked against
sizeof(rpc_area->params.debug_print.string) and then re-fetched in
strnlen(s, rpc_area->size), which can read past the RPC page if firmware
mutates it in between.

Similarly, mali_vpu_rpc_mem_alloc() re-fetches p->mem_alloc.size and
p->mem_alloc.max_size in DIV_ROUND_UP() after validating them, allowing
bounds bypass or 32-bit wrap-around.  Copying the RPC header and params
once into a local buffer before validation and use avoids both.

> +	if (ret) {
> +		if (flush_mmu)
> +			mali_vpu_sched_flush_mmu(&sess->sched_sess, &sess->vpu_dev->sched);
> +		mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);

[Severity: High]
Is mali_vpu_sched_flush_mmu() called too late here, causing a DMA
use-after-free?

Inside mali_vpu_fw_handle_rpc(), MVE_RPC_FUNCTION_MEM_FREE calls
mali_vpu_rpc_mem_free() -> mali_vpu_mmu_free_pages(), which clears the
PTEs and immediately calls dma_unmap_page() and __free_page().
Shrinking in MVE_RPC_FUNCTION_MEM_RESIZE does the same through
mali_vpu_mmu_shrink_pages(), returning physical pages to the allocator
while active VPU MMU TLBs can still cache translations to them.

mali_vpu_fw_handle_rpc() also publishes MVE_RPC_STATE_RETURN to device
memory before returning, so firmware observing it prior to the flush can
hit stale TLB entries.  The VPU MMU TLB needs to be flushed after
updating the PTEs and strictly before unmapping/freeing the backing
pages or publishing MVE_RPC_STATE_RETURN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D17
