Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794679;
	b=UhfrgeBvRfSlry3R023qhrV4UQzRBI0yUHdmCM95EDCIBXcH9++8Wq6lWNVlghyy7J9G
	 Qyj2a/03EwHOh/pCoH4L6ZmbeAI4rO9bAhWezPtkHEPGE4qYcUNZwAboUyaclVBsxdcKY
	 6SQEBH8s0slUx+iVxMZxruz5ICLt4VTQC8XqWIRBrD+dNdEQLX51LPLnW+Ut6N6on2a90
	 MPnQc4NmuReBLLiVn0U97poprDKgeZCRn+T+riQTYSUoJ8/7H88sZpCiyOo3R3v2w5Hfa
	 tnN/UQdEueMBx0Xrtr7yXY/SJ8OYiZDysvCvo9nKYQAmvGrbvm27E39/NNoxt6usRmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OOASPsR4DnnFM0hWyVBiOC6nQ4Klsv7H2L5Y0647iYA=;
	b=Q4iBfV5SnZsqd1OcabGnMIIAtVJWQLntucuW6L/nSHE/FQ89Hc7tfJJ8k4GP09yn57Ol
	 gT20xPg0kamWkvxymauAX+bktIbDXKfH3UU7QkYYRukytmZzPY0NZGtdqFJoDuGRxtehL
	 nqJ0TnVTpDNBKmJLWKvTBUZT17K0Mo6EWEoFn/q/33L16vt/RDofrVzn9yurZrAOLk8v0
	 F81J1TvQFUSXQbt1Q2AawJLtersuVEXvYfmU88dKAz9gEmKNHN4V6oa9r2YJF6OJVnSUy
	 Yvaj2pimALmGRgCY6fBaP93iHrMnm2RyFeuJcOHHbYY5keGdoDhhl1U+K+5BQNAQDGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0qkVKwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE62D606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 09:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0qkVKwq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471CE1F000C4;
	Fri,  1 Jan 2027 09:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798794679;
	bh=OOASPsR4DnnFM0hWyVBiOC6nQ4Klsv7H2L5Y0647iYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T0qkVKwq5jFRU3CLFw5cHQov3UAakFPVGSJWfcMI9EmGSj2tOcaUQXawnuKuIO0NQ
	 3Gitc9pU1sponvM91p3H1SoDQcb1t6A/uekw4cQ+1MR0VaqqvYNK7jSEUAsbaqMhwd
	 oSxCQBFRay0m01rpi8s++/nxRS8zP6Wg6usezBmT85gAbgPjVWpmslyu1PCOHKWsCn
	 kOARo84t6VPzNsTio3Zr6gWJF326THtOAg+QRwlUACtQ0MH+nMQ7eLKWeaXtsMv+Qv
	 yHjhtEtVWNc1ROUPUeAEtoNxKJlpcPg+zy38iKNiGTLQyPiitMaz6uZ1INQaGKV/sj
	 9AkKtEIla6Ifg==
Message-ID: <sashiko-outbox-294609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC net-next  1/4] dt-bindings: net: Document Motorcomm YT8824
 PHY package
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231091050.539312-2-kyle.switch@motor-comm.com>
References: <20261231091050.539312-1-kyle.switch@motor-comm.com>
 <20261231091050.539312-2-kyle.switch@motor-comm.com>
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
Date: Fri, 01 Jan 2027 09:11:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] MAINTAINERS: new M: entry in MOTORCOMM PHY DRIVER without
  maintainer ack
- [Low] dt-bindings: net: hardcoding unnamed switch MDIO map under
  internal mode
--

commit 03f760a99e061be475a6f00ee0cc166b922f7ed1
Author: Kyle Switch <kyle.switch@motor-comm.com>

dt-bindings: net: Document Motorcomm YT8824 PHY package

This commit adds the DT binding schema for the Motorcomm YT8824 four-port
Ethernet PHY package and updates the Motorcomm PHY driver section in
MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml =
b/Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml
> new file mode 100644
> index 0000000000000..688cc945b1986
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml
> @@ -0,0 +1,113 @@

[ ... ]

> +  motorcomm,package-mode:
> +    description: |
> +      PHY package can be configured in 2 modes:
> +      - internal: YT8824 is embedded in the switch, using
> +        an internal interface to the MAC. The member PHYs are
> +        fixed at MDIO addresses 4..7 and the shared top
> +        extended register block is at address 9.
> +      - 10g-qxgmii: YT8824 is a standalone external PHY,
> +        connected via 10G QXGMII. The member PHYs start at
> +        the base MDIO address and the shared top extended
> +        register block is at base + 4.
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum: [ internal, 10g-qxgmii ]

[ ... ]

> +allOf:
> +  - if:
> +      properties:
> +        motorcomm,package-mode:
> +          const: internal
> +    then:
> +      properties:
> +        reg:
> +          const: 9
> +      patternProperties:
> +        "^ethernet-phy@[a-f0-9]+$":
> +          properties:
> +            reg:
> +              minimum: 4
> +              maximum: 7

[Severity: Low]
Should the fixed MDIO addresses for internal mode (member PHYs 4..7 and
shared block at 9) be tied to the generic motorcomm,package-mode =3D
"internal" property?

The binding describes an unnamed switch's wiring rather than a property of
the YT8824 itself.  Hardcoding reg =3D 9 and child reg 4..7 under the
generic compatible and "internal" mode prevents any future switch
integrating YT8824 at different MDIO addresses from reusing this mode.

Consider using a switch-specific compatible for fixed switch wiring, or
avoiding fixed address constraints under the generic "internal" mode.

[ ... ]

> diff --git a/MAINTAINERS b/MAINTAINERS
> index f5981fa3d82e4..c998e9ed4fb20 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19016,8 +19016,10 @@ F:	drivers/net/ethernet/stmicro/stmmac/dwmac-mot=
orcomm.c
> =20
>  MOTORCOMM PHY DRIVER
>  M:	Frank <Frank.Sae@motor-comm.com>
> +M:	Kyle Switch <kyle.switch@motor-comm.com>
>  L:	netdev@vger.kernel.org
>  S:	Maintained
> +F:	Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml
>  F:	Documentation/devicetree/bindings/net/motorcomm,yt8xxx.yaml
>  F:	drivers/net/phy/motorcomm.c

[Severity: Low]
Should adding a new M: entry to the existing Motorcomm PHY driver section
be split into a separate patch with an Acked-by from the existing
maintainer?

This dt-bindings patch only adds motorcomm,yt8824.yaml, but the M: entry
grants maintainership and netdev patchwork bot permissions over
drivers/net/phy/motorcomm.c and motorcomm,yt8xxx.yaml as well.

This patch should only add the F: entry for the new binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231091050.5393=
12-1-kyle.switch@motor-comm.com?part=3D1
