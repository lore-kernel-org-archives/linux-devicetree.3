Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708469;
	b=ggUVZvgQ3AbUAu6GfkYpGLiimTE0mPq+oHXDTiGQwzsXnGq/+A7zNVf7isS18J1TzEt8
	 BJIBQwp8VN52o56YkWIqS2u+itDBNh2ufi2xujvnm3vZ/BNIqUOOEN9qgU/4bgbaW1LPL
	 HM97QvE+TKIQCVeJguvwB8FYlIqFjzQ/htd5Q9+FcsXz8WyvZIZ+UDA7NIw1K6vxunwDT
	 RuDuOR7LLwViSEbGRkGbUlNrzd/PAnid+r/pdlko82EjnNVTFCX+hzUNnZ0yxA7Y4EATI
	 rbofj75u/6tsp+u2NFnHpnuqADRFuIDnxApiEoQ0p4ZRXyagzVb/F87nteWtu4FQuGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OmmkRDsTl5V6G/Q5rgMDeCJHapIzcaThN61hwhZ5frs=;
	b=L42o/Jq7gMHFKPTtO2P5zTjNButoE8dEp/0lm/YHHV+buV4M5sa+CWaDOwvoSS+9KLeY
	 L6is1MBLZ+hhQAPDjQInXaCtR3J5mV8CI/Y0UnJHLd/zUpovnmZkPl9YnZ/QQFQmP25+h
	 eTty0yPdFAT7l7Nh+fwX4/a9WuQadHX0aYfRtUspPzgk5+JmYLRCJ33l2OPaxvYtSOGYl
	 L/xmuI0RV0qe81yoBlPm3Tfa0cuZK+Kjro9LGdIPxKFXpfj6vt6Zgk0TReIFapMpzo7Zj
	 n/T1Nh71rYmen95hyX9FS/ggEAcx375nRri9Rbr/XqhtgqgtEw66YA7EKnR2GY0OxqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l6py/SgX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E409606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 19:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6py/SgX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9C881F000D9;
	Sat, 19 Dec 2026 19:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708469;
	bh=OmmkRDsTl5V6G/Q5rgMDeCJHapIzcaThN61hwhZ5frs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l6py/SgXOIgwP2AvOKDyq+2U5hTit8laGEmSLFTODe+MSjFVRif+ALUp4tHnfzpkf
	 sJc1wD2zsIbbBnMdu3RIULdaIpMkRWc3NxkkKLZZKTHz4rM7YpYrz+IgDAK2eOyZ6I
	 8aoH6a2bobMmtkuUPxQv0YF3pCIM9xcNZ5V3syjyvVs1GStT2QXgdFrGOpr4UJs7x3
	 kVponvoL8/rv7N5IGvigzjsqsf+p/KjGz9ZXA9hZrbdj+QPZjq5MIK+Lt4NuIVpTWj
	 Bg21YbktcrCdILlPd2I1fJn7YcocS/pZGcf2uba4ZosM2aP21oE7b4OhhwbTv3SFiy
	 VcVCtXogS7WqQ==
Message-ID: <sashiko-outbox-279786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] dt-bindings: phy: Document Renesas
 Multi-Protocol PHY driver for R-Car X5H
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261219192003.84129-2-marek.vasut+renesas@mailbox.org>
References: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
 <20261219192003.84129-2-marek.vasut+renesas@mailbox.org>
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
Date: Sat, 19 Dec 2026 19:27:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: phy: undefined R8A78000 CPG clock macros in
  example
- [Low] dt-bindings: phy: ref-clock arrays allow invalid boundaries and
  contradictions
- [Low] dt-bindings: phy: renesas,phy-type allows invalid PCIe and USB3
  indices
--

commit 9f76941cda5ef94fe573af3727948418904c0bbd
Author: Marek Vasut <marek.vasut+renesas@mailbox.org>

dt-bindings: phy: Document Renesas Multi-Protocol PHY driver for R-Car X5H

This commit adds the Device Tree binding schema for the Renesas R-Car Gen5
Multi-Protocol PHY present in the R-Car X5H (R8A78000) SoC.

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
Should renesas,phy-type restrict the mode index to 0..1 for PCIe and USB3?

The description states that PCIe and USB3 only have indices 0 and 1 while
Ethernet uses 0..3, so applying maximum: 3 uniformly lets invalid PCIe or
USB3 indices pass dtbs_check.

Using oneOf on the inner tuple items (pairing enum [2, 4] with enum [0, 1]
and const 7 with minimum 0 and maximum 3) would enforce the documented
bounds.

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
Do renesas,external-ref-clock and renesas,output-repeat-ref-clock allow
invalid boundary values and contradictory pairs?

There are only four PHYs (PHY0..PHY3), so setting position 3 of
renesas,external-ref-clock to 0 selects a nonexistent PHY4 clock, and
setting position 0 of renesas,output-repeat-ref-clock to 1 repeats toward
a nonexistent PHY(-1).

Splitting the adjacent PHY(n+1)-to-PHYn repeater relationship across two
required arrays also lets contradictory pairs pass dtbs_check, such as
external-ref-clock[n] =3D 0 with output-repeat-ref-clock[n+1] =3D 0.

Constraining position 3 of renesas,external-ref-clock to 1 and position 0
of renesas,output-repeat-ref-clock to 0, or collapsing the redundant
property, would prevent invalid configurations.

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
Does this example break make dt_binding_check due to undefined clock macros?

include/dt-bindings/clock/renesas,r8a78000-cpg.h only defines five clock
IDs (0..4); neither R8A78000_CPG_S0D8_HSCN_PCI4 nor
R8A78000_CPG_USBSSPCLK_HSCN_PCI4 exists in the tree, so cpp leaves them
unexpanded and dtc fails with a syntax error.

Either the commit defining these macros needs to precede this binding, or
the example should use defined macros or numeric IDs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219192003.8412=
9-1-marek.vasut+renesas@mailbox.org?part=3D1
