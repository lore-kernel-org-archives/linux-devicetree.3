Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631944;
	b=oHC5VCR+7Q+jVROatWEzpW/RgKhR+bxIGBmsCraP2SSEQjnEEBrjWn/qYUdWzfASDhit
	 wuHBEo/ym3k1yMAB0j69hb8RgoE/I50uR2dxTxdr/VJaXqLQq+phk1iio95lwVa/HzYPK
	 xchKz1TH2ElYCl2tGV3KB5DBaYK3UMsRJs/smLb3C4yGk6XEw4yMLKMZ5v2RB2T7zsUlG
	 WYmXiLC9TEPvySC1UNkzKoZODL8ej+gFq3mzZ6LlDNJfk2zuZSbAt8hOlbqpM8FGJ8tIu
	 c9Ffap2GBat753k/xqs3BiqPoQSX6ANvUP1ejHQHLkZ+YIV/5m6deg0F63+PYi6vUkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oj5yhoc6h9fy19pZbA55ewHZlAnwVDPXuejHUaj2HxQ=;
	b=U/LumuINLB7V9jI74OjaoOwvvZl51vKu5DkqAfYc3hvaCpOztC2r0JzBIQWuPK9HrIiv
	 ZlJ9DxFvTVrxihVtUPQM6TpV7Ik5smxm6G3Qst/JavnoUrrY2OlyAfYuCqFAMVPDxBIVp
	 FTW/C2aNarc+15QI/XAGfHsIUYjVsaT1yZsrerMTl2TkfI7g3xotmYjtyhQIXSqyiKuMq
	 OrrExc9h6zwx+7gYVszT28UXw0n47Ch9OPOCSXp+ZTacjYRh/dvGnJGkfXqr1iFntuL2C
	 ayQ+H2eFOJEUHSBLEzlYQDhzWOEBQOo3QXeiSdGpb/dAZqEmP1SQKL14Y3rMLg7ks5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5zpxbem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B05606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5zpxbem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CFC31F00936;
	Mon,  7 Dec 2026 08:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631944;
	bh=oj5yhoc6h9fy19pZbA55ewHZlAnwVDPXuejHUaj2HxQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X5zpxbemLE1fSoaT9XoiTio4F2/fF5S6gpuldwKsvO1g07Y0/CHrB337zY9DH7upP
	 iDtkxF8cCeHMCzrawci11qPLeQGs6rRwSPiFK4mHvS13htmvs/zK8M0qb+NClJBmsk
	 jKa30D91gSygXEcQqrZ2wk6Hb3VF2BZa2FuP8w2ibv7sELzxVdbKu5Mm3VKns4lKqj
	 j3dCJsQlGOfJMRQMqpCJpxp5EINIyN8/Qzhaa+u5q3trSRd2+LBNKgl0FB7qoxp4ol
	 LIFW8CB5Oj+RoQB2quUHLR3XIIc4ee7FVWrObZHu2cJu423OyTR1byMQW+GghOimnL
	 CqeFp0F9B254Q==
Message-ID: <sashiko-outbox-253561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 6/7] dt-bindings: thermal: loongson,ls2k-thermal:
 Add compatible for Loongson-2K0300
Reply-To: sashiko-reviews@lists.linux.dev
To: "Binbin Zhou" <zhoubinbin@loongson.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <2bcffb888b90074b7202115a3aa078216f1388de.1796630519.git.zhoubinbin@loongson.cn>
References: <cover.1796630519.git.zhoubinbin@loongson.cn>
 <2bcffb888b90074b7202115a3aa078216f1388de.1796630519.git.zhoubinbin@loongson.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:25:44 +0000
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
- [Low] dt-bindings: thermal: loongson,ls2k-thermal: 3-space indent in
  example
- [Low] dt-bindings: thermal: loongson,ls2k-thermal: wrong property
  order in example
--

commit 31bf223564205f7015d4c062c04497efd703fec4
Author: Binbin Zhou <zhoubinbin@loongson.cn>

dt-bindings: thermal: loongson,ls2k-thermal: Add compatible for Loongson-2K=
0300

This commit adds the loongson,ls2k0300-thermal compatible string, the
loongson,chipid syscon phandle property, and an example node to the
Loongson-2K thermal binding.

> diff --git a/Documentation/devicetree/bindings/thermal/loongson,ls2k-ther=
mal.yaml b/Documentation/devicetree/bindings/thermal/loongson,ls2k-thermal.=
yaml
> index 79e691b08341c..d312e27737a20 100644
> --- a/Documentation/devicetree/bindings/thermal/loongson,ls2k-thermal.yaml
> +++ b/Documentation/devicetree/bindings/thermal/loongson,ls2k-thermal.yaml

[ ... ]

> @@ -69,3 +95,14 @@ examples:
>          interrupts =3D <7 IRQ_TYPE_LEVEL_LOW>;
>          #thermal-sensor-cells =3D <1>;
>      };
> +
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +    thermal-sensor@16001500 {
> +       compatible =3D "loongson,ls2k0300-thermal";
> +       reg =3D <0x16001500 0x30>;
> +       interrupt-parent =3D <&liointc1>;
> +       interrupts =3D <20 IRQ_TYPE_LEVEL_HIGH>;

[Severity: Low]
The properties inside thermal-sensor@16001500 are indented by 3 spaces
relative to the node header instead of 4 spaces, which fails
scripts/dtc/dt-check-style.

> +       loongson,chipid =3D <&chipid>;
> +       #thermal-sensor-cells =3D <1>;
> +    };

[Severity: Low]
Should #thermal-sensor-cells come before loongson,chipid here?  DTS
coding style places standard properties before vendor-specific ones, so
this order triggers a property-order warning from
scripts/dtc/dt-check-style.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796630519.gi=
t.zhoubinbin@loongson.cn?part=3D6
