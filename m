Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603026;
	b=2Xd8GWAJdhjreX+sbNk1PjRnys7Gej29moaLa60Ec2FTI3h3FkGVcktEwA3CC0117ejT
	 m2k9OBrLO8vHpYzKt548tqmmZ9MNCeCxrJdVXOdRg7dsJMB2yoYC8imv5FUm+U8zmGshU
	 ahIOAVnXjYhbQVZ2IfVq3xWQowmwyyVHFPisz2DTVcjhTWEutQDLJPcH+urJo3ChYX6+K
	 2d3YCLkRJU4WwkYFvU+SOpdjgQwnn8XnRISGgII4Q3GMPOmNrdL1MS3ruYe/E1+dRvJYh
	 fAMUXMJZWnoZpIu7TdMx/8ZQGMeOMgkkp97kitoIDNMzoXdPgJ32UjzSIwedXd1QkbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L+rQlA8mQEp8Ih29MiwNgdsDU3YTMUFBNbjH0yekxbs=;
	b=z+8oeSMGO/OEq6oixLt3r/uEuqldCbD4NoVFSINumhdn8GbtNSUuFTvKFxkkAuYZHLm+
	 s2PTyjs6IDqtmtRdK01ag1W3/RHo25YfIbEMXT9eChe1yG38kawpxMn7pZvFtg0PKhysC
	 60iuXOl+JyAdcqSz5Tnk8KfgVwOG/u3k+6R5jQr48AFaBtCd3ocp/7heWKUq95P+9sARE
	 7JLEtP7KZS1OgTMjBQ4CTF8/NVRtTF0gXF8k7bzlIJg4wk4HrowIrB9CfKf+CHdTe6VQ4
	 UvqhXPGhOyLfeT/YSSXpdzjuF1TucI0wI7fccwmww7aPRD5FWuAZt2v68Xl0b84owkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lv/WRBuB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382AF606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lv/WRBuB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418AD1F000DB;
	Fri, 18 Dec 2026 14:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603026;
	bh=L+rQlA8mQEp8Ih29MiwNgdsDU3YTMUFBNbjH0yekxbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lv/WRBuBjVhhS6Uxj8t5RcyDp0UZXZxCHElvrdzICeEZetjhNO8XyqO2nwuwUxco3
	 iVsGLgKyVcO8qP7JjreqTFofdgSz9R/X1Bea+4typMmEI795VRXXYKAOmAFHGGu3US
	 +SXze9VJf7T47bLdrcGZ8mb1bnSNUeNZ4PLBD+V2cyTKtlUH/UZs3lXPzUdLJvE6Xd
	 7jvWqq/3CIf6aqj0Xb+QmILB5cyPgN1hQdJrgOhPr7Erzvrws1rz5PMnrfM6ae5poW
	 u1IEXfXIRPGjEfZ2kzE3uvfyhVy0x5XuuicIAxCaLA6+s8btP3ATa5GRKTk6Mm5J8F
	 X340Xym/rAmsQ==
Message-ID: <sashiko-outbox-277868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/20] drm/meson: add video AFBC block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-15-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-15-f693ed1dc1d9@amlogic.com>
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
Date: Fri, 18 Dec 2026 14:10:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/meson: meson_vd_afbc_setup() checks VPP blend caps never
  set on VD AFBC
- [High] drm/meson: AFBC_ENABLE and VD_ENABLE conflict with meson_vd_mif
  callbacks
- [High] drm/meson: meson_vd_mif_enable() sets VD_ENABLE for AFBC
  framebuffers
- [Medium] drm/meson: meson_vd_afbc_setup() enables AFBC before writing
  config registers
- [Medium] drm/meson: meson_vd_afbc_disable() leaves VD1 AFBC routing
  registers set
--

commit e230d0099bc27520e71589bea0a266f88d44aeda
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: add video AFBC block

This commit introduces a dedicated video AFBC decoder block in
meson_video_afbc.c, separating video AFBC setup and disable handling from
the video memory interface and scaler implementations.

> diff --git a/drivers/gpu/drm/meson/blocks/meson_video_afbc.c b/drivers/gp=
u/drm/meson/blocks/meson_video_afbc.c
> new file mode 100644
> index 0000000000000..41a8d57c16a24
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/blocks/meson_video_afbc.c

[ ... ]

> +static void meson_vd_afbc_enable(struct meson_vpu_block *block,
> +				 struct meson_vpu_pipeline_state *pipe_st)
> +{
> +	/* setup_block programs the decoder enable and frame configuration. */
> +}

[Severity: High]
Does enabling plane 1 with an Amlogic FBC framebuffer leave both linear VD1
MIF and the AFBC decoder active at the same time?

When plane 1 transitions from disabled to enabled,
meson_vpu_pipeline_atomic_commit() runs setup_block() and then
enable_block() for both MESON_VD1_MIF and MESON_VD_AFBC.  While
meson_vd_mif_setup() leaves VD_ENABLE, VD1_IF0_CANVAS0, and
VIU_VD1_FMT_CTRL zeroed for AFBC framebuffers, meson_vd_mif_enable() from
commit "drm/meson: add video MIF block" unconditionally sets VD_ENABLE in
VD1_IF0_GEN_REG:

drivers/gpu/drm/meson/blocks/meson_video_mif.c:meson_vd_mif_enable() {
	...
	u32 reg =3D block->variant->reg_offset + VD1_IF0_GEN_REG;

	meson_rdma_write_register_bits(channel, VD_ENABLE, VD_ENABLE, reg);
}

This turns the linear VD1 memory interface back on (pointing at canvas 0)
alongside AFBC_DEC_ENABLE, breaking AFBC video overlay playback on initial
enable.  meson_vd_mif_enable() should skip setting VD_ENABLE when plane 1
uses an AFBC framebuffer.

> +
> +static void meson_vd_afbc_disable(struct meson_vpu_block *block,
> +				  struct meson_vpu_pipeline_state *pipe_st)
> +{
> +	struct meson_rdma_channel *channel =3D pipe_st->pipeline->rdma_handle;
> +
> +	meson_rdma_write_register(channel, AFBC_ENABLE, 0);
> +}

[Severity: Medium]
Should meson_vd_afbc_disable() also clear the VD1 AFBC routing registers
(VD1_AFBCD0_MISC_CTRL and VIU_CTRL0_AFBC_TO_VD1 in VIU_MISC_CTRL0)?

When plane 1 is disabled after displaying an AFBC framebuffer,
meson_vpu_pipeline_atomic_commit() invokes disable_block() and skips
setup_block().  Clearing only AFBC_ENABLE leaves the VD1 AXI and datapath
mux routed to the disabled AFBC decoder until a later non-AFBC commit runs.

[ ... ]

> +	if (vd_afbc) {
> +		meson_rdma_write_register(rdma_channel, AFBC_ENABLE,
> +					  vd_afbc_en);

[Severity: High]
Can this AFBC_ENABLE write conflict with meson_vd_mif_setup() in the shared
RDMA command stream?

meson_vd_mif_setup() unconditionally writes AFBC_ENABLE =3D 0 before
VD1_IF0_GEN_REG even for AFBC framebuffers.  Because
meson_rdma_write_register() updates an existing buf->reg_map entry in place
at its original index, this write mutates that earlier RDMA slot, enabling
AFBC before VD1_IF0_GEN_REG disables linear VD1 MIF (and if block order
were reversed, meson_vd_mif_setup() would overwrite AFBC_ENABLE back to 0).

In addition, on a disabled-to-enabled transition with an AFBC framebuffer,
meson_vd_mif_enable() runs after setup_block() and unconditionally sets
VD_ENABLE in VD1_IF0_GEN_REG, turning linear VD1 MIF back on while AFBC is
active.

> +		if (block->variant->caps & BIT(CAP_VPP_BLEND_G12A))
> +			meson_rdma_write_register(rdma_channel,
> +						  VD1_AFBCD0_MISC_CTRL,
> +						  VD1_AXI_SEL_AFBC |
> +						  AFBC_VD1_SEL);
> +		if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB))
> +			meson_rdma_write_register_bits(rdma_channel,
> +						       VIU_CTRL0_AFBC_TO_VD1,
> +						       VIU_CTRL0_AFBC_TO_VD1,
> +						       VIU_MISC_CTRL0);
> +	} else {
> +		meson_rdma_write_register(rdma_channel, AFBC_ENABLE, 0);
> +		if (block->variant->caps & BIT(CAP_VPP_BLEND_G12A))
> +			meson_rdma_write_register(rdma_channel,
> +						  VD1_AFBCD0_MISC_CTRL, 0);
> +		if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB))
> +			meson_rdma_write_register_bits(rdma_channel,
> +						       VIU_CTRL0_AFBC_TO_VD1,
> +						       0, VIU_MISC_CTRL0);
> +		return;
> +	}

[Severity: High]
Are CAP_VPP_BLEND_G12A and CAP_VPP_BLEND_GXBB ever set on the MESON_VD_AFBC
block variant?

Those capability bits belong to MESON_POSTBLEND in the SoC variant tables,
while MESON_VD_AFBC is left with caps =3D 0.  As a result, neither
VD1_AFBCD0_MISC_CTRL nor VIU_CTRL0_AFBC_TO_VD1 in VIU_MISC_CTRL0 is ever
programmed on any supported SoC, breaking VD1 AFBC routing.  Dedicated VD
AFBC capability flags should be defined and populated for MESON_VD_AFBC.

> +
> +	meson_rdma_write_register(rdma_channel, AFBC_HEAD_BADDR,
> +				  vd_afbc_head_addr);
> +	meson_rdma_write_register(rdma_channel, AFBC_BODY_BADDR,
> +				  vd_afbc_body_addr);
> +	meson_rdma_write_register(rdma_channel, AFBC_MODE, vd_afbc_mode);
> +	meson_rdma_write_register(rdma_channel, AFBC_DEC_DEF_COLOR,
> +				  vd_afbc_dec_def_color);
> +	meson_rdma_write_register(rdma_channel, AFBC_CONV_CTRL,
> +				  vd_afbc_conv_ctrl);
> +	meson_rdma_write_register(rdma_channel, AFBC_VD_CFMT_CTRL,
> +				  vd_afbc_vd_cfmt_ctrl);

[Severity: Medium]
Is it safe to write AFBC_ENABLE and switch the VD1 AFBC routing mux before
programming AFBC_HEAD_BADDR, AFBC_BODY_BADDR, AFBC_MODE, and the other AFBC
configuration registers?

In the legacy meson_crtc_irq() path, AFBC_HEAD_BADDR and AFBC_BODY_BADDR
are written before AFBC_ENABLE, and VD1_AFBCD0_MISC_CTRL or VIU_MISC_CTRL0
is deferred until after all AFBC and scaler registers are configured.  When
RDMA replays this sequence at VSYNC, activating the decoder and mux before
the base addresses and mode are updated risks stale or zero DMA fetches and
corrupted frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D15
