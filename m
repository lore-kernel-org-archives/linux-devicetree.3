Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987580;
	b=I6ouudk8larH+bTz9H4xR8lmG9n2C6Vc7dYstr0byDAarHvmdub0XUOrIp+aZ/HHH9nO
	 Uydwo/YX48/bi1svcRDZEb5BIilCKf/mNAZOaBfCenv17XLQ7YItWSctVZ0UZAnx6h23G
	 AtGNx3Dv24HWUijyYtenQJ6JzslLLArK5qhAM69djk45F6viSw6vPplkEBTfsiA9Fzm4F
	 zIPhuDMQZVTRgh/Wi4tjZzCH11jZwQkkj0IB66PtWSPAxcqHPJhKmpRinw83UTg7K5gfL
	 cVL1649h4gf1N6a8xW8Ti3Y4ANeO9EhGXrdFfVvM/gofHth1XwFT4HgZZkYExc4PAvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987580;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=INSWfmdFeRmd/5HVdgjqLZongyySS8tT7DrfVcOXlOU=;
	b=WGyoxnSUsYwBs0u2WAImRdlMOl7W7zFEZWIK4O1jgEJfDn1tAofKL5jC/OG2DTC8GsYk
	 flRuPjSA3TLqbhb8VXLvXA84CBSxfCY8+DlAawpfgi6YyqoJzwHPUW0r9+oJNRpc+KC9q
	 fh2cgEOr4YGhdXKLD4LsrfKhlqkU5xhSWSEsFrng4s79lMK0MaUDn4jUG3NItmFIwgD8z
	 oullFN4D/f4DKkOMt4dgtrcrD0ZuGBNPCGDvLOqrakwjM7/qXxUOoC+w+xSjfR0B0fECn
	 B/3Alrtj0SYR047+/w/8JeppeKtCOlXg9UQcpp2FhHWMe6N4jtji/2SUK9y6b28+9ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GndDRDIW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F85E606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GndDRDIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1251F0092B;
	Fri, 11 Dec 2026 11:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987580;
	bh=INSWfmdFeRmd/5HVdgjqLZongyySS8tT7DrfVcOXlOU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GndDRDIW62AnucugLRMyFsKUVmWucBq/Ki8OMI2haQ+gviVLxEdjtalhx9Nzpwnfx
	 m2vYHrGPuWq/7MAIX18/9l8Y49OeDYYDW29/Mxj1p4LjM9K0BkzYUFqI1S4o5GtjVt
	 tOb/4GcWjA24dsjzTGh5bIljaDuVfTHme7/iagpu+CCLSVlTq5IGklV0fG0i+5EK4L
	 t9LxZH4+W7+aKa0cDievRq6OfjUsfAFC/NBuHbm3w+QxIg6fSmALbX8xF6oKCCBNPt
	 UgvBOEyR/okyi6voqp2vQSXBLFaZIB3EEssnyDPz0vkzsTrT8C+4/sO+r0oyC4uO33
	 gktPodWklFrRQ==
Message-ID: <sashiko-outbox-263234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] arm64: dts: mediatek: add Genio 720-EVK board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-add-mediatek-genio-520-720-evk-v4-2-4f5a980f5f61@collabora.com>
References: <20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com>
 <20261211-add-mediatek-genio-520-720-evk-v4-2-4f5a980f5f61@collabora.com>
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
Date: Fri, 11 Dec 2026 11:12:57 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] arm64: dts: mediatek: missing mt8189-pinfunc.h breaks dtb build
- [Medium] arm64: dts: mediatek: undocumented mt8189 compatibles in
  mt8189.dtsi
- [Medium] arm64: dts: mediatek: unhandled USB wakeup version 110 in
  mt8189.dtsi
- [Medium] arm64: dts: mediatek: disallowed ports node under xhci3 fails
  dtbs_check
- [Medium] arm64: dts: mediatek: reversed pmic keys order swaps Power
  and Home buttons
- [Medium] arm64: dts: mediatek: mt8189 maps all 4 Ethernet RX queues to
  DMA channel 0
- [Medium] arm64: dts: mediatek: mt8189: missing assigned-clocks on MMC
  and USB nodes
- [Medium] arm64: dts: mediatek: regulator-always-on on usb_p3_vbus
  breaks rt1715 TCPM
- [Low] arm64: dts: mediatek: deprecated snps,reset-* properties on eth
  node
- [Low] arm64: dts: mediatek: non-generic node name rt1715@4e under i2c5
- [Low] arm64: dts: mediatek: use of deprecated snps,reset-gpio on &eth
- [Low] arm64: dts: mediatek: can_vdd_en_pins drives reg_can_5v GPIO
  high at boot
- [Low] arm64: dts: mediatek: pcie_sleep_pins keeps GPIO49 muxed to
  PERSTN
--

commit 3db38bf4e5009cae5585895e94da22b42325b68e
Author: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

arm64: dts: mediatek: add Genio 720-EVK board

This commit adds the MediaTek MT8189 SoC devicetree along with a shared
MT8391 Genio board include and the Genio 720-EVK board devicetree, wiring
the board DTB into the arm64 MediaTek Makefile.

> diff --git a/arch/arm64/boot/dts/mediatek/mt8189.dtsi b/arch/arm64/boot/d=
ts/mediatek/mt8189.dtsi
> new file mode 100644
> index 0000000000000..427c82412f17c
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt8189.dtsi

[ ... ]

> +		uart0: serial@11001000 {
> +			compatible =3D "mediatek,mt8189-uart", "mediatek,mt6577-uart";

[Severity: Medium]
Are the MT8189 compatible strings here documented in the dt-bindings yet?

mediatek,mt8189-uart (uart0..uart3), mediatek,mt8189-mtu3 (ssusb0),
mediatek,mt8189-xsphy (u2phy4, u3phy0, u2phy1, u2phy2), and
mediatek,mt8189-timer (timer@1cc10000) are not listed in their respective
binding schemas, so make dtbs_check fails on these nodes.

[ ... ]

> +			mtl_rx_setup: rx-queues-config {
> +				snps,rx-queues-to-use =3D <4>;
> +				snps,rx-sched-sp;
> +
> +				queue0 {
> +					snps,dcb-algorithm;
> +					snps,map-to-dma-channel =3D <0x0>;
> +				};
> +
> +				queue1 {
> +					snps,dcb-algorithm;
> +					snps,map-to-dma-channel =3D <0x0>;
> +				};
> +
> +				queue2 {
> +					snps,dcb-algorithm;
> +					snps,map-to-dma-channel =3D <0x0>;
> +				};
> +
> +				queue3 {
> +					snps,dcb-algorithm;
> +					snps,map-to-dma-channel =3D <0x0>;
> +				};
> +			};

[Severity: Medium]
Should queue0..queue3 really all map to DMA channel 0 here?

stmmac_mtl_setup() overwrites the 1:1 default channel mapping with 0 for
all four queues, so stmmac_rx_queue_dma_chan_map() funnels all RX traffic
onto DMA channel 0 while alloc_dma_rx_desc_resources() still allocates
four full RX rings and page pools and quarters the RX FIFO per queue.

If the hardware has four RX DMA channels, omitting snps,map-to-dma-channel
(or mapping 0..3) keeps the 1:1 mapping; if it only has one, setting
snps,rx-queues-to-use =3D <1> avoids allocating three unused RX channels.

[ ... ]

> +		ssusb0: usb@11201000 {
> +			compatible =3D "mediatek,mt8189-mtu3", "mediatek,mtu3";

[ ... ]

> +			wakeup-source;
> +			mediatek,syscon-wakeup =3D <&peri_ao 0x214 110>;

[Severity: Medium]
Is wakeup version 110 in mediatek,syscon-wakeup supported by the USB
drivers and bindings?

On ssusb0, mediatek,mtu3.yaml only allows versions up to 109 (failing
dtbs_check), and ssusb_wakeup_ip_sleep_set() in
drivers/usb/mtu3/mtu3_host.c hits default: return for version 110.
Similarly, on xhci1..xhci4, usb_wakeup_ip_sleep_set() in
drivers/usb/host/xhci-mtk.c stops at version 106, so IP-sleep remote
wakeup is silently skipped on all five controllers.

[ ... ]

> +		mmc0: mmc@11230000 {
> +			compatible =3D "mediatek,mt8189-mmc";
> +			reg =3D <0 0x11230000 0 0x10000>, <0 0x11e70000 0 0x1000>;
> +			clocks =3D <&topckgen CLK_TOP_MSDC50_0_SEL>,
> +				 <&peri_ao CLK_PERAO_MSDC0_H>,
> +				 <&peri_ao CLK_PERAO_MSDC0>,
> +				 <&topckgen CLK_TOP_MSDC50_0_HCLK_SEL>,
> +				 <&peri_ao CLK_PERAO_MSDC0_SLV_H>,
> +				 <&peri_ao CLK_PERAO_MSDC0_MST_F>;

[Severity: Medium]
Do mmc0, mmc1, and the USB nodes (ssusb0, xhci1..xhci4) need
assigned-clocks and assigned-clock-parents?

In clk-mt8189-topckgen.c, index 0 for msdc50_0_parents, msdc30_parents,
and usb_parents is clk26m, and neither mtk-sd.c nor the USB drivers
reparent their source clocks.  If the bootloader does not pre-initialize
a mux, mmc0 HS400 is capped at 13 MHz, mmc1 at 26 MHz, and the USB
controllers stay on 26 MHz instead of their PLL parents.

> diff --git a/arch/arm64/boot/dts/mediatek/mt8391-genio-common.dtsi b/arch=
/arm64/boot/dts/mediatek/mt8391-genio-common.dtsi
> new file mode 100644
> index 0000000000000..52014d2077ffd
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt8391-genio-common.dtsi

[ ... ]

> +#include "mt8189-pinfunc.h"

[Severity: High]
Does mt8189-pinfunc.h exist in the tree yet?

This header is not added by this patch or later in the series, while
arch/arm64/boot/dts/mediatek/Makefile adds mt8391-genio-720-evk.dtb to
dtb-$(CONFIG_ARCH_MEDIATEK), so make dtbs fails unconditionally.

[ ... ]

> +	usb_p3_vbus: regulator-5 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vbus_p3";
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +		gpio =3D <&pio 86 GPIO_ACTIVE_HIGH>;
> +		regulator-always-on;
> +		enable-active-high;
> +		pinctrl-0 =3D <&usb_p3_vbus_pins>;
> +		pinctrl-names =3D "default";
> +		vin-supply =3D <&reg_vsys>;
> +	};

[Severity: Medium]
Does regulator-always-on (along with output-high in usb_p3_vbus_pins)
break rt1715 TCPM attach handling when usb_p3_vbus is used as vbus-supply?

Because _regulator_disable() refuses to turn off an always-on regulator,
5V VBUS stays live during tcpm_init(), leaving port->vbus_vsafe0v stuck
false.  When a sink attaches, run_state_machine() in tcpm.c stalls in
SRC_ATTACH_WAIT instead of transitioning to SRC_ATTACHED, and the Type-C
receptacle remains hot when unattached.

[ ... ]

> +&eth {
> +	phy-handle =3D <&eth_phy0>;
> +	phy-mode =3D"rgmii-id";
> +	pinctrl-0 =3D <&eth_default_pins>;
> +	pinctrl-1 =3D <&eth_sleep_pins>;
> +	pinctrl-names =3D "default", "sleep";
> +	mediatek,mac-wol;
> +	snps,reset-delays-us =3D <0 10000 10000>;

[Severity: Low]
Should snps,reset-delays-us and snps,reset-gpio move to the eth_phy0
child node as reset-gpios, reset-assert-us, and reset-deassert-us?
Both MAC-level properties are marked deprecated in
Documentation/devicetree/bindings/net/snps,dwmac.yaml.

> +	snps,reset-gpio =3D <&pio 135 GPIO_ACTIVE_LOW>;

[Severity: Low]
Does snps,reset-gpio here also fail to reset the PHY on system resume?

stmmac_mdio_reset() requests the GPIO exclusively via
devm_gpiod_get_optional() during probe and never releases it.  When
stmmac_resume() invokes stmmac_mdio_reset() with WoL disabled, that
re-request returns -EBUSY and skips the PHY reset; using reset-gpios on
eth_phy0 avoids this because mdio_device_register_reset() acquires the
GPIO once.

[ ... ]

> +&i2c5 {

[ ... ]

> +	rt1715@4e {
> +		compatible =3D "richtek,rt1715";

[Severity: Low]
Should this node use a generic name such as usb-typec@4e or
typec-portc@4e instead of the chip model name rt1715@4e?

[ ... ]

> +	can_vdd_en_pins: can-vdd-en-pins {
> +		pins {
> +			pinmux =3D <PINMUX_GPIO57__FUNC_GPIO57>;
> +			output-high;
> +		};
> +	};

[Severity: Low]
Does output-high here cause a brief power glitch on reg_can_5v during
boot?

really_probe() applies can_vdd_en_pins before reg_fixed_voltage_probe()
runs, driving GPIO57 high, and because reg_can_5v omits regulator-boot-on
and regulator-always-on, gpiod_get_optional() immediately drives it back
low.  Using output-low (or omitting output-high) avoids energizing the
5V CAN rail before a consumer enables it.

[ ... ]

> +	pcie_sleep_pins: pcie-sleep-pins {
> +		pins {
> +			pinmux =3D <PINMUX_GPIO49__FUNC_PERSTN>;
> +			bias-disable;
> +			output-low;
> +		};
> +	};

[Severity: Low]
Should pinmux here be PINMUX_GPIO49__FUNC_GPIO49 instead of
PINMUX_GPIO49__FUNC_PERSTN?

In pinctrl-paris.c, output-low only updates the GPIO DO and DIR
registers without switching PINCTRL_PIN_REG_MODE to GPIO mode, so
leaving GPIO49 muxed to PERSTN prevents the GPIO latch from driving the
pad low when the sleep state is selected.

[ ... ]

> +&pmic {

[ ... ]

> +	keys {
> +		compatible =3D "mediatek,mt6365-keys", "mediatek,mt6359-keys";
> +		power-off-time-sec =3D <0>;
> +		mediatek,long-press-mode =3D <1>;
> +
> +		home {
> +			linux,keycodes =3D <KEY_HOME>;
> +		};
> +
> +		power-key {
> +			wakeup-source;
> +			linux,keycodes =3D <KEY_POWER>;
> +		};
> +	};

[Severity: Medium]
Does putting home before power-key swap the Power and Home buttons?

mtk_pmic_keys_probe() binds child nodes by positional index, assigning
index 0 to the powerkey registers and IRQs and index 1 to homekey.  With
this ordering, pressing the physical Power button emits KEY_HOME and
cannot wake the system, while pressing Home emits KEY_POWER and acts as
a wakeup source.

[ ... ]

> +&xhci3 {
> +	vusb33-supply =3D <&mt6359_vusb_ldo_reg>;
> +
> +	status =3D "okay";
> +
> +	ports {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +
> +		port@1 {
> +			reg =3D <1>;
> +
> +			xhci3_ss_ep: endpoint {
> +				remote-endpoint =3D <&typec_con_ss>;
> +			};
> +		};
> +
> +		port@2 {
> +			reg =3D <2>;
> +
> +			xhci3_hs_ep: endpoint {
> +				remote-endpoint =3D <&typec_con_hs>;
> +			};
> +		};
> +	};
> +};

[Severity: Medium]
Is a ports child node allowed under &xhci3?

Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml only
defines a singular port property and sets additionalProperties: false,
so this ports subnode fails make dtbs_check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-add-mediat=
ek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com?part=3D2
