Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927269;
	b=eYUum2Jw77/rTbDPkudIuqLzRphcrdVJ59kqUM3TEBXxihPnAKG2tVTOSgLnrUEQJ8VB
	 9jH8KWobUBZ7jzUwF9D98lsEXz54CyJEWaNz4TmQKRHItscalsxmmVYHgPyVAIH/C5Bte
	 3pWWYxVKMMqmptZOKVQ5+CefLtyuSfchRTDE5uRmsj+B9KbGWFnVZ35iozcoc7c/AHKFt
	 K6oVZ+fuM8RTY87LjAmxys2YtfhmSb3j+BKn2UqD38JZpxM+2x3gIKov9iojOTL+phxMk
	 fMtdQVMGu9KJ5Shp69YawRwrQ6nrOh24+rHuFiiTjMm/7qf/BhhQDTV32przzLqZUnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CtuTIwvcPV0tYC0MFCu5PWWpzBRCLqRJImWjLVaxoVk=;
	b=xWmhJ8UxMkj0rkbYQQNDUdni5M8SxCWUozV3X7dM35YEWNGGJM+uWOappJMri1AT+7B+
	 ByXEZ/KODNLJWDxCGg0YiRsPcvp78UnrjzvykufNLS7Rq9tsBN/4xzO3/3wuIL8SuOdPc
	 jmc+FP8IjeE4fn8ca9fpr/xvP71F8SeVIuW5RFZEkfAacC6NJTw5qb+9jRQ9U6w9tDVll
	 DUCZsbNii1wQrXhQw6nc74tt4AsGsPbVg1c+eh20/9+TR+eHbf8bboWUxnUAO3aM+wPh6
	 G4m/Fln7ef2McJGFic+OohWw3sCUXSs5RUpGLXCJ9KJqpBpDpFID2pFjyUoPq+iXq3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkrKGHa6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1C0606A69D
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkrKGHa6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350341F000DA;
	Tue, 22 Dec 2026 08:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927269;
	bh=CtuTIwvcPV0tYC0MFCu5PWWpzBRCLqRJImWjLVaxoVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SkrKGHa6Sdpwyo0qTHsxsMYqF3mUCfw+fpKRsORlRkKVyahdKXZ2LjBXkvLhF6m+k
	 dFWQ7IXlKHndc9SfS44iUv5EaLythArAB5cH0n20DYKE2cD/X+o2oo59br48/H8YTO
	 rogC83QHgiarKjNRVPj0ZxLUlMh37l+opC/Gg71XrgWEXmmfc4zm5BG9pEcyBptwYU
	 u7mbHRc1xORhXIoCkqCibMSWope1LzWI2ki/6Z8I0smbA7hI/DGT7a0EFUeGdJQ6jI
	 QZu0NUKpyvOJIBWhE0uI45XKNqCKHAAtCRYi24uoX7WaDlaEnJB5vMLaa9U8OM0Wz1
	 cpDLa7BmqhusQ==
Message-ID: <sashiko-outbox-283963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 12/13] media: mediatek: jpeg: add jpeg compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-13-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-13-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 08:14:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] media: mtk-jpeg: parent-child ARM SMMU v3 IOMMU domain mismatch
  on MT8196
- [Low] media: mtk-jpeg: missing const qualifier on
  mtk8196_jpegenc_drvdata
--

commit a5c91eb73d2619244a1867dcc149fcbc7e6a64a1
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: jpeg: add jpeg compatible

This commit adds MT8196 JPEG encoder and decoder compatible strings and
variant data, and updates Kconfig to allow enabling the driver with
ARM_SMMU_V3 and without MTK_SMI.

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c b/drive=
rs/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> index 7e4fd36dde01d..31a0fbc0769b4 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
> @@ -1971,6 +1971,20 @@ static struct mtk_jpeg_variant mtk8195_jpegenc_drv=
data =3D {
>  	.jpeg_worker =3D mtk_jpegenc_worker,
>  };
> =20
> +static struct mtk_jpeg_variant mtk8196_jpegenc_drvdata =3D {

[Severity: Low]
Can mtk8196_jpegenc_drvdata be declared const?  Both struct of_device_id.da=
ta
and struct mtk_jpeg_dev.variant treat it as read-only, like
mtk8196_jpegdec_drvdata; omitting const puts this table of function and ops
pointers in writable .data instead of .rodata.

> +	.formats =3D mtk_jpeg_enc_formats,
> +	.num_formats =3D MTK_JPEG_ENC_NUM_FORMATS,
> +	.qops =3D &mtk_jpeg_enc_qops,
> +	.m2m_ops =3D &mtk_jpeg_multicore_enc_m2m_ops,
> +	.dev_name =3D "mtk-jpeg-enc",
> +	.ioctl_ops =3D &mtk_jpeg_enc_ioctl_ops,
> +	.out_q_default_fourcc =3D V4L2_PIX_FMT_YUYV,
> +	.cap_q_default_fourcc =3D V4L2_PIX_FMT_JPEG,
> +	.multi_core =3D true,
> +	.jpeg_worker =3D mtk_jpegenc_worker,
> +	.support_34bit =3D true,
> +};

[Severity: High]
Does multi-core DMA work on MT8196 under ARM_SMMU_V3 when vb2 buffers are
mapped on the parent device?

mtk_jpeg_queue_init() sets src_vq->dev and dst_vq->dev to ctx->jpeg->dev, so
vb2_dma_contig maps buffers into the parent device's IOMMU domain while
mtk_jpegenc_worker() and mtk_jpegdec_worker() program those IOVAs into the
child hardware cores.

Unlike MTK_IOMMU, arm_smmu_device_group() uses generic_device_group(), givi=
ng
each platform device its own isolated iommu_group and iommu_domain.
arm_smmu_insert_master() also rejects any StreamID shared between two
platform devices with -ENODEV.

With iommus on both parent and child nodes, sharing a StreamID fails child
registration with -ENODEV, while distinct StreamIDs leave parent-mapped
buffers unmapped in the child's SMMU domain and cause DMA translation fault=
s.
The same applies to mtk8196_jpegdec_drvdata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D12
