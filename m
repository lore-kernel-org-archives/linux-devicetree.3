Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635042;
	b=xF7eX11KYNxykQSGSGjjGw9t7FsnZu79KOsXTHDad9wyh5ZUGW4+RUWchgaDJqq+H170
	 mtypLjrSS2/w2cLrjULTyK1mwiqH+OjmIo8audukzehK2eXu/ZhM9OzqLvQ8976VW1aew
	 Ele9WG3LHZoVfRRYtCxzbvrxKKUM0xUSfz7vqwJljSp4dzDhOLKyNt08ggvtHSZ7YCrgA
	 PL1fnr/EHnjE4YnpEuRoKkVcTClGmdgYU0OAUm+V31hERr3GDUPtTZ5RxZm7kOQMtIe8H
	 1wFt8KuQ5JVd9r/HYcGmQFdHHGOllTmNjnwVzC0uZ4SG20RgSoDlR/oVQSOmzY/A7Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/qrWmVVPForll/r4bp118CFzsdYGEugjJtjEqa7WdDs=;
	b=TJJ6s5vGPEnmYMybRP395hLFtt+zOkeTFCWUfyZqOJaKjSlcoxFS4TpWESgHPbdGk5c9
	 wAF+r7XxDVT5z/HbinBgEdfo6U51lQbahAj6b7C12hp16Ziyk/Lf5uOxhCFQ8BuE/n6PE
	 CLSLegErEJORL9I3aIYCDpg3D268ZIlVYFYtINSofZntXBgM3lam8U4tEoIqKA+vKNa/Z
	 6WbWcaAi36JSz6zQiegOJvOl8zmw4sd6yurzdUIknF/ofmKtoawUocH8qNfLjkeBYQ/Gb
	 GClmaddxhbksnvGPKoIPmeNXbW4YuP2MVa3FGWw0ll0ET1y1NCDRdEydXO9d6m/3WUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjYF5NX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EBE606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjYF5NX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF681F00A07;
	Mon,  7 Dec 2026 09:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635042;
	bh=/qrWmVVPForll/r4bp118CFzsdYGEugjJtjEqa7WdDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gjYF5NX70KL3NnWEhj5m8ous8fd4n3DLmsXOwr68MrmHOHX+EeMrNn1WPr2f1lK+W
	 97OM2/sihLt22ubih9574gc+DQ/N3jfGA0/XJo81Dbu77A8L39g5CPay0+JYeuYDh4
	 L/DdgVVFtDeE6qocMpb83KBkSmM9BYWsq2cvy+TYvbsWpUkZXoF9uy7JqIJRnq8ptW
	 9g+jKjwoKLOuVajC1eumfRaCl+NnuGOFtmv5Sg2SjsuJ5LzQTPfGRf1hm+hp4Wln6W
	 ivKDmr/40sAmU/npD70oQwG9V9FigQM8qA9BzE0ir9HblI2JSs/OAZImGk7ZKyBapz
	 Rn4irTzz0DFPQ==
Message-ID: <sashiko-outbox-253673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC
 nodes to SP7021 DTSI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Gaylard" <ag@ffroot.co.za>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207085848.397481-4-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
 <20261207085848.397481-4-ag@ffroot.co.za>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:17:21 +0000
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
- [Low] ARM: dts: sunplus: board gpio-leds in SoC DTSI and undocumented
  node rename
--

commit 51830889f4eac50bde37d3fcfab2ec03bf51e353
Author: Andrew Gaylard <ag@ffroot.co.za>

ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI

This commit adds PWM, watchdog, and eMMC nodes to the SP7021 SoC DTSI,
moves the integrated memory node into the DTSI, removes three
board-specific pinmux nodes, and adds a label to the gpio-leds node.

> diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi b/arch/arm/boo=
t/dts/sunplus/sunplus-sp7021.dtsi
> index ae9bbe0320b8d..9963501b6a41e 100644
> --- a/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi
> +++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi

[ ... ]

> -	leds {
> +	leds: leds {
>  		compatible =3D "gpio-leds";
>  		pinctrl-names =3D "default";
>  		pinctrl-0 =3D <&leds_pins>;
> -		system-led {
> +		led-0 {
>  			label =3D "system-led";
>  			gpios =3D <&pctl 0 GPIO_ACTIVE_HIGH>;
>  			default-state =3D "off";

[Severity: Low]
Should the leds node and leds_pins be moved to sunplus-sp7021-demo-v3.dts
instead of adding a label here?

Board-level hardware does not belong in the SoC DTSI per
Documentation/devicetree/bindings/dts-coding-style.rst.  Keeping gpio-leds
enabled in sunplus-sp7021.dtsi means any future SP7021 board that does not
override or disable &leds will drive GPIO 0 as an active-high heartbeat.

Also, renaming system-led to led-0 is not mentioned in the commit message
even though commit "ARM: dts: sunplus: add Tibbo LTPP3G2 board" relies on
that name to override &leds; moving leds and leds_pins into the Demo-V3
board DTS avoids that coupling too.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085848.3974=
81-1-ag@ffroot.co.za?part=3D3
