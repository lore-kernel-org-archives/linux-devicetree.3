Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114085;
	b=2iVo+7wJPJgqPYp/zjxDYxTlM21Wv+fn6NCPAfVv5poCRopZUl31/h8D5kv3TZU92Pe6
	 HKT6ZUTbP4Q7Jlx2vzKKTLXWTxRCLrga0T5BXUukeKp66CYz9nmr1hbPNImx0QpObAVUa
	 Bern8vIlKsh3vDVMIrkfuZWF1EVu6n2zjMyXhI2R6BqBlPh1jSA3jqPMkFkonJlzweVdd
	 rpUzKLHJd7q5KSLhmI5gI0KbNcOsRnYSvkKGV127kztMrGomvzPiIOnSiJGitiXmxBSfR
	 GHk83ILJgiE6ZW+KNGX4ssSq0zjSxYUq0FkPtMYrqX4b6AT9RhKSj+/YAaiElRQETUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MkwPp6cV2R9+OxdWEurojqy+UWSf0HoeoqJfjb8P+Dc=;
	b=QOMEbbvs6PxgeytoI0ap2lwUq+5PiKd6zYiso+fIaRchNHibP7qtxdEjyfemLxoDie1p
	 EnDhwkBem0Z7yr53aW+97SsRjiQh29YSVQLAONf7SUq1GdQaGI/D6hBduHTKQeMSQTX7G
	 VwZN1QNF1jRccdEnH1XjwehfCR4X/9BuIPfAfWqd1rRtnHqrVAwm9jpC2TYZBWSVOOpQx
	 t2OT2k5KPRL2VMIpoNLnMpU0Km0nWhk88n4/PngDOJ8UGgtM2I4o7m0mHpPDZw4SQMvWJ
	 UVeapig1JrL/DqaU4KBUHzFjIt97OASGx4bRNHWtQ+B+Pc0ApXTHYNtpmUjJ5IdhSCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGbXKRgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C526606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGbXKRgs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F0A1F00932;
	Tue,  1 Dec 2026 08:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114084;
	bh=MkwPp6cV2R9+OxdWEurojqy+UWSf0HoeoqJfjb8P+Dc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SGbXKRgs+zS82dUzbH1kLOWavHM4ZqMNvdgkfIS7fwaGWEejHgL4C1cFBtd3/6HDq
	 I3ecD6/myK6esg7rZMBbg/AeHEjNGjFT19bimhsBWAEgy12DlM12YlIexh5rL3PR/6
	 rJPHMPDWnBEEymMrtsRfMtILI16F6HG6AvWgG20eFs5AR0/4T0Ola0lVftC9Kt2nXr
	 KEwfbhH7gl+5Z6XKLSluiG8Y+I7Jb6H1Os1a2aiqvkEY213HYKwKQONpC+Ep9kmQKF
	 5vH5jgOR6DskGVS372okoe1j4uYiwv3dtUEKQO9ktMlGzTE43n/SJ5P97SBxSA6rYm
	 rLYUlQVjHOzBw==
Message-ID: <sashiko-outbox-242850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: eliza-evk: Add DSI2HDMI bridge and
 HDMI output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:34:44 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: undocumented lontium,lt9611uxd compatible on
  hdmi-bridge@41
- [High] arm64: dts: qcom: unconditional mdss_dsi0 enablement for
  optional hat breaks DP
- [Medium] arm64: dts: qcom: undocumented mdss_dp0 enablement with
  unused sleep pinctrl
- [Medium] arm64: dts: qcom: swapped vdd-supply and vcc-supply on
  hdmi-bridge@41
--

commit 112b7af67ee52eaeb64d1fa1291687875a1db87c
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

arm64: dts: qcom: eliza-evk: Add DSI2HDMI bridge and HDMI output

This commit adds the Lontium DSI2HDMI bridge on i2c8, the HDMI connector,
and the MDSS DSI0 and DP0 configurations for the Eliza EVK board.

> diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dt=
s/qcom/eliza-evk.dtsi
> index 02e58a4bc91d4..069df6e0044b1 100644
> --- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi

[ ... ]

> @@ -209,6 +220,81 @@ gpio_expander1: gpio@3c {
>  	};
>  };
> =20
> +&i2c8 {
> +	clock-frequency =3D <400000>;
> +
> +	status =3D "okay";
> +
> +	lt9611_codec: hdmi-bridge@41 {
> +		compatible =3D "lontium,lt9611uxd";
> +		reg =3D <0x41>;

[Severity: High]
Is "lontium,lt9611uxd" a typo in the compatible string for lt9611_codec?

Documentation/devicetree/bindings/display/bridge/lontium,lt9611.yaml and
the in-tree bridge drivers only define "lontium,lt9611" and
"lontium,lt9611uxc", and the patch note below the tearline refers to
lt9611c bindings rather than lt9611uxd.  With no matching driver or
fallback compatible, hdmi-bridge@41 never probes or calls
mipi_dsi_attach(), which also prevents mdss_dsi0 from registering its DRM
component in dsi_host_attach() and blocks mdss_mdp from binding the
display subsystem.

> +
> +		interrupts-extended =3D <&tlmm 13 IRQ_TYPE_EDGE_FALLING>;
> +		reset-gpios =3D <&tlmm 16 GPIO_ACTIVE_HIGH>;
> +
> +		vdd-supply =3D <&vph_pwr>;
> +		vcc-supply =3D <&vreg_l7b>;

[Severity: Medium]
Are vdd-supply and vcc-supply swapped on lt9611_codec?

According to Documentation/devicetree/bindings/display/bridge/lontium,lt961=
1.yaml,
vdd-supply is the 1.8V MIPI PHY power supply and vcc-supply is the 3.3V IO
power supply, whereas in arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi
vph_pwr is 3.7V and vreg_l7b is the 1.8V RPMh LDO.  Besides reversing the
power-on sequence between the two rails, lt9611_regulator_init() and
lt9611uxc_regulator_init() only call regulator_set_load() on "vdd", so the
load vote is applied as a no-op to the fixed vph_pwr rail instead of
vreg_l7b.

[ ... ]

> +&mdss_dp0 {
> +	pinctrl-0 =3D <&usb_dp_sw_active>;
> +	pinctrl-1 =3D <&usb_dp_sw_sleep>;
> +	pinctrl-names =3D "default", "sleep";
> +
> +	status =3D "okay";
> +};
> +
> +&mdss_dp0_out {
> +	link-frequencies =3D /bits/ 64 <1620000000 2700000000 5400000000 810000=
0000>;
> +};

[Severity: Medium]
Should the mdss_dp0 enablement and USB/DP switch pinctrl configuration be
described in the commit message or split into a separate patch, and will
usb_dp_sw_sleep ever be selected?

The commit message only describes adding the DSI2HDMI bridge and HDMI
output.  In addition, the MSM DisplayPort driver
(drivers/gpu/drm/msm/dp/dp_display.c) never calls
pinctrl_pm_select_sleep_state() or pinctrl_pm_select_default_state(), so
pinctrl_bind_pins() selects usb_dp_sw_active once at probe and permanently
drives gpio178 (usb-dp-sw-sel-pins) high.

> +
> +&mdss_dsi0 {
> +	vdda-supply =3D <&vreg_l4b>;
> +
> +	status =3D "okay";
> +};
> +
> +&mdss_dsi0_out {
> +	remote-endpoint =3D <&lt9611_a>;
> +	data-lanes =3D <0 1 2 3>;
> +};

[Severity: High]
Does unconditionally enabling mdss_dsi0 and i2c8 in eliza-evk.dtsi rather
than in a Devicetree overlay break the display subsystem when the optional
DSI2HDMI hat is absent or when TZ firmware does not configure GENIQUP8 for
I2C?

During DRM master setup, add_mdp_components() in
drivers/gpu/drm/msm/msm_drv.c adds every available MDP interface (both
mdss_dp0 and mdss_dsi0) to the component match list, while mdss_dsi0 only
registers its component in dsi_host_attach() when the downstream DSI
bridge attaches.  If i2c8 fails to initialize or the hat is not connected
on I2C, the bridge driver fails to probe before calling mipi_dsi_attach(),
leaving mdss_dsi0 unbound and preventing mdss_mdp (including DisplayPort
on mdss_dp0) from binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201081953.1408=
94-2-krzysztof.kozlowski@oss.qualcomm.com?part=3D1
