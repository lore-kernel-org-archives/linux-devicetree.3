Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535104;
	b=aaZ0Vpfwc7NiaDhn4R/FmRFhYzBVJYZ5X+tMvp1XG6nwl7Bk4cs4jlU4Jdiuyi+8tER1
	 5WEoCO0qrY6cVpyGlsH9TR7PJ1jSYfaFgb0v/ltiQYyx6nvSpNlydVCnw/4nTAaIuVEMf
	 luSBXZ3UFXe5jTSfB2XMm5oaJ5u6scZkqR7VzdBhVTr2qaYD0ReEm+94vLyK/a9OAYFLi
	 rEHPikgo3yX25Bm65dkVR6srU1Xy9E6K8XvkaVdFKx2N/WO7iPBclChB35AI+lPRiT/vd
	 HWEcFYaN5+C7ptRU9J7uY4jwCTs98LKWeStEMONXAJK2Dzp1dw7/X0FQGLXXtyYzUcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lzW3/5nwU1W81j5ejAdtgC5NKADiZ6mk7aw3T9wAr8k=;
	b=aj16hhyChs/BprXe2f3/3T61VNhtnKMl3Bs9lclakEXuSD+ZliYpiilAy3WImlTjVemL
	 INayvi8TxXdt/sv+Rm+bIp7qP8+K9vDXNZfZrpmUhoYU9GsS9wxyAB1fGBf0bzr28Z8Dy
	 9qAIQfl+mD6cwt7irk4upInI94EtguT0fpc+ARGznkVJqbCCmh2aH0wNSMul2YbfQ2IsO
	 //pm3F7o6d78orDhLaKPNYuTnKVc/dOdq1rJYQ3fNJzbXAVgyuWapVeqUBV9xci5jujoY
	 j3wz/mQbIaBADp3RAcQnKPP3UmHPI3XWnQsMsN9Aby1RqkrN65Jkkzu2UXJWzKTuHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiFr51rJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF81606A687
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiFr51rJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94A9E1F000D9;
	Thu, 17 Dec 2026 19:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535103;
	bh=lzW3/5nwU1W81j5ejAdtgC5NKADiZ6mk7aw3T9wAr8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kiFr51rJWJcGQIG4FlHyM4ySmx2jdajsZpK9Pzshx2dMychU7hx0tcEJVzAsSgGoh
	 07s045xt/17N+X2nHpzAPa6b5Tca4Q0G/wGU2K7sGMLq1OdKweQKKo94qqrRQqCZP5
	 FG95amqWnSLhVo5YhuRhhhVjMOEXNv/X/zXNUg0W+AjBs5L/defuUMkP94ulX86RO5
	 xLM2LjOvPL2MfpyojMC2J1VehATB3hPkzNSrG9YInnkjm9OT+wCr+l+OcM9AHf4ueg
	 LLheeuqiVYYkXGJcZXB8rj2q2o4/yLt8Xj6wHkHJcdxOr4SN8i1DS3LlarHoyF4fw0
	 j6We9Y4LO6/Pg==
Message-ID: <sashiko-outbox-276032@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/36] media: qcom: av1e: Boot the VPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-12-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-12-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:18:23 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] media: qcom: av1e: premature PAS metadata release before
  firmware auth
- [Medium] media: qcom: av1e: lockless core->state read race and missing
  ordering
- [Medium] media: qcom: av1e: inverted IRQ teardown and clear order in
  av1e_vpu_deinit_vpu()
- [Medium] media: qcom: av1e: missing IRQ_CMD strobe in
  av1e_vpu_init_top_regs()
- [Medium] media: qcom: av1e: missing RSTACK deassertion poll in
  av1e_vpu_soft_reset()
- [Low] media: qcom: av1e: 0xf masks truncate RET_PRODUCT_NAME and
  RET_PRODUCT_VERSION
--

commit 6f6f9e8432a475e5cc0dbd9ea012a0fa8c6e9b8f
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Boot the VPU

This patch adds the INIT_VPU and GET_VPU_INFO boot commands to the
Qualcomm AV1E driver after firmware loading, along with interrupt
mask/clear helpers and an AON NOC soft reset on teardown.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index 6372114289466..39b8b2c3d216b 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c
> @@ -17,17 +17,53 @@
>  #include "av1e_hfi_queue.h"
>  #include "av1e_vpu_common.h"
> =20
> +/* Load the firmware and boot the VPU: INIT_VPU, then GET_VPU_INFO */
>  static int av1e_core_vpu_init(struct av1e_core *core, const struct firmw=
are *fw)
>  {
> +	int ret;
> +
>  	av1e_vpu_init_top_regs(core);
> =20
> -	return av1e_fw_load(core, fw);
> +	av1e_vpu_init_cmd_io_space(core);
> +
> +	ret =3D av1e_fw_load(core, fw);
> +	if (ret)
> +		return ret;

[Severity: High]
Does av1e_fw_load() release the PAS metadata buffer before TrustZone
authenticates the firmware?

In commit "media: qcom: av1e: Load the firmware", av1e_load_fw_to_memory()
frees the metadata right after loading the segments:

drivers/media/platform/qcom/av1e/av1e_firmware.c:av1e_load_fw_to_memory() {
	...
	ret =3D qcom_mdt_pas_load(ctx, firmware, av1e_fw_name(core), NULL);
	qcom_pas_metadata_release(ctx);
	/* TZ may have taken the image before the load failed */
	if (ret)
		qcom_pas_shutdown(ctx->pas_id);
	...
}

As established in 3a99f121fe0b ("firmware: qcom: scm: Introduce
pas_metadata context"), TrustZone on post-SM8450 SoCs requires the
metadata buffer to stay mapped from init_image() until auth_and_reset()
completes.  Freeing it before av1e_fw_load() calls
qcom_pas_prepare_and_auth_reset() (or before qcom_pas_shutdown() on error)
lets the tzmem or coherent DMA buffer be reused while TrustZone still
references it, risking a TrustZone use-after-free or authentication
failure on cold boot.

Moving qcom_pas_metadata_release() to after
qcom_pas_prepare_and_auth_reset() (and after qcom_pas_shutdown() on error)
would match qcom_pas_start().

[ ... ]

>  static void av1e_core_vpu_deinit(struct av1e_core *core)
>  {
>  	int ret;
> =20
> +	ret =3D av1e_vpu_deinit_vpu(core);
> +	if (ret)
> +		dev_err(core->dev, "VPU deinit failed %d\n", ret);
> +
>  	ret =3D av1e_fw_unload(core);
>  	if (ret)
>  		dev_err(core->dev, "PIL unload failed %d\n", ret);

[Severity: Medium]
Can a concurrent open() race with av1e_core_deinit() or observe partially
initialized core state through the lockless fast path in av1e_core_init()?

In commit "media: qcom: av1e: Power the core on at first open",
av1e_core_init() returns early on READ_ONCE(core->state) =3D=3D AV1E_CORE_I=
NIT
without holding core->lock, while av1e_core_deinit() leaves core->state at
AV1E_CORE_INIT across VPU teardown:

CPU0                              CPU1
av1e_core_deinit()
  mutex_lock(&core->lock)
  core->removed =3D true
  av1e_core_vpu_deinit()
                                  av1e_open()
                                    av1e_core_init()
                                      READ_ONCE(core->state) =3D=3D INIT
                                      return 0  <-- bypasses removed
  av1e_core_power_off()
  av1e_hfi_queues_deallocate()
  core->state =3D AV1E_CORE_DEINIT

In addition, core->state is written plainly without smp_store_release() in
av1e_core_init() and read without smp_load_acquire(), creating a data race
and allowing a concurrent arm64 opener to observe stale core->hfi or
core->vpu_info fields.  Later commits "media: qcom: av1e: Recover from
firmware exceptions" and "media: qcom: av1e: Add runtime PM and system
sleep" switch the writes to WRITE_ONCE()/cmpxchg() and check
READ_ONCE(core->removed), but the missing acquire/release pairing remains.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c b/drivers=
/media/platform/qcom/av1e/av1e_vpu_common.c
> index 05bba0311e89b..70ecfc4c6fadc 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c

[ ... ]

> +static void av1e_vpu_int_clear(struct av1e_core *core)
> +{
> +	u32 val;
> +
> +	writel(AV1E_TOP_AV1E_IRQ_CLR_WAVE6VPU_CLR_BMSK, av1e_reg(core, AV1E_TOP=
_AV1E_IRQ_CLR));
> +	writel(AV1E_TOP_AV1E_IRQ_CMD_CLR_BMSK, av1e_reg(core, AV1E_TOP_AV1E_IRQ=
_CMD));
> +	writel(0, av1e_reg(core, AV1E_TOP_AV1E_IRQ_CLR));
> +
> +	val =3D readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_REASON_CLR));
> +	val |=3D AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_CMD_DONE_BMSK;
> +	writel(val, av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_REASON_CLR));
> +
> +	writel(AV1E_CONTROL_REG_VPU_VINT_CLEAR_VINTCLR_BMSK,
> +	       av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_CLEAR));
> +}

[Severity: Medium]
Should av1e_vpu_init_top_regs() also strobe AV1E_TOP_AV1E_IRQ_CMD when
clearing stale TOP interrupts at boot?

av1e_vpu_init_top_regs() writes 0x3ff to AV1E_TOP_AV1E_IRQ_CLR without
strobing AV1E_TOP_AV1E_IRQ_CMD_CLR_BMSK or clearing AV1E_TOP_AV1E_IRQ_CLR
back to 0:

drivers/media/platform/qcom/av1e/av1e_vpu_common.c:av1e_vpu_init_top_regs()=
 {
	...
	writel(0x3ff, av1e_reg(core, AV1E_TOP_AV1E_IRQ_CLR));
	writel(0, av1e_reg(core, AV1E_TOP_AV1E_IRQ_MASK));
	...
}

Without the IRQ_CMD strobe used in av1e_vpu_int_clear(), latched TOP
interrupts are not cleared before av1e_vpu_init_vpu() unmasks WAVE6VPU,
and AV1E_TOP_AV1E_IRQ_CLR stays stuck at 0x3ff until the first
av1e_vpu_int_clear().

> +
> +/*
> + * Soft reset of VPU and V-CPU through the AON NOC reset handshake, befo=
re the
> + * block is powered down.
> + */
> +static int av1e_vpu_soft_reset(struct av1e_core *core)
> +{
> +	u32 ack_sel =3D AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW_AV1E_ACKSEL_BMSK;
> +	u32 rst_req =3D AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW_AV1E_RSTREQ_BMSK;
> +	u32 val;
> +	int ret;
> +
> +	writel(ack_sel, av1e_reg(core, AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW));
> +	writel(rst_req | ack_sel, av1e_reg(core, AV1E_NOC_AV1E_AON_NOC_RESET_RE=
Q_LOW));
> +
> +	ret =3D readl_poll_timeout(av1e_reg(core, AV1E_NOC_AV1E_AON_NOC_RESET_A=
CK_LOW), val,
> +				 val & AV1E_NOC_AV1E_AON_NOC_RESET_ACK_LOW_AV1E_RSTACK_BMSK,
> +				 AV1E_REG_READ_SLEEP_US, AV1E_REG_POLL_TIMEOUT_US);
> +	if (ret)
> +		dev_err(core->dev, "failed to get reset ack for soft reset\n");
> +
> +	writel(ack_sel, av1e_reg(core, AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW));
> +	writel(0, av1e_reg(core, AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW));
> +
> +	return ret;
> +}

[Severity: Medium]
Does av1e_vpu_soft_reset() need to poll
AV1E_NOC_AV1E_AON_NOC_RESET_ACK_LOW for AV1E_RSTACK to clear before
clearing ACKSEL?

Writing ack_sel to deassert RSTREQ and immediately writing 0 skips waiting
for the AON NOC reset release handshake to finish, unlike the four-phase
handshake in iris_vpu3_power_off_hardware().  Clocks and power domains can
then be cut while the reset release is still in flight, risking a stuck
NOC state on the next boot.

[ ... ]

> +int av1e_vpu_deinit_vpu(struct av1e_core *core)
> +{
> +	av1e_vpu_int_clear(core);
> +	av1e_vpu_int_disable(core);
> +	av1e_vpu_int_mask(core);
> +
> +	return av1e_vpu_soft_reset(core);
> +}

[Severity: Medium]
Is the interrupt teardown order inverted in av1e_vpu_deinit_vpu() and
av1e_vpu_int_clear()?

av1e_vpu_deinit_vpu() clears interrupts before disabling the VPU interrupt
and masking the TOP wrapper interrupt while the VCPU is still running,
which contradicts the commit message ("mask and clear the VPU interrupt")
and leaves a window for a new interrupt to latch before masking.

Inside av1e_vpu_int_clear(), the outer TOP wrapper interrupt is also
cleared before the inner Wave6 VINT source
(AV1E_CONTROL_REG_VPU_VINT_REASON_CLR and
AV1E_CONTROL_REG_VPU_VINT_CLEAR).  Because the wrapper IRQ is level-high,
clearing the outer register first allows the still-asserted Wave6 line to
keep or immediately re-latch the TOP status; additionally,
AV1E_CONTROL_REG_VPU_VINT_REASON_CLR only clears CMD_DONE_BMSK rather than
all pending reason bits.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h=
 b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
> index c6e88d41eecbd..f95ee940640a5 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
> +++ b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h

[ ... ]

> +#define AV1E_CONTROL_REG_RET_PRODUCT_NAME		(AV1E_WRAPPER_TOP_PS_AV1E_BAS=
E + 0x90)
> +#define AV1E_CONTROL_REG_RET_PRODUCT_NAME_BMSK		0xf
> +#define AV1E_CONTROL_REG_RET_PRODUCT_VERSION		(AV1E_WRAPPER_TOP_PS_AV1E_=
BASE + 0x94)
> +#define AV1E_CONTROL_REG_RET_PRODUCT_VERSION_BMSK	0xf

[ ... ]

> +#define AV1E_GET_VPU_INFO_RET_PRODUCT_NAME		(AV1E_WRAPPER_TOP_PS_AV1E_BA=
SE + 0x304)
> +#define AV1E_GET_VPU_INFO_RET_PRODUCT_NAME_BMSK		0xf
> +#define AV1E_GET_VPU_INFO_RET_PRODUCT_VERSION		(AV1E_WRAPPER_TOP_PS_AV1E=
_BASE + 0x308)
> +#define AV1E_GET_VPU_INFO_RET_PRODUCT_VERSION_BMSK	0xf

[Severity: Low]
Do these 0xf masks truncate the product name and version registers?

In drivers/media/platform/chips-media/wave5/wave5-hw.c
(setup_wave5_properties()), RET_PRODUCT_NAME is a 32-bit 4-byte ASCII
identifier and RET_PRODUCT_VERSION is a full 32-bit register.  Masking
both CONTROL_REG_RET_PRODUCT_* and GET_VPU_INFO_RET_PRODUCT_* with 0xf in
av1e_vpu_init_vpu() and av1e_vpu_get_vpu_info() discards bits 31..4 in
core->vpu_info and the boot logs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D11
