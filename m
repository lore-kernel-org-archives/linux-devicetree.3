Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917988;
	b=tL5Ef+an9PUhdyHHfU6BmigmG/nOSuk94TjVxr1cDQPtqs0lX8+cjbVMGjAcwXEiNaUB
	 kC4lngMCVM/kLHGVoU2CnB8g5PRElUp064RYNzieMY2FfUMNNEu8rdUzcQN5L6z9s94ys
	 YWtFVudwfubd0N7ZWNTFQNsUPLcsqVSTVuvzxMX8+I5qRvXhB/WEoYZiUEuRnDjjeVTbg
	 OUqC2XzI5mWBmJ1vw2VOJ4Y18XdOSQzofWz+D4UfviVhSz7HAcjlBbN9Cu520U2ylUWUr
	 nW+D7ChxqjpimcnLtEziGmOFmePNPZRuKFG55OmMhItOE4uPM1jwcigd9eOPwqhPSvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WDLMt28rjc/hf+klT2RHvUuNq9AJ9N5DUQEwpdINgqE=;
	b=pqCO3I7Vvh7mchLCcjPfJM9uKblpPuUAQlQ4tup/0QIQod+Xr16QDQIY/1uF2Gjts5Yj
	 +WyV++68SLZgIVK9/kj39knRlV6WLlGZfWBz2b/ZVba6sQ/sYL+tDyiZEWWnjzSFPntrz
	 stW80e88Kah8O7WG+8fqIfiUsNj5HpZAotGSDsHgAgZXDk2i95dQYchMDX0qAyGeObnJt
	 1OaCTqXhOyE0r8+MUcjFQ61ozRyMi3V6vm5AXZGRZ1QCgyx7yhA0DU3s4tFGjIqA6YsF/
	 qTiaBo7+TQXDShfpNAA4smpG0oNcwPk8gQ2NNgHBziGmxX9XfYSM7sQ8OYV+fepvBeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2ln3dcT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DD0606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2ln3dcT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17C841F000D9;
	Tue, 22 Dec 2026 05:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797917988;
	bh=WDLMt28rjc/hf+klT2RHvUuNq9AJ9N5DUQEwpdINgqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A2ln3dcTWzxb4+uLV2CeJPWljYjv0tS/I//8OLhI/QQpd4o+MeJMseT89zTzobxLx
	 VVXAFZT34sz/pQa9+e+poSGDFJfxZ/yS+fMwe4HmUKoIcjdlpifLWBm57f3wRbiVu1
	 t8cON5clEk36T6Q11zKaKeGo6ki6O/P1RD59AOZsAAXumBGySILfLz/+KH1XUoRPOP
	 Pv6CP+i6C6vjphm1PqXykiC14YIMj2upqQ5cl/iZeHqD7gwx6MTA0ath/m2/e9HX9s
	 GAlZy3yAQLL20VLVk7xYHXMeqt7LZaY03F/vPxdfOj2R37G5idZhlt+7TzAL908jnP
	 18STX5zmt0DJQ==
Message-ID: <sashiko-outbox-283812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 6/7] arm64: dts: rockchip: add NPU (RKNN) nodes to
 rk3576
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaxing Hu" <gahing@gahingwoo.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <def755476617057024a788c5e8bd7a7ce9030754.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
 <def755476617057024a788c5e8bd7a7ce9030754.1797916149.git.gahing@gahingwoo.com>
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
Date: Tue, 22 Dec 2026 05:39:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: undocumented rk3576-npu-iommu
  compatible and clocks
--

commit bcfd5d734540589fa7415817d1e9b238c5023976
Author: Jiaxing Hu <gahing@gahingwoo.com>

arm64: dts: rockchip: add NPU (RKNN) nodes to rk3576

This commit labels the PD_NPU power domain and adds the two RKNN NPU
cores and their IOMMU nodes to rk3576.dtsi, disabled by default.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3576.dtsi
> index f8bc79ac47ac5..e82a3ff923e6c 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi

[ ... ]

> +		rknn_mmu_0: iommu@27702000 {
> +			compatible =3D "rockchip,rk3576-npu-iommu", "rockchip,rk3568-iommu";
> +			reg =3D <0x0 0x27702000 0x0 0x100>,
> +			      <0x0 0x27702100 0x0 0x100>;
> +			interrupts =3D <GIC_SPI 247 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&cru ACLK_RKNN0>, <&cru HCLK_RKNN_ROOT>,
> +				 <&cru ACLK_RKNN_CBUF>, <&cru HCLK_RKNN_CBUF>;
> +			clock-names =3D "aclk", "iface", "aclk_cbuf", "hclk_cbuf";
> +			#iommu-cells =3D <0>;
> +			power-domains =3D <&power RK3576_PD_NPU0>;
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Should rockchip,rk3576-npu-iommu and the extra cbuf clocks be documented
in Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml first?

That schema only allows rockchip,rk3576-iommu with rockchip,rk3568-iommu
and restricts clocks and clock-names to two entries (aclk and iface),
so both rknn_mmu_0 and rknn_mmu_1 fail make dtbs_check validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797916149.gi=
t.gahing@gahingwoo.com?part=3D6
