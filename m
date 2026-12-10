Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890279;
	b=WbW1i3HWQe7h/olR4kq6B3HuESnqiS0PdKswOvIoLTeKHzwYUMdJiE3+jM42abjHvE1x
	 RNum4rZVJS41Vx/VNBXR84OApX+68pgTf6D893Wbc+vU+3rJPDE28MS3dwmL2IIiag0ec
	 cV9rmimzlNEnjCWz4mwzahcceiN2xArnwqYDPJky57VSK3HPO7j5slQpXZOH0eA213HPp
	 7brHXWPcXoWAK9Q0+cifOY3VYMNTc6ARtWSdU28QpTEcJ6eG0WP4v2jN25dQBBsHzLiyc
	 hjmI5Rd7G888EJxkBkxHcHGZJZWHtpEAHUC6ynbz3ZIag6NF17a0J+tVCG8FQXz1UcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DoBnXbhWHYWn0FFEL2siryXJZ9uwgl5ZEQCA3JWetQw=;
	b=wAOgTE6VVyEM/VFIb0QUNnx1Djr2uBHglWvnGDngIgnLw+NaeowedxhSO/2B4HRS5r07
	 N+v4z6KqollQvINkw1Iv2VTyII7p7Qf/PnLNRQNTiKAGsckxp5yD09ZeZ2C4HaH8ZHeym
	 1C+npCcOq4RLz8ZjuQxI84g9QLYnImCXyg/kOyPjpvVfP1ce4NlbiVq8AlJluwkVVvKDr
	 DmtD7yDdEnP9Qq+3gByY4i8zWtIFlNeTeWlqM2p1qohsaCctfnbTYI172vC/ptFxDk7SA
	 EXZXnSTtrw7APrV1MdZ3D1/Gn8h02OtFHvCbtX/vcV5rH87SFIw7VT8SRKJXsIs/6Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqImfm8z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E949606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqImfm8z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27FE1F00936;
	Thu, 10 Dec 2026 08:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890279;
	bh=DoBnXbhWHYWn0FFEL2siryXJZ9uwgl5ZEQCA3JWetQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MqImfm8zstX8l4UMACwsHxhI8UYVIo9x70xn/qYodIpdoDEldq0y5ZV/eg0bNG14s
	 XNS+iY1uwAVH8iVGfFrDTvxToUuIFWZbVbttE75RWwkyTsA9MpMv8QzFUIlT5c5YEP
	 L7A+JI0vDsKsZEWzVo9kZF8m31meBjw1R3qnUVYVBF8Y3LXD6+SNsKrb8/yi/UsYMk
	 q386gXA34m1TjI6pzskFkJ69ukq3SyjVtn/kRIvuu9nbDFycBEHkeCLrr+k86JWi8/
	 dvvNwYyadRUiANjonExqYVCuuxCkA8zww72M1KUny63y/5tBzlfp/GLQTICaqA1Y4K
	 q0O9RNU5Ap/1w==
Message-ID: <sashiko-outbox-260491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: phy: rockchip: pcie3: add per-port
 internal refclk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210075821.3039234-2-shawn.lin@rock-chips.com>
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
 <20261210075821.3039234-2-shawn.lin@rock-chips.com>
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
Date: Thu, 10 Dec 2026 08:11:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: phy: rockchip: disallow RK3588 internal-refclk
  props on RK3568
- [Low] dt-bindings: phy: rockchip: RK3588 clocks schema allows partial
  ref_alt pairs
--

commit e2385d0047e949aa0675983739c4e27250a2641b
Author: Shawn Lin <shawn.lin@rock-chips.com>

dt-bindings: phy: rockchip: pcie3: add per-port internal refclk

This commit adds the rockchip,port0-use-internal-refclk and
rockchip,port1-use-internal-refclk boolean properties to the Rockchip
PCIe3 PHY binding, and extends the RK3588 clock list to allow the four
PHY0/PHY1 ref_alt_clk gate clocks alongside pclk.

> diff --git a/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yam=
l b/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
> index 554211d22077d..d56ce6eeccd33 100644
> --- a/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml

[ ... ]

> @@ -67,6 +67,22 @@ properties:
>        minimum: 0
>        maximum: 1
> =20
> +  rockchip,port0-use-internal-refclk:
> +    description:
> +      Use the PHY internal reference clock for port 0 (lanes 0/1) instea=
d of
> +      the external reference clock. This is only meaningful on a
> +      separate-reference-clock (e.g. SRNS) architecture, i.e. when both =
lanes
> +      of the port are not in RX common reference clock mode.
> +    type: boolean
> +
> +  rockchip,port1-use-internal-refclk:
> +    description:
> +      Use the PHY internal reference clock for port 1 (lanes 2/3) instea=
d of
> +      the external reference clock. This is only meaningful on a
> +      separate-reference-clock (e.g. SRNS) architecture, i.e. when both =
lanes
> +      of the port are not in RX common reference clock mode.
> +    type: boolean

[Severity: Low]
Should rockchip,port0-use-internal-refclk and
rockchip,port1-use-internal-refclk be disallowed on
rockchip,rk3568-pcie3-phy?

Per rockchip_p3phy_rk3568_init(), RK3568 has only two lanes (0/1) and
does not support internal refclk, so dtbs_check will silently accept
RK3588-only properties on RK3568 nodes.  Setting both properties to false
in the allOf else branch would prevent this.

[ ... ]

> @@ -88,14 +104,21 @@ allOf:
>      then:
>        properties:
>          clocks:
> -          maxItems: 1
> +          minItems: 1
> +          maxItems: 5
>          clock-names:
> +          minItems: 1
>            items:
>              - const: pclk
> +            - const: phy0_ref_alt_p
> +            - const: phy0_ref_alt_m
> +            - const: phy1_ref_alt_p
> +            - const: phy1_ref_alt_m

[Severity: Low]
Does allowing any prefix of 1 to 5 clocks on RK3588 let dtbs_check accept
split differential pairs?

The four ref_alt gates in rk3588_clk_branches form two fixed differential
P/M pairs, so 2-clock and 4-clock lists are physically invalid, and the
minItems/maxItems bounds here also duplicate the top-level clocks
properties.

With minItems: 1, a node can also set an internal-refclk property without
the ref_alt clocks (leaving those gates disabled) or
rockchip,rx-common-refclk-mode.  Using oneOf for 1 or 5 clocks and
requiring all 5 when an internal-refclk property is set would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210075821.3039=
234-1-shawn.lin@rock-chips.com?part=3D1
