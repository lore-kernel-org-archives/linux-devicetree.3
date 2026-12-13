Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197963;
	b=CxfXy87GlWxAD9IRPtZhoTgmzOK8CxdF/icsoWVquv/OwFI1faNfYdfA12Z413F2UWoL
	 7ypWx/pjDSRqaMClWK7xN00vIxS4lBVat5kvl0iffS5+UlEkewyjZ2hvW0z+lb2UKl7XJ
	 1m9Hzp2g6JCe9bmJr3+QRVTy+y9vRtGlqPx4VjuZSI9mr4ejeK1A4i8y0DWh5wF03cYPt
	 EKoqgBg6uFR5BzUN/nLkVT8ROVIj8fR+EOj+pm5GGUGFb4xYxRk959dgmFFpkbirjNevv
	 3q3uxKU66iFOZ+qDNIkZvsSmaH2Ndn+VOoOPHUSgTOZ0+lJpC90KQSkMnM46KCc+hDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G5o+xXryEKyFPOB/XK0LfAzlzuK7Y/wj3eRXvKHTquI=;
	b=ol1nGyp+JkjmQE2eXSOZ0fikWlgd8bcfijEiOyUMC60Go1TaqpFWFt9BYnUXbRBVsvju
	 IMryU/ZGmNgnUjbEAcCRZkXAJ5v5niNPnRQo6xHhBT5oT08W2WLkVtJbjZCjSaudQet32
	 4bpwUKyhLiJb6eIRO6E9EX9PhyObsE/bGLVol3xtCOfXjMxiRLl/hoj5xCGIzfB1VjeiO
	 ZDDqFcTQCHzrIQy6Vk0FCW/TsByKxJdV5Ofa87YSBrStBRiZQ8gK5mfXlw3wMsRgiPTKO
	 5wiFJjRAVYxT+LJ2QwhTWNLGsFGAuXojfH4wBW1gefbn7v9vW59sR+9hw3mZqM8eARg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB2QKx0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172FA606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB2QKx0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C03251F00936;
	Sun, 13 Dec 2026 21:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197962;
	bh=G5o+xXryEKyFPOB/XK0LfAzlzuK7Y/wj3eRXvKHTquI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UB2QKx0ZxeovynMqP8T8cEVXBjNt2+pZ3UEwCuik6IJ25TYxSkkaOyfnxM5X7KmCs
	 /MpcUi7KNDANvm9IsanFTckg78Vs1ieSM02QZTblxjX7mLL8iwlUTNj9WZ7e05pOXM
	 pRElQOXRYBiEa4vUQuz4xSHtXFu/BK+pJ+ZFVB8sXjY9YxWWniy4r7UoPxBngsX12A
	 aqVvC3DTcE1Q2seAtnMuDgwxY7N6CukJ/iFINTiwVUS+PyGxyC9jhAB5QICj7bKpMb
	 pE1J9XRjFdewX40IbFGI8dJKDhQNXmrHKxm26saUysK0AlhltzNTS7HpAoeMsLumBV
	 kg3dHBm+7X9ag==
Message-ID: <sashiko-outbox-267298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v4 4/8] dt-bindings: net: dsa:
 mediatek,mt7530: add the MT7620 switch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-mt7620-dsa-rfc-draft-20261208-v4-4-a2e0513944e9@gmail.com>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-4-a2e0513944e9@gmail.com>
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
Date: Sun, 13 Dec 2026 21:39:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: net: dsa: non-canonical property ordering for
  MT7620 switch
- [Low] dt-bindings: net: dsa: missing per-entry descriptions and stale
  ethsys resets
- [Low] dt-bindings: net: dsa: MT7620 schema leaves cells and
  reset-gpios allowed
--

commit 630e2eeb28424066e2865005e99c6f716b2983a0
Author: Gleb Pesin <dormancygrace@gmail.com>

dt-bindings: net: dsa: mediatek,mt7530: add the MT7620 switch

This commit adds the mediatek,mt7620-switch compatible to the MT7530 DT
binding schema, along with its mediatek,sysc property, dual esw/ephy
resets, and an allOf conditional constraining MT7620 nodes.

> diff --git a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.ya=
ml b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
> index 80cda7ec5cb63..41cfa3fa87a8c 100644
> --- a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
> +++ b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml

[ ... ]

> @@ -164,14 +168,25 @@ properties:
>        reset line is used.
>      maxItems: 1
> =20
> +  mediatek,sysc:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      MT7620 system controller containing the integrated PHY and Ethernet
> +      pin configuration registers.
> +
>    reset-names:
> -    const: mcm
> +    oneOf:
> +      - const: mcm
> +      - items:
> +          - const: esw
> +          - const: ephy
> =20
>    resets:
>      description:
>        Phandle pointing to the system reset controller with line index fo=
r the
>        ethsys.
> -    maxItems: 1
> +    minItems: 1
> +    maxItems: 2

[ ... ]

> @@ -273,6 +288,35 @@ $defs:
> =20
>  allOf:
>    - $ref: dsa.yaml#/$defs/ethernet-ports
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt7620-switch
> +    then:
> +      $ref: "#/$defs/builtin-dsa-port"
> +      properties:
> +        resets:
> +          minItems: 2
> +        reset-names:
> +          items:
> +            - const: esw
> +            - const: ephy

[Severity: Low]
Should resets in the mediatek,mt7620-switch branch use an items list with
per-entry descriptions for the esw and ephy reset lines instead of only
minItems: 2?  Under DT binding conventions, a fixed set of entries is
documented with per-entry descriptions rather than a bare count.

Also, the top-level resets description still refers to a single ethsys
reset line, which does not match MT7620 where the two resets come from
ralink,mt7620-sysc and there is no ethsys block.

> +        interrupt-controller: false
> +        gpio-controller: false
> +        mediatek,mcm: false

[Severity: Low]
Can #interrupt-cells, #gpio-cells, and reset-gpios also be set to false
here?  All three are defined in top-level properties, so
unevaluatedProperties: false still accepts them on mediatek,mt7620-switch.

This node cannot act as an interrupt or GPIO controller, and because it
forbids mediatek,mcm it bypasses the separate mediatek,mcm rule that
otherwise disallows reset-gpios.

> +      required:
> +        - mdio
> +        - mediatek,sysc
> +        - resets
> +        - reset-names
> +        - interrupts

[Severity: Low]
Could this required list follow canonical DT property order, placing
interrupts first before resets, reset-names, mediatek,sysc, and mdio?

In the top-level properties block above, mediatek,sysc is also inserted
between reset-gpios and reset-names, splitting the reset properties instead
of sitting next to mediatek,mcm in alphabetical order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-dsa=
-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D4
