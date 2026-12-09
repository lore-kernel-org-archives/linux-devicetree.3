Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837066;
	b=LQifhfLUAUvULJe+lANagzlaEQdI55f1GX9Ix9x43DwKl6BtQLmoKs65sbKyDPHpA6N8
	 a37ikGF0/OD6CptCOCNxbedVZLXdubIgvwZleJAqWyHY6Fq7py9yCx6NU5I5zA0ysMBYF
	 Uyx1sKBWuVdWNIykoCda2QvQlJxBtoeYab1Ar7qwexVklu21SuM7KZ5LOiNTG1FEqXAA8
	 SYBHb9pvTT0C9j+MHEtDeDuI389U21KtF/s5hJIlzuxsYJvolrxL7s43W9bw58Yk0FUpi
	 mWe22kcKh4bgtBaOFGESe+P7FRk2VsoF2KaR5cen2vAxzwrkCTmjpw2UwGP4rg9Unfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TwkihPaam0DbNiTQrKi6LsiVewNwlBP02X19DdV+zf4=;
	b=wijBDzfypIliIH2rqq/F18Ja4o4rFLBp+F4TOk/DY4i0yU/ScsrjgEwAxILdzb5St8Vi
	 S8zJgiy9iKTZ+7NnQadOlKhCh8gt4tzrq/7woepqnqVohwmTV+H7EwgqsckiS+9WXiNm9
	 I27kxrC40C+LU1Us1ON3fiqBs1m8ZJkfY2xadA1BOG6J7dxdOtzO83e5AzgAmxuxkX6Kn
	 0UymMX2YlxJhLgX0dxQnEGeLrA3sLtFp0dKsL5+lE2mm9sztHymU6zSTpTLjCedsjDYU2
	 XoZzKxUo70xpxzqgNszq2CwMrTGIlrWMr3YJZj2QcAK+s/kLPy7jdFWFyATJ3i9NiLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TB+33z1S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E69606A339
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TB+33z1S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF7581F00A06;
	Wed,  9 Dec 2026 17:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837066;
	bh=TwkihPaam0DbNiTQrKi6LsiVewNwlBP02X19DdV+zf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TB+33z1SZyTFnYsmybQRATJmQyXHB7xOitvUsfPeFb+pIew22g9A5loakASP+I58I
	 /wSqCNWsMe452n9rZLFUvW10QRzntkuI/G/ZWMtP+KqFjn1vkwQmipCDmocafbrEAc
	 kyGYO51Nm2Eu8YC7UCPePV73XGl8Xkp8nEqcaTCiSqKYCxMvJE3qCwcDoMH+LjAdgf
	 lVvgS3leWI09dVybePf+32lySWNUkqHgcJxd6lwc5i+yC66cavDZEQQACTKC6l6WGH
	 oBuy8SLewUjBcf8gFckJL7wC01SI/24Odq9dOy2olu0uqOrAB+JyHNLdcD1OJ7vuiQ
	 QG0/Vbtw4QwOQ==
Message-ID: <sashiko-outbox-259270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: i2c: Add Qualcomm I2C target
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viken Dadhaniya" <viken.dadhaniya@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-i2c-qcom-slave-v6-1-95a3a3b5d8bd@oss.qualcomm.com>
References: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
 <20261209-i2c-qcom-slave-v6-1-95a3a3b5d8bd@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 17:24:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: i2c: interrupts ordered before clocks in schema
- [Low] dt-bindings: i2c: example uses nonexistent config_noc phandle
- [Low] dt-bindings: i2c: QDU1000 example IRQ GIC_SPI 358 collides with
  QUPv3 SE5
--

commit 3884e81c1ec8b33d59cee836672a5de159f2ea13
Author: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

dt-bindings: i2c: Add Qualcomm I2C target controller

This patch adds a Device Tree binding schema for the dedicated Qualcomm
I2C target controller found on QDU1000 and related SoCs.

> diff --git a/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-targe=
t.yaml b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
> new file mode 100644
> index 0000000000000..9a6b08f0ab0e7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - qcom,qdu1000-i2c-target
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: XO reference clock
> +      - description: AHB bus clock
> +
> +  clock-names:
> +    items:
> +      - const: xo
> +      - const: ahb

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +  - interconnects

[Severity: Low]
Should interrupts be placed after clocks and clock-names in both
properties and required?  DT binding conventions put clocks and
clock-names before interrupts, which is also the order used in the
example node below.

[ ... ]

> +    i2c@88ca000 {
> +        compatible =3D "qcom,qdu1000-i2c-target";
> +        reg =3D <0x88ca000 0x64>;
> +        clocks =3D <&gcc GCC_SM_BUS_XO_CLK>, <&gcc GCC_SM_BUS_AHB_CLK>;
> +        clock-names =3D "xo", "ahb";
> +        interrupts =3D <GIC_SPI 358 IRQ_TYPE_LEVEL_HIGH>;

[Severity: Low]
Is GIC_SPI 358 the right interrupt for the QDU1000 I2C target controller?

In arch/arm64/boot/dts/qcom/qdu1000.dtsi, GIC_SPI 358 is already assigned
to QUPv3 wrapper 1 SE5 (i2c13/uart13/spi13).  Neither the GENI drivers
nor commit "i2c: qcom-target: Add driver for Qualcomm I2C target
controller" uses IRQF_SHARED, so this example would fail with -EBUSY.

> +        interconnects =3D <&gem_noc MASTER_APPSS_PROC 0 &config_noc SLAV=
E_SMBUS_CFG 0>;

[Severity: Low]
Should &config_noc be &system_noc here?

QDU1000 has no config_noc interconnect provider; in
drivers/interconnect/qcom/qdu1000.c and
arch/arm64/boot/dts/qcom/qdu1000.dtsi, SLAVE_SMBUS_CFG belongs to
system_noc, so this example will not compile if copied into qdu1000.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-i2c-qcom-s=
lave-v6-0-95a3a3b5d8bd@oss.qualcomm.com?part=3D1
