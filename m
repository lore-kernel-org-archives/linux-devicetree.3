Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397920;
	b=3tqzRnukKeV2RvhAGu9GncXleAgV8zDvDsH7i3g5cz3ozBq3rS+0OdA9kCIdjiq4YD8R
	 lU5k+knJSdIkb/TPbsSSUaAjBcq0e595ltpDnxregOJZuIFo85mvhdV7UMe3D6H6jHVM1
	 cfzWQ+PFxTnTe25IhL3JCnM/hR4sC4Vu/bFfusq+W7Q/i6ArpD4KxFHyZa+0ytxBcLohB
	 t+y+b2wPf5SIrKI/1cMvyrAiLC1WSodYDSYonTSgjqtQ1dui874SNsqslz0Y6G/YJItuJ
	 FP3DLgqnM7j/UejtPD+qg0ZmoU1xiIxRHBkwIe7mrVfVDWhdaBg5bBNNgYi0Oo7XncQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Y6AX3ig9CVSftis+ZzicHpVlZsDAWWzUqnKvDdQMr7c=;
	b=BeWZPc4PBp0SGxcfl82moxDEuVFkX0jfzluNIS6x0kh7VKSGc9L+hw8AVolLm7NEXmqR
	 mAopp16d6tGFkP+M8GbtK6TkZPEoJZvcuG3x4RzaiogFbRRiv9lUfEWpfpWO3B7XIrSD+
	 oM6vWCwSe5gYhAkXmd5klTF2LEDgU+XLnHLkJkSavYIxtOBdzIGdx7k0ffxrVjQjcwGeM
	 h8B69q04fU+ajuOACU38GedwI9jh+dZDMVY/PCsNZVEODbwRPILDVzjt3FfvAIYSZdOHo
	 55z8jfc2yOh6fygi6XPgRWfNyniS4OQ1/9iEKomQZuGr9EmDAf7LqQzezAcb7hgPM8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxiRQqE9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81186606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxiRQqE9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6CB1F000C2;
	Fri,  4 Dec 2026 15:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397920;
	bh=Y6AX3ig9CVSftis+ZzicHpVlZsDAWWzUqnKvDdQMr7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gxiRQqE9H2V5J9YAxfK8mVj7H9y16v9TkHtpJBqkDUG6ofvltjSwQPQNlD9In7Bsp
	 YheDx0yiUAZLP8BjAbtXkyAZtqwwRVCY/gg5SarS4fjmBlOR9SIBPnx1w6llv/PIkN
	 SObcUbjS0cGRGdpCzfyR1DQgOMgrHZT7uFT/11Nf28F1DTYD3/lrUn/GEk6N0c+JGT
	 EVqQII8RmTb/fu2v1bSY3tumNHGHtY0SN3ZQaraRLfrB08lP70QaM1Dov8Z3X2IE2U
	 OO6qu/1Y8HtHCoutvtiIVmbBhNQtpa0EiYl91YSXVNAyyk10VzNeMuaFxG2tzv4HhY
	 1fACbHR/cWupg==
Message-ID: <sashiko-outbox-250090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/20] ARM: dts: ux500: Correct GPIO key descriptions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linus Walleij" <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-11-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
 <20261204-ux500-dts-after-powerdomains-v2-11-989e676de581@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:25:19 +0000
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
- [High] ARM: dts: ux500: GPIO145_C13 conflict between SSP0 and
  gpio_keys on pre-v60 HREF
--

commit ee327195e3c4539acb9f1d627b502a3da8c410a9
Author: Linus Walleij <linusw@kernel.org>

ARM: dts: ux500: Correct GPIO key descriptions

This commit updates ux500 gpio-keys node names to drop unit addresses,
removes unused address/size cells and vdd-supply properties, and moves
the pre-v60 HREF proximity sensor override after the UIB includes.

[ ... ]

> diff --git a/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts b/arch/arm/boo=
t/dts/st/ste-hrefprev60-stuib.dts
> index 5dbf6395daa37..f6f1459221695 100644
> --- a/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts
> +++ b/arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts
> @@ -13,6 +13,14 @@ / {
>  	model =3D "ST-Ericsson HREF (pre-v60) and ST UIB";
>  	compatible =3D "st-ericsson,mop500", "st-ericsson,u8500";
> =20
> +	gpio_keys {
> +		pinctrl-0 =3D <&hall_stuib_mode>;
> +
> +		button-139 {
> +			gpios =3D <&tc3589x_gpio 7 GPIO_ACTIVE_HIGH>;
> +		};
> +	};
> +
>  	/* ST6G3244ME level translator for 1.8/2.9 V */
>  	vmmci: regulator-sd {
>  		compatible =3D "regulator-gpio";
> diff --git a/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts b/arch/arm/boot/=
dts/st/ste-hrefprev60-tvk.dts
> index a43d4153ef4c9..d9f6a33d5421f 100644
> --- a/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts
> +++ b/arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts
> @@ -13,6 +13,14 @@ / {
>  	model =3D "ST-Ericsson HREF (pre-v60) and TVK1281618 R2 UIB";
>  	compatible =3D "st-ericsson,mop500", "st-ericsson,u8500";
> =20
> +	gpio_keys {
> +		pinctrl-0 =3D <&hall_tvk_mode>;
> +
> +		button-139 {
> +			gpios =3D <&tc3589x_gpio 7 GPIO_ACTIVE_HIGH>;
> +		};
> +	};
> +
>  	/* ST6G3244ME level translator for 1.8/2.9 V */
>  	vmmci: regulator-sd {
>  		compatible =3D "regulator-gpio";

[Severity: High]
Does keeping hall_stuib_mode/hall_tvk_mode and the inherited button-145
node conflict with spi@80002000 on GPIO145_C13 on pre-v60 HREF boards?

ste-hrefprev60.dtsi enables spi@80002000 with ssp0_hrefprev60_mode, which
muxes ssp0_a_1 including GPIO145_C13 for SSP0 RXD.  Both hall modes apply
gpio_in_pu to GPIO145_C13, and button-145 requests <&gpio4 17>, which maps
to the same pin.

During pinctrl_bind_pins() for gpio_keys, nmk_pin_config_set() switches
GPIO145_C13 to NMK_GPIO_ALT_GPIO and breaks SSP0 RXD.  Since
nmk_pinmux_ops sets .strict =3D true, pin_request() also fails with -EINVAL
on button-145, aborting gpio_keys_probe() (including button-139).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-ux500-dts-=
after-powerdomains-v2-0-989e676de581@kernel.org?part=3D11
