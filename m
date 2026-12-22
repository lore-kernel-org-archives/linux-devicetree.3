Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926441;
	b=Bldg19KayzeNj7D5rlUjgtEDQhGg4rXLg6LmnRb4utfx9PlGSCzPYG/K7zAHy7kV/Vq4
	 BxgDcMGnEcK2Zvh+ldQqY3FCs5fLGi53kPzbZKPdoPxtOcTzGMNLNVq8vjgOAfPNaMgGM
	 hSCXj3n7ssy4Jt6Ogt7/WOrnWPw4Atdi+b4eux4EhUBIhEloUUVqgieI/0bgVYiNo+drx
	 +Bc+9e+n8z8tFVnrYN4gmdv7VTdEe4O67fQrs7pJmR+GLlC31sgucj5XeWThd1EDqMqoY
	 sJ+yHjSGaZ+F/2r2mG6piTvMcKoHe8+zWyiTFPSPM3pLjbJYPHu1/cKbXW4WLX0u+GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+5RDkVpfMN7bu9Ycqz9on+CdJGym5BGD8CI93k061A8=;
	b=V0quQ6BYbyc+3y51IL78OdaqQRMY4nSHNMSathdc1h1EQwaVYfe9xuHR/PcRx1E/ZuqF
	 l4p7g8jy4PeTO4uOOpL9i/DJwrIDZhsSG8I79TEvmbuHnockEUD9hEw7Ryb7xWwSVw4Dx
	 aPjvm29TnSoUMpA+NaqKwhlBHbPzHXWVFYt3HOsdATb/1DhyTGo3FQb/WUUG0kADl2dSG
	 I96LlDy0qp+fvTk4O/n+EubtWkn93clAhAp0M188C8RmgKOdTQ6JqsBFK5HYZoV3A45pv
	 bjq+zIek2g/CnN3cY44tZxYI4v774y0HgJGu3bc8WeN1dNU3zCItGZ7c+nmjvJf6b9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RI1PCDEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C27A606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RI1PCDEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465411F000DA;
	Tue, 22 Dec 2026 08:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926441;
	bh=+5RDkVpfMN7bu9Ycqz9on+CdJGym5BGD8CI93k061A8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RI1PCDEN5FEftysx/mBvcVfaaMRgB1/fY0L82eKr9qoKtfZsH+tgfMBOi5FhE38Qd
	 Xt2CrBiAk61ie/WqRAtRCi3aahJMcvnJ3dosaTNtORdp6+w+g3A8YHLtGEJBU70eiy
	 iVa+6fx7YJubBopWjL07K2nkTOqFnfoPyILlS+4tUuJ6aCa+8UDn4P16bcf6TruWSm
	 2jbhix99zNGrj7JqFxm+K6Yt54n7ZwDrun22CFPwaYxOGUSTYzKjmwv2HNQGxzYDgo
	 IkFzmeFY0N/5U66B8krCfAegFa3WbvWMtNkYFPcDS8I0Xvc0PbThO6Y7rYvDLYTmk6
	 PxjRDdOSJeW8A==
Message-ID: <sashiko-outbox-283950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 03/13] media: mediatek: jpeg: fix buffer structure
 size and layout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-4-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-4-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 08:00:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: mtk-jpeg: mtk_jpeg_src_buf open-codes and aliases
  v4l2_m2m_buffer.list
- [Low] media: mediatek: jpeg: commit message says source buffers
  instead of dst_vq
--

commit da0eee2cab050276620262094f5433db8dee6791
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: jpeg: fix buffer structure size and layout

This commit updates dst_vq->buf_struct_size in mtk_jpeg_queue_init() to
sizeof(struct mtk_jpeg_src_buf) and moves frame_num after bs_size so
struct vb2_v4l2_buffer b is the first member of struct mtk_jpeg_src_buf.

> Updates the `buf_struct_size` in the JPEG driver to use the correct
> structure `mtk_jpeg_src_buf` instead of `v4l2_m2m_buffer`, ensuring
> proper handling of source buffers.

[Severity: Low]
Should this say destination (capture) buffers instead of source buffers?
mtk_jpeg_queue_init() already uses sizeof(struct mtk_jpeg_src_buf) for
src_vq, and this patch updates dst_vq->buf_struct_size.

[ ... ]

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.h b/drive=
rs/media/platform/mediatek/jpeg/mtk_jpeg_core.h
> index 6be5cf30dea1b..148fd41759b75 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.h
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.h
> @@ -85,10 +85,10 @@ struct mtk_jpeg_variant {
>  };
> =20
>  struct mtk_jpeg_src_buf {
> -	u32 frame_num;
>  	struct vb2_v4l2_buffer b;
>  	struct list_head list;
>  	u32 bs_size;
> +	u32 frame_num;
>  	struct mtk_jpeg_dec_param dec_param;
> =20
>  	struct mtk_jpeg_ctx *curr_ctx;

[Severity: Medium]
Does struct mtk_jpeg_src_buf alias v4l2_m2m_buffer.list here?

v4l2_m2m_buf_queue() casts buffers to struct v4l2_m2m_buffer and links
them onto q_ctx->rdy_queue via v4l2_m2m_buffer.list.  With b at offset 0,
mtk_jpeg_src_buf.list sits at the same offset, and mtk_jpegenc_put_buf()
and mtk_jpegdec_put_buf() reuse it for ctx->dst_done_queue.

Reusing v4l2_m2m_buffer's internal list field breaks if struct
v4l2_m2m_buffer changes layout, and corrupts both rdy_queue and
dst_done_queue if a capture buffer is added to dst_done_queue while still
on rdy_queue or left on dst_done_queue across streamoff.

Should struct mtk_jpeg_src_buf embed struct v4l2_m2m_buffer as its first
member and keep a separate struct list_head for ctx->dst_done_queue?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D3
