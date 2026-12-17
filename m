Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510423;
	b=MMdWrXa/kO/WfWE5bg1JfR+xrnFRrB1MOcmOwu07fwUQZ+WgF+vlL9XEpM9F+QfX48E5
	 o5FVyS3NFJKtylSLDJJo602a/pGAIGvpB9tyy7AY7nztSEzmLkZqYTg8hoWjkhv4An5kz
	 JAK6T4sOX0I73wBb1An/Xpa03llRgBOO8CFKC1ceqXSx2KDTcWz9NSW4D8+XpIu88HNz5
	 XAD2GcGfhe1zKD3hhpIKhXqvlMo9x2GuX7nvHSzaYEWhi0pDSY0iHXjHuldr+vwuZE8O+
	 YD/YXF++3mon6l0OK/BaF4Hda++2RB6dAEQLZSd+jfDS9UTZWQ9a3oICYuuSIS/iAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5zq8UOqqvh5vBcNDbG8ppyOI9s7E/+eWKOMcfNQRfgY=;
	b=oOoGnT1xhQ8loPkyJSc0cCAtjBVRmumNrsyzwIvXG4NWIePEO01wB7lYKeXY8s6IEiiR
	 iQ+hcCVtseMKnSTxaYQ6iES1N2mDK0KQo+2XtVeubYb1Izlu6DMmJfd5BY36tB9h0FqBP
	 1rXBloBQ8rJpL5Pk3xzKziT6sznHG52/+YzPGWFnY48wbHcUeZeaGPsk0znal3Z9MhXET
	 9ZD/GNXRwHfDUnxsfjwI4aD8Wkgs/dD3Q5mLCWUSaXVQ5v4TLS4Nz2XCRuqOqJnEtKDcv
	 lFmJJD/Qg7vqECWa2LQjL11Dfqt0KTmnTbWRud0JAlI3ea8W9RZOywmJKLJQy6OEJ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BInRYR1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B4E606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BInRYR1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 112551F01564;
	Thu, 17 Dec 2026 12:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510423;
	bh=5zq8UOqqvh5vBcNDbG8ppyOI9s7E/+eWKOMcfNQRfgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BInRYR1lZ/QeZt1DsW718tTLjnZfc/q5MSfEVP5iQUbvFKxKDLM3NJlRxqrr+heI+
	 2kE+aqrdWBMX+CA3sPSpfmKnt4exBnBDrMvsjGOuIoPVDFmCvPet6xHySbAgVBI+YS
	 SBw30rPh55UAdMmzoEvzqSh7dl/sAr/HPTl0hja0pTa7YLlNUEJIwbZVHw4qCXlMe/
	 TH4ok1JAVwFviTBUAxLwcUmNOhI11BacTHqmbObrieyD+7FTxsjCg6MehAGjLtJywl
	 Be0WxF9HGml7C/7k7lBQ1pWZuOto3HiFmcax/D4HjNzAyh3QNtSc7WTRpVvDkBRX65
	 4IBAEInt5/rMQ==
Message-ID: <sashiko-outbox-275209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/10] dt-bindings: ptp: Document TSCSS hardware on
 Qualcomm Nord and Shikra SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imran Shaik" <imran.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-tscss-v3-3-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
 <20261216-tscss-v3-3-28cc093b4321@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 12:27:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: ptp: invalid qcom,nord-tscss fallback and variant
  split
- [Low] dt-bindings: ptp: wrong 0-cell gcc clocks in qcom,nord-tscss
  example
--

commit 0f90d0dba55611b2a127d3d4b1be4f3f54181a44
Author: Imran Shaik <imran.shaik@oss.qualcomm.com>

dt-bindings: ptp: Document TSCSS hardware on Qualcomm Nord and Shikra SoCs

This commit adds the Devicetree binding schema for the Timestamp Counter
Subsystem (TSCSS) on Qualcomm Nord and Shikra SoCs, declaring
qcom,nord-tscss as the fallback compatible for qcom,shikra-tscss and
documenting the register regions, interrupt, and example node.

> diff --git a/Documentation/devicetree/bindings/ptp/qcom,nord-tscss.yaml b=
/Documentation/devicetree/bindings/ptp/qcom,nord-tscss.yaml
> new file mode 100644
> index 0000000000000..1678a05960729
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/ptp/qcom,nord-tscss.yaml
> @@ -0,0 +1,120 @@

[ ... ]

> +properties:
> +  compatible:
> +    oneOf:
> +      - const: qcom,nord-tscss
> +      - items:
> +          - const: qcom,shikra-tscss
> +          - const: qcom,nord-tscss

[ ... ]

> +allOf:
> +  - $ref: qcom,tscss.yaml#
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,shikra-tscss
> +    then:
> +      properties:
> +        reg:
> +          items:
> +            - description: TSC register region.
> +            - description: ETU register region.
> +        reg-names:
> +          items:
> +            - const: tsc
> +            - const: etu
> +        pinctrl-names:
> +          minItems: 1
> +          maxItems: 8
> +        qcom,etu-slice:
> +          minItems: 1
> +          maxItems: 8
> +        qcom,etu-event-sel:
> +          minItems: 1
> +          maxItems: 8
> +    else:
> +      properties:
> +        reg:
> +          items:
> +            - description: TSC register region.
> +            - description: ETU register region.
> +            - description: Timer register region.
> +        reg-names:
> +          items:
> +            - const: tsc
> +            - const: etu
> +            - const: timer

[Severity: Low]
Can qcom,shikra-tscss safely use qcom,nord-tscss as a fallback compatible
when Shikra is a reduced subset of Nord?

Shikra omits the mandatory timer region and limits ETU slices to 8 instead =
of
32.  A driver binding to qcom,nord-tscss and expecting the timer region or
more than 8 slices would fail to probe or access unimplemented hardware on
Shikra, violating Documentation/devicetree/bindings/writing-bindings.rst.

Combining both variants also adds an if/then/else block overriding five
properties instead of using a flat schema like qcom,sa8775p-tscss.yaml.
Should qcom,shikra-tscss be a standalone compatible in its own
qcom,shikra-tscss.yaml schema (or invert the fallback if Nord is compatible=
)?

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>

[ ... ]

> +        clocks =3D <&gcc_tscss_ahb_clk>,
> +                 <&gcc_tscss_cntr_clk>,
> +                 <&gcc_tscss_etu_clk>;
> +        clock-names =3D "ahb", "cntr", "etu";
> +
> +        assigned-clocks =3D <&gcc_tscss_cntr_clk>;
> +        assigned-clock-rates =3D <250000000>;

[Severity: Low]
Should this example use the Nord segcc 1-cell clock specifiers instead of
0-cell &gcc_tscss_*_clk phandles?

On Nord, TSCSS clocks are provided by the segcc controller in
arch/arm64/boot/dts/qcom/nord-embedded.dtsi (#clock-cells =3D <1>), and the
SE_GCC_TSCSS_AHB_CLK, SE_GCC_TSCSS_CNTR_CLK, and SE_GCC_TSCSS_ETU_CLK IDs
already exist in include/dt-bindings/clock/qcom,nord-segcc.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tscss-v3-0=
-28cc093b4321@oss.qualcomm.com?part=3D3
