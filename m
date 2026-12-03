Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320967;
	b=0gwv7RYG06MkF2ekknp3MoEfIO7dD7WUbrnJeYEn/7ZtxLPJirRV2YoGBr11rybSNoKt
	 Y8L3elgOoZ7N983kYSLRMl8CNOgRtW34T/zvTKGzxGDPV2uy10EIFUeeYKNHTemVnkAU3
	 Tg3XCXOWB5R8QXlIiEsXhnmixf246Uu3ciuScMOeF5U9W9QQTUIpTANXNRmi5k8V/zuve
	 qJYQXEEJDJlDHT24tnUCwWu5d5M/XyaXHC92zF0nh74hHSX9zn/IWxaGd7vyYVt3qAL2x
	 WSYatgRgrJaZkY38qMdcHSg6dQodovQMDbLTH5ffm5B+LC2DcR7GEAGgoGUjsOSByqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UoIEe/SaPaq51+goarpKW1fkY8J2XwBUBVKGZB0Mrfc=;
	b=rUbjGi9jW5mZy38mbshVF87+Mpg+BmjHF8q0Fgeu/WIszH6Eq4QveJsoqY5f+GQ7wolE
	 0YZ50R9hDfmCEGrSG2xcjHtIN86W8QB6wAy2i6JGaAX+pg87VDoFWfyIv8BJW6RVD1gyn
	 PIWRllazJe1KRaq/p9+U2VGt5BHBwFT6LqvQ7r8nQWo6va+etrxuDvnZMCHqhyikfw58B
	 4xEsB7+esl1u0qdBmrI0YWyZlDA0zMyRSmxqJvAkxDWlbyOY/yJUaC7u4L07ldMI51kWs
	 fTSc5t6Ax43IqgM9fcOMYUoOer6pKyAebG3A2t5E5oJrEkMqRxzkk3R5fQBVqknyKbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POwqhGne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97AE606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 18:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POwqhGne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36DC91F00893;
	Thu,  3 Dec 2026 18:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796320967;
	bh=UoIEe/SaPaq51+goarpKW1fkY8J2XwBUBVKGZB0Mrfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=POwqhGneFrW33cjNvtUYtYVGKDiKYn2MzOA5JAcQGZ2KiwjtLGyN7Qtqbr74QuVPn
	 MDwFKfpOohTGtmX65MNMi/D4AKxFT8Sm7HhPVjI2m/VBMBMJdsgL+w8LXdh8BwN70A
	 DvxAqhAycdLFfZ+T+Rjfr1R4Z0C7czvdcYrtrd1Gq+OSal2RgZ4PG694YbPAhQXUEk
	 ZLEsNDsvSRaF/cW6i585jdyxLQCuONy8glPO90oKQr6rk1FyXv1PQAcrP8IXiAfOuK
	 0axzt9Hyw8Q+tJ0ttqy8ghVEkGK3D2KzASM+lIUQ4mI8avPiaRj0yEBLgMXsdIHUcv
	 y1j/R6h4oweMw==
Message-ID: <sashiko-outbox-248331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/18] dt-bindings: iio: adc: ad4170-4: Add AD4171-8,
 AD4190-8 and AD4195-8
Reply-To: sashiko-reviews@lists.linux.dev
To: "Janani Sunil" <janani.sunil@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-ad419x-release-v1-17-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-17-18578ab50524@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:02:46 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: adc: ad4170-4: adi,ad4195-8 omits adi,ad4190-8
  fallback
--

commit d27557291dfd713426e45d04d682381d50bc6202
Author: Janani Sunil <janani.sunil@analog.com>

dt-bindings: iio: adc: ad4170-4: Add AD4171-8, AD4190-8 and AD4195-8

This commit adds AD4171-8, AD4190-8, and AD4195-8 to the adi,ad4170-4
binding, expanding the analog input, voltage bias, and excitation pin ranges
for the 16-input variants while restricting the four-input devices in an
allOf conditional.

> diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml =
b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
> index 4d2d69c5bb9ad..d6ffe2a544fc7 100644
> --- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml

[ ... ]

> @@ -39,8 +42,11 @@ properties:
>    compatible:
>      enum:
>        - adi,ad4170-4
> +      - adi,ad4171-8
>        - adi,ad4190-4
> +      - adi,ad4190-8
>        - adi,ad4195-4
> +      - adi,ad4195-8

[Severity: Low]
Should adi,ad4195-8 declare adi,ad4190-8 as a fallback compatible instead of
being a standalone enum entry?

AD4195-8 shares the same programming interface as AD4190-8 and differs only
in guaranteed specifications.  Without an adi,ad4190-8 fallback, DT
consumers that only match adi,ad4190-8 cannot bind to an AD4195-8, and
merging it standalone locks in that ABI.

Unlike adi,ad4195-4, adi,ad4195-8 is new and has no existing DTB ABI to
preserve.  Pairing adi,ad4195-8 with an adi,ad4190-8 fallback in a oneOf
items list follows writing-bindings.rst, works with the existing
contains-based allOf rules, and still lets drivers match adi,ad4195-8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-ad419x-rel=
ease-v1-0-18578ab50524@analog.com?part=3D17
