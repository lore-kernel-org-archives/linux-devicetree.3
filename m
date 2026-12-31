Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711257;
	b=RXKMqOXq253KYMMxpZN7unHlLAlQyz+O8Ng8oNkTYLyRrIF2uNW7cFTEn7RMiHsdomeN
	 nEu6rNBvkw1un3wWtgqrBLEwguapjZPlWqGbGzpqvrHwSM+ayrZV7iXWh0ERG1PLKHR7m
	 H0rv4d8KDeFgp+BXLjCKyANtG8JP00sNwKPBEgx4f8wqNI6AzSAVCsW2j1nxkefonDpIJ
	 Aeup3t0I+brVUDrXUtbsqtZg6IHxRRDNyyiNSZ5lBJekd9M1dcTjhff2wUszLYF2ju6Wl
	 nkPtj62048R4RY14hLoVKV5a9gXpDU0B//pNjX6fTulQdkaaB2hqStb1zuI7qBm1JpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711257;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BRgrkFe5iCgR6HWKRpfxDZvOEDN8itiOJVz2rpj3ivk=;
	b=W1+3/tfk7ShhuFv7aUn/eKRn+ORPnsvlilbU3FYxTAwQ3IyGGtNfw3eA7IM8z8SEpECj
	 ACDUIa6Ph76sFNbbH9K33oJ9G4WUvI5hymN6kCLbYMRx5YGSBULhEKEkpLMVpk1isyRj+
	 I81MyIkC53VYhtVsFydxgidTo6PHMhrD1xLzqsell8pStkkJljWh6YrjJ8rPcGPv+VnUZ
	 7NCD6MCGaEkW8sQCPj8aQ7Ru64VYEYvhN4etVE++jr/DOm1GatkbZO44IY8LBpPYUCQLg
	 XsvxU84piyR7pUxSvxun/pBRJNzdvc+HUHlvK5YdfEQnikzcB9HLvw74oNAaZ69vKRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHFxzGyf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F405C606A31F;
	Thu, 31 Dec 2026 10:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHFxzGyf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65FEB1F000DA;
	Thu, 31 Dec 2026 10:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711256;
	bh=BRgrkFe5iCgR6HWKRpfxDZvOEDN8itiOJVz2rpj3ivk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BHFxzGyfP0o8ilQruXgbLFRXu/6qd0IpclJKUnGxq73FJBuT2BeNComMiU4jxsQpk
	 asceKOnuW0MkBIvUmFG8UJQDFFNixGO5Bbjk+vdaGyd0nJj5t6e1SQNquGzVl+QW5Y
	 pgI12aZM2HWqvRZIN7QavqbxHcTW7sL97exnzPQOVn8XTIPYJtdItJ8PALgS4sIUXY
	 EoGLtypxJO7MFkYVzDTVYTYcrYnKVeQMkyVx019FWgQClMIylppFmOwf7D8mOZd42N
	 HK8I63dWRZjOyXV6+efvCZDkP+xuEl0M987IYcandwzVI56eAJCIMUJ1pKxPrzjEYT
	 9Bk+o7IG3iTBg==
Message-ID: <sashiko-outbox-293839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] arm64: dts: qcom: sm8750: Add ADC support for
 SM8750 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-gen4_adc_dt-v1-3-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
 <20261231-gen4_adc_dt-v1-3-0e0a9903e8cd@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 10:00:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: undocumented and unimplemented
  qcom,adc5-gen4 property
- [Low] arm64: dts: qcom: SID 5 ADC labels pm8550vs_f_* mismatch
  pm8550ve_f node
- [Low] arm64: dts: qcom: board-specific AMUX thermistors in shared
  sm8750-pmics.dtsi
--

commit 85764fc576787de93bd264063a29bdf2572ca6e3
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

arm64: dts: qcom: sm8750: Add ADC support for SM8750 boards

This commit adds ADC channel nodes under pmk8550_vadc for the PMICs on
SM8750 platforms, defines thermal zones for the thermistor channels, and
wires the die temperature ADC channels to the PMIC temp-alarm nodes.

> diff --git a/arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi b/arch/arm64/boot=
/dts/qcom/sm8750-pmics.dtsi
> index 6eb8d78937c3f..a2af84a796e52 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi

[ ... ]

> @@ -87,6 +216,223 @@ trip1 {
>  	};
>  };
> =20
> +&pmk8550_vadc {

[ ... ]

> +	channel@144 {
> +		reg =3D <ADC5_GEN3_AMUX1_THM_100K_PU(1)>;
> +		label =3D "pm8550_skin_therm";
> +		qcom,ratiometric;
> +		qcom,hw-settle-time =3D <200>;
> +		qcom,pre-scaling =3D <1 1>;
> +		qcom,adc-tm;
> +	};

[Severity: Low]
Should these board-specific AMUX thermistor channels (channel@144 through
channel@148 and channel@747) and their thermal zones live in board .dts
files rather than the shared sm8750-pmics.dtsi?

qcom,spmi-vadc-common.yaml notes that thermistor wiring and schematic labels
on generic AMUX pins vary across boards.  Placing them and their qcom,adc-tm
flags here forces other SM8750 boards with different layouts to inherit
wrong labels and consume 7 of the 15 ADC TM slots unless overridden.

[ ... ]

> +	channel@700 {
> +		reg =3D <ADC5_GEN4_OFFSET_REF(0, 7)>;
> +		label =3D "pmih0108_offset_ref";
> +		qcom,pre-scaling =3D <1 1>;
> +		qcom,adc5-gen4;
> +	};
> +
> +	channel@701 {
> +		reg =3D <ADC5_GEN4_1P25VREF(0, 7)>;
> +		label =3D "pmih0108_vref_1p25";
> +		qcom,pre-scaling =3D <1 1>;
> +		qcom,adc5-gen4;
> +	};
> +
> +	channel@747 {
> +		reg =3D <ADC5_GEN4_AMUX4_THM_100K_PU(0, 7)>;
> +		label =3D "pmih0108_usb_therm";
> +		qcom,ratiometric;
> +		qcom,hw-settle-time =3D <200>;
> +		qcom,pre-scaling =3D <1 1>;
> +		qcom,adc-tm;
> +		qcom,adc5-gen4;
> +	};
> +
> +	channel@703 {
> +		reg =3D <ADC5_GEN4_DIE_TEMP(0, 7)>;
> +		label =3D "pmih0108_die_temp";
> +		qcom,pre-scaling =3D <1 1>;
> +		qcom,adc5-gen4;
> +	};

[Severity: Medium]
Is qcom,adc5-gen4 supported by the DT binding or the ADC5 Gen3 driver?

pmk8550_vadc uses compatible =3D "qcom,spmi-adc5-gen3", whose schema
qcom,spmi-adc5-gen3.yaml sets unevaluatedProperties: false on channel nodes
without defining qcom,adc5-gen4, causing dtbs_check to fail on all four
PMIH0108 channels.

In drivers/iio/adc/qcom-spmi-adc5-gen3.c, adc5_gen3_get_fw_channel_data()
never reads qcom,adc5-gen4, so the driver silently converts these PMIH0108
Gen4 channels using Gen3 parameters instead of the Gen4 handling described
in the commit message.

> +	channel@500 {
> +		reg =3D <ADC5_GEN3_REF_GND(5)>;
> +		label =3D "pm8550vs_f_offset_ref";
> +		qcom,pre-scaling =3D <1 1>;
> +	};
> +
> +	channel@501 {
> +		reg =3D <ADC5_GEN3_1P25VREF(5)>;
> +		label =3D "pm8550vs_f_vref_1p25";
> +		qcom,pre-scaling =3D <1 1>;
> +	};
> +
> +	channel@503 {
> +		reg =3D <ADC5_GEN3_DIE_TEMP(5)>;
> +		label =3D "pm8550vs_f_die_temp";
> +		qcom,pre-scaling =3D <1 1>;
> +	};

[Severity: Low]
Should these SID 5 channel labels use pm8550ve_f_* instead of pm8550vs_f_*?

Later in this file SID 5 is defined as pm8550ve_f (qcom,pm8550ve) with
thermal zone pm8550ve-f-thermal, and both sm8750-mtp.dts and sm8750-qrd.dts
declare qcom,pmic-id =3D "f" as qcom,pm8550ve-rpmh-regulators.

Because adc5_gen3_read_label() exposes these labels directly in IIO sysfs,
either the labels should be pm8550ve_f_* or the SID 5 PMIC and regulator
nodes should be reconciled if SID 5 is actually a PM8550VS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-gen4_adc_d=
t-v1-0-0e0a9903e8cd@oss.qualcomm.com?part=3D3
