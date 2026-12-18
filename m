Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598918;
	b=tb7IEI3R3bC0LENrBG1tqfeIHHKZMmsUTsLuZNGAzQCTB5EXvqbkyPxhi3c4Xif5tz6s
	 LWqnLLHkpzoiDko70gPNJHiy/DNZD+lGDJsHvgIsHTtnBcwijoui3If2FwLW//ultgPFc
	 LCxBW/APeZg/E0/WuVjHWJd5iUJx0xE00PUMWxrD7ob0Bo3Ew0VODIw+r9JrLcM1d2QTl
	 pIb9WlNSbLIUKsv8+7QdCoIe+07CaxGVipAGM6XoQWI4ZkdLtnr0Weu18bdMBtrncakNv
	 lnAg7NXBk4rU5K9pGSc2P3RrR3VFhj5n/uCmD13zSuhG6q07hiO+NiFfGSLvJ9X7GjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8VlwUkEA5UHJUbgLdAcf82Fa04eFRk1qIvd6FvkAqps=;
	b=ESfsimKp5BSTHOteOfczfBJjrk2xIhet0PSDKZa3wpAMmFdK84pFnbWM/YgwmcK29D8G
	 hvjjkUzVZy8RrOEZg8bTNNhoSTt0oxDAg86FTqGnxM/AXbvPPGfsXpba/kefDZ3zppVVU
	 Dja/OHcwTOlG36tFDs1QZMS/QCkS/H/rusfThUl0pwo27rIgKmWJOg8rx8RsXyb/nMc76
	 UzXpt/dDiWQrEmwjqwmLM1XqkdO6s8ZIJv3o+n2OPR70H6mmJS0tR19GvAvgG+5toLplO
	 lPvnrF9TuSAaDy1UDo2iuoz73Ele6viDFO6lyzJznkRqEsDIg56FmOo5O+j2tlTA1Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwOV3unB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539E5606A6AA
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwOV3unB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37141F000D9;
	Fri, 18 Dec 2026 13:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598918;
	bh=8VlwUkEA5UHJUbgLdAcf82Fa04eFRk1qIvd6FvkAqps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KwOV3unB97w31BDxduGnMHBXRXbnQdtjMUH2uIZ5z935DbGNPGS7GTzUhesHycF6i
	 lR/TnLp8EhecTn41Ndg1wGCbgNk0dHkAtNww1C3iihIVeX9vikLoNT/itHBL8XHE4P
	 N8vsJztx8PMaS52+/n3ZBn7I+uaofCtRukd6/5F9Pw4LWxd3EVTsvMfTMXGE1pdNtE
	 1gLTTaHSojbo7DJZhT1+8aHXm1tg3TzHzngJ6/cxGS4K6yOSAHPqjKJSh8gfkZyL+Y
	 eFh6HeSXQlSl8XB1MtdJUpimCi4dPMLiPElP4bprNcYtKrPBBEOQ0anWWIeDhNv/nv
	 Ju35oyg3bClSA==
Message-ID: <sashiko-outbox-277706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/5] dt-bindings: i2c: Add Synopsys DWC_i2c
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aniket Limaye" <a-limaye@ti.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-tda54-upstream-i2c-v6-1-3d9453e0ba9c@ti.com>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
 <20261218-tda54-upstream-i2c-v6-1-3d9453e0ba9c@ti.com>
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
Date: Fri, 18 Dec 2026 13:01:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: i2c: interrupts listed before clocks in
  snps,dwc-adv-i2c.yaml
--

commit e87b9c89d43f061cbdb492db01223212ff22afc0
Author: Aniket Limaye <a-limaye@ti.com>

dt-bindings: i2c: Add Synopsys DWC_i2c controller

This commit adds a Device Tree binding schema for the Synopsys DesignWare
Advanced I2C (DWC_i2c) controller as used on the TI TDA54 SoC.

> diff --git a/Documentation/devicetree/bindings/i2c/snps,dwc-adv-i2c.yaml =
b/Documentation/devicetree/bindings/i2c/snps,dwc-adv-i2c.yaml
> new file mode 100644
> index 0000000000000..aecba902e1556
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/snps,dwc-adv-i2c.yaml
> @@ -0,0 +1,75 @@

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: I2C functional clock (ic_clk)
> +      - description: Register interface clock (pclk)
> +
> +  clock-names:
> +    items:
> +      - const: ref
> +      - const: pclk

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names

[ ... ]

> +    i2c@53b00000 {
> +        compatible =3D "ti,tda54-i2c", "snps,dwc-adv-i2c";
> +        reg =3D <0x53b00000 0x1000>;
> +        interrupts =3D <GIC_SPI 166 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&sysclk>, <&pclk>;
> +        clock-names =3D "ref", "pclk";

[Severity: Low]
Should clocks and clock-names be listed before interrupts in properties,
required, and the example node?  DT binding schemas and example nodes follow
the canonical property order (compatible, reg, clocks, clock-names,
interrupts), with interrupts after clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-tda54-upst=
ream-i2c-v6-0-3d9453e0ba9c@ti.com?part=3D1
