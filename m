Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058262;
	b=zxaVMRhMO4qI8XJBCgi23TA2IRZVL//Wty25Ax8SjKcoOXGaDvO9siKnMxT13CagN/dH
	 DVSpc+AwVnncFj80Z21xLC7QJ9bH0C0loK6N4jGRzV4gt1abyKtrz+QyHimA6Gfsx6I8Y
	 1CxIbwGSAMiwg9xTye+C5LG+Ujv68v4lTCl2M761EBE3TleGhwya1qIMTn4OLBpxdQhHU
	 ajROA9OxxqtrLajAQWdDuB/dmraOtclJ6pQJZ/gpWtZD1e7LbCFFIcid3C0UTKP9IbTpv
	 WUIhT4XT5oh87HtKhj+6/0nIKvsyO69fJ/z33VPSm10H14dgt4Mw2p98Vt4ZrhQ+A/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+EdlP4E4TyHUeQsTPLSa2TAL0d5pwS+gczmbF3OgcZA=;
	b=s4gGbua+3fwAmAz8vVyRcBWP3zoqCyK1bs5hqfZ8KBAn5kFAIyDiIJe0wsfPQZA8OdcX
	 36fUlaxmiI9zKNIqJn5Ehp8zCVdrvPZNmufpmKty/pDOtXCUWxBkVRD7enj16hwRsqzSe
	 RQzd4tLff/AnSHtx25eI+oNwWEGBx6yBcN7yrWy5uJ6CU3AjY55uvOCZm9LISW6dVIdad
	 ubL/7ufUrEfL+vTdSHXmQa6XQn5nQgGhre4vawNUganOX23e+Fu4lXqlJmh0FPi3kSOsy
	 XdLpVx6qoYxzWvO6sJsIorRUYdQMWDmdT9Zvs1z+cguzQMB6EnR+LLqo1+9bpw9xhFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBprQ5GR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16C5606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBprQ5GR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379681F00936;
	Sat, 12 Dec 2026 06:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058262;
	bh=+EdlP4E4TyHUeQsTPLSa2TAL0d5pwS+gczmbF3OgcZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBprQ5GRzKeEZnCE3p38LwhEOVVviY5/eGiJi8ZxFg6rt3vgBKYRzGVEwq9jHGBEy
	 Np1kfDjdvk8fP9MsTvwe235HTvTQHoRonXkcc552eUDR2c24kbFW5U9Xl6kwWqpP1i
	 GhPzIwXaYvVM0BHKVFPqSbObW6EVpLuVHNDWqhGpm+1v7xCTx/fPjHxAhSWRCEZHwf
	 445ifBVmf/RlqABeDvJrNLJ5CjnReQlVIJbnGQXrbUxpgSh1lv1V1V9a2WteCdml9w
	 Sikme6E00HxeO3C5sL8bM7zGUBaIoWZyfvhzte9MheFB9MlWpMDA23qWOMbqrcRIIn
	 KL/zI/5CtKFvw==
Message-ID: <sashiko-outbox-265139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] dt-bindings: interrupt-controller: Add Apple AIC1
 binding and Makefile
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-n94ap-dts-v1-2-cba70d523765@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-cba70d523765@gmail.com>
 <20261211-b4-n94ap-dts-v1-2-cba70d523765@gmail.com>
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
Date: Sat, 12 Dec 2026 06:51:01 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ARM: dts: apple Makefile disconnected from Kbuild and uses
  undefined Kconfig
- [Medium] dt-bindings: apple,aic1 uses unregistered vendor prefix aic
  in compatible
- [Medium] dt-bindings: apple,aic1 rejects #address-cells used by
  s5l8940x-iphone4s.dts
- [Low] dt-bindings: apple,aic1 use-ldrex lacks vendor prefix and
  describes driver
- [Low] dt-bindings: apple,aic1 uses placeholder maintainer address
  noreply@localhost
- [Low] dt-bindings: subject repeats binding and mixes DTS Makefile into
  binding commit
- [Low] dt-bindings: apple,aic1 documents PMGR clock gate in prose
  without DT property
--

commit 379c0e2415fac8c6fc4bebd0bca55f9ae18eb3d7
Author: Shashwath <shashwath.manjunath@gmail.com>

dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile

This commit adds a Devicetree binding schema for the first-generation
Apple Interrupt Controller (AIC1) and a Makefile to build the
s5l8940x-iphone4s DTB under arch/arm/boot/dts/apple/.

> dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile

[Severity: Low]
Should "binding" be dropped from the subject line, since the dt-bindings:
prefix already states that this adds a binding?  Also, per
Documentation/devicetree/bindings/submitting-patches.rst, the
arch/arm/boot/dts/apple/Makefile change should be split out into a
separate ARM DTS patch rather than bundled with the binding schema.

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

> +  On aic,1 (P105 lab): per-CPU EVENT is at offset 0x5004 + (cpu << 7);
> +  the shared 0x2004 view stays idle.  EVENT words are type<<16|num with
> +  HW type=3D1.  Do not clock-gate PMGR id 0x4D while AIC must remain liv=
e.

[Severity: Low]
Should this PMGR clock-gate dependency be modeled as a clocks or
power-domains property in the schema?  With additionalProperties: false
and neither property declared, DTS files cannot describe the hardware
clock or power-domain resource that this description calls out.

> +
> +maintainers:
> +  - Apple S5L Linux port <noreply@localhost>

[Severity: Low]
Can this placeholder address be replaced with a real maintainer name and
email?  noreply@localhost is non-routable and breaks maintainer lookup
tooling such as scripts/get_maintainer.pl.

> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - const: aic,1
> +      - items:
> +          - const: apple,aic1
> +          - const: aic,1

[Severity: Medium]
Will "aic,1" fail make dt_binding_check and make dtbs_check?  "aic" is
not a registered prefix in vendor-prefixes.yaml (Apple uses "apple"), so
dt-doc-validate rejects both this schema and the example node.

The binding also lacks a SoC-specific compatible string such as
apple,s5l8940x-aic, unlike the sibling apple,aic.yaml binding.

[ ... ]

> +  use-ldrex:
> +    type: boolean
> +    description: Present in Apple ADT; driver may use LDREX/STREX for ma=
sks.

[Severity: Low]
Should use-ldrex carry the apple, vendor prefix?  It is not a standard
Devicetree property, and its description refers to driver behavior rather
than the underlying hardware characteristic.

[ ... ]

> +additionalProperties: false

[Severity: Medium]
Does additionalProperties: false cause make dtbs_check to fail on
arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts?  The aic node there sets
#address-cells =3D <0>, which is rejected unless #address-cells is declared
under properties: or removed from the DTS node.

> diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/M=
akefile
> new file mode 100644
> index 0000000000000..39958e03cc09d
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/Makefile
> @@ -0,0 +1 @@
> +dtb-$(CONFIG_ARCH_APPLE_S5L) +=3D s5l8940x-iphone4s.dtb

[Severity: Medium]
Can s5l8940x-iphone4s.dtb ever be built with this Makefile as written?
arch/arm/boot/dts/Makefile does not include subdir-y +=3D apple, so Kbuild
never descends into this directory even when CONFIG_OF_ALL_DTBS=3Dy.

CONFIG_ARCH_APPLE_S5L is also not defined in any Kconfig file, so
dtb-$(CONFIG_ARCH_APPLE_S5L) expands to dtb- and skips the DTB during
standard make dtbs builds.  Finally, this file omits the
# SPDX-License-Identifier: GPL-2.0 header used by sibling DTS Makefiles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-n94ap-d=
ts-v1-0-cba70d523765@gmail.com?part=3D2
