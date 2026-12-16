Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448313;
	b=gT0YE+VgRbjLaKenDjP+Eww8ACBLIvEaGSCGb9uSAEms6iFk/ZL8KOmp65UgqA1SxlHO
	 nA+WMM2vbjL/mvZvXKCoQtFpFrSjb4KBVemrG0QpF3YdDWKvEwexb1Tz700ZF43cNlxbA
	 ZWHa9mmfY+pDepARg3reL45hs+SmKh3gz6x2WQ3CpiTbLzhVVxSBidZahoFs6d1CTjeFk
	 x6gZGnZPXXIMXagUOSb/Ga/xuvGGN2nkDA3RZjHV6Rx43SBG99S3rVXWEqt+rCMdiRojL
	 EIcUpiKLRnjuHWXZ2RTKPtGdNcS3mzWU6n9l5KrN6h1fCrvriiv6x3jtHOScVxPxVXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448313;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pA3wvJY9pgntebjkZCJRlf0LNF0zIH/RK5N1g6gR2EQ=;
	b=k8zL3UQrD1rgaf3oE84/lUnIAOxW5m+dPoBD2QLP6Srfmc0Rq8zuxGZ0lNVOO1GSKlwc
	 aTIOxOMOTccgAKi0On3BzqNzjZte7mcSW/CrSBZxZDV6IiEtkIJQePY1V8naCF0B1eLXg
	 EDeROwi+21T6aV/ecIDVZA+2lzsdvgfdfFx6n3Dz2l7S+js5JlUi1kTaLXpuAWwKwC/dI
	 QdN9FI9nA0TH4a9XhgSc7WS6MifSR1cHDX48BXZDtwFqvOpBfUtjICEaFm2lsX1yKj41v
	 +87cYlMn3SgSEFzjnICHs4F9ljkEMYl2na2hD7eYU+usRfWGsTbNyv44xs+6WeIgqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYDrqDqL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A6F606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYDrqDqL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CC51F00936;
	Wed, 16 Dec 2026 19:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448313;
	bh=pA3wvJY9pgntebjkZCJRlf0LNF0zIH/RK5N1g6gR2EQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OYDrqDqLcd02iBcgBvHsL5Yr4cxyBCZr4Cb6FndLGFk4U3yYHiWi9Wd1tZuVm0T9K
	 iPR0gowVv+Cp7zmiRQE9NLoZC95J35hV+HDYrLH8UDPl0Bd3Z3oEzebHmMEgfxqrwO
	 qfWu/7rmqRo1joPgjbgKrDa3xVhLPgSD5+4OGy52A3d6CTn7bbQWN33czvnRpL918t
	 ow2nAnslvyJqFJXteo8noZm8KJRvHYDilO7j3+0UjQUsGIlZYo/TxPOxJDzE/Vk6jW
	 n+x21mqxX6JVMg24XrJx8COlci5kxihXwKNaU/tOg14iDqsxBLVa8mXoQ5kbMfS6Oo
	 2jnx0ETeQIzvg==
Date: Wed, 16 Dec 2026 19:11:49 +0000
From: Conor Dooley <conor@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 1/3] dt-bindings: soc: amlogic: clk-measure: add the T7
 bus clock
Message-ID: <20261216-ambitious-sculpture-a7cbc5c9d874@spud>
References: <20261216161258.1715473-1-tanure@linux.com>
 <20261216161258.1715473-2-tanure@linux.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="P08YDmzPyrE8iCRN"
Content-Disposition: inline
In-Reply-To: <20261216161258.1715473-2-tanure@linux.com>

--P08YDmzPyrE8iCRN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 04:12:56PM +0000, Lucas Tanure wrote:
> On the T7, the clock measurer registers sit behind a bus clock gate.
> The binding has no clocks property, so the gate cannot be described,
> and it is turned off at the end of boot as an unused clock. After
> that, every measured clock reads 0 Hz.
>=20
> Only the T7 is known to have this gate, so allow the clock only there.
>=20
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-=
gx-clk-measure.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic=
,meson-gx-clk-measure.yaml
> index 16893f427532..be5955e14559 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-=
measure.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-=
measure.yaml
> @@ -36,10 +36,25 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  clocks:
> +    items:
> +      - description: bus clock of the measurer registers
> +
>  required:
>    - compatible
>    - reg
> =20
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              const: amlogic,t7-clk-measure
> +    then:
> +      properties:
> +        clocks: false

Sounds from the commit message that this clock should be made required
on t7, not just disallowed elsewhere. The device doesn't function
without the clock.
pw-bot: changes-requested

Thanks,
Conor.

> +
>  unevaluatedProperties: false
> =20
>  examples:
> --=20
> 2.56.1
>=20

--P08YDmzPyrE8iCRN
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHQEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLidQAKCRB4tDGHoIJi
0jmYAPjSGKZWnHEBRNDBhV76HLUPPPRBV6kcfQzxluyiSm9yAP9XjFleYP9e+jxT
cEqUzL6ndSc7zDuvRgCR6QHRdL7oBQ==
=Wypw
-----END PGP SIGNATURE-----

--P08YDmzPyrE8iCRN--
