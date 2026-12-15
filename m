Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299979;
	b=BeBtPjkPz/jfPu69JbG8PA4b9gazQZCeniDjOmxd+dyhRJlbOug674W5VE+ijN8XC3th
	 aGqBf5fdHiZ1Ir9toXGJJEt4Em/nMC7gROkp0iAiR7bdmzfMV5v/qbNLLp820bmqlbg9c
	 6nWMsVX7GNVdXvVF5LrbSmJA2KjntGpV8fxIQ21FTSF1IrSEBA4Lyv4UdR5rFkWxU5cYp
	 ZVMdwEquBXp4f3Tus1mHjQ/ocpeBL7mAflmHRewHoiTd89IaKPz1vz9hiuwGXgYITs+Lr
	 b9kMg22wZx4DxQZp9YxJFajQRoQyQS5kTRMfmZAv1JWTQ0AAg01g8wJPlH1eEx4vgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UzZOO8hlqBHkz1iCPtb04wrIu91ChsZ8YOOsa0sfZVA=;
	b=bIinixiUoT3w2jBI6/lDO4se1lUxkj9cpYMAud4drUD4X0pBCYUvzHBfo3pv2+sbp2Yz
	 TxgbRt8ibcWHaCeGy5x0P3YATaEsNOEGOqgi2NAxSmfbs58kj9+TgaYSck8vUwpjZaEuM
	 i/F3ecmdwIoGHJekHgHAUFYILUiGun4I59Z/H2iAI/Wxw7O3XSs8H8478xi8Rd22Tquc9
	 6yDEKM9hr8g0/evCutty3/yH2TYB89Nckf7XN+RDmFcrEEy+UjAUVOz+7CPCByxpWyu6D
	 hw8FBV56cdl5dbqC2lHFnD8YxwJLJDUDc+JU/Wl8yzmcK5YemP7P7brIRXH3S/vuVrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXnA7HTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9882F606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXnA7HTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EAD41F00936;
	Tue, 15 Dec 2026 01:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299979;
	bh=UzZOO8hlqBHkz1iCPtb04wrIu91ChsZ8YOOsa0sfZVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hXnA7HTDsyuOnG+Ni/lx7ZdnBjwSEqP4taTec/RFjOARnym3s01eJhZ4QtfDND3LP
	 dt65M6E3nFOOUro6463fNG9XcpoMsatW/nCCKzuS45dBEuUp+TnCQg21wwgsBkqbD+
	 mtefiMDIsvS7iWpBoUxgWXcRh1kAZ9PBTxS6f2jp13+l06ouOF+CAj9lvfs1TtsK3u
	 Dg8uidb9bnVcmZYKXxiocQNfNBsEF4K8/ACtpm6RTTJCgUPSBCx0t3eMWJTaaoy15+
	 O8FCMzDtXQZ+wwX5u7jSQyWo8VS/TC5TkjADiSJmsMV/9TCRoTffvB/7FnV4D2+FHf
	 q39PTGTSxdouw==
Message-ID: <sashiko-outbox-269806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 1/2] dt-bindings: net: airoha,en8811h: add
 AN8811HB and airoha,surge-5r
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiting Lee" <weiting.lee@airoha.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214015912.4000720-2-weiting.lee@airoha.com>
References: <20261214015912.4000720-1-weiting.lee@airoha.com>
 <20261214015912.4000720-2-weiting.lee@airoha.com>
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
Date: Tue, 15 Dec 2026 01:59:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: net: deprecated pnswap properties allowed on
  AN8811HB
- [Low] dt-bindings: net: AN8811HB example reg =3D <2> contradicts 8-15
  range
--

commit 947807b5af6ed5d1642dc8ae7394bb7aa7dbed48
Author: Weiting Lee <weiting.lee@airoha.com>

dt-bindings: net: airoha,en8811h: add AN8811HB and airoha,surge-5r

This commit adds the AN8811HB compatible string to the Airoha EN8811H
PHY binding, documents the optional airoha,surge-5r property restricted
to AN8811HB, and adds an example node.

> diff --git a/Documentation/devicetree/bindings/net/airoha,en8811h.yaml b/=
Documentation/devicetree/bindings/net/airoha,en8811h.yaml
> index 0de6e9284fbc4..e5ecca0a8e6e3 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en8811h.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en8811h.yaml
> @@ -17,11 +17,21 @@ description:
>  allOf:
>    - $ref: ethernet-phy.yaml#
>    - $ref: /schemas/phy/phy-common-props.yaml#
> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              const: ethernet-phy-idc0ff.04a0
> +    then:
> +      properties:
> +        airoha,surge-5r: false
> =20
>  properties:
>    compatible:
>      enum:
>        - ethernet-phy-id03a2.a411
> +      - ethernet-phy-idc0ff.04a0

[Severity: Low]
Should the allOf conditional also disallow the deprecated
airoha,pnswap-rx and airoha,pnswap-tx properties for
ethernet-phy-idc0ff.04a0?

In drivers/net/phy/air_en8811h.c, an8811hb_config_serdes_polarity() only
reads rx-polarity and tx-polarity, while airoha,pnswap-rx and
airoha,pnswap-tx are only parsed by en8811h_config_serdes_polarity().

Because deprecated: true does not reject properties during dtbs_check, an
AN8811HB node specifying them validates cleanly while the driver silently
ignores them and leaves SerDes polarity unconfigured.  An else branch
setting both properties to false would prevent this.

[ ... ]

> @@ -62,4 +77,9 @@ examples:
>              reg =3D <1>;
>              rx-polarity =3D <PHY_POL_INVERT>;
>          };
> +        ethernet-phy@2 {
> +            compatible =3D "ethernet-phy-idc0ff.04a0";
> +            reg =3D <2>;
> +            airoha,surge-5r;
> +        };

[Severity: Low]
Is reg =3D <2> valid for the AN8811HB example?

In drivers/net/phy/air_en8811h.c, an8811hb_probe() documents that the
AN8811HB PHY address is hardware-strapped to 8-15 and creates the
companion PBUS device at phydev->mdio.addr + EN8811H_PBUS_ADDR_OFFS (+8).

Leaving reg unconstrained for ethernet-phy-idc0ff.04a0 also allows
addresses 24-31, where the PBUS address exceeds 31 and causes
mdio_device_create() to fail during probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214015912.4000=
720-1-weiting.lee@airoha.com?part=3D1
