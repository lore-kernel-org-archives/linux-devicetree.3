Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058741;
	b=1zqm2YL33sCFIi1ZOFwRftfaqSadghO8K16BfKZB77cSrnh8vdytRd2GUHgmujtwUKC9
	 dGeWy6FkrnYawgRHggpj/bsrGxxZxwkpy1QiFP/a6Zr4/wAdl2kAgzdau/w7K8+yKGKFh
	 Ojq2goxvFqePFihU3ZRYIQg4QQMvZEGx65u+N2GYU49AIhalUPTSGQ+tfnvFRF8PgtUR/
	 RwQJmWc7POG/uhEZS77FOwOAx6CifWiyLNyAnNIEPHb7DFjWcna/CFGhKN3Yx6plNK48J
	 XeW2Kymks2psK6Wl0Xb0coyWvbqa92B3Fz6nCRzNTkCaqMzb34mduruvK6n5UPYzFBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GteJvzfwZU1QlIwdudieahop/4PwmOQc7ZnLV5zdKyo=;
	b=rejmblWQmw8YfNWROY7PlT96Kz46bVnbcglegYnYDbXdVwOe1+dDX1zaUVjQTxDFus+p
	 WKiSQd6ET98c70jkzvv1LaBedio9YiFjPgtmtRtYwf0djVtkmC5pnma6zXO3MEHtHJH6M
	 gBS5he8I+waZHYnTQ69Yiz9PM1Ha57gunZCTgfb1qeIMeajT0cVwbjTal3KVn6eRRvf9A
	 Oh+LH6NV+q4b3DzifCF8wFDXi/kCqN4c5Uic+SWMb/tyFx80t4xUPWgIcRarjdkZzeIUT
	 VHDShy2yBf/YP4XImOybX0TDRMj8JKEtGfBWcf1D/x7KKrVDKha593j0afvQbabWcRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkJWc4Cp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E713606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkJWc4Cp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53851F00936;
	Sat, 12 Dec 2026 06:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058740;
	bh=GteJvzfwZU1QlIwdudieahop/4PwmOQc7ZnLV5zdKyo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GkJWc4CpYlTx3iwCYyxA6gJtoC+9D9jByHAmn/xJHROHPrC3Fv7J/tqCwtCotJ8l/
	 nwO4YbjuEUOH5TIwYqI+xuen0SrwiKnx9spskzUWikEjiBDZI/66oCHpqvsQ3010SH
	 HQGvWXXEWO/nBqzgtVthlAmYA2fK9FZ4ZIZlxQzE2VAvngDtZ6qJnqtjPNttXgTL3S
	 pXnE+hkp9eYOhpj9SvydWc+1XjXmiyXhgkIPhqpIIrQNqP2XhLf0xZcIMwzS1jntq9
	 dNQNHZBYk+vveGE4kcOM0Pe9MslNkdUpC02UDH+OIG2AW+/kXUk1S2+2pjSMuKMRHR
	 cE4JSm3vMPSPQ==
Message-ID: <sashiko-outbox-265145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: interrupt-controller: Add Apple AIC1
 binding and Makefile
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-n94ap-dts-v1-2-e8a88c9bd011@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-e8a88c9bd011@gmail.com>
 <20261211-b4-n94ap-dts-v1-2-e8a88c9bd011@gmail.com>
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
Date: Sat, 12 Dec 2026 06:58:56 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dt-bindings: apple,aic1: unregistered aic vendor prefix and
  generic compatible
- [Medium] dt-bindings: apple,aic1: additionalProperties rejects
  #address-cells from DTS
- [Medium] ARM: dts: apple/Makefile never traversed by Kbuild and lacks
  SPDX header
- [Low] dt-bindings: apple,aic1: unprefixed use-ldrex property describes
  driver logic
- [Low] dt-bindings: apple,aic1: placeholder noreply@localhost in
  maintainers field
- [Low] dt-bindings: subject repeats binding and bundles arch/arm DTS
  Makefile
- [Low] dt-bindings: apple,aic1: PMGR dependency omitted from schema
  properties
--

commit ed7ce7b7db4df6edb949f7dac8c6673ee05c7d5d
Author: Shashwath <shashwath.manjunath@gmail.com>

dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile

This commit adds a Devicetree binding schema for the first-generation
Apple Interrupt Controller (AIC1) and a Makefile under
arch/arm/boot/dts/apple/ to build s5l8940x-iphone4s.dtb.

> dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile

[Severity: Low]
Should this drop the redundant word "binding" from the subject and move
arch/arm/boot/dts/apple/Makefile into the ARM DTS patch?

Per Documentation/devicetree/bindings/submitting-patches.rst, the
dt-bindings: prefix already indicates a binding, Documentation/ changes
belong in their own patch separate from arch/ DTS files, and the binding
patch should precede commit "ARM: dts: apple: Add Apple iPhone 4S (N94AP /
S5L8940X) device tree" in the series.

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple=
,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,a=
ic1.yaml
> new file mode 100644
> index 0000000000000..12bd136f93b53
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.y=
aml

[ ... ]

> +  On aic,1 (P105 lab): per-CPU EVENT is at offset 0x5004 + (cpu << 7);
> +  the shared 0x2004 view stays idle.  EVENT words are type<<16|num with
> +  HW type=3D1.  Do not clock-gate PMGR id 0x4D while AIC must remain liv=
e.

[Severity: Low]
Should the PMGR clock or power-domain dependency mentioned here be
declared under properties?

Because additionalProperties: false forbids undeclared properties, DTS
nodes cannot express this hardware dependency via clocks or power-domains
(compare apple,aic.yaml, which models the PMGR dependency with
power-domains).

> +
> +maintainers:
> +  - Apple S5L Linux port <noreply@localhost>

[Severity: Low]
Should maintainers list a real maintainer name and deliverable email
address instead of noreply@localhost?

Documentation/devicetree/bindings/writing-schema.rst requires valid
maintainer email addresses in DT binding schemas.

> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - const: aic,1
> +      - items:
> +          - const: apple,aic1
> +          - const: aic,1

[Severity: Medium]
Will aic,1 fail make dt_binding_check because "aic" is not a registered
vendor prefix?

Documentation/devicetree/bindings/vendor-prefixes.yaml registers
^apple,.* for Apple Inc., not aic, so both the compatible schema and the
example node using "aic,1" fail dtschema validation.  In addition,
apple,aic1 is a generic versioned compatible without SoC-specific
compatibles (such as apple,s5l8940x-aic), which conflicts with the
existing apple,aic.yaml convention.

[ ... ]

> +  apple,main-cpus:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description: Number of CPU targets wired to the controller.
> +
> +  use-ldrex:
> +    type: boolean
> +    description: Present in Apple ADT; driver may use LDREX/STREX for ma=
sks.

[Severity: Low]
Should use-ldrex carry an apple, vendor prefix and describe hardware
capability rather than driver behavior?

Documentation/devicetree/bindings/writing-bindings.rst requires vendor
prefixes on device-specific properties and forbids describing OS driver
choices.  Additionally, apple,main-cpus duplicates CPU topology already
described by /cpus without bounds constraints, and neither property is
parsed by drivers/irqchip/irq-apple-aic1.c.

[ ... ]

> +additionalProperties: false

[Severity: Medium]
Does additionalProperties: false reject the #address-cells property in
arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts?

The interrupt-controller@f200000 node in s5l8940x-iphone4s.dts sets
#address-cells =3D <0>, which dtschema does not implicitly allow when
additionalProperties is false, causing make dtbs_check to fail.  Either
declare #address-cells: const: 0 in the schema or remove it from the DTS
node.

> diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/M=
akefile
> new file mode 100644
> index 0000000000000..39958e03cc09d
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/Makefile
> @@ -0,0 +1 @@
> +dtb-$(CONFIG_ARCH_APPLE_S5L) +=3D s5l8940x-iphone4s.dtb

[Severity: Medium]
Is this Makefile ever traversed by Kbuild?

arch/arm/boot/dts/Makefile never adds subdir-y +=3D apple, so
s5l8940x-iphone4s.dtb is never built or validated during make dtbs or
make dtbs_check.  Unlike the sibling arch/arm/boot/dts/*/Makefile files,
this file also lacks an SPDX license header.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-n94ap-d=
ts-v1-0-e8a88c9bd011@gmail.com?part=3D2
