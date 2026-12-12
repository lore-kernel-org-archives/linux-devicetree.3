Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059139;
	b=4EjgKz1h+/PRDNEbTPcwOWt66dU4CwWKhGXyFFP3adGUT7kz3INBVeC2R0xiRDy2hB/8
	 X3l/2eLz2lz4ykHZNOG8P8nbopYisF7vs5KyZSU/KObkZXTPK2pMw/kMoqPKxANEuzcbi
	 AhH7L7rmmJcSiR9LvLMAK8OOaRhcrFcvnxkZD26OTasEUtSHUQ6oroXSFw8GuZWE7XMxY
	 79HiwhDX4O/Nok6SxGeXz7cIawQj86v8BDdP6nAnhR7SRlFbqDlLAZoQI5WuzYJFHiHgh
	 i3slvAUa6DIfeuVUdI5u9rNUZUFDbaVuJXnAiIWWQ3REuF8g8uxXCXHTCHddq8tAJTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v+8T343cUyOXcprSsWT9uMzPzWJJXLlzdpO4neZ9Kko=;
	b=FX7YQN9uxe2bl2dWbuQ6qK2HFLtSqfDkYQYqrN0pB8zn0zW3uxNpJEqiRI1D0BZt8lcK
	 VnuttbMOA5LxsJwjabMTPRKGZtUeKq3QDu8y0rk/rlrP4FG1BxZm9iFaXX7eH0J06sZpo
	 jZWU/YZm30i0HHaIAcaWyYlSE5vHLyYsTsEjWgR+UxgazTKSBtw7SRFkQ9hWgXj2HPbz/
	 /eK8RLfJVA7FM6hr/RllM1KQTxPENG065R5eubvcFuHbnK7/acMCiN2i2I55QOcGwx8hU
	 PAF/FQLBz5IoTnQ99airLrbPVZyPxZ4nZ/SA+Gm0hl5ZW0oYOWYJDUzkfAhcUbnZJPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXBYlotD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767B4606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXBYlotD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273D51F00936;
	Sat, 12 Dec 2026 07:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797059139;
	bh=v+8T343cUyOXcprSsWT9uMzPzWJJXLlzdpO4neZ9Kko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZXBYlotDPaZZN7Q+43h6fenRbwxci9xtfnSdfa5TIf3k9BTTkCYbJz/a7bkkQgMnu
	 HJ3SrzLE+YtRqU1dB3FqSANAlIWebhX3i8xkxkcVoVcZiBxawTXXEIUVw6w8kWcyhU
	 Sr4jdJPbTfE5EL91Op2exNBd9P0WInQstCa/lYviM36Buine6Z82J0t80uZUOS2Q0i
	 oH2zlXkO4qOu4I458xPk3oaUIhBs6miPjzr+P/pCkBBcbOOAqhew7uLwQt7rkSFzHn
	 hijAoamMiMYiEczyjAmj5+F+raar6d+n2183LsrexPgNVHX59NydGr/46+ahUOGa+4
	 1IAj247KIJE0g==
Message-ID: <sashiko-outbox-265150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] dt-bindings: interrupt-controller: Add Apple AIC1
 binding and Makefile
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-n94ap-dts-v1-2-01c7eb3459b1@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
 <20261211-b4-n94ap-dts-v1-2-01c7eb3459b1@gmail.com>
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
Date: Sat, 12 Dec 2026 07:05:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ARM: dts: apple Makefile is unwired from Kbuild and lacks
  SPDX header
- [Medium] dt-bindings: apple,aic1 uses unregistered aic prefix and
  generic compatible
- [Low] dt-bindings: subject repeats binding and bundles arch/arm DTS
  Makefile
- [Low] dt-bindings: apple,aic1: unused apple,main-cpus and missing PMGR
  clock/PD
--

commit 0b6bd5cfc5d9791aff73780e5c4e7df4b97a6c55
Author: Shashwath <shashwath.manjunath@gmail.com>

dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile

This commit adds a Devicetree binding schema for the first-generation Apple
Interrupt Controller and creates arch/arm/boot/dts/apple/Makefile for the
S5L8940X DTB.

> dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile

[Severity: Low]
Per Documentation/devicetree/bindings/submitting-patches.rst, the
dt-bindings: prefix already implies a binding, so repeating "binding" in the
subject should be avoided.

Changes under Documentation/devicetree/bindings/ should also be submitted as
a separate patch from architecture DTS changes like
arch/arm/boot/dts/apple/Makefile.

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple=
,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,a=
ic1.yaml
> new file mode 100644
> index 0000000000000..12bd136f93b53
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.y=
aml
> @@ -0,0 +1,67 @@

[ ... ]

> +properties:
> +  compatible:
> +    oneOf:
> +      - const: aic,1
> +      - items:
> +          - const: apple,aic1
> +          - const: aic,1

[Severity: Medium]
Does this schema fail make dt_binding_check because "aic" is not a register=
ed
vendor prefix in Documentation/devicetree/bindings/vendor-prefixes.yaml?

Commit "dt-bindings: interrupt-controller: Fix apple,aic1 schema and
compatible" later changes properties.compatible to const: apple,aic1, but t=
he
example node still uses compatible =3D "aic,1", so dt_binding_check continu=
es
to fail.

Only a generic compatible is listed instead of SoC-specific compatibles such
as apple,s5l8940x-aic.  The existing apple,aic.yaml binding already covers
the first-generation Apple AIC register block using SoC-specific
apple,<soc>-aic compatibles with an apple,aic fallback.

[ ... ]

> +  apple,main-cpus:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description: Number of CPU targets wired to the controller.

[ ... ]

> +additionalProperties: false

[Severity: Low]
Is apple,main-cpus needed here?  It is an unconstrained uint32 that
duplicates the standard /cpus topology and is never read by
drivers/irqchip/irq-apple-aic1.c (added in commit "ARM: apple: Add S5L8940X
(A5) SoC and driver support").

Commit "dt-bindings: interrupt-controller: Fix apple,aic1 schema and
compatible" removes use-ldrex but leaves apple,main-cpus in place.

Also, the description notes a PMGR id 0x4D clock/power gate dependency, yet
the schema omits clocks and power-domains while setting
additionalProperties: false.  Unlike apple,aic.yaml and apple,aic2.yaml, DTS
files cannot describe that hardware dependency.

> diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/M=
akefile
> new file mode 100644
> index 0000000000000..39958e03cc09d
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/Makefile
> @@ -0,0 +1 @@
> +dtb-$(CONFIG_ARCH_APPLE_S5L) +=3D s5l8940x-iphone4s.dtb

[Severity: Medium]
Can Kbuild ever reach this Makefile?  arch/arm/boot/dts/Makefile never adds
subdir-y +=3D apple, even by the end of the series, so s5l8940x-iphone4s.dt=
b is
never compiled by make dtbs, validated by make dtbs_check, or installed by
make dtbs_install.

This Makefile is also missing an SPDX-License-Identifier header, unlike the
other arch/arm/boot/dts/*/Makefile files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-n94ap-d=
ts-v1-0-01c7eb3459b1@gmail.com?part=3D2
