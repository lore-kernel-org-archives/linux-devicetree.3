Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430498;
	b=GujdQPtN92TXBlViiWE3Ffn4rpE011Je6H44VgsSGcBrUwd5Xv56mrq8BlKVOrkWBxLS
	 g7UU25fJR2uBmd/YDw2xKuvYyV75h5pOjxCUo8iuPbXd0fd45pekZAQyNh6BM+xiU1Bb6
	 nWneAtyNaYwTKlzDO7k9qZOAi3kSx8A4BVVmFEA6dbr8vru23VWaCjiqRqDsw7KlIXKJI
	 1P0vu088iuxRGR8JwShbIYlZQqSukoP1qoyR0ZID13HfoDb0i3I1oUom6FAHqZfUPI+q5
	 jRrD+pMnVswYg3E2t2MnPLTxUfDcqYO+AaGmUqdfWB4AhIEs9NwUnSSOXjgT9gLAlhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C4SI6vE74q745KF6f74qdBQILtWCIo66enuEUj2xs8I=;
	b=u6jLr5ebauJr6u18ey7ltXqeXdULHBziQXTq7ldjD6sY7AgSEncjqsSKpOaYof5RPVeu
	 nsd6tKthk9sMwIOO2HPhYMPfcstJODFAlgXSpSBx1T5vGhLkfwWvLj8aefkbHRbDIaPdo
	 LUQI2k0FM4QtEEBspWLMtrZ35kmFB65UJFmLnukZcDUKtpqV79jeoYWJIMhal7MvTTV1K
	 HprsiTfhxAEGW8+BDYQlvkkTWw5vGLVUr3MBDe4/Y3MQAzDZ/sn+OIGfRdzGyYnKCsz7h
	 /UWDNS82AlM83zDYl2k1p4SVos1QzcAlg4pT9//kdTE6O4tsDUv7hXfO1Ns+ZE9nuww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SIGJO5Z/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E74606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIGJO5Z/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18CDC1F00936;
	Wed, 16 Dec 2026 14:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430498;
	bh=C4SI6vE74q745KF6f74qdBQILtWCIo66enuEUj2xs8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SIGJO5Z/PW0LwZ4JgzIl7+fe9rF7urf7TPdWIkSs5GdwUd+TXTNjwP38sZanSwLAk
	 L+LVqO0Lt6BPAbDxn+YOSe8WYcBNdJxbCiLOdblldlKkMaukPIqYvfYQ/WSj7BRLC6
	 gNUGE1tmprjBbUiwk92DDrFfyUeayOQ8GJQ97UI21zXoUVnS9j9FZBPkuQ/1ILgKqa
	 YxtPCwjmB839rRXw4l6HMTCAoiWou4Umeceuh5K0Xt8wzq1njzqQ4kZ56F0hFO/6+Y
	 nbGkv1XmyNbpDhAY72OYQd0VDUvHFNpRTY9MfoFILvkngEtt7MiU1aGKStedu6+hDA
	 F60bCErLEnnTQ==
Message-ID: <sashiko-outbox-273187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: rockchip: Add YourLand CodeBook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weihong Guan" <weihong.guan@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216135757.2179563-5-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-5-weihong.guan@gmail.com>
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
Date: Wed, 16 Dec 2026 14:14:57 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] dts: rockchip: es8326 jack detect and headset mic broken under
  simple-card
- [Medium] dts: rockchip: usb_host1_xhci undisclosed and u2phy1_otg
  lacks phy-supply
- [Medium] dts: rockchip: regulator-always-on on vcc_3v3_sd_s0 breaks
  UHS-I reset
- [Low] dts: rockchip: non-generic root node names charge-leds and dc-in
- [Low] dts: rockchip: contradictory cap-mmc-highspeed and no-mmc on
  sdmmc
- [Low] arm64: dts: rockchip: missing sram-supply on gpu node for
  vdd_gpu_mem_s0
--

commit fdcfe04943d79145f32102b49a90289eca7d953e
Author: Weihong Guan <weihong.guan@gmail.com>

arm64: dts: rockchip: Add YourLand CodeBook

This commit adds the devicetree for the YourLand CodeBook, a 14-inch
RK3588-based laptop, and adds it to the Rockchip Makefile.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts b/=
arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts
> new file mode 100644
> index 0000000000000..57e1d1632d292
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts

[ ... ]

> +	/* The charge indicator by the power jack, white and green */
> +	charge-leds {
> +		compatible =3D "gpio-leds";

[ ... ]

> +	/*
> +	 * The 12 V jack: it powers the system and charges the battery on a
> +	 * path of its own, beside the USB-C's charger. Its detect is GPIO0_D1,
> +	 * low.
> +	 */
> +	dc-in {
> +		compatible =3D "gpio-charger";

[Severity: Low]
Should these root nodes use the generic devicetree names leds and charger
instead of charge-leds and dc-in?  Devicetree sources convention expects
generic device-class node names.

[ ... ]

> +&gpu {
> +	mali-supply =3D <&vdd_gpu_s0>;
> +	status =3D "okay";
> +};

[Severity: Low]
Should &gpu also specify sram-supply =3D <&vdd_gpu_mem_s0>?

vdd_gpu_mem_s0 is defined on pmic@0 as a separate rail coupled with
vdd_gpu_s0, but no consumer references it.  panthor_devfreq_init() uses
devm_regulator_get_enable_optional(dev, "sram") to acquire and enable the
GPU SRAM supply; while regulator-always-on currently keeps the rail on,
omitting sram-supply leaves the hardware description incomplete and drops
panthor's enable reference if always-on is later removed.

[ ... ]

> +&i2c3 {
> +	status =3D "okay";
> +
> +	es8326: audio-codec@19 {
> +		compatible =3D "everest,es8326";
> +		reg =3D <0x19>;
> +		clocks =3D <&cru I2S0_8CH_MCLKOUT>;
> +		clock-names =3D "mclk";
> +		assigned-clocks =3D <&cru I2S0_8CH_MCLKOUT>;
> +		assigned-clock-rates =3D <12288000>;
> +		interrupt-parent =3D <&gpio1>;
> +		interrupts =3D <RK_PD0 IRQ_TYPE_EDGE_RISING>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&hp_det>;
> +		everest,jack-pol =3D /bits/ 8 <0x07>;
> +		#sound-dai-cells =3D <0>;
> +	};
> +};

[Severity: High]
Can jack detection and analog headset microphone capture work when es8326
is bound as a codec DAI under simple-audio-card?

simple_util_init_aux_jacks() only calls snd_soc_component_set_jack() for
auxiliary devices that implement .get_jack_type, not DAI codecs, and
es8326 does not implement .get_jack_type.  As a result es8326_set_jack()
is never called and es8326->jack stays NULL, so es8326_irq() immediately
returns without scheduling jack_detect_work.

Because es8326_init() leaves ES8326_ADC1_SRC and ES8326_ADC2_SRC set to
DMIC inputs and es8326_jack_detect_handler() is the only path that
switches them to analog input, headphone/headset jack detection,
OMTP/CTIA polarity detection, and analog headset mic capture all remain
non-functional.

[ ... ]

> +&sdmmc {
> +	bus-width =3D <4>;
> +	cap-mmc-highspeed;
> +	cap-sd-highspeed;
> +	cd-gpios =3D <&gpio0 RK_PA4 GPIO_ACTIVE_LOW>;
> +	disable-wp;
> +	no-mmc;
> +	no-sdio;
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&sdmmc_bus4 &sdmmc_clk &sdmmc_cmd &sdmmc_det_pin>;
> +	sd-uhs-sdr104;
> +	vmmc-supply =3D <&vcc_3v3_sd_s0>;
> +	vqmmc-supply =3D <&vccio_sd_s0>;
> +	status =3D "okay";
> +};

[Severity: Low]
Should cap-mmc-highspeed be dropped here?  This microSD slot also sets
no-mmc, which disables MMC probing and makes MMC_CAP_MMC_HIGHSPEED
contradictory dead state.

[ ... ]

> +			vcc_3v3_sd_s0: pldo-reg4 {
> +				regulator-always-on;
> +				regulator-boot-on;
> +				regulator-min-microvolt =3D <3300000>;
> +				regulator-max-microvolt =3D <3300000>;
> +				regulator-ramp-delay =3D <12500>;
> +				regulator-name =3D "vcc_3v3_sd_s0";
> +				regulator-state-mem {
> +					regulator-off-in-suspend;
> +				};
> +			};

[Severity: Medium]
Does regulator-always-on on vcc_3v3_sd_s0 break UHS-I card power cycling?

&sdmmc enables sd-uhs-sdr104 with vmmc-supply =3D <&vcc_3v3_sd_s0> and is
the rail's only consumer.  With regulator-always-on set,
_regulator_disable() skips turning the rail off during MMC_POWER_OFF in
dw_mci_set_ios() -> mmc_regulator_set_ocr().

On UHS-I error recovery, card re-initialization, or warm reboot, the card
cannot be power-cycled back from 1.8 V to 3.3 V signaling while
vqmmc-supply resets to 3.3 V, causing card re-enumeration to fail.

[ ... ]

> +&u2phy1_otg {
> +	status =3D "okay";
> +};

[ ... ]

> +&usb_host1_xhci {
> +	dr_mode =3D "host";
> +	status =3D "okay";
> +};
> +
> +&usbdp_phy1 {
> +	status =3D "okay";
> +};

[Severity: Medium]
What physical port does usb_host1_xhci serve, and is u2phy1_otg missing a
phy-supply property?

The commit message describes only the camera on USB host 0 and the
internal USB 2.0 hub on USB host 1, while leaving the USB-C port for
later.  Unlike u2phy2_host and u2phy3_host, u2phy1_otg omits phy-supply,
and neither vcc5v0_host nor vcc5v0_hub is always-on.

If usb_host1_xhci feeds a port powered through vcc5v0_host or vcc5v0_hub,
it holds no VBUS regulator reference and can lose power when the other
USB PHYs are suspended, unbound, or probe later; if it belongs to the
deferred USB-C port, forcing dr_mode =3D "host" may misconfigure that port.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216135757.2179=
563-1-weihong.guan@gmail.com?part=3D4
