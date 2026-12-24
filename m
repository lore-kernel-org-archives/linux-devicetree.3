Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087444;
	b=MZyFUnCJCX1GUdEE/kmNGKfgXEP5iDGkFKuF/eXBXgWcWmTEAFc7TawUwctp4uNWqSGC
	 lnshr7M79tSiht4O3FYH9IHIdR4PvQt/UZepu4Vcq3pN80pcQOvn22QdkgTeRRzw6VjFK
	 anV5hXtTVTaes4WXFJ/totBRWR1uGtkKTjFVdFj6r0WX9qH9grntl3SwrSOZhK49uaNMz
	 CY0zifS/nluBKsMVY1nNQVRqthG4B6Dx5Bue9u1XN2U5Z4ktCSZHWupSVdhhkNVIG1unI
	 f828BcfjE06YkdtGKP6DAER3oSRw8nizZeq0FanZ7YRN4jcI2c7r6707HZnpJWotgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9jY4+FFRy9mYYeaNwk4fV9KOvmBXrSNrMGDmLCaVBog=;
	b=h9xtXRUPB1mVlX5AEpF67F6EG6JtnUHoUXjWUBIbHo/5c5Q5dGT+xtCtoIYWqhEOMSNf
	 Sl2Wr8mSMKGN4Ve0wooM8/Xrz05qGVfYsA4HbYzHE0UOBckFv1CGmWa6hNIF2YNlJQj6E
	 x+HlaDCuESgssu9/G/BGUgLkzKX16MEkD2JC1J/7OiFE1kuxLBjJtce1f5edC4Nx9FLTJ
	 GelfxUEkgiqfbA22ep5EroRrPLOmTWaYMn1UHFd/zGmerpiRV6iWUJsu6CdXPxM8FfV7o
	 v/7vSvjwt/U9HxhjKCOSrSLPGcKNhFjcXt9Ye0Xf8JGw6JIM6J/xma37cCF668mXtWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOEQl6Nt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA88606A333
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 04:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOEQl6Nt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16BA11F000D9;
	Thu, 24 Dec 2026 04:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087444;
	bh=9jY4+FFRy9mYYeaNwk4fV9KOvmBXrSNrMGDmLCaVBog=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LOEQl6NtB0PrG9T2UlOhdNXGW3oE9lsxI6hvinlgpDW8DnR59Js/jAKaDUy+OjSfn
	 Bo1MBXWOPSU0v8q/vn8BIKYu/ZDy2oddvxEeCtSSrBYjS8YcgU3CDcBfke8pTPVXQF
	 Q7/23YtVLDwRwxbyG5zWWfguY5uvsOb+Uu0MNTZf7gXfMbkzu0/fkH0mAwC3KMYc+7
	 ToEn5lfonti2lQ0kpa2TElMnbzSGofDToHInhGdGUxx48naY/sZOIyLejYvchNzJPQ
	 LZaXLbyGk5QISdyb3uNjQP54n1+OyzI/HlMUonHbp/PDAT0ffVQ+VtPjJFRe4HSmtO
	 FpXshG7vUdTzg==
Message-ID: <sashiko-outbox-286875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arthur Saylor" <me@asailor.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <010001a2a64f7793-efa548d1-a90b-41e2-a545-bc29fc9e36b3-000000@email.amazonses.com>
References: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
 <010001a2a64f7793-efa548d1-a90b-41e2-a545-bc29fc9e36b3-000000@email.amazonses.com>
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
Date: Thu, 24 Dec 2026 04:44:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: rockchip: always-on vcc3v3_pi6c triggers
  clk_disable_unused() WARN
- [Medium] arm64: dts: rockchip: rfkill-modem shutdown-gpios polarity
  likely inverted
- [Low] arm64: dts: rockchip: missing regulator-suspend-microvolt on
  RK817 PMU LDOs
--

commit 32c64467f55f679f4938d049450b27356dae097e
Author: KCrO <2209352301@qq.com>

arm64: dts: rockchip: Add NLnet XiGuaPi V3

This commit adds the device tree for the RK3568-based NLnet XiGuaPi V3
board and adds it to the Rockchip arm64 DTS Makefile.

Link: https://github.com/immortalwrt/immortalwrt/commit/edf9154f6d2436da3af=
2d66606044c3ed8401639

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568-xiguapi-v3.dts b/arch/ar=
m64/boot/dts/rockchip/rk3568-xiguapi-v3.dts
> new file mode 100644
> index 0000000000000..33bbe73431098
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3568-xiguapi-v3.dts
> @@ -0,0 +1,777 @@

[ ... ]

> +	rfkill-modem {
> +		compatible =3D "rfkill-gpio";
> +		label =3D "M.2 USB Modem";
> +		radio-type =3D "wwan";
> +		shutdown-gpios =3D <&gpio2 RK_PD7 GPIO_ACTIVE_LOW>;
> +	};

[Severity: Medium]
Is the polarity of shutdown-gpios inverted here?

rfkill_gpio_probe() drives shutdown_gpio logically active at probe, and
rfkill_gpio_set_power() sets it to !blocked.  With GPIO_ACTIVE_LOW,
GPIO2_D7 is driven physically low at boot and when unblocked, and
physically high when blocked.

If GPIO2_D7 connects directly to an active-low M.2 WWAN disable or
power-off pin without an inverter, the modem will be held disabled at
boot and rfkill block/unblock will be reversed.  Other Rockchip
rfkill-gpio nodes use GPIO_ACTIVE_HIGH; if the board has an inverter or
an active-high shutdown pin, a comment noting the polarity would help.

[ ... ]

> +	/* 100 MHz PCIe 3.0 reference clock from the PI6C557-05BLE. */
> +	pcie_refclk: pcie-clock-generator {
> +		compatible =3D "gated-fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <100000000>;
> +		clock-output-names =3D "pcie-refclk";
> +		vdd-supply =3D <&vcc3v3_pi6c>;
> +	};
> +
> +	/* The PCIe clock, Wi-Fi and WWAN rails share GPIO0_D4. */
> +	vcc3v3_pi6c: regulator-vcc3v3-pi6c {
> +		compatible =3D "regulator-fixed";
> +		enable-active-high;
> +		gpios =3D <&gpio0 RK_PD4 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&pcie_en>;
> +		regulator-name =3D "vcc3v3_pi6c";
> +		regulator-always-on;
> +		regulator-boot-on;
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +		vin-supply =3D <&vcc5v>;
> +	};

[Severity: Medium]
Can marking vcc3v3_pi6c always-on and boot-on trigger an unbalanced
regulator disable WARN() in clk_disable_unused()?

Because vcc3v3_pi6c is enabled during regulator registration,
clk_gated_fixed_is_prepared() returns true via regulator_is_enabled()
even when pcie_refclk has never been prepared and clk->supply has
enable_count =3D=3D 0.

If pcie_refclk is still unprepared at late_initcall_sync (for example,
when CONFIG_PHY_ROCKCHIP_SNPS_PCIE3 is a module and PCIe probe defers),
clk_disable_unused() calls clk_gated_fixed_unprepare() ->
regulator_disable(), hitting the WARN() in _regulator_disable().

Omitting regulator-always-on and regulator-boot-on from vcc3v3_pi6c
avoids this while vcc_3v3_wifi and vcc_4v0_5g still keep the shared
GPIO0_D4 asserted at boot.

[ ... ]

> +			vcca1v8_pmu: LDO_REG1 {
> +				regulator-always-on;
> +				regulator-boot-on;
> +				regulator-min-microvolt =3D <1800000>;
> +				regulator-max-microvolt =3D <1800000>;
> +				regulator-name =3D "vcca1v8_pmu";
> +
> +				regulator-state-mem {
> +					regulator-on-in-suspend;
> +				};
> +			};

[ ... ]

> +			vdda0v9_pmu: LDO_REG3 {
> +				regulator-always-on;
> +				regulator-boot-on;
> +				regulator-min-microvolt =3D <900000>;
> +				regulator-max-microvolt =3D <900000>;
> +				regulator-name =3D "vdda0v9_pmu";
> +
> +				regulator-state-mem {
> +					regulator-on-in-suspend;
> +				};
> +			};

[ ... ]

> +			vcc3v3_pmu: LDO_REG6 {
> +				regulator-always-on;
> +				regulator-boot-on;
> +				regulator-min-microvolt =3D <3300000>;
> +				regulator-max-microvolt =3D <3300000>;
> +				regulator-name =3D "vcc3v3_pmu";
> +
> +				regulator-state-mem {
> +					regulator-on-in-suspend;
> +				};
> +			};

[Severity: Low]
Should vcca1v8_pmu, vdda0v9_pmu, and vcc3v3_pmu set
regulator-suspend-microvolt inside regulator-state-mem?

Each RK817 LDO has a separate sleep VSEL register programmed by
rk808_set_suspend_voltage(), which __suspend_set_state() only calls
when regulator-suspend-microvolt is set.  Without it, suspend-to-RAM
leaves these PMU and pmu_io_domains rails at OTP or bootloader defaults.

Setting regulator-suspend-microvolt to 1800000, 900000, and 3300000
ensures the sleep voltages match the active rail voltages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010001a2a64e9441-0b=
d207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com?part=3D3
