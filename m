Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564452;
	b=I1me74v19hYDo+jNcGQ11jWvr315n1bgRM/JYhBWY3v82qx9G7seqNAc0LqdNAeSeIDG
	 WmzVx6wTzNMByyp4Z6Tt9Vsr+xucuuXafAuZjT/hjrsZ+qY0Wtii5oERGsPdAIQCHxVBz
	 Ve2lEKAUL6oZk62siCDOT19zMnTPz0mooFkqNjj34yHLHoLJHhW7A8HJTxMdKIRrbyOrs
	 9Lv/GQZ/w+PppblSg1OaFeGcHCdMm1zS+/NRy2qDhjF90JptvUk8wB+/AtgYf2bD+vCfg
	 1vcz2VkTonwINhIKlLjBRBTstVIXpYmA9evkJZ6h5okb48hZAIsdJpUMcIyIY8IYm8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564452;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P/604bOo1jrPqd2oor+uavFroaUpy0bqs6yO1vYaUro=;
	b=M0zRP+1UX/EndkG9BdQdVBq+zV1KKiooPSRQqm6/QcEdhx44JEH+N9NH1a4NU4DA3Hgq
	 gDen5kHxrF087Xv377mOfDRlGWi8o+8fhz1Y42RRtBHH6ucY/GDDU1m/gWPuQQq935oAb
	 mbxXgI7+YI+CGe3caeQj9TtRyqiEOhGTr0Fn7+wl8DGsrWYRAp/SZGv8P264pfFKlyOEU
	 VL81gFYrmwdRczlFLFtSXCuiQN/FnT4bdwWilQfRRpYCQ091Hd018tpq21iqPaDFTmUKA
	 AB+GXfL1fnNRsE73l48ZU+ArZ/BqO8nvHMXyxGdaYxPRdDdkPOnZIhoOkY+kghj7TgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6j2giXs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D6D606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6j2giXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 934101F000DA;
	Fri, 18 Dec 2026 03:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797564451;
	bh=P/604bOo1jrPqd2oor+uavFroaUpy0bqs6yO1vYaUro=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a6j2giXs+7roPoSBOUqVHMyHoUPsJgfgqsnL1Q1H/6MnypKG2BQKBlUxxryWHg4z7
	 G6JuJeFXtkkJOvdpHkwrueGH2vBBjNqwbCkyEJ3Uoq3Wz9lAMs66kyGFwhs/ePoI8Y
	 T3pcjEr9rKA8lxNeQO9sbIC8qfFYH67WB1OZZYfsOJZnKxJu3P4UvUfzZtfmvaAdt6
	 +xhtREcNNbHiMrFt5Hq2g2xbOUOVcjF035MyslcsWW3jAXcjGlqlnSkUXEmf3IgN+S
	 aMoY84WoBbQcZ90TJLgPP1ug8q+E2YWI30FQwaYk9wenc3JCV6dj0ylEQPaGqVuxki
	 5UX0CmcWuQ75g==
Message-ID: <sashiko-outbox-276652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: add the
 lower panel 1.8V supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-pocketds-panel-1p8-v1-1-41a5f6e76983@gmail.com>
References: <20261218-pocketds-panel-1p8-v1-1-41a5f6e76983@gmail.com>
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
Date: Fri, 18 Dec 2026 03:27:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: missing supplier link from vreg_panel1_1p8
  to tca6408
- [Low] arm64: dts: qcom: deprecated non-generic node name
  panel1-1p8-regulator
--

commit aade4bede5cb24f87261f689dd81f1f2f1d735f2
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: add the lower panel 1.8V supply

This commit adds the vreg_panel1_1p8 fixed regulator controlled by TLMM
GPIO 41, marks it always-on and boot-on, and wires it as vin-supply for
vreg_panel1_iovcc.

> diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts b/arch=
/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> index 72c81667c085a..38ce39b34ef24 100644
> --- a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> @@ -314,6 +314,22 @@ upd720201_vdd33_reg: upd720201-vdd33-regulator {
>  		pinctrl-names =3D "default";
>  	};
> =20
> +	vreg_panel1_1p8: panel1-1p8-regulator {
> +		compatible =3D "regulator-fixed";

[Severity: Low]
Should this node use a generic regulator-* name such as
regulator-panel1-1p8 instead of panel1-1p8-regulator?

Documentation/devicetree/bindings/regulator/fixed-regulator.yaml marks
node names that do not match the regulator-* pattern as deprecated.

> +
> +		regulator-name =3D "panel1_1p8";
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <1800000>;
> +
> +		gpios =3D <&tlmm 41 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		regulator-always-on;
> +		regulator-boot-on;
> +
> +		pinctrl-0 =3D <&panel1_1p8_en>;
> +		pinctrl-names =3D "default";
> +	};
> +
>  	vreg_panel1_iovcc: panel1-iovcc-regulator {
>  		compatible =3D "regulator-fixed";
> =20
> @@ -323,6 +339,8 @@ vreg_panel1_iovcc: panel1-iovcc-regulator {
> =20
>  		gpios =3D <&tca6408 0 GPIO_ACTIVE_HIGH>;
>  		enable-active-high;
> +
> +		vin-supply =3D <&vreg_panel1_1p8>;
>  	};

[Severity: Medium]
Can tca6408 still probe before vreg_panel1_1p8 enables GPIO 41?

Nothing links vreg_panel1_1p8 as a supplier of tca6408, i2c0, or
tca6424_vcc.  The only consumer reference is vin-supply on
vreg_panel1_iovcc, which depends on tca6408 itself, so fw_devlink does
not order vreg_panel1_1p8 ahead of tca6408.

Because both regulator_fixed_voltage_driver and geni_i2c_driver use
PROBE_PREFER_ASYNCHRONOUS (and fixed-regulator can be modular), tca6408
can probe while GPIO 41 is still off:

CPU0                              CPU1
pca953x_probe()
  device_pca95xx_init()
    I2C transfer -> NACK          <-- permanent probe failure
                                  reg_fixed_voltage_probe()
                                    GPIO 41 driven high

pca953x_probe() returns the I2C error directly rather than
-EPROBE_DEFER, so driver core never retries tca6408 once GPIO 41 comes
up, leaving its downstream consumers such as the lower panel and
touchscreen unbound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-pocketds-p=
anel-1p8-v1-1-41a5f6e76983@gmail.com?part=3D1
