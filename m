Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064359;
	b=T8coGK3MhamN1d4NB6jids4j9Uym/qj5MER2AxtfyPBOvq7+f/L8uPdvqieF7VwEYIzb
	 QALs2qXGL64vYxRxj1T1V/fF6rqI5/ZT139flTy9AT6/Q/iGyOZSMZxRHwFHF8lXD4gVx
	 Nf2qmVY7F3Sw2LfHht5Co85V+902o2s7BcQIOguaD5hNSgRMEF8RxqHz7TWUZ02YhWtBN
	 ZeSkLY5FmYTiu+xXxy0au0AREW+WrzjcOBplTK/4wjx2Us1JMumPrwtaqqHLe2t5zUG0w
	 z9FTxFgLEVk7bEZEdl2e2ob5bo9Y6c1/+v8meuEfXvcgEtwy3mUacwctqDxIYhLDZzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WXguf7OArzkl1KxskdahjoHUvs1IsvWiGh0tULgOk4E=;
	b=Ejk4Aldf3ycsqecx1x6gFnhH4we73tBk5GDhxJpVwTOu1M/RiTUPdtMKwnekRzvQcKqW
	 DqomblhAcvvanV/bDpflSUlhxZJpjBWFnzZJ4po2GEmvvjViP1jZqcHQ46WMlf5XsrB1B
	 EGBolqGcxTlym2/abSFWBKb7Y8b39IFdZxmjKF0KAy4wPSAqXHeQQiqj1D5nA37DPlQh5
	 xFksw5NWmhE20ERNK6CMOwsHfzaChuwjGwSFRqrzuoDkylZpr1j9MLfrlHAX6EKXbdPwN
	 vEDGGomFQ07d72SJXcarsGOFjf3zdaLdUsGf8NlUhiZrqVhDGAXns7R4xQznp9dzKpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pv6MTpRv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0066F606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pv6MTpRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00E71F000DD;
	Wed, 23 Dec 2026 22:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064358;
	bh=WXguf7OArzkl1KxskdahjoHUvs1IsvWiGh0tULgOk4E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pv6MTpRva0MVVUpyFYAvDAOwVHuCVS+awA9iicqbv9IDGRg1/mecBtsrLwJ1UCWNd
	 1NW/WNWXHZADH7eQWfoa63itKbr7PEugq854bffivXLNz+IKnJnalQHp4X+ZXvi4fL
	 tfIXqdR7C5PDr2x1pMpm/dd63oWEIciVF3EOk+s7CW7aGMeIfv808kNcX17dlRDVvz
	 psb4i40VAEo3lmofxO+oGoVQJ1cfsBN8vNMlJCtutki3bA99v9l+iDTndzKJvu2rmk
	 7BkYHBltLKI0AzfoZYzngeB3k3PVCR32YUG8lQ6rrEs+wRN2JIGPrgohiWaTCOQcJn
	 OyCHyk25E9y4A==
Message-ID: <sashiko-outbox-286620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet
 switch
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261223220709.169970-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261223220709.169970-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Wed, 23 Dec 2026 22:19:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: renesas: P11_0 conflict between ethsw reset and
  LCDC overlays
--

commit e755099002f89721feb0a919b4d2072935078e65
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch

This commit adds a shared Ethernet switch configuration for the RZ/T2H
and RZ/N2H EVKs and includes it in the ETHSS mode 0-5 overlays and the
default mode 6 DTS.

> diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi b/arch/=
arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi
> new file mode 100644
> index 0000000000000..371c71f02540c
> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi

[ ... ]

> +&ethsw {

[ ... ]

> +	status =3D "okay";
> +
> +	mdio {
> +		clock-frequency =3D <2500000>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +		reset-gpios =3D <&pinctrl RZT2H_GPIO(11, 0) GPIO_ACTIVE_LOW>;

[Severity: High]
Does claiming P11_0 here conflict with the LCDC overlays?

rzt2h-n2h-evk-ethss-mode6.dtsi includes this file, enabling ethsw in the
default RZ/T2H and RZ/N2H EVK DTBs.  Both r9a09g077m44-evk-cn15-lcdc.dtso
and r9a09g087m44-evk-cn20-lcdc.dtso apply on top of those DTBs and mux
P11_0 as LCDC_DATG0 via du_pins in rzt2h-n2h-evk-du-adv7513.dtsi.

Because rzt2h_pinctrl_pmxops sets strict =3D true, pin_request() fails with
-EINVAL for whichever of du or ethsw probes second, regressing both LCDC
overlay DTBs.  Should both LCDC overlays disable ethsw (and its gmac0
conduit and switch ports), as they already do for other conflicting nodes?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220709.1699=
70-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D7
