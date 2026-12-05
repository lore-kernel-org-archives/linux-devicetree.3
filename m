Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796465314;
	b=1payjjsXROrZJXVt68uke+ACFlSbxzAdh/4PcCTcFVqF1sWLf0n0ge7RKiCYCYJjB7aO
	 7vZesJcjGgxfmaLDYBBnKnMnv2O1TxTrQOunuewzzLadqKB48uVZwPEFqp8DAxvuRkEkR
	 qBjYytfBYMH9HC69dEKkWorlsVX5iQCBevrGLdpExWO4Kd3jvYthON/vXgHXG2eBRWzg3
	 icUE5HHZpvMZ3gd6BjMETMafPRyjaYYuTIAfgATyoony+J0UqgNaZw6SvfTCQRe40dKFq
	 NWUrH+RozgugqbXxUHqf5rC2nhi5AIiJWDAiXcz7Yv6Q7AxjL9uBCJvF3SkOYRvcvfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Z/b/vnvHuSh0ny3hFwlI9zFbNG9xp4LN7NWg/ZqtgAQ=;
	b=D8dpvzdFPett9hQ8I8mrOwex05Tn2Ka46TTgqse/JIcXwgoU0fW/o5j2d6OoulYUViO6
	 Rq7/pl4BRuBkpH2lwujIY1qpVyX8CeuZC0hCSnSliaO8yzLrCo7cbUwzj5qEtf9EGmMN+
	 z6FrOf0A72KqlIOniPgfHbk+v8TP5wC13t+bB9/XMPDynM8ZQhkaS7u9dTSQgerBPWWf+
	 2IM37Ke55qfXf6igdlObIoatZQliRywjjiq6sMjqye7dEqSS7wuvnwxY8MX53WGeHmwNG
	 0pLkiO+m0pb+MRtJsOGeWLTHC+1P64JYlFi5L0Kf4fK4yN0r71wnMBZ8Oa4mK74kaHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM02PjNB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E787606A69D
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 10:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM02PjNB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82ED21F00936;
	Sat,  5 Dec 2026 10:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796465313;
	bh=Z/b/vnvHuSh0ny3hFwlI9zFbNG9xp4LN7NWg/ZqtgAQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SM02PjNBh4/Llt9zODIBe2tQ3kOGmsrEuNWY8n81n8An0bcEBoyTaS0GuBrQB+nSZ
	 zd8oznY53OZG4tufQXcZUzQG0n4HQxFSSSe1vMS/zDDmyBl8RSQn32ydsWbel37iU4
	 2sfL71Wrcx8/aXXPVldiNXD9CIKu63AGDAiWDWynP0RsCngDsX84/yBZ223ZWbsbUo
	 wX6WsmghDsrdCePtN1FeDkMXJ0kQX5A/o0qKiWsvRaqq+oe8OlDYripN8teGeUencD
	 n77QU1m952yPPw7gukN00pwzUrt/fdJJjv27EcLeXMLMxQI9XWxAghhHA7DZt8+/b6
	 d3fHYT8vu2MOQ==
Message-ID: <sashiko-outbox-251368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 1/2] dt-bindings: net: Add Realtek STB SoC
 r8169soc Ethernet controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Wang" <ericwang@realtek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204100746.1165612-2-ericwang@realtek.com>
References: <20261204100746.1165612-1-ericwang@realtek.com>
 <20261204100746.1165612-2-ericwang@realtek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 10:08:33 +0000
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
- [Low] dt-bindings: net: non-canonical property ordering in
  realtek,r8169soc.yaml
- [Low] dt-bindings: net: pinctrl-names precedes pinctrl-0 in example
  DTS
--

commit b83870efc9a65043ee704c161c4afce589db251d
Author: Eric Wang <ericwang@realtek.com>

dt-bindings: net: Add Realtek STB SoC r8169soc Ethernet controller

This commit adds the Devicetree binding schema and MAINTAINERS entry for the
Realtek r8169soc Ethernet controller on the RTD1625 SoC.

> diff --git a/Documentation/devicetree/bindings/net/realtek,r8169soc.yaml =
b/Documentation/devicetree/bindings/net/realtek,r8169soc.yaml
> new file mode 100644
> index 0000000000000..604ff1ddfb0af
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/realtek,r8169soc.yaml
> @@ -0,0 +1,102 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: realtek,rtd1625-r8169soc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: 250MHz reference clock
> +      - description: Ethernet system clock
> +      - description: ISO misc clock
> +
> +  clock-names:
> +    items:
> +      - const: etn_250m
> +      - const: etn_sys
> +      - const: misc
> +
> +  resets:
> +    items:
> +      - description: GMAC reset
> +      - description: GPHY reset
> +      - description: Misc reset
> +
> +  reset-names:
> +    items:
> +      - const: gmac
> +      - const: gphy
> +      - const: misc
> +
> +  power-domains:
> +    maxItems: 1

[Severity: Low]
Should the properties follow the canonical Devicetree binding order here, as
well as in the required list and the example node?

Devicetree binding conventions place clocks and clock-names before interrup=
ts,
followed by power-domains before remaining properties such as resets and
reset-names.

[ ... ]

> +        pinctrl-names =3D "default";
> +        pinctrl-0 =3D <&etn_led_loc0_pins>;

[Severity: Low]
Should pinctrl-0 be listed before pinctrl-names in the example node?

scripts/dtc/dt-check-style in strict mode requires pinctrl-names to appear
after the highest pinctrl-N property in the same node, so this order trigge=
rs
a property-order warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204100746.1165=
612-1-ericwang@realtek.com?part=3D1
