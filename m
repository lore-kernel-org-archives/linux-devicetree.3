Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312263;
	b=WumO2MD4K2gtgYNrKCMSKvTPhDgmSGq0vFRsEspnUTl7Qsxw2t5+6gii2EeLDKvYEt0j
	 Bs+lKwDF0cNWOGkJjdyd/TxKZzBbuWyF5SGjkXDAiCAqLFdjFSVKWFm/CxjX11FsjTuKn
	 KXEG72hy8mw6Z41t3Lpawx745bhCDkoRvd50j0Jv4je0iMG6OBuSG2UOfDo0t//MLSg2L
	 grrv7S/AcBJj2rHe0EyFnBsyAv8+MK6y6yqZ0ENe3eWnxe/HfgG9c+J+jkJbYkJx1dtLH
	 ZgS7wRPiHPp1IjfRA3e4ZrxjqW23oLC/uidi5+NKDtIZlkq9h3QhriUX+EurxrsWgHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pEPPgIdN4OpluxECBrhq2/Oy0N7LOK5PxRaN5oXGA8Y=;
	b=0BAGu1sBpmx5PEfQubaoFqKmPX0h1BWG0i21Cikkg11qGaKQUFct6nVu/qy/U+DEeheo
	 uXQrga4WP+Xhg+1e34xO4/fcHzCgnl0uo5arat9WEOzN4M5duyz5LipUbbObTDU5O3Cgi
	 YCMlv35EvSHiBivJb4izLtCrNyGtr1+evQoqcL770LXfEvfpFH18Ef9Ip/iE7CXC3hG3r
	 H7uWj7LojaQuaI4dqIPxwS+eOiYWXB/16boBMF77V2yi3awdeNKuATLyiThrTO/Ep6gCG
	 pqAQpDu1SDqMx1o8zXV4Yzy7gus3DCJlFKTGAVtwAe1YRWE0Ru3WzheJ6DqGeZ01gsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgNU9YQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF7E606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgNU9YQw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A390B1F00898;
	Thu,  3 Dec 2026 15:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312262;
	bh=pEPPgIdN4OpluxECBrhq2/Oy0N7LOK5PxRaN5oXGA8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YgNU9YQwbkkZbVr5B5fXi9o5oRD8fvQ936caxKu+kTXRO1LDYQNN3JF6+I8uVYcUp
	 h2LV/+nBBcC/wI0VerfY+3OwqJpMrq3ZMbOL4g/HYH1ols81SA5kAZhjXThApxOmkL
	 sDdddHwoqCNiOGsbKbJxY/bC7CdiywrRCAqArDUnhpO7xm9nwgYszzo6zeb0qOixKy
	 +lgCPWyeYmEiIp1N0/e5qJ0DPSAGY5q030NoLZ4OPF6HCpeU0odHNgfFP4sgu/9BuR
	 4X/XtXLvnXigYC4iA9H1QYdI2AH+cObUgKTTcWhnKARvdCP/+c4dIwV7yiqiTeOUe6
	 5t3c839KSws0Q==
Message-ID: <sashiko-outbox-248127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202151531.28480-2-jszhang@kernel.org>
References: <20261202151531.28480-1-jszhang@kernel.org>
 <20261202151531.28480-2-jszhang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:37:42 +0000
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

commit 0cc8894344bffab71c7f1c74f0470990193e499a
Author: Jisheng Zhang <jszhang@kernel.org>

dt-bindings: net: Add Synaptics SL2610 DWMAC

This commit adds a Device Tree binding schema for the Synaptics SL2610
DesignWare Ethernet MAC and registers its compatible string in the common
DWMAC binding.

> diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml=
 b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> new file mode 100644
> index 0000000000000..37f91fdfddb1e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> @@ -0,0 +1,124 @@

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
In both properties and the example node, interrupts and interrupt-names
are listed before clocks and clock-names, whereas the canonical DT binding
order places clocks and clock-names before interrupts and interrupt-names.
In addition, the vendor-specific syna,syscon property is placed before the
standard phy-mode property in properties and required, and before
phy-handle in the example node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202151531.2848=
0-1-jszhang@kernel.org?part=3D1
