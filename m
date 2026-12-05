Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511819;
	b=vRG48IbpjzqK9R/fBs1An2uUrYnbX6XlNKpq0IEeYUb+joh5305xQmPeWdOSk2t1X65c
	 vCOyiJ5gpRh4LD53vkT9qsRwBDaF4XtnJSkOSl1wSFkOifxZw6xbU5WETkzU+3nYFW8JA
	 XLtWe76qqfkN5pJ1vJInRR40X2kjBPHEJUNO32L5J0Nagj7JYbotBCUgdBttAA5g67jq8
	 cz3yH8w7u0mO3DYou6onSdvT8mbwPMRztaIRuILsasQeaAwi8s4aFpI0BpqXFgY8e8D0b
	 aE/7FLIR/4ACK7000+g7dc1FO/M2auUjSJtd9iIA9J6YCwULk+P7Wq2s4vPo3dBJ5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jcJRkSXuuA6S+tkq10OcSafoKml/lR8ADI2T+BlnXGs=;
	b=kp6+gv1jBwJPbKLssATEHMCU44vnhL1114puq066JezgntKBjcE7VF3baKkSspLNoiRm
	 RnB12LdVsFa0oWQAI3nOEZ4LtzSybpZN88DE5Na1kW6B8wNQ+1XNUwzQbZddSAxaxEwh4
	 D8X4JN4MNjbUhzamBMGRFYgy7WSYrVXs6o+LkrfAZKtbX+bpeRNY5XS0aiybmXESAhjoz
	 GYGiHrtC75ijAO1c+Wn/jzETm/900sPj0BI341O2+6SVIxMekC1tox1out3iZ93iMiH8r
	 nZ9GGhMXePuJgsIdm72fT5IGN5mah0vfz728gCIxhbeuzs5W0FXvtYLXgh64XUPu5fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgyYEMSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CBA606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 23:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgyYEMSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F9771F00A07;
	Sat,  5 Dec 2026 23:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796511819;
	bh=jcJRkSXuuA6S+tkq10OcSafoKml/lR8ADI2T+BlnXGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MgyYEMStbmj2DLwHL6lBLYeWA5UFvIvGvT3CkU8VAetw/ANup8KTMriV4w8Kd1fwi
	 3+0CeALyu3JMniG6DB4sCnp012hWNoHGb8tnspPAwoahFc5t6MSLc0AqzV0PVHWh6A
	 K/yxxJJWiEw9fOoQ4KWey3mGJgyt/Qy9hoHkcG27Ajv9g4ByaUpBDbLPfHRb4ggfOa
	 BN7JWlIf5lWzUle3XBl1z6LG7X6WYBzlU7PfDwaQhYOSLZyzaTdSPqe+oAHxxhxusb
	 qpScfxwkNV5CepvZW/pQke614v7kC4IPSJUppNIw+xveq7P2ne6RAYZ8qPDP0+FS0n
	 E6AWC1gsrr1EA==
Message-ID: <sashiko-outbox-251978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: add ASUS Vivobook S16 S3607QA
 (X1P42100)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205224621.950012-3-ingo.kubbilun@gmail.com>
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
 <20261205224621.950012-3-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 23:03:38 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] arm64: dts: qcom: ath11k lacks NFA765 firmware entry for
  vivobook-s16-s3607qa
- [Medium] arm64: dts: qcom: asus,vivobook-s16-s3607qa missing from
  qcom.yaml
- [Medium] arm64: dts: qcom: unnecessary regulator-always-on on
  vreg_edp_3p3
- [Medium] arm64: dts: qcom: vivobook-s16: vreg_l15b_1p8 lacks
  regulator-always-on
- [Low] arm64: dts: qcom: duplicate MIC BIAS1 and VA MIC BIAS1 routes
  for VA DMIC0/1
- [Low] arm64: dts: qcom: board DTS adds passive cpufreq trips to SoC
  CPU zones
--

commit d11e4e472996573b8e1f11d1a958404007d2d43c
Author: Ingo A. Kubbilun <ingo.kubbilun@gmail.com>

arm64: dts: qcom: add ASUS Vivobook S16 S3607QA (X1P42100)

This commit adds the devicetree for the ASUS Vivobook S16 S3607QA laptop
based on the Snapdragon X1P42100 SoC, along with its EL2 overlay target
in the Qualcomm arm64 dts Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/x1p42100-asus-vivobook-s16.dts b/ar=
ch/arm64/boot/dts/qcom/x1p42100-asus-vivobook-s16.dts
> new file mode 100644
> index 0000000000000..6d6ab3213b0a8
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1p42100-asus-vivobook-s16.dts
> @@ -0,0 +1,2079 @@

[ ... ]

> +/ {
> +	model =3D "ASUS Vivobook S16 (S3607QA)";
> +	compatible =3D "asus,vivobook-s16-s3607qa", "qcom,x1p42100";

[Severity: Medium]
Is asus,vivobook-s16-s3607qa missing from the Qualcomm board bindings?

Documentation/devicetree/bindings/arm/qcom.yaml does not list
asus,vivobook-s16-s3607qa under the qcom,x1p42100 compatibles, so
make dtbs_check fails schema validation on both new DTBs.

[ ... ]

> +	vreg_edp_3p3: regulator-edp-3p3 {
> +		compatible =3D "regulator-fixed";
> +
> +		regulator-name =3D "VREG_EDP_3P3";
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +
> +		gpio =3D <&tlmm 70 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 =3D <&edp_reg_en>;
> +		pinctrl-names =3D "default";
> +
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};

[Severity: Medium]
Should regulator-always-on be dropped from vreg_edp_3p3?

Both consumers (backlight and the eDP panel under mdss_dp3) already
reference vreg_edp_3p3 as power-supply.  Keeping regulator-always-on
prevents the regulator core from disabling the rail during display
blanking and system suspend, increasing standby power draw and blocking
panel power-cycling across suspend/resume.  Other X1 laptop boards use
only regulator-boot-on here.

[ ... ]

> +	sound {
> +		compatible =3D "qcom,x1e80100-sndcard";
> +		model =3D "X1P42100-ASUS-Vivobook-S16";
> +		audio-routing =3D "SpkrLeft IN", "WSA WSA_SPK1 OUT",
> +				"SpkrRight IN", "WSA WSA_SPK2 OUT",
> +				"IN1_HPHL", "HPHL_OUT",
> +				"IN2_HPHR", "HPHR_OUT",
> +				"AMIC2", "MIC BIAS2",
> +				"VA DMIC0", "MIC BIAS1",
> +				"VA DMIC1", "MIC BIAS1",
> +				"VA DMIC0", "VA MIC BIAS1",
> +				"VA DMIC1", "VA MIC BIAS1",
> +				"TX SWR_INPUT1", "ADC2_OUTPUT";

[Severity: Low]
Are the VA MIC BIAS1 routes redundant with MIC BIAS1 for VA DMIC0 and
VA DMIC1?

As noted in b49e37de8e70 ("arm64: dts: qcom: x1e80100-crd: Drop duplicate
DMIC supplies"), MIC BIAS1 (internal regulator) and VA MIC BIAS1 (pull-up
bypass) are mutually exclusive, and listing both causes
wcd938x_micbias_control() to briefly switch MIC_BIAS1 to pull-up mode on
capture shutdown before powering it down.

[ ... ]

> +		vreg_l15b_1p8: ldo15 {
> +			regulator-name =3D "vreg_l15b_1p8";
> +			regulator-min-microvolt =3D <1800000>;
> +			regulator-max-microvolt =3D <1800000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +		};

[Severity: Medium]
Does vreg_l15b_1p8 need regulator-always-on like vreg_l12b_1p2?

On X1 platforms, both l12b and l15b supply components not fully described
in devicetree and must stay enabled, as in abf89bc4bb09 ("arm64: dts:
qcom: x1e80100-crd: mark l12b and l15b always-on") and sibling boards
such as x1-asus-zenbook-a14.dtsi.  Without regulator-always-on, probe
deferral or unbind of wsa884x_probe() or wcd938x_populate_dt_data() drops
the consumer count to zero and lets rpmh_regulator_disable() turn off
LDO15.

[ ... ]

> +&cpu0_0_btm_thermal {
> +	polling-delay-passive =3D <250>;
> +
> +	trips {
> +		cpu0_0_btm_alert: cpu-alert {
> +			temperature =3D <90000>;
> +			hysteresis =3D <2000>;
> +			type =3D "passive";
> +		};
> +	};
> +
> +	cooling-maps {
> +		map0 {
> +			trip =3D <&cpu0_0_btm_alert>;
> +			cooling-device =3D <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> +		};
> +	};
> +};

[Severity: Low]
Should these 20 SoC CPU TSENS overrides be replaced with board-level
PMK8550 VADC thermistor zones?

On Hamoa/Purwa, on-die CPU throttling is handled by hardware limits
management, while other X1 laptops (such as x1e80100-crd.dts in
4d80ac275534 ("arm64: dts: qcom: hamoa-crd: Add thermal control")) attach
software passive CPU cooling to PMK8550 VADC board thermistors instead of
overriding the SoC CPU TSENS zones.  Baking a temporary missing-EC-fan
workaround across 20 SoC thermal zones in a board DTS duplicates SoC
topology in the DT ABI and can conflict with hardware limits management
or future EC fan control.

[ ... ]

> +&pcie4_port0 {
> +	reset-gpios =3D <&tlmm 146 GPIO_ACTIVE_LOW>;
> +	wake-gpios =3D <&tlmm 148 GPIO_ACTIVE_LOW>;
> +
> +	wifi@0 {
> +		compatible =3D "pci17cb,1103";
> +		reg =3D <0x10000 0x0 0x0 0x0 0x0>;

[Severity: High]
Will ath11k actually select the NFA765 firmware on this machine?

The commit message states that ath11k selects the NFA765 firmware based
on the machine compatible, and wifi@0 omits a firmware-name property.
However, ath11k_core_get_usecase_firmware() in
drivers/net/wireless/ath/ath11k/core.c only maps a small set of EVK/RB3
compatibles in ath11k_core_usecase_firmware_table[] and does not include
asus,vivobook-s16-s3607qa or qcom,x1p42100.

Without a matching table entry or a firmware-name property,
ath11k_core_create_firmware_path() falls back to the default WCN6855
firmware path instead of NFA765, breaking Wi-Fi on this laptop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205224621.9500=
12-1-ingo.kubbilun@gmail.com?part=3D2
