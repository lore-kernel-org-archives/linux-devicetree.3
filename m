Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342554;
	b=GIYFodApTq5SZIUHLL/YEGuZ8gfhgVrH5u6o9kblkIL9HXVofrtw6HzcuGkWmkiiV8Ux
	 0kA0XiEQVAFYJIvu8lU9kGlOjk6uPZ5pDRHdiYiU7TC536YxDpXD41OdIlVsoZ8y3yJ9L
	 A6DHlMGj8WFXo0OzlJIsSna4j3gpKsY7E2lSsugzC3itotrD7FEMwbxN33eSDpf1T7K60
	 qfLIGxdTuK8TWjGDNpvmMKWFc3mdRGL7gdFLs8qL4cjxM7oIVvQwDuPSVIWqGPpR5/AXH
	 EGSmQv2e5YJQQ6RJ9G0fdDrPLIhCThyr9atFL/bI8NtFl78wcTbsESldlwXnR/uV9eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342554;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SawT8H2KBhWonvgbQswq4YblCfuKJIRwqSIYQYLFuG8=;
	b=3GCSvheKhflWiq4TalqNsW1GrHtdgS1Gw4J5/fciXy10tFMZvQZVpL2E3Hfdtze0t1H5
	 JO3vuAXVCPIU1nPcxw8ODMwQzvpxoFpmelHyXpYHYv6BcJB5LY37TbJLd6W37e2xaAwH9
	 vdFC90z4jUegn85bjBQ01GPzkKpeJKBEQ7iV31yZNg/wnGKonn5/JRFlaX8XAmwYI0Z5h
	 oa7VpkLrZjo6lqQ5zxBynTrZ5Wk5F0aRWost+dfO7Nued2JrTuTCY2mCRkDzeqbn1omWs
	 /VCfxe44HC4XyPshIbpncBt4lVxC3F9xPhlQIuA0Bmjta+nV6bUKf97C8yco3AsGIoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S17/7f+w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CD5606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S17/7f+w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2FD11F00936;
	Tue, 15 Dec 2026 13:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342554;
	bh=SawT8H2KBhWonvgbQswq4YblCfuKJIRwqSIYQYLFuG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S17/7f+wxAGlph4lolmoS8Ig0yI8akpjLt3fIf+RN8Vy0fLYLktQxYXT1VyQ8Fr4o
	 KL+tunX3beF47+33sDhmJ+20LWsAhRPKwewsWsNzp3eGketQR6XQjF0dP2OcHJ71IN
	 Cpb3qb/43H8lA9Ri7aZ/tpKT1wxJTIshvKpT6Y0AQkvgZZPnSD+B9Id26bj+Q8C4Sb
	 8dfVQBax6KrdG3aLqMAb3oad7fUjEgofe6VNGe0H3kgm9yrwpYQUnBlKuthMhsfw3y
	 B/YgWDpik80CK9ryel9LHiObSrft4/n59lxgXa3rHHVMgzU91Nk08SLVO5SSTicAw0
	 t/F1z7Wl3aR8A==
Message-ID: <sashiko-outbox-270719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/23] media: uapi: Add parameter structs to
 mali-c720-config.h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-20-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-20-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:49:12 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: uapi: MALI_C720_PARAM_BLOCK_MAX breaks extensible enum
  ABI
- [Medium] media: uapi: decompander enable field overlaps v4l2_isp
  header.flags
- [Medium] media: uapi: inverted Square-A black level ranges in
  params_square
- [Low] media: uapi: missing kernel-doc on mali_c720_params_*_mask enums
--

commit 4955f5e10c0f5376e70312b49c8a413fd5e30b61
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: uapi: Add parameter structs to mali-c720-config.h

This commit adds the UAPI parameter block structures and the
V4L2_CID_MALI_C720_PARAM_CAPABILITIES control ID for the Mali-C720 ISP.

> diff --git a/include/uapi/linux/media/arm/mali-c720-config.h b/include/ua=
pi/linux/media/arm/mali-c720-config.h
> index e66fcb1127ee5..8ce9d4aca6b2f 100644
> --- a/include/uapi/linux/media/arm/mali-c720-config.h
> +++ b/include/uapi/linux/media/arm/mali-c720-config.h

[ ... ]

> @@ -180,6 +182,563 @@ struct mali_c720_stats_histogram {

[ ... ]

> +enum mali_c720_param_block_type {
> +	MALI_C720_PARAM_BLOCK_DIGITAL_GAIN_INP,
> +	MALI_C720_PARAM_BLOCK_HISTOGRAM_INP,
> +	MALI_C720_PARAM_BLOCK_AWB_GAINS_HV,
> +	MALI_C720_PARAM_BLOCK_HISTOGRAM_HV,
> +	MALI_C720_PARAM_BLOCK_HISTOGRAM_HV_IRIDIX,
> +	MALI_C720_PARAM_BLOCK_COLOR_STATS_HV,
> +	MALI_C720_PARAM_BLOCK_BLACK_LEVEL_HV,
> +	MALI_C720_PARAM_BLOCK_SQRT_INP,
> +	MALI_C720_PARAM_BLOCK_SQUARE_A_HV,
> +	MALI_C720_PARAM_BLOCK_SQUARE_B_HV,
> +	MALI_C720_PARAM_BLOCK_SQRT_HV,
> +	MALI_C720_PARAM_BLOCK_DECOMPANDER_INP,
> +	MALI_C720_PARAM_BLOCK_MAX,
> +};

[Severity: Medium]
Should MALI_C720_PARAM_BLOCK_MAX be kept out of this UAPI enum?

Its numeric value will shift whenever new ISP parameter blocks are appended,
breaking userspace that sizes buffers or bounds-checks against it.  Userspa=
ce
already discovers supported blocks via V4L2_CID_MALI_C720_PARAM_CAPABILITIE=
S.

Sibling V4L2 ISP UAPI headers such as mali-c55-config.h and rppx1-config.h
omit _MAX sentinels from their block-type enums; any driver-internal count
belongs in a private header.

[ ... ]

> +enum mali_c720_params_digital_gain_mask {
> +	MALI_C720_PARAMS_DIGITAL_GAIN_MASK_GAIN,
> +	MALI_C720_PARAMS_DIGITAL_GAIN_MASK_OFFSET,
> +};
> +
> +/**
> + * struct mali_c720_params_digital_gain - Digital gain settings
> + *
> + * This struct configures the digital gain and a common black level for =
all
> + * color channels.
> + *
> + * Set header.type to the target from &enum mali_c720_param_block_type.
> + * See &enum mali_c720_params_digital_gain_mask for the @updated_mask bi=
t positions.

[Severity: Low]
Should all seven mali_c720_params_*_mask enums have kernel-doc comments?

All eight parameter structs cross-reference them with &enum, and
Documentation/userspace-api/media/v4l/metafmt-arm-mali-c720.rst pulls this
header into Sphinx via kernel-doc.  Without kernel-doc on the enums, those
references become unresolved :c:type: targets in nitpicky media doc builds.

The updated_mask bit positions are also omitted from the generated UAPI doc=
s,
including enum mali_c720_params_square_sqrt_mask where BL_IN and BL_OUT map
differently to black_level_linear and black_level_sqrt across the sqrt and
square structs.

[ ... ]

> + * @black_level_linear: Output black level, [0..4095] for Square-A or
> + *                      [0..16777215] for Square-B
> + * @black_level_sqrt: Input black level, [0..16777215] for Square-A or
> + *                    [0..4095] for Square-B
> + * @normalization: Normalization coefficient applied after squaring,
> + *                 in Q1.16 format [0..131071]; 65536 =3D 1.0
> + * @reserved: Reserved; set to zero
> + */
> +struct mali_c720_params_square {
> +	struct v4l2_isp_block_header header;
> +	__u64 updated_mask;
> +	__u32 black_level_linear;
> +	__u32 black_level_sqrt;
> +	__u32 normalization;
> +	__u8 reserved[4];
> +};

[Severity: Medium]
Are the Square-A black level ranges inverted here?

Every other sqrt/square module in the driver uses 24-bit linear and 12-bit
square-root black levels, and Square-A converts HV square-root Bayer back to
the 24-bit linear stream fed to square_root_b.  Yet square_a swaps the two
register masks relative to square_b:

drivers/media/platform/arm/mali-c720/mali-c720-registers-modules.c:
static const struct mali_c720_square_regs square_a =3D {
	.black_level_in =3D { .offset =3D 0x0, .mask =3D GENMASK(23, 0), .shift =
=3D 0 },
	.black_level_out =3D { .offset =3D 0x4, .mask =3D GENMASK(11, 0), .shift =
=3D 0 },
	...
};

static const struct mali_c720_square_regs square_b =3D {
	.black_level_in =3D { .offset =3D 0x0, .mask =3D GENMASK(11, 0), .shift =
=3D 0 },
	.black_level_out =3D { .offset =3D 0x4, .mask =3D GENMASK(23, 0), .shift =
=3D 0 },
	...
};

If Square-A hardware actually matches Square-B (12-bit sqrt input and 24-bit
linear output), this locks the wrong ranges into the UAPI and causes the
driver to truncate valid Square-A output black levels above 4095.

[ ... ]

> + * @header: The generic V4L2 ISP block header
> + * @updated_mask: Mask of configuration fields to update
> + * @enable: Enable decompanding: 0 =3D bypass, 1 =3D enabled
> + * @reserved: Reserved; set to zero
> + * @lut_x: 33 input pixel intensities, unsigned 24-bit [0..16777215]
> + * @lut_y: 33 corresponding output pixel intensities, using the encoding=
 above
> + */
> +struct mali_c720_params_decompander {
> +	struct v4l2_isp_block_header header;
> +	__u64 updated_mask;
> +	__u8 enable;
> +	__u8 reserved[7];
> +	__u32 lut_x[MALI_C720_NUM_DECOMPANDER_LUT_ELEMENTS];
> +	__u32 lut_y[MALI_C720_NUM_DECOMPANDER_LUT_ELEMENTS];
> +};

[Severity: Medium]
Does the payload enable field here overlap with v4l2_isp_block_header.flags?

Unlike every other processing block in this header,
mali_c720_params_decompander exposes its own enable/bypass field alongside
V4L2_ISP_PARAMS_FL_BLOCK_ENABLE and V4L2_ISP_PARAMS_FL_BLOCK_DISABLE, witho=
ut
defining how the two interact.

Because mali_c720_alloc_context() initializes pipeline->bypass_inp_decompan=
der
to 1, setting enable =3D 1 without V4L2_ISP_PARAMS_FL_BLOCK_ENABLE silently
leaves decompanding bypassed.  Should enable be dropped in favor of
header.flags, or their interaction be explicitly specified?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D20
