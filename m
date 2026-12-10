Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915060;
	b=cnq12gqv4BItiiJwEhGToVZ/LzdkdR48Yp44i8UuO00rSg/FagGvz5423R0nOboObAYJ
	 K0m1tEXm4Xr/Qr3gUNrMlIi8uUE1MhewBSQyzgHGVxLqyNtnM3xVjO9EyOwxFIqYGMO6s
	 usDBNBf7NvGxXC+jf+xbQtVh8UwBNXCssSEsjdnHm0zPfcMLEehOIt3H9/CLU91tkMKxR
	 o9+81hnucKOoeMH1pMlLbCRwCV9GHXpzOh451bmBIXgv8Xb8GrC1JpBpPvhNIpfHs807a
	 1iZOEzPa82eyU6c3wUaWM9b1bUOIgStT4Ouz0Dg7if77Z+/3hWdg8zplox40kAapORQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qwIvwmTMdIa32i+3+F2aJYBLXly5owXXtNUP7P6MGnw=;
	b=DJNY/SsnoJSFhu2StvCF885EXNpgDOAtros78qnCm/qSiNKUIx8dWlXID+HEWmtBh5Bv
	 d8X+ET7xTS/Fe/IFOOj+zWUtDWoPXSyaj/sV5HZgSbL3cnKvq0imDFvx9wZjnhQxlr8oD
	 WWGZOmPID30rdQPcbGhhJruDl6cJiMJBXQFbGl0hOPcOlZrye2oSf0a9vagvhmKZsNrMD
	 eUw2blBCBU8iZV3r5Ta1W7kVuB2+5d2xwVfqLa5XNf1mLmQVxLtDLu6YkXkvQXmVO1OKm
	 k1mX7T3gRx6FpEP09mqrsUQdM0i7H9s6IoQlq31uWQ2XEjLx3lJMBmJZJjJ6Yr9XQBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddR4Agqj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D715606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddR4Agqj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F451F00A04;
	Thu, 10 Dec 2026 15:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915060;
	bh=qwIvwmTMdIa32i+3+F2aJYBLXly5owXXtNUP7P6MGnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ddR4Agqj1XynSHZrzpQsdDxwUeVwR1KpFpDLgTm5843iXdEBy29Zn9wcVMLRyMtxQ
	 s32KzGIAwVR4n45YbIxhD0cHSCqvk0kviLsKeC72cH1WYYil2JeaddJB8e3TbAGK/w
	 O9el9VrsAlT8pFYPMhUjRiZm+HeWPFKVtcSSoVwL7XgldYsiZi6hJOP15I8jtetjY3
	 TIvXZMqNhA5CqRmw2SG6i+7fuXp2zaO2VcSY020loGJPSF1X5aqCqhABS1eC2Iv9m0
	 hmwoDarLkIOwN7d36HnqT4Lsnv28sz+cDwR3RGwNFGAG7pP83r6NPj5MgimD3f9ygm
	 Y2lTEA7iorEXQ==
Message-ID: <sashiko-outbox-261382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
 <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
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
Date: Thu, 10 Dec 2026 15:04:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: i2c5 MAX34417 nodes not in ascending
  unit-address order
--

commit 284698b0a241781934251241a2e47a6995b43543
Author: Neil Armstrong <neil.armstrong@linaro.org>

arm64: dts: qcom: sm8650-valve-deckard: Add the MAX34417 nodes

This commit adds three MAX34417 power accumulator nodes under i2c5 in the
Valve Deckard devicetree to monitor the headset's main power lanes.

> diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm=
64/boot/dts/qcom/sm8650-valve-deckard.dts
> index 4547fe1916f4f..1dc76d2c143d4 100644
> --- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> @@ -1002,6 +1002,107 @@ eeprom@50 {
>  		address-width =3D <16>;
>  		wp-gpios =3D <&tlmm 78 GPIO_ACTIVE_HIGH>;
>  	};
> +
> +	sensor@10 {
> +		compatible =3D "adi,max34417";
> +		reg =3D <0x10>;

[Severity: Low]
Should sensor@10, sensor@12, and sensor@1a be placed before eeprom@50?

Documentation/devicetree/bindings/dts-coding-style.rst requires bus child
nodes with unit addresses to be ordered in ascending unit-address order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-sm86=
50-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org?part=3D1
