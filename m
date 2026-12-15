Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343169;
	b=OKv36cknEob/PTflejAm1/Y8CX2GBZXrH9YQBvVTZDmL5vxlR+nkwuRIGUVKfP9CAvIo
	 OhZpDetskEQzl3U5wzMLsYxfk11vcaip76zYiET2hDqvhEogwF9vxr1BtPNUy4CEa9n8c
	 FtwsusvVO4V8saRPnlPnROhEotcFCewWTwxQhDEXKQN99gtXIW5BNm2STlPxNq+pf2Szq
	 WGu+/+jjh4HfKkRbFvZYZwa5iPuGgWF3F1a/nFT3i2e4ha6/uIK+lSCE2UmBCL0o/34Ir
	 7upebpa0ToGNbLbxkzprknZnigAm8dLx8rwX8wmoYis6vhzY0+ka555g75sKzX3Pc6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fJyR75MLJHNXCR/p+mwG4q+DeCmxHuADYElxIDuLn2I=;
	b=fwXPRKboNXitSl8OmzX8hJd7F78fQnwqUeZF/ZGpwcK1g77zQBoz4GpT4l1hV2svvw9X
	 coC8xhNq1+0Mgev2YwXvveAQLZmAf64qb94v6LtlBM/fTMFj53JuP0+7IFMAoZmaW5ZDA
	 8bdLOHMYc3UkbNskeP+Xbyxv/JW6qB0QhTIHEfoY4Q0N8tsOwHBVC3pFOEOiPWTDzMZWP
	 YB/qO/CsSlwY3AdAydaEKIOGUe0AnLIksaOQ3X+n2A80KJRhrfWAEM8wzpXO3cJQkXxPO
	 6RUKJVqImgKDRO9yS1YKLXoCUHlrhYhLHpYQ9w6gAMOYxHoOgDT0fm9MV5KEEbrBqfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gf1WDtxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34079606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gf1WDtxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75E671F0156B;
	Tue, 15 Dec 2026 13:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343168;
	bh=fJyR75MLJHNXCR/p+mwG4q+DeCmxHuADYElxIDuLn2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gf1WDtxc8hjpcfZ9MQMd5tC7OazhNkW46Lf7LexSCSyLdMMZi+U3IkC3qVcy5GJhp
	 fhF0EEHQQ6NkzKKkoID4ZuIcF1YMn848Dex6eipXG7l07aA3JGdAqvKwrpDh+cM/rB
	 ZT2sgUlRQ15+Qq5dQo1osjGed7x4Y/nUj1cD8F/SSKjc52UnUWszm6D5aMRgvr9W5c
	 5XrjIFR3eUpjQRKaeEkMqOu61+0ZniX7hlF5s96Hi+cQ67SxqsCam65Bp56bvxqcJ8
	 4hS8+uLPcI1kHcATU2lsYp6bz8+wpM7h9+hb0vRA/x8YYeZ6Tmya5N2q3P1J03vhIv
	 C0CO+WDI2DdIQ==
Message-ID: <sashiko-outbox-270738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 21/23] media: mali-c720: Add parameters video node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-21-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-21-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:59:28 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] media: mali-c720: unvalidated reserved fields, updated_mask
  bits, and flags
- [Medium] media: mali-c720: unlocked read of vb2_queue uses_requests
  bitfield
- [Medium] media: mali-c720: unmasked 8-bit zone weights written to
  4-bit HW fields
- [Medium] media: mali-c720: unmasked 32-bit decompander LUT written to
  24/25-bit regs
- [Low] media: mali-c720: mixing guard(mutex) and goto in params
  start_streaming
--

commit 6012bb9cc37b8ba6bbf2c2f58e712a7305973ccb
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add parameters video node

This commit adds the metadata output video node for submitting Mali-C720
ISP parameter blocks, validates and copies queued parameter buffers into
scratch memory, and applies them to the context register image for CDMA.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-params.c b/dr=
ivers/media/platform/arm/mali-c720/mali-c720-params.c
> new file mode 100644
> index 0000000000000..e6e0ca070f0ea
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-params.c

[ ... ]

> +static void mali_c720_params_u8_lut_write(struct mali_c720_context *ctx,
> +					  u32 addr, u8 *lut, u32 size)
> +{
> +	unsigned int i, head_elems, tail_elems;
> +	u32 data;
> +
> +	/*
> +	 * Write an array of 8-bit LUT elements to 32-bit registers.
> +	 * We first write 4 elements at a time until such point that doing so
> +	 * would exceed the array size, and then write the remaining 1-3 elemen=
ts.
> +	 */
> +
> +	head_elems =3D size & 0xfffffffc;
> +	tail_elems =3D size - head_elems;
> +	for (i =3D 0; i < head_elems; i +=3D 4, addr +=3D 4) {
> +		data =3D le32_to_cpup((const __le32 *)(lut + i));
> +		mali_c720_ctx_write_raw(ctx, addr, data);
> +	}

[ ... ]

[Severity: Medium]
Can mali_c720_params_u8_lut_write() write non-zero bits into reserved
register fields when userspace supplies zone weights greater than 15?

Both stat_color_stats.awb_weight and stat_histogram.weight define 4-bit
fields (GENMASK(3, 0)), and neither mali_c720_params_validate_color_stats()
nor mali_c720_params_validate_histogram() rejects weights[i] > 15.
mali_c720_ctx_write_raw() writes the packed 32-bit word unmasked, so upper
nibbles of each byte land in reserved bits of the CDMA weight registers.
Masking each packed word with 0x0f0f0f0f (and each tail byte with 0x0f), or
rejecting out-of-range weights during validation, would avoid this.

> +static void mali_c720_params_u32_lut_write(struct mali_c720_context *ctx,
> +					   u32 addr, u32 *lut, u32 size)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < size; i++, addr +=3D 4)
> +		mali_c720_ctx_write_raw(ctx, addr, lut[i]);
> +}

[ ... ]

[Severity: Medium]
Can mali_c720_params_u32_lut_write() write unmasked upper bits into the
24-bit lut_x and 25-bit lut_y decompander registers?

mali_c720_params_validate_decompander() masks each entry with
mali_c720_reg_mask(&decompander->lut_x) (GENMASK(23, 0)) and
mali_c720_reg_mask(&decompander->lut_y) (GENMASK(24, 0)) before checking
monotonicity and spacing, so non-zero upper bits pass validation.
mali_c720_params_decompander() then writes the raw u32 arrays through
mali_c720_ctx_write_raw(), programming arbitrary userspace bits into
reserved register bits.  Rejecting out-of-range LUT entries in
mali_c720_params_validate_decompander() or masking them before writing
would prevent this.

[ ... ]

> +static const struct v4l2_isp_params_block_type_info
> +mali_c720_params_block_types_info[MALI_C720_PARAM_BLOCK_MAX] =3D {
> +	[MALI_C720_PARAM_BLOCK_DIGITAL_GAIN_INP] =3D {
> +		.size =3D sizeof(struct mali_c720_params_digital_gain),
> +	},
> +	[MALI_C720_PARAM_BLOCK_AWB_GAINS_HV] =3D {
> +		.size =3D sizeof(struct mali_c720_params_awb_gains),
> +	},
> +	[MALI_C720_PARAM_BLOCK_BLACK_LEVEL_HV] =3D {
> +		.size =3D sizeof(struct mali_c720_params_black_level),
> +	},
> +	[MALI_C720_PARAM_BLOCK_SQRT_INP] =3D {
> +		.size =3D sizeof(struct mali_c720_params_sqrt),
> +	},
> +	[MALI_C720_PARAM_BLOCK_SQRT_HV] =3D {
> +		.size =3D sizeof(struct mali_c720_params_sqrt),
> +	},
> +	[MALI_C720_PARAM_BLOCK_SQUARE_A_HV] =3D {
> +		.size =3D sizeof(struct mali_c720_params_square),
> +	},
> +	[MALI_C720_PARAM_BLOCK_SQUARE_B_HV] =3D {
> +		.size =3D sizeof(struct mali_c720_params_square),
> +	},

[ ... ]

> +static int
> +mali_c720_params_validate_block(struct mali_c720 *mali_c720,
> +				union mali_c720_params_block block)
> +{
> +	const struct mali_c720_param_target *target;
> +
> +	target =3D mali_c720_params_get_target(&mali_c720->params, block.header=
->type);
> +	if (!target) {
> +		dev_dbg(mali_c720->dev,
> +			"Parameters block targets unavailable module\n");
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Should parameter block validation reject non-zero reserved fields,
undefined updated_mask bits, and unsupported block.header->flags bits?

The UAPI headers document that undefined updated_mask bits and the
reserved byte arrays in five block structs must be zero, but seven block
types have no block_validate callback and the three existing validators do
not check them.  v4l2_isp_params_validate_buffer() also leaves bits 2..15
of block.header->flags unchecked, and mali_c720_params_validate_block()
does not reject them either.  Silently accepting non-zero reserved fields
or stray bits would break forward compatibility if future kernels assign
meaning to them.

[ ... ]

> +bool mali_c720_params_uses_requests(struct mali_c720_params *params)
> +{
> +	return video_is_registered(&params->vdev) &&
> +	       vb2_is_streaming(&params->queue) &&
> +	       params->queue.uses_requests;
> +}

[Severity: Medium]
Is reading params->queue.uses_requests here a data race with
vb2_core_qbuf()?

Because mali_c720_register_params() sets vb2q->min_queued_buffers =3D 0,
userspace can call VIDIOC_STREAMON with no buffers queued and then issue
VIDIOC_QBUF while frames are actively being scheduled:

CPU0                              CPU1
VIDIOC_QBUF (params)              mali_c720_try_schedule_frame()
  lock(&params->lock)               lock(&ctx->state_lock)
  vb2_core_qbuf()                   lock(&ctx->req_lock)
    q->uses_requests =3D 1;           mali_c720_uses_requests()
                                      mali_c720_params_uses_requests()
                                        params->queue.uses_requests <-- race

In struct vb2_queue, uses_requests and uses_qbuf are adjacent 1-bit
bitfields in the same unsigned int word, mutated under params->lock while
mali_c720_try_schedule_frame() reads the word without holding params->lock.
Queueing a request-bound params buffer after free-running STREAMON also
flips uses_requests to 1 before MEDIA_REQUEST_IOC_QUEUE, switching
mali_c720_uses_requests() mid-stream and stalling free-running frame
scheduling.

[ ... ]

> +static int mali_c720_params_start_streaming(struct vb2_queue *q,
> +					    unsigned int count)
> +{
> +	struct mali_c720_params *params =3D vb2_get_drv_priv(q);
> +	struct mali_c720 *mali_c720 =3D params->mali_c720;
> +	struct mali_c720_context *ctx =3D mali_c720_get_active_context(mali_c72=
0);
> +	struct v4l2_subdev *isp_sd =3D &mali_c720->isp.mdev.sd;
> +	int ret;
> +
> +	guard(mutex)(&mali_c720->device_lock);
> +
> +	if (!media_devnode_is_registered(mali_c720->media_dev.devnode)) {
> +		ret =3D -ENODEV;
> +		goto err_return_buffers;
> +	}

[ ... ]

> +err_free_context:
> +	mali_c720_free_context(ctx);
> +err_stop_video_pipeline:
> +	video_device_pipeline_stop(&params->vdev);
> +err_pm_put:
> +	pm_runtime_put(mali_c720->dev);
> +err_return_buffers:
> +	mali_c720_params_return_buffers(params, VB2_BUF_STATE_QUEUED);
> +
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but mali_c720_params_start_streaming() mixes
guard(mutex) with goto-based error unwinding.  Per the cleanup.h
conventions, it is cleaner to either use explicit
mutex_lock()/mutex_unlock() with the goto labels or avoid mixing the two
styles in the same function.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D21
