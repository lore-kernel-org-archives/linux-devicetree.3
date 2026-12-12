Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074111;
	b=sblitQwUKFALugr2IpVfKxW/2DEU9G4WLyxG4VY+U0Gt1AiRDBjXxx/tRfGINWpVvT68
	 RLIDZl81fC+KWf3QvLBos83vaojvf1IMVwbslxdRtYWQcg5NkNaqJAduomgyFrRXHNvYb
	 4UeZvSmzn4pTbP4lF0XM0SrGN5rnyq3d58u9h1AOMWY1Hr57lZSECSs7Xa1vwl2hUNXBi
	 exOOC54CMsc1XS+ZER82yLALgwJ065J6B9/Yibz6h0K6Jrc+ynDDCiLAcz2sw6OxKXvQf
	 8EN1ySxR/kKgYa3t0u7v3MRCLzgl06KbrQ6eFFJLgBfs1I0g+BsdF2UukJXNpePUQPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JE3dJ1+18god9sJwnF8sEUgKYZhgtzlRiIny35m8dZE=;
	b=EIdkc3MF5YqEImRC+uZNbqiiY8pV0Eh/xyx/LecfxAV6UbTST5fDJ0pbMals19ss8bX7
	 S0ZC9nNUzQWwoxQLHLx5oh10QA3sKz3OipuWAEOGZ8bgDkwny8QePi0YpE2iDskO5Ymx1
	 ov6VVsB6h9uawGUauvft9XIXfFvz/hNU07VG3a1rEn/wRgrB19TKZUno6iAkmHFzxJeoS
	 ZcMvDHt2mGN7pbbAr8CSr6HnGA0KL6lp8L5ZkJ4re6t7Bl9kD+/C9w6bxoeRvV658K3FE
	 T4hWjtfLHdRAUqoglTUXyYRnatZZuwu3umKq+A5g31Ub/dkqqbdHlzl+RxdZTZ6h6Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBikao4g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEDB606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBikao4g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE25C1F00936;
	Sat, 12 Dec 2026 11:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797074111;
	bh=JE3dJ1+18god9sJwnF8sEUgKYZhgtzlRiIny35m8dZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CBikao4gkasTUszU4+g2YMEJ9dwhIH9GsvNMNKtOFbTSwl8tid99XcQmuoCE5KIZn
	 6+7IQhk7pxsh3m2zIXpLN5u0V2KxOPbb92ZlbCIQeJEpS0B9ji7n+oCjI5REUCeAnr
	 HXqMuYM7NxDPznHypaVM/Wdm/LmQjycSMCLljNKhsGmw9D/936xjn5yq0XRv3BYNc1
	 U0Hd23yI6PuVHylIXrUfCe0ic4ADIptOUY9l9VS5T41JBfK3Fq0uuCbosfXjgWgaK2
	 rWdYrY9JJtX3TwHjDwgM55GuYPUbgeH7jGoKh9tuFGWoLiR6mfxTOCXu1YLXHgBa5A
	 jkZEnYU2SFquQ==
Message-ID: <sashiko-outbox-265472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] arm64: dts: qcom: shikra-cqs-evk: Enable sound
 card support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-shikra_audio_dts-v5-3-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
 <20261212-shikra_audio_dts-v5-3-169069ec1cd7@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 11:15:10 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] arm64: dts: qcom: wrong TDM slot mask direction for
  AIF_TDM_RX_2 cpu node
- [Medium] arm64: dts: qcom: pm4125_rx maps COMP port to swr0 port 2
  instead of 3
- [Medium] arm64: dts: qcom: shikra-cqs-evk: duplicate vamacro 0 on VA
  capture links
- [Low] arm64: dts: qcom: decimal unit address dai@183 instead of dai@b7
- [Low] arm64: dts: qcom: DMIC eLDO forced high via pinctrl instead of
  vdd-micb-supply
- [Low] arm64: dts: qcom: input-disable disables output on TLMM gpio2
--

commit ade4ddc5677ead91385e8c8c1fa964aba07e1a23
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

arm64: dts: qcom: shikra-cqs-evk: Enable sound card support

This commit enables audio support on the shikra-cqs-evk board, including
the sound card, PM4125 headset codec, WSA8855 speaker amplifier, LPASS
macros, SoundWire buses, and related pinctrl states.

> diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boo=
t/dts/qcom/shikra-cqs-evk.dts
> index 2ded25c4304e6..1eb722264152a 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
> @@ -23,6 +23,125 @@ aliases {
>  	chosen {
>  		stdout-path =3D "serial0:115200n8";
>  	};
> +
> +	sound {
> +		compatible =3D "qcom,shikra-cqs-sndcard";
> +		model =3D "shikra-cqs-evk";
> +
> +		pinctrl-0 =3D <&i2s2_default>, <&dmic_eldo_en_default>;
> +		pinctrl-names =3D "default";
> +
> +		audio-routing =3D "IN1_HPHL", "HPHL_OUT",

[ ... ]

> +				"VA DMIC0", "vdd-micb",
> +				"VA DMIC1", "vdd-micb",
> +				"VA DMIC2", "vdd-micb",
> +				"VA DMIC3", "vdd-micb";

[Severity: Low]
Should the DMIC eLDO be modeled as a regulator-fixed node supplying
vdd-micb-supply on vamacro instead of forcing gpio71 high through
dmic_eldo_en_default?

lpass-va-macro registers a vdd-micb DAPM regulator supply widget, so
snd_soc_dapm_new_control_unlocked() looks up vdd-micb-supply on vamacro.
Because vamacro omits vdd-micb-supply, probe logs a dummy regulator
fallback warning while the external DMIC LDO stays permanently powered
on instead of being managed by DAPM on demand.

[ ... ]

> +		wcd-capture-dai-link {
> +			link-name =3D "Headphones capture";
> +
> +			codec {
> +				sound-dai =3D <&pmic4125_codec 1>,
> +					<&swr1 0>,
> +					<&vamacro 0>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&q6apmbedai VA_CODEC_DMA_TX_1>;
> +			};
> +
> +			platform {
> +				sound-dai =3D <&q6apm>;
> +			};
> +		};
> +
> +		va-dmic-dai-link {
> +			link-name =3D "VA DMIC Capture";
> +
> +			codec {
> +				sound-dai =3D <&vamacro 0>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&q6apmbedai VA_CODEC_DMA_TX_0>;
> +			};

[Severity: Medium]
Should wcd-capture-dai-link bind to <&vamacro 1> (VA_MACRO_AIF2_CAP)
instead of sharing <&vamacro 0> with va-dmic-dai-link?

With both links bound to <&vamacro 0>, DMIC and headset AMIC decimators
share VA_AIF1_CAP Mixer and va->active_ch_mask[0], leaving VA_AIF2_CAP
Mixer unconnected.  When both decimators are routed, activating one
capture link powers up the other mic path, and stopping one of two
concurrent capture streams skips va_macro_digital_mute() in
soc_pcm_hw_clean() because stream_active is still 2.

[ ... ]

> +		wsa-playback-dai-link {
> +			link-name =3D "WSA Playback";
> +
> +			codec {
> +				sound-dai =3D <&wsa8855>;
> +				dai-tdm-slot-num =3D <2>;
> +				dai-tdm-slot-width =3D <32>;
> +				dai-tdm-slot-rx-mask =3D <1 1>;
> +			};
> +
> +			cpu {
> +				sound-dai =3D <&q6apmbedai AIF_TDM_RX_2>;
> +				dai-tdm-slot-num =3D <2>;
> +				dai-tdm-slot-width =3D <32>;
> +				dai-tdm-slot-rx-mask =3D <1 1>;
> +			};

[Severity: Medium]
Should the cpu subnode use dai-tdm-slot-tx-mask instead of
dai-tdm-slot-rx-mask for AIF_TDM_RX_2?

AIF_TDM_RX_2 is 183 (odd), so both q6tdm_set_tdm_slot() and
sc8280xp_be_hw_params_fixup() select tx_mask via (dai->id & 0x1).
Leaving tx_mask at 0 skips DT channel-count fixup and programs
cfg->slot_mask as 0, so audioreach_audio_if_set_media_format() ignores
the DT slot mask and falls back to the topology module->slot_mask (or
sends 0 if topology has no fallback).

[ ... ]

> @@ -33,6 +152,16 @@ &pm4125_ss_in {
>  	remote-endpoint =3D <&usb_qmpphy_out>;
>  };
> =20
> +&q6apmbedai {
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +	dai@183 {
> +		reg =3D <AIF_TDM_RX_2>;
> +		clocks =3D <&q6prmcc LPASS_CLK_ID_QAIF_IF2_IBIT LPASS_CLK_ATTRIBUTE_CO=
UPLE_NO>;
> +		clock-names =3D "bclk";
> +	};
> +};

[Severity: Low]
Should this node be named dai@b7 rather than dai@183?

AIF_TDM_RX_2 is decimal 183 (0xb7), and devicetree unit addresses are
hexadecimal, so dai@183 triggers a dtc W=3D1 unit_address_vs_reg warning.

[ ... ]

> @@ -109,3 +250,86 @@ &usb_2_hsphy {
> =20
>  	status =3D "okay";
>  };

[ ... ]

> +&swr0 {
> +	status =3D "okay";
> +
> +	pm4125_rx: codec@0,4 {
> +		compatible =3D "sdw20217010c00";
> +		reg =3D <0 4>;
> +		qcom,rx-port-mapping =3D <1 2 3 4 5 >;
> +	};
> +};

[Severity: Medium]
Should qcom,rx-port-mapping be <1 3> instead of <1 2 3 4 5 >?

PM4125 RX has only two SoundWire ports (PM4125_HPH_PORT and
PM4125_COMP_PORT), and pm4125_probe() reads only the first two entries.
Passing 2 as the second entry maps PM4125_COMP_PORT to swr0 master port
2 (which shikra.dtsi configures for CLSH) instead of master port 3
(configured for COMP), breaking SoundWire transport when the headphone
compander is enabled.

[ ... ]

> +&tlmm {

[ ... ]

> +	wsa8855_spkr_sd_n: wsa8855-spkr-sd-n-active-state {
> +		pins =3D "gpio2";
> +		function =3D "gpio";
> +		drive-strength =3D <8>;
> +		input-disable;
> +		output-enable;
> +	};
> +};

[Severity: Low]
Can input-disable be dropped from this TLMM state?

In pinctrl-msm.c, msm_config_reg() maps both PIN_CONFIG_INPUT_ENABLE and
PIN_CONFIG_OUTPUT_ENABLE to g->oe_bit, and msm_config_group_set()
unconditionally clears g->oe_bit for PIN_CONFIG_INPUT_ENABLE.  Combining
input-disable and output-enable momentarily clears g->oe_bit before
re-enabling it, relying only on dt_params[] array order in
pinconf-generic.c to leave output enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-shikra_aud=
io_dts-v5-0-169069ec1cd7@oss.qualcomm.com?part=3D3
