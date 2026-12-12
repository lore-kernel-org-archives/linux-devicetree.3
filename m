Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096663;
	b=oJhM+sN1Xaeb6rWruEKp2MxkgQUjH01GNRJalkAJBtZ+cyYdJyzFSum1E5w3lG2aKHey
	 0uFrml+QT2my/Me4X75L4dBkzxxE2RDxsoEk0XnWnuFdLCfeOvZ4ykEb8Ne0oAVGuGaZ2
	 zfZsXgdXtdIGYYGwpacZj9wiJ3oE1YMyNtlqS7z7GLJOxhtlUFhS1DhN+R1fYGe/irqWG
	 jw/q7QR/REso0YEaNYwnuJV5O5XHWM+2dmFWK2xDI4FinC0l60PefDeovwDvi0un51mvy
	 bc75OoUtOJGmiEzNAkmSmBJ5RVvrmtjbkJOCB3R6qA58luvmO8UybSpfHhk1pQWQvGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CNOX255tmuBOyq2DsSt3m4Tny3GIDarnqqKIQPGyAYw=;
	b=kg3ctxw2MU8hQAmsrUmwjp3sfRbpjyMPIpXwyAHBXUH2qf2C5OnCXF5iqlFdp94EMDZg
	 MiNL+VHS2GvrWtk99lD7GaT5C3cB8q/M0hWLWIhnNbupaNPD6/Uocr89lXzrmNpb7fXpD
	 fTBpArTHLgwq5kMbho0hZqWHlDFbZROOJBJYWLOqPrONSk6ibMHFgPp9nWYEgLEhB2+j7
	 YsVA3W3AtXpkOK+SD15L1ssE0sk4XA3MtGaTP66+/MJccHLogrKvGt47ruwOa0Y+Onap/
	 4m273W9TdVJPSwWXdd38485r87Fal71ZZZ/igASEZOAhpzC9PKd9I8u+IJwIWknVABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2UjLUeq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0315606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2UjLUeq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860C11F00936;
	Sat, 12 Dec 2026 17:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096662;
	bh=CNOX255tmuBOyq2DsSt3m4Tny3GIDarnqqKIQPGyAYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b2UjLUeqeOoUFegW2oMgUeV/cCLcJBXn5Y2TqqKyW+PRwKKBc9XczBAfA7WWeJaS7
	 V0KP0noxt4WkFY5Wx03dP7o7w22UhnZbipypQG6OrmSVkB7813wlU/4gxh5pfnT1JS
	 HgsY0Ggn0wWP8UJjagge75QTIcRCWHDbKqkoxrhLsIPcFQie05wqtCE9fZRjhMmDde
	 4oJqcNICWX78RgBfmCl2NId9lbdOPPEpORB4i7ua7lHgN5i/p1NVMccoXh/jSckZLP
	 JcYLYMWtrMF3wlUmAmzgUqXpla4cmOln0QN5Qntj8dc8C2l7FMnNPV9p7m2R1WDWXV
	 lYsjgLBqoMhUA==
Message-ID: <sashiko-outbox-265838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: interrupt-controller: Add Apple AIC1
 binding and Makefile
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-n94ap-dts-v1-2-0d0516171be4@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
 <20261212-b4-n94ap-dts-v1-2-0d0516171be4@gmail.com>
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
Date: Sat, 12 Dec 2026 17:31:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ARM: dts: apple/Makefile unwired in Kbuild and missing SPDX
  header
- [Low] dt-bindings: subject repeats binding and mixes arch/arm DTS
  Makefile
- [Low] dt-bindings: apple,aic1 lacks SoC compatible and overlaps
  apple,aic
- [Low] dt-bindings: apple,aic1: unused apple,main-cpus and missing PMGR
  clock/PD
--

commit 1369123c99797a4ce3aacfd327dc25eb34828eb8
Author: Shashwath <shashwath.manjunath@gmail.com>

dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile

This commit adds a Devicetree binding schema for the first-generation Apple
Interrupt Controller and a Makefile for building the iPhone 4S DTB.

> dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile

[Severity: Low]
Should this drop the redundant word "binding" from the subject and move
arch/arm/boot/dts/apple/Makefile into the ARM DTS patch?

Per Documentation/devicetree/bindings/submitting-patches.rst, the
dt-bindings: prefix already denotes a binding, and schemas should be
separate from architecture files and precede DTS consumers like commit
"ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree".

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple=
,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,a=
ic1.yaml
> new file mode 100644
> index 0000000000000..12bd136f93b53
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.y=
aml

[ ... ]

> +properties:
> +  compatible:
> +    oneOf:
> +      - const: aic,1
> +      - items:
> +          - const: apple,aic1
> +          - const: aic,1

[Severity: Low]
Does this binding need SoC-specific compatibles, or should it extend the
existing apple,aic.yaml instead?

"aic" is not a registered vendor prefix in vendor-prefixes.yaml, which
breaks dt_binding_check until later commits "dt-bindings:
interrupt-controller: Fix apple,aic1 schema and compatible" and "ARM: dts:
apple: Fix PMD alignment, chosen framebuffer, and aic1 example" drop it.

Even then, the schema allows only the generic versioned "apple,aic1"
instead of SoC-specific compatibles (such as "apple,s5l8940x-aic") per
writing-bindings.rst.  apple,aic.yaml already covers the first-generation
AIC family with a 3-cell specifier, so a 1-cell apple,aic1.yaml splits it.

[ ... ]

> +  apple,main-cpus:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description: Number of CPU targets wired to the controller.

[ ... ]

> +additionalProperties: false

[Severity: Low]
Is apple,main-cpus needed here, and should the schema model the PMGR gate
dependency with clocks or power-domains?

apple,main-cpus is an unconstrained uint32 that duplicates the standard
/cpus topology and is never read by drivers/irqchip/irq-apple-aic1.c.

The description also notes that PMGR id 0x4D must stay ungated while AIC
is live (still noted in the driver after commit "dt-bindings:
interrupt-controller: Fix apple,aic1 schema and compatible" drops it here).
Omitting clocks and power-domains under additionalProperties: false rejects
DTS nodes declaring that PMGR dependency, unlike apple,aic.yaml.

[ ... ]

> diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/M=
akefile
> new file mode 100644
> index 0000000000000..39958e03cc09d
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/Makefile
> @@ -0,0 +1 @@
> +dtb-$(CONFIG_ARCH_APPLE_S5L) +=3D s5l8940x-iphone4s.dtb

[Severity: Medium]
Is arch/arm/boot/dts/apple/Makefile ever reached by Kbuild?

arch/arm/boot/dts/Makefile does not add subdir-y +=3D apple anywhere in the
series, so scripts/Makefile.dtbs never descends into this directory and
s5l8940x-iphone4s.dtb is never built by make dtbs, checked by make
dtbs_check, or installed by make dtbs_install.

CONFIG_ARCH_APPLE_S5L is also not yet defined in Kconfig at this commit,
and the new Makefile is missing an SPDX-License-Identifier header.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-n94ap-d=
ts-v1-0-0d0516171be4@gmail.com?part=3D2
