Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535673;
	b=X0xy8+baweSmBhgnhRjkh+apHtQwCEWGGNg/0YzumvfUUPrDTZqBxDS/Die5InNv5G0T
	 fsumat7M8VNI8WP6XcO5UKILaG61zqyiorCSyl+VQfhz6uIfWcaxZaNAg3/EHptNkkyv5
	 XZT0MJljrHMKXOuECb+kopbauBMRdi2EqNpvJme6Z9SKwVezfxPeUlp0JDYwChN6IsUPx
	 8Fpah20pE1xXG1eZUUvBfKhO/cyN1N7BZYgPTsXjwmiq8ypEM79gnFGAO2sDmRlTgpYIZ
	 y1V19TiVChFUyDZOdeb8m1mehCRhvoZnBW6gXRGFJ+AGyzUd64o5T4JHqYQ0K2rclRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3D0VuYNRptSFTZRpXN541OnuAj31F2YPOuzQ7gzBkf8=;
	b=OqTp/kMqW6YXCaUS4DIyfCwUGaU95c+7ZkTQOciNko0kLF/QfMS7GiVB5J19Ly3dRly2
	 RBYvHQplaYPoZ4tL/yNlCyBIWwzAx+rk9PIpZXjt1o5y7EKnCG+3A2WzZeP68Q2ct18AY
	 +kmY4brj+er8Ytv+PKoOEwFOG1eg4K2H/3N113uuQRC6Mdesr+3t84+tr9eykDOJnUol3
	 L/QFW4B5sh1WwdCNzKymxvtwovBIy2/OlLlI9JzeeLf9TyhQhK++VO1uru5b4C2d6V1LN
	 yGMNoHFhyIuWw9iCY1CB06yAwdbNIG/G4aAy6+NjyA7NbbTUYJM17svseMUgwQQt3pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxn9frQa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1BE606A6B6
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxn9frQa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1D61F000DE;
	Thu, 17 Dec 2026 19:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535673;
	bh=3D0VuYNRptSFTZRpXN541OnuAj31F2YPOuzQ7gzBkf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fxn9frQaaMSDLHG0Ba57sdM0Uz8QbeH4ymXxG7oMz4zbRXbkZ6Q4ZAI3C0KRI1Dao
	 BYKW9QhFVgJXz0BHW6A7qauuanmA4Yp9ITLsMVTS1z4tccU9WNnVOXvfWe9Cto+9nb
	 nBfXk0HB/hw0uOvb4utjpIH8akZ5eSNzRPpJa92A8NH5zDqVhZd+hNTBCB1gz83i6z
	 /U7Vny8PfS+RVRoh7wyO7c9mkjzFmupkiaWxiUh/WysAsus3pUD7pKUBcqG6Xf4sIf
	 KdxnwQJHik9uZrc5G9eiA6PAyJtdHXC35J++Enjnve+zk3thhFONoFEBl+baeq8MXQ
	 tb/DrS9Kfmr9A==
Message-ID: <sashiko-outbox-276052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/36] media: qcom: av1e: Handle the VPU interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-17-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-17-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:27:52 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] media: qcom: av1e: missing acquire/release ordering on
  core->state
- [Medium] media: qcom: av1e: av1e_vpu_process_interrupt() ignores
  unknown reason bits
- [Medium] media: qcom: av1e: VPU_INTR_EXCEPTION not enabled in
  VPU_VINT_ENABLE
- [Medium] media: qcom: av1e: VPU_VINT_REASON_CLR RMW and unconditional
  CMD_DONE clear
- [Low] media: qcom: av1e: av1e_vpu_process_interrupt() truncates logged
  TOP IRQ bits
- [Low] media: qcom: av1e: av1e_vpu_init_top_regs() omits TOP IRQ clear
  command
- [Low] media: qcom: av1e: missing DMA barriers in av1e_vpu_handle_sfr()
--

commit 27d8fac51f0a6e83fc101eff7f7ea2b2a031b536
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Handle the VPU interrupt

This patch requests the VPU IRQ at probe, enables it after SysInit
completes, and adds the hard and threaded handlers to clear VPU
interrupts and dump the SFR buffer on firmware exceptions.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index 8af93bba7f9d2..7cb181c5ca4f3 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c

[ ... ]

> @@ -169,6 +183,8 @@ int av1e_core_init(struct av1e_core *core)
> =20
>  	release_firmware(fw);
> =20
> +	/* SysInit is polled, the interrupt is only needed from here on */
> +	av1e_core_set_irq(core, true);

[Severity: Low]
Does av1e_vpu_init_top_regs() actually clear latched TOP interrupts before
av1e_core_set_irq(core, true) enables the IRQ?

av1e_vpu_init_top_regs() writes 0x3ff to AV1E_TOP_AV1E_IRQ_CLR, but unlike
av1e_vpu_int_clear() it never strobes AV1E_TOP_AV1E_IRQ_CMD_CLR_BMSK to
AV1E_TOP_AV1E_IRQ_CMD or resets AV1E_TOP_AV1E_IRQ_CLR back to 0.  That can
leave stale TOP status bits or trigger a spurious WAVE6VPU interrupt once
interrupts are enabled.

>  	core->state =3D AV1E_CORE_INIT;

[Severity: Medium]
Can a concurrent open() observe AV1E_CORE_INIT here and read stale zeroed
core->caps fields on arm64?

Because vdev->lock is not set, concurrent open() calls run av1e_open() in
parallel.  av1e_core_init() returns early on READ_ONCE(core->state) =3D=3D
AV1E_CORE_INIT without taking core->lock, and av1e_open() immediately calls
av1e_dim_limits() to read core->caps unlocked:

CPU0                                CPU1
av1e_core_init()                    av1e_open()
  av1e_core_hwl_start()
    populate core->caps
  core->state =3D AV1E_CORE_INIT
                                      av1e_core_init()
                                        READ_ONCE(core->state) =3D=3D INIT
                                      av1e_dim_limits()
                                        read core->caps  <-- stale zeros

On arm64, neither the plain store nor the control dependency after
READ_ONCE() orders the loads of core->caps, so that instance can fall back
to default dimension limits.  The plain stores to core->state here and in
av1e_core_deinit() also form a data race with READ_ONCE(core->state); using
smp_store_release(), smp_load_acquire(), and WRITE_ONCE() in
av1e_core_deinit() fixes both.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c b/drivers=
/media/platform/qcom/av1e/av1e_vpu_common.c
> index c2ec04f1197d7..1eb18222006f2 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
> @@ -340,6 +340,76 @@ int av1e_vpu_get_vpu_info(struct av1e_core *core)
>  	return 0;
>  }
> =20
> +/*
> + * Read interrupt status, clear the interrupt if raised. Called from the=
 hard
> + * IRQ handler. Exceptions return AV1E_VPU_IRQ_EXCEPTION so that the SFR=
 is
> + * dumped from the IRQ thread.
> + */
> +u32 av1e_vpu_process_interrupt(struct av1e_core *core)
> +{
> +	u32 int_mask, int_status, int_reason, int_reason_cmd, int_reason_sfr;
> +	u32 irq =3D 0;
> +
> +	int_mask =3D readl(av1e_reg(core, AV1E_TOP_AV1E_IRQ_MASK));
> +	int_status =3D readl(av1e_reg(core, AV1E_TOP_AV1E_IRQ_STATUS));
> +	int_reason =3D readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_REASON));
> +
> +	int_mask &=3D AV1E_TOP_AV1E_IRQ_MASK_WAVE6VPU_MASK_BMSK;
> +	int_status &=3D AV1E_TOP_AV1E_IRQ_STATUS_WAVE6VPU_IRQ_BMSK;
> +	int_reason_cmd =3D FIELD_GET(AV1E_CONTROL_REG_VPU_VINT_REASON_CMD_DONE_=
BMSK, int_reason);
> +	int_reason_sfr =3D FIELD_GET(AV1E_CONTROL_REG_VPU_VINT_REASON_VPU_INTR_=
EXCEPTION_BMSK,
> +				   int_reason);
> +
> +	if (int_status & int_mask) {
> +		if (int_reason_cmd)
> +			irq |=3D AV1E_VPU_IRQ_CMD_DONE;
> +		if (int_reason_sfr)
> +			irq |=3D AV1E_VPU_IRQ_EXCEPTION;
> +		/* No reason: ack it so the line drops, and read the queues anyway */
> +		if (!irq) {
> +			dev_warn_ratelimited(core->dev, "VPU int with no reason\n");
> +			irq =3D AV1E_VPU_IRQ_CMD_DONE;
> +		}
> +	}

[Severity: Medium]
Can this fallback path leave unknown VPU_VINT_REASON bits uncleared and
trigger an interrupt storm?

If the VPU raises an interrupt with a reason bit other than CMD_DONE or
VPU_INTR_EXCEPTION (such as DBG_MSG_NOTIFY), av1e_vpu_int_clear() only
writes CMD_DONE_BMSK to AV1E_CONTROL_REG_VPU_VINT_REASON_CLR and leaves
the asserted bit set.  Writing the observed int_reason mask directly to
VPU_VINT_REASON_CLR before pulsing VPU_VINT_CLEAR avoids leaving the line
asserted.

> +	if (irq) {
> +		/* VINT_REASON_CLR has the VINT_REASON layout */
> +		if (irq & AV1E_VPU_IRQ_EXCEPTION)
> +			writel(AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_VPU_INTR_EXCEPTION_BMSK,
> +			       av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_REASON_CLR));
> +		av1e_vpu_int_clear(core);
> +		return irq;
> +	}

[Severity: Medium]
Can splitting the VPU_VINT_REASON_CLR write across here and
av1e_vpu_int_clear() drop concurrent interrupts or fail to clear
VPU_INTR_EXCEPTION?

av1e_vpu_int_clear() reads VPU_VINT_REASON_CLR, unconditionally ORs in
CMD_DONE_BMSK, writes it back, and pulses VPU_VINT_CLEAR.  When only
VPU_INTR_EXCEPTION was observed, that can acknowledge and lose a CMD_DONE
raised after reading VPU_VINT_REASON.

The read-modify-write also breaks under either register semantic: if
VPU_VINT_REASON_CLR retains written bits across VPU_VINT_CLEAR,
VPU_INTR_EXCEPTION_BMSK stays sticky and later CMD_DONE clears silently
ack concurrent exceptions; if it reads back 0, av1e_vpu_int_clear()
overwrites the exception bit and never clears VPU_INTR_EXCEPTION.  Writing
only the exact observed reason mask directly to VPU_VINT_REASON_CLR before
pulsing VPU_VINT_CLEAR avoids both issues.

> +	if (!int_reason_cmd && !int_reason_sfr)
> +		return 0;
> +
> +	/* Not raised by the VPU, a pending reason is kept for its own interrup=
t */
> +	dev_err_ratelimited(core->dev,
> +			    "unexpected TOP vs VPU int status 0x%x mask 0x%x reason 0x%x\n",
> +			    int_status, int_mask, int_reason);
> +
> +	return 0;
> +}

[Severity: Low]
Are int_status and int_mask already truncated to bit 0 by the time they
are logged here?

Both variables were masked in place against the WAVE6VPU bitmask earlier
in av1e_vpu_process_interrupt(), discarding TOP interrupt bits 1..9 and
ensuring at least one of the two logged TOP values is always 0.  Keeping
the raw register values for logging (as int_reason already does) preserves
the diagnostic output.

> +/* Dump the SFR written by the firmware on an exception */
> +void av1e_vpu_handle_sfr(struct av1e_core *core)
> +{
> +	struct av1e_sfr_buffer_info *sfr =3D (void *)core->hfi.sfr_buffer.kva;
> +
> +	if (!sfr)
> +		return;
> +
> +	if (READ_ONCE(sfr->num_errors) > 0) {
> +		dev_err(core->dev, "firmware exception: error_type=3D%u PC=3D0x%x LR=
=3D0x%x\n",
> +			sfr->sfr_info[0].error_type, sfr->sfr_info[0].pc,
> +			sfr->sfr_info[0].lr);
> +	}
> +
> +	/* Clear num_errors in the shared buffer */
> +	WRITE_ONCE(sfr->num_errors, 0);
> +}

[Severity: Low]
Does av1e_vpu_handle_sfr() need DMA memory barriers around the SFR buffer
accesses?

core->hfi.sfr_buffer.kva lives in the DMA_ATTR_WRITE_COMBINE allocation
from av1e_hfi_queues_allocate().  On arm64, without dma_rmb() before
reading sfr->sfr_info[0] and dma_mb() / dma_wmb() around clearing
sfr->num_errors, loads of sfr_info[0] can be reordered ahead of num_errors
and the clear can remain buffered in the write-combining buffer, leading
to stale diagnostic logs.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h=
 b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
> index 3627cccbc299e..18db2f70ca2d1 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
> +++ b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
> @@ -90,12 +90,17 @@
>  #define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR		(AV1E_WRAPPER_TOP_PS_AV1E_=
BASE + 0x34)
>  #define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_CMD_DONE_BMSK	0x8000
>  #define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_DBG_MSG_NOTIFY_BMSK	0x2000
> +#define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_VPU_INTR_EXCEPTION_BMSK	0x1=
000
>  #define AV1E_CONTROL_REG_VPU_HOST_INT_REQ		(AV1E_WRAPPER_TOP_PS_AV1E_BAS=
E + 0x38)
>  #define AV1E_CONTROL_REG_VPU_VINT_CLEAR			(AV1E_WRAPPER_TOP_PS_AV1E_BASE=
 + 0x3c)
>  #define AV1E_CONTROL_REG_VPU_VINT_CLEAR_VINTCLR_BMSK	0x1
>  #define AV1E_CONTROL_REG_VPU_VINT_ENABLE		(AV1E_WRAPPER_TOP_PS_AV1E_BASE=
 + 0x48)
>  #define AV1E_CONTROL_REG_VPU_VINT_ENABLE_CMD_DONE_BMSK	0x8000
>  #define AV1E_CONTROL_REG_VPU_VINT_ENABLE_DBG_MSG_NOTIFY_BMSK	0x2000
> +#define AV1E_CONTROL_REG_VPU_VINT_REASON		(AV1E_WRAPPER_TOP_PS_AV1E_BASE=
 + 0x4c)
> +#define AV1E_CONTROL_REG_VPU_VINT_REASON_CMD_DONE_BMSK	0x8000
> +#define AV1E_CONTROL_REG_VPU_VINT_REASON_DBG_MSG_NOTIFY_BMSK	0x2000
> +#define AV1E_CONTROL_REG_VPU_VINT_REASON_VPU_INTR_EXCEPTION_BMSK	0x1000

[Severity: Medium]
Should VPU_INTR_EXCEPTION (0x1000) also be enabled in
AV1E_CONTROL_REG_VPU_VINT_ENABLE?

This patch adds 0x1000 bitmasks for VINT_REASON and VINT_REASON_CLR, but
omits one for VINT_ENABLE, and av1e_vpu_int_enable() /
av1e_vpu_int_disable() only toggle CMD_DONE_BMSK.  If the Wave6 VPU gates
exception interrupts through VPU_VINT_ENABLE like other Wave interrupt
reasons, firmware exceptions will remain masked and av1e_vpu_handle_sfr()
will never run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D16
