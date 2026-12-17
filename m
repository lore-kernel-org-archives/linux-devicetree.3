Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534485;
	b=NXrQRBGh6qSrUcDibdrCgv+GQWBcOvE5AVtkldgyugGO9oiCM8OQGxZP8F/hOXAfUUOi
	 tOKingZOh77PpQ42zDhLkGvxLjMI42Zt4MVJ85We8wCkZtEy7nayRc0k8iGTTeSLEDqDn
	 XIPaV4NOeK0wOgosoUIid0aN+lEEqRWhVidyNiiATsao3WAYv0jJfRg7pQ/4HvjcjcskY
	 vNFES/O7cpUIvUqf8Py4l2JBReLLY5dADGSxurmc9SSp71Hx4leuZuxHgnB6Nxl2B4Ta7
	 CC+A11nPeb8ahH5wQ9nlhtF0REkPIJChul/4KCf6AQb7dkr9eVlV5FFIhXH5mWTzk/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534485;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A5+dpq2U8pNrmaBlulfvp68SuXWyhZ0yaeKd3yte3zg=;
	b=Qbql5M8vi0bidUQMl8tVESL5CtayNrBL7KNuQ8yWHTFf3pd4ndf1iZCjG5tUJu8yLwkn
	 bpcndSHCfZS9R+Gw8f3dq+Hhj8HtvkxNgMpoQ6brNas/qTnVJCNWXODsqDbMHQZCdiJ3G
	 o+JXJajMLBMUBTqwYJoOmZpfaixbnqzxeEtVzMxAqsFws3sca+yXXI5rSGwOBdjHpLPVz
	 oUZlS946TmMGaR3qUC6dA6DoYxGk3Dt8of43zRPvAf53KK+u0VKlX42F/cfQhMiW6EmAy
	 P9zI53ALeJpK0RUm3PikoKtROazwyAsx4Uou0lA0xHGpX/W40Lcaz2rSw7f1hTTFqCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqyTt1VU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58654606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqyTt1VU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0596F1F000D9;
	Thu, 17 Dec 2026 19:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534485;
	bh=A5+dpq2U8pNrmaBlulfvp68SuXWyhZ0yaeKd3yte3zg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IqyTt1VUsby9B67QIAY4khenEDM7/r85gSH8UbVuZ5DOwX5lov+GgrfVusV690Lv2
	 BG5NrAId+qxsNLxOjptuVtlWLzd9m80zSCQOAsexcfLdv1oz9FN8FC5+dYX3Nboz1v
	 MnXREBwwNgqO8cVSZAXFkhBC5IUqBiqJ3OPq+7vyZ6ngaUIpWjpez/ptILqSqy21lB
	 5BlSR8kkczwMhyjzEkduRU+gdiMxJvPY1nCe2ZJ1yR6L2JO6AjaumXErvNOHWaYvnQ
	 fJuQhxlTDcb/tNTwGYJjlBnqs83U34s7trjD3rDc+9AlFSUZIAZlgi5fmwsdWSr+Ko
	 m6CKW19GyKD1Q==
Message-ID: <sashiko-outbox-275990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/36] media: qcom: av1e: Add the V4L2 encoder device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-7-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-7-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:08:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: qcom: av1e: step_height 2 contradicts 64-line height
  alignment
- [Low] media: qcom: av1e: AV1E_MAX_BITS_SIZE smaller than dst_min_size
  at high sizes
- [Low] media: qcom: av1e: HSV encoding values accepted in ycbcr_enc for
  NV12/AV1
--

commit ded3e097d2f4100cc2984e1fc1de0f8664641a5c
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Add the V4L2 encoder device

This commit registers the V4L2 device and mem2mem video device for the
Qualcomm AV1 encoder and implements NV12 output and AV1 capture format
negotiation.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media=
/platform/qcom/av1e/av1e_vidc.c
> new file mode 100644
> index 0000000000000..a749f1241c73f
> --- /dev/null
> +++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c

[ ... ]

> +static int av1e_try_fmt_out(struct av1e_inst *inst, struct v4l2_format *=
f, u32 *width,
> +			    u32 *height)
> +{
> +	struct v4l2_pix_format_mplane *pix =3D &f->fmt.pix_mp;
> +	int ret;
> +
> +	/* Clamp first, ALIGN() of a huge size wraps */
> +	*width =3D ALIGN(clamp(pix->width, AV1E_DEF_MIN_DIM, AV1E_DEF_MAX_DIM),=
 2);
> +	*height =3D ALIGN(clamp(pix->height, AV1E_DEF_MIN_DIM, AV1E_DEF_MAX_DIM=
), 2);
> +
> +	ret =3D av1e_calc_fmt(inst, *width, *height, pix, NULL);
> +	if (ret)
> +		return ret;
> +
> +	if (pix->colorspace =3D=3D V4L2_COLORSPACE_DEFAULT)
> +		pix->colorspace =3D V4L2_COLORSPACE_REC709;
> +	pix->flags =3D 0;
> +	memset(pix->reserved, 0, sizeof(pix->reserved));
> +
> +	return 0;
> +}

[Severity: Low]
Should av1e_try_fmt_out() validate pix->ycbcr_enc after av1e_calc_fmt()
replaces pix->pixelformat with V4L2_PIX_FMT_NV12?

v4l_sanitize_colorspace() validates encoding against the caller-supplied
pixelformat first.  If userspace passes V4L2_PIX_FMT_HSV24 with
V4L2_HSV_ENC_180, that value passes through and av1e_s_fmt_vid_out() stores
it in both fmt_src.ycbcr_enc and fmt_dst.ycbcr_enc.

Resetting pix->ycbcr_enc to V4L2_YCBCR_ENC_DEFAULT when
!v4l2_is_ycbcr_enc_valid(pix->ycbcr_enc) would prevent HSV encodings from
being reported for NV12 and AV1.

> +static void av1e_try_fmt_cap(struct av1e_inst *inst, struct v4l2_format =
*f)
> +{
> +	struct v4l2_pix_format_mplane *pix =3D &f->fmt.pix_mp;
> +	u32 sizeimage =3D min_t(u32, pix->plane_fmt[0].sizeimage, AV1E_MAX_BITS=
_SIZE);
> +
> +	*pix =3D inst->fmt_dst;
> +	/* Bigger than the FW minimum is fine, never smaller */
> +	pix->plane_fmt[0].sizeimage =3D max(sizeimage, inst->dst_min_size);
> +}

[Severity: Low]
Is AV1E_MAX_BITS_SIZE (SZ_32M) too small for the maximum supported frame
size?

At 8192x8192, av1e_calc_buffer_reqs() computes a 48 MiB bits_size, making
inst->dst_min_size 48 MiB + 4 KiB (already over 32 MiB at 8192x5504).
Clamping user sizeimage to AV1E_MAX_BITS_SIZE first prevents userspace from
requesting a capture buffer larger than inst->dst_min_size at those sizes.

[ ... ]

> +static int av1e_enum_framesizes(struct file *filp, void *fh, struct v4l2=
_frmsizeenum *fsize)
> +{
> +	if (fsize->index)
> +		return -EINVAL;
> +
> +	if (fsize->pixel_format !=3D V4L2_PIX_FMT_NV12 && fsize->pixel_format !=
=3D V4L2_PIX_FMT_AV1)
> +		return -EINVAL;
> +
> +	fsize->type =3D V4L2_FRMSIZE_TYPE_STEPWISE;
> +	fsize->stepwise.min_width =3D AV1E_DEF_MIN_DIM;
> +	fsize->stepwise.max_width =3D AV1E_DEF_MAX_DIM;
> +	fsize->stepwise.step_width =3D 2;
> +	fsize->stepwise.min_height =3D AV1E_DEF_MIN_DIM;
> +	fsize->stepwise.max_height =3D AV1E_DEF_MAX_DIM;
> +	fsize->stepwise.step_height =3D 2;
> +
> +	return 0;
> +}

[Severity: Medium]
Does step_height =3D 2 contradict the 64-line height alignment enforced by
av1e_calc_fmt()?

av1e_calc_buffer_reqs() aligns half the height to AV1E_NV12_HEIGHT_ALIGN
(32) and doubles it, so r.height[1] is always a multiple of 64.
av1e_calc_fmt() writes r.height[1] into src->height and av1e_set_src_fmt()
propagates it to dst->height.

Because both queues only accept multiples of 64 (for example, 720 becomes
768 and 130 becomes 192), VIDIOC_S_FMT does not match the stepwise height
advertised by VIDIOC_ENUM_FRAMESIZES, which violates the V4L2 encoder
interface and will fail v4l2-compliance.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D6
