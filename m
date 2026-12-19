Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674228;
	b=Z1kqibMuaVgyi5886wydCpYDLH96xMZZNCdTtPSLXV3+10O2kZF6LIur8Ia0oGHi06Gw
	 N2MpmABRH/ovo2JUsaSyLRiIrn1gxpPzqtk4EqbL5nw/jyW9Cth76KYSwn06oxWgsOr3c
	 IaS/+G/S/lnaEQlQ5MBa2bP/iLBsQp8qzcY5tCQDzxgVV5GfYabKsj7Q0sScfH+cPzlAp
	 6rhmm369Jj/6aqYYJC0Vtbw+J645Nr6iYH6Kcxnz4C5zP0nrtLerVbTG36Oc8EckG4H4X
	 f8wVqOy8bgXTFBGN9DeUmGo2eaoYqJXa5hJc1kFsmAIDeaf/lg2vPjPoBeAJNcmIn2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tmP5ntecMYOwsDLN4N5tyhZTEhAueNsZK/wNRlGgTlU=;
	b=AkLL11x8geTUX1trNZNLBhOanSpx/NV3gtlzuHd8OyO6N7R7Rx7YlCaCIp9z4fkp7+M5
	 4MY46uFYoeAHcR3TwNP4WMaJXbsItExiLsKBbEZoxzHogOfTZrWMhTfLDUzlPMGmw+j5l
	 3upNtIpRTm+tf/V2x8fQ8h6Of5tcnmSs91ra4q4ixPub7ooS6TccoO27c3S4/xVDCXsJZ
	 uTCBZo0+5o00597ptFqeb8SAP2+nvJkKvC8xCBZFq3S9SOVZ46PvCYdIICWAF0m/10Ehk
	 ivyPeD65WjOZXGpgWBhvKQCFsRDQ4MrrEveC5aPcWEWvYaCdnbO9TInVnrYVo4bzPHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="egRQc8/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FCA606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egRQc8/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61B031F000D9;
	Sat, 19 Dec 2026 09:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674227;
	bh=tmP5ntecMYOwsDLN4N5tyhZTEhAueNsZK/wNRlGgTlU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=egRQc8/Xy7kityVqv0GVFz1RdMDgdYgSUG4EMQp0E0MX1BlYB0/ZJGUiTWSo6qGTE
	 6ylU/BP27t6yq7f2m3UYuqGoOnlm4JCy8DP3Wg77aat9/WpJEpjCIa2/P9xQj6m8yw
	 3fKAgV5AoEVzJiPlDLpGRp9sRJmgVFcYK91riMVSz0Bl3gVwoIRWXX6yWaCj7wtdHc
	 csKiMaG2phFjWmLbtccQxS0wrKz3746Os2dQ34SSAa83Zh4ofk9P1X12qjIXeOdtej
	 xMJTpeaWVaHL9h6oDjqhSidWmXu2ompsGywPYUjDTZQXuan/WjuvH84b7SYVhswN68
	 Rt3UNdBiYmt8Q==
Message-ID: <sashiko-outbox-279299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 13/14] media: mediatek: decoder: fill av1 buffer
 size with picinfo
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-14-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-14-kyrie.wu@mediatek.com>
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
Date: Sat, 19 Dec 2026 09:57:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] media: mediatek: vcodec: unvalidated AV1 core DMA buffer sizes
  from picinfo
- [Medium] media: mediatek: vcodec: unsynchronized ctx->picinfo.fb_sz
  read in AV1 core
--

commit be58d4aa7b14f7db8b84cfbd75a3295dbc0ec4ca
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: decoder: fill av1 buffer size with picinfo

This commit updates vdec_av1_slice_setup_core_buffer() to populate the
frame and reference buffer sizes and single-plane chroma offsets from
ctx->picinfo.fb_sz instead of computing them from the frame dimensions.

> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1=
_req_lat_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av=
1_req_lat_if.c
> index b99079a66ac96..de3dc002c6f25 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_la=
t_if.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_la=
t_if.c
> @@ -1812,18 +1812,19 @@ static int vdec_av1_slice_setup_core_buffer(struc=
t vdec_av1_slice_instance *inst
>  {
>  	struct vb2_buffer *vb;
>  	struct vb2_queue *vq;
> -	int w, h, plane, size;
> +	int plane;
>  	int i;
> =20
>  	plane =3D instance->ctx->q_data[MTK_Q_DATA_DST].fmt->num_planes;
> -	w =3D vsi->frame.uh.upscaled_width;
> -	h =3D vsi->frame.uh.frame_height;
> -	size =3D ALIGN(w, VCODEC_DEC_ALIGNED_64) * ALIGN(h, VCODEC_DEC_ALIGNED_=
64);
> =20
>  	/* frame buffer */
>  	vsi->fb.y.dma_addr =3D fb->base_y.dma_addr;
> +
> +	vsi->fb.y.size =3D instance->ctx->picinfo.fb_sz[0];
> +	vsi->fb.c.size =3D instance->ctx->picinfo.fb_sz[1];
> +
>  	if (plane =3D=3D 1)
> -		vsi->fb.c.dma_addr =3D fb->base_y.dma_addr + size;
> +		vsi->fb.c.dma_addr =3D fb->base_y.dma_addr + vsi->fb.y.size;
>  	else
>  		vsi->fb.c.dma_addr =3D fb->base_c.dma_addr;

[Severity: Medium]
Is it safe to read ctx->picinfo.fb_sz[0..1] here without synchronizing
with concurrent picinfo updates?

vdec_msg_queue_core_work() runs on core_workqueue holding only
dev->dec_mutex[MTK_VDEC_CORE].  Meanwhile, mtk_vdec_worker() can update
ctx->picinfo.fb_sz[] for the next frame under dev->dec_mutex[MTK_VDEC_LAT0]:

core_workqueue (frame N)            decode_workqueue (frame N+1)
vdec_msg_queue_core_work()          mtk_vdec_worker()
  lock(dec_mutex[CORE])               v4l2_ctrl_request_setup()
                                        mtk_vdec_s_ctrl()
                                          mtk_vcodec_get_pic_info()
                                            lock(dec_mutex[LAT0])
                                            vdec_av1_slice_get_pic_info()
                                              ctx->picinfo.fb_sz[0] =3D ...
  vdec_av1_slice_setup_core_buffer()
    vsi->fb.y.size =3D fb_sz[0]  <-- data race / torn read
    vsi->fb.c.size =3D fb_sz[1]
                                              ctx->picinfo.fb_sz[1] =3D ...

This data race can produce torn reads across fb_sz[0] and fb_sz[1] or
apply a newer resolution or 10-bit format's sizes to an in-flight frame,
causing corrupted frames or IOMMU faults.  Snapshotting fb_sz[] into
per-frame state during LAT setup would avoid reading ctx->picinfo here.

> @@ -1846,8 +1847,10 @@ static int vdec_av1_slice_setup_core_buffer(struct=
 vdec_av1_slice_instance *inst
>  		}
> =20
>  		vref->y.dma_addr =3D vb2_dma_contig_plane_dma_addr(vb, 0);
> +		vref->y.size =3D vsi->fb.y.size;
> +		vref->c.size =3D vsi->fb.c.size;
>  		if (plane =3D=3D 1)
> -			vref->c.dma_addr =3D vref->y.dma_addr + size;
> +			vref->c.dma_addr =3D vref->y.dma_addr + vsi->fb.y.size;
>  		else
>  			vref->c.dma_addr =3D vb2_dma_contig_plane_dma_addr(vb, 1);
>  	}

[Severity: High]
Can ctx->picinfo.fb_sz[0..1] exceed the allocated vb2 plane sizes of the
destination or reference buffers?

vb2ops_vdec_buf_prepare() only checks vb2_plane_size() at QBUF time.
Because vidioc_vdec_s_fmt() skips vb2_is_busy() on stateless OUTPUT
queues, unprivileged userspace can queue small CAPTURE buffers and then
call VIDIOC_S_FMT with larger dimensions to grow ctx->picinfo.fb_sz[].

The next decode request then sends those oversized DMA sizes and
single-plane chroma offsets to the firmware for vsi->fb and vsi->ref[],
causing IOMMU faults or out-of-bounds DMA past the allocated planes.

Validating fb_sz[] against vb2_plane_size() for the destination and
reference buffers before filling the VSI would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D13
