Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162179;
	b=O7rP9VxSB44+yMjtaKuhhqSt6hd0P23UEfV73SAMVJMpFQ1CGM5GcGkoewipLiV20Mc9
	 m+AJOijJtvsuRCZrJP8/hHtp49MeWXYCVsKRYlFlUf65XkuBnNFaAlZaKUm3fPrmExnLN
	 t4VvvIddXagQ8/JtjoYLYI5L7eEu5UART8Gj/Ef/ixnfBDhZgq5SRfXjWxKY1gM+XCslK
	 5fa702uXK+YL3yqxOzKaxWxcIieZwawbLSY4Nrm2SkUsT8E/R20tUB+GQX7u+zDFy3gOP
	 XG6UPfLLKcnGqmiIzzTGFrUucKXjicF2wWjJm1DQ/Rt4u687exSgRShZV+T46kLXbcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7F+cpiASinSexQNw7D3aaKHHWS+OX6VacarXPRo5pPc=;
	b=BJbRVVD0DfHf+G/asCyOFCcarDI46W4czgHZYn4z14521QLp+ThclPO4cChTfqYgn8wn
	 Bb2VcuuSPw3OzctVA9TQsk9OcAvnLQl3N7wl/jMv8S5gDm2aESayXNt9Xkk4f7buWOpPk
	 jzbisskB6qxqWEvhGyFtvagrLblocMXJOp1a8+/rNOs+bjcf0Ci5B7CcDuxHHDjSn4vUJ
	 fkuLWykIaeW+33SXWbLq19EMD9yIPPHh91mZUYgWZ4+pgUFSvsbZj2I7uWpwp5mUn616k
	 cB4mSg7gts1R8BJvSvq6iSx6xurU1ZkfgYAWl01p8W14DyawRO0GTrLbxBZxJj1WKww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfjS9cmJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45640606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfjS9cmJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8371F00936;
	Sun, 13 Dec 2026 11:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162178;
	bh=7F+cpiASinSexQNw7D3aaKHHWS+OX6VacarXPRo5pPc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HfjS9cmJzzNxWLMRXr/zTTb8vxkCHgwPq71m35KBMfYr4a79Ei0Zbr1Obo2YILbBR
	 exk0XikrDha+OwIgNqiDfPrAQcUReBG5vcDU4Ob0UsbllFtofBW34aDCbxdZE4AgUz
	 ikjMVm7PKiL1rQjaui+Tyfmacb+aRmoGWG/LF89RH05Ihe3NWrnZw0++X6IMdIGJ0A
	 4hP8i8nK+fZjvAOWCRsgzUX7X6KuhEgaWstdPS6zMkgnnGBlTqjoIShjo4leMVCP+h
	 Jj4GLkUTevGuyzc97RUh5VKJ5rWJav8HDHERtaioMe3mjQZwVUrv9GXCVbmLqbjjwi
	 4n6h6p2xktFXQ==
Message-ID: <sashiko-outbox-266733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 05/25] dt-bindings: bus: brcm,bus-axi: Add BCM47622
 WLAN subsystem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-6-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-6-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:42:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: bus: gic1 example node omits required reg and
  uses wrong GIC
- [Low] dt-bindings: bus: misordered power-domains in conditional
  required list
- [Low] dt-bindings: bus: unrelated pmb power-controller node in binding
  example
--

commit 86832ea9c4b5ce05f09d03a80077e06932be534b
Author: Wadim Mueller <wafgo01@gmail.com>

dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem

This commit adds the brcm,bcm47622-wlan-axi compatible to the
brcm,bus-axi DT binding along with its power-domains property,
conditional requirements, and an example node.

> diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Do=
cumentation/devicetree/bindings/bus/brcm,bus-axi.yaml
> index 14a59b4828b6c..6aea7898e817e 100644
> --- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
> +++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml

[ ... ]

> @@ -57,6 +62,30 @@ required:
>    - "#address-cells"
>    - "#size-cells"
> =20
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: brcm,bcm47622-wlan-axi
> +    then:
> +      description:
> +        WLAN subsystem inside the BCM47622 SoC. The enumeration ROM uses
> +        addresses of the internal bus. The first entry of ranges maps
> +        them into the CPU address space.
> +      properties:
> +        ranges:
> +          maxItems: 1
> +      required:
> +        - ranges
> +        - power-domains
> +        - "#interrupt-cells"
> +        - interrupt-map
> +        - interrupt-map-mask

[Severity: Low]
Should power-domains be placed after interrupt-map-mask here to match
the top-level properties section and canonical DT property ordering?

Documentation/devicetree/bindings/writing-schema.rst asks for properties
and required lists to follow the same order, and both top-level
properties and the new axi@85000000 example place power-domains after
the interrupt-map properties.

[ ... ]

> @@ -100,3 +129,33 @@ examples:
>              #gpio-cells =3D <2>;
>          };
>      };
> +
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +    #include <dt-bindings/soc/bcm-pmb.h>
> +
> +    gic1: interrupt-controller {
> +        compatible =3D "arm,cortex-a9-gic";
> +        #interrupt-cells =3D <3>;
> +        #address-cells =3D <0>;
> +        interrupt-controller;
> +    };

[Severity: Medium]
Does this gic1 node cause a full make dt_binding_check run to fail?

Because compatible =3D "arm,cortex-a9-gic" matches arm,gic.yaml, which
requires a reg property, dt-validate rejects this example node when
validating against all schemas.  Also, BCM47622 uses arm,cortex-a7-gic
in arch/arm/boot/dts/broadcom/bcm47622.dtsi rather than cortex-a9-gic.

Per writing-schema.rst, examples should not include unrelated provider
nodes because phandles do not need to be resolvable.  Dropping gic1 (or
omitting compatible if kept as a stub for dtc) would avoid the failure.

> +
> +    pmb: power-controller@80320100 {
> +        compatible =3D "brcm,bcm47622-pmb";
> +        reg =3D <0x80320100 0x20>;
> +        #power-domain-cells =3D <1>;
> +    };

[Severity: Low]
Can this pmb node also be dropped from the example?

It is an unrelated provider node documented by brcm,bcm-pmb.yaml, and
writing-schema.rst asks for examples to implement only the binding being
documented rather than defining nodes solely to resolve phandles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D5
