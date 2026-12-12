Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074687;
	b=Kidj99+67XfUDGlQgSCjBb2MS/ae/QXugFqK8MtAJaB7vshRPEUC2erkFL7NC/zl2Q7+
	 73TKSJIXVhO7v073JUtFSlxpsklTzYiuaOlVcsjEse2GgzrsM3MDJH6jKxh6Y9noPm00U
	 nR5ozlmfeZhXdD154kWO7mcKjSrdYX8DJE9ift/Ff1/S6FfBUyzt0K3Dk4qX2wJrPjZNh
	 zLLPx3oypjWL1SIXK141ZGdpKCPZYiY9lpLq7ckLQulwp/yKqkqUgy2E2g1lo76lvLwkD
	 55+GMZipYWP/UZD0OcbrUreZA+NPAtGDlaAFZX3ukm4kD5ZZH3Y2f30hR8wRKIxqNpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jg3WQfTKzWVOdq9IdtxtTWax4v8qTKSlm+hv5Pw+9Vg=;
	b=DLH4tlXfpPiBzEmnVngvXLsqtUVPuklfEYbaODRf1msGxJ2kQULHpmHtlAjOUV16U+77
	 +z3LUwEqOZntlsFX9O5nehfPhGAQlJzQVZ3s4EtC87wZBerqKBrc4N69oeYD55s89/oiz
	 FtHIKRNqUarioU+mNNfVnOAR4g+Gr4zdBhuEaWH4T2i7q96TQbTE3P+wdc+nZxNfq4FMG
	 z496Z1CunaY6cy94c7mlXkh1kSfSgRoSN9RF2Xy7Jpj2jRIGUtw8TOVEc2oa0p1psrXT7
	 hslIkmaAUO7s4zoWyUitvhFCsq90qVkMM7xWgSTijdFhkR4q3roExzRf7MQF6ocgwpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnPR9yix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15551606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnPR9yix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CB41F00936;
	Sat, 12 Dec 2026 11:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797074686;
	bh=jg3WQfTKzWVOdq9IdtxtTWax4v8qTKSlm+hv5Pw+9Vg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZnPR9yixbhgs39TLSbjwI8p7rynUbZI36bbxOaWm3joQA2KkPwHLshDbjDj9VjXKN
	 ma9PKP/mv/hlupLcMB13nyz0VupXook+piVNi9GURkGzNmb/99yuB1lvnaV4Uw1nHv
	 Asl5zbBejj+Pjv9NVTzr56tKLjniiglNg463XIcPoF58s8CBlP2vn3zEKmTOcNdnXj
	 fPHewbvmueou6NuL6Vk2f6WjNe7yMhTMk/9U44d7MaQynuJLF3KWTtzAk8Vl2s+6+L
	 S6QPMHY/DH7jy7JSsqJ5D8CDUipeVbJo/ReyMEbrc77aAoDUH1UYA12RGYLnrqQoFz
	 z0728KP22KrcA==
Message-ID: <sashiko-outbox-265476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/5] arm64: dts: qcom: shikra-iqs-evk: Enable sound
 card support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-shikra_audio_dts-v5-4-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
 <20261212-shikra_audio_dts-v5-4-169069ec1cd7@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 11:24:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: wrong IRQ_TYPE_LEVEL_HIGH polarity for
  max98091 interrupt
- [Low] arm64: dts: qcom: decimal unit addresses and duplicate
  q6apmbedai blocks
- [Low] arm64: dts: qcom: missing vdd-micb-supply on vamacro with static
  gpio71 eLDO
--

commit 21b6d33170b2b1c14838f33d670946c508b9c3be
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

arm64: dts: qcom: shikra-iqs-evk: Enable sound card support

This commit enables audio support on the Shikra IQS EVK by adding the sound
card node, the MAX98091 codec on I2C3, the q6apm backend DAIs, VA macro
DMIC routing, and the required TLMM pinctrl states.

> diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts b/arch/arm64/boo=
t/dts/qcom/shikra-iqs-evk.dts
> index 5df30ad8211f8..a993ff7687fb4 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
> @@ -23,6 +23,124 @@ aliases {

[ ... ]

> +&i2c3 {
> +	status =3D "okay";
> +
> +	max98091: audio-codec@10 {
> +		compatible =3D "maxim,max98091";
> +		reg =3D <0x10>;
> +
> +		pinctrl-0 =3D <&max98091_default>;
> +		pinctrl-names =3D "default";
> +
> +		interrupts-extended =3D <&tlmm 28 IRQ_TYPE_LEVEL_HIGH>;
> +		clocks =3D <&q6prmcc LPASS_CLK_ID_MCLK_2 LPASS_CLK_ATTRIBUTE_COUPLE_NO=
>;
> +		clock-names =3D "mclk";
> +		assigned-clocks =3D <&q6prmcc LPASS_CLK_ID_MCLK_2 LPASS_CLK_ATTRIBUTE_=
COUPLE_NO>;
> +		assigned-clock-rates =3D <12288000>;
> +		#sound-dai-cells =3D <0>;
> +	};
> +};

[Severity: Medium]
Should this interrupt use IRQ_TYPE_EDGE_FALLING instead of
IRQ_TYPE_LEVEL_HIGH?

max98091_default pulls gpio28 high at idle for the codec's active-low
open-drain IRQ, and max98090_i2c_probe() requests it with
IRQF_TRIGGER_FALLING | IRQF_ONESHOT.

Because the initial probe overwrites the stored trigger type to
IRQ_TYPE_EDGE_FALLING, a subsequent unbind/rebind or module reload hits a
type mismatch in irq_create_fwspec_mapping() and fails to re-probe.

> +
> +&q6apmbedai {
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +
> +	dai@153 {
> +		reg =3D <AIF_MI2S_RX_0>;
> +		clocks =3D <&q6prmcc LPASS_CLK_ID_QAIF_IF0_IBIT LPASS_CLK_ATTRIBUTE_CO=
UPLE_NO>;
> +		clock-names =3D "bclk";
> +	};
> +};
> +
> +&q6apmbedai {
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +
> +	dai@154 {
> +		reg =3D <AIF_MI2S_TX_0>;
> +		clocks =3D <&q6prmcc LPASS_CLK_ID_QAIF_IF0_IBIT LPASS_CLK_ATTRIBUTE_CO=
UPLE_NO>;
> +		clock-names =3D "bclk";
> +	};
>  };

[Severity: Low]
Should these child nodes be named dai@99 and dai@9a instead of dai@153 and
dai@154?  AIF_MI2S_RX_0 (153) and AIF_MI2S_TX_0 (154) are decimal values,
whereas Devicetree unit addresses are hexadecimal.

Also, both nodes can live in a single &q6apmbedai block instead of
repeating &q6apmbedai with duplicate #address-cells and #size-cells
properties.

[ ... ]

> @@ -89,3 +207,48 @@ &usb_2_hsphy {
> =20
>  	status =3D "okay";
>  };
> +
> +&tlmm {
> +	dmic_eldo_en_default: dmic-eldo-default-active-state {
> +		pins =3D "gpio71";
> +		function =3D "gpio";
> +		drive-strength =3D <8>;
> +		bias-disable;
> +		output-high;
> +	};

[ ... ]

> +};
> +
> +&vamacro {
> +	clocks =3D <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUP=
LE_NO>,
> +		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO=
>;
> +	clock-names =3D "mclk",
> +		      "npl";
> +
> +	pinctrl-0 =3D <&dmic01_default>, <&dmic23_default>, <&dmic_eldo_en_defa=
ult>;
> +	pinctrl-names =3D "default";
> +
> +	qcom,dmic-sample-rate =3D <4800000>;
> +
> +	status =3D "okay";
> +};

[Severity: Low]
Can gpio71 be modeled as a regulator-fixed node wired to vdd-micb-supply on
&vamacro instead of being held output-high via pinctrl?

The sound node routes VA DMIC0..3 to vdd-micb, which lpass-va-macro
requests via devm_regulator_get(dev, "vdd-micb").  Without vdd-micb-supply,
the regulator core warns and falls back to a dummy regulator on every boot,
while the external DMIC LDO stays powered on during idle and suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-shikra_aud=
io_dts-v5-0-169069ec1cd7@oss.qualcomm.com?part=3D4
