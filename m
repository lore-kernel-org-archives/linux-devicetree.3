Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274135;
	b=ile4JP8P37nT64Tw6zi/HmSO8k08AOTzG6YcrkAnCooxEWGmEeD7BMs/6ovJU8azjWq4
	 K6aUT90lfGjycU+QvZiDAfm7OH8NrE9Ml+Fd8UjOaGaIaCPDz5g+TwLDwMJPpXHqJgXKU
	 G3o9HYaE8Sbqa4L6XUjlInHaWZQEXUsjwe2vnLjZz8I2rt2gnsIhQ795oljyaE0aP51lj
	 uF7soSxQSTiBvi598+F16pvTvKFkZqulv+H+ks0QqWQ7ezIYsBmvhcBhejEI1t4gipmio
	 BgavDb5+Itn0qtYe3oYmbATam7GLKKTXGsj0X6nsbe53lHqMVKoIeFYep5pkCaY/KBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1tGJedpmmGL6V08KFw6ZmuNk4xFyj/L14GirAGmMGFI=;
	b=Dsy6+zOtzZlhG1pGTSxADYBye0rslPWAwxlGe8slh4BfpRloYN2kcnYWOiyTwuIKcQud
	 10tih6R7NCYFeL/KuHeF9LIR7LnAMUOVNs5Vx5Xzct5vBIs1gEPELrcwV5PT3H75KWDdr
	 A7D7le1mEZN6DiVYxpTm8OVgedvg2dHqFofN2VJ1WziI/7+Zm8zUc1eDPwGhF8FDuAbzt
	 Hq23lTq4H/9u1wLv0gliScWRnJm9zb1FLw6VsfP1Ttk2k0fHZB0Dn+lzr7GjfdpTHSLqG
	 pnD5/AIM5tdGNQo+KuHAXFzK/+RB93IkHJdTlKLmI5UgwRXrg6XSNaGYheTIt5EHX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JapOdVZi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD7C606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JapOdVZi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97D001F000DA;
	Sat, 26 Dec 2026 08:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274134;
	bh=1tGJedpmmGL6V08KFw6ZmuNk4xFyj/L14GirAGmMGFI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JapOdVZiXtc8jDn3kqzH3fxJu6YOpeaxue2bo2uBhHqU7mKi6mToWhutI9Liz0eI3
	 BOD/k/kCXd8WE07bB9Gfk2Sr+mD/UAGnTjjuZuG5wxILxvHI/xkhMxtSiAxsp+kY/N
	 omq6AuIo8bqwNxDFeFXHVPInZUz6v20mWm03UUSZfVFl4j6o7z+9VvZG/P8gtm1ITs
	 dk1ufNEIJP4oAIjgMEParbcd0r9f7CVYKLiWhnvlbvdIFmI2hxz9ytRIozvPivGYMn
	 CwhBjlDp+JBvvg7grnb6BKA7Glip9zhQt3SA1nAQtekfCScZ5oLu6Qm87s0VIGIuN2
	 Ol1amFxtXIH0w==
Message-ID: <sashiko-outbox-288758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vyacheslav Yurkov" <V.Yurkov.EXT@bruker.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-feature-timeout-ip-v5-1-8bdfccb30891@bruker.com>
References: <20261226-feature-timeout-ip-v5-0-8bdfccb30891@bruker.com>
 <20261226-feature-timeout-ip-v5-1-8bdfccb30891@bruker.com>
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
Date: Sat, 26 Dec 2026 08:35:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: bus: child patternProperties rejects nested buses
  without reg
- [Low] dt-bindings: bus: non-canonical property order and raw IRQ cell
  in example
- [Low] dt-bindings: bus: hardcoding address/size-cells to 1 blocks
  64-bit SoCFPGA
--

commit d35d20851fc40421ff179c0e96391abfec8abfe7
Author: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>

dt-bindings: bus: Add Altera AXI Timeout Bridge

This commit adds the Devicetree binding schema for the Altera AXI Timeout
Bridge 22.2 IP core.

> diff --git a/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridg=
e-22.2.yaml b/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge=
-22.2.yaml
> new file mode 100644
> index 0000000000000..b9dccaf28bacb
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-22.2.=
yaml
> @@ -0,0 +1,86 @@

[ ... ]

> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1

[Severity: Low]
Should #address-cells and #size-cells allow 2 as well as 1?

64-bit SoCFPGA platforms such as Stratix 10 and Agilex use 2-cell addressing
for FPGA regions (e.g. socfpga_agilex.dtsi), and commit "bus: Add Altera AXI
Timeout Bridge driver" already handles 64-bit fault addresses.  Hardcoding
const: 1 causes dtbs_check to reject valid 64-bit AXI topologies.

Using enum: [1, 2] for both properties matches sibling bus schemas under
Documentation/devicetree/bindings/bus/.

> +
> +patternProperties:
> +  "@[0-9a-f]+$":
> +    type: object
> +    description: |
> +      Device connected to the timeout bridge.
> +
> +    required:
> +      - compatible
> +      - reg
> +
> +    additionalProperties: true

[ ... ]

> +additionalProperties: false

[Severity: Low]
Does requiring compatible and reg on every @[0-9a-f]+$ child, together with
additionalProperties: false, reject valid nested buses behind the bridge?

Downstream FPGA fabric topologies can contain sub-buses or fpga-region nodes
that define ranges without reg, or omit a single-cell hex unit address.
Enforcing compatible and reg here causes dtbs_check to reject those nodes.

Matching children with type: object only, or accepting either reg or ranges
via anyOf as in fsl,imx8mp-aipstz.yaml, lets each child be validated by its
own schema.

> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    bus@10000 {
> +        compatible =3D "altr,axi-timeout-bridge-22.2";
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +        reg =3D <0x10000 0x10>;
> +        interrupts =3D <0 12 IRQ_TYPE_LEVEL_HIGH>;
> +        ranges =3D <0x0 0x10010 0x1000>;

[Severity: Low]
Does the bus@10000 example trigger property-order warnings under
scripts/dtc/dt-check-style strict mode?

#address-cells and #size-cells appear before reg, and interrupts appears
before ranges, instead of the canonical compatible, reg, ranges order from
dts-coding-style.rst.  The schema's properties and required lists also place
interrupts before ranges.

Also, bus@10000 uses raw 0 instead of GIC_SPI in interrupts despite arm-gic=
.h
being included, and the explicit irq.h include is redundant since arm-gic.h
already includes it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-feature-ti=
meout-ip-v5-0-8bdfccb30891@bruker.com?part=3D1
