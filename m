Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603149;
	b=ZqUoyGLx/U3WfWHzfXULV54hCjZBroSBcAmkcjjjTKhVoBU6/IgzMJnRi8jG41/2jONC
	 4vi2XZNRFIwgR5G7iobxE6/nbC2WxTuNDKGAMxuAcPxTwSKkJ425/ye7OzMAVNDtOKPnR
	 hUH4JRnU6O93xzTrzxyxVpoeyefpXemieBspKAKE/qRY+NdyYyRfTfuJEDLpfnBe1fTV6
	 sI58yn5yoAuY5jK9aQLY0xEZQ+S2fqVOLbYGec4HfpQH3NPJRPkl5BVefFuzmV1Y2Vx6x
	 v67MGpMGJ2LeadnRgaBUDqbNdNVKsUGPzjHkXSqRsp8F4RF5HdZl88hDTGaQQcl9lew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603149;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EGFtWKuOUcbSMKsjrR1C098CBHYGlIwSUQjJVry/6jA=;
	b=UsaI1oYarov2f+lhfhHY3UyPLGS+sSSZ2x4w7T4ZnjEP2xHNTo3dGzm2ntVLDwuAyOw0
	 KMLMj9vPqsdWvizI25S6tfD0KrMSjnQhiR7eyXGWkqrxuqhZcqMObGHOJrTW3GGyOSKoM
	 WNXyKx+sZHnPda9I/tElu0Pz03+p32T5Hp9jeXaKD7OTZBgLIp73MHXgXC8DjBl6SdONt
	 v5JlWKgjv5nwdZcLR/+wPp80i5E5C6L+WzR/1ebpbUsjW1E2+M2TrurxaqVaOyLtxsEt9
	 QfV4PGS+Yo5IBf7Q7f6xIsdMZ66BS1qbdVQ/sChgnC0OUXEZ778QHBocb/01L7nXdhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DahSFDpd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B1E606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DahSFDpd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313941F000E4;
	Fri, 18 Dec 2026 14:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603148;
	bh=EGFtWKuOUcbSMKsjrR1C098CBHYGlIwSUQjJVry/6jA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DahSFDpdoqXI1Kg0RC43OeFOUOyKQxcqDhSHuGrpT45aeM/qJX48vutaBmUSi41Yt
	 se/RN2uTZn9xg01jEA1I4mSzSSwpMwkIfTKNM/U6x+i7Pg9ocKtApagHzpVWKvjP0O
	 1VvdHsAjjMsON9ECyL8GHMmjAj9CN0UooxVAKiIakgq55jXIITFLxfQHHwhD76Hauv
	 vSP7NgLzdSRr7fO5FaWMK5w9OCzrvtfCims8Q6wS7aptstVPea+tbpO3quFV7IsscY
	 1KnGgrM+rrFHihtuKHolgxnracwAshwE1gKRvqmfxeYoO772RREEQKjnVLb4RgZTQ8
	 hnQf+BKbgbxOg==
Message-ID: <sashiko-outbox-277873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/20] drm/meson: describe SoC-specific VPU pipelines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-18-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-18-f693ed1dc1d9@amlogic.com>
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
Date: Fri, 18 Dec 2026 14:12:27 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/meson: missing MESON_VD_AFBC variant caps breaks VD1 AFBC
  routing
- [High] drm/meson: uninitialized osd1_blk0_cfg[0] used in
  meson_osd_mif_setup() on AFBC
- [High] drm/meson: g12_pipe_desc omits existing G12A OSD2 overlay plane
- [High] drm/meson: missing gxl_vpu_data and GXBB/GXL OSD1 MIF variant
  differentiation
- [High] drm/meson: unconditional MESON_OSD_AFBC skips enable/disable on
  AFBC switch
- [High] drm/meson: unconditional MESON_VD1_MIF sets VD_ENABLE for AFBC
  video frames
- [High] drm/meson: shared MESON_POSTBLEND breaks VD1-only enable and
  mode sizing
- [High] drm/meson: shared MESON_POSTBLEND skips G12A disable when all
  planes turn off
- [High] drm/meson: GXBB/GXM OSD1 MIF wired to G12A-only FIFO settings
  and registers
--

commit 3ed2fa1373a19f5f1c19f3ec3b238c86d3a36f4b
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: describe SoC-specific VPU pipelines

This commit adds drivers/gpu/drm/meson/meson_vpu_data.c to define the
available VPU hardware blocks, per-SoC block variants, and pipeline
topologies for GXBB, GXM, and G12A/G12B/SM1.

> diff --git a/drivers/gpu/drm/meson/meson_vpu_data.c b/drivers/gpu/drm/mes=
on/meson_vpu_data.c
> new file mode 100644
> index 0000000000000..9384e0494deab
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/meson_vpu_data.c
> @@ -0,0 +1,202 @@

[ ... ]

> +const struct meson_vpu_block_desc meson_blocks[MESON_MAX_BLOCK] =3D {
> +	[MESON_OSD1_MIF] =3D {
> +		.id =3D MESON_OSD1_MIF,
> +		.type =3D MESON_BLOCK_OSD_MIF,
> +		.index =3D 0,
> +		.name =3D "osd1-mif",
> +		.ops =3D &meson_osd_mif_ops,
> +	},

[Severity: High]
Does wiring MESON_OSD1_MIF to meson_osd_mif_ops misconfigure OSD1 on GXBB,
GXL, and GXM?

meson_osd_mif_init() unconditionally writes G12A-only FIFO settings
(VIU_OSD_BURST_LENGTH_32 | VIU_OSD_HOLD_FIFO_LINES(31)) instead of the
VIU_OSD_BURST_LENGTH_64 | VIU_OSD_HOLD_FIFO_LINES(4) required on non-G12A
SoCs, and accesses G12A-only registers OSD_PATH_MISC_CTRL and
VIU_OSD1_MALI_UNPACK_CTRL.  meson_osd_mif_setup() also unconditionally writ=
es
OSD_PATH_MISC_CTRL on every linear frame.

[ ... ]

> +static const struct meson_vpu_block_variant gxbb_variant[MESON_MAX_BLOCK=
] =3D {
> +	[MESON_OSD1_MIF] =3D { },
> +	[MESON_POSTBLEND] =3D {
> +		.caps =3D BIT(CAP_VPP_BLEND) | BIT(CAP_VPP_BLEND_GXBB),
> +	},
> +};
> +
> +static const struct meson_vpu_block_variant gxm_variant[MESON_MAX_BLOCK]=
 =3D {
> +	[MESON_OSD1_MIF] =3D {
> +		.caps =3D BIT(CAP_OSD_AFBCD) | BIT(CAP_OSD_AFBCD_GXM),
> +	},
> +	[MESON_OSD_AFBC] =3D {
> +		.caps =3D BIT(CAP_OSD_AFBCD) | BIT(CAP_OSD_AFBCD_GXM),
> +	},
> +	[MESON_POSTBLEND] =3D {
> +		.caps =3D BIT(CAP_VPP_BLEND) | BIT(CAP_VPP_BLEND_GXBB),
> +	},
> +};
> +
> +static const struct meson_vpu_block_variant g12_variant[MESON_MAX_BLOCK]=
 =3D {
> +	[MESON_OSD1_MIF] =3D {
> +		.caps =3D BIT(CAP_OSD_AFBCD) | BIT(CAP_OSD_AFBCD_G12A),
> +	},
> +	[MESON_OSD_AFBC] =3D {
> +		.caps =3D BIT(CAP_OSD_AFBCD) | BIT(CAP_OSD_AFBCD_G12A),
> +	},
> +	[MESON_VD1_MIF] =3D {
> +		.reg_offset =3D 0x17b0,
> +	},
> +	[MESON_VD1_SCALER] =3D {
> +		.reg_offset =3D 0x17b0,
> +	},
> +	[MESON_POSTBLEND] =3D {
> +		.caps =3D BIT(CAP_VPP_BLEND) | BIT(CAP_VPP_BLEND_G12A),
> +	},
> +};

[Severity: High]
Are [MESON_VD_AFBC] entries missing from gxbb_variant, gxm_variant, and
g12_variant?

Without them, MESON_VD_AFBC has caps set to 0 on every SoC, so both routing
checks in meson_vd_afbc_setup() are never taken:

drivers/gpu/drm/meson/blocks/meson_video_afbc.c:meson_vd_afbc_setup() {
    ...
	if (block->variant->caps & BIT(CAP_VPP_BLEND_G12A))
		meson_rdma_write_register(rdma_channel,
					  VD1_AFBCD0_MISC_CTRL,
					  VD1_AXI_SEL_AFBC |
					  AFBC_VD1_SEL);
	if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB))
		meson_rdma_write_register_bits(rdma_channel,
					       VIU_CTRL0_AFBC_TO_VD1,
					       VIU_CTRL0_AFBC_TO_VD1,
					       VIU_MISC_CTRL0);
    ...
}

As a result, Amlogic FBC video scanout on VD1 cannot be routed to VD1 or
cleared when returning to linear framebuffers on any supported SoC.

[Severity: High]
Does enabling CAP_OSD_AFBCD for MESON_OSD1_MIF in gxm_variant and g12_varia=
nt
expose an uninitialized osd1_blk0_cfg[0] in meson_osd_mif_setup()?

When an ARM AFBC framebuffer is committed on OSD1, osd1_blk0_cfg[0] is
bitwise-ORed without ever being initialized:

drivers/gpu/drm/meson/blocks/meson_osd_mif.c:meson_osd_mif_setup() {
    ...
	if (osd1_afbcd) {
		if (block->variant->caps & BIT(CAP_OSD_AFBCD_G12A)) {
			...
			osd1_blk0_cfg[0] |=3D OSD_ENDIANNESS_BE | OSD_MALI_SRC_EN | osd_blk_mode;
			...
		} else if (block->variant->caps & BIT(CAP_OSD_AFBCD_GXM)) {
			osd1_ctrl_stat2 |=3D OSD_DPATH_MALI_AFBCD;
			osd1_blk0_cfg[0] |=3D OSD_ENDIANNESS_LE;
		}
	}
    ...
}

Those indeterminate stack bits are then written to VIU_OSD1_BLK0_CFG_W0 via
RDMA, corrupting OSD1 block control settings and breaking AFBC scanout.

> +static const enum meson_vpu_block_id osd_plane_blocks[] =3D {
> +	MESON_OSD1_MIF,
> +	MESON_OSD_AFBC,
> +	MESON_OSD1_SCALER,
> +	MESON_OSDBLEND,
> +};

[Severity: High]
Does unconditionally including MESON_OSD_AFBC in osd_plane_blocks break
switching OSD1 between linear and AFBC framebuffers while the plane stays
active?

meson_vpu_pipeline_build_block_mask() sets BIT_ULL(MESON_OSD_AFBC) whenever
plane 0 is enabled, so neither enable_block nor disable_block runs across
linear-to-AFBC or AFBC-to-linear commits.  On GXM, OSD1_AFBCD_ENABLE is
never set on linear-to-AFBC transitions or cleared on AFBC-to-linear
transitions, and on G12A VIU_OSD1_MALI_UNPACK_EN in VIU_OSD1_MALI_UNPACK_CT=
RL
is never cleared when leaving AFBC.

> +static const enum meson_vpu_block_id video_plane_blocks[] =3D {
> +	MESON_VD1_MIF,
> +	MESON_VD_AFBC,
> +	MESON_VD1_SCALER,
> +};

[Severity: High]
Does pairing MESON_VD1_MIF with MESON_VD_AFBC in video_plane_blocks leave
VD_ENABLE set when enabling VD1 with an Amlogic FBC framebuffer?

When plane 1 transitions from disabled to enabled with an FBC framebuffer,
meson_vd_mif_setup() clears VD1_IF0_GEN_REG so the linear MIF stays off, but
meson_vpu_pipeline_atomic_commit() then runs meson_vd_mif_enable(), which
unconditionally sets VD_ENABLE in VD1_IF0_GEN_REG.  Enabling both the linear
MIF and AFBC decoder simultaneously corrupts the FBC video frame.

> +static const struct meson_vpu_plane_desc meson_plane_descs[] =3D {
> +	{
> +		.plane_index =3D 0,
> +		.blocks =3D osd_plane_blocks,
> +		.num_blocks =3D ARRAY_SIZE(osd_plane_blocks),
> +	},
> +	{
> +		.plane_index =3D 1,
> +		.blocks =3D video_plane_blocks,
> +		.num_blocks =3D ARRAY_SIZE(video_plane_blocks),
> +	},
> +};

[Severity: High]
Does meson_plane_descs omit the G12A OSD2 overlay plane (plane_index 2)?

meson_drv_bind_master() registers OSD2 as a third plane on G12A, but neither
meson_plane_descs nor g12_block_ids includes it.  Because
meson_vpu_pipeline_build_block_mask() only enables blocks for plane indices
present in desc->planes[], atomic commits on OSD2 program no hardware block=
s.

> +static const enum meson_vpu_block_id meson_common_blocks[] =3D {
> +	MESON_POSTBLEND,
> +};

[Severity: High]
Can sharing MESON_POSTBLEND in meson_common_blocks break VD1-only commits
when OSD1 (plane 0) is disabled?

When transitioning from no active planes to VD1-only,
meson_vpu_pipeline_atomic_commit() runs meson_vpp_blend_setup() and then
meson_vpp_blend_enable().  On GXBB and GXM, meson_vpp_blend_enable()
unconditionally re-enables VPP_OSD1_POSTBLEND in VPP_MISC, undoing
meson_vpp_blend_setup()'s clear.  On all SoCs, both callbacks also read
mode_width and mode_height from inactive plane_info[0], programming zero or
stale postblend dimensions and underflowing (mode_width - 1) and
(mode_height - 1) on G12A.

[Severity: High]
When the last active plane turns off on G12A, does removing MESON_POSTBLEND
from new_st->block_mask leave G12A postblend sources enabled?

When plane_mask becomes 0, meson_vpu_pipeline_atomic_commit() skips
meson_vpp_blend_setup() and only calls meson_vpp_blend_disable().  Because
meson_vpp_blend_disable() only handles CAP_VPP_BLEND_GXBB and has no
CAP_VPP_BLEND_G12A branch, VD1_BLEND_SRC_CTRL and OSD1_BLEND_SRC_CTRL are
never cleared on plane disable or CRTC teardown.

[ ... ]

> +const struct meson_vpu_data gxbb_vpu_data =3D {
> +	.pipelines =3D &gxbb_pipe_desc,
> +	.num_pipelines =3D 1,
> +	.variants =3D gxbb_variant,
> +};
> +
> +const struct meson_vpu_data gxm_vpu_data =3D {
> +	.pipelines =3D &gxbb_pipe_desc,
> +	.num_pipelines =3D 1,
> +	.variants =3D gxm_variant,
> +};

[Severity: High]
Is a separate gxl_vpu_data and GXBB/GXL differentiation for MESON_OSD1_MIF
missing here?

meson_drv.c supports four SoC variants (GXBB, GXL, GXM, and G12A), and
gxbb_variant leaves MESON_OSD1_MIF empty.  In meson_plane_atomic_update(),
GXBB needs OSD_OUTPUT_COLOR_RGB set in VIU_OSD1_BLK0_CFG_W0 for its non-HDR
RGB2YUV converter while GXL and GXM do not, and GXL and GXM require
meson_viu_osd1_reset() before enabling OSD1 while GXBB does not.  Aliasing
GXL onto gxbb_vpu_data breaks OSD1 color output on GXBB and skips the
required OSD1 reset on GXL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D18
