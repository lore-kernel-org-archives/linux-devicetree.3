Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976983;
	b=tMpyPyeb/GddiX3ybg6X15fYwquZIraXOJUMtyE9P8dYRjtEazsgTnn9A1t4VaZKh4f8
	 l3FnKpxLl6a9zS+IRPv/J/AME9VyKE8pLidwvi+Wl4XRPQUfij8lo9SDo1MD24kMOJ+u2
	 Icxqp17bGyslPcjHFA3eI5v863b1aUdQCRMvyTW9OVfV12KVLUy3MCb0/8Dl90vkZzrFM
	 Knng5vlM4WtxxMyQPjRBxYuxz9Qp5c2b8GRfocq4kQb6Q3Q5wBT4NumUts4IpuYv4Z6XO
	 zXp8t3g0RfP4TlSqkUlp5GGFDcK+1mzQMojCerlPVkzEBeJ1JowKbLXXxNW2Jza24Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1fBfI5kjnqdoPjT4xPQb2uHb6KWRopUlOxzHDbyJEAs=;
	b=2EyqLFakU05IbSP1LgAjS/LKanp7kHOkAGvDzGng8IHlCxTk5beMp5loJG3s+V97V6cd
	 jdaChLDfMdK5dgIEwNS0xnQPBhUKorex1fI9S3Zbu/xDD72clIyY5iOFFyjoxLLrmxn08
	 GekjazlD7gPAvNc75iuS/vp58Hr7+bUjam745TH1u0AM1dYo8eeRdB25b12jzvt4/mKTN
	 bodRFfYllbT9/BEkuIH8uQa6fUEHYblBSAf0tBs205U07qwQ741dsI5feyd/sc2jW6tdt
	 kk3eHsibqQ1qor2o8QtQqHOvRJXqrFz0CBT6f3klFgEgIFUoYqDyQfN6JRoXxeftadg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOh+Lrol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A688D606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOh+Lrol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34F3E1F00A07;
	Fri, 11 Dec 2026 08:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976983;
	bh=1fBfI5kjnqdoPjT4xPQb2uHb6KWRopUlOxzHDbyJEAs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MOh+LrolGHeakLH6QgKkHuwkxX/F1e9BCRhyysTVJmrvSZjuqmpGntSVNmB9ZfxOz
	 DrbxZL1gy6M3A+lYuDxlssPmlNRC5o5baV9z+UBJiuM72emTq3Kur54VNpZ70fnmYu
	 lTo0ueYbzkIpWVOohMqRjMuCawomUvPTm/4WgUu10Ke29AsqpX5muabqf/Un/j0HvU
	 nPcZKAkmzUmDwVFxrK2plGvJKIyKpQnj86Qn0jEoh3BCSBD5L8XVxsEwvr/AsdcNsr
	 XjC4idN/dUMLrD9Jir+Cxx0J1UPah5iijTadfrCST6sw3+Y/0p4r/IycqMSr7RKs7T
	 kFELCojKwfMSw==
Message-ID: <sashiko-outbox-262868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: phy: rockchip: pcie3: add per-port
 internal refclk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211080311.4020096-2-shawn.lin@rock-chips.com>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
 <20261211080311.4020096-2-shawn.lin@rock-chips.com>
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
Date: Fri, 11 Dec 2026 08:16:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: phy: rockchip: internal-refclk rule omits required
  properties
- [Low] dt-bindings: phy: rockchip: RK3588 clocks schema allows partial
  ref_alt pairs
--

commit 7956331b31f5dbdceea8d6f0b7e3bdf9026b12d7
Author: Shawn Lin <shawn.lin@rock-chips.com>

dt-bindings: phy: rockchip: pcie3: add per-port internal refclk

This commit adds the rockchip,port0-use-internal-refclk and
rockchip,port1-use-internal-refclk properties to the Rockchip PCIe3 PHY
binding and extends the RK3588 clock list to allow the four ref_alt_clk
gate clocks in addition to pclk.

> diff --git a/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yam=
l b/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
> index 554211d22077d..00db6debc9413 100644
> --- a/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml

[ ... ]

> @@ -88,20 +104,40 @@ allOf:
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
Does setting minItems: 1 with five items allow malformed RK3588 clock
lists with 2, 3, or 4 clocks?

When neither internal-refclk property is set, dtbs_check will accept
split differential pairs such as phy0_ref_alt_p without phy0_ref_alt_m.
Using oneOf to allow either the 1-clock set (pclk) or the full 5-clock
set would reject partial pairs while keeping compatibility with existing
RK3588 device trees.

[ ... ]

> +  - if:
> +      anyOf:
> +        - required:
> +            - rockchip,port0-use-internal-refclk
> +        - required:
> +            - rockchip,port1-use-internal-refclk
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 5
> +        clock-names:
> +          minItems: 5

[Severity: Low]
Can a node with rockchip,port0-use-internal-refclk or
rockchip,port1-use-internal-refclk bypass these constraints by omitting
clocks or clock-names?

Neither property is in the top-level required list, and JSON Schema only
checks constraints under properties when the key is present.  A node
without clocks therefore passes validation even though
rockchip_p3phy_probe() fails with -ENODEV.

Omitting rockchip,rx-common-refclk-mode also passes validation, even
though rockchip_p3phy_probe() defaults all lanes to RX common reference
clock mode.  Adding a required list with clocks, clock-names, and
rockchip,rx-common-refclk-mode under then would enforce all three.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211080311.4020=
096-1-shawn.lin@rock-chips.com?part=3D1
