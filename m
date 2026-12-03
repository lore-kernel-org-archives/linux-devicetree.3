Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323431;
	b=FrAqQZSq11q5CwXFK20Miwa5AAp9FSX63GWoLNi/5LQY/Ou0qofcG9b4rqv59PMJ/zXY
	 rqzg5c/2I0Seycnvt0JrOByAc42kG7WvjIp6YGhaDQmzOByzvh3d5qVCHHIQKQQVaT9dj
	 biNwfMzCpUZEL4TH/RsjQOlQ+i0KtPNKPcR45XYrBgOZSocwVD+ei+C3RJuES9w05dkr/
	 v6jML9+EDpVj/O6gH513NUKyIqb73lGq9A6fAKHUMtgXO/exvNCw1ie2U6tMw22GCtO3K
	 /8T48rwwPCdSQ3xmQ34O5f3jXak9NrQQNn/zGqQcd5gi/hq3CU2SbA6bNZ5xAZL+6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=16m6LgyW9y1sTydHmVrHODf+36Mwl3zpjDDbbOM3y6o=;
	b=3bTaX8Z3AUATCHdSjO89tdo+LGJlyPBC1u8bq+4+DcTANHb3+e2dhdHVrDyWXD5OtZ+c
	 Xyl9tUKAua2hvQHhCDbrkgY+1JmmADR8AMVdes8GPjeu0L3gYeCzUaq6/Q8w3RXXYtuLF
	 qex0RWaU5hK830i7BHWoUxR5n7r7X74ytRBaUee2qySBhSePEKtvjZ23YlWcAJoP4NkXJ
	 Fd4ASdSkIwUL1escF16pKf+26R0zv9JUzltEuMpPE1fuWFouOhWtrpFAYCNGLem7/L8Hc
	 G3HDDtUSL5MLMRNeAJigMfReDdpz25kExhDQPeMse6Qoc5FTFPMo7+qDNEiR+oxDyLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SToQEdxz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA324606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 18:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SToQEdxz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C78E1F00896;
	Thu,  3 Dec 2026 18:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323431;
	bh=16m6LgyW9y1sTydHmVrHODf+36Mwl3zpjDDbbOM3y6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SToQEdxzRg+v7b15272KTzFAPi+qMnqLt0KJmuCJmKbcbOJmnAOf22hs3oOYubfY8
	 gDA1crzaQUytraMDYci5lw0Kz3I0xatTWzBVV0zNQpnmyNdsXBbmhmlVpaMsIF+LgG
	 OiSVo0bp4Y5L0rxVSipn/y0g9hamsq3srV7+Wkr6T/znnl9ewed+2qgJadgJ7fWMLT
	 cPXlFbEsQPAKMkbFKjvKVa0g2/HI8vYlXOJY373dA/sN6BjcQuQg5DqQQXmzz0zu9s
	 ipDVxSpZwUDXV0LJu2ku7edxA6QtuCqMclNGHXjm54ogSDeIgcpUd6QzKUGjJs9nsz
	 vAdP12lW8BmyQ==
Message-ID: <sashiko-outbox-248412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: interrupt-controller: document
 Microchip PIC64-HPSC/HX NVM intc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charles Perry" <charles.perry@microchip.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-1-a2621f8147bd@microchip.com>
References: <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-0-a2621f8147bd@microchip.com>
 <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-1-a2621f8147bd@microchip.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:43:50 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: interrupt-controller: missing clocks in required
  and example
- [Low] dt-bindings: interrupt-controller: unused nvm_intc label in YAML
  example
--

commit 9e5f8ce0d4261ff7f3496819912818d0d71a85de
Author: Charles Perry <charles.perry@microchip.com>

dt-bindings: interrupt-controller: document Microchip PIC64-HPSC/HX NVM intc

This commit adds a devicetree binding schema for the Microchip PIC64-HPSC
and PIC64-HX NVM interrupt controller.

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/micro=
chip,pic64hpsc-nvm-intc.yaml b/Documentation/devicetree/bindings/interrupt-=
controller/microchip,pic64hpsc-nvm-intc.yaml
> new file mode 100644
> index 0000000000000..ca3e2a6a2491f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/microchip,pi=
c64hpsc-nvm-intc.yaml
> @@ -0,0 +1,62 @@

[ ... ]

> +  clocks:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  interrupt-controller: true
> +
> +  "#interrupt-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-controller
> +  - "#interrupt-cells"

[Severity: Medium]
As reported by Conor Dooley on v1 [1], should clocks also be listed under
required and included in the example node?

This is a new binding for clocked SoC blocks with no legacy devicetrees,
so leaving clocks optional lets DTS nodes omit their input clock without
failing dtbs_check and leaves the property untested by dt_binding_check.
Adding clocks between reg and interrupts in both places fixes both.

[ ... ]

> +        nvm_intc: interrupt-controller@4001c020000 {
> +            compatible =3D "microchip,pic64hpsc-nvm-intc";
> +            reg =3D <0x400 0x1c020000 0x0 0x518>;
> +            interrupts =3D <80 IRQ_TYPE_LEVEL_HIGH>;
> +            interrupt-controller;
> +            #interrupt-cells =3D <1>;
> +        };

[Severity: Low]
Can the nvm_intc label be dropped here?  It is not referenced anywhere in
the example, which writing-schema.rst advises against and strict
scripts/dtc/dt-check-style flags as an unused label.

[1] https://lore.kernel.org/r/20261201-civil-scrap-ac3460e2623c@spud

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-linux-7-4-=
rc4-pic64hpsc-nvm-intc-v2-0-a2621f8147bd@microchip.com?part=3D1
