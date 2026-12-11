Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964496;
	b=N1B2N/bLbEfM/WuHI1fpSCDhqPOlmubJJI0bfYxc67vl6xlIUqgkZ/hg0ZJndlvCExQk
	 muQyPwIsjZuoYLU1RYlKQUjTgzDzsWaISzZ2hvIGZ+O9+eOIpJi8kF7QZLt4HfQRb2iMv
	 CzJGJMFNTtK6ceVSsTNWHHnZPuBSkEeQWR4nYmSWV0bWsiGlGAK7TnmFonoJTjAaJLguc
	 3yVmiY3kUn/SGjZAOZHI8JnMMfyGa+DNO6U09OBQTIhm5YgcFUhYNvoXJtYa8U4UQcLa7
	 AcYqzeiGv5smWR9PRhsZO09uFq57ST4y6sEXYXMW5xw6l8nxBt1xnaZ8aLryX52yKDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ipN/tGMYC5bBzFxIe4P5zavvl//DibdKsctlV8qW7/A=;
	b=Vj/OMXVq02ECHgJH9zKLsogx0m1OioOijujCsMr3jZNCzl8oe85M6kxv3RE72Wq2E2N0
	 FSNlCLqJjjRzpd//tL45y8Jvm7UbXSpkGde9ULOq3AutIrQDMr6j/ybflgO5BSxRJW2Gr
	 02BqruAGczt5f3G/3/Rd3di9HVc26JOzU5B559ef/0uCdfP+0zofIHss/f26RY6IvJ4H+
	 d3EmUW3zEn5DADcHwEzCcHg29uSuhWMvM2m/QSmNRmjJpKFsMcM3p19LlFbTrl6u0l+Rf
	 kC0b8LUfvOTDXkHzqIfEMRKn+vE/6L/72NW4Q4s791ogI/ZBKZo5gyeJbqDD1edOI0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyCe2Rel;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2063606A33E
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyCe2Rel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BE841F00A11;
	Fri, 11 Dec 2026 04:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796964496;
	bh=ipN/tGMYC5bBzFxIe4P5zavvl//DibdKsctlV8qW7/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fyCe2RelpiEjfIisnhWiyQdROz2aJx0hC8DiyOVFkA3Ms3tn3KBnVIzSpRX/ftiB1
	 fTKsWxzaIUZgJtjGwdFbA5RMVOzlAk3CsiXXooiUg4Qh4TUYe3XL2nEzxAUBEu4+pF
	 JXcHGbv0rKz5FJD3sHgAKA6adsi+kL5FQAxqDL2fa0lV4rvM25g38+xMiKk3qtgGj5
	 entUG5WmQswXCsH3jdlZIUyiU4izoEKbCoX85JZy97DISZxkuvzdWib+KGjwrYV8EV
	 mWZACiplUqIm737o4LYNMpf2QhjU8wr99IjXGjhi5ZoLEDRoyUdBKUEuR65a8/WE3y
	 pn8rR+qZgB1AA==
Message-ID: <sashiko-outbox-262582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Reply-To: sashiko-reviews@lists.linux.dev
To: Aethersailor <me@asailor.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <010001a263620b77-bb6e7bcc-15ba-496f-b889-c97929f6725f-000000@email.amazonses.com>
References: <010001a2635f1257-8c41961d-106e-416b-ad92-44090471db29-000000@email.amazonses.com>
 <010001a263620b77-bb6e7bcc-15ba-496f-b889-c97929f6725f-000000@email.amazonses.com>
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
Date: Fri, 11 Dec 2026 04:48:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: rockchip: mismatched boot-on on shared GPIO0_D4
  breaks PCIe/Wi-Fi/WWAN
- [High] arm64: dts: rockchip: hdmi_sound enabled without enabling CPU
  DAI i2s0_8ch
- [Medium] arm64: dts: rockchip: vcc3v3_sd always-on blocks UHS-I power
  cycle and glitches boot
--

commit 8f1f3314075ffb027d7ae3ad60201e0443779102
Author: KCrO <2209352301@qq.com>

arm64: dts: rockchip: Add NLnet XiGuaPi V3

This commit adds the device tree for the RK3568-based NLnet XiGuaPi V3
board and adds it to the Rockchip arm64 DTS Makefile.

Link: https://github.com/immortalwrt/immortalwrt/commit/edf9154f6d2436da3af=
2d66606044c3ed8401639

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568-xiguapi-v3.dts b/arch/ar=
m64/boot/dts/rockchip/rk3568-xiguapi-v3.dts
> new file mode 100644
> index 0000000000000..fbdaace393572
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3568-xiguapi-v3.dts

[ ... ]

> +	/* The PCIe clock, Wi-Fi and WWAN rails share GPIO0_D4. */
> +	vcc3v3_pi6c: regulator-vcc3v3-pi6c {
> +		compatible =3D "regulator-fixed";
> +		enable-active-high;
> +		gpios =3D <&gpio0 RK_PD4 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&pcie_en>;
> +		regulator-name =3D "vcc3v3_pi6c";
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +		vin-supply =3D <&vcc5v>;
> +	};

[Severity: High]
Can omitting regulator-boot-on and regulator-always-on from vcc3v3_pi6c
drive the shared GPIO0_D4 pin low and break PCIe, Wi-Fi, and WWAN on boot?

vcc_3v3_wifi and vcc_4v0_5g share GPIO0_D4 with both regulator-boot-on and
regulator-always-on set.  On arm64, CONFIG_GPIO_SHARED routes shared GPIOs
through gpio-shared-proxy.  When vcc_4v0_5g or vcc_3v3_wifi probes first,
reg_fixed_voltage_probe() requests GPIOD_OUT_HIGH and sets the proxy's
default value to 1.

When vcc3v3_pi6c probes afterward without regulator-boot-on, it requests
GPIOD_OUT_LOW.  gpio_shared_proxy_set_unlocked() treats that as a vote
against the default and drives GPIO0_D4 low, cutting power to the always-on
Wi-Fi and WWAN rails.

Because vcc3v3_pi6c is only used as phy-supply on pcie30phy and
rockchip_pcie_phy_init() calls phy_init() before phy_power_on(),
rockchip_p3phy_rk3568_init() times out waiting for SRAM_INIT_DONE while the
refclk is unpowered and never reaches phy_power_on(), leaving GPIO0_D4 low.

Also, pinctrl-0 =3D <&pcie_en> is attached only to vcc3v3_pi6c, so the pin
configuration is not guaranteed before vcc_3v3_wifi and vcc_4v0_5g probe.
Adding regulator-boot-on and regulator-always-on to vcc3v3_pi6c would keep
the shared enable line consistent.

> +	vcc3v3_sd: regulator-vcc3v3-sd {
> +		compatible =3D "regulator-fixed";
> +		gpio =3D <&gpio0 RK_PA5 GPIO_ACTIVE_LOW>;
> +		regulator-name =3D "vcc3v3_sd";
> +		regulator-always-on;
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +		vin-supply =3D <&vcc_3v3>;
> +	};

[Severity: Medium]
Does setting regulator-always-on on vcc3v3_sd prevent sdmmc0 from
power-cycling UHS-I cards?

sdmmc0 enables sd-uhs-sdr50 and post-power-on-delay-ms =3D <800> with
vmmc-supply =3D <&vcc3v3_sd>.  With regulator-always-on set,
_regulator_disable() refuses to turn off GPIO0_PA5 during
mmc_power_cycle(), so a card in 1.8V signaling mode cannot reset back to
3.3V on voltage-switch recovery or warm reboot.

In addition, omitting regulator-boot-on while regulator-always-on is set
causes reg_fixed_voltage_probe() to request GPIOD_OUT_LOW before
set_machine_constraints() re-enables it, creating a brief power-off glitch
on boot.  Replacing regulator-always-on with regulator-boot-on would avoid
the glitch and allow MMC power cycling.

[ ... ]

> +&hdmi_sound {
> +	status =3D "okay";
> +};

[Severity: High]
Will hdmi_sound stay permanently deferred at probe because i2s0_8ch is
still disabled?

In rk356x-base.dtsi, hdmi_sound references sound-dai =3D <&i2s0_8ch>, which
defaults to status =3D "disabled".  Without enabling &i2s0_8ch,
simple_parse_dai() -> snd_soc_get_dlc() returns -EPROBE_DEFER indefinitely,
leaving HDMI audio non-functional.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010001a2635f1257-8c=
41961d-106e-416b-ad92-44090471db29-000000@email.amazonses.com?part=3D3
