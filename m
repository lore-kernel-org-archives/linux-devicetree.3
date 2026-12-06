Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577816;
	b=BgRg/HjGLphqu4BVI7m/F9qL7mRJXO1/QY82LwZDea22YQu0e6Ykzf/iIdRPoDfDoZQY
	 gqk+0oiQBg9pUJi5ObBXVF4C006ediZ1YMW8SEKetcD/YtskAfHmTYxVAl8L38j6VQXx8
	 UZa3nLqOhtk9/94QueAxxig/NDj7HwWF22E32s037UElZGQneHfkGkLHzZO/KtSzHM5+x
	 no2N2i+/nFkhyx3qGtAaUpscoNJXfEYx19NmqgUBOyTo+3ZXfjvBAkI1n8ky2LNn1OUHh
	 0YxGeFxog5iFgKDC+6h4dRev26y5sOTfdJvFGnFxqvR4vEAZ5k3kQ4OdeVWi2Ur11GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UU3ex0HXLGKFgUqQdKcHQrBY5oHOikdZ3lJp99quAiE=;
	b=RWSGGRGZkpo9bMgU6oBoX5liKaPAxT4yc3FirjcMeyoB++VDYDHot3USj3ICMqpqewIc
	 7FvYF7PFZoT/VR+5LQEeWGUCysvvAd6yDocNCFTUvX1AZhj+N781fYSITEgHP10jh9ZgP
	 huQho+YxcyR3qSpmqm9ML3eqCL//0C7vWgVJm0Rpz6/E0LN8tHPzlfjgTVm2qSRi/Bp7i
	 kXd8LOCcdXqH6fr0gVjAVdjLgLzwBEbNEYmY0K8tvV9gC8dNOQUkviGv4lT2kd0tmOezC
	 Yo6GopIJdioWYbEF+5FFo0d31+tCvFbUPfoBSry2z2+M9smsBg5ZSMN0C2ZrQF3e85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ot3Fj9VS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91638606A324
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ot3Fj9VS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339B61F0093B;
	Sun,  6 Dec 2026 17:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577816;
	bh=UU3ex0HXLGKFgUqQdKcHQrBY5oHOikdZ3lJp99quAiE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ot3Fj9VSvRb1b9jfpExDjKdjEMxd0qupu1XzfLb/GeYbVNLGRKfNGBdPQqzNj1nyV
	 +qP0cnptk/odI3I6tVIrmYS4Xr+eF2JEiAaCPtZumBlrJFtl6u+AOii+pZ4u+9r+tI
	 0LX/xYqZceXD+4oesODwLYDffVUb1p2ZA04bviVcc5wY3aY8uQeitgjE/VAfDjMK2b
	 k5eEMrClHwHZYz44xydPvIyLlojgXweB5zF2FdfYDj/hq4YrHL/BLNH93k7CT7ShWS
	 zRLbq0C95JH+On1DHCURN6rZTpB7HXW6IaAnMpr2J3/XiFriD2SWy+zVZJit59ePKM
	 1B9jab5whjkSQ==
Message-ID: <sashiko-outbox-252637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 06/13] dt-bindings: net: mediatek,net: add
 ralink,rt3883-eth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205172152.3142989-7-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
 <20261205172152.3142989-7-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:23:35 +0000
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
- [Low] dt-bindings: net: mediatek,net: list clocks before interrupts
  for rt3883
- [Low] dt-bindings: net: mediatek,net: disallow sram, infracfg,
  wed-pcie on rt3883
--

commit 6e73bd32056c95eb55e32798c5d4291f8741eb46
Author: Ho Jie Feng <hjf3108@gmail.com>

dt-bindings: net: mediatek,net: add ralink,rt3883-eth

This commit adds the ralink,rt3883-eth compatible to the MediaTek Frame
Engine Ethernet binding with single-entry interrupt, clock, and reset
constraints and adds it to the shared Ralink conditional block.

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Do=
cumentation/devicetree/bindings/net/mediatek,net.yaml
> index a7291852bf65b..5c3ec3b3a4833 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml

[ ... ]

> @@ -440,11 +441,41 @@ allOf:
>          mediatek,wed:
>            minItems: 2
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: ralink,rt3883-eth
> +    then:
> +      properties:
> +        interrupts:
> +          maxItems: 1
> +
> +        interrupt-names:
> +          maxItems: 1
> +
> +        clocks:
> +          maxItems: 1
> +
> +        clock-names:
> +          items:
> +            - const: fe

[Severity: Low]
Should clocks and clock-names be listed before interrupts and
interrupt-names here?  DT binding schemas follow the canonical property
order (clocks, clock-names, interrupts, interrupt-names), which the
top-level properties section in this file already uses.

[ ... ]

>    - if:
>        properties:
>          compatible:
>            contains:
>              enum:
> +              - ralink,rt3883-eth
>                - ralink,rt5350-eth
>      then:
>        properties:

[Severity: Low]
Should this Ralink block also disallow sram, mediatek,infracfg, and
mediatek,wed-pcie?

Those properties are defined at the top level with no else branch
rejecting them, so dtbs_check still accepts them on ralink,rt3883-eth
nodes even though RT3883 has no WED.  Sibling older SoCs in this schema
(such as mt7621 and mt7622) explicitly set them to false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205172152.3142=
989-1-hjf3108@gmail.com?part=3D6
