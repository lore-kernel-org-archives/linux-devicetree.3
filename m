Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577816;
	b=nznkHGdUb5ld6kcKquYcnSO2jyMvl+/9BWWNV4/g/o1D91XJ5LxBLbRk9/LZcX2+waNl
	 za9pI2ywv2/Zip/DPpUS72/AUCGlm9OxZswfkPKjyEtvuzjh7JZfmfQkDFyS3qqHeYWKZ
	 VQYWhhSzoZcyTyGN2QV941qaW9+mcetlDncQW0FVNSqtr94S1HEp3uJAo8WoD+DY8rEO4
	 uPTyKpaHxxOJQV9vZhupdpcivdKIOsJhIRa+K0vI0lWkS/k8EZajlPH6Ul3HcVeNIGlab
	 KjNiG8eoNYosUUW+anQVPFaXmNzPLSVHX0EORUNPR8lPKWdIMGefEkbYJE9kUMyINbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=g5bpTHdmDway3BeT7RyDqu22x8m0RqTkGmvaJkQyC/4=;
	b=fyplMzoXu8CUS600FQzwiZyje4ZJ3xlVosIOUOY32YOPFQE9QfUMvNNb9ftg7vEAqYj+
	 wwTkMc4bbAei43X6YiWpJ6wTP29iGcuZrijDmKTxh0xnJi/PXRpwRQrfxWUKQTaBGOtmZ
	 x44W9brhiOSxQ9MgAT4z1jXbLWY0upvPfnWWHGMvfVHae53ZHJJALepEYhEmlMhnckWgU
	 wXtivBOian7+MqQsbsXCTv/7cgLg/Veescthp+OZ7PIjtw1bxD+PhPcxi+a0xuq3Z/jzH
	 EwZHtgAzqvN4oUpAyO1BwRfMevlg3XjfQWuB+D+Uvpm7vP6zx5clJv/j6bUDJ+PfTvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7uHz3k+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365BE606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7uHz3k+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9087E1F0092B;
	Sun,  6 Dec 2026 17:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577815;
	bh=g5bpTHdmDway3BeT7RyDqu22x8m0RqTkGmvaJkQyC/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e7uHz3k+uJlsAMny/kjxds1IoT8jI9Wdh5AMDmzGZYCajzMZJz7piiIiLXzTFwTil
	 BT3QTIAY/l7BuBZc+hHYSeE38T5WVap4hGSxmewWuhdVe/qkcyN1m9nXx21IjZ4KwG
	 3bzgqt5GH2ljAALgrLFm5y8C+xe6bLQUfB0u4y+qcOhbywcsk8q/ba5duhj2znCtEC
	 abjxVPB7qnfRe7Ye2syElLeYSE9pqO8XEvQTKIetazyfOmXHynSoQheH1YMOys+B/N
	 L7dtwRRx1vt8wOzfNPWD3gEq/XGu4w4FO8N2CDsIkbxc05NG+Ko8qXNU1Uu6LJ+lWe
	 5Ox34EBFGj/5g==
Message-ID: <sashiko-outbox-252636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 05/13] dt-bindings: net: mediatek,net: fix the
 ralink,rt5350-eth constraints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205172152.3142989-6-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
 <20261205172152.3142989-6-hjf3108@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: net: incomplete ralink,rt5350-eth schema
  constraints
- [Low] dt-bindings: net: redundant clocks/clock-names minItems in else
  branch
- [Low] dt-bindings: net: missing Fixes trailers for ralink,rt5350-eth
  fix
--

commit a4bb5a6385182fcbbac3f75918bd126272758c64
Author: Ho Jie Feng <hjf3108@gmail.com>

> dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
>
> RT5350/MT7628, under ralink,rt5350-eth, have no ethsys syscon and no
> WED, and fewer clocks and resets. The binding still requires
> mediatek,ethsys and at least two clocks and three resets, and allows
> mediatek,wed.
>
> Only require these for the MediaTek SoCs, and disallow mediatek,ethsys
> and mediatek,wed for ralink,rt5350-eth.
>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

[Severity: Low]
This fixes broken schema constraints for ralink,rt5350-eth.  Should it
include Fixes tags for the introducing commits?

  Fixes: c78c5a660439 ("dt-bindings: net: mediatek,net: convert to the json=
-schema")
  Fixes: 06ab21c3cb6e ("dt-bindings: net: mediatek,net: add top-level const=
raints")
  Fixes: bc41fbbf6faa ("dt-bindings: net: mediatek,net: Correct bindings fo=
r MT7981")

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Do=
cumentation/devicetree/bindings/net/mediatek,net.yaml
> index 6bbd83c6aaf74..a7291852bf65b 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml

[ ... ]

> @@ -442,12 +444,30 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: ralink,rt5350-eth
> +            enum:
> +              - ralink,rt5350-eth
>      then:
>        properties:
> -        mediatek,wed:
> +        mediatek,ethsys: false
> +
> +        mediatek,wed: false

[Severity: Medium]
Should the ralink,rt5350-eth branch also tighten the clock, reset,
interrupt, and MediaTek-only property constraints?

Top-level required still lists clocks and clock-names, which rejects
valid MT7628 nodes because MT7628_CLKS_BITMAP is 0 and
mt76x8_pherip_clks exposes no Ethernet peripheral clock, while the then
branch leaves 1 to 24 arbitrary clocks allowed.

In drivers/net/ethernet/mediatek/mtk_eth_soc.c, mtk_hw_init()
unconditionally calls device_reset() for MTK_SOC_MT7628 and fails probe
if absent, so resets should be required and capped at maxItems: 1 along
with reset-names.

MT7628_CAPS also uses a single shared FE interrupt (MTK_SHARED_INT), yet
interrupts and interrupt-names stay unconstrained at 1 to 8 entries, and
other MediaTek-only properties such as mediatek,wed-pcie, sram,
mediatek,infracfg, mediatek,sgmiisys, and mediatek,hifsys remain allowed.

>      else:
>        properties:
>          clocks:
>            minItems: 2
> =20
> +        clock-names:
> +          minItems: 2

[Severity: Low]
Are clocks and clock-names minItems: 2 needed in the else branch?

Every non-Ralink compatible in this schema already has its own if/then
block under allOf enforcing an exact clock count of 2 or more, so these
constraints are redundant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205172152.3142=
989-1-hjf3108@gmail.com?part=3D5
