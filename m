Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955577;
	b=5NpnHBNwT6rlQPwSfZpb66I3uR4vlou+nqrZJpWyK+otZDk2ZubOPKRrsIXh0PT1rzUk
	 9sshRqr+N3z4JEfO9zSiucR6DEnpcp3dcKTEzZQiRPDpuNSYlSr3+DrobE9qbHxm/+NK+
	 5Rimml+hCkksnwkqiveuyFXANZkUJOzLMz7flZY797Rdlghw+uPMkFtPEg/Yc/x2Winvf
	 HXPS4dAEZCyJ0aU7Lu5ukT1vqktvkLyc7W3W0Ezlnhn6iIAyAKtMiT7/WiH7J/H8DDtBd
	 Gywi3Y+EpMz0dJN7q/PVfkg+uuEfO2HyOaCTu1+3jRAGVGZRCIVDVYzyNkMB2+hP/oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H02LeWDv25ENyyvZ26S39Ux/vFgCNofAjo0cFUP5Iws=;
	b=XiujfYaB33hEEPO7EBdGgL8kihK6AVazMj8V3z+O+pULOXdggAewAaTZ14C8FyLG0gc2
	 dUCWP+bDxlkisrE62HVVAISRN0/nSUY/krVt3Xb+Et4hWG1pXDbDmkHyxd8sHw2t9i0Gt
	 jC7+D2Wb655fVJu4bGGRp2K1Vc1NwoddnVuUUA7HrjdptrBHqpy+n+329CglmhxgI5Lia
	 KMxb7O8IK/FPlaAHx3IeDch5RIlsWtuYSiIOjkEpEimwQldGESM7UExiAnBn+cPW4vr93
	 pZYx77/AJ8rBd3gUhBinc+3W6bFVttYJCfvIOOxhoKd2yfEFLQCUIAKLY1VI1Q/541w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RU/mloq1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974F7606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RU/mloq1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CBD71F000D9;
	Tue, 22 Dec 2026 16:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955577;
	bh=H02LeWDv25ENyyvZ26S39Ux/vFgCNofAjo0cFUP5Iws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RU/mloq1pzQdjPAJkHcoY8bSaVXHgHK9QtBm3PpNHSC5Ww9kUOz70h8X8gbmS4bHC
	 qn5z074fyG5utbta3YMfz4UJS2v5v1NeF0ZeCotAxuVIX9s+O9TQ/LQWkjmqpdGlEg
	 ZiDN3CSEeadb2I9ZNUNW7u7hi3IML7XGnlStuVBkOhUI1epn6/8mU85fiyi3rUL/gH
	 XAJKCOEh3Lye3ldzGME6EM/gPcrFR8FGBrnw5BatW5Y3FUY1bBiPFMz/9ooBsUW0cd
	 6WeLt3oqi7T3zwkDkXyfDWS0MVkOnFOQBcUKPrpao6ro3bW3ARc0jBhOgiYU2HXaM/
	 97s3pEayaWi3g==
Message-ID: <sashiko-outbox-284570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ARM: dts: rockchip: Add Tronlong TL3506-MiniEVM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Changjie" <liuchangjie1228@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-b4-tl3506-minievm-v1-3-c48bdb63d136@gmail.com>
References: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
 <20261222-b4-tl3506-minievm-v1-3-c48bdb63d136@gmail.com>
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
Date: Tue, 22 Dec 2026 16:06:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ARM: dts: rockchip: sdmmc sd-uhs-sdr25 breaks warm reboot and
  RMII1 rail
- [Medium] ARM: dts: rockchip: uart0 lacks PLL parent for
  CLK_FRAC_UART_MATRIX0_MUX
- [Low] ARM: dts: rockchip: vdd_adj_sd startup-delay-us ignored on
  voltage switch
--

commit 02ac2073f975c8bb1358601fee727cfe9f58331a
Author: Liu Changjie <liuchangjie1228@gmail.com>

ARM: dts: rockchip: Add Tronlong TL3506-MiniEVM

This commit adds the devicetree for the Tronlong TL3506-MiniEVM board based
on the Rockchip RK3506J, enabling SPI NAND, microSD, dual RMII Ethernet,
UART0, GPIO LEDs, and SARADC buttons.

Link: https://www.tronlong.com/productinfo173.html

> diff --git a/arch/arm/boot/dts/rockchip/rk3506j-tronlong-tl3506-minievm.d=
ts b/arch/arm/boot/dts/rockchip/rk3506j-tronlong-tl3506-minievm.dts
> new file mode 100644
> index 0000000000000..cbac79467a977
> --- /dev/null
> +++ b/arch/arm/boot/dts/rockchip/rk3506j-tronlong-tl3506-minievm.dts
> @@ -0,0 +1,238 @@

[ ... ]

> +	/* The second RMII PHY shares the SD I/O voltage. */
> +	vdd_adj_sd: regulator-adj-sd {
> +		compatible =3D "regulator-gpio";
> +		gpios =3D <&gpio0 RK_PD0 GPIO_ACTIVE_HIGH>;
> +		gpios-states =3D <1>;
> +		pinctrl-0 =3D <&sd_voltage>;
> +		pinctrl-names =3D "default";
> +		regulator-name =3D "vdd_adj_sd";
> +		regulator-always-on;
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <3300000>;
> +		startup-delay-us =3D <100000>;
> +		states =3D <1800000 0>, <3300000 1>;
> +	};

[Severity: Low]
Does startup-delay-us have any effect on vdd_adj_sd?

In drivers/regulator/gpio-regulator.c, gpio_regulator_probe() stores
startup-delay-us only in desc.enable_time, which is used when enabling a
regulator.  Voltage transitions in _regulator_set_voltage_time() ignore
enable_time and only honor ramp_delay or settling_time constraints.

Since vdd_adj_sd is regulator-always-on with no enable-gpios,
startup-delay-us is never applied during 3.3 V / 1.8 V switches.  If a
settling delay is needed on voltage changes, regulator-settling-time-us
should be used instead; otherwise startup-delay-us can be dropped.

[ ... ]

> +&sdmmc {
> +	cap-sd-highspeed;
> +	cd-gpios =3D <&gpio0 RK_PB0 GPIO_ACTIVE_LOW>;
> +	disable-wp;
> +	no-mmc;
> +	no-sdio;
> +	pinctrl-0 =3D <&sdmmc_bus4>, <&sdmmc_clk>, <&sdmmc_cmd>, <&sd_detect>;
> +	pinctrl-names =3D "default";
> +	sd-uhs-sdr25;
> +	vmmc-supply =3D <&vdd_3v3_som>;
> +	vqmmc-supply =3D <&vdd_adj_sd>;
> +
> +	status =3D "okay";
> +};

[Severity: High]
Does enabling sd-uhs-sdr25 break warm reboots and disrupt gmac1?

vdd_3v3_som is regulator-always-on with no power-control GPIO.  Once a UHS-I
SD card enters 1.8 V signaling via CMD11, it stays latched at 1.8 V until
VDD is power-cycled.

On warm reboot or mmc_power_cycle(), VDD stays on while vdd_adj_sd resets to
3.3 V via gpios-states =3D <1> and mmc_set_initial_signal_voltage(), driving
3.3 V onto 1.8 V-latched I/O lines and breaking card re-enumeration.

vdd_adj_sd also powers the GPIO bank 3 I/O domain shared with eth_rmii1, so
SD card hotplug or UHS-I switching toggles the rail between 3.3 V and 1.8 V
under live gmac1 traffic.  Since SDR25 runs at the same 50 MHz rate as 3.3 V
cap-sd-highspeed, dropping sd-uhs-sdr25 avoids both hazards.

> +&uart0 {
> +	/* Provide an exact multiple of the UART0 baud clock for 115200. */
> +	assigned-clocks =3D <&cru CLK_FRAC_UART_MATRIX0>;
> +	assigned-clock-rates =3D <18432000>;
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Should uart0 also assign a PLL parent to CLK_FRAC_UART_MATRIX0_MUX?

In drivers/clk/rockchip/clk-rk3506.c, CLK_FRAC_UART_MATRIX0_MUX defaults at
index 0 to xin24m (24 MHz), and CLK_FRAC_UART_MATRIX0 is registered without
CLK_SET_RATE_PARENT so setting its rate cannot reparent the mux.

rockchip_fractional_approximation() requires the parent clock to be at least
20 times the target rate (368.64 MHz for 18.432 MHz).  If the bootloader
leaves the mux on xin24m, the fractional divider uses m=3D96, n=3D125 (a 1.=
30
ratio), driving UART0 from an out-of-spec, high-jitter clock.

Assigning CLK_FRAC_UART_MATRIX0_MUX to a PLL such as PLL_GPLL via
assigned-clocks and assigned-clock-parents removes this firmware dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-tl3506-=
minievm-v1-0-c48bdb63d136@gmail.com?part=3D3
