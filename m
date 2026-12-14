Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245163;
	b=uxYyWmpaI1OdVDAg85OuceSAGbhLHQxtHZ7O5F4bJReEKA1fMoh6jVFNAHCPn8OomDeo
	 nnUAhcKg6L1N38wdm/RtSX7CpX95zFjPvLZnLVXtcnmlJO/czCg94rAAeix3oRYbH0FEa
	 qDVIaexGFn3tG5Ww9ePT8Wq4iIUlEOzYhLBRoUgs8kVGPJsqrfYVCTS32TlKM/QYqoyDB
	 rd/+2h+R3CvlOTOIjg+5lXqx40w4UsHdW2Fup9OGci8B4X6NgbaJeS001V6vqEixtS4AS
	 //qJHzcVidWqsZgm8/u2tkFcjLCvUCwpcwMZmb+rWrxR/WXRuU/nSgeBLPqCfC1kZQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245163;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+y+g9oMoqf5WSQfuHoLXE0vrMN/uSbUxDfwS7EWsOVQ=;
	b=NF3e4NEKA+z0w+sLwaYoZ0aL9lbplsgmyQv7ydQrxrOmyUg111KVPFXm22MeOd83U0u/
	 xWzUM6X6pPNmzBeQyfnZDiubJMrikD2UXaYzbMo8GlY8oFy39YZOZYdY6bkKvDPrGzvX/
	 9NpMmKeiIauVtetmP5JM78f9fCmfUcOjBFHWRB4I0ijLCo9MFi6bk2voVo/O+8eVwTJoy
	 UgvJmcPHVWRp/313KjaLPE9MxOx8THMzh1lIFBNb5GZCuNY+6/F79IDuK8Wo60d0qv6o3
	 8HbhTK59cjgqo30H2QSYJhoMw9g93IimxNGbYPGacX3PjILWbbLurlavbzREgSIeDVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUTWv0xn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12788606A68E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUTWv0xn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7966B1F01567;
	Mon, 14 Dec 2026 10:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245162;
	bh=+y+g9oMoqf5WSQfuHoLXE0vrMN/uSbUxDfwS7EWsOVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gUTWv0xnONpYeOz3JW/+WoEYIuzzPl9e4H20hQ+zTHmglCIh7ssgZSv2HR3+5qBTB
	 I4oQCjxornsf/oiekucPW6ZxjFkL7vxDRyIsQKRSusQJTcaCiKecGhnV424w27IywP
	 tPB6UAUaGY0G8t9ngj4rLOekHkaxQ3T6mXAZ/PDrL+YqTN2hlE/UCw+7HAbtZI2ubg
	 9NEONGV07n+3B3IroWOdyMYOQDOukOp8/O8zl9vxcYO+in2+IzfQ4yC6/kAJAVd1Sw
	 ignx/4N2nZVTLNXaO/ZQ1ZrAG2Ym2otZz8qihzw+FvB1aPh15wxXiUu+U23VC54vtJ
	 x+RN551PKosCQ==
Message-ID: <sashiko-outbox-268328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] dt-bindings: i2c: realtek,rtl9301-i2c: add support
 for RTL9330 family
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonas Jelonek" <jonas@jonasjelonek.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214103439.870334-5-jonas@jonasjelonek.de>
References: <20261214103439.870334-1-jonas@jonasjelonek.de>
 <20261214103439.870334-5-jonas@jonasjelonek.de>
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
Date: Mon, 14 Dec 2026 10:46:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: i2c: RTL9330 syscon example violates
  syscon-common.yaml
- [Low] dt-bindings: i2c: split incompatible RTL9330 into a separate
  binding schema
- [Low] dt-bindings: i2c: RTL9330 1-cell reg conflicts with description
  and syscon
--

commit a31ec7836d4d31e6bde082ca0dbd8f73b65a3c88
Author: Jonas Jelonek <jonas@jonasjelonek.de>

dt-bindings: i2c: realtek,rtl9301-i2c: add support for RTL9330 family

This commit extends the Realtek RTL I2C controller binding with
compatibles, register offsets, clock-frequency constraints, and an example
for the RTL9330 family.

> diff --git a/Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.ya=
ml b/Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.yaml
> index 5873cfdc5b3e0..b95a1a2e73e92 100644
> --- a/Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.yaml
> +++ b/Documentation/devicetree/bindings/i2c/realtek,rtl9301-i2c.yaml

[ ... ]

> @@ -57,20 +67,41 @@ properties:
>    clocks:
>      maxItems: 1
> =20
> -patternProperties:
> -  '^i2c@[0-9ab]$':
> -    $ref: /schemas/i2c/i2c-controller.yaml
> -    unevaluatedProperties: false
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: realtek,rtl9330-i2c
> +    then:
> +      allOf:
> +        - $ref: /schemas/i2c/i2c-controller.yaml#
> +      properties:
> +        reg:
> +          items:
> +            - description: Offset of this master's MST_CTRL_0 register.
> +              items:
> +                - enum: [0x1004, 0x1008, 0x100c, 0x1010]

[Severity: Low]
Does this single-element inner items list lock RTL9330 nodes to a 1-cell
reg property?

Under dtschema array rules, a one-entry items list implicitly rejects
2-cell <offset size> entries, which contradicts the top-level reg
description ("Register offset and size of this I2C controller.") and
forces #size-cells =3D <0> on the parent switch-core syscon.

Existing Realtek switch-core syscon bindings such as
Documentation/devicetree/bindings/net/realtek,rtl9301-switch.yaml use
#size-cells =3D <1> so sibling MMIO children can specify register sizes.
Allowing a 2-cell reg entry here would keep RTL9330 compatible with a
#size-cells =3D <1> parent syscon.

> +        clock-frequency:
> +          enum: [50000, 100000, 400000]
> +          default: 100000
> +        realtek,scl: false
> +      patternProperties:
> +        '^i2c@[0-9ab]$': false
> +    else:
> +      patternProperties:
> +        '^i2c@[0-9ab]$':
> +          $ref: /schemas/i2c/i2c-controller.yaml
> +          unevaluatedProperties: false

[Severity: Low]
Should RTL9330 be split into its own binding schema instead of branching
realtek,rtl9301-i2c.yaml on compatible?

Unlike RTL9301, RTL9310 and RTL9607, each RTL9330 master is itself an I2C
controller containing clients directly without intermediate SDA channel
nodes, forbids realtek,scl, and sets clock-frequency on the controller
node.

Sharing this schema forces defining clock-frequency inside a then branch
(contrary to Documentation/devicetree/bindings/writing-schema.rst) and
adds a ^i2c@[0-9ab]$: false rule that rejects client nodes with those
names.

A dedicated realtek,rtl9330-i2c.yaml referencing
/schemas/i2c/i2c-controller.yaml# unconditionally would avoid these
conditionals.

[ ... ]

> @@ -117,3 +148,23 @@ examples:
>          #size-cells =3D <0>;
>        };
>      };
> +  - |
> +    syscon@2000000 {
> +      compatible =3D "syscon", "simple-mfd";
> +      reg =3D <0x02000000 0x00300000>;
> +      #address-cells =3D <1>;
> +      #size-cells =3D <0>;

[Severity: Medium]
Will this syscon@2000000 example fail make dt_binding_check against
Documentation/devicetree/bindings/mfd/syscon-common.yaml?

syscon-common.yaml matches every node whose compatible contains syscon and
requires at least three compatible entries whenever simple-mfd is also
present.  Because only "syscon", "simple-mfd" are listed here, schema
validation rejects the example.

Adding a SoC-specific compatible before "syscon", "simple-mfd", or using a
plain bus wrapper node with #address-cells and #size-cells, would satisfy
syscon-common.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214103439.8703=
34-1-jonas@jonasjelonek.de?part=3D4
