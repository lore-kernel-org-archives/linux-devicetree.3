Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927084;
	b=V4JVV2R9s2ccc8XBdP7JEhRxIFJrc5BVnuhExHdd18j8pKn3swUWG+7mwhkWASI/Y/IA
	 1bOVmpGwHjI4BU8Lhx07Sfu2DB8R6+ar2V9clGWB+JmD43FzCxMmvJ2FAP5tn+EJy5vQ7
	 Ed3apq7n+KLXMoloCwGF8ejrqJiJt8+7B2O/204mtwUZ4+QcG4iyuEviWyIv0XJhooXCT
	 /RjsR6QqhVwS7UPXlTf0IKK6//Zt1nv04+vEbIvniBizKc+lwOreeJR5RyCAs9SMGHj7/
	 RZLcD0LtZl5hQi65d0RtbTEpo5dSAmEi66r5UycfA794gPDNWkt7WJUIl08KanMVJBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=APrYVXxrLiQShyo82BRDrwv6EGPGrZxHW7/RFRM3+A8=;
	b=ygI5HhosC3eahKR40XIQLPW0bHortQ/6VvhwVuGBNaUUULP7p+8VaAvqgwBPuB+yUXQn
	 mrOhCBZrvpKNcH75wK1MxtbJneXYYa6gJovHHV5sNW65ejTppY7mlqU+w3nCZTVL6jUK/
	 /JG6/XcY38ouny5ixrBPv31hS+ZDHSm23dqFLMWukEYu18w2FVQsO/fZ851cTbEWU8SWz
	 wrI9R9qFSwlv1mQoaZKS8zMBUPGjy0fWPune85Z9YQgsu4PVot4kMOJF/1hQVdpVqCKQj
	 pb/jhDx6w+6HqPYOWVqgdPGcxqu6AH/hKkICxDkCybEvJteZGcB+E/ex6I4FtrGlCvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvTAQURM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325AB606A33F
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvTAQURM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A1FA1F000DB;
	Tue, 22 Dec 2026 08:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927083;
	bh=APrYVXxrLiQShyo82BRDrwv6EGPGrZxHW7/RFRM3+A8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JvTAQURMIlzmegJMJiPsXD19NjVIYQGEHRVeeu5FE/bkrLTTKZrAmMQYS+UsukxP0
	 PxWv6G9jY3tsSvV6evZVtciskzsonFMozXQqrqIfqT4OcxwOlkVqXISxPYeXgslI/C
	 nL5/oqWI9+KCeiTBLveQubAPLr6E3vOzfJ7oQMYjfPZs26t5UG/X5WALHpz7BXFoL8
	 SvPCUr6qblwRyumyUzY2baTWMotbSSjWLxcZSo8qM8IIjtvDOrMGzot0t2SqEQLsNg
	 AmDtTrh/xq5zhy72LlBBeU1Q2tVtWw3TjRQ70e2PQ1EfAOwZWYhty74ClNPgAixD2J
	 iUYF4n4HBZolA==
Message-ID: <sashiko-outbox-283962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 13/13] media: mediatek: jpeg: add jpeg smmu sid
 setting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-14-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-14-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 08:11:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: mtk-jpeg: duplicated SMMU init and redundant %pe in
  dev_err_probe()
--

commit 331bc9bbd6b34fec81f75672185e65df980e67e1
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: jpeg: add jpeg smmu sid setting

This patch configures the JPEG decoder and encoder SMMU stream IDs for
MT8196 via a syscon regmap, and moves SMMU initialization ahead of
publishing the child device in probe.

[ ... ]

> diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c b/dri=
vers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c
> index 6b636ec63434a..508ed4ff53695 100644
> --- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c
> +++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_dec_hw.c
> @@ -613,6 +613,25 @@ static int mtk_jpegdec_hw_init_irq(struct mtk_jpegde=
c_comp_dev *dev)
>  	return 0;
>  }
> =20
> +static int mtk_jpegdec_smmu_init(struct mtk_jpegdec_comp_dev *dev)
> +{
> +	struct mtk_jpeg_dev *master_dev =3D dev->master_dev;
> +
> +	if (!master_dev->variant->support_smmu)
> +		return 0;
> +
> +	dev->smmu_regmap =3D
> +		syscon_regmap_lookup_by_phandle(dev->plat_dev->dev.of_node,
> +						"mediatek,smmu-config");
> +	if (IS_ERR(dev->smmu_regmap)) {
> +		return dev_err_probe(dev->dev, PTR_ERR(dev->smmu_regmap),
> +				     "mmap smmu_base failed(%pe)\n",
> +				     dev->smmu_regmap);
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Can mtk_jpegdec_smmu_init() and its identical copy mtk_jpegenc_smmu_init()
in mtk_jpeg_enc_hw.c be consolidated into a static inline helper in
mtk_jpeg_core.h?  Both modules already include mtk_jpeg_core.h, and the two
functions differ only in the component device struct type.

Also, both helpers pass "(%pe)" to dev_err_probe(), which already prepends
the symbolic error code automatically, causing the error to be printed
twice in probe failure logs and deferred-probe debugfs entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D13
