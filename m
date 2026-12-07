Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635240;
	b=Z8nlCnjvG8uVUQnn9+bAj7zjJ0tJmgbcQnQjFoHQ6/J+nPkJm9PECB5TicAr4p10Ueda
	 iUZnb2Q+50WditwaBXyueFYQWM8ybONGe78gQOS1cNH+JLQZqYH/TjxP6j5QKXkf37sS8
	 pCs3EMd9oQ9YQ1iylXE6UGKSmE08sxahYyrW1cmixTQdvXu829kACBkEKktKqDIyomM5X
	 g08zuH9ZLXzhrTuuYQgPYjRVClIvSU/CcSW7gKNHwg1sp3fzqtSfGJzeAcBcvxRTLcGxa
	 x9inQT88Dp5RkRjQtCN+1TG4J76Wn/C0Nfc7GWVF1A58alq9L0XFksTF3QqDvMPxBnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7td1j4W6XbBiZ3h7ChVPhcD0ghjvIRw0BpeDUy2nqw8=;
	b=RPLz3ifLtTP6R08TI4Y0Xft0xwbW5htR8ZgxvJBbR/VX44cEUc+0heaMZcWICH7JDJlO
	 /iyEwoaiD0GtPZcTNpt6GOMutbMLuhZAynHeYgBS9dcVc1p/1ssbJKrIzfs8eXCNVfvNT
	 t8DoCn2ZY8M7U4nLpN6ko0PGiNGhCoIKFikIcuvyeBfxgREqhZEiPgBEx1pOguzKY/BZa
	 nwqNpon+tcvik2CybgnyLJfW89rJ6PcdfXZNhRXB22sSIYW4vowF+BBh5jEexiDN1f/hs
	 /ZshFdsqwhwVvI2xWigpaxrUEZ6tC8MiGQhS+kBrS6eKqZ4bVml+yAlI6mSmfAhiGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOgqhetM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9315606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOgqhetM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7621F00A14;
	Mon,  7 Dec 2026 09:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635240;
	bh=7td1j4W6XbBiZ3h7ChVPhcD0ghjvIRw0BpeDUy2nqw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FOgqhetM3RgNwnAAiiiE14TNnMYSa0lni9KuJmIOVwERHN/ZKwhDrTajrCYtXvPpd
	 eWTxxMm1Wn0YT+211xhDRBm4SfeCxuoBuBJLvj6hoReObmG9kVqNjEr7Jxx8e6RI4l
	 HbQIcK0lquN+p9Pqn5afwuetgrA6Or3gQV+R5YkggZDBq9Jd0fZ9kHK8d/RkBqJWW3
	 LfFyoelPSNX4KgkSQATH28Se2GrhkZ/N8wM08q11Q7akutRu3QSXnM8W95Z9HySRMZ
	 yF3RcbRhhiOtlWnRrlDEHx/Klh2L2a4zHn6Y4p4fx88I6ssb53Fda2blQazkU3xnRg
	 y3sUCamUWVLyg==
Message-ID: <sashiko-outbox-253683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Gaylard" <ag@ffroot.co.za>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207085848.397481-6-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
 <20261207085848.397481-6-ag@ffroot.co.za>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:20:39 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ARM: dts: sunplus: zero-flag GPIO pinctrl hog
  pins_gpio_nobinded is a no-op
- [Low] ARM: dts: sunplus: leds sleep pinctrl state leds_s0_slp is
  unused and a no-op
- [Low] ARM: dts: sunplus: deprecated label property used in leds child
  nodes
- [Low] MAINTAINERS: ARM/TIBBO LTPP3G2 BOARD entry is out of
  alphabetical order
--

commit 0b466f0f37fde657cd9a74735fc9e928383c0570
Author: Andrew Gaylard <ag@ffroot.co.za>

ARM: dts: sunplus: add Tibbo LTPP3G2 board

This commit adds the devicetree source for the Tibbo LTPP3G2 board based on
the Sunplus SP7021 SoC, wires it into the sunplus DTS Makefile, and adds a
MAINTAINERS entry for the board.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index bb36b126e5315..5cda2447d592d 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3855,6 +3855,12 @@ F:	drivers/reset/reset-sunplus.c
>  F:	include/dt-bindings/clock/sunplus,sp7021-clkc.h
>  F:	include/dt-bindings/reset/sunplus,sp7021-reset.h
> =20
> +ARM/TIBBO LTPP3G2 BOARD
> +M:	Andrew Gaylard <ag@ffroot.co.za>
> +L:	linux-arm-kernel@lists.infradead.org
> +S:	Maintained
> +F:	arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
> +
>  ARM/Synaptics SoC support
>  M:	Jisheng Zhang <jszhang@kernel.org>
>  M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>

[Severity: Low]
This entry is out of alphabetical order in MAINTAINERS.  It belongs
between ARM/TEXAS INSTRUMENTS NSPIRE ARCHITECTURE and ARM/TOSHIBA VISCONTI
ARCHITECTURE rather than before ARM/Synaptics SoC support.

> diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts b/arch/=
arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts
> new file mode 100644
> index 0000000000000..2d321c41067cd
> --- /dev/null
> +++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts

[ ... ]

> +&leds {
> +	pinctrl-names =3D "default", "sleep";
> +	pinctrl-0 =3D <&gpio_leds_pins>;
> +	pinctrl-1 =3D <&leds_s0_slp>;

[Severity: Low]
Is the sleep pinctrl state (leds_s0_slp) needed here?  gpio_led_driver
defines no dev_pm_ops and never selects the sleep state.

Even if it were selected, leds_s0_slp uses zero-flag SPPCTL_PCTL_G_GPIO
entries, which perform no register writes in sppctl_pin_config_set() and
leave pins 6 and 7 configured as outputs.

> +	led-0 {
> +		label =3D "system-led";
> +		gpios =3D <&pctl 6 GPIO_ACTIVE_HIGH>;
> +		default-state =3D "off";
> +		linux,default-trigger =3D "heartbeat";
> +	};
> +	led-1 {
> +		label =3D "SG";
> +		gpios =3D <&pctl 7 GPIO_ACTIVE_HIGH>;
> +		linux,default-trigger =3D "mmc0";
> +		default-state =3D "off";
> +	};
> +};

[Severity: Low]
Should these LED nodes use the function and color properties instead of
label?  Documentation/devicetree/bindings/leds/common.yaml marks label as
deprecated for new devicetrees in favor of function and color.

[ ... ]

> +&pctl {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pins_gpio_nobinded>;

[ ... ]

> +	pins_gpio_nobinded: pinmux-gpio-nobinded-pins {
> +		sunplus,pins =3D <
> +			SPPCTL_IOPAD(30, SPPCTL_PCTL_G_GPIO, 0, 0)   /* was L2SW_LED_FLASH1 */
> +			SPPCTL_IOPAD(39, SPPCTL_PCTL_G_GPIO, 0, 0)   /* was L2SW_LED_ON1  */
> +		>;
> +	};

[Severity: Medium]
Does pins_gpio_nobinded actually detach pins 30 and 39 from
L2SW_LED_FLASH1 and L2SW_LED_ON1?

sppctl_dt_node_to_map() turns SPPCTL_PCTL_G_GPIO entries into pin-config
maps using the 8-bit flags field (0 here), without creating a mux map.
When pinctrl_enable() claims the hog, sppctl_pin_config_set() sees no
SPPCTL_PCTL_L_* bits set and returns 0 without writing any registers.

Because no GPIO consumer requests pins 30 or 39,
sppctl_gpio_request_enable() never runs either, leaving bootloader
L2SW_LED_FLASH1 and L2SW_LED_ON1 muxing active.  Unmapping them requires
sunplus,zerofunc =3D <MUXF_L2SW_LED_FLASH1 MUXF_L2SW_LED_ON1>;.

pins_bt_reset below uses the same zero-flag SPPCTL_PCTL_G_GPIO entry and
will likewise perform no register writes if uart4 is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085848.3974=
81-1-ag@ffroot.co.za?part=3D5
