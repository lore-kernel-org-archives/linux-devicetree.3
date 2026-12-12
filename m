Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096611;
	b=Cm6IJxmFWLNy+eAh6BGZ+b554j4za9G9w/4BsbMHmr+FGBP4pOXl9gCM+0msrvFivqWR
	 64xY8MakR1PZPWcx89vhpzlIjiMzCuTCIRnfeGLQoSmGCpV4agm+H+XcAP0X0OSc4urJs
	 8pA9mzBWC4a2Ile+Jr/+voE1+IzVvlHTzxI/YUbtobu1XOciadC6YzsDkMaDZ8z3iASt7
	 xwEMxRk+7KhH9oRaEwOzV056su0Xqo04jdX9/d66AkayEyeTg14G3mfdXnXn/AX8OQytk
	 waaluqHFK7SP+0Oi8nxersscgaDccNrSYDzqamwDVG8mgaKgzoJZIHsc2KiYCUVl09A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a8UvejctOTiGDL5pDcNMejMIifcVhZzhQToe0TgwMKs=;
	b=XCHHC6+C9SBeXPZlNnDPqbF2zvwR0I91JKHKHva0+HbG4BcCbu8tv8uDs9hxwr+b0xIk
	 6IXOGde1bPw8Cc/SZbgnJ/tx9qIXelwmDjujGB/sktNM8mnf/Zk0XFXmWHadcNxGeGiYD
	 UqDynwBignvKoyg//b8EyzHOHs0fqVqHIIt6TDsnYuFsPcQA1gTzUvrojbiV/LsfsHvyL
	 KkWzPRLxCKJfkoo4XfDFasqagtICItdPmUR5OnoI3TX8ZEPPuJoyDFofDfXr6BT1KOwrY
	 h6p+SmBiqDD53m7bQN6QjWVgEYurallhFdZ3BEdrchkehn0PpZ5dwjtdK4M+tC46PPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPoa4qzo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD27606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPoa4qzo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5162D1F00936;
	Sat, 12 Dec 2026 17:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096611;
	bh=a8UvejctOTiGDL5pDcNMejMIifcVhZzhQToe0TgwMKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oPoa4qzoXJwv1gnFQ5ASsQchEfyH7LXDitTn2V+ywV9ng92DDJfBsBUk9SsBNuL15
	 ADGKHAXgk/tjv0jjt/KLqLrbb72kK7iSlDK56LJWXN5+MyUjLzdqnIWSG9AwMrRnNW
	 vrX8tp/kUSo4RYehMBnEqj/aRAmI8AWuLnmwVrcz6sNlzjYKE7iHNCDrj4qs9CSqsc
	 xeWMbW+O2PxSXT3yn5K1rVjyZJQbSeUG3T/FlSkVzmL2KQPpn8R8DqIY6RapgHsXN0
	 9UHDOWmaasaieuJeghcaNFfIc5w5uiNXjfsF+9qrZIiC3cBj7GulHxDmFRHwYcEfMm
	 53f2gjlI4nxNQ==
Message-ID: <sashiko-outbox-265836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S
 device bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-n94ap-dts-v1-3-0d0516171be4@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
 <20261212-b4-n94ap-dts-v1-3-0d0516171be4@gmail.com>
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
Date: Sat, 12 Dec 2026 17:30:10 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dt-bindings: apple: 16 device schemas are stubs allowing
  arbitrary properties
- [Medium] dt-bindings: apple: new schemas collide with existing
  canonical tree bindings
- [Medium] dt-bindings: apple: flat compatible enums reject multi-string
  DTS compatibles
- [Medium] dt-bindings: arm: apple,s5l8940x misplaces cpu enable-method
  in compatible
- [Medium] dt-bindings: mfd: apple,pmu-d1881 flattens parent and child
  node compatibles
- [Medium] dt-bindings: apple: missing schemas for iPhone 4S compatibles
  and properties
- [Low] dt-bindings: apple: redundant bindings in subject and
  multi-subsystem bundle
--

commit 7895774ea610e832ddd0f71f4afa37c708435570
Author: Shashwath <shashwath.manjunath@gmail.com>

dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings

This commit adds 17 Devicetree binding YAML schemas for the Apple S5L8940X
(A5) SoC and iPhone 4S peripherals.

> dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings

[Severity: Low]
The subject repeats "bindings" after the dt-bindings: prefix, which
Documentation/devicetree/bindings/submitting-patches.rst asks to avoid.

This patch also bundles 17 schemas across 16 subsystem binding directories
under a single dt-bindings: apple: prefix instead of splitting them per
subsystem using dt-bindings: <binding dir>:.  In addition, it is ordered
after commit "ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X)
device tree", whereas binding patches should precede DTS commits that use
them.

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

[Severity: Medium]
Are several compatibles and vendor properties from
arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts still missing binding
schemas?

Specifically, ti,ts3a8235 (headset-switch@3b), cirrus,cs42l63 (codec@4a),
apple,cpu-reset-page (on /cpus), and apple,host-ready-gpios and
apple,device-ready-gpios (on wifi@3) are not documented anywhere under
Documentation/devicetree/bindings/, which will trigger checkpatch warnings
and dtbs_check failures on those nodes.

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
Should apple,pmgr-core be registered in
Documentation/devicetree/bindings/arm/cpus.yaml instead of listed under
compatible here?

In arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts, apple,pmgr-core is used as
enable-method on cpu@900 and cpu@901 rather than as a compatible string.
Because arm/cpus.yaml validates enable-method against a closed enum, both
CPU nodes will fail dtbs_check until apple,pmgr-core is added there.

This schema also omits $nodename: const: "/" to restrict matching to the
root node, unlike Documentation/devicetree/bindings/arm/apple.yaml.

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
Should this and the other 15 leaf device schemas declare their hardware
properties and close validation with additionalProperties: false or
unevaluatedProperties: false?

All 16 device bindings in this patch only define compatible and use
additionalProperties: true, which writing-schema.rst reserves for common
or bus schemas.  As a result, none of the properties used in
s5l8940x-iphone4s.dts (such as reg, interrupts, clocks, supplies, GPIOs,
vendor properties like apple,brn-31195, or unprefixed custom properties
like pin-count and interrupt-groups) are documented or validated,
subsystem $ref schemas are omitted, and there are no examples.

Also, Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpio.yaml
describes a pure GPIO and interrupt controller with no pinctrl properties
and should live under Documentation/devicetree/bindings/gpio/.

[ ... ]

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
Should apple,pmu-d1881-charger and apple,pmu-pwrsw be modeled as child
subnodes of apple,pmu-d1881 rather than listed in the top-level compatible
enum?

In s5l8940x-iphone4s.dts, pmu@74 (apple,pmu-d1881) is the parent I2C MFD
and GPIO controller, while charger and the power-switch nodes are nested
under it.  Flattening them into one enum permits child compatibles as
standalone nodes and prevents validating parent and child properties
separately.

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
Does adding apple,s5l-uart here collide with
Documentation/devicetree/bindings/serial/samsung_uart.yaml?

samsung_uart.yaml already owns apple,s5l-uart for existing Apple Silicon
device trees, so both schemas will match every apple,s5l-uart node while
samsung_uart.yaml still rejects the unlisted apple,s5l8940x-uart and
multi-string fallback combinations in s5l8940x-iphone4s.dts.

The same duplication affects usb/apple,s5l8940x-dwc2.yaml (colliding with
usb/dwc2.yaml on snps,dwc2), usb/apple,s5l8940x-ehci.yaml (colliding with
usb/generic-ehci.yaml on generic-ehci, which also rejects
apple,hsic-ports), gpu/apple,s5l8940x-sgx.yaml (gpu/img,powervr-sgx.yaml),
arm/apple,s5l8940x.yaml (arm/apple.yaml), and
soc/apple/apple,s5l8940x-pmgr.yaml (arm/apple/apple,pmgr.yaml or
mfd/syscon.yaml).  These compatibles should extend the existing canonical
bindings instead.

[ ... ]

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
Will this bare compatible enum reject the two-string compatible
("apple,s5l8940x-pmgr", "syscon") used in s5l8940x-iphone4s.dts?

In DT schema, a bare properties.compatible.enum only allows a single
string, whereas multi-string fallback lists require an ordered items list.
The same issue affects arm/apple,s5l8940x.yaml (root node),
serial/apple,s5l-uart.yaml (uart0 and uart3), usb/apple,s5l8940x-dwc2.yaml
(dwc2), and usb/apple,s5l8940x-ehci.yaml (ehci), causing dtbs_check to
fail on all six nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-n94ap-d=
ts-v1-0-0d0516171be4@gmail.com?part=3D3
