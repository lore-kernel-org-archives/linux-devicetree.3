Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990275;
	b=PEuOrxdebKnwSqp/SF/Yib5oO4JyxUGrnpI6PuyCQl482KOUBdYJWxnJFZPXCotHTR35
	 G/e7Y0MQfpDb1JxCPtBqSMMAKqvJxSDb9qTOAQxV3ISCu7a7MAtNhSQEwD13bimCBQnLL
	 D1a6aJ4q/8kOuRaM1uWk2qEnzEQClhZTS4cZcuZp9Ury9NaiRKh9Fz3gtwqKIoLgiev3b
	 WAAUSogphYIIR7e9uMjVwT9qXwaAQUpbq1zuA7Sg2eqHZmyuc21gTpPSJWnPf4Tr9qnoy
	 gmiAX0SNA1yu5mjkTP3uT3VGgY9W/a9NvLq1vVH75g4sONp/rUQPcG+8YeTfwWyjY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KhQDBXvVWNySSYLwoUqRXXKJwyyB1cqSnjpFcvDaBsM=;
	b=xKnkJl5B1+SuXUl+8pQ0nU2Ro4wtjtcanjkOE3Vzle16BErhJ2c0NS6e0VklhHUJm9qC
	 LkvMlTP6f5iPLILOANR0nMVuRTAyte6moWedNM1bugFV7934VBmUnoILbEcdfGEM3STqw
	 SHXZwQ7taeYsEtkL3WVPS/lsgkT0AULoJsvO7PRAkbd8LHKzPapplv/2FZPGo5n567VX+
	 j6vbhImAhWqy02RXV3A65I8stndpYmaQCIrfvWYA1Ksj4CyRWiBaHzIfFlQGODYC6hqQ5
	 r6lW/5T8QqnTXsX4Au1BoiaEVBjhnI3aXWJ9fXPpm6ZmFV46SOm9HWQ+pWH5z9KlNUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcmpwYlB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1700E606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcmpwYlB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1321F000D9;
	Wed, 23 Dec 2026 01:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990274;
	bh=KhQDBXvVWNySSYLwoUqRXXKJwyyB1cqSnjpFcvDaBsM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CcmpwYlBxnm8HkMo+vF8Ea9bL9IUX1aqv9vKPHIAkjpj8eE/32/5a55z5XFUFtgkO
	 oCQxfmcLMvwj/cwrlFtHOel7VaNlRq8HB+B8cijnWHfgE+ziJc+JKA9Mv1oyLOpzT/
	 z3fQ29FAjcExZl0WrxOGCuUsmQcwHAXrMhiybgKIMwzGWS9227uPIa9QIgV2319qDS
	 HL5RJaGxBS9cNmVvcWYZZMq/bBZv+EWfNd1Clmu/AOxXb/tLvlWO5Nw3ZQ9bnC5vTc
	 X+BUN0iGpPV3xTlochsdD7ckj0tkv4OVpYK4Cfe7Z9n+Ro+hhZmc72CkkfMhsq+N86
	 hWy+om1ZNdnVw==
Message-ID: <sashiko-outbox-285238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: iio: adc: ad4000: Add ADAQ7980/88
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Santos" <jonathan.santos@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <35485315d059accb2324e7c8823228c387a9f46a.1797985718.git.Jonathan.Santos@analog.com>
References: <cover.1797985718.git.Jonathan.Santos@analog.com>
 <35485315d059accb2324e7c8823228c387a9f46a.1797985718.git.Jonathan.Santos@analog.com>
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
Date: Wed, 23 Dec 2026 01:44:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: iio: adc: ad4000: unsafe adi,ad7983 fallback for
  ADAQ7980/88
- [Medium] dt-bindings: iio: adc: ad4000: missing ADAQ7980/88 uModule
  power supplies
--

commit db3d8d8f00ef4836fee072cf446219160b697daa
Author: Jonathan Santos <Jonathan.Santos@analog.com>

dt-bindings: iio: adc: ad4000: Add ADAQ7980/88

This commit adds the ADAQ7980 and ADAQ7988 compatibles and datasheet link to
the AD4000 series Device Tree binding, pairing them with adi,ad7983 as their
fallback compatible.

> diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml b/=
Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml
> index 96e01a97dd952..6e11c6e121e00 100644
> --- a/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml

[ ... ]

> @@ -83,6 +84,8 @@ properties:
>                - adi,ad7980
>                - adi,ad7988-1
>                - adi,ad7988-5
> +              - adi,adaq7980
> +              - adi,adaq7988
>            - const: adi,ad7983

[Severity: Medium]
Is adi,ad7983 a safe fallback compatible for adi,adaq7980 and adi,adaq7988?

In drivers/iio/adc/ad4000.c, ad7983_t_spec uses a 500 ns conversion delay
and ad7983_chip_info sets a 1.333 MSPS max rate.  When a kernel binds via
adi,ad7983, ad4000_prepare_3wire_mode_message() waits only 500 ns, which is
shorter than the ADAQ7980 (550 ns) and ADAQ7988 (1000 ns) conversion times.

This can corrupt ADC samples, and ad4000_spi_offload_setup() also programs
the offload trigger to 1.333 MSPS, exceeding the 1 MSPS ADAQ7980 and 500 kS=
PS
ADAQ7988 limits.  Standalone compatibles or slower fallbacks (adi,ad7980 and
adi,ad7988-5) would avoid violating the timing and rate limits.

[Severity: Medium]
Should adi,adaq7980 and adi,adaq7988 model their uModule power supplies
instead of reusing the bare-ADC supply schema?

This binding unconditionally requires vdd-supply, vio-supply, and ref-supply
while enforcing unevaluatedProperties: false.  ADAQ7980 and ADAQ7988
integrate an LDO regulator, reference buffer, and front-end amplifier rails,
so this prevents boards from describing those supplies in DT.

It also forces boards using the internal LDO to provide a dummy vdd-supply
and locks in the ABI because new required supplies cannot be added later
without breaking existing DTBs.  Sibling bindings such as adi,ad7380.yaml
and adi,ad4030.yaml model ADAQ uModule rails under standalone compatibles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797985718.gi=
t.Jonathan.Santos@analog.com?part=3D1
