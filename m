Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926744;
	b=DFPiMMVm0YOSDPooDwkXKiyJy/Lf5ibCKjQc3pmEEbybwB+gYRB9eWmc/85Eeq+FNB3h
	 AVB23NDFbg0Eq+8CQVbAJ3LnDkcj4Ex5N885FTxlFwKKhs7O45L5pT+3OkaE49m8i3mFT
	 eQyQ76nH4oVAXoD3qhvLPm9oBkDrvX4kuc/uBmwZFAcKAUPe7d8hRZ+d9jh+YkuSRD7x1
	 uGQuwPyAfkJQ09NuYlKE39E5GoEgLNUQTlYD7XsVbFt3nslN6lW8PajlHdUcPL8oOkMeW
	 ANBvzXPXwyxj/Sizy9IXN1I8JfdtzmyZWg6YrOzR8hr1AwhUZSYjdZXgs7aKaUB3dLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JaYXYAmgmEBK33lFs7wM2M3iwJncNlPG3OOrLPYXiHs=;
	b=JGw6ug3qTrMBWiCTKecyf3YemxZ1wMKNFT4iHPdbb/BfV+gacfgzXU3MXFjo3mSFoaiY
	 bBSmtppb/pytRxUir94AOMXfiDrXXkz6f4xRulh2jY81kQa4Elg38m86wQZOHRa0Zrn+J
	 CMxTMbA9uL4/yO0iIqX0x87IyqakxeDA5rhf25jy9zD/LwwzPCI3uCkiYKWz0eUWAJpbw
	 4T6DDi/4/qMlVZuWOUmKD6ExLTglPYu9sfAJaMNRgDDojnQAoEf0hgSy2uBRPDjadXkYx
	 AaUsFq7uj98F145kUsctCdPyt6UN1Vod8G9ygzK6YB1L5DQP+4Ne37Tby8NxptUXhVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gw0HyaKr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273A9606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gw0HyaKr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDAAD1F000D9;
	Tue, 22 Dec 2026 08:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926744;
	bh=JaYXYAmgmEBK33lFs7wM2M3iwJncNlPG3OOrLPYXiHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gw0HyaKrkyADxiY8Pl0LsJYLVoCXFMHfW1pr+WtotfG6fGBB05UAM9OBw6VrXytAw
	 mNMk03/teMBJ7YDJW1m3qQ5tsvC4VNNFeu1PQKw11metssikC5982GgGS2TfQ8NJwA
	 22b/CuANkXMXT3NcgjjCbLM3PwPsD3xJwvJOkbWKLl1Dgtwxp9PznwO4Uy9lZqvzE5
	 qPwX9ojlOr0am7FbjFbUm/ypQGPf8ixgBvu4BFRwwTLjZ0/ozovTMe7HSE2fKrnu7R
	 JXIGsj+t0ZS4rux5aTMAaf2zR+RNdt03ItOc3VPyPwbvKQ+eUVtM3JViMvxG26HK6u
	 SdzT/Ar+0ma+g==
Message-ID: <sashiko-outbox-283956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 02/13] media: mediatek: jpeg: fix jpeg buffer
 payload size setting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-3-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-3-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 08:05:43 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] media: mtk-jpeg: mtk_jpeg_buf_prepare() silently clamps
  undersized buffers
- [Low] media: mtk-jpeg: incorrect Fixes trailer commit hash in commit
  message
- [Low] media: mtk-jpeg: untyped multi-evaluation MIN() used in
  mtk_jpeg_buf_prepare()
- [Low] media: mtk-jpeg: duplicated payload clamping in
  mtk_jpeg_buf_prepare()
- [Low] media: mediatek: jpeg: mtk_jpeg_buf_prepare() bypasses
  vb2_plane_size()
--

commit 8d7008d6520964faa06d7795b0a1f1564fa84b44
Author: Kyrie Wu <kyrie.wu@mediatek.com>

> media: mediatek: jpeg: fix jpeg buffer payload size setting
>
> For multi-core jpegdec, if one core gets resolution change event,
> the payload size, representing the size of Y/C data, needs to change.
> But others are decoding at the same time and it can not be changed
> immediately, which results in the payload size not matching the real
> buffer length.
> The payload size must be less than the real buffer length to avoid
> warning logs.
>
> Fixes: 0fa49df4222f ("media: mtk-jpegdec: support jpegdec multi-hardware")
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collab=
ora.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

Commit 0fa49df4222f ("media: mtk-jpegdec: support jpegdec multi-hardware")
only added the hardware sub-driver and did not modify mtk_jpeg_core.c or
wire up the multi-core decode worker.  Depending on which change is
considered to have introduced the bug, this looks like it should point to
b2f0d2724ba4 ("[media] vcodec: mediatek: Add Mediatek JPEG Decoder Driver"),
45f13a57d813 ("media: platform: Add jpeg enc feature"), or dedc21500334
("media: mtk-jpegdec: add jpeg decode worker interface").

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c b/drive=
rs/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> index 3caee184ff5ed..75d6fac0e2fd8 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c

[ ... ]

> @@ -710,12 +711,20 @@ static int mtk_jpeg_buf_prepare(struct vb2_buffer *=
vb)
> =20
>  	for (i =3D 0; i < q_data->fmt->colplanes; i++) {
>  		plane_fmt =3D q_data->pix_mp.plane_fmt[i];
> +		max_size =3D plane_fmt.sizeimage;
> +
>  		if (ctx->enable_exif &&
> -		    q_data->fmt->fourcc =3D=3D V4L2_PIX_FMT_JPEG)
> -			vb2_set_plane_payload(vb, i, plane_fmt.sizeimage +
> -					      MTK_JPEG_MAX_EXIF_SIZE);
> -		else
> -			vb2_set_plane_payload(vb, i,  plane_fmt.sizeimage);
> +			q_data->fmt->fourcc =3D=3D V4L2_PIX_FMT_JPEG) {
> +			max_size +=3D MTK_JPEG_MAX_EXIF_SIZE;
> +
> +			vb2_set_plane_payload(vb, i,
> +					      MIN(vb->planes[i].length,
> +						  max_size));
> +		} else {
> +			vb2_set_plane_payload(vb, i,
> +					      MIN(plane_fmt.sizeimage,
> +						  vb->planes[i].length));
> +		}
>  	}
> =20
>  	return 0;

[Severity: Medium]
Should mtk_jpeg_buf_prepare() reject undersized buffers with -EINVAL
instead of clamping the payload and returning 0?

vb2_set_plane_payload() already clamps oversized values after triggering
WARN_ON_ONCE(), so pre-clamping here only suppresses the warning while
still queuing buffers that are too small.  Both mtk_jpeg_enc_ioctl_ops and
mtk_jpeg_dec_ioctl_ops support VIDIOC_CREATE_BUFS, which requires
buf_prepare to validate the buffer size and return an error on mismatch.

On the decoder path, letting an undersized capture buffer through defers
failure to mtk_jpeg_set_dec_dst() at job-run time, where single-core
mtk_jpeg_dec_device_run() also jumps to dec_end without calling
pm_runtime_put().  Checking vb2_plane_size(vb, i) < max_size and returning
-EINVAL would handle this at prepare time.

[Severity: Low]
Should this use vb2_plane_size(vb, i) instead of reading
vb->planes[i].length directly?

The planes array in struct vb2_buffer is documented as internal to
videobuf2, and vb2_plane_size() is the public accessor already used
elsewhere in mtk_jpeg_core.c.

[Severity: Low]
Should this use min() instead of MIN()?

MIN() in include/linux/minmax.h is intended for obvious constants only
because it performs no type checking and evaluates its arguments multiple
times, whereas here it compares non-constant expressions of different
widths (unsigned int and size_t).

[Severity: Low]
Can the duplicated vb2_set_plane_payload() call be unified after the if?

max_size is already initialized to plane_fmt.sizeimage, so the if block
only needs to add MTK_JPEG_MAX_EXIF_SIZE to max_size before a single
vb2_set_plane_payload() call handles both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D2
