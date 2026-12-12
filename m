Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072916;
	b=YgP+nt31/d09z7am2fbXdqqUTpxiRYqIB60j5LipvxrxvfN8O1oJEkgakPLW+JnQVQ3A
	 kW2h7+iFXueeGOwYzTHz0hKvjp2KHjRveTUYXyiwVPzaXXLBisHB++F9sGSpCWodh/IWm
	 quIXZ+d0bsWZah/1gODt7He8++OugcjTdGekYJ83e/r4b+Ahm429XvFIAgWNj5I4fGeQz
	 gdw3wcHry9yjfFmsT9kFKY8HATH8U5AHQ7W1IKm/1c7mKZsC96EFw5iZkcoR06rK+TJch
	 bhbka2qrhkydQmt8zsrSgsUcPUt470C4jAgkcQvwFgoDHal8aCSwDHZZlTu/xuXYw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072916;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PulaUQ6qnPE8nO10MnlP9UwJyfOV7/wG0ZmdoVHmV7E=;
	b=lpL9RLI096luz8hALZkC70vUPxj2jJ8uT96na2C8EdySAniIui8YFr7bXZ5KIshVrUdR
	 riWqKxQMP5qC5bmyE4ofp8ntPpul4ovhlQHjWwTD/1IGinlAlU8aN2NoYBpskaUMiiQRc
	 xbgOOwcN/NX6/iVQnSyAc645MsaDBOqQhyywnD4EDvNiROUh4IHXZHPpZ9VCrco2MABAD
	 18xXbWEkTJtELG/OWeULmQMpWb1ABTIJD22B/JZhb1ydU10gWT1nqkz5FSpMMMuB8E2/2
	 o6aiegoBfWioSQ5OoAbrC7h5LylswL3ilodHLuAHnBT8x73rU4R78mRrfVS7Fj6SsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chJb5zpI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB40606A33B
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chJb5zpI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74F331F01565;
	Sat, 12 Dec 2026 10:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072915;
	bh=PulaUQ6qnPE8nO10MnlP9UwJyfOV7/wG0ZmdoVHmV7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=chJb5zpI2ea42upHxLtYk7CNQPk8myh4Vhbb97Vzm8Kn23PiKuONsWNbUg1JE3g8z
	 JLJCAZFVhuuRaf/sAAxu2VKEP+xoajmfwJZbfK0zpvXGuW6iO2sXjQM58J0lwtZu7w
	 pxMJVkO8LBeCzW2puTTCfc+2L3YK0Jjw1BSsVrulp+N1YbtnAoXrUr9L/k7ZcGy2K5
	 R5eIcv22mSCEe+3AB8woWchIOynSvLZ28FfZdzmwDaJwABQqi6ZSRG2HkfM75iaxKX
	 rje5ejL06VT8YA/9E6QMrpzBtY++CXLR2IQ0ZOUi1Bs0r3PfV4LNa2NyCkaNJvqkGZ
	 3T0S60iMDk3QA==
Message-ID: <sashiko-outbox-265443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/5] arm64: dts: qcom: shikra-cqm-evk: Enable sound
 card support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-shikra_audio_dts-v5-2-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
 <20261212-shikra_audio_dts-v5-2-169069ec1cd7@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 10:55:15 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ASoC: qcom: qcom_snd_is_dsp_bypass_link() breaks shikra-cqm-evk
  SoundWire
- [Medium] arm64: dts: qcom: wrong PM4125 RX SoundWire COMP port mapping
  in pm4125_rx
- [Medium] arm64: dts: qcom: headset and VA DMIC capture links share
  vamacro DAI 0
- [Low] arm64: dts: qcom: aif@b5 unit address mismatches AIF_TDM_RX_2
  (0xb7)
- [Low] arm64: dts: qcom: redundant pmic4125_codec node declaration
  under spmi_bus
- [Low] arm64: dts: qcom: conflicting input-disable and output-enable on
  TLMM gpio2
- [Low] arm64: dts: qcom: missing vamacro vdd-micb-supply and hardcoded
  DMIC LDO pin
--

commit e424059e3627edd87f6383e9ad556329bcd9fc75
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

arm64: dts: qcom: shikra-cqm-evk: Enable sound card support

This commit enables the sound card on shikra-cqm-evk with the PM4125
headset codec, WSA8855 speaker amplifier, QAIF links, LPASS macros,
SoundWire controllers, and the required pinctrl and regulator entries.

> diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boo=
t/dts/qcom/shikra-cqm-evk.dts
> index bde3b7d81acec..aaac14f43649a 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> @@ -23,12 +23,112 @@ aliases {
>  	chosen {
>  		stdout-path =3D "serial0:115200n8";
>  	};
> +
> +	sound: sound {
> +		compatible =3D "qcom,shikra-cqm-sndcard";
> +		model =3D "shikra-cqm-evk";
> +
> +		audio-routing =3D "IN1_HPHL", "HPHL_OUT",
> +				"IN2_HPHR", "HPHR_OUT",
> +				"AMIC1", "MIC BIAS1",
> +				"AMIC2", "MIC BIAS2",
> +				"AMIC3", "MIC BIAS3",
> +				"VA SWR_ADC0", "ADC1_OUTPUT",
> +				"VA SWR_ADC1", "ADC2_OUTPUT",
> +				"VA DMIC0", "vdd-micb",
> +				"VA DMIC1", "vdd-micb",
> +				"VA DMIC2", "vdd-micb",
> +				"VA DMIC3", "vdd-micb";
> +
> +		pinctrl-0 =3D <&i2s2_default>, <&dmic_eldo_en_default>;
> +		pinctrl-names =3D "default";
> +
> +		headset-capture-dai-link {
> +			link-name =3D "Headphones Capture";
> +
> +			codec {
> +				sound-dai =3D <&pmic4125_codec 1>,
> +					    <&swr1 0>,
> +					    <&vamacro 0>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&qaif_cpu VA_CODEC_DMA_TX_1>;
> +			};
> +		};
> +
> +		headset-playback-dai-link {
> +			link-name =3D "Headphones Playback";
> +
> +			codec {
> +				sound-dai =3D <&pmic4125_codec 0>,
> +					    <&swr0 0>,
> +					    <&rxmacro 0>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&qaif_cpu RX_CODEC_DMA_RX_1>;
> +			};
> +		};

[Severity: High]
Will headset-capture-dai-link and headset-playback-dai-link hit a NULL
pointer dereference on hw_params due to qcom_snd_is_dsp_bypass_link()?

Because these QAIF links have a codec subnode and no platform subnode,
qcom_snd_setup_dai_link() leaves both no_pcm and dynamic at 0, so
qcom_snd_is_dsp_bypass_link() returns true.  In qcom_snd_is_sdw_dai(),
that branch only matches LPASS_CDC_DMA_* IDs and rejects
VA_CODEC_DMA_TX_1 and RX_CODEC_DMA_RX_1, so qcom_snd_sdw_startup()
skips SoundWire stream allocation and leaves the stream runtime NULL.

When userspace runs hw_params on either headset PCM,
pm4125_codec_hw_params() -> pm4125_sdw_hw_params() ->
sdw_stream_add_slave() -> sdw_master_rt_find() (and
qcom_swrm_hw_params() -> qcom_swrm_stream_alloc_ports()) dereferences
that NULL stream.

For the same reason, qcom_snd_wcd_jack_setup() returns early for
VA_CODEC_DMA_TX_1 without calling snd_soc_component_set_jack(), leaving
PM4125 headset jack detection unattached.

[ ... ]

> +		va-dmic-dai-link {
> +			link-name =3D "VA DMIC Capture";
> +
> +			codec {
> +				sound-dai =3D <&vamacro 0>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&qaif_cpu VA_CODEC_DMA_TX_0>;
> +			};
> +		};

[Severity: Medium]
Should headset-capture-dai-link and va-dmic-dai-link both bind to
<&vamacro 0>?

In lpass-va-macro.c, sharing dai->id 0 (VA_MACRO_AIF1_CAP) makes both
capture links share VA_AIF1_CAP Mixer and va->active_ch_mask[0].  The
two capture paths cannot be routed independently, and
va_macro_hw_params() or va_macro_digital_mute() on one stream will
overwrite the sample rate or mute decimators belonging to the other.

Binding headset-capture-dai-link (VA_CODEC_DMA_TX_1) to <&vamacro 1>
(VA_MACRO_AIF2_CAP) keeps the two capture links independent.

[ ... ]

> @@ -37,6 +137,20 @@ &pm4125_ss_in {
>  	remote-endpoint =3D <&usb_qmpphy_out>;
>  };
> =20
> +&qaif_cpu {
> +	status =3D "okay";
> +
> +	aif@b5 {
> +		reg =3D <AIF_TDM_RX_2>;

[Severity: Low]
Does the aif@b5 unit-address mismatch reg =3D <AIF_TDM_RX_2>?

In include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h, AIF_TDM_RX_2 is
183 (0xb7), while 0xb5 is AIF_TDM_RX_1.  This triggers a dtc
unit_address_vs_reg warning and should be aif@b7.

[ ... ]

> @@ -113,3 +231,81 @@ &usb_2_hsphy {
> =20
>  	status =3D "okay";
>  };
> +
> +&spmi_bus {
> +	pmic@0 {
> +		pmic4125_codec: audio-codec@f000 {
> +			compatible =3D "qcom,pm4125-codec";
> +			reg =3D <0xf000>;
> +			vdd-io-supply =3D <&pm4125_l15>;
> +			vdd-cp-supply =3D <&pm4125_s1>;
> +			vdd-pa-vpos-supply =3D <&pm4125_s1>;
> +
> +			vdd-mic-bias-supply =3D <&pm4125_l22>;
> +			qcom,micbias1-microvolt =3D <1800000>;
> +			qcom,micbias2-microvolt =3D <1800000>;
> +			qcom,micbias3-microvolt =3D <1800000>;
> +
> +			qcom,rx-device =3D <&pm4125_rx>;
> +			qcom,tx-device =3D <&pm4125_tx>;
> +			#sound-dai-cells =3D <1>;
> +
> +			status =3D "okay";
> +		};
> +	};
> +};

[Severity: Low]
Can this extend &pmic4125_codec directly instead of re-declaring the
full &spmi_bus path and base properties?

pm4125.dtsi (included via shikra-cqm-som.dtsi) already defines
pmic4125_codec: audio-codec@f000 with compatible, reg, and
#sound-dai-cells.  Duplicating the path risks silently creating a
separate node if pm4125.dtsi ever renames or moves it.

> +
> +&swr0 {
> +	status =3D "okay";
> +
> +	pm4125_rx: codec@0,4 {
> +		compatible =3D "sdw20217010c00";
> +		reg =3D <0 4>;
> +		qcom,rx-port-mapping =3D <1 2 3 4 5>;
> +	};
> +};

[Severity: Medium]
Does qcom,rx-port-mapping =3D <1 2 3 4 5> map PM4125's COMP port to the
wrong swr0 master port?

PM4125 has only two RX SoundWire ports (PM4125_HPH_PORT and
PM4125_COMP_PORT), and pm4125_probe() reads only the first two entries
into m_port_map[1..2], mapping PM4125_COMP_PORT to master port 2.  In
shikra.dtsi, swr0 master port 2 carries CLSH parameters while master
port 3 carries COMP_L/R parameters, so enabling headphone compander
channels programs CLSH transport parameters onto the COMP port.

Per Documentation/devicetree/bindings/sound/qcom,pm4125-sdw.yaml, this
should be qcom,rx-port-mapping =3D <1 3>.

[ ... ]

> +&tlmm {
> +	dmic_eldo_en_default: dmic-eldo-default-active-state {
> +		pins =3D "gpio71";
> +		function =3D "gpio";
> +		drive-strength =3D <8>;
> +		bias-disable;
> +		output-high;
> +	};

[ ... ]

> +	wsa8855_spkr_sd_n: wsa8855-spkr-sd-n-active-state {
> +		pins =3D "gpio2";
> +		function =3D "gpio";
> +		input-disable;
> +		output-enable;
> +	};
> +};

[Severity: Low]
Should input-disable be dropped from wsa8855_spkr_sd_n?

Qualcomm TLMM has no input-buffer disable bit: msm_config_reg() maps
both PIN_CONFIG_INPUT_ENABLE and PIN_CONFIG_OUTPUT_ENABLE to g->oe_bit,
and msm_config_group_set() forces arg =3D 0 for input-disable.  Because
pinconf-generic.c applies input-disable before output-enable, applying
this state clears oe_bit before setting it back to 1, transiently
tri-stating gpio2 if it was previously driven.

> +
> +&vamacro {
> +	pinctrl-0 =3D <&dmic01_default>, <&dmic23_default>;
> +	pinctrl-names =3D "default";
> +
> +	qcom,dmic-sample-rate =3D <4800000>;
> +
> +	status =3D "okay";
> +};

[Severity: Low]
Is &vamacro missing vdd-micb-supply for the VA DMICs?

audio-routing connects VA DMIC0..3 to vamacro's vdd-micb DAPM regulator
supply widget, so snd_soc_dapm_new_control_unlocked() calls
devm_regulator_get() for "vdd-micb" and falls back to a dummy regulator
with a boot warning.  Meanwhile, gpio71 (dmic_eldo_en_default) is driven
permanently output-high via sound's pinctrl-0, keeping the external DMIC
LDO powered even when capture is idle or the system suspends.

Modeling gpio71 as a GPIO-controlled regulator-fixed referenced by
vdd-micb-supply on &vamacro lets DAPM manage the LDO properly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-shikra_aud=
io_dts-v5-0-169069ec1cd7@oss.qualcomm.com?part=3D2
