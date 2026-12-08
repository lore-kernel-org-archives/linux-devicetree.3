Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696820;
	b=pimFzZm2G/xNEGGNSOJGUTmiYKWbihhpV6BCPrCEVJFIA8mVttLbJ5lTKyKGe5WPfxIL
	 fAAvupEHRLFiSNMPFEa1i0q4grdhXBkk7w+g7JT16nKFMW56QoFWl5zmhWQ/QhbmwdH+o
	 sDet9YZcoCe2rR+5dyTFKozK587QwtQoONV8DR9HGHYB1mZ6NTi5644s3bN20bhREjob4
	 wZu0/XXpAw4SFnPXCsv3aeQPwpCPJEgT4ioEXAqQjE907s4znB81UbST/HxtHTZ/nvxAn
	 ClGdyLF3UHSyNjW65xs71RX+iq9zK7bEOBPtqQqAodgCoFX3oCpCILEbG15E45Uwbmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wbSIgaznM3mfvFx0wnnO0MCkqrp6M8fNAvcsuZXJ+bM=;
	b=tEqJgpB164RazE/cfSyn1ShwtA1ZGjxin3uOF02yO4669/8k1iWBxEgFAsXKodfileTq
	 DOswK1F2ai0chyyeutTqBy/htGMRwLRrbPFnpi3pUrD2SRI8cwi/LrcWsNCdkPgGg0OFs
	 TPUcn4cvhPL1qS7Q87sbyuvDXqpFCUU6rbB8/HmoDcFg6hnj9HobefdBUYMaPR0RJ4EOD
	 NhVFpnnOc2JC+/do6SVcz98cE/M99D7xJh/a/OuXl4tC5/xpI5/P/BOBW9lhkT9At4+Qn
	 EhjYftFUENYCuRHhMXUJaXB7YYXsvJ8kMRfZOZ+dSEsGMPf1PugA/berYn0wYh3WUTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CMdP/RaP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41361606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMdP/RaP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA80F1F0092B;
	Tue,  8 Dec 2026 02:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696819;
	bh=wbSIgaznM3mfvFx0wnnO0MCkqrp6M8fNAvcsuZXJ+bM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CMdP/RaPifco1kRF2f2I2dskox0PBXIe7tdRgfMqTj0AwvHIQH6f0Cq5KnOOuNApG
	 Ae+io5trFWKCSyQ3pkSUQRaQbuxQCWQjmcD5rQ3LjMxLSlOcjDQUxlkB/MoZZ5s3wN
	 qi8hieNAk631UvwN7euIabRswItwb5KCyaJ4RCIKH+f3VxdUkkTQn95RmPzGOc8ZvU
	 Aaw+YUgINQFNlxppc/kNsNqYiZ95VM49hf9Gg5uvS8w1xzbP1HJv+HtmJIIh4K0+Aq
	 e6svvOFp4StUvNMiAt7yUS1qdF/VtC71TUGeWS74Y4FNB5LveGU0BiJQlKH/cNBCYT
	 vzQgj1n5EnriA==
Message-ID: <sashiko-outbox-255634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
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
Date: Tue, 08 Dec 2026 02:26:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: iio: adi,admv1355: missing spi-3wire property
  breaks 3-wire DT validation
--

commit f349f0e10157896a178d3d37a0eabab0e1a8cf17
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

dt-bindings: iio: frequency: add adi,admv1355

This commit adds the devicetree binding schema and MAINTAINERS entry for
the Analog Devices ADMV1355 wideband microwave upconverter.

> diff --git a/Documentation/devicetree/bindings/iio/frequency/adi,admv1355=
.yaml b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
> new file mode 100644
> index 0000000000000..a37fd0d181dc7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
> @@ -0,0 +1,160 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: adi,admv1355
> +
> +  reg:
> +    maxItems: 1
> +
> +  spi-max-frequency:
> +    maximum: 50000000
> +
> +  spi-device-addr:

[ ... ]

> +allOf:
> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#

[ ... ]

> +unevaluatedProperties: false

[Severity: Medium]
Should spi-3wire: true be listed under properties?

The commit message states that the device supports 3-wire SPI, and the
driver checks SPI_3WIRE.  Because spi-peripheral-props.yaml does not
define spi-3wire, unevaluatedProperties: false rejects any devicetree
node specifying spi-3wire during dtbs_check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-admv1355-d=
river-v1-0-4d025b50725c@analog.com?part=3D1
