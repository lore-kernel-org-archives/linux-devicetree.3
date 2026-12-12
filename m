Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099267;
	b=VSULP7PF4VTgua1j6Nj10dbDxGZobSrWl3YQ0RarS+PY057GPVjb1oTvNxcQPm8geI0f
	 SzbIgVNOmc5cRkziN5gHzZABo7G1/LWBnj620YrJebznTOtd4AO5gsAxj+PaVrspbU3Mq
	 WdbcXgY/HrzQw90XiwIjtvFvkgoboGT/Pe9Io3AiOt5C3mzZvxhwW2ScSqiTyRWoEBklF
	 vBUfSBSpfOAJ0NMToqwsPPa2/5L7ZBxN5NyTgdP4s6JegFBRFMkxQF6batHTyqwqqMlr2
	 uaq1leqVwsg/HESX9l3THGAIOUPed69IWelK6HIoZfB5dN6HOg/catxhNRbdscDsKpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XyCN0CMDPTsqFikvbz+l3IM02mjQ6LyCXbaWvYz2LLQ=;
	b=i3TSIQJCpI8yu90lsffLy5rvgYRFBj9NjbtlDEpvNTXEfr0F4kcneqZTZ27p9Vn/4b4J
	 GGBq5RxJ1c74RyMSrp74MY4+rXKnsYiG5pxmTkSFpi6LsqqXoJw+wARtjDU5zSvTcHWj9
	 n9bbgpjVrUf8HnBJhFX+glsoUibrX07+qlxnfxJVE2VAwZ4kGPPuRLiUtJ5LC/PyYminu
	 BHWsJzaN6TpFJCnlA+KfAs5QhIOYeYUpna43t+xhdKJ22tQ/yXAsi53uHhVDAWu2kBUyZ
	 smENHfX/9DoceABr3nfqlAZn8TVMGTskdPYPyTlXE3/bHYJbsWdnsHIIqEJFK+XFu0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jn+CpblN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF688606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jn+CpblN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269A01F00936;
	Sat, 12 Dec 2026 18:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099267;
	bh=XyCN0CMDPTsqFikvbz+l3IM02mjQ6LyCXbaWvYz2LLQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jn+CpblN8j2dciudCZNWds0KV9/ppUOwpJRWsPlIBs7eZy0lkYEDxbirlhIeV0CQe
	 dsdH2EUXkuscnSeXaWVpvgeduWE4bGwfdhcHbdsaGrwEy450QGbwJAU07FK8BR26PB
	 wRzpGhd4auqXHdeTxlvwVPa+qYiRpe8kJXHldPMRD8HDkmnl2aR21Id7S8Alzd95jO
	 Ej2lvsJSmJBahVjvdntmPIQPnwZr5hlC1oFuIOCnvzbbqCqLJbkww8VvHaCrqrViDC
	 nZ7Erjyv0vbN2h2T84dF6FWlcgjlKwd9XemAgJt7qajqVrptfgcnRvO5AgdUor7mOZ
	 MItRe/yR1PAwg==
Message-ID: <sashiko-outbox-265863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S
 device bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-n94ap-dts-v1-1-77da2825c743@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-77da2825c743@gmail.com>
 <20261212-b4-n94ap-dts-v1-1-77da2825c743@gmail.com>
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
Date: Sat, 12 Dec 2026 18:14:26 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] dt-bindings: apple: 16 leaf device schemas are stubs
  disabling validation
- [Medium] dt-bindings: arm: apple,s5l8940x misplaces enable-method and
  duplicates apple
- [Medium] dt-bindings: apple: flat compatible enums reject multi-string
  DTS compatibles
- [Medium] dt-bindings: mfd: apple,pmu-d1881 flattens parent and child
  compatibles
- [Medium] dt-bindings: serial: apple,s5l-uart collides with
  samsung_uart.yaml
- [Medium] dt-bindings: apple: new schemas collide with or duplicate
  canonical bindings
- [Low] dt-bindings: interrupt-controller: apple,aic1 example
  contradicts reg address
- [Low] dt-bindings: interrupt-controller: apple,aic1 lacks SoC
  compatible and ref
- [Low] dt-bindings: interrupt-controller: apple,aic1 unused property
  and missing PMGR
- [Low] dt-bindings: apple: redundant bindings in subject and
  17-subsystem bundle
--

commit 36deced9a303807a1465aa5654996aa7da35e356
Author: Shashwath <shashwath.manjunath@gmail.com>

> dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings
>
> Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>

[Severity: Low]
Should this commit be split by binding directory, and should "bindings" be
dropped from the subject?

The "dt-bindings:" prefix already indicates a binding patch, so repeating
"bindings" is redundant per submitting-patches.rst.  Bundling 18 schemas
across 17 subsystem directories under a generic "dt-bindings: apple:"
prefix also prevents subsystem maintainers from reviewing and applying
each binding independently.

> diff --git a/Documentation/devicetree/bindings/arm/apple,s5l8940x.yaml b/=
Documentation/devicetree/bindings/arm/apple,s5l8940x.yaml
> new file mode 100644
> index 0000000000000..6ed26ef394c57
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/arm/apple,s5l8940x.yaml
> @@ -0,0 +1,23 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/arm/apple,s5l8940x.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple S5L8940X (A5) SoC and Boards
> +
> +maintainers:
> +  - Shashwath <shashwath.manjunath@gmail.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - apple,n94ap
> +      - apple,s5l8940x
> +      - apple,arm
> +      - apple,pmgr-core

[Severity: Medium]
Should S5L8940X and N94AP extend bindings/arm/apple.yaml instead of adding
a duplicate machine schema, and shouldn't apple,pmgr-core be registered in
arm/cpus.yaml?

In commit "ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device
tree", apple,pmgr-core is a 32-bit ARM CPU enable-method on cpu@900 and
cpu@901 rather than a compatible string, so omitting it from the closed
enable-method enum in arm/cpus.yaml causes both CPU nodes to fail
dtbs_check.

This schema also omits "$nodename: const: '/'" so it matches non-root
nodes, invents apple,arm instead of the established apple,arm-platform,
and uses a flat enum that rejects the 3-element root compatible list.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/clock/apple,s5l8940x-pmgr-=
clk-gate.yaml b/Documentation/devicetree/bindings/clock/apple,s5l8940x-pmgr=
-clk-gate.yaml
> new file mode 100644
> index 0000000000000..fdec88ee8dc01
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/apple,s5l8940x-pmgr-clk-gat=
e.yaml
> @@ -0,0 +1,20 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/apple,s5l8940x-pmgr-clk-gate.ya=
ml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple S5L8940X PMGR Clock Gate
> +
> +maintainers:
> +  - Shashwath <shashwath.manjunath@gmail.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - apple,s5l8940x-pmgr-clk-gate
> +
> +required:
> +  - compatible
> +
> +additionalProperties: true

[Severity: Medium]
Why do all 16 leaf device bindings in this patch omit their properties,
subsystem $ref schemas, and examples while setting
additionalProperties: true?

Per writing-schema.rst, additionalProperties: true is reserved for common
or bus schemas referenced by other schemas.  Using it on standalone leaf
bindings disables dtbs_check property validation, allowing undocumented
properties in s5l8940x-iphone4s.dts (such as apple,brn-31195,
apple,hsic-ports, and unprefixed pin-count, interrupt-groups, mask, and
enable) to pass silently.

Also, bindings/pinctrl/apple,s5l8940x-gpio.yaml describes a pure GPIO and
interrupt controller with no pinctrl properties and belongs under
bindings/gpio/.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple=
,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,a=
ic1.yaml
> new file mode 100644
> index 0000000000000..e31081de6025e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.y=
aml
> @@ -0,0 +1,57 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/interrupt-controller/apple,aic1.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple Interrupt Controller revision 1 (apple,aic1)
> +
> +description: |
> +  The first-generation Apple Interrupt Controller used on 32-bit S5L SoCs
> +  (Apple A4 through A6X). Found at 0x3f200000 on S5L894x.
> +
> +maintainers:
> +  - Shashwath <shashwath.manjunath@gmail.com>
> +
> +properties:
> +  compatible:
> +    const: apple,aic1

[Severity: Low]
Should apple,aic1.yaml include a SoC-specific compatible and reference
/schemas/interrupt-controller.yaml#?

Locking compatible to a single generic versioned string prevents handling
per-SoC quirks across the A4-A6X family without breaking DT ABI.  The
name apple,aic1 also collides conceptually with apple,aic.yaml and
drivers/irqchip/irq-apple-aic.c, which already describe the same MMIO
register block as AIC v1.

[ ... ]

> +  apple,main-cpus:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description: Number of CPU targets wired to the controller.
> +
> +  "#address-cells":
> +    const: 0
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupt-controller
> +  - "#interrupt-cells"
> +
> +additionalProperties: false

[Severity: Low]
Is apple,main-cpus needed here, and shouldn't this schema allow clocks or
power-domains?

apple,main-cpus has no range bounds, duplicates /cpus topology, and is
never read by drivers/irqchip/irq-apple-aic1.c (which hardcodes
AIC1_NR_CPUS to 2).  Meanwhile, additionalProperties: false without
clocks or power-domains prevents DTS files from describing AIC1's PMGR
gate 0x4D dependency, unlike sibling bindings apple,aic.yaml and
apple,aic2.yaml.

> +examples:
> +  - |
> +    soc {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +
> +        aic: interrupt-controller@f200000 {
> +            compatible =3D "apple,aic1";
> +            reg =3D <0xf200000 0x10000>;
> +            interrupt-controller;
> +            #interrupt-cells =3D <1>;
> +            apple,main-cpus =3D <2>;
> +        };
> +    };

[Severity: Low]
Doesn't this example contradict the 0x3f200000 base address in the
description?

Because the example soc node has no ranges property, reg =3D <0xf200000
0x10000> maps the controller at 0x0f200000 instead of 0x3f200000.

> diff --git a/Documentation/devicetree/bindings/mfd/apple,pmu-d1881.yaml b=
/Documentation/devicetree/bindings/mfd/apple,pmu-d1881.yaml
> new file mode 100644
> index 0000000000000..1933a8a885f70
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/apple,pmu-d1881.yaml
> @@ -0,0 +1,22 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mfd/apple,pmu-d1881.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple Dialog D1881 PMU
> +
> +maintainers:
> +  - Shashwath <shashwath.manjunath@gmail.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - apple,pmu-d1881
> +      - apple,pmu-d1881-charger
> +      - apple,pmu-pwrsw

[Severity: Medium]
Why are the parent MFD and its child sub-device compatibles flattened into
a single top-level enum?

In s5l8940x-iphone4s.dts, apple,pmu-d1881 is the parent I2C MFD and GPIO
controller, while apple,pmu-d1881-charger and apple,pmu-pwrsw (which also
lacks a device-specific model identifier) are child subnodes.  Flattening
them lets child compatibles validate as standalone nodes and prevents
separate validation of parent and child properties.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml=
 b/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml
> new file mode 100644
> index 0000000000000..12b8e9f46fb22
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml
> @@ -0,0 +1,21 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/serial/apple,s5l-uart.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple S5L UART Controller
> +
> +maintainers:
> +  - Shashwath <shashwath.manjunath@gmail.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - apple,s5l8940x-uart
> +      - apple,s5l-uart

[Severity: Medium]
Doesn't claiming apple,s5l-uart here collide with
Documentation/devicetree/bindings/serial/samsung_uart.yaml?

samsung_uart.yaml already owns apple,s5l-uart for samsung_tty.c and
existing Apple Silicon DTSIs, so adding a second schema causes dual-schema
selection on all apple,s5l-uart nodes.  S5L8940X UART support should
extend samsung_uart.yaml with an items fallback entry instead.

> diff --git a/Documentation/devicetree/bindings/soc/apple/apple,s5l8940x-p=
mgr.yaml b/Documentation/devicetree/bindings/soc/apple/apple,s5l8940x-pmgr.=
yaml
> new file mode 100644
> index 0000000000000..d6e021a7a26d0
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/apple/apple,s5l8940x-pmgr.yaml
> @@ -0,0 +1,20 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/soc/apple/apple,s5l8940x-pmgr.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple S5L8940X Power Management Controller
> +
> +maintainers:
> +  - Shashwath <shashwath.manjunath@gmail.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - apple,s5l8940x-pmgr

[Severity: Medium]
Won't these flat compatible enums reject the multi-string fallback
compatibles used in s5l8940x-iphone4s.dts?

In dtschema, a bare properties.compatible.enum restricts compatible to a
single string, so dtbs_check fails on pmgr ("apple,s5l8940x-pmgr",
"syscon") as well as the root, uart0, uart3, dwc2, and ehci nodes across
five of the new schemas (arm/apple,s5l8940x.yaml,
serial/apple,s5l-uart.yaml, soc/apple/apple,s5l8940x-pmgr.yaml,
usb/apple,s5l8940x-dwc2.yaml, and usb/apple,s5l8940x-ehci.yaml).
Multi-string fallback lists need an ordered items constraint.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/usb/apple,s5l8940x-dwc2.ya=
ml b/Documentation/devicetree/bindings/usb/apple,s5l8940x-dwc2.yaml
> new file mode 100644
> index 0000000000000..a1531975cf8b4
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/apple,s5l8940x-dwc2.yaml
> @@ -0,0 +1,20 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/usb/apple,s5l8940x-dwc2.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple S5L8940X DWC2 USB OTG Controller
> +
> +maintainers:
> +  - Shashwath <shashwath.manjunath@gmail.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - apple,s5l8940x-dwc2

[Severity: Medium]
Shouldn't the S5L8940X compatibles that reuse existing IP blocks or
fallback compatibles be added to the canonical bindings instead of new
standalone files?

In s5l8940x-iphone4s.dts, dwc2 ("apple,s5l8940x-dwc2", "snps,dwc2") and
ehci ("apple,s5l8940x-ehci", "generic-ehci" with apple,hsic-ports) are
still selected by usb/dwc2.yaml and usb/generic-ehci.yaml via their
fallback compatibles and fail dtbs_check because the Apple compatibles and
apple,hsic-ports are unlisted there.

Several other new files duplicate or misplace existing Apple/IP bindings:
gpu/apple,s5l8940x-sgx.yaml duplicates gpu/img,powervr-sgx.yaml,
i2c/apple,s5l8940x-i2c.yaml duplicates i2c/apple,i2c.yaml (same PA
Semi-derived register block), soc/apple/apple,s5l8940x-pmgr.yaml creates a
directory outside bindings/arm/apple/ (or mfd/syscon.yaml), and
timer/apple,s5l8940x-wdt-timer.yaml places the Apple watchdog IP under
bindings/timer/ instead of bindings/watchdog/ alongside apple,wdt.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-n94ap-d=
ts-v1-0-77da2825c743@gmail.com?part=3D1
