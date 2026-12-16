Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430340;
	b=xJpbFgL5XeE5Ib6diDltSamWnZl7ZGEI5OEm0cHFXeI3xPZRoUaHuF4gINqGN1u6/yg/
	 CS4viKCEJxQygFkec2F2W1V01a+NrXTU2SyTIh7J1BZ3N9lgpqrxm8yDw6J71jzDHCKZW
	 1TKfKk7hqL9m5LOxpKvQK3HnNbFKbbm/FSA4aENxGUWafbQIk47F/nKF9iya4sOFhyM75
	 CCblSudHaUD24fuZzG0UITqeRo/kHUVcq/6PfHywu4Tv4IOtsBAl80nR8OFCNxjer9q/z
	 jl1Y8wyexB5XVFXdkHLAO0xj11SLjY/WHNxFmrbufCu4aDkpIbLVzwWGiAUscZyRGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a+DIAxtJV9lVZ9fmER51m8LDC3g/uFVs6KyLJ7fPNvU=;
	b=2gnuXAi7j7DUWnixdDL2yYDCotx/GWXJiXwSj2xzsyaRKj/XXFJE6Y1J4p4MFZfPwpdj
	 gJ79w/KD1UiUn386d0QKLLZZgWV7RjDNCN8lwS6Nqc/jHDygeXUtpnCc4qjIglPAxiCoE
	 Y7LZVqOxA8cm7YtAAYEJG01eubbvpaewD5arBGFKACSgcILWGevkTZFU4qMzivhKSMuDM
	 Uw00OuTwCxwPCYZckFiPd6Zeznh4xj4kU7qY1d/jMn8+OObV+zF6Nuyixr/090+xCM2Sl
	 4GAImvXbXegQvG0YNHW0zaSk7sabNfy9Nqyp9XRDKoVVV7IKdRH5QOHc0kT8SYam37g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMYGI1tc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7847606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMYGI1tc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597041F00936;
	Wed, 16 Dec 2026 14:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430340;
	bh=a+DIAxtJV9lVZ9fmER51m8LDC3g/uFVs6KyLJ7fPNvU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BMYGI1tcvG8SWVUOMH7VTOUMoyxjroSQcB7U38WAYrRsURq0D3URK4jgfA+P0r9TY
	 SWvN/RG90p+rI933Dp5g2U8Ps85dVpsKXGdYjLQmYo23EbfGd3K3FZrl8II/+PfqPB
	 7b83GoYr1ff5ywPOp7Q7DBrwL6P69DiOGAS6k3RvCFCg+bHiXrIgJEItnBods4jZJs
	 mtNZn4WDf31vHa4kB3x/SMYIDK9xZLLe8IuSP30yHOoBQ5Dy/wiE+UWr2BMF+cZYXQ
	 ZICEcCHGQ/eK5uRNSUEIu9JWCGhsrVu5fELYPFqyvxDN5MPk15J8R4Wlkpz3ppSpIA
	 mfyE1XtsXca0A==
Message-ID: <sashiko-outbox-273173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] spi: dt-bindings: andestech,ae350-spi: add Metanoia
 MT2824
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-mt2824-spi-v1-1-f588a5bd1082@bootlin.com>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
 <20261216-mt2824-spi-v1-1-f588a5bd1082@bootlin.com>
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
Date: Wed, 16 Dec 2026 14:12:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: spi: unregistered metanoia vendor prefix in
  compatible
- [Low] dt-bindings: spi: missing per-entry items descriptions for
  clocks
--

commit cbbd65c0ad49e84f58e14af721194bfb3b53c482
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

spi: dt-bindings: andestech,ae350-spi: add Metanoia MT2824

This commit adds the metanoia,mt2824-spi compatible to the Andes ATCSPI200
SPI controller binding, allowing two clocks with clock-names, an optional
interrupt, and optional DMA channels for the MT2824 variant.

> diff --git a/Documentation/devicetree/bindings/spi/andestech,ae350-spi.ya=
ml b/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
> index 381042e07fd0d..3cb12daad4808 100644
> --- a/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
> +++ b/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
> @@ -17,11 +17,20 @@ properties:
>                - andestech,qilai-spi
>            - const: andestech,ae350-spi
>        - const: andestech,ae350-spi
> +      - const: metanoia,mt2824-spi

[Severity: Medium]
Is the metanoia vendor prefix registered in
Documentation/devicetree/bindings/vendor-prefixes.yaml?

Neither this commit nor the rest of the series adds a ^metanoia,.* entry to
vendor-prefixes.yaml, which causes make dt_binding_check (dt-doc-validate) =
to
fail and triggers checkpatch.pl warnings.  Registering ^metanoia,.* in
vendor-prefixes.yaml should precede or accompany adding this compatible.

> =20
>    reg:
>      maxItems: 1
> =20
>    clocks:
> +    minItems: 1
> +    maxItems: 2

[ ... ]

> +    then:
> +      properties:
> +        clocks:
> +          minItems: 2
> +        clock-names:
> +          items:
> +            - const: spi_ref
> +            - const: pclk

[Severity: Low]
Should clocks define an items list with per-entry descriptions for the two
clocks (the functional spi_ref clock and the platform pclk) rather than only
minItems and maxItems?  Documenting each entry in items matches the dmas
property in this binding and standard devicetree schema conventions for
fixed-entry clock lists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-mt2824-spi=
-v1-0-f588a5bd1082@bootlin.com?part=3D1
