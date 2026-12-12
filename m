Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058972;
	b=KVe9StIEy/eITy5cXujSc9TVMjUIoPanoylRobphMECgXzy6YnNVdkQ816OWyeUS/cZB
	 tlYVVHTIviLxQ5/T0VcOXqS/oLFCR8ZaTJh++fHZjQRHGQzhbFyM45ogD4yOp8BeVm6Hr
	 ojQQYbZy1VYLLi64bnVBcNVRmJt7FXfKA+jnAsYghZEIE7MyLm3z9A+kDJzYQ+SUEYgT1
	 a/vgADduCpMfEk3VQJXW8tH1ayiT/GxD7LAWiRrsxJPNbDAXlXxMFml+6CqLyE5fVHQ9v
	 Qi19UlWpzZgo9jjX8HYkLogn1NgUFISVFMRb4RHXV+C8dBMGpi+5iNahClrvUq5jgsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l5B0v8PTPn0orfXcj/u1vQpLsoAa4TNC5yFDNx2kJwA=;
	b=nPIPEUG3lMZoo78gYppFrjSCHF9lZAhGYyRjzV57uoHFYss0HjUPCt9rG1QAT20gSQb1
	 /JEP41c/PlTcmlyRuh+Ougx+xizjQc9ARodc5/zV2UwY063MHpGYvnQkWmwmXK6BLepE+
	 UgrwsdylQr9RNlw8L2t3jVHtT1PoqHULEAi5vr4X5JLUOuh3/Oq8p9Z8o41WLzCa9hnmH
	 gRI0d9MuI7fe+QK8XSo4kCBabeoI6omyzAmPi7bzjCOukgJA9wFFgnpY3oalXUJWeNp2H
	 RAQe3iT6I5mOCN4QhyciANNdaPwGtcSobrSQoX8E5v3lwnkjtrWfJZ3J1CefBqGaHyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YF/53KKZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DFF606A327
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YF/53KKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510E31F01566;
	Sat, 12 Dec 2026 07:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058972;
	bh=l5B0v8PTPn0orfXcj/u1vQpLsoAa4TNC5yFDNx2kJwA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YF/53KKZFMk3HjX6+b7Rb/KcXqIBTmhkDZ0KQpuXECXTwk42X9XUQcTFoE1uno1Sh
	 gVpFecBTdSGfg/vyCQ1MoRlNmQ4KtP63HnxWZHRq08w2Qq+vk1WO4neNWYqr/CmUfi
	 5AGBBQDSqN4IBuUdKupeUTsmfuuFHB9GMGWZExo5R35XEAa3wLboX2k+Cy6TNVFGZ8
	 ar1L6ZCMLzErDp3HiLFJc04Zx6E8Glssi0Ppo7DCrMLZ1KiYZfmJ8m+IU9LF7FdemW
	 yh7wZeuSqaK0PyLYwHWDfKVC07b5LgRs4mBLbv3UNuTG7M0o0ovDq9eZ4PhE3IY3/A
	 6cPDeyh8eXGKw==
Message-ID: <sashiko-outbox-265149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S
 device bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-n94ap-dts-v1-3-01c7eb3459b1@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
 <20261211-b4-n94ap-dts-v1-3-01c7eb3459b1@gmail.com>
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
Date: Sat, 12 Dec 2026 07:02:51 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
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
- [Low] dt-bindings: apple: redundant bindings in subject and
  multi-subsystem bundle
--

commit 874a088322f177f4d48c6fc3ca86c68b182a4caa
Author: Shashwath <shashwath.manjunath@gmail.com>

dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings

This commit adds 17 Devicetree binding YAML schemas for the Apple S5L8940X
(A5) SoC and iPhone 4S peripherals across 16 binding directories.

> dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings

[Severity: Low]
The subject repeats the word "bindings" after the dt-bindings: prefix, which
Documentation/devicetree/bindings/submitting-patches.rst asks to avoid.

This patch also bundles 17 schemas across 16 unrelated subsystem binding
directories under a generic dt-bindings: apple: prefix instead of splitting
them per subsystem (dt-bindings: <binding dir>: ...) for review by the
respective subsystem maintainers.  In addition, it is ordered after commit
"ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree", wher=
eas
bindings should precede the DTS patches that use them.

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
Does apple,pmgr-core belong in compatible here?  In
arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts, apple,pmgr-core is the
enable-method property on cpu@900 and cpu@901, not a node compatible.

Because 32-bit ARM CPU enable-method values are validated against the closed
enum in Documentation/devicetree/bindings/arm/cpus.yaml, both CPU nodes fail
dtbs_check until apple,pmgr-core is added there instead.  This schema also
omits $nodename: const: "/" to restrict matching to the root node and
duplicates Documentation/devicetree/bindings/arm/apple.yaml rather than
extending it.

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
Should these 16 leaf device schemas disable property validation with
additionalProperties: true?  Per
Documentation/devicetree/bindings/writing-schema.rst, additionalProperties:
true is reserved for common or bus schemas referenced by other schemas, whi=
le
leaf bindings must declare their properties and close with
additionalProperties: false or unevaluatedProperties: false.

Because all 16 leaf schemas in this commit define only compatible and omit
required hardware properties, subsystem $ref schemas, and examples, none of=
 the
DT ABI used in arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts is validated.
That allows undocumented or unprefixed custom properties (such as pin-count
and interrupt-groups on gpio@fa00000, or mask and enable on apple,pmu-pwrsw)
to pass dtbs_check silently.

Additionally, Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpio=
.yaml
describes a pure GPIO and interrupt controller with no pinctrl properties, =
so
it belongs under Documentation/devicetree/bindings/gpio/.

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
Should apple,pmu-d1881-charger and apple,pmu-pwrsw be listed in the same
top-level compatible enum as apple,pmu-d1881?  In
arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts, pmu@74 (apple,pmu-d1881) is =
the
parent I2C MFD and GPIO controller, while the charger and power-switch nodes
are child subnodes under it.

Flattening parent and child compatibles into one top-level enum allows child
compatibles to validate as standalone nodes and prevents validating parent =
and
child properties separately.  The subnodes should be modeled as child node
schemas under the parent MFD binding instead.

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
Does this standalone schema collide with
Documentation/devicetree/bindings/serial/samsung_uart.yaml?  samsung_uart.y=
aml
already owns apple,s5l-uart for in-tree Apple Silicon device trees, so addi=
ng
a second schema causes both to select every apple,s5l-uart node while
samsung_uart.yaml still rejects apple,s5l8940x-uart and the
samsung,s3c6400-uart fallback combinations in s5l8940x-iphone4s.dts.

The same collision occurs with usb/apple,s5l8940x-dwc2.yaml and
usb/apple,s5l8940x-ehci.yaml: usb/dwc2.yaml and usb/generic-ehci.yaml still
match the dwc2 and ehci nodes via snps,dwc2 and generic-ehci and reject the
unlisted Apple compatibles and apple,hsic-ports.  These compatibles should =
be
added to samsung_uart.yaml, dwc2.yaml, and generic-ehci.yaml.

Similarly, gpu/apple,s5l8940x-sgx.yaml duplicates gpu/img,powervr-sgx.yaml,
and soc/apple/apple,s5l8940x-pmgr.yaml introduces a new soc/apple/ directory
for a syscon node rather than extending mfd/syscon.yaml or
arm/apple/apple,pmgr.yaml.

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
Will this flat compatible enum reject the two-string compatible
"apple,s5l8940x-pmgr", "syscon" used in
arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts?

In DT JSON schema, a bare enum under compatible permits only a single strin=
g;
multi-string fallback lists must be modeled with an ordered items list.  The
same mismatch causes dtbs_check failures for the multi-string compatibles in
s5l8940x-iphone4s.dts against arm/apple,s5l8940x.yaml (root node),
serial/apple,s5l-uart.yaml (uart0 and uart3), usb/apple,s5l8940x-dwc2.yaml
(dwc2), and usb/apple,s5l8940x-ehci.yaml (ehci).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-n94ap-d=
ts-v1-0-01c7eb3459b1@gmail.com?part=3D3
