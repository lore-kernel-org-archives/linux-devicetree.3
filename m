Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724638;
	b=upf9+vBAbXjEc/j+BpXnRp8dztxTIJ0x5bIX+IdB0RW5PxWVl82qIX2g45NLLZl7wzYA
	 ie2tfydcKtG7Y9R3jOjSPzlPElEvknYOLtNoyM4b2IH8Pu2sY2YXQ1Vira0GUUX045Qmk
	 X9AB1fkVaLGzeNNIn2gmt8Rw6kljlMirzYO7sdpxI+jbO8wAvJ/FLWr/2eYTuQxMehczx
	 Fl9okhBc4ENgpD9Gpy103afvMep83pguQ7jHUKN0r86eBapZIdLqG0EazcQYSE5rRWEp4
	 FPtG/Sd6r4J9kWnGhuGOZW/Nj3wfsIHtUZx8v3nTehc/I81N/03W0Vx/8qiD7bJ1vMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jAmKyBWr9a4u3V4L1fyEwCR91jnbGke/ae8eSQ+GVao=;
	b=Qpf505FnYPoWM6xitmv9CtPEHgKGd33ZITIaLWZo3XLsIptWDAND2Naq7zKqzFgx5X0K
	 9o7Ag24cBR079MnOUyOw60ooGXmTYeA8fzkOBSFrhAkNOLTYo6i1G+FLHIOIguXFVNK9t
	 MSZnFaedKRaEHmd5CKluH7gWDkj1QU0gFDo8tZQONIx1AR4PGrIN1NcqYPgh5vKQ/E34b
	 l9GYlq2yOZ+dWWgLt4nUMy1pY1sx8UZgz9JgdnxfzmFMPNxcdjbZkdqgsznhkXzgYv4jQ
	 mQFpzWrQDyZml7W/Vm/BBEzS20gu8zATjLeRlgtdzQUHPb8IE0yR6/jmhgU1D3qnoCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcX93JEK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A87B606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcX93JEK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB4771F0092B;
	Tue,  8 Dec 2026 10:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724638;
	bh=jAmKyBWr9a4u3V4L1fyEwCR91jnbGke/ae8eSQ+GVao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gcX93JEKYfTxMwQqu5toUT9S8kaMEp17W1J3E/HD3DQl7+kU4GnqJqPPewKJrO1Z+
	 XWck66HoWNAKXTwdhnu+7PbV1uEviex0rzz9YkM16sJiOT02fvCE97+rTApZcVA8+W
	 ZuTM/pQ8ZwjsuHfCNPyLcTCqdZlAFHLTSwC7ym8VijFh7FUpW9QEk9uWSK3Lcq3zA8
	 0iE0ZA8eHwV8ksl8dwfvQLN5L3VNgCO8eoi+H4uhxSiX7o+O4lEPqviW3kXsXHtqEB
	 8J5LEYTaG3nxRMiuIxdgvr7i5TOIKDcSdizWkbe8F2IXa35QLLRzoRXzwcp/pFJ01G
	 dDCKsi+UB/e+g==
Message-ID: <sashiko-outbox-256142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: ti: Add support for K3-am625 byteENGINE
 on byteDEVKIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank Obergfell" <frank.obergfell@bytesatwork.ch>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208094652.524712-3-frank.obergfell@bytesatwork.ch>
References: <20261208094652.524712-1-frank.obergfell@bytesatwork.ch>
 <20261208094652.524712-3-frank.obergfell@bytesatwork.ch>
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
Date: Tue, 08 Dec 2026 10:10:37 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] arm64: dts: ti: undocumented panel compatible
  youritech,et050wv05 on display0
- [High] arm64: dts: ti: incomplete dual-OLDI configuration on oldi0 and
  oldi1
- [High] arm64: dts: ti: conflicting extcon and usb-role-switch on usb0
- [High] arm64: dts: ti: unreferenced PMIC ldo1_reg disabled after boot
- [Medium] arm64: dts: ti: unsupported rgmii-rxid phy-mode on cpsw_port1
  and cpsw_port2
- [Medium] arm64: dts: ti: backlight GPIO1_13 pinmux owned by dss
  instead of lcd_bl
- [Medium] arm64: dts: ti: disabled remoteproc/mailbox nodes and R5F
  schema error
- [Medium] arm64: dts: ti: missing EXTINTn pinctrl for tps65219 PMIC
  interrupt
- [Medium] arm64: dts: ti: invalid IRQ_TYPE_LEVEL_LOW on edge-only
  main_gpio1
- [Medium] arm64: dts: ti: MMC0_CLK and MMC1_CLK wrongly configured as
  PIN_INPUT
- [Low] arm64: dts: ti: unused GPIO1_22 pinmux in touch_pins attached to
  main_i2c1
- [Low] arm64: dts: ti: non-generic fixed regulator node name
  main-supply
- [Low] arm64: dts: ti: custom usb aliases and spi0 alias to disabled
  ospi0
- [Low] arm64: dts: ti: invalid status property on dss_ports OF-graph
  node
- [Low] arm64: dts: ti: unused GPIO1_22 reset pinmux in touch_pins on
  main_i2c1
--

commit 5c459ef0ccb8a4106882a7620972cec58bb1a02f
Author: Frank Obergfell <frank.obergfell@bytesatwork.ch>

arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

This commit adds devicetree files for the bytesatwork K3-am625 byteENGINE
SoM and byteDEVKIT carrier board, and wires k3-am625-bytedevkit.dtb into
the TI arm64 Makefile.

> diff --git a/arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts b/arch/arm64/=
boot/dts/ti/k3-am625-bytedevkit.dts
> new file mode 100644
> index 0000000000000..e2b6bbe3af3e2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
> @@ -0,0 +1,351 @@

[ ... ]

> +	aliases {
> +		serial2 =3D &main_uart0;
> +		mmc1 =3D &sdhci1;
> +		usb0 =3D &usb0;
> +		usb1 =3D &usb1;
> +	};

[Severity: Low]
Should the usb0 and usb1 aliases be dropped? Custom aliases outside the
generic subsystem set are not allowed in devicetree sources, and no Linux
USB controller driver looks up usb aliases. Similarly,
k3-am625-byteengine.dtsi defines spi0 =3D &ospi0 even though ospi0 remains
disabled in both files.

[ ... ]

> +	display0: display {
> +		compatible =3D "youritech,et050wv05";
> +		backlight =3D <&lcd_bl>;
> +		status =3D "okay";

[Severity: High]
Does compatible =3D "youritech,et050wv05" have a binding or DRM panel driver
in the tree? Neither the youritech vendor prefix nor this panel compatible
exists in-tree, which fails dtbs_check and causes tidss_oldi_init() to
return -EPROBE_DEFER indefinitely from devm_drm_of_get_bridge(), preventing
tidss from completing probe.

[ ... ]

> +	oldi0_pins: oldi0-pins {
> +		pinctrl-single,pins =3D <
> +			AM62X_IOPAD(0x260, PIN_OUTPUT, 0) /* (AA5) OLDI0_A0N */
> +			AM62X_IOPAD(0x25c, PIN_OUTPUT, 0) /* (Y6) OLDI0_A0P */
> +			AM62X_IOPAD(0x268, PIN_OUTPUT, 0) /* (AD3) OLDI0_A1N */
> +			AM62X_IOPAD(0x264, PIN_OUTPUT, 0) /* (AB4) OLDI0_A1P */
> +			AM62X_IOPAD(0x270, PIN_OUTPUT, 0) /* (Y8) OLDI0_A2N */
> +			AM62X_IOPAD(0x26c, PIN_OUTPUT, 0) /* (AA8) OLDI0_A2P */
> +			AM62X_IOPAD(0x278, PIN_OUTPUT, 0) /* (AB6) OLDI0_A3N */
> +			AM62X_IOPAD(0x274, PIN_OUTPUT, 0) /* (AA7) OLDI0_A3P */
> +			AM62X_IOPAD(0x2a0, PIN_OUTPUT, 0) /* (AD4) OLDI0_CLK0N */
> +			AM62X_IOPAD(0x29c, PIN_OUTPUT, 0) /* (AE3) OLDI0_CLK0P */
> +			AM62X_IOPAD(0x1ac, PIN_OUTPUT, 7) /* (E19) MCASP0_AFSR.GPIO1_13, PWM =
pin */
> +		>;
> +	};

[Severity: Medium]
Should the backlight pad mux (0x1ac, GPIO1_13) belong to lcd_bl instead of
oldi0_pins on dss? Because main_pmx0 has no pinctrl-single,gpio-range,
pcs_request_gpio() does not mux pad 0x1ac when gpio-backlight requests the
line, so backlight enable fails whenever lcd_bl probes before dss or dss
defers probe. Also, main_mdio1_pins is attached to cpsw3g rather than
cpsw3g_mdio.

> +
> +	touch_pins: touch-pins {
> +		pinctrl-single,pins =3D <
> +			AM62X_IOPAD(0x1d0, PIN_OUTPUT, 7) /* (A15) GPIO1_22 UART0_CTSN Touch =
Rst */
> +			AM62X_IOPAD(0x1d4, PIN_INPUT, 7) /* (B15) GPIO1_23 UART0_RTSN Touch I=
nt */
> +		>;
> +	};

[Severity: Low]
Is the GPIO1_22 pinmux entry in touch_pins stale? touchscreen@5d uses
ioexpander line 7 for reset-gpios and GPIO1_22 is never referenced, while
touch_pins is attached to main_i2c1 instead of touchscreen@5d.

[ ... ]

> +&usb0 {
> +	dr_mode =3D "otg";
> +	extcon =3D <&extcon_usb0>;
> +	usb-role-switch;
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&main_usb0_pins>;
> +	status =3D "okay";
> +};

[Severity: High]
Does combining extcon =3D <&extcon_usb0> with usb-role-switch break USB0 OTG
role switching? In dwc3_drd_init(), usb-role-switch takes precedence and
returns early via dwc3_setup_role_switch(), skipping extcon notifier
registration for extcon_usb0; with no role-switch connector wired to usb0,
ID-pin changes are ignored, and dwc3_drd_exit() later calls
extcon_unregister_notifier() on an unregistered notifier block. Replacing
the deprecated extcon with a gpio-usb-b-connector node wired to usb0 avoids
this.

[ ... ]

> +&cpsw_port1 {
> +	phy-mode =3D "rgmii-rxid"; /* TX delay */
> +	phy-handle =3D <&cpsw3g_phy0>;
> +	status =3D "okay";
> +};
> +
> +&cpsw_port2 {
> +	phy-mode =3D "rgmii-rxid"; /* TX delay */
> +	phy-handle =3D <&cpsw3g_phy1>;
> +	status =3D "okay";
> +};
> +
> +&cpsw3g_mdio {
> +	status =3D "okay";
> +
> +	cpsw3g_phy0: ethernet-phy@0 {
> +		reg =3D <0>;
> +		ti,rx-internal-delay =3D <DP83867_RGMIIDCTL_2_00_NS>;
> +		ti,fifo-depth =3D <DP83867_PHYCR_FIFO_DEPTH_4_B_NIB>;
> +		ti,min-output-impedance;
> +	};
> +
> +	cpsw3g_phy1: ethernet-phy@1 {
> +		reg =3D <1>;
> +		ti,rx-internal-delay =3D <DP83867_RGMIIDCTL_2_00_NS>;
> +		ti,fifo-depth =3D <DP83867_PHYCR_FIFO_DEPTH_4_B_NIB>;
> +		ti,min-output-impedance;
> +	};
> +};

[Severity: Medium]
Should cpsw_port1 and cpsw_port2 use phy-mode =3D "rgmii-id" instead of
"rgmii-rxid"? AM625 CPSW MACs have a fixed internal TX delay, so
am65_cpsw_nuss_init_slave_ports() expects "rgmii-id" in DT (translating it
internally for the PHY) and logs a warning for "rgmii-rxid". In addition,
ti,fifo-depth on cpsw3g_phy0 and cpsw3g_phy1 is deprecated in
ti,dp83867.yaml in favor of tx-fifo-depth and rx-fifo-depth.

[ ... ]

> +&oldi0 {
> +	status =3D "okay";
> +};
> +
> +&oldi1 {
> +	status =3D "okay";
> +};

[Severity: High]
Is the dual-OLDI configuration missing its companion properties and OLDI1
pinmux? Without ti,companion-oldi (and ti,secondary-oldi on oldi1),
get_oldi_mode() classifies both oldi0 and oldi1 as independent single-link
bridges, leaving oldi1 unused and unpowered because
tidss_dispc_modeset_init() only attaches endpoint 0. The panel ports also
omit dual-lvds-odd-pixels and dual-lvds-even-pixels, and oldi0_pins does
not mux the OLDI1 pads; if the panel is single-link, oldi1 and its graph
endpoints should be removed instead.

[ ... ]

> +&dss_ports {
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +	status =3D "okay";

[Severity: Low]
Should status =3D "okay" be removed from &dss_ports? dss_ports is an OF-gra=
ph
ports container validated against /schemas/graph.yaml#/properties/ports
rather than a disabled device node.

[ ... ]

> +	touchscreen@5d {
> +		compatible =3D "goodix,gt911";
> +		reg =3D <0x5d>;
> +		interrupt-parent =3D <&main_gpio1>;
> +		interrupts =3D <23 IRQ_TYPE_LEVEL_LOW>;
> +		irq-gpios =3D <&main_gpio1 23 GPIO_ACTIVE_HIGH>;
> +		reset-gpios =3D <&ioexpander 7 GPIO_ACTIVE_HIGH>;
> +	};

[Severity: Medium]
Can main_gpio1 support IRQ_TYPE_LEVEL_LOW for touchscreen@5d?
gpio_irq_type() in drivers/gpio/gpio-davinci.c rejects anything outside
IRQ_TYPE_EDGE_BOTH with -EINVAL, so probe fails immediately if the GT911 is
configured level-low; if the controller is configured edge-triggered,
goodix_configure_dev() overwrites the virq trigger type to an edge trigger,
causing irq_create_fwspec_mapping() to fail with a type mismatch on driver
rebind and drop back to polling.

[ ... ]

> +	ioexpander: gpio@70 {
> +		compatible =3D "ti,tca9538";
> +		reg =3D <0x70>;
> +		gpio-controller;
> +		#gpio-cells =3D <2>;
> +		gpio-line-names =3D "CAMERA_nPWDN", "CAMERA_nRESET", "PHY1_RESET", "PH=
Y2_RESET",
> +			"DISPLAY1_ENABLE", "DISPLAY1_RESET", "DISPLAY2_ENABLE", "TOUCH_RESET";

[Severity: Low]
Does TOUCH_RESET on ioexpander line 7 conflict with the Touch Rst pinmux on
pad 0x1d0 (GPIO1_22) claimed by main_i2c1? Keeping pad 0x1d0 muxed as an
output under main_i2c1 permanently claims UART0_CTSN / GPIO1_22 even though
reset-gpios uses ioexpander line 7, preventing other consumers or overlays
from using that pad.

> diff --git a/arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi b/arch/arm64=
/boot/dts/ti/k3-am625-byteengine.dtsi
> new file mode 100644
> index 0000000000000..ad3ef82f767a7
> --- /dev/null
> +++ b/arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi
> @@ -0,0 +1,322 @@

[ ... ]

> +	vsys: main-supply {
> +		compatible =3D "regulator-fixed";

[Severity: Low]
Should vsys: main-supply use a generic regulator-* node name such as
regulator-vsys? fixed-regulator.yaml marks non-regulator-* node names as
deprecated.

[ ... ]

> +	main_mmc0_pins: main-mmc0-pins {
> +		pinctrl-single,pins =3D <
> +			AM62X_IOPAD(0x220, PIN_INPUT, 0) /* (Y3) MMC0_CMD */
> +			AM62X_IOPAD(0x218, PIN_INPUT, 0) /* (AB1) MMC0_CLK */

[Severity: Medium]
Should MMC0_CLK here and MMC1_CLK in k3-am625-bytedevkit.dts use PIN_OUTPUT
instead of PIN_INPUT? PIN_INPUT enables RXACTIVE and the Schmitt trigger on
clock pads that the AM62x TRM requires to be output-only, as fixed for the
SK reference boards in 8ef8a0e38d13 ("arm64: dts: ti: k3-am625-sk-common:
Set eMMC clock pin as OUTPUT") and 1e2e5016bda9 ("arm64: dts: ti:
k3-am62x-sk-common: Set SD clock pin as OUTPUT").

[ ... ]

> +	tps65219: pmic@30 {
> +		compatible =3D "ti,tps65219";
> +		reg =3D <0x30>;
> +		interrupt-parent =3D <&gic500>;
> +		interrupts =3D <GIC_SPI 224 IRQ_TYPE_LEVEL_HIGH>;

[Severity: Medium]
Is pinctrl for the EXTINTn pad (0x01f4) missing on tps65219? Without
configuring AM62X_IOPAD(0x01f4, PIN_INPUT, 0) (or PIN_INPUT_PULLUP),
GIC_SPI 224 regulator fault and power-button interrupts will not reach the
SoC unless the bootloader left EXTINTn muxed with input enabled.

[ ... ]

> +			ldo1_reg: ldo1 {
> +				regulator-name =3D "VDDSHV_SD_IO_PMIC";
> +				regulator-min-microvolt =3D <3300000>;
> +				regulator-max-microvolt =3D <3300000>;
> +			};

[Severity: High]
Will regulator_late_cleanup() power off ldo1_reg (VDDSHV_SD_IO_PMIC) 30
seconds after boot? ldo1_reg has neither regulator-always-on nor any
consumer (sdhci1 in k3-am625-bytedevkit.dts omits vqmmc-supply =3D
<&ldo1_reg>), so the regulator core disables it automatically and cuts SD
card I/O power while sdhci1 is active.

[ ... ]

> +&mailbox0_cluster0 {
> +	mbox_m4_0: mbox-m4-0 {
> +		ti,mbox-rx =3D <0 0 0>;
> +		ti,mbox-tx =3D <1 0 0>;
> +	};
> +
> +	mbox_r5_0: mbox-r5-0 {
> +		ti,mbox-rx =3D <2 0 0>;
> +		ti,mbox-tx =3D <3 0 0>;
> +	};
> +};
> +
> +&mcu_m4fss {
> +	mboxes =3D <&mailbox0_cluster0 &mbox_m4_0>;
> +	memory-region =3D <&mcu_m4fss_dma_memory_region>,
> +			<&mcu_m4fss_memory_region>;
> +};
> +
> +&wkup_r5fss0_core0 {
> +	mboxes =3D <&mailbox0_cluster0 &mbox_r5_0>;
> +	memory-region =3D <&wkup_r5fss0_core0_dma_memory_region>,
> +			<&wkup_r5fss0_core0_memory_region>;
> +};

[Severity: Medium]
Are mailbox0_cluster0, mcu_m4fss, wkup_r5fss0, and wkup_r5fss0_core0 left
disabled while 31 MiB of no-map DDR is reserved for them? All four nodes
default to status =3D "disabled" in the base SoC dtsi files and are never
enabled here, and wkup_r5fss0_core0 also omits memory-region-names as
required by ti,k3-r5f-rproc.yaml whenever memory-region is set. Including
k3-am62-ti-ipc-firmware.dtsi handles both the status properties and
memory-region-names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208094652.5247=
12-2-frank.obergfell@bytesatwork.ch?part=3D2
