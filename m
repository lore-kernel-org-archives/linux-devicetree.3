Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326787;
	b=p3gw0H2fpb1wblTc8BBFUV2j2rQRR6yxkfOgkvr2DJ/HRlJVGpnO2HwnPFMq9dSwu5NF
	 /ZR/dwqd3iNztfqxVFfwDMN0wTyeQrBLif72X2x7vkp8RlcPvj+P36wc3GXk8Pf13SCum
	 I/Hzj6WDAZiMGuhUv7VZTMriCi1w0WMu9fl9DG4L0c/apKum0cOV21ml8Qw3BYCn79iqS
	 S7qAA74A6ocA4wV7MxufBgMke+AX38z/cHt8gxoGm86TUYcrGHZ7n25lIwBCHA1PYjb2s
	 Qu2WMBA/2usGGPth91vVyCTpdrfTVlgHCbe6Z9DYVyL8qGD8yjqKlJNV30pbWcuJFzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hozqNWCo6idE3OKp5TA/Pz0Q2DCeehL0G6ZWnn1NTDc=;
	b=XU1/uRHy135bNVInv28+yf+ANegAqttMawCGThwkREjRWuVQT90VcuwCe6sHFUTOSq7H
	 3X7cRGiRsqnDifkyBryIw3QH2Br4vyzz/iRFfMl/va8JJzEEmmlfQXHardvusnfyYPPQa
	 7NmHWScLMAhrZWVM47SoN3e/ooBBiWsMIFNrEiSlCVMVb1wKX1oqp8gTGZ6VOxjve8ipa
	 Onjp/B9QCsCGoBbA5YbjRVOygSZJhhwjF3imgFuf+0AMN/gS1kAKUvbLLmrtgiG3ThTwL
	 Codd4b4gFJ0uPAu/qhtxEcV4YldVnj1rfvifXZyUkJFia+PxnnqzzlvYVgcuYZB48cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0V4HX8G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A43C60A3808
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 19:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0V4HX8G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3F0C1F000C2;
	Thu,  3 Dec 2026 19:39:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326786;
	bh=hozqNWCo6idE3OKp5TA/Pz0Q2DCeehL0G6ZWnn1NTDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0V4HX8GwhzAbRAyL2eslRbiW7agVe4wymyY9fQlMOpVWlOfDiweCyuk+yOcll0Wl
	 TpaVarjBAOliG4phXpu6+p2cNwYiAjB0cfwZ2bpZIhZa5TWoBj5HTZ+sy0mJMUJw10
	 DjzF1TaaaAfiAb75Avw3EMrQzwkGfBcADGNNzSpoPkybFkXloN6ijj/lod6vEBrLoa
	 6y5YpJ6JdnQRG+O9cmcpysKx7/xINb4I5gSfFv6IeSFsts5hOoFjbLcrLNDqbTRePX
	 gY02mQV4hCHOPnNWzSXQ0+bKV+DiLmn0+Bqyorr2DWcWd9ePq9N7JeShjLsXAdU83R
	 rzRY/ot6A/a7Q==
Message-ID: <sashiko-outbox-248530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeff Roach" <jeff.roach0@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203192550.1426401-3-jeff.roach0@gmail.com>
References: <20261203192550.1426401-1-jeff.roach0@gmail.com>
 <20261203192550.1426401-3-jeff.roach0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:39:46 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: usb_2_qmpphy keeps Type-C switches on fixed
  USB-A port
- [Medium] arm64: dts: qcom: mdss_dp3 omits edp0_hot HPD pinctrl
  configuration
--

commit 60ec9c8ab01bda19760cc99d7cb96cd8f28a5acc
Author: Jeff Roach <jeff.roach0@gmail.com>

arm64: dts: qcom: Add HP OmniBook X 16-cp1

This commit adds the device tree for the HP OmniBook X 16-cp1 laptop
based on the Qualcomm Mahua SoC and adds it to the qcom DTS Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/mahua-hp-omnibook-x16.dts b/arch/ar=
m64/boot/dts/qcom/mahua-hp-omnibook-x16.dts
> new file mode 100644
> index 0000000000000..57a9e7f278b7f
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/mahua-hp-omnibook-x16.dts

[ ... ]

> +&mdss_dp3 {
> +	/delete-property/ #sound-dai-cells;
> +
> +	status =3D "okay";
> +
> +	aux-bus {
> +		panel {
> +			compatible =3D "samsung,atna33xc20";
> +			enable-gpios =3D <&tlmm 18 GPIO_ACTIVE_HIGH>;
> +			power-supply =3D <&vreg_edp_3p3>;
> +
> +			pinctrl-0 =3D <&edp_bl_en>;
> +			pinctrl-names =3D "default";
> +
> +			port {
> +				edp_panel_in: endpoint {
> +					remote-endpoint =3D <&mdss_dp3_out>;
> +				};
> +			};
> +		};
> +	};
> +};

[Severity: Medium]
Does &mdss_dp3 need pinctrl configuration for the edp0_hot HPD pin on
gpio119?

Neither glymur.dtsi nor mahua.dtsi sets a default pinctrl state for
mdss_dp3, and the panel node has neither no-hpd nor hpd-gpios.  If
firmware does not leave gpio119 muxed to edp0_hot, atana33xc20_resume()
times out in wait_hpd_asserted() and aborts panel power-on.

Adding an edp0_hot pinctrl state for gpio119 and referencing it in
pinctrl-0 here would avoid relying on firmware pinmux state.

[ ... ]

> +/* USB-A port on the right side */
> +&usb_2 {
> +	dr_mode =3D "host";
> +
> +	/delete-property/ usb-role-switch;
> +
> +	status =3D "okay";
> +};
> +
> +&usb_2_hsphy {
> +	status =3D "okay";
> +};
> +
> +&usb_2_qmpphy {
> +	status =3D "okay";
> +};

[Severity: Medium]
Should &usb_2_qmpphy delete the Type-C mode-switch and
orientation-switch properties inherited from glymur.dtsi?

Because usb_2 is a fixed host-only USB-A port and those properties
remain present, qmp_combo_probe() registers unused Type-C switch and
mux devices and skips the static data-lanes path that selects
QMPPHY_MODE_USB3_ONLY.

As a result, qmp_combo_com_init() leaves the PHY in QMPPHY_MODE_USB3DP,
enabling DP_MODE and releasing reset on the unused DP PHY PCS block.
Deleting mode-switch, orientation-switch, and port@0/endpoint, then
adding static data-lanes under port@0/endpoint@1, would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203192550.1426=
401-1-jeff.roach0@gmail.com?part=3D2
