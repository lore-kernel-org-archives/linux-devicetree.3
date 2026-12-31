Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728836;
	b=5OpE+RWiB6amdmrgGZ8YYQXAEvq5Hy6UjU2R83cNBgGZbu3XH2a35N/Ciw7TLWcEvnrt
	 DgGpoZfsW7YBAyYPkMXBVLJDa271xSirgh32zzZMzWjXHjB2g6qYUyqs3XY/NjuGTepDs
	 A3w41C7fGOIvGYmP2QTsgmQr02DtIDO0MPxp2MDSWCa/TiOp7LR35D6kxWsdobsLvg2WG
	 zm9aIXv9d4H/vJIZyiq4zyFnPpATYd4HKDrI4O/q6i2sKXmKCS0o5uMELyTwZkOuDTmd+
	 0GHWnlyZmHosMu5Nv2au3QFKr0hBvN7QeipLBa1py6tustjlrMWns9Lg0moV+I45CVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kdE4z8XOsq1cP8r3EBRwBGew0lKQiclYAyFMF1QMW4Y=;
	b=iknxMih7yo84wlcGLs8BaVN8m4qyh4tr4IYuXxgX/aFs1+x1ULGimPTSxqqOBJA14sFe
	 ipdeh8JCMw6wBD37l3rDSIwFBlnopoKKV0jpfSbWRqcPP/1mgBOrgp7BE5LRGzWb7GfaA
	 PURqRuvdX2qvtIdZBKf93dFIczdyXHCD9KK1bQ49sqxDf+4yP5gV7W2qQmMvzs0T22JmK
	 /uUQR3ENb2FV0FYuTIqrzQM3PrguOc30hb69+1VUW0AWA0d77+FuyWeykkUH79iFBGQ32
	 0YlTgvAC3YSGzpz3yy68cuyjuN0JrxIWKt/JmvfLf7OqkopO5omqp9lC7Guz08/oXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2zgja0c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74309606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2zgja0c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D098C1F000DB;
	Thu, 31 Dec 2026 14:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728836;
	bh=kdE4z8XOsq1cP8r3EBRwBGew0lKQiclYAyFMF1QMW4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M2zgja0cQwsMmSqRj3df1VhBjmgUo2/LxwljF+Tkf/YZGus0q54KnRSDUn2rYPYpB
	 ELys0MCBfcyPPOKMPr88l8uY6nLCfob/YPG7YjpCNyFcBT0652XVevPJZSGgMAlmhN
	 wfHa8YYO6eWeXHQ9ptnXeldVgu1gNziI+gJIH8t610m9wwJ0zbsQBR/ptu0do/NyH4
	 dEiE6URGs7pUcNULSIAqzrZcrgZ7JKVtPDM1H3QJOuVgedigg/mw4m1Wt/b8cuF6p3
	 nhH4aIdRq4K7K6gupy6E6CctwvhHVvEiRnesyfUr8eQZ6Y96S2CMn+6UljidZL6er/
	 VW9Gqk70BBgyQ==
Message-ID: <sashiko-outbox-294025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] dt-bindings: iio: dac: adi,ad5758: add AD5413
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruce Tsao" <bruce.tsao@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-ad5413-upstream-v3-2-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
 <20261231-ad5413-upstream-v3-2-cdb880ce3280@analog.com>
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
Date: Thu, 31 Dec 2026 14:53:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: dac: unwieldy per-compatible conditionals for
  adi,ad5413
--

commit 1d9dc4a92d6b6dcdcdd532a082d98e63c460e493
Author: Bruce Tsao <bruce.tsao@analog.com>

dt-bindings: iio: dac: adi,ad5758: add AD5413

This commit adds the AD5413 DAC to the AD5758 devicetree binding, introduces
adi,ch-func and per-compatible schema conditionals, and documents the
interrupts, ldac-gpios, refin-supply, and reset-gpios properties.

Link: https://lore.kernel.org/r/20261128235457.525425a5@jic23-hlaptop

> diff --git a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml b/=
Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> index a9b040ac3dee1..dbf08e3939582 100644
> --- a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> +++ b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml

[ ... ]

> @@ -119,19 +151,36 @@ allOf:
>    - $ref: /schemas/spi/spi-peripheral-props.yaml#
>    - if:
>        properties:
> -        adi,dc-dc-mode:
> -          enum: [1, 3]
> +        compatible:
> +          contains:
> +            const: adi,ad5413
>      then:
>        properties:
> +        adi,dc-dc-mode: false
> +        adi,dc-dc-ilim-microamp: false
>          adi,range-microvolt: false
> +        adi,range-microamp: false
>        required:
> -        - adi,range-microamp
> +        - adi,ch-func
>      else:
>        properties:
> -        adi,range-microamp: false
> +        adi,ch-func: false
>        required:
> -        - adi,range-microvolt
> +        - adi,dc-dc-mode
> +  - if:
> +      properties:
> +        adi,ch-func:
> +          const: 1
> +      required:
> +        - adi,ch-func
> +    then:
> +      required:
> +        - avss-supply
>    - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: adi,ad5758
>        anyOf:
>          - properties:
>              adi,dc-dc-mode:

[Severity: Low]
Should adi,ad5413 be documented in a separate binding file (adi,ad5413.yaml)
instead of sharing adi,ad5758.yaml?

Five of the six vendor properties are mutually exclusive between the two
parts, leaving only adi,slew-time-us shared.  Combining them expands allOf
into five interlocking if/then blocks to disallow properties per compatible
and split the avss-supply and adi,dc-dc-mode rules.

A single schema also forces reset-gpios to document opposite logical polari=
ty
conventions depending on compatible.  Splitting adi,ad5413 into its own
schema avoids these conditionals while keeping both devices in
drivers/iio/dac/ad5758.c, matching other IIO DAC bindings such as
adi,ad3530r.yaml / adi,ad5710r.yaml and adi,ltc2664.yaml / adi,ltc2672.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ad5413-ups=
tream-v3-0-cdb880ce3280@analog.com?part=3D2
