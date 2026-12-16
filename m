Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386319;
	b=5oykl+xM4aWxjxd1QZdG28oWJGfYDElp2vPcuXGX/kPykH96sP7LBQct476mOc+Pilxc
	 iBtTxi1rsThsUgEUlBRK/vkhG2CwzhyO//PKlM72i/BlinIxm/kvFwjwheQU7yWumZbed
	 qsSeMpk5nii3zn62YGXqk4PYSd9fcr0I8gaavHC4770fgmNn+J2V5opsHUiEQKWak2QiD
	 wnsfSFrDUmK0WQzGdsN1eVhG+XHyy+kkC1TKDipVjSQdiNJOYG2wHx0zX0qzyZM/0gBoX
	 RYszwM0isTd6+evHCHc31wuJiGHXKDjm+IFn24xvPxQ39vn+TFVvbAgI+C1kwByvSew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gdGr0cyWTH5lRDghjLJG8EzcPgDMN4D9pRaGdD8yOJA=;
	b=JLyDbF11AZLD9aGsd9CuEpSOad+7PLCepNeg23I8/gMZdoQUiMWU5T7PjEXGcRTAebLD
	 BB4ChggQTMHXJNeE1IHF0lTd/vou60oHe/KHfnNhgnpcTwNKpS/FneDCCBGZUJoLDhHr/
	 zXt16TBreQx1XVLhf3Gv11RNmqWzzifdsWwfdJ/N5n2+YlyQ4zTHUPp4BD/pdetJ2CrNq
	 cCj0AW5URKUz1MC7xEKpqsAof8qmDJS7aaPV9hMYmeYVl3JwZZHFKS3hvYuaOsurqCC22
	 Nx1jtv0ydd8DLCk6lp7TPwK4NbmHj8rqIfzUsuvNtgvfJ6kQy7QChi4+iFu/BvhspVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAWmJI+L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF88C606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAWmJI+L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CD1A1F00936;
	Wed, 16 Dec 2026 01:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386318;
	bh=gdGr0cyWTH5lRDghjLJG8EzcPgDMN4D9pRaGdD8yOJA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RAWmJI+LTbHvYsS+c55FqMsclxPzvZROtkZmrhQ23W266SSBlK05DWknrHfStBoAr
	 F+0EDogeEJZ5YFxsaJcjwpzpAx97MeamNk7AS4rSiz31UebEQDClV8Fi3KMHf8blAB
	 CST4wDpraiC9IeSphcmr9FXeiTO0B0jrSr1G93xRM9OhYO+UYpZnNOfYHGNGLX+vAv
	 2jR1Fv/iTkXeE/dbmV4h9Ow3EVM+YqB3c6WZadtfvMRq/n+yMNE3yyaFtPWvp6ZGU2
	 OvT4kNSZDF4aSvUOULSUKaR3QPoQFGaCOM1m6BHq6xo0eFuZl/u/EET206B0G+4yb3
	 AFb3WX1IgBnqA==
Message-ID: <sashiko-outbox-271836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: ad4000: Add ADAQ7980/88
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Santos" <jonathan.santos@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <d486d08820b32588058fd006c5460c1a1a6f639b.1797213543.git.Jonathan.Santos@analog.com>
References: <cover.1797213543.git.Jonathan.Santos@analog.com>
 <d486d08820b32588058fd006c5460c1a1a6f639b.1797213543.git.Jonathan.Santos@analog.com>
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
Date: Wed, 16 Dec 2026 01:58:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: iio: adc: ad4000: unsafe adi,ad7983 fallback for
  ADAQ7980/88
- [Medium] dt-bindings: iio: adc: ad4000: missing ADAQ7980/88 uModule
  power supplies
--

commit c1714b1832d1dcaf7adfab6fefb99b15b4ee57f4
Author: Jonathan Santos <Jonathan.Santos@analog.com>

dt-bindings: iio: adc: ad4000: Add ADAQ7980/88

This commit adds the ADAQ7980 and ADAQ7988 datasheet link and compatible
strings, with adi,ad7983 as fallback, to the AD4000 device tree binding.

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
Is adi,ad7983 a safe fallback compatible for adi,adaq7980 and
adi,adaq7988?

In drivers/iio/adc/ad4000.c, ad7983_t_spec and ad7983_chip_info configure
a 500 ns conversion delay and a 1.333 MSPS maximum rate, which is faster
than both ADAQ7980 (1 MSPS) and ADAQ7988 (500 kSPS).

When a DTB boots on an older kernel without explicit adaq7980/adaq7988
entries, the adi,ad7983 fallback waits only 500 ns before reading samples
and sets the offload trigger to 1.333 MSPS in ad4000_spi_offload_setup(),
corrupting conversions and overclocking the ADC.

[Severity: Medium]
Should adi,adaq7980 and adi,adaq7988 model their uModule power supplies
as standalone compatibles instead of inheriting the bare-ADC supplies?

This schema unconditionally requires vdd-supply, vio-supply, and
ref-supply and sets unevaluatedProperties: false, which rejects the
uModule LDO, reference buffer, and amplifier supplies and forces boards
using the on-chip LDO to provide a dummy vdd-supply.

Because new required supplies cannot be added later without breaking DT
backwards compatibility, missing rails should be described up front as in
sibling bindings like adi,ad7380.yaml and adi,ad4030.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797213543.gi=
t.Jonathan.Santos@analog.com?part=3D1
