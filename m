Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672519;
	b=5DBPKLB1bK5QMEaiYtm01LaOqREbtc4HVjGQywcw9mrMoHDDaTOmQ+tO7oz39QEDSZB6
	 sdig8Sc5QR2muLm2ytohEFLiLjCTDGph44btjISZp5WUFQrhEKICbKfJAat0EIQ3jiowc
	 UoRrTY+r0JK2VbnKjZQxqg+/PENdqfRWBC/H1AsTZQreOCH3aysqSLwp5E77YmvEniuC2
	 ialGVo3qLJYJHvcrM6pgm1WgXKJdmn9625ja0LyHhj3UcTjJmuOpQrXkixfUATGQ6zPH/
	 zoUKWmy2Rd3OEglU5nW8GBaW3ooHqiVvXSNvWMQ7SW5B4a1viS6zF0NMr/LWCpBzaOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=isDc6yZIaoP7IbdOikTgR96A6Z8zvoIrQ+rTVvMs9Io=;
	b=aLOc/eX8InoVSzX+IEU8PNND3eg1tlrgKJ+ieyJcs+jkak0QBo52IKZrzXFCjIRiK+mE
	 vvA3vvd/c86T3N7fchavit8nIDkyoJJ21RGn0egRE3nYmNKbY3jQLb3/39CBPp6t3vIih
	 CH22dhZKZZXkxCGK0R1thOwp2NinVaIxTEYQmSXZAbd0+DcCZllY0JcOI3nFwHSrOXeqM
	 GZXaNGxtD6XaaRMAwJCN/zN2tLmFuFUl40Trjk9Vv9M+0G8L0no36lGgGNoGAVA+wzSnm
	 XYb6Q3oMq7xk1uGtlZAowBfjRaOHWoBhiq7gyh2+41kZC2burcUjRNc8mpWgz+G2KnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdy+rsZ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1731606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdy+rsZ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B3D1F00A06;
	Mon,  7 Dec 2026 19:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672519;
	bh=isDc6yZIaoP7IbdOikTgR96A6Z8zvoIrQ+rTVvMs9Io=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jdy+rsZ6OhDa9poZFMtGdt6vPjtmeXIqH3Tr52hYTYIHxEfjA0JtdxiKC5th7MbDa
	 HtYzMS20Vq26Y3VA0QOTrLYmvhiGCkxXZlvtu4BizbnF6RahRmR9ky0V/ArfIO8wjc
	 LysJ5oRaut45p3NVJ3JWrgNfD50CM692ykYqUasM313LuzLFHljzKmQzzNKdIXMDDw
	 LWpC9xUrIuhU8xOvkqAW4YjEvf0j1T9D24X2FtY+sp4BaXNDR7b8RjSN0xIVQADKoM
	 o/C4FmD8Uv+DK1tFNhNUMl1nk7NYEGAhasJ/ViDccduuWUPUV1TWkh73KxNeZ3LpZv
	 bbOzfHugVQ3iA==
Message-ID: <sashiko-outbox-254923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA
 SYSTEMPORT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206193516.136771-2-wafgo01@gmail.com>
References: <20261206193516.136771-1-wafgo01@gmail.com>
 <20261206193516.136771-2-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:41:58 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: net: unexplained minItems and positional wol in
  bcm47622 schema
- [Low] dt-bindings: net: unrelated sibling mdio node in bcm47622
  binding example
--

commit 247814da4be081db3914ab541ef29e578fa21641
Author: Wadim Mueller <wafgo01@gmail.com>

dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT

This commit adds the Devicetree binding schema for the Broadcom BCMBCA
SYSTEMPORT Ethernet controller found in BCM47622 family SoCs.

> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systempo=
rt.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.ya=
ml
> new file mode 100644
> index 0000000000000..ab489ec1a6eff
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> @@ -0,0 +1,81 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    minItems: 2
> +    items:
> +      - description: INTRL2_0 interrupt controller output
> +      - description: INTRL2_1 interrupt controller output
> +      - description: INTRL2_2 interrupt controller output
> +      - description: INTRL2_3 interrupt controller output
> +      - description: INTRL2_4 interrupt controller output
> +      - description: Wake-on-LAN (MPD) interrupt
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: intrl2-0
> +      - const: intrl2-1
> +      - const: intrl2-2
> +      - const: intrl2-3
> +      - const: intrl2-4
> +      - const: wol

[Severity: Low]
Why is minItems set to 2 on interrupts and interrupt-names when there is
only a single compatible?  There is no description explaining what hardware
difference causes the interrupt count to vary between 2 and 6.

Because items is positional with wol at the end, any variant with fewer
than 5 INTRL2 outputs cannot declare a wol interrupt without failing
dt_binding_check.

If BCM47622 always wires all 5 INTRL2 outputs, minItems can be omitted (or
set to 5 if only wol is optional).  Otherwise, the hardware variation should
be documented and valid combinations allowed via oneOf or per-SoC
compatibles.

[ ... ]

> +        phy-handle =3D <&phy8>;
> +        phy-mode =3D "internal";
> +    };
> +
> +    mdio {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        phy8: ethernet-phy@8 {
> +            reg =3D <8>;
> +        };
> +    };

[Severity: Low]
Should this unrelated sibling mdio node be removed from the example?
Documentation/devicetree/bindings/writing-schema.rst states that examples
should implement the binding only and omit other nodes referenced by
phandles, as phandles in schema examples do not need to be resolvable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206193516.1367=
71-1-wafgo01@gmail.com?part=3D1
