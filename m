Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711538;
	b=IrbAzbWAw6R1IsP0OV+6k87gWlg9hhMq1dgbdtGEUUtBGvd63PolEvAOAqJXXxehRvDD
	 RYDBah/Pv4oJJGIpT5VduW/WR83t8IQwNJpUw1EK6Z1lurVWB+FKUh4sTRMYfoerZ0dsh
	 Z6+cX2Qplq0Co+vV/JgH2So2sDFNGFcZBf2viZ8D6uUvp2jZn2kiwpO4OpxB4WVGu010+
	 r1yuqB3rT/5gRbgv9GdfeQNrQ+GZZ7lfVLMzFR6MtR9CQsqzx/ZI0Wz4LdJibtK3kb6WV
	 ltszO4RLgaUf8apOsbJfoqM3u9i0L+XIbM6r4jX9VW/4r7SVWWPojN0cIC5Uz3+KNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pDzI0+lkK9aDfWhMNalmGHkx5L8qv2xNsdCN7lAYWrY=;
	b=sy+MMLsIqP74kQhgz7sau7gmucBlkZvpzpO1jvGbKnR30V2KiwXAAJHUBU+Ch879ob3a
	 9ilwqeUa0ya56knMHClA43oGzCd4XWoMLLQe/l8uzzff1/Bf45Issh8geSt6v2mCJ7acf
	 nn5IGsZhz70boA8Ck+TuMsJqdFKZ9vJnU3IzYhliUUk7WO96YBYXsKMo4dHI5UojFiLEG
	 dQz+Ot1rNx8n/D/NDOwCYK8D2LOdbI5UEiYGH1CIagdPBM7rB3NhR28x/WqzbGD2TJ6vQ
	 Sn1U1xG5p1TK7cYkX1PWLlbuHwz9Q1qAZGYAIozn542IdPrehaQ6PzTY2wkr+jTqTcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ14aopK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F344606A31F;
	Thu, 31 Dec 2026 10:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ14aopK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E920A1F000DA;
	Thu, 31 Dec 2026 10:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711538;
	bh=pDzI0+lkK9aDfWhMNalmGHkx5L8qv2xNsdCN7lAYWrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gQ14aopK4M773s4oDDobNUN9J7rQ5Z7eDkQGPGmRT9QLMzmYQZ0j77jlYNz/ZPnSd
	 h76s0sViP+z+SN08NXcw624z7lowjBfbMEGWZ03KmtLNdjEeTw3bLtXs+3UeZBu7fA
	 Ust3ncMe8eEp55Y5jFBIMCDhXImf5x+8a/+pDjdhVp8ANWefRjy66n1dLN8XoZb1gH
	 mgsXHYPJjfgQ8ay/yk7kJmUN+7ivHCwkrKXRieRGHZt4uOAcd5oL0SbEV9b9CekoVN
	 kUvWRG+UG5yc07kHQuii+JoI7eqJQy/aWF51Nk9rABCqexY8PI69H8O038RFYegUM9
	 U5DlFFnV6G5ug==
Message-ID: <sashiko-outbox-293850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] arm64: dts: qcom: kaanapali: Add ADC support for
 Kaanapali boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-gen4_adc_dt-v1-5-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
 <20261231-gen4_adc_dt-v1-5-0e0a9903e8cd@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 10:05:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: temp-alarm io-channels cause permanent
  -EPROBE_DEFER
- [Low] arm64: dts: qcom: duplicate 372 ADC/thermal lines across MTP and
  QRD dts
- [Low] arm64: dts: qcom: kaanapali: missing high-Z pinctrl for pmih0108
  wls_therm
--

commit 14b96e7cfa01f70e60a15f7b7c74834f1be2782e
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

arm64: dts: qcom: kaanapali: Add ADC support for Kaanapali boards

This commit adds PMK8850 ADC channel definitions, thermistor thermal zones,
a PMIC GPIO pinctrl state, and temp-alarm io-channels properties to the
Kaanapali MTP and QRD board devicetrees.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts b/arch/arm64/boot=
/dts/qcom/kaanapali-mtp.dts
> index c70cd39bcb75d..ce68f314db9f2 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts

[ ... ]

> @@ -1059,6 +1215,11 @@ led@3 {
>  	};
>  };
> =20
> +&pmh0101_temp_alarm {
> +	io-channels =3D <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 1)>;
> +	io-channel-names =3D "thermal";
> +};
> +

[Severity: High]
Does adding io-channels to the six PMIC temp-alarm nodes cause all of them
to defer probe indefinitely on both Kaanapali MTP and QRD?

In arch/arm64/boot/dts/qcom/pmk8850.dtsi, pmk8850_vadc uses
compatible =3D "qcom,spmi-adc5-gen4", which has no matching driver in the
tree (drivers/iio/adc/qcom-spmi-adc5-gen3.c only matches
"qcom,spmi-adc5-gen3").  Before this patch, qpnp_tm_probe() in
drivers/thermal/qcom/qcom-spmi-temp-alarm.c received -ENODEV from
devm_iio_channel_get() and fell back to stage-only monitoring.

With io-channels present, __fwnode_iio_channel_get() in
drivers/iio/inkern.c finds no IIO device bound to pmk8850_vadc and
unconditionally returns -EPROBE_DEFER, which qpnp_tm_probe() propagates.
This regression prevents all six PMIC temp-alarm devices from probing,
leaving their over-temperature IRQs and thermal zones unregistered.

[ ... ]

> @@ -1107,6 +1273,212 @@ sde_disp0_rst_1p8_active: sde-disp0-rst-1p8-activ=
e-state {
>  	};
>  };

[ ... ]

> +&pmk8850_vadc {
> +	pinctrl-0 =3D <&pa_2_therm_gpio3>;
> +	pinctrl-names =3D "default";

[ ... ]

> +	channel@274d {
> +		reg =3D <ADC5_GEN4_AMUX4_GPIO_100K_PU(1, 7)>;
> +		label =3D "pmih0108_wls_therm";
> +		qcom,ratiometric;
> +		qcom,hw-settle-time =3D <200>;
> +		qcom,adc-tm;
> +	};

[Severity: Low]
Should pmk8850_vadc also reference a bias-high-impedance pinctrl state on
pmih0108_e1_gpios for channel@274d (pmih0108_wls_therm) on both Kaanapali
MTP and QRD?

pmk8850_vadc configures pa_2_therm_gpio3 with bias-high-impedance on
pmh0101_gpios for channel@149, but omits an equivalent pinctrl state for
the GPIO-muxed ADC5_GEN4_AMUX4_GPIO_100K_PU(1, 7) channel on
pmih0108_e1_gpios.  In drivers/pinctrl/qcom/pinctrl-spmi-gpio.c,
pmic_gpio_config_set() clears PMIC_GPIO_REG_EN_CTL only when
PIN_CONFIG_BIAS_HIGH_IMPEDANCE is applied, so omitting it leaves the pad
unclaimed and in whatever state firmware or reset left it in, which can
load the 100K thermistor divider and skew wls-thermal readings if the
digital pad is enabled.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-qrd.dts b/arch/arm64/boot=
/dts/qcom/kaanapali-qrd.dts
> index f6b02223f4dfb..46f51a60a1c64 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali-qrd.dts
> +++ b/arch/arm64/boot/dts/qcom/kaanapali-qrd.dts

[ ... ]

> @@ -81,6 +83,152 @@ key-volume-up {
>  		};
>  	};
> =20
> +	thermal-zones {
> +		xo-thermal {
> +			thermal-sensors =3D <&pmk8850_vadc ADC5_GEN4_AMUX1_THM_100K_PU(0, 0)>;

[Severity: Low]
Could the shared ADC channels, thermal zones, pinctrl state, and temp-alarm
overrides be factored into a common dtsi included by both kaanapali-mtp.dts
and kaanapali-qrd.dts?

Both boards already include the same eight PMIC dtsi files, and all 372
lines added to kaanapali-qrd.dts are duplicated verbatim from
kaanapali-mtp.dts, which makes future channel or thermal trip updates easy
to let drift between the two boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-gen4_adc_d=
t-v1-0-0e0a9903e8cd@oss.qualcomm.com?part=3D5
