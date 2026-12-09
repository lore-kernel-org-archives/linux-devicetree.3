Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844145;
	b=zvba747FTW3lqnPKKvTstJZXYSn9g5zS0enxLtPeo9vUJ21/jI39jfsRlZHEht9agepP
	 s8P8kFO+avajyDu8np4cS7MG/9zHEgw/nFaWh3RMRN7N5RyVreah+5XcZWQcWf/WFhFdw
	 oHZLklfeyroE2m+5e6iVSeWA76sxW2CxO2aan/ofhvkXV20aJ3RTfk/uEIgiv26H1kNb3
	 0EU60rwxKzBoyVuVLMH0H2Uc4sECowBPI25NI4dyFZilnbmIvkK2lgW35mZqyp7SPpl5n
	 fZM3Vu44Goja21dIkv4JwHZ59d4R8OWPE+0WABGB/OwrKOhvbzKjM+eU5pEjnjqGP4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+ukRE2kSuKJJ00MB84yqMxYcjjKguafft9rUaG+PDn8=;
	b=gtw6z9t7kZPmv54QyNUlASmWHptEtaxKrg4gK0xAom8+w+omGlXyZSEvB75jz7LjeoL1
	 /cOruZgg4wYgw5I1pVjsbq2yL0IYyq+0fR5eOWEus0Bn+An0mDN2NEdruXGhumluhMcqx
	 w+wx2BehBI9yuIp5Q9ou8JpzQ0YM2FnnOh5USGxUU6tCMKYngNsMoXv0/lE4f6m3acM29
	 HxkpsL5Fw5qdMT5ZDh02FCqJyq37Qhq98pBI0oYbQOxT6o7zgDM7M34HlSnl/FJw5fjbE
	 uqoKWo20e9FKlQCIQExBwr41h8187iOuTdOjadaJKKeXzKZqNn77jat8LxiHKej+MNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtET3ymm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E6E606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtET3ymm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78F891F00936;
	Wed,  9 Dec 2026 19:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844144;
	bh=+ukRE2kSuKJJ00MB84yqMxYcjjKguafft9rUaG+PDn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XtET3ymmGoOJH2vn3NeB53tINrDEngSJoMkwUniDnXnNwcZZ7IU8hhM7hgsizzpmp
	 eLk9icNX17mNjGuefLcRE0ROTJSxIjEvUregvw+KWeFaXyPjHElXKI44t0tAjJb0va
	 +TrnG0sRCOKBl72QSUSsznX9gZ2+6stOGl4VcNw9U8C1R1QMU4YeiIIBz+PdPq9plV
	 ZuWGRvw2OBhiIIkEw8kmMmQntcHh7mv6AUKUHN06Xk2Epmuf0yXwLrXZjKoGJLjdMJ
	 LDhoYtA4s1kTbN2LkYu/eNoR3K2GS5okMsvCTQv/QDSRpimp/n1pPgtmG4wvzYFQlZ
	 Jp0AoIdFwxX0A==
Message-ID: <sashiko-outbox-259440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] spi: dt-bindings: qcom,sa8255p-geni-spi: Add
 compatible for Seca SA8787P
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yadu M G" <yadu.mg@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com>
References: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 19:22:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] spi: dt-bindings: v3 conflicts with already-applied
  bd27156d0b85
--

commit f481e72d3e46608070f242548d9d0460014bfaec
Author: Yadu M G <yadu.mg@oss.qualcomm.com>

spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Seca SA8787P

This commit adds the qcom,sa8787p-geni-spi compatible string to the
qcom,sa8255p-geni-spi DT binding, folding it into an enum alongside
qcom,sa8797p-geni-spi.

> diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.=
yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
> index 33eddb395a0a9..af9ac24debe48 100644
> --- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
> +++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
> @@ -14,7 +14,9 @@ properties:
>      oneOf:
>        - const: qcom,sa8255p-geni-spi
>        - items:
> -          - const: qcom,sa8797p-geni-spi
> +          - enum:
> +              - qcom,sa8787p-geni-spi
> +              - qcom,sa8797p-geni-spi
>            - const: qcom,sa8255p-geni-spi
> =20
>    reg:

[Severity: Medium]
Does this conflict with commit bd27156d0b85 ("spi: dt-bindings: Add
compatible for Qualcomm Seca SoC") already in broonie/spi.git for-7.5?

That commit added a qcom,secaau-geni-spi items block right before reg,
while this patch is still based on the tree before it.  As a result, it
fails to apply cleanly to the SPI tree and leaves the superseded
qcom,secaau-geni-spi compatible behind.

An incremental update on top of that commit would drop the
qcom,secaau-geni-spi entry and fold qcom,sa8787p-geni-spi into the enum
with qcom,sa8797p-geni-spi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/496043a7003917719f7=
eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com?part=3D1
