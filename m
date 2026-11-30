Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036073;
	b=ksR1/vBTUtMSItYWk1ZTXVHsiu+GjZyxZLhA0vzBKL+bA6uER0lezaDN5otyx5wXLZ+f
	 7fxJ1dUP5eDlu5Wd5eScd6mukMcJ4mk5DTpyroAvM9qSqLEykZF/hpMi9VQz6Z8jdGZwM
	 yFOftNTX2TQvWTTjgbYf07ViPuncJ1L7Kv8zuUSNRYtO+2H2v5x9cKEu5IxqwDqFe+6XG
	 9XKliwli9LmeBUyrcvM8HFN1eQyF3lqw0YNDWEw5EtiC+XktICPLqF+jdkCrY1epnEWys
	 z19ViYOmACmnfKKbW0qhgOekWCH5SKUjftWz5xgXQXOx7PgEq4Z4nHsY2p1mYsoVCxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=b0WFYJKEtRyTuZccaGCxt1tnz4HpcPz0/8t44r2h+2U=;
	b=ojCySTGyVV1ER1L4q/+OAijrk1n6Rkn583Se3g12343qm1OX+gss0fI/kXJo6Oy1B1X2
	 lchoaxUcpeo7msaRUu7SsEblMYunU/9HFzzZi1U301k0+xjJ50+5b6vk+xg5ARhKp1C5l
	 zyDJAFTcJcplWJnE4kUWXqwyJDXxcxn6Iu1zBauUD7s1ZVYiUHw0rTPpsMDdB3QKtN0rJ
	 ghqh7AVozIZt28FYJfXb8MUdTAwAqGiQayH73iVioY+VHMNHfATOKvti4CJkDRQiZTwlk
	 gZzH4jy3xPWjjsNjIut9gRpuTUlGfjFE4GeI5uyL52FDAT1Qd+a3KpZYEzwXW8Y/qkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0OvAZTZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EA5606A335
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0OvAZTZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6961F00923;
	Mon, 30 Nov 2026 10:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036072;
	bh=b0WFYJKEtRyTuZccaGCxt1tnz4HpcPz0/8t44r2h+2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o0OvAZTZo42LHPEsd8MvC/dquAWJcuc4m6QizA7vBQZdTqKW3fD4s4B5tFO7DVmKF
	 8hdcptb17rL8UmQbQm7j+SI2ZQ1z2yLoWBl1Vpx+KJo02RZCuPQqoZJ4wzL2OGZDbO
	 TYj1Gm8BrqNgbeEEUSgWjCo2bDU/VGtoZIPHldtp+LU0zjCliwT/pK1MqAiYiS289q
	 dTscpkkqT3651od5XZ44OvWNAkYFP/7IRR5fTdwySvkCba80J/KXMwCbBFl8/Osf3R
	 /NVZJTFO2zOCFTc+Pkwb9kZO6/ShtvwO8ydTayCqF2nqY2Dn9U7/1z9prUozVn/tP3
	 nv6SrFho6xHEA==
Message-ID: <sashiko-outbox-240892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/10] dt-bindings: interconnect: add the Qualcomm
 SA8775P Titan camera NoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261130104955.1288089-4-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <20261130104955.1288089-4-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 10:54:31 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: interconnect: interrupts listed before clocks in
  sa8775p-cam-icc
--

commit d9a32910bffbb61c78f620e8bcbcccac6a24e2c5
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC

This commit adds the Device Tree binding schema and interconnect ID header
for the Qualcomm SA8775P Titan camera NoC.

> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-=
cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-=
cam-icc.yaml
> new file mode 100644
> index 0000000000000..6e771d8d0e7bc
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc=
.yaml
> @@ -0,0 +1,163 @@

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - qcom,sa8775p-cam-icc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: GCC camera AHB clock
> +      - description: GCC camera HF AXI clock
> +      - description: GCC camera SF AXI clock
> +      - description: camera slow AHB clock source
> +      - description: CPAS AHB clock
> +      - description: camera core AHB clock
> +      - description: camera fast AHB clock source
> +      - description: CPAS fast AHB clock
> +      - description: camera NoC AXI clock
> +      - description: camera NoC AXI clock source
> +
> +  clock-names:
> +    items:
> +      - const: iface
> +      - const: gcc_axi_hf
> +      - const: gcc_axi_sf
> +      - const: slow_ahb_src
> +      - const: cpas_ahb
> +      - const: core_ahb
> +      - const: fast_ahb_src
> +      - const: cpas_fast_ahb
> +      - const: camnoc_axi
> +      - const: camnoc_axi_src
> +
> +  power-domains:
> +    items:
> +      - description: Titan top GDSC
> +      - description: MMCX power domain, for the camera NoC clock rate
> +      - description: MXC power domain, for the camera NoC clock rate
> +
> +  power-domain-names:
> +    items:
> +      - const: top
> +      - const: mmcx
> +      - const: mxc
> +
> +  operating-points-v2: true
> +
> +  opp-table:
> +    type: object
> +
> +  interconnects:
> +    items:
> +      - description: config path from the CPU to the camera config space
> +      - description: camera NoC HF port to DDR
> +
> +  interconnect-names:
> +    items:
> +      - const: cfg
> +      - const: hf
> +
> +  '#interconnect-cells':
> +    const: 2
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +  - power-domains
> +  - power-domain-names
> +  - operating-points-v2
> +  - interconnects
> +  - interconnect-names
> +  - '#interconnect-cells'
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/qcom,sa8775p-camcc.h>
> +    #include <dt-bindings/clock/qcom,sa8775p-gcc.h>
> +    #include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/power/qcom,rpmhpd.h>
> +
> +    interconnect@ac1a000 {
> +        compatible =3D "qcom,sa8775p-cam-icc";
> +        reg =3D <0x0ac1a000 0x9400>;
> +
> +        interrupts =3D <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
> +
> +        clocks =3D <&gcc GCC_CAMERA_AHB_CLK>,
> +                 <&gcc GCC_CAMERA_HF_AXI_CLK>,
> +                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
> +                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
> +                 <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                 <&camcc CAM_CC_CORE_AHB_CLK>,
> +                 <&camcc CAM_CC_FAST_AHB_CLK_SRC>,
> +                 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
> +                 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +                 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
> +        clock-names =3D "iface",
> +                      "gcc_axi_hf",
> +                      "gcc_axi_sf",
> +                      "slow_ahb_src",
> +                      "cpas_ahb",
> +                      "core_ahb",
> +                      "fast_ahb_src",
> +                      "cpas_fast_ahb",
> +                      "camnoc_axi",
> +                      "camnoc_axi_src";

[Severity: Low]
This isn't a bug, but in DT binding schemas and example nodes, interrupts
should be listed after clocks and clock-names (and before power-domains) in
properties, required, and examples to match the canonical property order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130104955.1288=
089-1-atanas.filipov@oss.qualcomm.com?part=3D3
