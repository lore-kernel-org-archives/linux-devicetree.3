Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799217;
	b=OuGW23yhcHHiAmlP4h2cyS51vonn4gSZd3GAkYCZkb1cNGxLLkoqas+dzvNKvs2qifLz
	 vOyY7mey+l8bEHAidONqHsvUikfW9KD7HbW9qUpqhWvvlm/ZLxKG9pxFbTdevUfkkkq+b
	 d5wnXYGHCds68iWmPkFldGFW5kgh/zBlFmj8FtPGAFQazDci2Uq6+fn1r2cxUn134Lhb3
	 z4kFb+kYt5PXT1CisfqHBp1+9sPofHkZQ+I8MkiWqi7L6KzuKqq9zIUhADdXYxeT89tet
	 5REfJBeYlzzR2+qWa8NdEX0HrDce6WjxkT2Cp1kNloq6NDeUGA0ISTpl/wzwBCtRjWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799217;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=huRNUBcaDyaaN1sO3C2Jww0u/HlJm9nNs1Iy6vO7ytM=;
	b=PoOMAMR6A3/U+iCzLH1a+HuasZIAdkAyG8hYznSH5BDBK7I/WqGFs0MJFQuhVsFSZM1A
	 JxgLtBWIKgWUDKlkao14HTo+7AwiXH/+CK2kgG2N3XX/+BMN0PznVkoloQ4KEI6knn+px
	 O4niB4b6K/i59tTk2vJ1BJxiniw+z7rf51JEv8u4pOYli/THBGd7tyEVCosq+zPXqbiZU
	 rNLtH4DJH8sSQrY2mrEBiNPFoyvhHX+lfj0Q0TLRS9JGdie64BQfB+4jbvWdmeGxDnSTW
	 gcFO9eMfNdcliw1NDiHtXAsj0PHa/sh4N6eA75AkPIaOkbI5q+0dE+754qXYmO+u1Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bxfBip1z;
	arc=none smtp.remote-ip=185.70.43.101
Received: from mail-43101.protonmail.ch (mail-43101.protonmail.ch [185.70.43.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0095606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 10:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0095606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bxfBip1z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798799214; x=1799058414;
	bh=huRNUBcaDyaaN1sO3C2Jww0u/HlJm9nNs1Iy6vO7ytM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=bxfBip1zUmlphNXU1kMg3jC6lvW3B69ByI9rqFwZdFXsxDvfVYkgveOmraQBTboX/
	 rDgyHnvVbOpQTSeuNupPFp4F50XKW7jNVIyPflerCTh8pN7dwEaeK82kBD36I5U/GZ
	 Dw6KDtpaGDI0jZwApareCUoI9Ir3cZQV7bw7Jpd9Z4Ujk2GNQCiGuJWiiJlkERBnAP
	 6umye7u3sJ6PxGduj8iLBLrvIQst+nDFrePc1eIWdd8/H62VhofqHUOeTusrefKaFw
	 Gc5IBe7L80n8ipblGCkUKTRww49pfOA9chMUc5VT6pqZmruv4Qp4+LHz8P+5P3lRLQ
	 2cq66bfbuUdUQ==
Date: Fri, 01 Jan 2027 10:26:49 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Matthias Brugger <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: mediatek: Add Volla Phone 22
Message-ID: <6_xSoSEs9Dn9rhFk_z_nnqitDh76xYh25czXjSQLL_kX4C4MHcoFFrskA062un1P4vI4DW0MCojKS0f2km7QivzbvJZbRYTQQNQToHC670o=@protonmail.com>
In-Reply-To: <20261231-mt6768-initial-v1-1-fa7d7b7e6a12@erikinkinen.fi>
References: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi> <20261231-mt6768-initial-v1-1-fa7d7b7e6a12@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: b739a4d5c58ef134ec4dd62612cfe80e3b930935
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, January 1st, 2027 at 2:52 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> The Volla Phone 22 and the Gigaset GS5 share the same ODM design. List
> both models before the SoC compatibles.
>=20
> Use the MT6769 compatible for the MT6769Z and retain MT6768 as the
> common platform fallback.

Is separate compatible really needed? mt6769 is essentially mt6768 with
exactly the same peripherals and register map. They're mostly using
different speedbins, and this can be handled using efuse parsing, because
otherwise we'll end up with mt6769t, mt6769z, mt6769i, mt6769j and so on.

> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Docume=
ntation/devicetree/bindings/arm/mediatek.yaml
> index 37189fb177c7..c1560eb0685a 100644
> --- a/Documentation/devicetree/bindings/arm/mediatek.yaml
> +++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
> @@ -58,6 +58,11 @@ properties:
>            - enum:
>                - mediatek,mt6765-evb
>            - const: mediatek,mt6765
> +      - items:
> +          - const: volla,mimameid
> +          - const: gigaset,gs5

If I'm not mistaken, this phone has 'rephone' codename.

Best regards,
Roman
