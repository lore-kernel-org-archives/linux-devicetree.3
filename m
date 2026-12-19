Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692082;
	b=zJt6KqTMlzjI0ZBuuCmYLnA9Gjn/Qn5KrrT46PfTwo2WBmgUQxzlUbQXdMG2jsWaTtas
	 gj5lFir2GqEpjhfTkiOtYA9A+x8yWoYAOlU2AhTL9waPDk19qe4TEv3CqDuXiH9gYfv+F
	 i/O9jJPaThcw2bugW9K8WqdQwgoJcvR/iDSke2UEQKzpRnQ/dG5tFJNrNTawxlTEprjcw
	 s0T1JK5ACHXzRoA8yW3uXnCtREg+TGHlXqd6Ylu9epwMwtb2NbBkDEeF2qXdoEt4hgaMV
	 f1/Ua5U7gysHbVmnLMbSF1lDPF392O1YCxsbrJ5EdJklY2JUgABJ3YCUsiCHlZg+log==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cI/iBwTUYf934JSoAT/AGjskYThBH/vYa38Tv4EobV4=;
	b=OEzyu6zgxCaAfCXf/MfOe9VxvklVJz1Ds98hEFT/XJdzPbun5e567NkM0EpoqtWnc8dV
	 MCIdEE1CEfype8AF1QnekFbu07brwZ0/c1/hwoVRm4w5K0UAeAtg6fJNmXt74KA2ViV39
	 PBuDMI7WX6sBLzVSj9grQzjOUoX6kVTERf7Ct7HXxpcNPV87olhK+s5UDT3LL4zKJmaI0
	 fth/OVDKgrJlnQRbE/bvzV8qfelLCk+jgXQXnebF+rAZyGZp0/477et3H+9e1KqJY7yAG
	 nVgzyEy7bB3lBHWbvvAhXQWW4kbfMXaoozBp7x3Smrg4g+3zT+WC8xnX/uWFufLGS6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K660Xr+o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1ED606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 14:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K660Xr+o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1911F000DA;
	Sat, 19 Dec 2026 14:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692081;
	bh=cI/iBwTUYf934JSoAT/AGjskYThBH/vYa38Tv4EobV4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K660Xr+oWUizcnaxL7a2fk1d5PqIxbGZupmD9PTCX/JznYt/AdMObu1aryXb3bjCK
	 vO9gXgCUgp6XqSm58+tYZvBz4y4+WuKddMCsh48Pj2G0wCWC0cVlYrZSXHYYWpleXC
	 hQPjK5OEZPyJ/BVn92nHH4G59udtykh+spx0iqP1XQqRudM94erFa3qT/B2+wD6/8h
	 RujJfGszuOXWitlOt1uO9gB74sdemdrjTLYRsuNrkcK1IXSMl0xcSCnM1W4noER7LY
	 RWIjvrJiy3kvF5Kqy+xFmfLNoBDZUAQn8bY3k+D7nS6twsajxkBssb6wsx92+py/Ua
	 FGO94bI2PblNQ==
Message-ID: <sashiko-outbox-279553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 5/7] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Arseniy
 Krasnov" <AVKrasnov@sberdevices.ru>, "Thomas Gleixner" <tglx@inhell4.tec.linutronix.de>, "David
 Woodhouse" <dwmw2@infradead.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Philipp
 Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261219-b4-cs7542-nand-v16-5-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
 <20261219-b4-cs7542-nand-v16-5-76c5fac6bae5@gmail.com>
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
Date: Sat, 19 Dec 2026 14:54:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: mtd: overlapping ranges and physmap model for
  banked NOR
- [Low] dt-bindings: mtd: broken NAND ECC conditional applies host
  limits to on-die
- [Low] dt-bindings: mtd: hardcoding leaf spi-nor/spi-nand schemas on
  spi children
--

commit 3b6ad01ee8904b7255208a95d49217bca0dd39ae
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: mtd: Describe the Cortina CS7542 flash controller

This patch adds a Devicetree binding schema for the Cortina Systems CS7542
flash controller, covering its shared register and data aperture along with
its NAND, parallel NOR, and serial flash subnodes.

Link: https://lore.kernel.org/all/sashiko-outbox-265138@kernel.org/

> diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.y=
aml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> new file mode 100644
> index 0000000000000..1b8e383290e9d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> @@ -0,0 +1,336 @@

[ ... ]

> +    if:
> +      anyOf:
> +        - required: [nand-ecc-engine]
> +        - properties:
> +            nand-ecc-mode:
> +              enum: [hw, hw_syndrome]
> +      not:
> +        anyOf:
> +          - required: [nand-use-soft-ecc-engine]
> +          - required: [nand-no-ecc-engine]
> +    then:
> +      properties:
> +        nand-ecc-algo:
> +          enum: [hamming, bch]
> +      if:
> +        properties:
> +          nand-ecc-algo:
> +            const: hamming
> +        required: [nand-ecc-algo]
> +      then:
> +        properties:
> +          nand-ecc-step-size:
> +            enum: [256, 512]
> +          nand-ecc-strength:
> +            const: 1

[Severity: Low]
Will this conditional enforce the controller's on-host ECC limits on
non-host ECC configurations?

The second anyOf branch checks nand-ecc-mode without a matching
required: [nand-ecc-mode].  In JSON Schema, a properties constraint
passes when the property is absent, so this branch evaluates to true
whenever deprecated nand-ecc-mode is omitted.

Even with required: [nand-ecc-mode] added, required: [nand-ecc-engine]
matches on-die ECC (a self-referencing phandle) and external ECC engines
as well as on-host ECC, since schemas cannot dereference phandles.  That
rejects valid on-die or external ECC settings such as nand-ecc-algo =3D rs
or other Hamming parameters during dtbs_check.

[ ... ]

> +  nor-controller@0:
> +    type: object
> +    description: |
> +      Parallel NOR interface on the shared flash data aperture. Each ran=
ge
> +      maps a chip select and byte offset to the aperture in the parent
> +      controller. The mapping assumes that the corresponding chip select
> +      and bank have been selected in the flash controller.
> +    additionalProperties: false
> +
> +    properties:
> +      '#address-cells':
> +        const: 2
> +        description: Chip select followed by byte offset within that chi=
p.
> +
> +      '#size-cells':
> +        const: 1
> +
> +      ranges:
> +        minItems: 1
> +        maxItems: 2
> +        items:
> +          items:
> +            - enum: [0, 1]
> +            - const: 0
> +            - const: 0
> +            - minimum: 1
> +              maximum: 0x08000000
> +
> +      "flash@0,0":
> +        $ref: "#/$defs/nor"

[Severity: Medium]
Can generic mtd-physmap devices share this banked aperture via overlapping
ranges?

The parent node lists the data aperture in reg and also exposes the same
CPU address via ranges at offset 0.  nor-controller@0 then maps both
flash@0,0 and flash@1,0 to parent offset 0, so both chip selects alias to
the same physical address and overlap the parent data region.

Because $defs/nor binds these children as generic cfi-flash or jedec-flash
devices, physmap_flash_probe() calls
devm_platform_get_and_ioremap_resource(), which requests exclusive
IORESOURCE_MEM ownership and fails with -EBUSY if the parent claims its
data region or both NOR chip selects are populated.

Generic physmap also falls back to unserialized simple_map_init() MMIO
with no controller hook to coordinate the shared flash-type selector
against NAND or SPI access, switch NOR chip selects, or program the
controller's bank-extension register.

Modeling the NOR interface with a controller-specific compatible rather
than direct-mapped physmap ranges would avoid locking this resource
conflict into the DT ABI.

[ ... ]

> +      flash@0:
> +        type: object
> +        oneOf:
> +          - $ref: jedec,spi-nor.yaml#
> +          - $ref: spi-nand.yaml#
> +        properties:
> +          reg:
> +            const: 0
> +        additionalProperties: true
> +
> +      flash@1:
> +        type: object
> +        oneOf:
> +          - $ref: jedec,spi-nor.yaml#
> +          - $ref: spi-nand.yaml#
> +        properties:
> +          reg:
> +            const: 1
> +        additionalProperties: true

[Severity: Low]
Should flash@0 and flash@1 omit the oneOf references to jedec,spi-nor.yaml#
and spi-nand.yaml#?

Both are standalone leaf bindings that dtschema matches automatically via
compatible.  Hardcoding them here causes dtbs_check to reject other valid
serial flash bindings such as atmel,dataflash.yaml, and makes the sibling
additionalProperties: true ineffective.

Constraining only reg with additionalProperties: true lets dtschema pick
the matching leaf binding while spi-controller.yaml# still enforces
compatible, reg, and SPI peripheral properties.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-b4-cs7542-=
nand-v16-0-76c5fac6bae5@gmail.com?part=3D5
