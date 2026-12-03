Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290522;
	b=0gsePOD+zRpmfYje/GHhUiPHuF8DvaMrVouahwci/h4lTLUKCR9+Opm2Zgb2OdxlGIhx
	 UtLCREmYEcadPj6H3rsVc3nht31pjiN8g7hvh8ngIFY74prMlT5ThbSCpSH+H+WvR6MM5
	 8GXC/YrIg/FrWL1FTlkSSsSEasUA3S4JFq1ntrY4cIMM8HbJB8IDKJn1aGI7FZPdfn0uy
	 mTvi3varuCCkUeRtAEWcLgVqvi7UOVTl+B89hEXIH0yPfiDkAAW08XlF80ppxAcUdMqo8
	 xx4GyxpYNEiL9EN/V+pOYA3JYA97tmfUEebmE2hD5a8gqB7y5CzL8owTvMfBZBbQdiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ffn7VF6idNXq2fmYeHr83DzwAfU2c/feQCBWOW3UNf4=;
	b=XkgJmLCx15HfMVlmznxL0+Rg7BSnK/DnIx4VFKk/VWz8zeNQdE5r4WJYFpEHTh2zhFBx
	 y2em4xLcPgSNW8flLKS5QTRLws+oUDzuu7vCbopt3dVUVRcl+NJ5mQsas/04uOFjSQybQ
	 JAnf8qhG7Sfzyg1ZwvR1W9oDt8Evv7jXrCWNYPR/9NW5xG82K2+cRRSkntPbG/RXOhJCu
	 qQ7QawJlxnhpLaL2pW+5U8Cp/7/WegkpWV67ZKJK3fkfIw/arxpbP/U7wWw11kHeFpgsj
	 RUg21RNhiKdpkAWlMIPFarPbiTz451lFyKcmig5FW6G8NDp/huXqned00wEJcecFDKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUs2kf9Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CBB606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUs2kf9Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 448771F00896;
	Thu,  3 Dec 2026 09:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290522;
	bh=Ffn7VF6idNXq2fmYeHr83DzwAfU2c/feQCBWOW3UNf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AUs2kf9Zh/5JDcTcpDxKYPjU7NU4tho7z8P7m0a7dWJpIefXRdnfiRfKnHTWm2ZCK
	 WNjChRj7x2bAryo57MV6lJQZclUNOF5asBMI6zpQ+wRezikNW64Av4tVzgyvagnytI
	 sEIV/4GWCLSWdav8kVtQwKT6aEaloyFk3VDrCBxk2qmZ9F0CXJlXgOKSnRtL+WAob+
	 16C8Al9hZwQhwASWRJ19bshOPjr5R/wLIXQEs9ohRTTas8B9gi1tYMl9T2O0nWTuGO
	 od2p9trL6ZeZYqyTnLnozdIArMUjr7LYj73qhOjxhqF7PWxKD9PC72IaUTGnWfJmoJ
	 Kh/mK6rfsoQQw==
Message-ID: <sashiko-outbox-247472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 07/15] dt-bindings: net: dsa:
 renesas,rzn1-a5psw: Add RZ/T2H and RZ/N2H ETHSW support
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261202093357.15693-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261202093357.15693-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:35:21 +0000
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
- [Low] dt-bindings: net: dsa: rzn1-a5psw: split ETHSW into separate
  schema
- [Low] dt-bindings: net: dsa: rzn1-a5psw: non-canonical schema property
  order
--

commit 7a89814723a14f9ae8b771d6d70bc9f933975c7c
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

dt-bindings: net: dsa: renesas,rzn1-a5psw: Add RZ/T2H and RZ/N2H ETHSW supp=
ort

This commit extends the Renesas A5PSW DSA binding schema to cover the
ETHSW variant on RZ/T2H and RZ/N2H SoCs, adding its compatible strings
and per-variant constraints for interrupts, clocks, resets, and ports.

> diff --git a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw=
.yaml b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
> index 30f25b06d62c4..c087291361760 100644
> --- a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
> +++ b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml

[ ... ]

> @@ -86,6 +158,46 @@ required:
>    - clock-names
>    - power-domains
>    - ethernet-ports
> +  - interrupts
> +  - interrupt-names

[Severity: Low]
This isn't a bug, but the property order across the schema does not follow
the standard DT binding sequence (compatible, reg, clocks, clock-names,
interrupts, interrupt-names, power-domains). In required, interrupts and
interrupt-names are placed after power-domains and ethernet-ports instead
of right after clock-names, and both the top-level properties block and
the if/then/else blocks below list interrupts and interrupt-names before
clocks and clock-names.

> +
> +allOf:
> +  - $ref: dsa.yaml#/$defs/ethernet-ports
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: renesas,r9a09g077-ethsw
> +    then:
> +      properties:
> +        interrupts:
> +          minItems: 24
> +        interrupt-names:
> +          minItems: 24
> +        clocks:
> +          minItems: 3
> +        clock-names:
> +          minItems: 3
> +        ethernet-ports:
> +          patternProperties:
> +            "^(ethernet-)?port@":
> +              properties:
> +                reg:
> +                  maximum: 3
> +      required:
> +        - resets
> +    else:
> +      properties:
> +        interrupts:
> +          maxItems: 5
> +        interrupt-names:
> +          maxItems: 5
> +        clocks:
> +          maxItems: 2
> +        clock-names:
> +          maxItems: 2
> +        resets: false

[Severity: Low]
Should the RZ/T2H and RZ/N2H ETHSW variant be split into its own binding
schema file rather than merged into renesas,rzn1-a5psw.yaml?

ETHSW does not share a fallback compatible with renesas,rzn1-a5psw, and
almost every property in the schema differs between the two variants:
interrupts and interrupt-names have different counts and ordering (24
entries starting with switch then dlr vs 5 entries starting with dlr then
switch), clocks has an extra ts clock, resets is required on ETHSW and
disallowed on A5PSW, and ethernet-ports has a different maximum port count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202093357.1569=
3-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D7
