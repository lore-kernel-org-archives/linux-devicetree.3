Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757321;
	b=o0Oyit9mG7h2kFfk6ZHh/suKwufsa4nzDuhWHWlGw9jU3JMSZH/BILv+cX/r6/wskZRz
	 qK1+ROZqSOYS/me4Sfhu7+fUlKPZ1bv2KXhPDDYeePES2C5DWxZOoGOR+QrBSjR2PlT8R
	 5j0BEhUUl1BR+v3jQzPt1fdKjrgg72bjvhgJEokwhYQ05/YP+9kp7ws9I3X2OWsJcbLXF
	 E4pUHpNNaG0WycHuAuw24lDgZBgySrxYwPEnYOdC91gKYYWITJ2BVAtpi2UlWiTbVdDON
	 tNFvS9Q0rRm4qoIAU7PG3tEIQiZjMRM8rvxPSxh5CdrfmFSvGsymaXk1P846TFM/qZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mmvy/8P9FWWNKI+U5xjX5kff93NjGKC0oB8sk5DL4dY=;
	b=TSIpQE3SlQE+ifdHxw5pEf+mFNMtaJPPpZj6cp/I7UtQ1Xy3j50pBqJ9yKl41w7w2Ped
	 g9eEo3/uwv2A2kpuDPjnYjoYlGwAhABOby6IWqzluAlnuXpbxYoEt+MAI3pBMsNibpcfa
	 U58+JbJUeiciqjKvoqyZac8UYwcnT5oIw5yAc/Xkyylsew+U11NCWy3AunazOwHlC+mb8
	 958ytH1cJYMAX6thPFissIgBXJuDNhIsHvi2SowJ1BuEOcGZBUM6aL9JcrJBfOy/bKyKS
	 KtIfNs25MsA0JM5EfMWmQAnwmLqGeLZFizcbNFVDp3kLBiDD5Jigj3vSi2de33ZGUxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjnLlJf5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95685606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjnLlJf5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033F61F0092B;
	Tue,  8 Dec 2026 19:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757321;
	bh=Mmvy/8P9FWWNKI+U5xjX5kff93NjGKC0oB8sk5DL4dY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JjnLlJf54v5c3+Im7yb/sucjYfC+tQfY4oaSIFnLhWxqSPKpuE+qC/No/oWWCXtVp
	 ViNtYXMZPx77LahTrEX8d5MpQxHNp+m7YusUIgB/EpTSCL1dlNVfvDpMFiFP+QwgN6
	 TWvxKDgLOK8QAlLcEWbMc6u4NNK2ihXe4QrZV7cH7nOB506XtNk7/0ST+MG4U8vnKG
	 gyewtGz6MqkeSKG6cyhRqO8tvZF4hVRMcK1ACH5oiXwuVnmzG/G1j4+QS3Z9+Xh+K+
	 uQwPSlx6jkEvsmci6aCvC8zDWEf89893yHUWviE4SZSstpo6z4ieZ3fC8QTRSfpVwO
	 WOVm7EXECviGA==
Message-ID: <sashiko-outbox-257305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/27] media: mali-vpu: implement TRY_FMT and S_FMT
 ioctls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-8-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-8-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 19:15:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: mali-vpu: OUTPUT S_FMT/TRY_FMT discards sizeimage and
  clamps 0x0
--

commit 2f1bc86c7966a83c5542c94bd26c7306ecbf929c
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: implement TRY_FMT and S_FMT ioctls

This commit implements TRY_FMT and S_FMT format negotiation for the decoder
OUTPUT and CAPTURE queues, sharing format lookup and plane layout calculati=
on
with session initialization.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-formats.c
> new file mode 100644
> index 0000000000000..d20a8768c00d4
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c

[ ... ]

> +int mali_vpu_fill_pixmp_fmt(const struct mali_vpu_format_desc *fmt,
> +			    u32 width, u32 height,
> +			    struct v4l2_pix_format_mplane *pix_mp)
> +{
> +	int ret;
> +
> +	memset(pix_mp->reserved, 0, sizeof(pix_mp->reserved));
> +	memset(pix_mp->plane_fmt, 0, sizeof(pix_mp->plane_fmt));
> +	pix_mp->flags =3D 0;
> +
> +	if (fmt->flags & V4L2_FMT_FLAG_COMPRESSED) {
> +		pix_mp->width =3D width;
> +		pix_mp->height =3D height;
> +		pix_mp->pixelformat =3D fmt->fourcc;
> +		pix_mp->num_planes =3D 1;
> +		pix_mp->plane_fmt[0].bytesperline =3D 0;
> +
> +		/*
> +		 * Use one byte per pixel as the default compressed sizeimage,
> +		 * with a minimum of one page, aligned to a page boundary.
> +		 */
> +		pix_mp->plane_fmt[0].sizeimage =3D
> +					PAGE_ALIGN(max_t(u32, PAGE_SIZE,
> +							 width * height));

[Severity: High]
Should mali_vpu_fill_pixmp_fmt() preserve a client-supplied
plane_fmt[0].sizeimage for compressed formats instead of zeroing plane_fmt
and computing sizeimage solely from width * height?

mali_v76_dec_src_fmts advertises V4L2_FMT_FLAG_DYN_RESOLUTION, so stateful
decoder clients commonly call OUTPUT S_FMT with 0x0 dimensions and a
requested sizeimage.  mali_vpu_try_format_common() clamps 0x0 to the 2x2
minimum in mali_vpu_v76_variant via v4l2_apply_frmsize_constraints().

mali_vpu_fill_pixmp_fmt() then discards the requested sizeimage and sets it
to PAGE_SIZE, which mali_vpu_vb2_queue_setup() uses to allocate OUTPUT
buffers.  That shrinks compressed buffers to 4 KiB, too small for typical
H.264 access units, and sets initial CAPTURE geometry to 2x2.

Even with non-zero dimensions, a larger user-requested sizeimage is dropped.
Falling back to width_default and height_default for 0x0 dimensions and
honoring a clamped caller-supplied sizeimage would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D7
