Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701475;
	b=i+cP0HuXQXkUK6oNJBy7+/nrtJUBhCmawhEhiE5ew+SMwR4WcAOMdXi99QnPwTA3Umoq
	 3tULqLhNV3rJgZr8Di+utaSviwl4vSyOxo7EgU42Ep9ydRjOb9oMkbMTlRA4ppW1F7m65
	 CUPpqt6lY/vHBwbtX4DIE0/t+4j9MHF/2oGphJ5v5XES+UQsuWemQeU0db6r/ZyC2NnmM
	 ZBNUm9HmfRxZ3SGClYjeceFLvx+kN80WwV8jTHaOnzWZyvTdWeQeuosrOkAT7GcixUKK8
	 839nhIBPydQFFKd6W1oAiXljHImDvYg5gR72G/JaEvShY7mPvJBhbdJ6hNNWUZWst4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6DgBh/07bvPIMSTIuZdvy1C92jHYgBStjFET+7BZBNk=;
	b=knZ9BV7QMBmRLDSysMc4hSFc1Hy6KueQS3n/tIuS2mapQn86PHZ5yTV1rRXU+O1ePYlX
	 /hnbsT8YXbJw9GtqCRgYxGik9As3v9yLwh/y9CyGBFctaVREIjVkZ8c7kxp1a6kUvkotK
	 HGGN15Gv4IVAz59hQEYodYIKjZpuIP/TvQIyDq+01V/ZAXeqSIOmiwCRvbghPexRQQOje
	 QUYzusFOnAX572U6jHCLTtCdctmDsqXbYjxiueKTx72BJv8jgHIGY1imE8Y8BQEp1kHgK
	 ssBYBVsTPxBl0UROO+zlzbfkY3gfpxpZNbZM5yYSMkvVuD4jGFSN8nkV1JMkUycFXbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/l2A60a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DAA606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 17:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/l2A60a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C5D1F000D9;
	Sat, 19 Dec 2026 17:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701475;
	bh=6DgBh/07bvPIMSTIuZdvy1C92jHYgBStjFET+7BZBNk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/l2A60aAarO8iSEMtXf7BQm19U6TCCrPPDb+X35lCAkN/HxH1ii+qPJcLqbGNwIN
	 O/a6AJQriEzlSqLXMgYaldMJEgd5VUPUGUc5NCJVvuIaTl4Rlf9YGBzDMkVBS17Ue6
	 4lvctBAulXOn67P/JPB4Wq6HLxyI1jThje2KmW9Q2aZ88nufToHuDaIxSUh04zEoOJ
	 grEhgOmgFpYzmKVsoZwKRGOfR0zFrqKrrL9nRq2gaM4mNG+pEM1j90sMl+S0d5hapT
	 339/ltiY3BxQoRtPC3Zj8X6vBW/RsqeQIn8nTU/ekSUwRZi0Ss0tI6OgLUKQgqLF49
	 +DhQZYE5T8+2w==
Message-ID: <sashiko-outbox-279707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: iio: dac: adi,ad5758: add AD5413
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruce Tsao" <bruce.tsao@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-ad5413-upstream-v2-1-d4ec64d1431c@analog.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
 <20261220-ad5413-upstream-v2-1-d4ec64d1431c@analog.com>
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
Date: Sat, 19 Dec 2026 17:31:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: dac: adi,ad5758: contradictory reset-gpios
  polarity
--

commit b98c0892977902c9a1f8b2bafe3c362f5db52824
Author: Bruce Tsao <bruce.tsao@analog.com>

dt-bindings: iio: dac: adi,ad5758: add AD5413

This commit adds the adi,ad5413 compatible and its required supplies and
adi,ch-func property to the AD5758 devicetree binding, along with shared
interrupts, ldac-gpios, and refin-supply properties and an AD5413 example.

Link: https://lore.kernel.org/r/20261128235457.525425a5@jic23-hlaptop [1]

> diff --git a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml b/=
Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> index a0f2649129e0f..c4c7e5da4f97c 100644
> --- a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> +++ b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml

[ ... ]

> @@ -137,4 +207,30 @@ examples:
>              adi,slew-time-us =3D <125000>;
>          };
>      };
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +    #include <dt-bindings/iio/addac/adi,ad74413r.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    spi {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        dac@0 {
> +            compatible =3D "adi,ad5413";
> +            reg =3D <0>;
> +            avdd1-supply =3D <&avdd1>;
> +            avdd2-supply =3D <&avdd2>;
> +            avss-supply =3D <&avss>;
> +            vlogic-supply =3D <&vlogic>;
> +            interrupt-parent =3D <&gpio>;
> +            interrupts =3D <23 IRQ_TYPE_LEVEL_LOW>;
> +            ldac-gpios =3D <&gpio 24 GPIO_ACTIVE_LOW>;
> +            reset-gpios =3D <&gpio 22 GPIO_ACTIVE_LOW>;

[Severity: Low]
Should the reset-gpios property document its expected polarity, given that
the two examples in this binding use opposite flags?

The new adi,ad5413 example uses GPIO_ACTIVE_LOW, while the existing
adi,ad5758 example uses 0 (GPIO_ACTIVE_HIGH), and the shared reset-gpios
property has no description explaining the difference.

In drivers/iio/dac/ad5758.c, ad5758_init() requests the AD5758 reset GPIO
with GPIOD_OUT_HIGH and ad5758_reset() pulses logical 0 then leaves
logical 1, whereas AD5413 uses reset-gpio and expects GPIO_ACTIVE_LOW.

A board devicetree that copies the wrong example's flag will hold the DAC
permanently in reset.  Documenting the expected polarity for each
compatible under reset-gpios would avoid this ambiguity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ad5413-ups=
tream-v2-0-d4ec64d1431c@analog.com?part=3D1
