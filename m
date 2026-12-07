Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673747;
	b=Eh6pJ5rPnSAGU+b62Dkcx4HJgZpHz/qrLAv6E4g8S0iXIA0xvx6Q6XZPEBVouI/0eYEd
	 3JxEWp/ITazWRdkiVqeEhNz0A9XNkunnsF/dgERaQGkOOAgNwEsQLxOAVIrLEOxE1r+Zt
	 04BotkQ54MDpLgR8Co/x59apk2F1PtyCXD9Rh+AehzBnzrBpRyYGIT7irlm+MkmPaWH00
	 l0oCbrJqZmGI8zGm4SzARXzTsHPM9btn8j5gAPSI/5ooxnxm0IUmpNHCvqk5hHP4Mj3I2
	 8vkac33691LEDlpan10bw9qU4lVEqtw2sspRSkLguRBRal99YnYVtBCXIXwF+q2jbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=V79CXsosARwjRY2q/WmQjqqAl0eyM1z9kDDThh+Uj+U=;
	b=JI/yASemB48i7HQINyRrUMS+AXKFsgWdujlbEmMxWSfwnmO4nyg4SPtbi64ZlHHK82A3
	 Nh4IQbfDb4CtCwjx0EDHDjM9GCmzovVPmvngSfUEBGasqdbdIYS1i3He+zKmGf+PJf7zf
	 ib+hAf6c90WQaHZSEZtaW9609J3dFNASyZDrt8Rt9R9ZGNIrE1amMWqy1b/XObM4i/HyK
	 BBPle6Ty8lN+OY5ApnJuWExfZ39qLO9m53JsvkbaeAb8VWUXI1nTeW+Armo+7QBvh2JXb
	 UZX4X0JaXKCWNWU+yIWzV6nDxgMh7SIrEdFbs3WnxVDl6p3PtJm+iJfDqL54ylRq8UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIVMmV34;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FF5606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIVMmV34
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19851F00936;
	Mon,  7 Dec 2026 20:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673747;
	bh=V79CXsosARwjRY2q/WmQjqqAl0eyM1z9kDDThh+Uj+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mIVMmV34p/rcxRMnBbvn1ArvE1USG1d9YD5Y43Ylnb1JCT7he1C0FiDnXJsVjsR2H
	 YZ+9BQnN+1H/UwmAkVfJMZ7o/5UjXPA5zToZrwzwUg15Me5ZqtmBDSQzSdiyU8hTt2
	 hqtbXA8QnvvGddes3VDgdlaxz1NLeUt5aVl8EN06/jY2aP93cPPszav3mZQ3W5higy
	 8b4csB21NY/MaRPcWp6yFEvyPVdf6CLxOdVZwSD0wCRQMTVOgl+5RKBggeZjtSOz5p
	 nozHhZbG/c+XMk4HPuUirtWOLBUDIZHNwfBMpvp8ppvYomdMti/uUxKI5Wy8+oE54O
	 hOJn3DNQhQ4dg==
Message-ID: <sashiko-outbox-254962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] media: qcom: iris: add Iris 1 (VPU 1.0) hardware
 and SM8150/SC8180X support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-2-cea59ec42c95@gmail.com>
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-2-cea59ec42c95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:02:26 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] media: iris: iris_vpu1_clear_interrupt() omits
  WRAPPER_INTR_CLEAR write
- [Medium] media: iris: iris_vpu1_interrupt_init() fails to mask
  A2HVCODEC interrupt
- [Medium] media: iris: SM8150 default fwname collides with SDM845
  venus-5.2 firmware
- [Low] media: iris: off-by-one timeout check in
  iris_vpu1_boot_firmware()
- [Low] media: qcom: iris: duplicate VPU1 helpers and dead
  no_aon/no_rpmh flags
--

commit d320f0321518f1d2c219ce0f2831275383191462
Author: Robert Ijtsma <robertijtsma@gmail.com>

media: qcom: iris: add Iris 1 (VPU 1.0) hardware and SM8150/SC8180X support

This commit adds Iris 1 (VPU 1.0) hardware and platform support for
SM8150 and SC8180X SoCs, extending struct vpu_ops with optional callbacks
for pre-VPU2 register layouts.

> diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu1.c b/driv=
ers/media/platform/qcom/iris/iris_platform_vpu1.c
> new file mode 100644
> index 0000000000000..91e6422a2781c
> --- /dev/null
> +++ b/drivers/media/platform/qcom/iris/iris_platform_vpu1.c
> @@ -0,0 +1,117 @@

[ ... ]

> +static const struct iris_firmware_desc iris_vpu10_p2_gen1_desc =3D {
> +	.firmware_data =3D &iris_hfi_gen1_vpu1_data,
> +	.get_vpu_buffer_size =3D iris_vpu1_buf_size,
> +	.fwname =3D "qcom/venus-5.2/venus.mbn",
> +};

[Severity: Medium]
Does this default fwname collide with SDM845?

drivers/media/platform/qcom/venus/core.c already uses
"qcom/venus-5.2/venus.mbn" for SDM845.  When firmware-name is omitted from
DT, iris_load_firmware() falls back to desc->fwname, so SM8150/SC8180X
boards would attempt to load the SDM845 image and fail authentication.

Should Iris 1 use a distinct default firmware path?

[ ... ]

> diff --git a/drivers/media/platform/qcom/iris/iris_vpu1.c b/drivers/media=
/platform/qcom/iris/iris_vpu1.c
> new file mode 100644
> index 0000000000000..f13cc708f9249
> --- /dev/null
> +++ b/drivers/media/platform/qcom/iris/iris_vpu1.c
> @@ -0,0 +1,328 @@

[ ... ]

> +static void iris_vpu1_interrupt_init(struct iris_core *core)
> +{
> +	u32 mask_val;
> +
> +	mask_val =3D readl(core->reg_base + WRAPPER_INTR_MASK_VPU1);
> +	mask_val &=3D ~(WRAPPER_INTR_MASK_A2HWD_BMSK_VPU1 |
> +		      WRAPPER_INTR_MASK_A2HCPU_BMSK);
> +	writel(mask_val, core->reg_base + WRAPPER_INTR_MASK_VPU1);
> +}

[Severity: Medium]
Should iris_vpu1_interrupt_init() mask the A2HVCODEC interrupt (BIT(3))?

On pre-VPU2 wrappers where A2HWD is BIT(4) and A2HCPU is BIT(2), BIT(3)
is WRAPPER_INTR_MASK_A2HVCODEC_MASK.  Both venus_boot_core() and
iris_vpu_ar50lt_interrupt_init() write BIT(3) directly to
WRAPPER_INTR_MASK to mask internal VCODEC interrupts from the host CPU.

Doing a read-modify-write that only clears BIT(4) and BIT(2) leaves BIT(3)
unmasked if it starts cleared, routing unhandled VCODEC interrupts to the
host since iris_vpu1_clear_interrupt() does not acknowledge BIT(3).

[ ... ]

> +static int iris_vpu1_boot_firmware(struct iris_core *core)
> +{
> +	u32 ctrl_status =3D 0, count =3D 0, max_tries =3D 1000;
> +
> +	iris_vpu1_setup_ucregion_memory_map(core);
> +
> +	writel(BIT(0), core->reg_base + CTRL_INIT_VPU1);
> +
> +	while (!ctrl_status && count < max_tries) {
> +		ctrl_status =3D readl(core->reg_base + CTRL_STATUS_VPU1);
> +		if ((ctrl_status & CTRL_ERROR_STATUS__M) =3D=3D 0x4) {
> +			dev_err(core->dev, "invalid setting for uc_region\n");
> +			return -EINVAL;
> +		}
> +
> +		usleep_range(50, 100);
> +		count++;
> +	}
> +
> +	if (count >=3D max_tries) {
> +		dev_err(core->dev, "error booting up iris firmware\n");
> +		return -ETIME;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Can this loop return -ETIME when firmware boot succeeds on the last try?

If ctrl_status becomes non-zero on the final iteration, count still
reaches max_tries and trips the post-loop check.  Checking !ctrl_status
instead (or using readl_poll_timeout()) fixes the off-by-one and avoids
the extra trailing sleep.

[ ... ]

> +static void iris_vpu1_clear_interrupt(struct iris_core *core)
> +{
> +	u32 wd_intr_mask =3D core->iris_platform_data->wd_intr_mask;
> +	u32 intr_status, mask;
> +
> +	intr_status =3D readl(core->reg_base + WRAPPER_INTR_STATUS_VPU1);
> +	mask =3D WRAPPER_INTR_STATUS_A2H_BMSK | wd_intr_mask |
> +	       CTRL_INIT_IDLE_MSG_BMSK;
> +
> +	if (intr_status & mask)
> +		core->intr_status |=3D intr_status;
> +
> +	writel(CLEAR_XTENSA2HOST_INTR, core->reg_base + CPU_CS_A2HSOFTINTCLR_VP=
U1);
> +}

[Severity: High]
Does iris_vpu1_clear_interrupt() also need to write intr_status to
WRAPPER_INTR_CLEAR (WRAPPER_BASE_OFFS_VPU1 + 0x14)?

The pre-VPU2 0x000e0000 wrapper latches A2H (BIT(2)) and A2HWD (BIT(4))
interrupts until cleared via WRAPPER_INTR_CLEAR, which venus_isr() writes
for pre-IRIS2 cores including Iris 1:

drivers/media/platform/qcom/venus/hfi_venus.c:venus_isr() {
	...
	if (!(IS_IRIS2(core) || IS_IRIS2_1(core) || IS_AR50_LITE(core)))
		writel(status, wrapper_base + WRAPPER_INTR_CLEAR);
	...
}

Because iris_probe() requests the IRQ with IRQF_TRIGGER_HIGH and
iris_hfi_isr_handler() calls enable_irq() right after
iris_vpu_clear_interrupt(), leaving the wrapper bits latched will cause a
level-triggered interrupt storm during video decode or encode.

[ ... ]

> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers=
/media/platform/qcom/iris/iris_vpu_buffer.c
> index 574df1b8e62c9..370890020120f 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -2513,6 +2513,11 @@ u32 iris_vpu4x_buf_size(struct iris_inst *inst, en=
um iris_buffer_type buffer_typ
>  	return size;
>  }
> =20
> +u32 iris_vpu1_buf_size(struct iris_inst *inst, enum iris_buffer_type buf=
fer_type)
> +{
> +	return inst->buffers[buffer_type].size;
> +}
> +
>  u32 iris_vpu_ar50lt_gen1_buf_size(struct iris_inst *inst, enum iris_buff=
er_type buffer_type)
>  {
>  	return inst->buffers[buffer_type].size;

[Severity: Low]
This isn't a bug, but iris_vpu1_buf_size() duplicates
iris_vpu_ar50lt_gen1_buf_size() right below it; both descriptors could
share a single HFI Gen1 helper.

Similarly, iris_vpu1_prepare_pc(), iris_vpu1_set_hwmode(),
iris_vpu1_setup_ucregion_memory_map(), and iris_vpu1_boot_firmware() in
iris_vpu1.c duplicate iris_vpu_common.c with different register offsets
and could share parameterized helpers.

Also, sm8150_data sets .no_aon =3D true and .no_rpmh =3D true, which are on=
ly
read in iris_vpu_common.c and are never consulted when iris_vpu1_ops
overrides boot_firmware and power_off_controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-iris-=
sc8180x-v1-0-cea59ec42c95@gmail.com?part=3D2
