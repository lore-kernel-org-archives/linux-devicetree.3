Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423476;
	b=rVWMkGy1AtbWKzmbP1YmZGqkVw6DGJ/9UeCMCqQIwpWQr1cB910wijqY2uFCFQbmd9Ty
	 1IcbGGFANHwC4fRSkE7ctMZ6kx+rvpuNa9kUpWRf6snEZvBUss9akOhGB0DVLaemUZMxA
	 EJ2V1FRaeOOZgt5qjwsouqu9X0wJHj0FgxVPyqDoqy/tg/PZ3qw1OjizSj2CyIFLiH43x
	 wipQXYO3IiywnynhlMuPz+roREThfN03O9NcmHyA461ybEwYrNPpw8BTXu8P29eTsn7vu
	 AR1kQPYzgg/V33NW3jGQb8dD2qgiFwZsw5PuV4s4uiL2elu7FA/OI/8ghWpSOVgwJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q1dLJ2Duf6Pba03ZupvcTVP3V9dfM9RUl3q68bzvWH0=;
	b=arpWb6NG0bW7FC11bwoJ++fPWEhsYj7tqBbClFmxpiXAj6n3qcuMX/eN0KJUQ4nbb8iL
	 D9I5HxhRC79bLPmJFfVuBlpR6/jTOQcZ3EuOdNvXQEt0U4MAyYlXXpey++kmEAHc3KDKy
	 QD2XHRGBkQYXirmUxDd0MugjY6Lr9wXiI99/1QJDWskLDpC9lioudvs2ao698K7B9unE0
	 XAU9FemrbEQ6QbQ5y1F20Ut5k5nh6zvsWSPzCKUIEhw1AwU/wrkoU7EjJ1LNoX4voBJOk
	 nuCZuk9FhrL1xYHe6A4gLwz6GU0EtiDIwBy6fzdlZ2GmQipPTQQgqjFEZ9QX1gDRSbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsarACAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33878606A332
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsarACAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC2C1F00936;
	Wed, 16 Dec 2026 12:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423476;
	bh=q1dLJ2Duf6Pba03ZupvcTVP3V9dfM9RUl3q68bzvWH0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CsarACAqUzCDpDVO8d2UQNXI2GW97NFrqMRoxM+vmPi49RBR3jtHmPuSeo8EfeO7g
	 Nk176Sssww8+GWYAecWhxtzUvq/ci0TovSxd9H0H84VG4nb4ejzqaCNx3aEYiBcS3z
	 tjrenY7XRtjro0PDAkY6gFD/tMSkDf/nAtwpm02653jV7AwwSi1Q1IJ6w/RWdrnYHh
	 2cZakJeSPmdP3b2fyNnFzkjQmC5TIlAmMKqS+51k+6ZI7JkJzLbUYBBXbcv4E1lfGV
	 FP7xFXxrPtoZdGBMQQoYEsLTfBLTDP0hHKLiMbT1kfB83r9PlOLuupjn1At4nCJpbc
	 DC5gEk9gXLyog==
Message-ID: <sashiko-outbox-272998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] dt-bindings: iio: adc: add AD7793 and similar
 ADCs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TnVubyBTw6E=?= <nuno.sa@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-1-4c998810324f@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
 <20261216-iio-adi-legacy-platdata-v3-1-4c998810324f@analog.com>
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
Date: Wed, 16 Dec 2026 12:17:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: iio: adc: use positional items list for
  adi,excitation-pins
- [Low] dt-bindings: iio: adc: ad7793 omits spi-cpol and spi-cpha from
  required
--

commit e8f6785bbef895446c1ccd3c72f6d320bc82e36b
Author: Nuno S=C3=A1 <nuno.sa@analog.com>

dt-bindings: iio: adc: add AD7793 and similar ADCs

This commit adds a devicetree binding for the Analog Devices AD7785 and
AD7792-AD7799 sigma-delta ADCs, along with a MAINTAINERS entry for the
driver.

> diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml b/=
Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml
> new file mode 100644
> index 0000000000000..c5388e95030d1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml
> @@ -0,0 +1,228 @@

[ ... ]

> +  adi,excitation-pins:
> +    description:
> +      Output pins the excitation current sources IEXC1 and IEXC2 are rou=
ted
> +      to, in that order. The default routes IEXC1 to IOUT1 and IEXC2 to =
IOUT2.
> +      Both sources can be routed to the same pin, which then outputs twi=
ce the
> +      configured current. This is not allowed when
> +      adi,excitation-current-microamp is 1000.
> +    $ref: /schemas/types.yaml#/definitions/non-unique-string-array
> +    minItems: 2
> +    maxItems: 2
> +    items:
> +      enum: [iout1, iout2]
> +    default: [iout1, iout2]

[Severity: Low]
Should adi,excitation-pins use a two-element items list with per-entry
descriptions for IEXC1 and IEXC2 instead of minItems/maxItems and free-form
description text?

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - avdd-supply
> +  - dvdd-supply

[Severity: Low]
Should spi-cpol and spi-cpha be listed under required?

The AD7785 and AD7792-AD7799 family uses SPI mode 3, and ad7793_probe()
relies on of_spi_parse_dt() rather than setting SPI_MODE_3 in the driver.
Without spi-cpol and spi-cpha in required, a devicetree node omitting them
passes dtbs_check but defaults to mode 0 and fails SPI communication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-iio-adi-le=
gacy-platdata-v3-0-4c998810324f@analog.com?part=3D1
