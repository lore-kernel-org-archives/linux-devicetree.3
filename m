Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499326;
	b=cV+LtLcpmz3pVp5U/XXDOmggTyZBPaW98AoJ2IBBuIyx3zOa258vTHzW/qkwjGfHDe78
	 kezLf+8dZHUn7DYGkML0G8UgnbpwZDxARFmtGhLPOCspMhBhrXBDkAbv1D9YifW5jgjWz
	 +8V2Il3qrkcCXP8Dbrmg6Wb0HknFFvYne+rS2bu+WVrTalT4FxuQ/A4yUoy7p5NNxFNHe
	 DWk81MJHNG2w7tCJnGVK5GpqnjPfn7cwXD/Xd9LrdLOekeChx2L+S7hQ/G490Kzf/pq3d
	 J4PZJOZaU4PfOlJZUGHrUExHIWZyTNptUdPal8UJObdePeNI66Z/91wBRPCnxKp+s1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QGefmmEbGoPrAQ4HeP+8qG1kPyYWjf9Z9OGQLMl9Sos=;
	b=0HA+3S8j5k3xSIJwZpZrpA025X/raKmFjnsQLYe3hhuT0HtpvY8invgpFuqz3EF5M6v0
	 QbWH77wQsu6B/vQOiYbgkOKUdmTmRyGEm1VIiV8CclMFiKdNvrd9m1uS0fuasc9bQ+QeO
	 6lbziJ/6NV9Sg1x5HPxDI3ltuCMCUjf5IN8P2fDJHfwseu5/m6KNNtpaMpfscRy9iszWN
	 s9MPl3aTrfR/Bu42/axfN0l7Kpl5zJZ8wMKcLx4Uan0NnWhoGmF8vvGuseA422O0sQuDY
	 F1XT7sEW/6KYJK60h/l0yII2jZDwhYDhEph1ATIR12vlEoGL5+OipXgBj2D6/z8sB/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=or1cES22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9726E606A31F;
	Mon, 28 Dec 2026 23:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=or1cES22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E188D1F000D9;
	Mon, 28 Dec 2026 23:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499326;
	bh=QGefmmEbGoPrAQ4HeP+8qG1kPyYWjf9Z9OGQLMl9Sos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=or1cES22xMBXf1VPzUwWQcSlp6KG9XYLRlwNYgoIG2rGNwxp/Iv8ttnzJCvbOGVpP
	 aphs/KunYXjqp1LfY2avqLFHDFMb4OlXp8w6lHSDCM3OWwH/FkPXtnjxgzTfnnsIji
	 ZuNvHsLQCL86r3LSleHAN1A7uIiUpyY6oLS0bSZZYQF1L8gh9fem9MPe0JRDMc/WR7
	 TN/+5gt+X4Vjv6idqd4oAh5+Km+2vOzjiEzcPWhzyFrhJ1bLCATnyFYKBYiF8LGwnj
	 HgkQcShF8NBBFTyA6yOPTo3muWBMXxKMjgeVKLv/TPsA2B6mXFxlNP/0SlAZS1HAZR
	 3538oRIZG859A==
Message-ID: <sashiko-outbox-290980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/2] arm64: dts: qcom: Add hamoa Samsung Galaxy
 Book4 Edge devicetrees
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maxim Storetvedt" <mstoretv@cern.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228225255.16660-3-mstoretv@cern.ch>
References: <20261228225255.16660-1-mstoretv@cern.ch>
 <20261228225255.16660-3-mstoretv@cern.ch>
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
Date: Mon, 28 Dec 2026 23:08:45 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] arm64: dts: qcom: missing status okay on i2c5 breaks 16-inch
  USB-A
- [Medium] arm64: dts: qcom: deprecated perst-gpios and wake-gpios on
  pcie4 host bridge
- [Medium] arm64: dts: qcom: regulator-always-on on eDP supplies blocks
  panel power cycle
- [Medium] arm64: dts: qcom: missing link-frequencies on mdss_dp2_out
  caps HDMI
- [Medium] arm64: dts: qcom: placeholder pmic-glink node for absent
  Type-C/battery HW
- [Medium] arm64: dts: qcom: mdss_dp0_out/dp1_out cap DisplayPort
  Altmode to 2 lanes
- [Low] arm64: dts: qcom: conflicting bias-pull-up and output-low on
  gpio70
--

commit 8238bbc95737b47333643fe5a324e306153b4a1c
Author: Maxim Storetvedt <mstoretv@cern.ch>

arm64: dts: qcom: Add hamoa Samsung Galaxy Book4 Edge devicetrees

This commit adds devicetrees for the 14-inch and 16-inch Hamoa SKUs of the
Samsung Galaxy Book4 Edge, along with a shared dtsi and Makefile entries.

> diff --git a/arch/arm64/boot/dts/qcom/x1-samsung-galaxy-book4-edge.dtsi b=
/arch/arm64/boot/dts/qcom/x1-samsung-galaxy-book4-edge.dtsi
> new file mode 100644
> index 0000000000000..3160e0c10b867
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1-samsung-galaxy-book4-edge.dtsi
> @@ -0,0 +1,1380 @@

[ ... ]

> +	/* Still needed until there's a proper driver for type-c controller */
> +	pmic-glink {
> +		compatible =3D "qcom,x1e80100-pmic-glink",
> +			     "qcom,sm8550-pmic-glink",
> +			     "qcom,pmic-glink";
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +		orientation-gpios =3D <&tlmm 121 GPIO_ACTIVE_HIGH>,
> +				    <&tlmm 123 GPIO_ACTIVE_HIGH>;

[Severity: Medium]
As reported by Antheas Kapenekakis on v7 [1], should this placeholder
pmic-glink node be dropped since the Galaxy Book4 Edge does not have
Qualcomm PMIC GLINK Type-C or battery hardware?

When qcom,pmic-glink is present, pmic_glink_probe() unconditionally spawns
ucsi, altmode, and power-supply auxiliary devices, causing
qcom_battmgr_probe() to register dead battery and charger power_supply
devices to userspace.  Dropping pmic-glink (along with its remote-endpoint
references and SBU mux nodes) while leaving mdss_dp0 and mdss_dp1 disabled
prevents MDSS from waiting on missing USB-C altmode bridges, keeping eDP,
HDMI, and USB host mode working.

[ ... ]

> +	vreg_octa_vdd: regulator-octa-vdd {

[ ... ]

> +		regulator-always-on;
> +		regulator-boot-on;
> +	};
> +
> +	vreg_display_vdd: regulator-display-vdd {

[ ... ]

> +		vin-supply =3D <&vreg_octa_vdd>;
> +
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};
> +
> +	vreg_edp_3p3: regulator-edp-3p3 {

[ ... ]

> +		vin-supply =3D <&vreg_display_vdd>;
> +
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};

[Severity: Medium]
Does setting regulator-always-on on vreg_octa_vdd, vreg_display_vdd, and
vreg_edp_3p3 prevent the samsung,atna33xc20 panel driver from power-cycling
the eDP panel?

When the panel is blanked or suspended, atana33xc20_disable() deasserts
EL_ON3 and atana33xc20_suspend() calls regulator_disable(p->supply), which
_regulator_disable() skips when regulator-always-on is set.  Because the
ATNA33XC20 panel requires a full power cycle after EL_ON3 drops, the
backlight can fail to turn back on at the next enable.  Dropping
regulator-always-on while keeping regulator-boot-on keeps the rails on
during boot while allowing the driver to power-cycle them.

[ ... ]

> +&mdss_dp0_out {
> +	data-lanes =3D <0 1>;
> +	link-frequencies =3D /bits/ 64 <1620000000 2700000000 5400000000 810000=
0000>;
> +};
> +
> +&mdss_dp1 {
> +	status =3D "okay";
> +};
> +
> +&mdss_dp1_out {
> +	data-lanes =3D <0 1>;
> +	link-frequencies =3D /bits/ 64 <1620000000 2700000000 5400000000 810000=
0000>;
> +};

[Severity: Medium]
Should data-lanes =3D <0 1> be removed from mdss_dp0_out and mdss_dp1_out?

hamoa.dtsi already defines data-lanes =3D <0 1 2 3> for these fixed SoC
connections between the DP controllers and QMP Combo PHYs.  Overriding them
to two lanes causes msm_dp_link_parse_dt() to set max_dp_lanes =3D 2,
clamping negotiated USB-C DisplayPort Altmode output to two lanes in
msm_dp_panel_read_sink_caps().

> +
> +&mdss_dp2 {
> +	status =3D "okay";
> +};
> +
> +&mdss_dp2_out {
> +	data-lanes =3D <0 1 2 3>;
> +};

[Severity: Medium]
Is link-frequencies missing from mdss_dp2_out?

Without link-frequencies, msm_dp_link_parse_dt() falls back to
DP_LINK_RATE_HBR2 (5.4 Gbps/lane) instead of HBR3 (8.1 Gbps/lane), capping
the negotiated link rate to the Realtek RTD2171 HDMI bridge in
msm_dp_panel_read_sink_caps() and preventing higher-bandwidth HDMI modes.
The data-lanes =3D <0 1 2 3> property here is also already defined in
hamoa.dtsi.

[ ... ]

> +&pcie4 {
> +	perst-gpios =3D <&tlmm 146 GPIO_ACTIVE_LOW>;
> +	wake-gpios =3D <&tlmm 148 GPIO_ACTIVE_LOW>;
> +
> +	pinctrl-0 =3D <&pcie4_default>;
> +	pinctrl-names =3D "default";
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Should perst-gpios and wake-gpios be moved from pcie4 to pcie4_port0 (with
perst-gpios renamed to reset-gpios)?

Both properties are deprecated on the PCIe host bridge node.  Leaving
perst-gpios on pcie4 causes qcom_pcie_parse_perst() to emit a boot-time
warning ("Reusing PERST# from Root Complex node. DT needs to be fixed!"),
and wake-gpios on the host bridge is silently ignored because
pci_configure_of_wake_gpio() only looks it up on the root port node
(pcie4_port0), breaking PCIe WAKE# for the WCN7850 Wi-Fi device.

[ ... ]

> +	edp_reg_en: edp-reg-en-state {
> +		pins =3D "gpio70";
> +		function =3D "gpio";
> +		drive-strength =3D <16>;
> +		bias-pull-up;
> +		output-low;
> +	};

[Severity: Low]
Does combining bias-pull-up with output-low on gpio70 make the pin fight
its own internal pull-up resistor?

Because vreg_edp_3p3 uses gpio70 as an active-low enable, enabling the
internal pull-up while driving the pin low causes static leakage current
for the entire time the eDP panel is on, and duplicates the output state
managed by regulator-fixed.  Using bias-disable and dropping output-low
avoids this.

> diff --git a/arch/arm64/boot/dts/qcom/x1e84100-samsung-galaxy-book4-edge-=
16.dts b/arch/arm64/boot/dts/qcom/x1e84100-samsung-galaxy-book4-edge-16.dts
> new file mode 100644
> index 0000000000000..cd614e672281b
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1e84100-samsung-galaxy-book4-edge-16.dts
> @@ -0,0 +1,82 @@

[ ... ]

> +&i2c5 {
> +	eusb6_repeater: redriver@4f {
> +		compatible =3D "nxp,ptn3222";
> +		reg =3D <0x4f>;
> +		#phy-cells =3D <0>;
> +
> +		vdd3v3-supply =3D <&vreg_l13b_3p0>;
> +		vdd1v8-supply =3D <&vreg_l4b_1p8>;
> +
> +		reset-gpios =3D <&tlmm 184 GPIO_ACTIVE_LOW>;
> +
> +		pinctrl-0 =3D <&eusb6_reset_n>;
> +		pinctrl-names =3D "default";
> +	};
> +};

[Severity: High]
Is status =3D "okay" missing on i2c5?

hamoa.dtsi marks i2c5 as disabled, so eusb6_repeater is never instantiated
or registered as a PHY provider.  Because usb_mp_hsphy0 references
phys =3D <&eusb6_repeater>, snps_eusb2_hsphy_probe() gets -EPROBE_DEFER from
_of_phy_get_with_args() indefinitely, which in turn blocks usb_mp in
dwc3_core_get_phy() and breaks the 16-inch USB-A port on every boot.
Omitting clock-frequency =3D <400000> also leaves i2c5 at the 100 kHz
default once enabled.

[1] https://lore.kernel.org/r/CAGwozwGwccsppaCUETVJzNN8uGd8Pzujf9pz08SyHUQF=
KEOxCQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228225255.1666=
0-1-mstoretv@cern.ch?part=3D2
