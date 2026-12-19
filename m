Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674233;
	b=qsADTT9Ogd+TLS0bs7QAdWMHawLe/7myK6jmwVQzEWnD/ausw1GW+DTDujz03XXO1PpA
	 J21LyBnnt6gDXUczkBBsyjjm8Xxplz7WzziGcbMRmokCnf2d2PoGbhWSB70luYEBBisKQ
	 gyYgero08lp1K+wC2i+u6J0uvVNbqa6OmbxFZEfy5/RZEx7Tw1ZSdgzpZZgd6XDltDhM+
	 tSWrgk0myiJPq9ZEb6Q5U3oHXn45j4QkXqwIdCgdRIp2Z/++aGD+nW+hrWPr2Y6Zf6xTo
	 v8DwGE5Q32faFXodjHlxjUl2mRvJJqc/phLbOHn709PnCRJiRPwLKutHuTg/gG8Yy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s+jVxp8VIAMJK0BGEZjZTQesBe0tGzwheVvTYIqPGyk=;
	b=NONogmp0RG8cXdtmjrlSfQsmbbqUHJkj7d4OmzmPMgN5RSfc0XFC3mZFe+heVLTkMqbF
	 Gw1XD+ZXFV+CLIV+hVTnCKYd5ULBfZoV1pgSK1zGgXS/zS18zmQYYMLdBH0tn6bt2Rjcs
	 5W2sSkilGMnB4wxpqZEidTv5Ndr2KFnPUrGZPWaZxwEeYz22EZ4IAMWmVWkl1TXPZr1GK
	 NFY2C6U/2DflSy/J1d7JIewVsZ/SQi2bv5UQXQHnmf3jfDRcKYBv1YRxm+aeL1TcMVOn+
	 9oFDAaV8pH0wy/YMOcLHDsA06LYOmzsuTxVvqg0H/jt0feKDfrtfjKp6Lzp51kyxqXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODr4vBll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0899606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODr4vBll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164BE1F000D9;
	Sat, 19 Dec 2026 09:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674233;
	bh=s+jVxp8VIAMJK0BGEZjZTQesBe0tGzwheVvTYIqPGyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ODr4vBllcKmDAGbAATqBtgQ1STI5REdVWb5JlOXeLaApEphAenQSWvhFV+kiS87pV
	 YM9bfzFruNdMB1wHvqVS/30cMAf89fcbvtHAca6J58OSo4o8qyiKSZ42mg8LC6J8wl
	 g+8prf5T+pwu3A2b5i7tCfabU97j6bqH4qpHB/FR+J3Za3uVaVqKqKwYug2C3y4064
	 ldx/WUqpiuWg/zFRcMqsAn+ocKKp/dDviBkuIOzytOd+X5m4W/tPxHfbtyREZDk9a5
	 94/XPtQZy8MpmxJ2CbMU0wPvtE/aNCRCaT4R6j8WhsXVU0oCtHWRQRZKlzaaAsHxfI
	 aNukl7FVCpVCA==
Message-ID: <sashiko-outbox-279300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 11/14] media: mediatek: vcodec: support 36bit iova
 address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-12-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-12-kyrie.wu@mediatek.com>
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
Date: Sat, 19 Dec 2026 09:57:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: mtk-vcodec: 36-bit IOVA truncated in
  vdec_vp9_slice_setup_tile_buffer()
--

commit 1ef44c98e88a64cfd2e8aa4134dfab7ba941f71c
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: vcodec: support 36bit iova address

This commit sets a 36-bit DMA and coherent mask in mtk_vcodec_probe() when
probing MT8196 so the decoder hardware can use 36-bit IOVA addresses.

> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv=
.c
> index 25adf181c8af0..0296b39d98b40 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
> @@ -388,6 +388,13 @@ static int mtk_vcodec_probe(struct platform_device *=
pdev)
>  		return -ENODEV;
>  	}
>  	dma_set_max_seg_size(&pdev->dev, UINT_MAX);
> +	if (dev->chip_name =3D=3D MTK_VDEC_MT8196) {
> +		ret =3D dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(36));
> +		if (ret) {
> +			dev_err(&pdev->dev, "Failed to enable 36-bit DMA: %d\n", ret);
> +			return ret;
> +		}
> +	}

[Severity: High]
Can enabling 36-bit IOVAs here break VP9 stateless decoding on MT8196 by
truncating tile buffer addresses?

MT8196 VCP advertises MTK_VDEC_FORMAT_VP9_FRAME, and with a 36-bit DMA mask
bitstream buffers can be mapped at or above 4 GiB.  In
vdec_vp9_slice_setup_tile_buffer(), pa is a 64-bit dma_addr_t while tb is an
unsigned int pointer, so writing the tile descriptor drops bits 32..35:

drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp9_req_lat_if.c:v=
dec_vp9_slice_setup_tile_buffer() {
    ...
			if (tiles->mi_rows[i]) {
				*tb++ =3D (size << 3) + ((offset << 3) & 0x7f);
				*tb++ =3D pa & ~0xf;
				*tb++ =3D (pa << 3) & 0x7f;
    ...
}

This programs a truncated 32-bit tile IOVA into the VDEC LAT hardware,
causing IOMMU translation faults or DMA reads from an aliased 32-bit addres=
s.
Should vdec_vp9_slice_setup_tile_buffer() pack bits 32..35 into the low 4
bits of word 1 the same way vdec_av1_slice_setup_tile_buffer() does?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D11
