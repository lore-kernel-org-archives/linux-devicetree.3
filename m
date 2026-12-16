Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382269;
	b=rMwZHGMXIcMepGMy38nCCdgXsooyEmvDMIk6A7RjzPN+2UYdkdi8c4hS1mjn7Pk5V4lY
	 HzJ/cj+EpUhZ5JD5Bx9C9wiNMqb8kcPUaNKZAaBdFqzoLb2TsbDxcu+9KyKXpfIireA8H
	 NhhQWRLdl1M6ZaYgLAk45J+HAtKn1cbSGxrpdlM3dxc9PwPwKB1EZSdBTiu1D31rE4sko
	 N3+6TBXgGzqU2VO1mPNeLkwkhg5fL9OjosmDjtGNmGpH1q9oXlaHxWWTR19oSCZ5+0/Xf
	 Nb/iPYvMpG6OCGAIqME/EBE/s3CJ8zEYLdI64x5uMcopCtUYaYxevy1/wG4xLtn4Rag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V3SmFMfQYcSA8mxZn+fdzmX351VUbe+N+/LCg4Pi1gc=;
	b=EmLinEtOc7KkJ/fQvUuhdV3WXaOlDA3kmHDzhfgOpN3kZs+iPM5gPHLK2e839RZUz/XA
	 33V2F5HCO6YwjXHCrMUzPKjJJ6hN069kQtJAWzi2Tb4H0scc260MFpoFLMrbg2PaLOs16
	 pcVQzrv+LM444MSP+YibvIRGoZSKlQjyH+FznquO13zuob0BeTzBmbGg7nHmrRRiOvhXR
	 L6SsxMPkBrRu9k6n7Ne3nvKMF7OFpdFQK0c5aM5qEZKvA7LMbfnkCSanCFEF+8qEMrxaF
	 wyY6j+r8jqU5fm9XW1XS9qtmDOL4GNU2TV++6vg6sMs7xSFLsi4Gfm4tVQzPyAzf1QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol5KbgdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890E4606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol5KbgdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD4E21F00936;
	Wed, 16 Dec 2026 00:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382269;
	bh=V3SmFMfQYcSA8mxZn+fdzmX351VUbe+N+/LCg4Pi1gc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ol5KbgdDn8Mov/Y8cWVw9egvOWrBxpPVGizHlBnrDJU6v8NCUxCoKEsCJJD3vO/nW
	 ozTEonDt9XgAkaSQM8iLRZyrxzVUICVRu37Zqo4aLUAVAQg3b5HeiOipC3WP3kYv/E
	 GRNWaIKbCctS389aepoF3tuMOirQNL5oxfQlriqt2tfOcu1ueurGYqfnstn1YGmIEc
	 zx0V1zItwgjXhx4nOl80hyBztSZCFsh+JevqDifXr3mr/nAlaEYVb7FzRaL2fdbKaa
	 U3MRcfRxwH2L26TlUL5TU33Knm4eGpWJ07Ce427rfCsbf8ugtfBAwM3M+mKddNE3UF
	 4Z4EQSPeb2XOg==
Message-ID: <sashiko-outbox-271736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 18/18] ARM: dts: qcom: apq8074-dragonboard: enable
 the USB3 host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 00:51:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: qcom: missing regulator-allow-set-load on pm8941 l6
  and l24
- [Medium] arm: dts: qcom: missing pinctrl config for PM8941 USB3 reset
  GPIOs
--

commit 8018b31848df555a49e398b744c5e77546d78ffc
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ARM: dts: qcom: apq8074-dragonboard: enable the USB3 host

This commit enables the USB3 DWC3 controller in host mode along with its
HS and SS PHYs, and describes the onboard TUSB8040A hub, PL2775 USB-SATA
bridge, AX88179 GbE controller, and Type-A connectors.

> diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/a=
rm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
> index d3ae6c6a6f83e..d272dbfc85c7c 100644
> --- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
> +++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts

[ ... ]

> @@ -477,3 +536,102 @@ &usb_hs2_phy {
>  	extcon =3D <&smbb>;
>  	qcom,init-seq =3D /bits/ 8 <0x1 0x63>;
>  };
> +
> +&usb3 {
> +	dr_mode =3D "host";
> +
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +
> +	status =3D "okay";
> +
> +	/* TI TUSB8040A four port hub */
> +	hub_2_0: hub@1 {
> +		compatible =3D "usb451,8043";
> +		reg =3D <1>;
> +		peer-hub =3D <&hub_3_0>;
> +		reset-gpios =3D <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
> +		vdd-supply =3D <&pwr_c_3p3>;

[ ... ]

> +	hub_3_0: hub@2 {
> +		compatible =3D "usb451,8041";
> +		reg =3D <2>;
> +		peer-hub =3D <&hub_2_0>;
> +		reset-gpios =3D <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
> +		vdd-supply =3D <&pwr_c_3p3>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +
> +		/* Prolific PL2775 USB-SATA bridge on the DN0 port */
> +		device@1 {
> +			compatible =3D "usb67b,2775";
> +			reg =3D <1>;
> +			reset-gpios =3D <&pm8941_gpios 10 GPIO_ACTIVE_LOW>;
> +			vdd-supply =3D <&pwr_c_3p3>;
> +		};
> +
> +		/* ASIX AX88179 USB-GbE controller on the DN2 port */
> +		ethernet@3 {
> +			compatible =3D "usbb95,1790";
> +			reg =3D <3>;
> +			reset-gpios =3D <&pm8941_gpios 9 GPIO_ACTIVE_LOW>;
> +			vdd-supply =3D <&pwr_c_3p3>;
> +		};

[Severity: Medium]
Do PM8941 GPIOs 6, 9, and 10 need pinctrl configuration under &pm8941_gpios?

In drivers/pinctrl/qcom/pinctrl-spmi-gpio.c, pmic_gpio_pinmux_ops does not
implement .gpio_request_enable, and pmic_gpio_direction_output() only
updates input enable and output level.  The function, power source, pull
bias, buffer type, and drive strength remain at whatever values
pmic_gpio_populate() read from hardware at boot.

If PM8941 POR or the bootloader leaves an alternate function (such as
KYPD_DRV on GPIOs 9 and 10), zero drive strength, or the wrong power-source
rail, these reset lines could fail to drive properly or be driven at the
wrong voltage, breaking bring-up of the hub, SATA bridge, or Ethernet
controller.

[ ... ]

> +&usb3_hs_phy {
> +	vdda1p8-supply =3D <&pm8941_l6>;
> +	vdda3p3-supply =3D <&pm8941_l24>;
> +
> +	status =3D "okay";
> +};
> +
> +&usb3_ss_phy {
> +	vdda1p8-supply =3D <&pm8941_l6>;
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Should pm8941_l6 and pm8941_l24 set regulator-allow-set-load so the USB3
PHY load votes take effect?

Commit "phy: qcom-ipq806x-usb: enable the MSM8974 PHY supplies" added
init_load_uA values for these PHYs (42 mA combined on vdda1p8 and 16 mA on
vdda3p3).  Without regulator-allow-set-load on pm8941_l6 and pm8941_l24,
of_get_regulation_constraints() leaves REGULATOR_CHANGE_DRMS unset and
drms_uA_update() returns 0 without calling rpm_reg_set_load().

As a result, rpm_reg_write_active() never sends RPM_KEY_MA votes to RPM,
leaving the PHYs at risk of Low-Power Mode voltage droop or instability on
these rails when active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-msm8974-us=
b3-v3-0-22f424155c58@oss.qualcomm.com?part=3D18
