Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166768;
	b=fzUR8kk3UnX8X7ehf1aDuid84K9yPOem+ZiaDXodo/miRhEf3W3e+0uA+9LsENXFwY4J
	 ZvAziQAN/kkKlVzBsJ577JadnttjAEZmA4STtxDsvrlPsfIKksc7krmEvmjyrWTNf7hxc
	 23GWtphPtVZq5LHi2D4YhvTvr8Ws7mUMX3UIsffbAJrlAg4b9Fu9DNVoPLe9yk2b7wyeE
	 i/Oqddxn+4jPPB828C72jC9c9MwW0p+5k9CqLlHsl/0t7S6zu4AIXmND9Xk3F6U8BPgQy
	 i6UA6cYP/SXKYsK97ID09mR7w0EU8bKoieYCpRMpC/Mw5W8ChiWdpR0Nw63rtWpl+Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166768;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w29dryO0TmgvG8puGXDyDPaecHSNssT0Wl/7Vj70klo=;
	b=I75bvsGvuPW4zUfErHlQAX3A/TldmQXngL1dybHamXAQQOmB2zFGG+B4BpztHBzdWcqT
	 kGsL1iMfu/UgLWpeuVlk/BMRC16cf6Zln5qQ2K5Zg2UMDCBGcRzZEBGJZGiG4e/k0E/ID
	 q/9iNI8FXh9HbwmjV1IKofLOVm4vTl7iHjSejtCjo1tRcsdF8vNds91N0im1wqGCm7LHB
	 yi9qUjV+9coJ86ppppBKDZaSz0pPIE60VsbNUokm2tPdfcB51J9lpoDsKTNuq4xErbRQX
	 dVx2NFBn7OYLKE32suqbsD5xHkicbV16zaLNf/5WTbT3PrA3aWmbwgWSOyHTHI34++A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5mTkvqt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C68606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 12:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5mTkvqt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EFCA1F00936;
	Sun, 13 Dec 2026 12:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797166768;
	bh=w29dryO0TmgvG8puGXDyDPaecHSNssT0Wl/7Vj70klo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m5mTkvqtEV+e1nJnea+z6jfmM2MdtrFRFEnmf4aaPFMiWDnwogwi2H4p5wijvFeCK
	 w5Zr0aMpMjz8jVC91Nayvm2oh3dw8qajc9P5PVJXunXhWvXB800WsmCAkb30juqMbL
	 SD8TJxQc9jmBwTzOEfGI3RDBUK/8ObmsefKG+DoNK8kb3SuzUdwn2rKXYVUkAK+X0s
	 M1ScTBW7u171ZysX1/FdIb69hlPuc3peqFWhbX++kKE+oMIDf++8AN4gP6rfWIGUyl
	 uKudTy/3J+zS2JTXgL+SIi9lenB024FA0llJdB1qec47nOd+g6mIEGGAJ/j8JLdPIS
	 ZO9rIzdR973og==
Message-ID: <sashiko-outbox-266791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0Ok9QRU4gRklSTVdBUkUgQU5EIEZMQVRURU5FRCBERVZJ?=
 =?utf-8?b?Q0UgVFJFRSBCSU5ESU5HUw==?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213124542.127482-3-prasanth.padarthi10@gmail.com>
References: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
 <20261213124542.127482-3-prasanth.padarthi10@gmail.com>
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
Date: Sun, 13 Dec 2026 12:59:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: aspeed: missing pinctrl_fwqspi_default on quad-SPI
  fmc node
--

commit 38ee3d4127df5b9394eaf0270c82b517ff8cc0e9
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

ARM: dts: aspeed: Add ASRock Rack B650D4U BMC

This commit adds the devicetree and Makefile entry for the AST2600 BMC on
the ASRock Rack B650D4U server motherboard.

Link: https://www.asrockrack.com/general/productdetail.asp?Model=3DB650D4U

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts b/arc=
h/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
> new file mode 100644
> index 0000000000000..522c4d53e1e8e
> --- /dev/null
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts

[ ... ]

> +&fmc {
> +	status =3D "okay";
> +
> +	flash@0 {
> +		compatible =3D "jedec,spi-nor";
> +		reg =3D <0>;
> +		label =3D "bmc";
> +		spi-max-frequency =3D <50000000>;
> +		spi-rx-bus-width =3D <4>;
> +		m25p,fast-read;
> +
> +		status =3D "okay";
> +
> +#include "openbmc-flash-layout-64.dtsi"
> +	};
> +};

[Severity: Medium]
Should &fmc also set pinctrl-names =3D "default" and
pinctrl-0 =3D <&pinctrl_fwqspi_default> here?

aspeed-g6.dtsi omits pinctrl on fmc because its default flash@0 uses
spi-rx-bus-width =3D <2>.  Switching to spi-rx-bus-width =3D <4> requires
AE12 (FWSPIQ2/GPIOY4) and AF12 (FWSPIQ3/GPIOY5) to be muxed via SCU438
bits 4 and 5 under pinctrl_fwqspi_default.

Without it, Linux will not mux IO2/IO3 if the bootloader leaves SCU438 at
its reset default, breaking quad-SPI flash reads and calibration.  Even if
the bootloader pre-configures them, requesting GPIOY4 or GPIOY5 clears
those bits in aspeed_gpio_request_enable() and corrupts BMC flash reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213124542.1274=
82-1-prasanth.padarthi10@gmail.com?part=3D2
