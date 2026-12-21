Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841171;
	b=jNtrIoOWCVTH+R4X8nBm1nCSY1uPJv/sh1tZpWC4N4ekkip0H7aLRIwaTzUICrf1shwL
	 FgIbci3MlfWiO9JTWffu+KzB2NGCppZtuBiIzEzJU+L3zaRcxtoFE0zJ7ghejJPApcc09
	 PmbJgqgP/AmrrGUNyJ+6Qgf8KJP8MKzhhSQRbh9G9Z657GBzeKWEiNm58fnxyxJ3vtc4s
	 T0QPFoPeTdY5+iFMhvDPBeoY0pnakWi1HOfCX6D2siuAOi4Jzq3PeLU5feplw01Wc7F1i
	 n7sOAWGUkacyuNkICDNcJfD13RLVeo5cAIJQ0UIrcOnvpoHRisFhFdynPZ5vp1lMcwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841171;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=80TcQYULA//jBFUva9aCm9bF+FfNsgqcLbZcwVOyr68=;
	b=h9e0ERFYDNdrmTfkBmqeGaYTLUPl89Qbone9XmHOlHfjnbJilZ40NWmn7XHEMghYzUv2
	 OIG5iZawcj/OKq/KSo0egqzkoFwnLAvWpT9yxX0b6GP7pbFyFvxdzXdE5dwSbZgSRjEK9
	 KEtkaKSHYSdwjx6DfzZB7fz8v1cJvk3SI15Y5cdloZWtPnBXpbRYo2jpwDUJ+Bs//f8Vv
	 vkyowjOB7Bys4KPbQO2X4FrqNJcWFhBj6ehJ0uHNVyw9TIhKSTVJgL7045lUutdwUPSrc
	 DG/A96YM8bVP/HVAz9DP+5QItT/BZVnUnQ4/rRWGReEZJk8cboE0sC2sIok7tZY3E/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoC1TG+s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FEB606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoC1TG+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74FB31F000D9;
	Mon, 21 Dec 2026 08:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841171;
	bh=80TcQYULA//jBFUva9aCm9bF+FfNsgqcLbZcwVOyr68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RoC1TG+syJ/ssqXGkaQk8xYZus/fZp1BZJAddrVcikymjvTvzn+hhXbQqXNjDq/F1
	 /4Vs2XYkidg3lMDAZmaqF8Nn0upnWvYRrvD1sFMm7k7uLI+/tWTd9wRVn/u8pTQnRx
	 /mWbLs4GdDNjB+DwVMaw5KZHNHIG/PA+q4hjkrdLo6TfQ5D4II+Rob689pDsJX2Bk+
	 0Z03y3XISPm0iOU5pqSJ9NkP4H9EkV1dP8MSk/mnusgo7pnZnzbv2blk21A/CTsRaI
	 DwHbTvhNxQvynEgzh8JWEoCyoxRGOlP2ylRlrBRA+S2lccj7ZbzSC3CFL9tj7ALJ4Q
	 HbcNU/YF2Hi1g==
Message-ID: <sashiko-outbox-281197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] dt-bindings: power: supply: max17042: Add a
 temperature io-channel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-max17042-v1-4-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
 <20261221-b4-max17042-v1-4-90ae61a26cc5@enser.io>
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
Date: Mon, 21 Dec 2026 08:19:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: max17042: missing dependentRequired for
  io-channel-names
--

commit a4fb7ecb1636cdc39efde0eac27615a481d4aad3
Author: Erik Peterson <emcp@enser.io>

dt-bindings: power: supply: max17042: Add a temperature io-channel

This commit adds optional io-channels and io-channel-names properties to
the maxim,max17042 DT binding for boards that measure battery temperature
through an external ADC.

> diff --git a/Documentation/devicetree/bindings/power/supply/maxim,max1704=
2.yaml b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> index 2d9bad1c658cc..19e509f52bc96 100644
> --- a/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> +++ b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> @@ -43,6 +43,15 @@ properties:
>        Resistance of rsns resistor in micro Ohms (datasheet-recommended v=
alue is 10000).
>        Defining this property enables current-sense functionality.
> =20
> +  io-channels:
> +    maxItems: 1
> +    description:
> +      ADC channel that measures the battery's thermistor, on boards that
> +      wire the thermistor to an ADC instead of the gauge.
> +
> +  io-channel-names:
> +    const: temp
> +
>    maxim,cold-temp:
>      $ref: /schemas/types.yaml#/definitions/int32
>      description:

[Severity: Low]
Should this binding add a dependentRequired rule requiring io-channel-names
whenever io-channels is present?

Without it, a DTS node that defines io-channels without io-channel-names
still passes dtbs_check.

In commit "power: supply: max17042_battery: Read the temperature from an
io-channel", devm_iio_channel_get(dev, "temp") returns -ENODEV when
io-channel-names is omitted, so the driver silently ignores the ADC channel
and falls back to the gauge's Temp register.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-max1704=
2-v1-0-90ae61a26cc5@enser.io?part=3D4
