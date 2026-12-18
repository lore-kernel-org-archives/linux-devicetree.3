Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602387;
	b=YUMlXpzUphGVgJ8n2qQOyDvvYgln+zrGA+RfMnXQ+8UjXfMsUXF3WPk1zaC/lctLAJhI
	 TUy8z2YVpdrqT5IV4bYYaeOn66PAEwM8tGgvmD4aB2QkG55yO73g9Qxf5d8npX97XsSBE
	 xcV9qnoxJQj1KsKvNQCO0ZD6mSZ/DEhJoquSlcrh4FlDkSv6Q3NzGcXlxCQ4EH9f8CM9j
	 eKqF6pVR6NXna04U/M7mZ6gWCboCS1vJdqSI3br+vfFEdPO5QD1PkQ73ApayWlsTRpyx7
	 zG2aWaOU0ka4FU1JCul6CGCCeAGWu0OkK0UHQ1i5gRajuspxgXJZ0LA+hbaUM3BOQFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L7LIS6Azi5ImQS2S95nOTti6UUISvX5YTC4KT5pBhWI=;
	b=z/Z+WiYbx7npET+OqG14DZGzWkuhaMFKbJrX/JX2UHu3T+Ctg/IyZ6sVCBwOYG7vUiiE
	 W18noSfwWd1Hk1wacvsynuvkVQi73LAdNB1lW8aZm9asWIrbXzocQVfeGSSW4P4uAyk6k
	 ubYdfHlQ0YSNCQeNunBKVa6j8mfRWjh2pxBicQcjiZTawpP9+DxdQQzJ64RdVM65HPPTw
	 vgVo12sNs3kgrZskjxI1UiV9iKjNDgs1APkvmqRNFjfM7zblRDrydQywTDirHiLr856ZH
	 m+EPJqtcP9e0xYFO0gkrYD2DvxTOLkIc7rZz+Co54BqFmd1z9wQgw7Hg/5WIXJeAf5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMm+SQQN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6AB606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMm+SQQN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2410A1F000DB;
	Fri, 18 Dec 2026 13:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602387;
	bh=L7LIS6Azi5ImQS2S95nOTti6UUISvX5YTC4KT5pBhWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VMm+SQQNHIDM09CYeQ3LW4BQXolvAyQL2lCvln/alRlySdlRl6CGf3RAz54DOCrCF
	 K8MW0pQOA7K0NpxtraX3UItoLeuN/u4uS3oKTVQTrK5y7cXst8MdLKMYbD/CGJrv1k
	 e75jdOHQWoGcwykdm8oRS98x3fGAxj8M/4P95fKsum4g8qBP7FBfQxIc5uGvHpWmvt
	 wOjxSTzhiOIR676RMizVU6AW/kZsGu/tF6VmvWx+8QH13q1xj71N3Co/1LRLjmLJ5l
	 myl8AgoKbbnibajhJGasDGjfGpffu1vZ9a6oC3ohGKQ2fof7y8sQEnY5Ka2jQR1NsN
	 EN+pTIJBGvVyQ==
Message-ID: <sashiko-outbox-277829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/20] drm/meson: introduce VPU block definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-6-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-6-f693ed1dc1d9@amlogic.com>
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
Date: Fri, 18 Dec 2026 13:59:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/meson: missing GXL SoC VPU data declaration in
  meson_block.h
- [Medium] drm/meson: missing OSD2 block ID in enum meson_vpu_block_id
  for G12A
- [Low] drm/meson: redundant ops pointer and contradictory block struct
  layout
- [Low] drm/meson: unprefixed global vpu_data symbols and CAP_* enum
  values
- [Low] drm/meson: missing locking and ownership docs on new VPU block
  API
--

commit 028632c6f3ac08a6e0ec408a270d34ce2ae69c77
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: introduce VPU block definitions

This commit adds drivers/gpu/drm/meson/meson_block.h to define the VPU
block IDs, types, capabilities, operation callbacks, and descriptor
structures for the Meson display pipeline.

> diff --git a/drivers/gpu/drm/meson/meson_block.h b/drivers/gpu/drm/meson/=
meson_block.h
> new file mode 100644
> index 0000000000000..c8756956c1fd4
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/meson_block.h
> @@ -0,0 +1,135 @@

[ ... ]

> +enum meson_vpu_block_id {
> +	MESON_OSD1_MIF,
> +	MESON_OSD_AFBC,
> +	MESON_OSD1_SCALER,
> +	MESON_OSDBLEND,
> +	MESON_VD1_MIF,
> +	MESON_VD_AFBC,
> +	MESON_VD1_SCALER,
> +	MESON_POSTBLEND,
> +	MESON_MAX_BLOCK,
> +};

[Severity: Medium]
Does enum meson_vpu_block_id need an entry for OSD2 on G12A?

G12A creates a second RGB overlay plane via meson_plane_create(priv, 1)
in meson_drv_bind_master() with dedicated VIU setup in meson_viu_init().
Without an OSD2 MIF block in the VPU block framework, G12A still exposes
the OSD2 plane to userspace after the driver migrates to this framework,
but has no block to configure or scan it out.

[ ... ]

> +enum meson_vpu_block_cap {
> +	CAP_OSD_AFBCD,
> +	CAP_OSD_AFBCD_GXM,
> +	CAP_OSD_AFBCD_G12A,
> +	CAP_VPP_BLEND,
> +	CAP_VPP_BLEND_GXBB,
> +	CAP_VPP_BLEND_G12A,
> +	CAP_MAX =3D 64,
> +};

[Severity: Low]
Should the CAP_* enumerators be prefixed with MESON_ to match the sibling
MESON_* and MESON_BLOCK_* enums and avoid colliding with generic CAP_*
macros from uapi/linux/capability.h?

Hardcoding CAP_MAX =3D 64 also leaves it unused and disconnected from the
actual enumerator count; a trailing sentinel checked against
BITS_PER_TYPE(u64) with static_assert() would catch overflow cleanly.

Similarly, the non-static gxbb_vpu_data, gxm_vpu_data, and g12_vpu_data
declarations below lack the meson_ prefix used by neighboring externs,
polluting the vmlinux symbol namespace when CONFIG_DRM_MESON=3Dy.

[ ... ]

> +/*
> + * Per-block operations (SoC-specific)
> + */
> +struct meson_vpu_block_ops {
> +	int (*atomic_check)(struct meson_vpu_block *block,
> +			    struct meson_vpu_pipeline_state *pipe_st);
> +	int (*init_block)(struct meson_vpu_block *block,
> +			   struct meson_vpu_pipeline *pipe);
> +	void (*enable_block)(struct meson_vpu_block *block,
> +			     struct meson_vpu_pipeline_state *pipe_st);
> +	void (*disable_block)(struct meson_vpu_block *block,
> +			      struct meson_vpu_pipeline_state *pipe_st);
> +	void (*setup_block)(struct meson_vpu_block *block,
> +			    struct meson_vpu_pipeline_state *pipe_st);
> +	void (*fini_block)(struct meson_vpu_block *block);
> +	bool (*format_mod_supported)(struct meson_vpu_block *block,
> +				     u32 format, u64 modifier);
> +};

[Severity: Low]
Could the locking, execution-context, and resource-ownership contracts be
documented for struct meson_vpu_block_ops?

Existing hardware block callbacks such as afbcd.ops run under
spin_lock_irqsave(&priv->drm->event_lock, flags) in meson_crtc_irq(), so
implementers need to know which callbacks may sleep or run in hardirq
context, as well as the allocation and error-rollback expectations for
init_block() and fini_block().  The mutable runtime fields pipeline and
initialized in struct meson_vpu_block also lack documented serialization
and ownership rules.

[ ... ]

> +struct meson_vpu_block_desc {
> +	enum meson_vpu_block_id id;
> +	enum meson_vpu_block_type type;
> +	u8 index;
> +	const char *name;
> +	const struct meson_vpu_block_ops *ops;
> +};
> +
> +struct meson_vpu_plane_desc {
> +	u8 plane_index;
> +	const enum meson_vpu_block_id *blocks;
> +	u32 num_blocks;
> +};
> +
> +struct meson_vpu_pipeline_desc {
> +	const char *name;
> +
> +	const enum meson_vpu_block_id *blocks;
> +	u32 num_blocks;
> +	const struct meson_vpu_plane_desc *planes;
> +	u32 num_planes;
> +	const enum meson_vpu_block_id *common_blocks;
> +	u32 num_common_blocks;
> +};
> +
> +/*
> + * Hardware block description (static, SoC-specific)
> + */
> +struct meson_vpu_block {
> +	const struct meson_vpu_block_desc *desc;
> +	const struct meson_vpu_block_variant *variant;
> +	const struct meson_vpu_block_ops *ops;
> +	struct meson_vpu_pipeline *pipeline;
> +	bool initialized;
> +};

[Severity: Low]
Is the ops pointer in struct meson_vpu_block redundant with desc->ops?
Because block->ops is only copied from block->desc->ops and never
overridden per SoC or variant, keeping both leaves two pointers to the
same table.

The comments on struct meson_vpu_block_ops ("SoC-specific") and struct
meson_vpu_block ("static, SoC-specific") also contradict the layout: ops
lives in the single global meson_blocks table rather than
struct meson_vpu_block_variant, and struct meson_vpu_block is a
dynamically allocated runtime instance holding mutable pipeline and
initialized fields.

In addition, struct meson_vpu_pipeline_desc stores both a flat
blocks/num_blocks array and per-plane planes[].blocks plus common_blocks,
which lets the two block lists diverge.

[ ... ]

> +extern const struct meson_vpu_data gxbb_vpu_data;
> +extern const struct meson_vpu_data gxm_vpu_data;
> +extern const struct meson_vpu_data g12_vpu_data;

[Severity: Medium]
Should GXL have its own meson_vpu_data descriptor instead of sharing
gxbb_vpu_data?

meson_drv.c supports four VPU compatibles (GXBB, GXL, GXM, and G12A).
GXL lacks the GXM AFBC decoder so it cannot use gxm_vpu_data, and it also
differs from GXBB in OSD1 programming: meson_plane_atomic_update() sets
OSD_OUTPUT_COLOR_RGB only on GXBB, whereas GXL uses the 10-bit HDR OSD
matrix and requires meson_viu_osd1_reset().  Reusing gxbb_vpu_data without
GXBB-vs-GXL differentiation drops these hardware-specific paths when plane
programming moves to the new block framework.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D6
