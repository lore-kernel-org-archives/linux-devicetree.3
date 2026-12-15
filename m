Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360999;
	b=X2KNwQw37xB0MaOeohx8jm6oc/8W5+ba1BI3R3YqU9EdTz+k8DveEyUYB0CzXDDA3MNq
	 dMZ5ViMdwGqGuZA1qdGrJKVd4GN3VkyybIMD9d1R6qAKS6edmJZvpkc7BieXWQ32tUSX7
	 ws8Pvg9YXgGdzU/cnlr1uJCpqBTRSV8GZtGwta8WOw22Kzp5YPnfQfQt/elqxESyxB0iq
	 RhFVmQDDSVBQhrmohIV1CPFurBf9I1KE/QOUP7+01WVBclAqPy4aAows+TwBJhyX3otLm
	 dafWw4GjPUz2gL0XcFSEs/kLgpZgAgmEiL2JucmKECpc5pzyfouDVggFsU9SyAhVGmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5+HktItFYLjoLXrsCFtRHZsZB7FOHZ4V+5+0J0hOn30=;
	b=esOQ3f8JuQvYmh30b6Nz+bTrHvzDbQciyhL89kMYA9Kajq7rKbaBSLXZ6uXpuz5c7fR9
	 1v672LYscNRrqBEKwrTGjpPSFwd5UUWoUnkohjGPf9MfhmFNhU9wB90UUKBoqbCPMpVXz
	 XU1tomsg6kJtKwi9TtuNzAD8rqSUkQMpkyyXdbh4tfcaTytKFWs45ZoA5169oXHW/QBe1
	 x3Z+fWablk1zGrYEFl5qQtLYazsSv/WSmmUamxeXI3miUeRmMlUvYxdb9RmVUXUGuv7YA
	 8k90HfBRFluO6bycxdD8dpVGApJmm/h0L22A/xnWmQGwK8wY3NG+zDJ625Zvi8SfJTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXYcqJrk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B33A606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXYcqJrk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09181F00936;
	Tue, 15 Dec 2026 18:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360999;
	bh=5+HktItFYLjoLXrsCFtRHZsZB7FOHZ4V+5+0J0hOn30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OXYcqJrkiE3kUfrVA4DFl2nQT3XIunhA2iy7O3FlfBWlENCooVUx91rPenmoQV5wc
	 V9RvG5bSqgxp/kSRpB8IeuWdxS54Aiy59o4HkUAqj+AYEN1j1UfW8rYlhIZkaUvQiX
	 WPAJZILdnQIbBxkYqWYg22NVU9UHxJVS4LK3SZKmk3hscGKcN1ejEqVDrx+GshYKVd
	 RDb7sjw6xC+BFfXFpFf0jo9WRZcqHxFm/+lxV3Mw0dHUbaN3qCE771jPjMyV9Hxr5Q
	 dCeDVAGENpjlqGi2Ps01Fc8ucNoHwoqops04OhfYqAkxDDuNSVedakedpvHmcZgSn8
	 1EMSNKr+qbP5Q==
Message-ID: <sashiko-outbox-271290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: phy: Document Renesas
 Multi-Protocol PHY driver for R-Car X5H
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261215184723.332083-2-marek.vasut+renesas@mailbox.org>
References: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
 <20261215184723.332083-2-marek.vasut+renesas@mailbox.org>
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
Date: Tue, 15 Dec 2026 18:56:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: phy: undefined R8A78000 CPG clock macros in
  example
- [Low] dt-bindings: phy: ref-clock arrays allow invalid PHY4/PHY(-1)
  states
- [Low] dt-bindings: phy: renesas,phy-type allows invalid PCIe/USB3
  indices
--

commit 47ed8ec38d078df16e20c4cd728e6008a8465007
Author: Marek Vasut <marek.vasut+renesas@mailbox.org>

dt-bindings: phy: Document Renesas Multi-Protocol PHY driver for R-Car X5H

This commit adds the Device Tree binding schema for the Renesas R-Car
Generation 5 Multi-Protocol PHY found in the R-Car X5H (R8A78000) SoC.

> diff --git a/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpph=
y.yaml b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml
> new file mode 100644
> index 0000000000000..a4927dbf8d121
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml

[ ... ]

> +  renesas,phy-type:
> +    description: PHY multiplexing configuration for each PHY within the =
MP-PHY.
> +    $ref: /schemas/types.yaml#/definitions/uint32-matrix
> +    minItems: 4
> +    maxItems: 4
> +    items:
> +      items:
> +        - description: PHY mode (PCIe, USB, Ethernet)
> +          enum: [2, 4, 7]
> +        - description: PHY mode index (PCIe 0 or 1, USB 0 or 1, Ethernet=
 0..3)
> +          minimum: 0
> +          maximum: 3

[Severity: Low]
Should the second cell of renesas,phy-type be constrained to 0..1 for
PCIe and USB3 modes?  With minimum: 0 and maximum: 3 applied uniformly,
dtbs_check accepts invalid indices 2 and 3 for PCIe (2) and USB3 (4)
even though only two controllers of each exist in hardware.

Using oneOf on the inner items to pair enum [2, 4] with enum [0, 1] and
const 7 with 0..3 would enforce the documented limits.

> +
> +  renesas,external-ref-clock:
> +    description: |
> +      PHY external reference clock select for each PHY within the MP-PHY.
> +      In case PHYn clock input is supplied from external pad, set positi=
on
> +      n to 1. In case PHYn clock input is supplied from repeated PHY(n+1)
> +      clock inside the MP-PHY, set position n to 0.
> +    $ref: /schemas/types.yaml#/definitions/uint32-array
> +    minItems: 4
> +    maxItems: 4
> +    items:
> +      enum: [0, 1]
> +
> +  renesas,output-repeat-ref-clock:
> +    description: |
> +      PHY repeat reference clock select for each PHY within the MP-PHY.
> +      In case PHYn clock input is tied to ground, and PHYn clock should
> +      be supplied from repeated PHY(n+1) clock inside the MP-PHY, then
> +      set position (n+1) to 1 make PHY(n+1) repeat clock toward PHYn
> +      inside the MP-PHY.
> +    $ref: /schemas/types.yaml#/definitions/uint32-array
> +    minItems: 4
> +    maxItems: 4
> +    items:
> +      enum: [0, 1]

[Severity: Low]
Can renesas,external-ref-clock and renesas,output-repeat-ref-clock accept
invalid boundary values and contradictory forwarding states?

With enum [0, 1] on all four positions, external-ref-clock[3] =3D 0 selects
a repeated clock from a non-existent PHY4, and output-repeat-ref-clock[0]
=3D 1 repeats a clock toward a non-existent PHY(-1).

Splitting the single PHY(n+1) to PHYn forwarding link across two offset
arrays also allows schema-valid but contradictory settings, such as
external-ref-clock[n] =3D 0 with output-repeat-ref-clock[n+1] =3D 0, leaving
PHYn unclocked.

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/clock/renesas,r8a78000-cpg.h>
> +    #include <dt-bindings/power/renesas,r8a78000-mdlc.h>
> +    #include <dt-bindings/phy/phy.h>
> +
> +    phy@c9a00000 {
> +        compatible =3D "renesas,r8a78000-mpphy", "renesas,rcar-gen5-mpph=
y";
> +        reg =3D <0xc9a00000 0x100000>;
> +        #phy-cells =3D <2>;
> +
> +        clocks =3D <&cpg R8A78000_CPG_S0D8_HSCN_PCI4>,
> +                 <&cpg R8A78000_CPG_USBSSPCLK_HSCN_PCI4>;

[Severity: Medium]
Does this example break make dt_binding_check?

include/dt-bindings/clock/renesas,r8a78000-cpg.h currently only defines
five clock IDs (0..4), and neither R8A78000_CPG_S0D8_HSCN_PCI4 nor
R8A78000_CPG_USBSSPCLK_HSCN_PCI4 is defined in the tree.  Both remain
unexpanded during preprocessing, causing dtc to fail with a syntax error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184723.3320=
83-1-marek.vasut+renesas@mailbox.org?part=3D1
