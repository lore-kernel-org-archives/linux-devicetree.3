Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101443;
	b=TgeyvbXbSWE7z1QU0KDC2EXOzOc3Bnh4YTvC6xymc5b8eApMPv1mWbRxv30TR9Yodrxh
	 PtoZ9BEDI2k/bz+P74njMW+Xz7ByC8Opx6BbEWmppu8dmcHWYAHHGVrrgm7AtaL//9f81
	 bpDazQXfUNRlGHVuMN+z98fBzItbeuQSbr4uzSTEQsvERW3/gsdUlmZP53e29hW/ofWtE
	 eB/5nsR0kH/k0x92GqnPH3c7xdpOpTqTPPm8Xmsg5rGMjljYqZJB2CSwDkZGrS7szq/vF
	 vk9pGu4AOMVqvz75y6AndxEsq4G9+NJFzixOjGTiIlN16UY6akbiI+z+Xty4Mu22DfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U1N6jpiXLNKp2iayaMTHbfByt0qmc5qyUsm5CSQ49T4=;
	b=u3xZhJ3JhDyouITN4jKjPSHMJ1ysnLyUZjCMpPq+rJz+wypUqaL8cScyGT3QGuThPHhf
	 nJ91E3f2D4FSed66M+XUo2pYBup7jhBjdxQOIOIrPe/NpHyQXWR91CqMe71RgEIDRq14K
	 YlKYzTFWJI/9EsZ4qd6K4DHbujQGtH/U3rM9eTbrn7AZxdkTJxfMzonRZBNNvWTa0gBxy
	 6rrY7fTXytB9SDqWwi/UOefEdgm/uGPWOJC5q4wH5+5bg2z7g10b5vjMJxylIs4TP99Eh
	 hSM+//B/agAFfnKj+SSDOznl42OQ5f7Z7Gnk9RgQX7G6/g9Wvki8NmyKJ8lqXmHYXeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0cqFNiQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515BF606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0cqFNiQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB30F1F00936;
	Sat, 12 Dec 2026 18:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101442;
	bh=U1N6jpiXLNKp2iayaMTHbfByt0qmc5qyUsm5CSQ49T4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S0cqFNiQ09axWAN0NKtqZxKT0vZQ8HWdOv9KKxho3VVh1jFVcB7PfBZZbFHyh/iYS
	 DTKL/taEBIzfPStbY2YsQa0Sam+T534iDaulhwCGRMtGsIZgzeED9CAIb5vl7hPYbF
	 rpGeRoI+yZ8036/HZHPGPqqYPIR5iO+oNRbutPZrrrQhB+lA/+gxqW/b73XfFEIphB
	 CdTtrq59OuHuN8yszuvXWRoe8lT5iPz6lrquUVSJah+Z5C8Z192TJjhaciPOJrpoFe
	 BQfT2Gs3GS+WiZ5/xNuqfkop7/vUb4TCY0PSt4qiyQj7LeJnP7/NtOXsTaG14qBMNm
	 RhK83Qq6RS+rA==
Message-ID: <sashiko-outbox-265926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S
 device bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-n94ap-dts-v1-1-4b9006995990@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-4b9006995990@gmail.com>
 <20261212-b4-n94ap-dts-v1-1-4b9006995990@gmail.com>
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
Date: Sat, 12 Dec 2026 18:50:42 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] dt-bindings: apple: 15 leaf schemas are stubs with
  additionalProperties true
- [Medium] dt-bindings: arm: apple,s5l8940x duplicates apple.yaml and
  misplaces pmgr-core
- [Medium] dt-bindings: apple: flat compatible enums reject multi-string
  DTS compatibles
- [Medium] dt-bindings: mfd: apple,pmu-d1881 flattens parent and child
  compatibles
- [Medium] dt-bindings: apple: new schemas collide with or misplace
  existing bindings
- [Medium] dt-bindings: apple: missing schemas for iPhone 4S compatibles
  and properties
- [Low] dt-bindings: apple,aic1: schema gaps, address mismatch, and
  generic compatible
- [Low] dt-bindings: apple: redundant bindings in subject and
  multi-subsystem bundle
--

commit c6645673da8435e6ed9bc7bf9d5daa7d1fab4aa4
Author: Shashwath <shashwath.manjunath@gmail.com>

dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings

This commit adds 18 Devicetree binding schemas for the Apple S5L8940X
(A5) SoC and iPhone 4S peripherals.

> dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings

[Severity: Low]
The subject repeats "bindings" alongside the "dt-bindings:" prefix, which
Documentation/devicetree/bindings/submitting-patches.rst asks to avoid.

This patch also bundles 18 schemas across 17 unrelated binding directories
under a generic "dt-bindings: apple:" prefix instead of splitting them per
subsystem with "dt-bindings: <binding dir>:" subjects so they route to the
respective subsystem maintainers.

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
> +
> +required:
> +  - compatible
> +
> +additionalProperties: true

[Severity: Medium]
Should this board binding extend
Documentation/devicetree/bindings/arm/apple.yaml instead of duplicating
it?

arm/apple.yaml already defines the Apple ARM machine binding with
$nodename: const: "/" and ordered [board, soc, "apple,arm-platform"]
tuples.  Omitting $nodename lets this schema match non-root nodes, and
using a flat enum restricts compatible to a single string, which rejects
the 3-element root compatible in
arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts.

Also, apple,pmgr-core is used as enable-method on cpu0 and cpu1 in the
DTS, not as a compatible string.  Because
Documentation/devicetree/bindings/arm/cpus.yaml does not list
apple,pmgr-core in its closed enable-method enum, both CPU nodes fail
make dtbs_check until it is registered there.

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
Does setting additionalProperties: true on these leaf device schemas
disable Devicetree validation for all of their hardware properties?

Fifteen leaf device bindings remaining at the end of the series (after
commit "ARM: dts: apple: Fix cpu-reset, uart0, gyro@68, and Makefile SPDX"
removes serial/apple,s5l-uart.yaml) define only properties.compatible and
set additionalProperties: true, omitting all hardware properties,
subsystem $ref includes, and examples.

Per Documentation/devicetree/bindings/writing-schema.rst,
additionalProperties: true is reserved for common or bus schemas
referenced by other schemas.  Leaving these standalone bindings open lets
undocumented, misplaced, or unprefixed properties in
s5l8940x-iphone4s.dts (such as pin-count and interrupt-groups on
gpio@fa00000, cs-gpios on touch@0, and mask/enable on apple,pmu-pwrsw
nodes) pass dtbs_check silently.

Each standalone binding should describe its hardware properties and close
validation with additionalProperties: false or unevaluatedProperties:
false; pinctrl/apple,s5l8940x-gpio.yaml also belongs under bindings/gpio/
since gpio@fa00000 has no pinctrl properties.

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
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupt-controller: true
> +
> +  "#interrupt-cells":
> +    const: 1
> +    description: Single cell is the hardware IRQ index.
> +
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
> +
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
Does this schema have a base address mismatch and several ABI gaps
compared to apple,aic.yaml?

The description states the controller is at 0x3f200000 on S5L894x, while
the example uses reg =3D <0xf200000 0x10000> inside a soc node with no
ranges property.

compatible is restricted to the generic versioned string const:
apple,aic1 without a SoC-specific compatible such as apple,s5l8940x-aic,
contrary to writing-bindings.rst and sibling apple,aic.yaml.

apple,main-cpus is an unbounded uint32 that duplicates /cpus topology and
is never read by drivers/irqchip/irq-apple-aic1.c, which hardcodes
AIC1_NR_CPUS to 2.

Neither clocks nor power-domains is declared under additionalProperties:
false, which rejects any DTS node modeling the AIC PMGR gate 0x4D
dependency, and the schema omits allOf: - $ref:
/schemas/interrupt-controller.yaml#.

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
> +
> +required:
> +  - compatible
> +
> +additionalProperties: true

[Severity: Medium]
Should apple,pmu-d1881-charger and apple,pmu-pwrsw be modeled as child
nodes rather than flattened into the top-level compatible enum?

In s5l8940x-iphone4s.dts, pmu@74 (apple,pmu-d1881) is the parent I2C MFD
and GPIO controller, while charger and the four apple,pmu-pwrsw nodes are
nested children.  Flattening all three into one enum allows child
compatibles as standalone top-level nodes and prevents validating the
parent properties separately from child subnodes.

Following bindings/mfd/dlg,da9063.yaml, the top-level compatible should
match only apple,pmu-d1881, with child sub-devices that have independent
DT resources described under child properties or patternProperties (and
resource-free child nodes like charger omitted).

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
> +
> +required:
> +  - compatible
> +
> +additionalProperties: true

[Severity: Medium]
Are several compatibles and vendor properties used by
s5l8940x-iphone4s.dts left undocumented across the series?

Commit "ARM: dts: apple: Fix cpu-reset, uart0, gyro@68, and Makefile SPDX"
later removes this file without adding apple,s5l8940x-uart to
Documentation/devicetree/bindings/serial/samsung_uart.yaml, leaving uart0
and uart3 undocumented.

In addition, ti,ts3a8235 (headset-switch@3b), cirrus,cs42l63 (codec@4a),
apple,cpu-reset-page (on /cpus), and apple,host-ready-gpios and
apple,device-ready-gpios (on wifi@3) have no binding documentation
anywhere under Documentation/devicetree/bindings/, causing checkpatch and
dtbs_check failures.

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
> +
> +required:
> +  - compatible
> +
> +additionalProperties: true

[Severity: Medium]
Do these bare compatible enums reject the multi-string fallback
compatibles in s5l8940x-iphone4s.dts during make dtbs_check?

In dtschema, a bare enum without an items list expands to a single-element
array constraint.  Four new schemas fail validation against their own DTS
nodes: apple,s5l8940x-pmgr.yaml rejects ("apple,s5l8940x-pmgr", "syscon"),
apple,s5l8940x-dwc2.yaml rejects ("apple,s5l8940x-dwc2", "snps,dwc2"),
apple,s5l8940x-ehci.yaml rejects ("apple,s5l8940x-ehci", "generic-ehci"),
and apple,s5l8940x.yaml rejects the 3-element root compatible.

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
> +
> +required:
> +  - compatible
> +
> +additionalProperties: true

[Severity: Medium]
Do these standalone schemas collide with canonical in-tree bindings and
break dtbs_check on the DTS nodes?

Because the DTS nodes carry snps,dwc2 and generic-ehci fallbacks,
dtbs_check still selects usb/dwc2.yaml and usb/generic-ehci.yaml, which
enforce unevaluatedProperties: false and reject the unlisted Apple
compatibles, missing required clocks on dwc2, and undocumented
apple,hsic-ports on ehci.

Similarly, gpu/apple,s5l8940x-sgx.yaml and arm/apple,s5l8940x.yaml
duplicate gpu/img,powervr-sgx.yaml and arm/apple.yaml rather than
extending them.

In addition, soc/apple/apple,s5l8940x-pmgr.yaml creates an untracked
bindings/soc/apple/ directory instead of following
bindings/arm/apple/apple,pmgr.yaml (or bindings/mfd/syscon.yaml), and
timer/apple,s5l8940x-wdt-timer.yaml belongs under bindings/watchdog/
alongside bindings/watchdog/apple,wdt.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-n94ap-d=
ts-v1-0-4b9006995990@gmail.com?part=3D1
