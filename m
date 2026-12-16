Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451610;
	b=JyPQl5ptAI8E9Lab51hN5dIg8P2Vm9XoalaHA9Z87iv2Qwl2SeHuVh9lYHA5cX/VP06n
	 Y/ModhpTYD1AAIfclVgmEKbHZ32paXN7dV5jA0oLWJy9U+W53529rPYqUbcd+a9mam8mN
	 gPUSO3eUcpHbXeW79PtMS9skSYd6ZoKBOkRZbYvTtN5X18KPzU4Xl70Vh/WGRQwBuwx/L
	 REw0js6W8ElddgFrwIHHADBBrrDshHGrE9i/LgVHrM7yCPg4xKnJn2W2TJ60WMEysX3cA
	 i/sQ+zL17XqJro0WtPf1cMP+r5vtP0yEANF1KRvF8k4SdYG4ux96Umdv6SLnwqsAiKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LQEIlXZJ/rHQO6/uz3lvL4h+g9FRgYTPr/iTR0YlXBc=;
	b=qiZmRM4fhb0Jr2SBuoWcYFXzSdn5L33jdbtWMJOigRwPE13vm+mDW89VkgbReNMrYIEb
	 Z9KdERR1p/55xwBj1m08KA8R2rsIXK3OrMzdS5KgbvALju+F+Anq7zdenxcPy58mX7BAe
	 NaElIUt22121jSJPpKopFpOcitYEEVFemmYEoQ+YwRLgrLic/ZZAxqWBMPiuUzKTGAFxF
	 W8ljUuJTtIJs7opwT/zopHBAZYhKzgPJzDwqnaY34MEw/dIRemkqZRtuDKOV1Sz+BF0Bv
	 PAUrqr2UG28wy2WXMMHe29AXzk6vE3be2oo1tn3UhtS6fA2tl3RUzml27HZrJWThMQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWIbUT2j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C99606B560
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 20:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWIbUT2j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BF451F00936;
	Wed, 16 Dec 2026 20:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451610;
	bh=LQEIlXZJ/rHQO6/uz3lvL4h+g9FRgYTPr/iTR0YlXBc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RWIbUT2jfYuSf2Q601TSVTZFkDdjpibbT+bNToQELfwg0jiR2/sW7WKLyZ4V8UfLs
	 75jRnRPdST3khVnOw0JZFibvceWrtqCfC2fTg1qC/FFJ9PmPhv9K2BGG9yhX4Iwv9E
	 AynJo1cHcQs0PTiy7sVI+KS2CioF1DUQGX7a2MGht8x/HTTBtBBRcnNfz6HKmPSV+e
	 ZKW6w8G6Qy+G/25phq0lHqIpLSY45sy7eUz++OeoeRq7j+p8SIHUlrWAiszARmLVOb
	 vJM8koiDD15EGnGBpY1BuWa7A0NoB+q2KevNbeYJlPaAPXlsSQIJ8ahVLLV7UiAzOc
	 y7wznFwMERkxw==
Message-ID: <sashiko-outbox-273793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: renesas: r9a09g056: Add IVC and ISP
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261216195910.3028043-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261216195910.3028043-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261216195910.3028043-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Wed, 16 Dec 2026 20:06:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: renesas: ivc node violates
  renesas,r9a09g057-ivc.yaml schema
- [Low] arm64: dts: renesas: isp node violates arm,mali-c55.yaml schema
--

commit 4d6e6cb93eed3d7a0bfa0337221fe942c31a8832
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

arm64: dts: renesas: r9a09g056: Add IVC and ISP nodes

This commit adds the Input Video Control Block and Arm Mali-C55 ISP nodes
to the RZ/V2N SoC device tree include file.

> diff --git a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi b/arch/arm64/boot=
/dts/renesas/r9a09g056.dtsi
> index 175e24c98e11d..aa29383cfd25e 100644
> --- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> @@ -1719,6 +1719,53 @@ queue3 {
>  			};
>  		};
> =20
> +		ivc: isp-input@16040000 {
> +			compatible =3D "renesas,r9a09g056-ivc", "renesas,r9a09g057-ivc";
> +			reg =3D <0 0x16040000 0 0x10000>;
> +			clocks =3D <&cpg CPG_MOD 0xe3>, <&cpg CPG_MOD 0xe4>,
> +				 <&cpg CPG_MOD 0xe5>;
> +			clock-names =3D "reg", "axi", "isp";
> +			interrupts =3D <GIC_SPI 861 IRQ_TYPE_EDGE_RISING>,
> +				     <GIC_SPI 860 IRQ_TYPE_EDGE_RISING>,
> +				     <GIC_SPI 864 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "isp_vvalid_ifp", "isp_vvalid_irp",
> +					  "isp_int_fstop";

[Severity: Low]
Does the ivc node pass make dtbs_check against
Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml?

That binding restricts compatible to const: renesas,r9a09g057-ivc, so
renesas,r9a09g056-ivc fails schema validation.  It also limits interrupts
to maxItems: 1 and sets additionalProperties: false without defining
interrupt-names.

Should the binding be updated in a prerequisite patch, or should the ivc
node be adjusted to match the existing schema?

[ ... ]

> +		isp: isp@16080000 {
> +			compatible =3D "arm,mali-c55";
> +			reg =3D <0 0x16080000 0 0x80000>;
> +			clocks =3D <&cpg CPG_MOD 0xe5>, <&cpg CPG_MOD 0xe4>,
> +				 <&cpg CPG_MOD 0xe2>;
> +			clock-names =3D "vclk", "aclk", "hclk";
> +			interrupts =3D <GIC_SPI 859 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 865 IRQ_TYPE_EDGE_RISING>,
> +				     <GIC_SPI 866 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names =3D "combined_interrupt",
> +					  "fr_dma_writer_linetick_out",
> +					  "fr_uv_dma_writer_linetick_out";
> +			power-domains =3D <&cpg>;

[Severity: Low]
Will the isp node fail make dtbs_check against
Documentation/devicetree/bindings/media/arm,mali-c55.yaml?

That schema limits interrupts to maxItems: 1 and enforces
additionalProperties: false without documenting interrupt-names or
power-domains.  The binding would need a prerequisite update to allow
these properties, or the node would need to match the current schema.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216195910.3028=
043-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D1
