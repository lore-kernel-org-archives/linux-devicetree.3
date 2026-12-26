Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253267;
	b=SSgdi5NC+fXKx9EoO9xlTewbpRX/EjZ8gwjNbN5Fmzn0lTg2kj3UC1u/ZZuzMvilMmEP
	 rxFRWVptx2IzY4Yd0oR8pRCVKIn3p6NhcEud9dizW0Cyf1nRiR0khcX0irucPPBXf9gq5
	 BDbl016ZPfcWgM1ms7ay/VB6N2UUNSD40+hSgWU4UIAUlGL1YnCw8m/eKc3cuUtgYi0XZ
	 e2E90SrCXVhyo++18r06HRSfaKyrY2yV/nepZqfHwCLKluO0WwgL6gOCabe0NQ6XPPRTk
	 WVxTl8C7iaqkv3fwdZWCgNRMQUajpGJH+s2a8R/NMZ9CAM/BUrgQUzy5mDU5TItzrnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PPVbWeocdT4dY7gVxlRx1flaz7hyoTXgQxZg+UTwbVw=;
	b=3TdDVvwO73Bq9bnFdCknILef/i4ZuriOrLJk1CZK5oeP9k/7W1pCtov0pQkEC8OzW+3f
	 QdUqFQSCbabKjxo9yMMZ8wZlUAvz73NZlI6WrtXvPMbRPYMOL8SDChlxwHVapTGLMC6lm
	 KW8PdnFKJiJ28ibuBtbp4C9OqQ2ns2Stqpb4Yu3hNvQ47WVT+TBEnAawipQ31+xgLii6x
	 AD9wcTw1pKJyceGWImNKo90z5SF88Tij/48LRu2GWHVgCAnSLBrQgi8dlK+ZACZOzQH4w
	 LcDhssrGAIycmiNZXCFv1HXLpSA2eWNsrfj5h3GwqQOZFsn2aYSeFcPU570zUjXQGOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkWkaJAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D78606A321
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkWkaJAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A56CD1F000DB;
	Sat, 26 Dec 2026 02:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798253266;
	bh=PPVbWeocdT4dY7gVxlRx1flaz7hyoTXgQxZg+UTwbVw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AkWkaJAt7qb7XW3/nyDQgwQBe1ldt9wKrQBA+FU2Kh7462s6MxxSv/AP51saVkIXy
	 dkbhy/Ii8LOP/x4L2InT88IkECDSanwDA7NUMRwUWeAKLH2qE/TMAU3O8g/WQHB/mR
	 9C6a0IP92Y0xqezENFTMUaSDnCl7JkcSu0/3wtnynV0NzvgWK9N9ujp2dsd64TffLh
	 t64gU+XbjHwjds643nsC6KJc3/UO733zg7iyPz1DIH0tSX9Kd80c8lyOoevQdfpxhG
	 HqsZqKuqIjOeWDMu0Lwr4aXcp4zuL7Mjax0999sfgb+VFX8Q5fMAEsEW2pa7bMeB00
	 iz34MBddevxkA==
Message-ID: <sashiko-outbox-288611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC net-next v21 3/5] dt-bindings: net: dsa: motorcomm: add
 YT9224 support to yt921x schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225024717.3956627-4-kyle.switch@motor-comm.com>
References: <20261225024717.3956627-1-kyle.switch@motor-comm.com>
 <20261225024717.3956627-4-kyle.switch@motor-comm.com>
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
Date: Sat, 26 Dec 2026 02:47:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: dsa: YT9224 example omits phy@4 on internal
  mdio bus
--

commit b72e91c7bb333da44d495a84166c68811eee049d
Author: Kyle Switch <kyle.switch@motor-comm.com>

dt-bindings: net: dsa: motorcomm: add YT9224 support to yt921x schema

This commit extends the Motorcomm yt921x DSA switch DT binding schema to
cover the YT9224 switch and adds a YT9224 example.

> diff --git a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.y=
aml b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
> index 93ba5b181205b..bcdceb984e17a 100644
> --- a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
> +++ b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml

[ ... ]

> @@ -188,3 +195,91 @@ examples:
>              };
>          };
>      };
> +
> +  - |
> +    mdio {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        switch@1d {
> +            compatible =3D "motorcomm,yt9224";
> +            /* default 0x1d, alternate 0x0 */
> +            reg =3D <0x1d>;
> +
> +            mdio {
> +                #address-cells =3D <1>;
> +                #size-cells =3D <0>;
> +
> +                sw_phy5: phy@5 {
> +                    reg =3D <0x5>;
> +                };
> +
> +                sw_phy6: phy@6 {
> +                    reg =3D <0x6>;
> +                };
> +
> +                sw_phy7: phy@7 {
> +                    reg =3D <0x7>;
> +                };
> +            };
> +
> +            ethernet-ports {
> +                #address-cells =3D <1>;
> +                #size-cells =3D <0>;

[ ... ]

> +                /* Internal PHY ports 4-7 */
> +                ethernet-port@4 {
> +                    reg =3D <4>;
> +                    label =3D "lan1";
> +                    phy-mode =3D "internal";
> +                    phy-handle =3D <&sw_phy4>;
> +                };

[Severity: Low]
Is phy@4 missing from the YT9224 internal mdio node?

ethernet-port@4 references &sw_phy4, so this example fails to compile
standalone.  It only passes dt_binding_check because all examples in the
schema share one DTS label namespace, letting &sw_phy4 silently resolve
to sw_phy4 from the YT9215 example above.

Adding phy@4 here will also need distinct labels (such as yt9224_phy4
through yt9224_phy7) to avoid colliding with sw_phy4 in the first
example.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225024717.3956=
627-1-kyle.switch@motor-comm.com?part=3D3
