Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602698;
	b=yTJn9di/JkBOz3C8kl2dGaStFVr10jBmnhUwiQHtVrVnFPA3lnDpIwj3SGrg+KH50+rR
	 byn+i+oVYMhg601/eMoBQgrbmmGG1dSYgN151IfZQjfDXwWW/tcX6pkrkAtf63dZm28V2
	 jqRv8tUyOC/8BDv7YLduKSMRqqUiWPwlsjF4wni1YyIS7AhEEvoB28qqLLCNFtmKzdPiN
	 2lRtx5PNacGnRck3jswz1NhnQTjT3EUxTI3xS0fbpCqd9LMCXXfhC/a6ZT97rD57CN4Rn
	 98QZdDtKiyuEXb/RfFqG/3gL7nlMoGOC18BTjCFh7+aitXGUyLD4hJN+KZXNevVHX1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YUGs0ZaNfCH0VNCVul5FpJftPTuLRppdKbdTmRyGY9g=;
	b=jD0600t2dt47scYFgGXHZTDL6plxgDN1AHjWoWETCxC//bJE802bEy8eDNuEZ5UK3Q3U
	 pnpm33UE3K7iE9G4u1pwe2OE8NSrsIySWZKHunB5afXackyqU7pdTlAXbHu2BdF+E9GAm
	 vlYxJzgf3MTlG7WNIsGMKPkrNQuvlec8XqE96ooa6909gmAnjl//CDOVHyxg+xPyrHBPi
	 TNAi+nlo4ykoaPBGFMnkZrytVpnc7ZRLi/E34Mbo1vjIvMoSzIVuWJ5kXIZpjHBHptZ4m
	 +qnynwbPb6xEv0dP2Me1d49i9XR/iHHAyirxze7pk8mcumXu7JD38PEAwgZXOMD1zVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAV1imEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C99606A33F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAV1imEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8571F000DB;
	Fri, 18 Dec 2026 14:04:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602697;
	bh=YUGs0ZaNfCH0VNCVul5FpJftPTuLRppdKbdTmRyGY9g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dAV1imEWTw1IJOUFh9dRHgLnSm8gSqJRNHs5PIxJEcIARypYzGF91wRyoGTLy+ziP
	 6IY7Jebr55PhMzglqUwKT/Ez/QMCeeP4h+K3OrJrEV2DzhAaNQ3YgOD3HdZ7OTbNKJ
	 tEeywrW+CRT91Bpgigrp46L7unUDdHZ/PXdgxZbM/EDc5aazU9L7JpcokoD4TQqc+X
	 +MoZS8blUCaj52hDs+YFYQb7ZuH7M4uHKj+1bsAvNghIKfm1pMSUhZvMPkcY3b/IIP
	 A33+t99wiQQ3ozC1IBbixlG1HcBEoTS39YYbeYdhxFh7KWX0+TuqFSCLVJbOlilwik
	 y2qDENeyM2lzg==
Message-ID: <sashiko-outbox-277854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/20] drm/meson: add OSD AFBC block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-11-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-11-f693ed1dc1d9@amlogic.com>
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
Date: Fri, 18 Dec 2026 14:04:57 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/meson: broken linear/AFBC transitions in OSD AFBC
  setup_block()
- [High] drm/meson: hardcoded 32-line height alignment in
  g12a_osd_afbc_setup()
- [High] drm/meson: dropped RDMA writes and reset pulse in OSD AFBC
  init_block()
- [High] drm/meson: missing GXM VIU_MISC_CTRL1 setup in meson_osd_afbc
- [High] drm/meson: missing VIU_SW_RESET and VSYNC replay in
  meson_osd_afbc
- [Medium] drm/meson: RDMA coalescing drops VIU_SW_RESET pulse in
  g12a_osd_afbc_init()
- [Medium] drm/meson: missing fini_block teardown in meson_osd_afbc_ops
- [Low] drm/meson: duplicated VPU_MAFBC enable/swap writes in
  g12a_osd_afbc_setup()
--

commit 1135566513658e063b6fcb618a471af609e0ee84
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: add OSD AFBC block

This commit adds the OSD AFBC decoder block, moving the GXM and G12A AFBC
initialization, format configuration, and hardware control operations into
a common block operation interface.

> diff --git a/drivers/gpu/drm/meson/blocks/meson_osd_afbc.c b/drivers/gpu/=
drm/meson/blocks/meson_osd_afbc.c
> new file mode 100644
> index 0000000000000..4d6fc4e5a048f
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/blocks/meson_osd_afbc.c

[ ... ]

> +static void gxm_osd_afbc_init(struct meson_vpu_block *block,
> +			      struct meson_vpu_pipeline *pipe)
> +{
> +	meson_rdma_write_register(pipe->rdma_handle, OSD1_AFBCD_ENABLE, 0);
> +}

[Severity: High]
Are the register writes queued by gxm_osd_afbc_init() and
g12a_osd_afbc_init() ever flushed to hardware?

meson_vpu_pipeline_init_block() calls init_block() directly without
starting or submitting an RDMA transfer.  On the first atomic commit,
meson_vpu_pipeline_atomic_commit() calls meson_rdma_start(), which resets
the pending RDMA buffer and discards all writes queued during
init_block().

As a result, none of the probe-time AFBC initialization writes (including
MALI_AFBCD_MANUAL_RESET in MALI_AFBCD_TOP_CTRL and the reset/disable
writes) reach the hardware.

[ ... ]

> +static void gxm_osd_afbc_setup(struct meson_vpu_block *block,
> +			       struct meson_vpu_pipeline_state *pipe_st)
> +{
> +	u32 conv_lbuf_len, mode;
> +	struct meson_rdma_channel *channel;
> +	struct meson_vpu_plane_info *plane_info =3D &pipe_st->plane_info[0];
> +	struct drm_framebuffer *fb =3D plane_info->fb;
> +
> +	if (!(fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
> +	    || !plane_info->enable)
> +		return;

[Severity: High]
Can switching an active OSD1 plane between linear and AFBC framebuffers
leave the AFBC decoder in the wrong state?

meson_vpu_pipeline_build_block_mask() includes MESON_OSD_AFBC whenever
plane 0 is enabled, regardless of fb->modifier.  When OSD1 stays enabled
across a linear/AFBC switch, MESON_OSD_AFBC stays set in both old and new
block masks, so meson_vpu_pipeline_atomic_commit() skips enable_block()
and disable_block() and only calls setup_block().

On GXM, gxm_osd_afbc_setup() never sets OSD1_AFBCD_ENABLE on a
linear-to-AFBC switch, and returns early here without clearing
OSD1_AFBCD_ENABLE on an AFBC-to-linear switch.  On G12A,
g12a_osd_afbc_setup() clears VPU_MAFBC_SURFACE_CFG on an AFBC-to-linear
switch, but leaves VIU_OSD1_MALI_UNPACK_EN enabled in
VIU_OSD1_MALI_UNPACK_CTRL during subsequent linear scanout.

[ ... ]

> +	/* Enable Mali AFBC Unpack */
> +	meson_rdma_write_register(channel, OSD1_AFBCD_MODE, mode);

[Severity: High]
Does GXM AFBC setup omit programming MALI_AFBC_MISC in VIU_MISC_CTRL1?

On GXM, routing OSD1 through the AFBC decoder requires setting
FIELD_PREP(MALI_AFBC_MISC, 0x90) in VIU_MISC_CTRL1 when enabling AFBC and
clearing it to 0x00 when disabling, as meson_viu_gxm_enable_osd1_afbc()
and meson_viu_gxm_disable_osd1_afbc() do.  Neither gxm_osd_afbc_setup()
nor gxm_osd_afbc_disable() (or any other pipeline block) writes
VIU_MISC_CTRL1, leaving the GXM AFBC data path unconfigured.

[ ... ]

> +static void g12a_osd_afbc_init(struct meson_vpu_block *block,
> +			       struct meson_vpu_pipeline *pipe)
> +{
> +	struct meson_rdma_channel *rdma_channel;
> +
> +	rdma_channel =3D pipe->rdma_handle;
> +
> +	meson_rdma_write_register_bits(rdma_channel,
> +				       MALI_AFBCD_MANUAL_RESET,
> +				       MALI_AFBCD_MANUAL_RESET,
> +				       MALI_AFBCD_TOP_CTRL);

[Severity: High]
With MALI_AFBCD_MANUAL_RESET enabled on G12A, does AFBC scanout break
without per-frame VIU_SW_RESET pulses and per-VSYNC replay?

In manual reset mode, G12A MAFBC requires pulsing
VIU_SW_RESET_G12A_AFBC_ARB | VIU_SW_RESET_G12A_OSD1_AFBCD before every
AFBC setup and on disable, as well as replaying the reset, surface
configuration, and VPU_MAFBC_DIRECT_SWAP on every VSYNC even for a static
framebuffer.  Neither g12a_osd_afbc_setup() nor g12a_osd_afbc_disable()
pulses VIU_SW_RESET, and meson_rdma_irq() stops the RDMA channel after a
single VSYNC trigger while VPU_MAFBC_SURFACE_CFG does not enable
continuous decoding.

Similarly, gxm_osd_afbc_setup() and gxm_osd_afbc_disable() omit the
VIU_SW_RESET_OSD1_AFBCD reset pulse that meson_gxm_afbcd_reset() performs
on GXM.

[ ... ]

> +	meson_rdma_write_register(rdma_channel, VIU_SW_RESET,
> +				  VIU_SW_RESET_G12A_AFBC_ARB |
> +				  VIU_SW_RESET_G12A_OSD1_AFBCD);
> +	meson_rdma_write_register(rdma_channel, VIU_SW_RESET, 0);

[Severity: Medium]
Does meson_rdma_write_register() coalesce these two VIU_SW_RESET writes
and drop the reset pulse?

meson_rdma_write_register() looks up reg in buf->reg_map and overwrites
entry->val in place when an entry already exists, so the second write
replaces the reset assertion with 0 instead of appending a second RDMA
descriptor.  Pulsing a register over RDMA requires
meson_rdma_append_register() (or direct MMIO writes during init).

[ ... ]

> +	meson_rdma_write_register(rdma_channel,
> +				  VPU_MAFBC_BUFFER_HEIGHT_S0,
> +				  ALIGN(fb->height, 32));

[Severity: High]
Should VPU_MAFBC_BUFFER_HEIGHT_S0 use fb_to_afbc_fb(fb)->aligned_height
instead of hardcoding ALIGN(fb->height, 32)?

drm_gem_fb_afbc_init() aligns height to the superblock height (16 for
16x16, 8 for 32x8, or 128/64 when AFBC_FORMAT_MOD_TILED is set) and
validates the GEM buffer size against that value.  For a 1280x720 untiled
16x16 framebuffer, ALIGN(720, 32) programs 736 instead of 720, causing
out-of-bounds DMA reads past the validated buffer and display corruption;
for tiled AFBC framebuffers it under-aligns the required 64- or 128-line
height.

[ ... ]

> +	meson_rdma_write_register(rdma_channel, VPU_MAFBC_IRQ_MASK,
> +				  VPU_MAFBC_IRQ_SURFACES_COMPLETED |
> +				  VPU_MAFBC_IRQ_CONFIGURATION_SWAPPED |
> +				  VPU_MAFBC_IRQ_DECODE_ERROR |
> +				  VPU_MAFBC_IRQ_DETILING_ERROR);
> +	meson_rdma_write_register(rdma_channel, VPU_MAFBC_SURFACE_CFG,
> +				  VPU_MAFBC_S0_ENABLE);
> +	meson_rdma_write_register(rdma_channel, VPU_MAFBC_COMMAND, 1);

[Severity: Low]
Why does g12a_osd_afbc_setup() duplicate the VPU_MAFBC enable and
direct-swap writes from g12a_osd_afbc_enable()?

Besides using the raw literal 1 instead of VPU_MAFBC_DIRECT_SWAP,
meson_rdma_write_register() updates existing entries in place at their
first insertion slot.  Queueing these writes during setup_block() pins
them ahead of the downstream scaler and blender writes in the RDMA
stream, and makes g12a_osd_afbc_enable() redundant.

[ ... ]

> +const struct meson_vpu_block_ops meson_osd_afbc_ops =3D {
> +	.init_block =3D meson_osd_afbc_init,
> +	.enable_block =3D meson_osd_afbc_enable,
> +	.disable_block =3D meson_osd_afbc_disable,
> +	.setup_block =3D meson_osd_afbc_setup,
> +	.format_mod_supported =3D meson_osd_afbc_format_mod_supported,
> +};

[Severity: Medium]
Should meson_osd_afbc_ops implement .fini_block to reset the AFBC
hardware on teardown?

meson_vpu_pipeline_destroy() and the init rollback path in
meson_vpu_pipeline_init_block() call block->ops->fini_block() to tear
down initialized blocks.  Without it, the GXM and G12A AFBC decoders are
left unreset on driver unbind or probe error rollback, regressing the
teardown previously done by meson_gxm_afbcd_exit() and
meson_g12a_afbcd_exit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D11
