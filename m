Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674469;
	b=HwlIFhtpgPhMisFUCk4geYxcMqPCPA9UmijAuUC7svaHmsVyYKO/A91HKHwmEUPyOikF
	 Sg7h5A+02zZ4tIOF1a56NHfR/W90CfxRNHJ3qFwideZoyq/2G9/vNZ6vc0rOcz0ZIhk4m
	 PjvsrepxrQGKXPvJ6/BVUDWj4bLeD8Lmc2LZvOxSANiPjuFAwcxHy5tSQr0KakDfdnDu7
	 T10QUcGrjzh3a+F70kgr+OYaN3jOCPdQdUo4RzKv5zxgSuml3EYYdMJtzDx5wpQtf/OC1
	 GPyCuHJwxfazoJT0gcgsZgM5rlVLAW3Wf7qmAnYnSb35aGAKkqm5Iy46VHPHHZ+SDXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nsxCOwwcvroqE7szVQGlgtfwnY0kE7d9SiBhfFPw2FQ=;
	b=XcH7A/ZzIChdvWQbRuW+8m/9oqGS68dN86RmRvywnK/Bji5KnBwlCrne/COzQQnOd8mA
	 pgynR66zJSD07vWsWdGB6Qj2aK6c83PTOvEiQJzGTCetbtcZlrCF+vtePt4WK874Ykv1V
	 pJr2G2fpTEqVKQc/EuISkno8TBnwocAnqWvNXYj5Ul3rT34+y9Jv9SD6uS+STwFut0kOe
	 FTGkEnCLOXNqfi3wID+QFp6XxFuK9oD0m/fR0frxxNNawxBXU0NCyc/dMVeV0qoHbyYQF
	 Oqn0Ud17smSVTWlByFf9VZ1AEUv2KqkGuhTODvIIg8ZwGyKx2oFvcuw2S2T4qK50e/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKNzUii1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC0B606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 10:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKNzUii1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A604F1F000D9;
	Sat, 19 Dec 2026 10:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674468;
	bh=nsxCOwwcvroqE7szVQGlgtfwnY0kE7d9SiBhfFPw2FQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OKNzUii13F4ModcOViPxLm0FgEX2S/kTsbQuypwhXSobrFQo1jJ5bvfBHCAaFuf4L
	 YABrZYdA6tuvlGDtPC9Oojoo1Z0CLyPBu/RxjEgZ51H6dYnRMZ6dFPWjLhkr641Mss
	 0OOJLDbrWkP7ZjQAhuYrG+ncvKCzKJymNOsSCH+vz7HegpN6aiszN9+ND7doNCzOLx
	 YTDw3W25GT2TIPoD8hfI1JmjN5Gmacaz6//cpu2woYGaOlt4VKVjgsRzhR+4whP311
	 Skui7pu00NKX/yuJwbRN3vi04FSCDs6z2HXWN8ZRqloyLH65h/szw0nW67vcuXiPqP
	 raVl6pZmCsjpg==
Message-ID: <sashiko-outbox-279315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 14/14] media: mediatek: decoder: support av1 extend
 vsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-15-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-15-kyrie.wu@mediatek.com>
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
Date: Sat, 19 Dec 2026 10:01:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: mtk-vcodec: VCP table sizes set for non-VCP in
  vdec_av1_slice_init()
- [Low] media: mtk-vcodec: hardcoded AV1_NON_EXT_VSI_SIZE and VSI tail
  padding
- [Low] media: mtk-vcodec: duplicate AV1_TILE_SIZE macro and
  vdec_av1_get_tiles_num()
--

commit 65b5c635fb937d0dac49bbc3b8c03edc2cb781a4
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: decoder: support av1 extend vsi

This commit adds tile_group and reserved fields to struct vdec_av1_slice_vsi
for the extended AV1 VSI layout, passes the validated VSI size when copying
to remote memory, and selects between vsi->tile_group and
instance->tile_group based on IS_VDEC_SUPPORT_EXT().

> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1=
_req_lat_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av=
1_req_lat_if.c
> index de3dc002c6f25..b4d231f636ad1 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_la=
t_if.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_la=
t_if.c
> @@ -25,6 +25,9 @@
> =20
>  #define AV1_INVALID_IDX			-1
> =20
> +#define AV1_NON_EXT_VSI_SIZE		0xD50
> +#define AV1_TILE_SIZE			64

[Severity: Low]
Can AV1_NON_EXT_VSI_SIZE use offsetof(struct vdec_av1_slice_vsi, tile_group)
instead of hardcoding 0xD50?  Hardcoding it will silently drift if earlier
fields change, and mismatches the actual offset (0xD48) on 32-bit
architectures with 4-byte u64 alignment.

Also, unsigned int reserved[4] in struct vdec_av1_slice_vsi uses a
non-fixed-width type in a firmware-shared struct and leaves 4 bytes of
implicit tail padding before sizeof(struct vdec_av1_slice_vsi).  In
vdec_av1_slice_init(), vsi_size is declared as signed int even though it
holds sizeof(...), is compared against u32 vsi->vsi_size, and is stored in
u32 instance->vsi_size.

[ ... ]

> @@ -1608,6 +1630,15 @@ static int vdec_av1_slice_setup_pfc(struct vdec_av=
1_slice_instance *instance,
>  	return ret;
>  }
> =20
> +static u32 vdec_av1_get_tiles_num(struct vdec_av1_slice_instance *instan=
ce,
> +				  struct vdec_av1_slice_vsi *vsi)
> +{
> +	if (IS_VDEC_SUPPORT_EXT(instance->ctx->dev->dec_capability))
> +		return vsi->tile_group.num_tiles;
> +	else
> +		return instance->tile_group.num_tiles;
> +}
> +
>  static void vdec_av1_slice_setup_lat_buffer(struct vdec_av1_slice_instan=
ce *instance,
>  					    struct vdec_av1_slice_vsi *vsi,
>  					    struct mtk_vcodec_mem *bs,
> @@ -1648,12 +1679,18 @@ static void vdec_av1_slice_setup_lat_buffer(struc=
t vdec_av1_slice_instance *inst
> =20
>  	vsi->tile.buf =3D instance->tile.dma_addr;
>  	vsi->tile.size =3D instance->tile.size;
> -	memcpy(lat_buf->tile_addr.va, instance->tile.va, 64 * instance->tile_gr=
oup.num_tiles);
> =20
>  	vsi->cdf_table.buf =3D instance->cdf_table.dma_addr;
>  	vsi->cdf_table.size =3D instance->cdf_table.size;
>  	vsi->iq_table.buf =3D instance->iq_table.dma_addr;
>  	vsi->iq_table.size =3D instance->iq_table.size;
> +
> +	/* lat_buf is used to share hardware decoder syntax between lat and cor=
e,
> +	 * there isn't only one. But there is only one tile.va for each instanc=
e.
> +	 * Need to copy tile information to lat_buf every time.
> +	 */
> +	memcpy(lat_buf->tile_addr.va, instance->tile.va,
> +	       AV1_TILE_SIZE * vdec_av1_get_tiles_num(instance, vsi));
>  }

[Severity: Low]
This isn't a bug, but AV1_TILE_SIZE duplicates the existing
AV1_TILE_BUF_SIZE (64) defined in this file, and vdec_av1_get_tiles_num()
duplicates the IS_VDEC_SUPPORT_EXT() check in vdec_av1_get_tile_group().
This memcpy() could use AV1_TILE_BUF_SIZE *
vdec_av1_get_tile_group(instance, vsi)->num_tiles directly.

[ ... ]

> @@ -1943,10 +1982,20 @@ static int vdec_av1_slice_init(struct mtk_vcodec_=
dec_ctx *ctx)
>  		goto error_vsi;
>  	}
> =20
> -	if (vsi->vsi_size !=3D sizeof(struct vdec_av1_slice_vsi))
> -		mtk_vdec_err(ctx, "remote vsi size 0x%x mismatch! expected: 0x%zx\n",
> -			     vsi->vsi_size, sizeof(struct vdec_av1_slice_vsi));
> +	if (IS_VDEC_SUPPORT_EXT(ctx->dev->dec_capability)) {
> +		vsi_size =3D sizeof(struct vdec_av1_slice_vsi);
> +		vsi->iq_table_size =3D AV1_IQ_TABLE_SIZE;
> +		vsi->cdf_table_size =3D AV1_CDF_SIZE;
> +	}
> +
> +	if (vsi->vsi_size !=3D vsi_size) {
> +		mtk_vdec_err(ctx, "remote vsi size 0x%x mismatch! expected: 0x%x\n",
> +			     vsi->vsi_size, vsi_size);
> +		ret =3D -EINVAL;
> +		goto error_vsi;
> +	}

[Severity: Medium]
Should overwriting vsi->iq_table_size and vsi->cdf_table_size with the VCP
partition constants AV1_IQ_TABLE_SIZE and AV1_CDF_SIZE also check
fw_type =3D=3D VCP?

MTK_VDEC_IS_SUPPORT_EXT is not exclusive to VCP (vdec_h264_slice_init()
checks fw_type =3D=3D VCP inside its IS_VDEC_SUPPORT_EXT() branch), while
vdec_av1_get_cdf_table_addr() and vdec_av1_get_iq_table_addr() only select
VCP memory when fw_type =3D=3D VCP.  On an SCP platform advertising
MTK_VDEC_IS_SUPPORT_EXT, this pairs SCP-provided table addresses with VCP
sizes, risking out-of-bounds reads from SCP memory or truncated tables in
vdec_av1_slice_init_cdf_table() and vdec_av1_slice_init_iq_table().

These writes also mutate the remote shared VSI before validating
vsi->vsi_size !=3D vsi_size.  In addition, failing with -EINVAL on a size
mismatch will break AV1 initialization on an SCP platform that sets
MTK_VDEC_IS_SUPPORT_EXT for another codec while its AV1 firmware still uses
the 0xD50 VSI layout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D14
