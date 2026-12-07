Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687574;
	b=P22PQ+W8bMv1+y5tt5ly9rXjqn2/0S17+Q0jyFV7N9Ig/zA6woQRF+kcV+8z9ksZ03ul
	 C5w1qJwnI+y1k2FWXIr9DHVJa+lMsu/EfEBhNHUu+voCyHPvamM5hcDSlngH+LE3ylE85
	 8AKAmDQNDjvuqN9JXryl3TqEAXwzb47/6AOJwORBFD7P5OTImIdhvUh0w+8JhTNbXU8iy
	 5rhbuhjEljkqt87FUzVshhCr6NITX489EUcTFSzK+A5MCavuutnRqLKtxHSd/X0mibkqQ
	 VlkykkV/X36XLmZ9OLdQUVaGqgf9qHPHMDAUyV+YQOP5RHTxkaRbaQp8w1OCQ9bMy5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ax8aQ8CnZj6KfNtujYvrhmx9+eYH9YjckX5gAAfiuj0=;
	b=SP5BmlGTnlinLMbF4MlL8FRiTvM+TY6DGI79kUaMg4abAliYAh/Bnqr5c/I0EgbBCV3t
	 08/E0W6NAuGBpdTZ7sU2WGsN3cq7+d3Y7Smknb52i3nH8HOIDxYqM9HTatwZTUu0eIxSg
	 IRZLQYEele2zyioT9lFPYlwTIJQuvg8YZPzdyNMNgP1oCV3KP2wKWZ6g68u/kw4bbealS
	 bp2dBtWw8tWivlhptac5SIaVb7aHFBQK8T3UQbjjCSX/G0j6/LP1fjvYFA7TPtLefjO3Z
	 s6TfRpG//9aNjc6maD135LKgSBYrsa7SblFC5Q9w60+P2QhdjEsrf7gL3Z0gynvlEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUFqHbIk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB514606A33F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 23:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUFqHbIk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C291F02EF2;
	Mon,  7 Dec 2026 23:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687574;
	bh=Ax8aQ8CnZj6KfNtujYvrhmx9+eYH9YjckX5gAAfiuj0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OUFqHbIkRykJp8FgY0nPSBkI7mbdRfFlFgCBrhXJnKUExiIuHcTQuycyWtFRqRivm
	 0QGnQiqqIYbv7CwWBi8/h7aUmow3Gq1IPrVBwWMIupj12HANV7g55u/lKlSQh2OLpp
	 bRWA78uDm8A8dBG19PfWKbfpB9Rvjfx4wXrNzBQf8TZdu3uZLgvl4nqP86kDSuVdLm
	 ed8AnVwMQ7UcUz+jCpYgHAepm5P0o3RnG7Dw8GpyulzXnvAIM5CuFKpfZOAILt4oq5
	 Hr0YziCY7lxzB4Q/StI1xtEVGPDAk7Mffhkx7W9ccdL4el3GfWkqgEESXsBo5XPVGZ
	 hmNJI7w2+3rTg==
Message-ID: <sashiko-outbox-255416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: Add Razer Edge 5G
Reply-To: sashiko-reviews@lists.linux.dev
To: "Demeter Barna" <me@fromdisposition.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-razer-edge-v2-3-f45990f9d4f9@fromdisposition.org>
References: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
 <20261207-razer-edge-v2-3-f45990f9d4f9@fromdisposition.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:52:53 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: PM8350 vdd-l6-l9-l10-supply wired to 1.0V
  smps11
- [Medium] arm64: dts: qcom: unconsumed vreg_usb_vbus drives TLMM GPIO
  48 low at boot
- [Low] arm64: dts: qcom: unused pm8350_adc_default pinctrl on
  pmk8350_vadc
--

commit f0f6381d03d8ee37833d716c0fd83371fee3a776
Author: Demeter Barna <me@fromdisposition.org>

arm64: dts: qcom: Add Razer Edge 5G

This commit adds devicetree support for the Razer Edge 5G handheld
console (codename nicole), based on the Snapdragon G3x Gen 1 (SM8350).

> diff --git a/arch/arm64/boot/dts/qcom/sm8350-razer-nicole.dtsi b/arch/arm=
64/boot/dts/qcom/sm8350-razer-nicole.dtsi
> new file mode 100644
> index 0000000000000..d72716f824ecd
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8350-razer-nicole.dtsi
> @@ -0,0 +1,911 @@

[ ... ]

> +	pmic-glink {
> +		compatible =3D "qcom,sm8350-pmic-glink", "qcom,pmic-glink";
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +		orientation-gpios =3D <&tlmm 81 GPIO_ACTIVE_HIGH>;
> +
> +		connector@0 {
> +			compatible =3D "usb-c-connector";
> +			reg =3D <0>;
> +			power-role =3D "dual";
> +			data-role =3D "dual";
> +			vbus-supply =3D <&vreg_usb_vbus>;

[ ... ]

> +	vreg_usb_vbus: regulator-usb-vbus {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vreg_usb_vbus";
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +
> +		gpio =3D <&tlmm 48 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 =3D <&usb_vbus_en>;
> +		pinctrl-names =3D "default";
> +	};

[Severity: Medium]
Will vreg_usb_vbus ever be enabled?

None of the pmic-glink, UCSI, or dwc3-qcom drivers parse vbus-supply on
a pmic-glink connector node (pmic_glink_ucsi_probe() only reads reg and
orientation GPIOs).

Because regulator-usb-vbus omits regulator-boot-on and regulator-always-on,
reg_fixed_voltage_probe() claims TLMM GPIO 48 and drives it low at boot.
That leaves USB Type-C host-mode VBUS off, or interferes with firmware if
ADSP firmware is expected to manage GPIO 48.

[ ... ]

> +&apps_rsc {
> +	regulators-0 {
> +		compatible =3D "qcom,pm8350-rpmh-regulators";
> +		qcom,pmic-id =3D "b";

[ ... ]

> +		vdd-l6-l9-l10-supply =3D <&vreg_s11b_1p0>;

[Severity: High]
Should vdd-l6-l9-l10-supply point to vreg_s12b_1p35 instead of
vreg_s11b_1p0?

PM8350 ldo6 (vreg_l6b_1p2) and ldo9 (vreg_l9b_1p2) are 1.20V step-down
NLDOs (pmic5_nldo in pm8350_vreg_data) and cannot regulate 1.20V from
the 1.01V vreg_s11b_1p0 rail.  Other PM8350 boards such as sm8450-hdk.dts
supply vdd-l6-l9-l10 from smps12.

Because wcn6855-pmu is the only active consumer of vreg_s12b_1p35 and
ldo6/ldo9 vote on vreg_s11b_1p0 instead, disabling Wi-Fi and Bluetooth
sends an RPMh disable vote for smps12 while ldo6 and ldo9 are still
powering UFS, DSI0, PCIe0 PHY, and USB1 QMP PHY.

[ ... ]

> +&pm8350_gpios {
> +	pm8350_adc_default: adc-default-state {
> +		pins =3D "gpio1";
> +		function =3D "normal";
> +		bias-high-impedance;
> +	};

[ ... ]

> +&pmk8350_vadc {
> +	pinctrl-0 =3D <&pm8350_adc_default>;
> +	pinctrl-names =3D "default";

[Severity: Low]
Is pm8350_adc_default needed on pmk8350_vadc?

All PM8350 channels under pmk8350_vadc use DIE_TEMP or AMUX_THM* inputs,
with no PM8350_ADC7_GPIO* channel defined, yet this reconfigures PM8350
gpio1 to bias-high-impedance at probe.  Either a GPIO1 ADC channel is
missing, or pm8350_adc_default can be dropped until one is added.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-razer-edge=
-v2-0-f45990f9d4f9@fromdisposition.org?part=3D3
