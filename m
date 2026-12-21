Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855810;
	b=ACMg6KHEWYsa3XNJiEasil2L8rTpxvyqEM5p0sYDj94508y2B7B9x4XYda2Lp2N9irJk
	 q1kVmM+A1nmZFfvSJ9qhF+EExMH7hb6bb7Nfzdt5b3ac129OQI516QZRk1RCdw+tZRdft
	 Vqijx3k6JJZsPW7TuwFvmQOF36j60HCcREzh8kRcTtElC2YnK9E+3DKwvAbzzqRt/U+yf
	 FZXAKo7mYE/J59/6p26wcUU3bbrmHImHHq2J3sde43KAHr4RfkZUoyHBZjlsiYTb26oYo
	 xe+OXdBcFVtqpyxKeQi5gWZP0zTUvb4Mfkp9lFzfKlwzwIEoYSW2I9U7Kg4zmSvAIGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l9/HBtnqwkMLa2MstMGWf8jBxSg1SqAKSnocefsvEPE=;
	b=VTqAZkKOqyhzHvIz4bfDJ/mMlb97F5CYHoTvoX28qGvsP1kfcoJStkZUz2fa25OuFepe
	 TMzWFBimsuC2Dog7lH0W4JhjouqJvRraUm7u3R4WXxAOVpvn7jn8aCjF+SS37QO4bafX2
	 d+gLaBhBIfK+bd6h3GQSH2DuhBgWCYV03NwiXdiuhQoJ2QDDJvdmcXRowucX9FFr/ueEP
	 yK0FeIGsHHdwMBmA/K/F2mC8p4iXzCMwVbsIHJpBU/BwYnJDoPaVj4sMr7eKLXdCL4b+r
	 PF/VhRYE/7tO7WYAxOvr1dn0BMM6RdM0bClrWaPhopLsvoBuUP/7GNItC3seVcLUFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBmGqsvh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEB9606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBmGqsvh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4D31F000D9;
	Mon, 21 Dec 2026 12:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855810;
	bh=l9/HBtnqwkMLa2MstMGWf8jBxSg1SqAKSnocefsvEPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JBmGqsvhp6KT9/xMaTlGaL+65KIYbk9qialYt0Q+8qLQxNdBAWyZUM7qcZtC0L05Q
	 Up4onSEGfhkbsvJ6z2jnzU88Z8dstMnA+PNNGm9wMQT3rYUGnj/yGqHAOPLZVnd0dM
	 qDBwmCciQ94xKdG+zBUNivbY4SI/5a1edJn3ywYekE8RywMpuf7hbOsUpyFMnSDevt
	 PY+TVSh1Q9Y4K9kQ6Ag5UcoLcvug6JqBeUpLalETXZYNj8OzlKz0IStNNgFIofJs5B
	 u5zsAcGRnElbOx1Yx/YVf+tQDf0LdGmBUVAVzHiuW2khePpWEpopIKbKUN4eZ4aelk
	 izKJzCCaxVlJA==
Message-ID: <sashiko-outbox-281598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 05/05] arm64: dts: rockchip: rk3568: Use the
 NPU-specific IOMMU compatible for the NPU MMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221115714.99826-6-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
 <20261221115714.99826-6-midgy971@gmail.com>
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
Date: Mon, 21 Dec 2026 12:23:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: rockchip: unmatched rk3568-npu-iommu breaks
  rknn_mmu_0 binding
--

commit 6643c6ae0ae7d375ca4516a29ecf446ebcdaaab7
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the=
 NPU MMU

This commit changes the compatible string of the RK3568 NPU IOMMU node
rknn_mmu_0 from rockchip,iommu to rockchip,rk3568-npu-iommu.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3568.dtsi
> index 1801202f95811..c3bdf20f4ca04 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -28,7 +28,7 @@ rknn_core_0: npu@fde40000 {
>  	};
> =20
>  	rknn_mmu_0: iommu@fde4b000 {
> -		compatible =3D "rockchip,iommu";
> +		compatible =3D "rockchip,rk3568-npu-iommu";
>  		reg =3D <0x0 0xfde4b000 0x0 0x40>;
>  		interrupts =3D <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
>  		clock-names =3D "aclk", "iface";

[Severity: High]
Does removing rockchip,iommu without a matching driver entry break
binding for rknn_mmu_0?

rk_iommu_dt_ids[] in drivers/iommu/rockchip-iommu.c only matches
rockchip,iommu and rockchip,rk3568-iommu, so rk_iommu_probe() never
binds to rockchip,rk3568-npu-iommu.

On boards enabling the NPU such as rk3568-rock-3b.dts,
iommu_fwspec_init() gets NULL from iommu_from_fwnode(), leaving
rknn_core_0 deferred and failing IOMMU setup.

Adding rockchip,rk3568-npu-iommu to rockchip-iommu.c before this
change, or keeping rockchip,iommu as a fallback compatible, would
keep rknn_mmu_0 binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115714.9982=
6-1-midgy971@gmail.com?part=3D5
