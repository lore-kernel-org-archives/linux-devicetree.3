Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511413;
	b=NsqtQBzGqq7+Gx0sf5xzpKAw2DH99/g1P36FeUKp2YGLKnk6W2AhOYVM7ZoURzyZ9afA
	 a3rkX4tzpIybry8WSJOIjCkeeT+heWHfOT1jnRU0NG4HAod+tQ45bsMTG4GVv862sTiC3
	 86b003L3hVcvfiWNLZ4CaYUAyi2ZZhgedrxHkpkjnTYG3NiQ5oIojVuC+lOpvya1u3eY5
	 YZp+Ni1ZD7ZFBrHa8wp5kkh48EOn1JhgEUdpCZALc2bwfG7NxJ+829eClP4sSUD8wGz8s
	 Q4Q6Uw66/hWBwoYrC6KZuWiW+ZoFJ+9VGVBkdyXUXrjSIGTfeZop2orRGpY7Zoj3PAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D8gLheEPNwmGHvzVaicvMB37p0np0xj/YA77QsJBP4g=;
	b=hbLvepvv4B8dcPwBXUnRK2LoVlAesMeKqUlYUW0v6AXq267W0+HOr8wHV8C0n1IVYimS
	 hXsfnzL0Qjj90Bvvk7CkPov8Nh367fDRzF252uxsUbz7RnA4HL2nEIDTDWakBtOzRAAct
	 FUqkBA0pJc/7qyStu/wyZUlBwK0oTVhsTdv8X3i3r8EEBOyyEs9FXqpw4zHfO56smOUaa
	 PaVGsVlFA4VHQ15fui5IUdXpWmKkCQ5hR5qZABIHs/zy+obAFex9GeFIafw5RUS8wC5VK
	 5EU6t75kpsoXzbp5HXHE5wMvgHLFUi/VfdmF3Hf1hWMZSl5GSt6OgrXZ+7veyfJt9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+E5PLBl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357B3606A339
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+E5PLBl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD461F01569;
	Thu, 17 Dec 2026 12:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511412;
	bh=D8gLheEPNwmGHvzVaicvMB37p0np0xj/YA77QsJBP4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y+E5PLBlMnwI6hwafdtghUYPC9V17zmghFC9lXuY8CoMWD+YatBTJ8uYhEZH8uvQ2
	 VCmaYTMjbFMIjEDWyk5pFaLY18Rg0jUQWZa8aeBCDyoJVutzH3u/dmNYppJPtB9FeP
	 7F9nxQwDWi7yMqijUFZuCWo/wkcrB1z3xhEN02dCmgO00PW/9ChBhWwbUgBea+O2ob
	 OW3o8CwYbwY3kWqqWnUFEgiJlhqlvKbXgqmYB4NJ5LU9WL3h3mwgACG63sVz/EuGX5
	 mmXDM9hoB2R6VRlTsSpR/YhZeZJ7XnnU7hWAjjXA+0f2ESqen+b3KU484I9NifCvIc
	 WmoOxfMkB8gxg==
Message-ID: <sashiko-outbox-275242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Lishchyshen" <david@daika.dev>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217123324.454337-3-david@daika.dev>
References: <20261217123324.454337-1-david@daika.dev>
 <20261217123324.454337-3-david@daika.dev>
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
Date: Thu, 17 Dec 2026 12:43:32 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] arm64: dts: amlogic: permanent gpio-hogs for MT7663U power
  and BT reset
- [Medium] arm64: dts: amlogic: vddcpu uses vin-supply instead of
  pwm-supply
- [Medium] arm64: dts: amlogic: pwm_ij missing pinctrl-0 binding for
  pwm_j_pins
- [Low] arm64: dts: amlogic: vddcpu mixes pwm-dutycycle-range with
  voltage-table
- [Low] arm64: dts: amlogic: non-generic pwm-leds node name instead of
  led-controller
--

commit 6d246b584b3c56454e0ebd7c1840e20e83f6ec45
Author: David Lishchyshen <david@daika.dev>

arm64: dts: amlogic: add Xiaomi TV Stick 4K

This commit adds the initial Device Tree for the Xiaomi TV Stick 4K (soul),
an Amlogic Meson S4 S905Y4 based streaming stick, and adds it to the
amlogic dtb Makefile.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts =
b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
> new file mode 100644
> index 0000000000000..16b25681f3bee
> --- /dev/null
> +++ b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
> @@ -0,0 +1,192 @@

[ ... ]

> +	pwm-leds {
> +		compatible =3D "pwm-leds";

[Severity: Low]
Should this node be named led-controller instead of pwm-leds?  Devicetree
guidelines prefer generic node names, and leds-pwm.yaml uses led-controller
for compatible =3D "pwm-leds".

[ ... ]

> +	vddcpu: regulator-vddcpu {
> +		compatible =3D "pwm-regulator";
> +		regulator-name =3D "VDDCPU";
> +		regulator-min-microvolt =3D <689000>;
> +		regulator-max-microvolt =3D <1049000>;
> +		vin-supply =3D <&main_5v>;

[Severity: Medium]
Should this be pwm-supply instead of vin-supply?  pwm_regulator_desc sets
.supply_name =3D "pwm", so regulator_resolve_supply() looks up pwm-supply a=
nd
ignores vin-supply, leaving vddcpu unlinked from main_5v and falling back
to the dummy regulator (or deferring probe without full constraints).

> +
> +		pwms =3D <&pwm_ij 1 1500 0>;
> +		pwm-dutycycle-range =3D <100 0>;
> +
> +		regulator-boot-on;
> +		regulator-always-on;
> +
> +		/* Voltage Duty-Cycle */
> +		voltage-table =3D <1049000 0>,

[Severity: Low]
Can pwm-dutycycle-range be dropped here?  When voltage-table is present,
pwm_regulator_probe() takes the table path and never reads
pwm-dutycycle-range, which is only used in continuous voltage mode.

[ ... ]

> +&gpio {
> +	/*
> +	 * The onboard MediaTek MT7663U USB Wi-Fi/BT combo chip requires
> +	 * power-enable and BT reset lines to be asserted high to enumerate
> +	 * on the internal USB2 bus.
> +	 */
> +	bt-reset-hog {
> +		gpio-hog;
> +		gpios =3D <GPIOD_10 GPIO_ACTIVE_HIGH>;
> +		output-high;
> +		line-name =3D "bt-reset";
> +	};
> +
> +	wifi-power-hog {
> +		gpio-hog;
> +		gpios =3D <GPIOD_6 GPIO_ACTIVE_HIGH>;
> +		output-high;
> +		line-name =3D "wifi-power-en";
> +	};
> +};

[Severity: Medium]
Should these two gpio-hogs be omitted until USB support is added?

Because meson-s4.dtsi does not yet have USB controller nodes, hogging
GPIOD_6 and GPIOD_10 keeps the MT7663U powered on and out of reset with no
driver to manage or suspend it.

gpiod_hog() also permanently claims both lines for the GPIO chip, baking a
workaround into the Devicetree ABI that prevents future regulator,
power-sequencing, or btusb reset-gpios consumers from requesting them.

[ ... ]

> +&pwm_ij {
> +	status =3D "okay";
> +};

[Severity: Medium]
Is pwm_ij missing pinctrl-0 =3D <&pwm_j_pins> and pinctrl-names =3D "defaul=
t"?

vddcpu uses pwm_ij channel 1 (PWM_J on GPIOE_1), and meson-s4.dtsi already
defines pwm_j_pins.  Without binding it here, Linux relies on bootloader
pinmux state and leaves GPIOE_1 unclaimed by pinctrl, allowing another
consumer to claim and remux the CPU voltage control pin without conflict.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217123324.4543=
37-1-david@daika.dev?part=3D2
