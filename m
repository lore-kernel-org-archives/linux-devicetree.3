Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223522;
	b=X6dBjQ93YJoi3kcDyWjXqhlWRbrUf58wGyVPkudUo/83ZfwOh+BRmVokbf7aEaY1qcl2
	 0hN/8LDwFpJ3zeprIq7RhiPndSbvpWu4f8h+OZZw+3T9HsSMdHKN2hnQxJ5v8Gcwo0jeJ
	 Rfie30P55gVgQI59efnTNIH3JlRtmCHDcPibZ8CHxpa3JZ+KPSYUT+kEdNESoIoY1F8T2
	 hpMvPinf0CL9Ve8jYit+/wjEFiKEtHOi1i9MTVNgOGNtGjtil6SB5Ph9vJPtEJR2Nj5OR
	 myVl8jj7OrLKkAp0t2U3UluLYJypbXteXHahPCCG7EqIAvenzWQUXf5YuPG1ZDEERFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MyBER0laF8cC6dLPBwMMaFs4lrTE+lpeqhvDTYnR3zI=;
	b=UfHvDsVGbn6Hv7qemUREKAJm81wn0LS9R23U9UsqMAQk06HPq4WRAL/dFaEf5yVg8e9F
	 11Muo/tFNkNIYKq3avjm1ccs4nZsJXT2uMDeuCSIgGED+zEhU9CCUSVIzt395fJo6xybp
	 SmL4pDrmMzYyYmbzDrhqMg+VkgfZGAtEAGNaL3Rsq9UG5ahvVIcvNzQbpKIFpmJCGL66s
	 fN+7t7OtSHo8qbwyBmvY5/rMcySb9Pa3D/n4DtRTd7J/H7BYZFav5ipnjEVCv3SvY31w/
	 q0hljBO4q6j/oP3qrBP8jMfDDJBGmWzRQSFlzV5x8fc2Vx09TX5OCay0EvoINlCCA9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQRgTo8u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A8B606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQRgTo8u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57DE1F00919;
	Wed,  2 Dec 2026 14:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223522;
	bh=MyBER0laF8cC6dLPBwMMaFs4lrTE+lpeqhvDTYnR3zI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QQRgTo8u3jaObvfDMONyDh27jm2Vl9zijhslmH8T6SN0FG4hYbMSQsVpeRqaLSmMb
	 WrDr4wEitEAYv0kGxwwViEQvMMMMJ3tW5VaVq9PLHzGoOxuGU1tFifgkuEDhIFSoYb
	 yYH7+dlKsD3a8j6QSi0VIwIYov/SsZlI63DrCyRh8mzphTWLZJZXtasPpM1u2990Tk
	 XF5xhVYqPAAxqEfMJlb3tQ6xGHE3fs67a357uj+gFfo5+uctZsoHQmNcMEJKv4auMJ
	 oqqP2aF2ktupkZyTakiEtOsVGx2YVt/4a0TORO2kW179ub4ROsYdFP5lmP8rwFGK2Z
	 aSDQDTC/Ozlsg==
Message-ID: <sashiko-outbox-246025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201143753.13916-2-jszhang@kernel.org>
References: <20261201143753.13916-1-jszhang@kernel.org>
 <20261201143753.13916-2-jszhang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:58:41 +0000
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
- [Low] dt-bindings: net: non-canonical property order in
  syna,sl2610-dwmac.yaml
--

commit 32a30e5df7dbed46d64215a1ce0df8698875a083
Author: Jisheng Zhang <jszhang@kernel.org>

dt-bindings: net: Add Synaptics SL2610 DWMAC

This commit adds a Device Tree binding schema for the Synaptics SL2610
integration of the DWMAC 5.20 Ethernet controller and adds its compatible
string to the common DWMAC schema.

> diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml=
 b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> new file mode 100644
> index 0000000000000..37f91fdfddb1e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml

[ ... ]

> +properties:
> +  compatible:
> +    items:
> +      - const: syna,sl2610-dwmac
> +      - const: snps,dwmac-5.20
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  interrupt-names:
> +    const: macirq
> +
> +  clocks:
> +    items:
> +      - description: MAC clock
> +      - description: Peripheral register interface clock
> +      - description: PTP reference clock
> +
> +  clock-names:
> +    items:
> +      - const: stmmaceth
> +      - const: pclk
> +      - const: ptp_ref
> +
> +  resets:
> +    maxItems: 1
> +
> +  reset-names:
> +    const: stmmaceth
> +
> +  power-domains:
> +    maxItems: 1
> +
> +  syna,syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: Phandle to the SL2610 system controller.
> +          - description: Offset of the Ethernet interface control regist=
er.
> +    description:
> +      Phandle and register offset used to configure the Ethernet PHY
> +      interface mode.
> +
> +  phy-mode:
> +    enum:
> +      - rmii
> +      - rgmii
> +      - rgmii-id
> +      - rgmii-rxid
> +      - rgmii-txid
> +
> +required:
> +  - compatible
> +  - clocks
> +  - clock-names
> +  - syna,syscon
> +  - phy-mode

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    ethernet@f7a06000 {
> +        compatible =3D "syna,sl2610-dwmac", "snps,dwmac-5.20";
> +        reg =3D <0xf7a06000 0x2000>;
> +        interrupts =3D <GIC_SPI 16 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names =3D "macirq";
> +        clocks =3D <&clk 13>, <&clk 45>, <&clk 15>;
> +        clock-names =3D "stmmaceth", "pclk", "ptp_ref";
> +        resets =3D <&rst 6>;
> +        reset-names =3D "stmmaceth";
> +        phy-mode =3D "rgmii-id";
> +        syna,syscon =3D <&chip 0xa3c>;
> +        phy-handle =3D <&phy1>;

[Severity: Low]
This isn't a bug, but the property order in properties:, required:, and
the example node does not follow the standard DT binding convention.
clocks and clock-names should come before interrupts and interrupt-names,
and the vendor-specific syna,syscon property should be placed after
standard properties such as phy-mode and phy-handle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201143753.1391=
6-1-jszhang@kernel.org?part=3D1
