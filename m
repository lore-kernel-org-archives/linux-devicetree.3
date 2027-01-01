Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829108;
	b=UdiwfeXICoyHj9nVJD7dtEuAER4Cn1w0OGM6ezeo4j5E9nAI5w6ZCKTHwt3WNRkCmAEH
	 4DVYtvsKp6w2t2fVdKtarrl+u1C5wN7qfUvDZLHeZdZIG5wxCgvMUi1OAsWlc17jZWEYp
	 b/tyJktphlvo+ewD6LGWxVjsRJcsOUwYMwr7XxnchGYJ3V5oHbjq4i0WxbWHCzy36k2LB
	 s93r0MYcBNdonQep6xkXLPQvrU8XstU6vBo2Vf+Ax8NZC1ibkLtkpgwLluWJsYuyA6T6m
	 pyn/1PRnCPdnIwnISnZB0r51WHdzghwtH4FGLtte+wqjafRRuE+ktRFOECRdbo2VjSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DycyFoFcuOUvkJO5rH93uduWlZj2RPVWPdonpofEewc=;
	b=SYyu3CghTjizWdqxIl0L+geD1kvYDWpRK3X5MDEfgtkqGkxe9lNa+mkGiBhWc8+oiXLw
	 v3XeZi9mgYTssxkV0147eVwSQosS63sxn2RkhMo0qCDmy9kXeexFcFZFLCL2x4sqGt7Eb
	 91CMak3+oCYEQvQEwfEBW29dOkhyR1rG5aYCSgapmI/b9ze0g+LAQ7dgD0CrvYQQxwzN1
	 pUhkAN7+KcmguCReQfezBmYcQyY2FDlQLKfE60htKaNG6so5801mU7RpNYCHDRpJoJdaW
	 qWT3CwW3X15IRu56P8Zw4ER+iQbD5yiWvhXsLB6L/tTHtgE6xBezXOO28b1vTWxH7MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gsue3cqN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445AF606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 18:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gsue3cqN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A67731F000C4;
	Fri,  1 Jan 2027 18:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829107;
	bh=DycyFoFcuOUvkJO5rH93uduWlZj2RPVWPdonpofEewc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gsue3cqNDRNuol+zwq9J6aPyHDIf6VQTYDotsmHCRplHUrZ4uRvvPM2JZud16943P
	 YioJPOrJCQ7Ahl6jEqnAVLH9cQDuexb+LOnTDiZsru/SDDAYJw71+2bBBeBSUYrUnH
	 j2Afd0FLKgYxWQBe00BqWrZfeqLGr1JKPdaYKIlD3s0MqFs9btZzzcbggx9LmY1LqE
	 V315vYmlS4l6fKeMPekyJntJ6RILq59Mszwb+uCEWVMG6DZKXKmtMuMn9CqC/KiL4l
	 Yl0eYvL+yXkb2F8ZHDf15hTuKveEAb/m9nNzjJY6RIr5CIZFEGEK3hsdKcZcMLjdUW
	 vpt538jXkFjOw==
Message-ID: <sashiko-outbox-294922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-rpi-5: Add LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@debian.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270101182655.2855295-2-ukleinek@debian.org>
References: <20270101182655.2855295-2-ukleinek@debian.org>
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
Date: Fri, 01 Jan 2027 18:45:07 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm64: dts: broadcom: rp1_gpio in base dtsi couples led-stat
  probe to RP1
- [Medium] arm64: dts: broadcom: mmc0 LED trigger without mmc0 alias is
  nondeterministic
- [Low] arm64: dts: broadcom: deprecated label property used on new RPi5
  LED nodes
- [Low] arm64: dts: broadcom: led-stat lacks pinctrl-0 for aon_gpio9
  without ranges
--

commit 74d40691566ef0df7cb067ad07e4583b2f7e8228
Author: Uwe Kleine-K=C3=B6nig <ukleinek@debian.org>

arm64: dts: broadcom: bcm2712-rpi-5: Add LEDs

This commit adds a gpio-leds node with PWR and STAT LEDs to the Raspberry Pi
5 base devicetree.

> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arc=
h/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> index d81498fd57dbd..6bd3da1a11b8e 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> @@ -71,6 +71,21 @@ power: power {
>  		};
>  	};
> =20
> +	leds {
> +		compatible =3D "gpio-leds";
> +
> +		led-pwr {
> +			label =3D "PWR";

[Severity: Low]
Should these new LED nodes use color and function instead of the deprecated
label property?

Documentation/devicetree/bindings/leds/common.yaml deprecates label in
favor of color and function (LED_COLOR_ID_* and LED_FUNCTION_*).
led_compose_name() uses label verbatim, locking in non-standard
/sys/class/leds/PWR and /sys/class/leds/STAT sysfs ABI names.

> +			gpios =3D  <&rp1_gpio 44 GPIO_ACTIVE_LOW>;
> +		};

[Severity: Medium]
Should led-pwr live in bcm2712-rpi-5-b.dts in its own gpio-leds node
rather than here?

rp1_gpio is defined in rp1-common.dtsi (included only by
bcm2712-rpi-5-b.dts), so referencing &rp1_gpio here breaks the separation
between SoC and RP1 peripherals documented in bcm2712-rpi-5-b.dts.

Putting led-pwr and the SoC-attached led-stat under one gpio-leds node
also couples their probes: in gpio_leds_create(), -EPROBE_DEFER from
devm_fwnode_gpiod_get() on any child aborts the entire device.

With default arm64 defconfig (CONFIG_LEDS_GPIO=3Dy, CONFIG_PCIE_BRCMSTB=3Dm,
CONFIG_MISC_RP1=3Dm), led-stat cannot register until PCIe and the RP1
driver probe, or at all if RP1 is disabled.

> +
> +		led-stat {
> +			label =3D "STAT";
> +			gpios =3D <&gio_aon 9 GPIO_ACTIVE_HIGH>;

[Severity: Low]
Does led-stat need a pinctrl-0 state to mux aon_gpio9 as GPIO?

gio_aon in bcm2712.dtsi has no gpio-ranges property, so
gpiochip_generic_request() returns early without calling into pinctrl_aon.
Because aon_gpio9 has alternate functions such as uart1 and aon_pwm,
toggling gio_aon 9 silently fails if firmware leaves it on another mode.

Adding pinctrl-names and pinctrl-0 selecting function =3D "gpio", as other
GPIOs in this file do, avoids relying on bootloader pinmux state.

> +			linux,default-trigger =3D "mmc0";
> +		};
> +	};

[Severity: Medium]
Can the mmc0 default trigger bind to the wrong MMC controller without an
mmc0 alias?

Both sdio1 (SD card) and sdio2 (onboard WiFi) are enabled, and no mmc0
alias is defined.  Without one, mmc_alloc_host() assigns indices in probe
order and mmc_add_host() names the LED trigger from that index.

Because sdio1 and sdio2 have different regulator and pinctrl dependencies,
sdio2 can probe first and claim mmc0, making led-stat blink on WiFi
traffic instead of SD card activity.

Adding mmc0 =3D &sdio1; to the aliases node would pin mmc0 to the SD card
slot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101182655.2855=
295-2-ukleinek@debian.org?part=3D1
