Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058732;
	b=Zfdz38q3jy7YiEpIlV53o6sGvhHwnQm4hP5FPgXX+++JnnJZL34WvByYLryUqP9NK+av
	 Crev0p48sbTlYi2H/sDQrTe7yHfLU/mc766whK9tQ7RiSmARYDm/KIYzngnaARpDQEBFH
	 mmQMxPsixBEgjjeZYk3EyD/kXuStCNlpRsR1qE7ZvxR94UQ9EBZTR7SkJ5PlM8m9mrZJR
	 cKzi1VZOtXG3ve8eBEWLTWgUlAqfC5pqoCSK80Vo8ZRoay68A3BOW0Fr1hFt5RDBLCp/L
	 /VhEON9LxcDcsiO8VC6lsItvp3LqthR7iU0Dd6RySfOGNCfvUNyxGqPmNiheXxFV8mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CAKQNXjb+gc/oWKc0nKJbv8GZQpC5GZHMaaZ+0qisy8=;
	b=k3Fb7H+LrVlKCt2s5+kX2IHtuVP8QJCP0++nUfm/v3zo/8kCwzhG5aidtL9u1hamWTw3
	 yNeh+Olq1RLIEZUTXwCisprxYLsYafk+iLocYphTHEMv+Tps7spxXUzcvYE1tXYlLxnw2
	 XC1cQJfCWYaMjKa3Mq96S5pvmIg0WOBR2JmxNR1XepfxxAPn0I5VdwB6Jpn4t58CrmOkk
	 ig9NEsGs4D211oiHKQRXZg3O88f/YazojwUQIYopwtHHqkVSwf1LItG9ZUuvZWo7wTUde
	 mD3Lrxvq7LSJKCXhkvzwFZlKT3y3mzq4P6u6F8fZoLSBsJ6gACWd4IZZU9vA4uW5Rdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLiAZfdA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3B7606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLiAZfdA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 727A81F00936;
	Sat, 12 Dec 2026 06:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058731;
	bh=CAKQNXjb+gc/oWKc0nKJbv8GZQpC5GZHMaaZ+0qisy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QLiAZfdANlidtWGR5b3BFZreOWgvdvoIPBsZDQJI62+8u5+9vEpkPJePOuOwgtXG5
	 aOwz1XQNxsMiD8BWITGXZotcG8aoLppXJkwHyzdNivQkSjmtg4KHseB8OcXbimZNLB
	 IcVQvmHaWYlAb+uAt49m/zaG+XNTuLmPORoKyIFKd576dFcfwgiimOkPnU1TshWEiZ
	 kB0iNtx3rKeKDSaQSqlP752LgglIbvnqmSqKQxP1vZFYwcQdjykP5IKrq9cswtOBUN
	 k186Kj2PcmHunFkRVbeoaU6a5ZKPKvP3U80XFRlEP0cRnDaZrD3rlBhxj2GP0s9ggL
	 H1xvj3YfZ307Q==
Message-ID: <sashiko-outbox-265144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S
 device bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-n94ap-dts-v1-3-e8a88c9bd011@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-e8a88c9bd011@gmail.com>
 <20261211-b4-n94ap-dts-v1-3-e8a88c9bd011@gmail.com>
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
Date: Sat, 12 Dec 2026 06:58:50 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dt-bindings: apple: 16 device schemas are empty placeholder
  stubs
- [Medium] dt-bindings: serial: apple,s5l-uart.yaml duplicates
  samsung_uart.yaml
- [Medium] dt-bindings: arm: apple,s5l8940x.yaml breaks root compatible
  and enable-method
- [Medium] dt-bindings: usb: Apple DWC2/EHCI stubs conflict with generic
  USB schemas
- [Medium] dt-bindings: soc: apple,s5l8940x-pmgr.yaml rejects syscon
  fallback compatible
- [Medium] dt-bindings: mfd: apple,pmu-d1881.yaml flattens parent and
  child compatibles
- [Low] dt-bindings: apple: subject repeats bindings and violates DT
  submission rules
--

commit 1866191899af41de27fd972a58f766518757c400
Author: Shashwath <shashwath.manjunath@gmail.com>

dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings

This commit adds 17 Devicetree YAML binding schemas for the Apple
S5L8940X (A5) SoC and iPhone 4S devices.

> dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings

[Severity: Low]
The subject repeats "bindings" even though the dt-bindings: prefix already
implies it (see Documentation/devicetree/bindings/submitting-patches.rst).

This commit also bundles 17 bindings across 16 subsystems into one patch and
is ordered after commit "ARM: dts: apple: Add Apple iPhone 4S (N94AP /
S5L8940X) device tree".  DT bindings should be split per device or subsystem
and ordered before the DTS commits that use them.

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
Won't this flat compatible enum reject the three-element root compatible
("apple,n94ap", "apple,s5l8940x", "apple,arm") in
arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts?  A bare enum under compatible
restricts the property to a single string, so dtbs_check fails on the board
root node.

This also omits $nodename: const: "/" and duplicates the existing Apple boa=
rd
binding in Documentation/devicetree/bindings/arm/apple.yaml.  In addition,
apple,pmgr-core is used as a CPU enable-method rather than a compatible
string, so it belongs in Documentation/devicetree/bindings/arm/cpus.yaml.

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
> +
> +required:
> +  - compatible
> +
> +additionalProperties: true

[Severity: Medium]
Should apple,pmu-d1881-charger and apple,pmu-pwrsw be modeled as child
sub-nodes rather than listed in the top-level compatible enum alongside
apple,pmu-d1881?

In s5l8940x-iphone4s.dts, apple,pmu-d1881 is the parent I2C MFD and GPIO
controller, while the charger and power-switch nodes are its children with
distinct properties.  Flattening them prevents describing or validating the
parent-child MFD hierarchy.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpi=
o.yaml b/Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpio.yaml
> new file mode 100644
> index 0000000000000..8a98c00cf3069
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpio.yaml
> @@ -0,0 +1,20 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/pinctrl/apple,s5l8940x-gpio.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple S5L8940X GPIO Controller
> +
> +maintainers:
> +  - Shashwath <shashwath.manjunath@gmail.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - apple,s5l8940x-gpio
> +
> +required:
> +  - compatible
> +
> +additionalProperties: true

[Severity: Medium]
Why do all 16 standalone device bindings in this patch omit their hardware
properties and set additionalProperties: true?  Per
Documentation/devicetree/bindings/writing-schema.rst, additionalProperties:
true is reserved for common or bus schemas referenced via $ref.

Leaving these as empty stubs disables dtbs_check validation for the iPhone =
4S
nodes and leaves their required reg, interrupts, clocks, subsystem $ref
schemas, examples, and custom properties (such as unprefixed pin-count and
interrupt-groups here) undocumented.

Concrete device schemas should document their properties and close validati=
on
with additionalProperties: false or unevaluatedProperties: false.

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
Does this schema duplicate samsung_uart.yaml, which already defines
apple,s5l-uart under Documentation/devicetree/bindings/serial/?  Matching
apple,s5l-uart in two top-level schemas creates a conflict for every
apple,s5l-uart node in the tree.

The flat compatible enum also rejects the multi-string fallback compatibles
used in s5l8940x-iphone4s.dts (such as "apple,s5l8940x-uart",
"apple,s5l-uart", "samsung,s3c6400-uart").  The apple,s5l8940x-uart fallback
sequence should be added to samsung_uart.yaml instead.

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
Can this single-entry compatible enum validate the pmgr node in
s5l8940x-iphone4s.dts, which uses compatible =3D "apple,s5l8940x-pmgr",
"syscon"?  Because a flat enum only allows a single string, dtbs_check
rejects the node.

If this node only carries compatible and reg as a syscon, it belongs in
Documentation/devicetree/bindings/mfd/syscon.yaml; otherwise it should live
under Documentation/devicetree/bindings/arm/apple/ alongside apple,pmgr.yaml
rather than adding a new bindings/soc/apple/ directory.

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
> diff --git a/Documentation/devicetree/bindings/usb/apple,s5l8940x-ehci.ya=
ml b/Documentation/devicetree/bindings/usb/apple,s5l8940x-ehci.yaml
> new file mode 100644
> index 0000000000000..171c109e2f13d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/apple,s5l8940x-ehci.yaml
> @@ -0,0 +1,20 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/usb/apple,s5l8940x-ehci.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple S5L8940X EHCI/HSIC Controller
> +
> +maintainers:
> +  - Shashwath <shashwath.manjunath@gmail.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - apple,s5l8940x-ehci
> +
> +required:
> +  - compatible
> +
> +additionalProperties: true

[Severity: Medium]
Don't these single-item enums reject the fallback compatibles in
s5l8940x-iphone4s.dts ("apple,s5l8940x-dwc2", "snps,dwc2" and
"apple,s5l8940x-ehci", "generic-ehci")?

Meanwhile, usb/dwc2.yaml and usb/generic-ehci.yaml also match those nodes v=
ia
the fallback strings and reject the Apple compatibles and apple,hsic-ports.
These should be added to usb/dwc2.yaml and usb/generic-ehci.yaml instead.

Similarly, gpu/apple,s5l8940x-sgx.yaml adds a standalone stub instead of
integrating with gpu/img,powervr-sgx.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-n94ap-d=
ts-v1-0-e8a88c9bd011@gmail.com?part=3D3
