Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467360;
	b=SetBeYVKxtMbxUcidMelQvg3fADe6yzx1QmSSZnjq8lhnySA7NlwjpGFVBjeSEvn4MfJ
	 kkcz0IPD2f0ZnGxVNm8YT3RVJxaQ2ZtZ6eynRNLiiG3FY7UN1O7XZdbK+X5vYkP1hz+uE
	 cJO0OfHw81sWqKFCrtHc+kzUCgFPU8UfMjvJcESt5OLclQXQdaIzwBHMG52O6GHjWdLkJ
	 W3LqY4P8CgQk17kfZuyu5yW4I4hE9ddq32q4uf9aUhBzNxEUkru9hd7phx9aBA2vmHbDK
	 45ANr4i/droh1UX2v9TxmGvQIKYIlHc1mgteX9uYwNQ/c7oieQY3ksrjS4D4FXUEmzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467360;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AfQ0WD/6OAN/o0X3nUOwsExPIczWbnCAtZfHFqy4Da4=;
	b=ST1dLbaLF4hoKSA9ZXk2wpXwAD0a1QIzqMfPZwEQw3oQ4DrWoqAP4Xo2tAV5XjJwxqfY
	 ZYQbmZHQWVSVX8WHyuwgk4GSJo3oyaLcsM1O6vt2REDTPxPk+lNLJG7yMU5e/tAiJCk/u
	 5ffQtTLCPujc+apyVkBIo7VpLXMtymyfRIo/GaqCWGXh/EIeDS1N30IEoeywsNFKtuIH4
	 5u/lBMIfVTGja1sonO3RYK3NKrAI9zlWHKXCTSGjzXGCJfRezN3/sTy2FUwvctUNbYgpL
	 wFeeCer3dOlZsIItq+Phd7whevlDJjMSfyS0OZKwiAixWMylzIJoMKgqDM41m2Wuuag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsMV+8xA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F6D606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsMV+8xA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31D461F00936;
	Thu, 17 Dec 2026 00:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467360;
	bh=AfQ0WD/6OAN/o0X3nUOwsExPIczWbnCAtZfHFqy4Da4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nsMV+8xAXeYCTFIZrsxk1/5Km9zGQIopfuYVTf++JkT6d/SjoTOG/tJHrum2rPCLP
	 ak2qMkoTpi2B0hmzc9ndUizfGc4YW/21zhnmYONcJCsiXELLfyj/Se6ejbWW6njH3L
	 We/gv51HDzOX12SWCyLFJBR5LUB59yp0anVXVj5I81CZreIgG1DlCoyhIsRsKhEaof
	 ocZ+99HZetWNgD+pX/CZZsWbSDsOWixvPwzeeSxd45LTs3sARnF8fSFyzA9Za5q3E+
	 wzJtdEmYIRJhG+4O6yvFWv96uDMfIpQbkpq1+IZi+zge3Paf9HCVYd4aUO9L+QKqJN
	 q+tLrfcdvPWwA==
Message-ID: <sashiko-outbox-274258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 02/13] arm64: dts: rockchip: rk356x: Add the NPU and
 its IOMMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217001735.3242899-3-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-3-midgy971@gmail.com>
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
Date: Thu, 17 Dec 2026 00:29:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: rk3566t inherits NPU nodes from
  rk356x-base.dtsi
--

commit ab625f4991d3c9408a69149010dde01609598c29
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU

This commit adds the NPU (rknn_core_0), its IOMMU (rknn_mmu_0), and the
VD_NPU power domain (pd_npu) to rk356x-base.dtsi.

> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/b=
oot/dts/rockchip/rk356x-base.dtsi
> index 1a4562df20ee5..99d297167ff42 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> @@ -512,6 +512,15 @@ power-domain@RK3568_PD_GPU {
>  				#power-domain-cells =3D <0>;
>  			};
> =20
> +			/* These power domains are grouped by VD_NPU */
> +			pd_npu: power-domain@RK3568_PD_NPU {
> +				reg =3D <RK3568_PD_NPU>;
> +				clocks =3D <&cru ACLK_NPU_PRE>,
> +					 <&cru HCLK_NPU_PRE>,
> +					 <&cru PCLK_NPU_PRE>;
> +				#power-domain-cells =3D <0>;
> +			};
> +
>  			/* These power domains are grouped by VD_LOGIC */
>  			power-domain@RK3568_PD_VI {
>  				reg =3D <RK3568_PD_VI>;
> @@ -572,6 +581,36 @@ power-domain@RK3568_PD_RKVENC {
>  		};
>  	};
> =20
> +	rknn_core_0: npu@fde40000 {
> +		compatible =3D "rockchip,rk3568-rknn-core";
> +		reg =3D <0x0 0xfde40000 0x0 0x1000>,
> +		      <0x0 0xfde41000 0x0 0x1000>,
> +		      <0x0 0xfde43000 0x0 0x1000>;
> +		reg-names =3D "pc", "cna", "core";
> +		interrupts =3D <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
> +		clocks =3D <&cru ACLK_NPU>, <&cru HCLK_NPU>,
> +			 <&scmi_clk SCMI_CLK_NPU>, <&cru PCLK_NPU_PRE>;
> +		clock-names =3D "aclk", "hclk", "npu", "pclk";
> +		assigned-clocks =3D <&cru CLK_NPU>, <&scmi_clk SCMI_CLK_NPU>;
> +		assigned-clock-rates =3D <200000000>, <200000000>;
> +		resets =3D <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
> +		reset-names =3D "srst_a", "srst_h";
> +		power-domains =3D <&power RK3568_PD_NPU>;
> +		iommus =3D <&rknn_mmu_0>;
> +		status =3D "disabled";
> +	};
> +
> +	rknn_mmu_0: iommu@fde4b000 {
> +		compatible =3D "rockchip,iommu";
> +		reg =3D <0x0 0xfde4b000 0x0 0x40>;
> +		interrupts =3D <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
> +		clock-names =3D "aclk", "iface";
> +		clocks =3D <&cru ACLK_NPU>, <&cru HCLK_NPU>;
> +		power-domains =3D <&power RK3568_PD_NPU>;
> +		#iommu-cells =3D <0>;
> +		status =3D "disabled";
> +	};

[Severity: Low]
Should rk3566t.dtsi delete pd_npu, rknn_core_0, and rknn_mmu_0?

rk356x-base.dtsi is included via rk3566-base.dtsi by rk3566t.dtsi, and
commit e4832d190b4f ("arm64: dts: rockchip: Add new SoC dtsi for the
RK3566T variant") notes that the RK3566T lacks a functional NPU.

Without removing them in rk3566t.dtsi (for example with /delete-node/),
RK3566T device trees expose non-functional NPU nodes to board files or
overlays and unconditionally instantiate pd_npu at boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217001735.3242=
899-1-midgy971@gmail.com?part=3D2
