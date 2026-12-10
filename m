Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925046;
	b=ylQPRPt76U2/ItgcCywlwsgfAaMcQTqz3TIRdBw9Blagb14/1HNbygjyG1QmN1sMyME9
	 nVibq2OaMuXFIx1Bd0FCaN/AOc8JC5rO5l+y2obLhQtYKqZ1IbopWx2NJ7r5jDeUGEtbF
	 Nu0DrODuWuiIMCkFPI5OYC784zVaT9xPUcSZyso3YXOt6yE3hEheVOhLMNENo4xHzoZ9g
	 oovvQ6OWie72b2X62DcnxyGuz7+cPxRZ3O6n3VJHyzxcPpiERgmuq4S81V4vCHhUFrL/w
	 zNTEQMTDQqshx8jviAPmO3wbzEDSUe4AWztWRaX62go6NJf21MV5M0q6HVr1nCfGnMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NKfJ15zrY0yMGDD4kQu6rCtdHwZEKjvHemOROwhwft4=;
	b=cZPfgZzTAj/2y9P2JXJIvkTallz+oSUNXzeWeKBDGVS3vSfy1I/mgH7vE0vXafg0zJbY
	 2YUFkZy8tvpvtAyrBEIw5c05vl9CSRQGYj6385RayKP8VeK9VSDOKSGCT1kZ96ZCbPnih
	 6K5PAl1w0DKo+3gz7EEdCnXI5n8NiLF3ujyN3s/e/uFkeIZAH1EnYyAr9K6a2/Hm0jVg1
	 xLYRuKCHtX3Q3MuuK/pfpj+9L/JAFbCF3mnqSgLBmsMWnu4fBMtsQtjLcj55pxHIf03Vd
	 Rjy/t6eBdwaou+KW1RAdMWrdr2Le5EjTxK1BnfQIxftQquinb6nv5v6u9/21nwfaiyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PShtoeG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18A4606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PShtoeG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196B61F0092B;
	Thu, 10 Dec 2026 17:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925046;
	bh=NKfJ15zrY0yMGDD4kQu6rCtdHwZEKjvHemOROwhwft4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PShtoeG2iOKSRTxYQpby64HV43dQ3DssAXKHMSh4k+7odnm3LvHUURKe/2DkJKlx/
	 3RwqgC9N+U7OdqXUjgFoV/3bX9Umt27NAgdJ1FQTm+crNLPqveVEca/T3GN/9YX/GL
	 bfZReAA8ZWuSVir1RdY+UlgR24q8NfJP8sxC4ZReN5pJVTJc90KnuD761o+xaSlE7m
	 ZzSj4jzfEbm9F6zyWEeE4mRZV0z97VfiAEDFjE2p44wIZMTNxX0rAubTXDj96du/wE
	 y/4NO7W/5J3xIwQJaK2YuC5mpBu4ZVcdA5BCtNBUmgcPL8AhbBcwV4nYCYu+89E96g
	 qVWmXJI5+GckQ==
Message-ID: <sashiko-outbox-261781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: pcs:
 renesas,rzn1-miic: Document rzn1 resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Hendry" <khendry@reliablecontrols.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261209-miic-reset-consumer-v2-1-6fb77b895200@reliablecontrols.com>
References: <20261209-miic-reset-consumer-v2-0-6fb77b895200@reliablecontrols.com>
 <20261209-miic-reset-consumer-v2-1-6fb77b895200@reliablecontrols.com>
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
Date: Thu, 10 Dec 2026 17:50:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: renesas,rzn1-miic: reset-names not constrained per
  compatible
--

commit e33e36d1db2145472b4d172df2005268fe25fdfe
Author: Kyle Hendry <khendry@reliablecontrols.com>

dt-bindings: net: pcs: renesas,rzn1-miic: Document rzn1 resets

This commit updates the Renesas RZ/N1 MII converter binding to allow the
optional resets and reset-names properties on RZ/N1, adds tsrst to
reset-names, and includes resets in the example node.

> diff --git a/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.=
yaml b/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
> index f9d39114e6672..06cedcc372027 100644
> --- a/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
> +++ b/Documentation/devicetree/bindings/net/pcs/renesas,rzn1-miic.yaml
> @@ -52,12 +52,12 @@ properties:
> =20
>    resets:
>      items:
> -      - description: Converter register reset
> +      - description: Converter register or timestamp selector reset
>        - description: Converter reset
> =20
>    reset-names:
>      items:
> -      - const: rst
> +      - enum: [rst, tsrst]
>        - const: crst
> =20
>    renesas,miic-switch-portin:
> @@ -109,8 +109,6 @@ allOf:
>        properties:
>          renesas,miic-switch-portin:
>            enum: [1, 2]
> -        resets: false
> -        reset-names: false
>        patternProperties:
>          "^mii-conv@[0-5]$":
>            properties:

[Severity: Low]
Should reset-names and the first resets item description be constrained
per compatible in allOf?

Widening top-level reset-names lets renesas,r9a09g077-miic and
renesas,r9a09g087-miic nodes pass validation with tsrst, even though
rzt2h_reset_ids in drivers/net/pcs/pcs-rzn1-miic.c strictly looks up rst
and crst and would fail probe.

It also lets renesas,rzn1-miic nodes pass with rst instead of tsrst.  The
existing allOf if/then/else block can constrain reset-names (and the first
resets item description) to [tsrst, crst] for renesas,rzn1-miic and
[rst, crst] for RZ/T2H and RZ/N2H.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-miic-reset=
-consumer-v2-0-6fb77b895200@reliablecontrols.com?part=3D1
