Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435403;
	b=ncGX7AP5pgaQuN43dlqZTsL7JViZTYO6DtwzdpgtQJBNMW/Jp23yu8Q8HKSBsh3TZhW9
	 zFND3QQnYTQoq6x2O2f6hEBP05LT89E3pQUuGFvdPTd1wcp2zIPG6THVt2SwA7S82E8Oo
	 X6OEsi4S6u8+8+7Bof21Ln/0kfdz8fVKZQNOaTVuPXi5jimLpuhle2IcZ8Gabn/+R5dvf
	 dwe3Ca+lCY9/PitVA9SgiW5FiSmdHImvYTKvebwjy4mFVNHLF75e5Objz1UBybzzlZDQp
	 abcj6Uv3b8jg9xRwXPJJkKQUFxAadJaALMODFTA3jfIIFwgJsnaSxGgJ77KKh754XXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ymQq7+sO1YMQ+EqKb7gmeMkr4KrkkJfd5HXJUhqcT+o=;
	b=wccqx9eaYq5R/oca0LGCWyQS2koG/xT047SJo0YWCydil9xWmEMyhnI6LlBxPrq5sDPH
	 1pM3DD5UevtRDFE/yo+wBsl/jZ3fTsDqGF+3/rbGysFZVwOwFshaffl/IpbwJdy62vlKr
	 SRI7sWPVoMYFjxo5pc/Lf+iAjnGWLMYbbW79KDmxNpAtc3MvFc6xoWzXHIBK89rXs0FFH
	 2L/CLoHMtlZGcvB60cNNs2DSJcBQxjI3KyucwGLeXSyumOeHXX6DvCxYZi8oQV6CY+5sg
	 PgLUMqlNPidEx2nUKEMgHii4CklgOb5p8Y6ZOqEgqJ3+OXiETa8xW0Y1BZChyLuX3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaehOsVj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E25606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaehOsVj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D267B1F000D9;
	Mon, 28 Dec 2026 05:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798435403;
	bh=ymQq7+sO1YMQ+EqKb7gmeMkr4KrkkJfd5HXJUhqcT+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AaehOsVj4bFXYBev7URzs8SEI/XaWA9ER391KuIk36U5c0kyQIVxbQJ59g/U3UIUv
	 61DiDZWTjPK6oFZPFXs1iQ0VD5R83Zwrzi4xN/Xt30wW4b6ksIT6Hry8f19Fgvypzs
	 4VSPmTiSNnGeRkD1YK6hmZou6kbeeb13VkMZAcH5aRMpuYSekfS94AmrfuJVtRcTzH
	 63tNgfngm1uO/KVQKWkII/4gOZiEyL5AteSILbwqdL7YkA+UrGdNg9Ekqy3JVz2aui
	 Cc3jQp4Ln7m+w8dEz4q66+/WPYC5wiem2Z0C2B1tD/spSsH+3474PiDul+ED6x+bnD
	 ohgXl0RMYHOgA==
Message-ID: <sashiko-outbox-289996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: phy: Add bindings for the Amlogic
 Meson CVBS DAC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com>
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
Date: Mon, 28 Dec 2026 05:23:22 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] dt-bindings: soc: amlogic: literal video-dac breaks child
  node validation
- [Medium] dt-bindings: phy: invalid generic fallback compatible
  amlogic,meson-cvbs-dac
- [Low] dt-bindings: phy: hardware clocks and S4 reset omitted from CVBS
  DAC schema
- [Low] dt-bindings: soc: amlogic: video-dac allowed on AO and AXG
  sysctrl variants
- [Low] dt-bindings: phy: 2-space example indentation fails
  dt-check-style strict
- [Low] dt-bindings: phy: commit subject repeats redundant word bindings
--

commit dcc20220bed14d293fb32a87e3991a2b8834e658
Author: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC

This commit adds the Devicetree binding for the Amlogic Meson CVBS DAC
PHY and adds it as a child node in the Meson HHI sysctrl binding.

> dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC

[Severity: Low]
The "dt-bindings:" prefix already indicates this adds a binding, so
"bindings" in the subject is redundant (for example, "dt-bindings: phy:
Add Amlogic Meson CVBS DAC").

[ ... ]

> The VDAC clock is part of the VPU clock tree and is currently managed
> by the DRM CVBS encoder through the VPU node, so this binding does not
> describe a clock for the PHY.

[Severity: Low]
Should the binding describe the hardware clocks and S4 reset line even
though the DRM driver currently manages the VDAC clock through the VPU
node?

All covered SoCs have a dedicated VDAC clock gate (CLKID_CTS_VDAC0 or
CLKID_CTS_VDAC), and S4 also has a separate CLKID_CDAC clock outside
the VPU clock tree (in drivers/clk/meson/s4-peripherals.c) plus
RESET_VDAC.

Because the schema sets additionalProperties: false without clocks or
resets, DTS nodes cannot describe these hardware inputs.

> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac=
.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> new file mode 100644
> index 0000000000000..e759890563f0c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> @@ -0,0 +1,90 @@

[ ... ]

> +  On GXBB, GXL, GXM and G12A SoCs the CVBS DAC node is the child of a
> +  syscon node with the required property:

[ ... ]

> +  compatible:
> +    items:
> +      - enum:
> +          - amlogic,meson8-cvbs-dac
> +          - amlogic,meson8b-cvbs-dac
> +          - amlogic,meson-gxbb-cvbs-dac
> +          - amlogic,meson-gxl-cvbs-dac
> +          - amlogic,meson-g12a-cvbs-dac
> +          - amlogic,meson-s4-cvbs-dac
> +      - const: amlogic,meson-cvbs-dac

[Severity: Medium]
Should the generic "amlogic,meson-cvbs-dac" fallback be dropped from
compatible?

These SoCs do not share a single programming interface: GXBB, GXL/GXM,
and G12A use different register offsets and enable/disable values in
drivers/gpu/drm/meson/meson_encoder_cvbs.c, Meson8/8b need nvmem
trimming, and S4 is a standalone MMIO node instead of an HHI child.

Generic family fallbacks are disallowed when software cannot operate
the device generically; incompatible generations should use
SoC-specific compatibles, falling back to an older SoC compatible only
where the programming model matches.

Also, the description mentions GXM, but compatible neither lists a GXM
string nor documents a fallback for it.

[ ... ]

> +examples:
> +  - |
> +    video-dac@2f4 {
> +      compatible =3D "amlogic,meson8-cvbs-dac", "amlogic,meson-cvbs-dac";
> +      reg =3D <0x2f4 0x8>;
> +
> +      #phy-cells =3D <0>;
> +
> +      nvmem-cells =3D <&cvbs_trimming>;
> +      nvmem-cell-names =3D "cvbs_trimming";
> +    };

[Severity: Low]
All three examples use 2-space indentation, which fails
scripts/dtc/dt-check-style in strict mode (it requires 4-space
indentation for YAML DTS examples).

> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-=
gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic=
,meson-gx-hhi-sysctrl.yaml
> index f3a85c67ce8a8..0285ac1dad891 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml
> @@ -24,9 +24,18 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
>    clock-controller:
>      type: object
> =20
> +  video-dac:
> +    $ref: /schemas/phy/amlogic,meson-cvbs-dac.yaml#

[Severity: Medium]
Does listing video-dac as a literal key under properties break
dtbs_check for unit-addressed child nodes?

amlogic,meson-cvbs-dac.yaml requires reg and a name matching
^video-dac@[0-9a-f]+$, while this schema sets additionalProperties:
false without patternProperties.  Any valid child like video-dac@2ec
is rejected by the parent, and a unitless node fails the child schema.

Moving this entry to patternProperties with "^video-dac@[0-9a-f]+$"
would allow unit-addressed children to validate.

[Severity: Low]
Should the AO and AXG sysctrl variants disallow #address-cells,
#size-cells, and the CVBS DAC child node in their allOf blocks?

This schema already forbids unsupported children per variant in allOf,
and only amlogic,meson-hhi-sysctrl and amlogic,meson-gx-hhi-sysctrl
have CVBS DAC hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-cvbs-commu=
nity-v2-0-aae2a041b48b@amlogic.com?part=3D1
