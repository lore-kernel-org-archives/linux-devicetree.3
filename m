Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797284;
	b=bCfOr+9ntWPbZuzqAkWZfjVdDreEwl5RgYtNSTv227W2wLQHDTXcj/wEm35HudBkK0+g
	 loOJ+eK/+IXplxAjUHz++4/YLwQ2H9Kw17JxiQDj+rCGgqx3Qz4OpVy71nq6E8ZbASb6Z
	 cMe4M00v1SWtfnT/HPV709G7hoKLg5F4meJej6aiR+j8KR8DJJyZbJBMf8R3ErSZgBjGe
	 fDyByr5wu7kYFA6j8FSTzp7Vn9pIE5TRc7OBcXsxBlItagr47BiMc6zKD38ElGRH5SySx
	 bKzGnw0r7JOQIO1Ih/SxhxN0xGvul+zrb0Jf+Az7m1HAYygT4D84idFGd6J2LQ0V+2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kqq9xYt2S/8UG6CEbitAavLdRU2WLtq9hyRnnxXUYQ4=;
	b=D5mhNEkqluyrFThHqZBebJOy8kGhJhSPqHpZBtzCOXLNBUAtFVSXboMeKWgmF+0YcfMl
	 /l9vxZgY5sRfVaWeXGO1h5f+UasTweeycwoIDuWfia4rVfj5BIbYNfmfBhCOKiMERP9AU
	 +i2XAmkADUafdB9TlHGl7AB4M+xuOe8OqFN3bbiJ/YTOMg1oOgzeC+n5u4xBfUI9o7E0s
	 EqtRYm4b+jzjx+/OJ6k3aVa4he8NcL+KLGYFQOXncn4aIA/4+YsS7PaMPGLD1bEABoBxZ
	 S338lJ3uegR97dZ7xYIedJDymfzOHoWHKk+Hi4fKtPG9duOW7gg6QAtSg6H4E4KUQKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmynyYr7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99940606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmynyYr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21D9F1F0092B;
	Wed,  9 Dec 2026 06:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797284;
	bh=Kqq9xYt2S/8UG6CEbitAavLdRU2WLtq9hyRnnxXUYQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TmynyYr7aNJtfPqq7+8Ks/Dr5sMyWSvvscQjcqlwPcLhq3dQ8pGoKO/8ELE2cwqKp
	 HZEkoDvEo43NbOqFCDSjWrabKYgzgYZRU5cAMub9SJit+lJN8dD/EqpSNsuL5TTBgp
	 X/68RJ4047xOq0Fw++4ycyAAFEZzLV2Swd3/0sIbs6iNlaXQn47dDudS+/9X4lBwBF
	 qq+s2Gv6T/QohNKJjTk0KagbxmAtmBZYdR4l5MWdV83lZrAlYfYzOlbkggZFKxuYdh
	 zYi1BrtIP9gjVF3WufU9+NL2yZqXuDhcBjlGYt1er+dWX8HSE2i6+qZ/mV00uRg8XX
	 O3OI1sAS32qcw==
Message-ID: <sashiko-outbox-258107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/5] dt-bindings: timer: Add SpacemiT K1 timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-spacemit-soc-timer-v6-1-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
 <20261209-spacemit-soc-timer-v6-1-88c540359468@linux.spacemit.com>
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
Date: Wed, 09 Dec 2026 06:21:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: timer: spacemit,counter encodes policy and omits
  two interrupts
- [Low] dt-bindings: timer: spacemit,counter ordered before standard
  properties
--

commit c47eb93b38ed38e28cd07b98dfd99512680d204e
Author: Troy Mitchell <troy.mitchell@linux.spacemit.com>

dt-bindings: timer: Add SpacemiT K1 timer

This commit adds the Devicetree binding schema for the SpacemiT K1 and K3
timer block, describing its register range, clocks, counter selection
property, interrupt, and reset.

> diff --git a/Documentation/devicetree/bindings/timer/spacemit,k1-timer.ya=
ml b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
> new file mode 100644
> index 0000000000000..9ff4768e93bd8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
> @@ -0,0 +1,78 @@

[ ... ]

> +  spacemit,counter:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    enum: [0, 1, 2]
> +    description:
> +      Counter used by this node. The block contains three identical coun=
ters;
> +      each counter has its own interrupt output, and the three match
> +      comparators of a counter share that output.
> +
> +  interrupts:
> +    maxItems: 1
> +    description: Interrupt output of the counter selected by spacemit,co=
unter.

[Severity: Medium]
As reported by Krzysztof Kozlowski on v5 [1], does spacemit,counter encode
driver selection policy rather than describing the hardware?

All three counters share one register range, clocks, and a single block-lev=
el
reset (RESET_TIMERS1), so separate DT nodes cannot own the other counters.
Capping interrupts at maxItems: 1 omits two hardware interrupts from the DT
ABI, preventing an OS from using multiple counters without breaking DTBs.

Unless hardware physically wires only one interrupt line, spacemit,counter
should be dropped and all three counter interrupts listed in interrupts,
leaving counter selection to the driver.

> +
> +  resets:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - spacemit,counter
> +  - interrupts
> +  - resets

[ ... ]

> +        clock-names =3D "func", "bus";
> +        spacemit,counter =3D <0>;
> +        interrupts =3D <23>;
> +        resets =3D <&syscon_apbc RESET_TIMERS1>;

[Severity: Low]
If a vendor-specific property is kept, should spacemit,counter be moved
after interrupts and resets in properties, required, and the example node?

DT schema conventions (dts-coding-style.rst and writing-schema.rst) place
standard properties without vendor prefixes before vendor-specific ones.

[1] https://lore.kernel.org/r/20261207-excellent-lovely-rook-dad16c@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-spacemit-s=
oc-timer-v6-0-88c540359468@linux.spacemit.com?part=3D1
