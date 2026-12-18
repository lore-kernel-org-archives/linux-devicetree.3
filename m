Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631850;
	b=wtBEPRspTCqunAiMcpttLmohrnvDK0+2LfrALYlcG5dH22+HQpdQSaxF3jz9TbFgSkYE
	 g8vHWXB9ww9DB2Y8JaE6viGy70rFTs5aGS7gMPEOeSeH1zndbuH5glwHLlIXa5OIamN4K
	 pNN+jx4lSh3KwdO6MFNGdIHoGHDH47YqTbV/6FIRmwscU31isOwLlmIo638P5zjbG+drv
	 qnGaF4non5sM0ywjZZ5LOw7dfiToRkOx6S14y91x2pLSJGqqzBwILo6HS0k6Exh2KIaXg
	 xGdlmvMMXMDYhp7lUpHaM79C14IKTvBaNQxnV5b2yuQwuu0PcNqbY/gVdQgyXAI8zzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=56aLbLZuXHuTbkRHxce3AHT6xtm1exWSdQwMizrUMcE=;
	b=Bo55QsmrK5adyK8OnsYfLB5jiZDzhjeXE4dXne3+DyJHUh4OpUJm9eGkPuxaK9Ewy0zh
	 pP0BnJB/ZVcNvoTxz6FBbQiPl3/HMMX1l9FHq/fKPOdgzdKQRSeHNSbUKuc8i1v/wqMFZ
	 gZtRwuPt/3JRc0E8xdX3pjf9UatZH/vF49a/hC/Lu0pXg5zgeeGRWdMuiyGOAlIUzVkTV
	 eUuF058Dd7h+5jDmxv9fyKHsRsWgIRYmXinWrdW2pHVAX5l4Sw4zJyGdhgW/bWH86ZKYX
	 Ui/GIZVcRtAl50sFTv95xcIVyCTSsxmgn1gzfmhdRK8gj9RMFZRkAiRx0cG463/Wpsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IE0StVna;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EC3606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IE0StVna
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA56E1F000D9;
	Fri, 18 Dec 2026 22:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631850;
	bh=56aLbLZuXHuTbkRHxce3AHT6xtm1exWSdQwMizrUMcE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IE0StVnaa++aaAAmqF28DZAmbjR4ONtnuEfuayQ4xgtmguOJQD0kVyNVkhsntGdPH
	 na4oWPfFay+4sYA4RWoHmo2OBdx3iBbvJjJehT7FMIr+lttl6avgL+TjHVi2R2AcWY
	 Xuuq/RZUzQAhPnQx7fDpC+6Z2eZQmDdf8CBh2ljsiWlKf2UfYm0Q32wWIrfJZWySmg
	 C/6/LjJK5K5uXU+nilcA1g6tVb75O716Dg5qLaTTbTaI3vl67fMB8gEaT716VXMMM4
	 PSikU8fO4Fp9Wa2iiitB27F244fiMmfTXnruo+WvtMf7aVdXhcqMtNeoQDtoU5JaAQ
	 E3xrM1Icduf1w==
Message-ID: <sashiko-outbox-278723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] dt-bindings: phy: Document Renesas
 Multi-Protocol PHY driver for R-Car X5H
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218220333.547237-2-marek.vasut+renesas@mailbox.org>
References: <20261218220333.547237-1-marek.vasut+renesas@mailbox.org>
 <20261218220333.547237-2-marek.vasut+renesas@mailbox.org>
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
Date: Fri, 18 Dec 2026 22:10:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: phy: undefined R8A78000 CPG clock macros in
  example
- [Low] dt-bindings: phy: redundant ref-clock arrays allow invalid
  boundary states
- [Low] dt-bindings: phy: renesas,phy-type allows invalid PCIe/USB3
  controller indices
--

commit c9444d5fda0e42e1464c5ddf9ec3ddc5047ae7fa
Author: Marek Vasut <marek.vasut+renesas@mailbox.org>

dt-bindings: phy: Document Renesas Multi-Protocol PHY driver for R-Car X5H

This commit adds the Device Tree binding schema for the Renesas R-Car
Generation 5 (R-Car X5H / R8A78000) Multi-Protocol PHY.

> diff --git a/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpph=
y.yaml b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml
> new file mode 100644
> index 0000000000000..ad4a930b98420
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
> +        - description: PHY mode (PCIe, USB3, Ethernet)
> +          enum: [2, 4, 7]
> +        - description: PHY mode index (PCIe 0 or 1, USB3 0 or 1, Etherne=
t 0..3)
> +          minimum: 0
> +          maximum: 3

[Severity: Low]
Should renesas,phy-type constrain the mode index based on the PHY mode?

As written, indices 2 and 3 pass dtbs_check for PCIe (2) and USB3 (4)
even though only indices 0 and 1 exist in hardware.  A oneOf on the
inner items pairing enum [2, 4] with enum [0, 1] and const 7 with
minimum 0 and maximum 3 would enforce the documented hardware limits.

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
Do these two arrays allow impossible boundary states and contradictory
clock-forwarding configurations?

Because both properties are unconstrained 4-element [0, 1] arrays,
renesas,external-ref-clock allows 0 at index 3 (selecting a repeated
clock from nonexistent PHY4) and renesas,output-repeat-ref-clock allows
1 at index 0 (repeating toward nonexistent PHY(-1)).

Encoding the same PHY(n+1)-to-PHYn link in two arrays also lets
contradictory pairs pass dtbs_check, such as external-ref-clock[n] =3D 0
with output-repeat-ref-clock[n+1] =3D 0.  Collapsing this into one
non-redundant property, or constraining the bounds, would prevent that.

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
Does this example break make dt_binding_check due to undefined clock
macros?

include/dt-bindings/clock/renesas,r8a78000-cpg.h only defines five
clock IDs (R8A78000_CPG_SGASYNCD4_PERW_BUS through
R8A78000_CPG_MSOCK_PERW_BUS), and neither R8A78000_CPG_S0D8_HSCN_PCI4
nor R8A78000_CPG_USBSSPCLK_HSCN_PCI4 is defined anywhere in include/.

When cpp leaves both identifiers unexpanded inside the clocks cell
list, dtc fails with a syntax error.  Either the CPG header definitions
need to precede this commit or the example needs defined macros or raw
numeric clock IDs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218220333.5472=
37-1-marek.vasut+renesas@mailbox.org?part=3D1
