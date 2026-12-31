Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711272;
	b=oQiSC+jIkQL+YDGQrJlX0ZSlRiRpBOukvZD0nhWg6kaS+SFPF1pme10a9SUnOGBo3RqZ
	 KvQqKiCPWtJ2yQ9b3ljgCku28a/SSFxeNSloSVUP5rizR/39e8zrV9bEC09YuOqTK81rf
	 TEqTjiUX6xnz7hYzTHbuTdqSYpsH4NhYb/yOkJWH0EuWL3FiYeRo57c5WQzrf8xUMMU5r
	 wc/gsD0bcWziWgKUVz0EMHJ3RHoHyiNgfqmuSd6X72keneGs76W6ILaoKHZQj8vyw5PIS
	 13X89DpaYiHbIUG98/GkOXhmg+3c8qccN4ktaFtmuuFBZr03cYCZfKI9fCON8cZJF+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D5enPQj5wAwW5KIp182hNpFhV6SEIzHziZcXJ83xqDA=;
	b=oqan2g2ZoXgUCFs1RzGfzbXKqLib5HPdDZEOJ83t+M4NCdQGpRwjpAnA2H/pcOfTcQOk
	 LZAtkDcBeMGxf6rHsW3D6SH/iyTntFdUGv8Hdf6t5dU4cIOuBaKwCEuHP2OywZexULyk7
	 kHbdBg7ycpbhy1NJF3Lrb2ig/rKcQ59xOO5mqWJGyzCKnmKGNnGGSBYljJqjUlCZglVDj
	 ROQd4wgb/AZOZSI2jH8SMtX0ORBEmnBcFpWoTV7GycvHUjTMeJnU5/kwbdP245EJgxDSa
	 3+serqY8HBxoM+RhJ2VHYAXtaN2FBsfduVeOemo22C6TYhudGb4sy7na6/h3SMULfzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LK/mT5RC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766D2606A31F;
	Thu, 31 Dec 2026 10:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LK/mT5RC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F001F000DA;
	Thu, 31 Dec 2026 10:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711272;
	bh=D5enPQj5wAwW5KIp182hNpFhV6SEIzHziZcXJ83xqDA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LK/mT5RCD6yxGyfXuOfRwn8iOSb+aprMaUC/5bCwLZ4WW+kZxKN0zS+Pzpy0EvlA7
	 ODyhpPiFDO04W2sWnHo9A/VJEV0sdlvUUESQidA8xRZM1BbxD1PpCKStDIONkhMYT5
	 G96l5wwT/a4epAa8kK6Pdgjcmaz1gDY/oPbacxDPppUlq6BGAVzqsgMhD9PUV2eEww
	 9h/cE3i+XPT1uiKuKrcKr75SZ3deTw98van7SmAyusLTfbhLzuXDr8gzHM6YRmUcma
	 /oYa5PYMJ15NRoKARAIlopWEjc8VRcMHOcsJLRDnUHQI95eZiJz5Hso7R6jmG/RszV
	 hd8GlgGxFuqmg==
Message-ID: <sashiko-outbox-293840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] arm64: dts: qcom: glymur: Add ADC support for
 Glymur boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
 <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 10:01:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: glymur-crd: pmh0110_h_e0 ADC channels
  exposed on SiP board
- [Medium] arm64: dts: qcom: glymur: temp-alarm io-channels defer probe
  without gen4 ADC
- [Low] arm64: dts: qcom: glymur: PMIC ADC nodes duplicated in CRD files
  not PMIC dtsi
--

commit 1dccdfc8c20bf5d8d94cf633e637de3818f2e92c
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

arm64: dts: qcom: glymur: Add ADC support for Glymur boards

This commit adds PMK8850 VADC channels for the board PMICs, an xo-thermal
zone, and temp_alarm io-channels bindings across the Glymur, Kalambo, and
Mahua CRD devicetrees.

> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dts b/arch/arm64/boot/dt=
s/qcom/glymur-crd.dts
> index 439838e8a27ef..78bff09ab7346 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dts
> @@ -12,3 +12,35 @@ / {
>  	model =3D "Qualcomm Technologies, Inc. Glymur CRD";
>  	compatible =3D "qcom,glymur-crd", "qcom,glymur";
>  };
> +
> +&pmcx0102_d_e0_temp_alarm {
> +	io-channels =3D <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
> +	io-channel-names =3D "thermal";
> +};
> +
> +&pmk8850_vadc {
> +	channel@300 {
> +		reg =3D <ADC5_GEN4_OFFSET_REF(0, 3)>;
> +		label =3D "pmcx0102_d_e0_offset_ref";
> +	};
> +
> +	channel@301 {
> +		reg =3D <ADC5_GEN4_1P25VREF(0, 3)>;
> +		label =3D "pmcx0102_d_e0_vref_1p25";
> +	};
> +
> +	channel@303 {
> +		reg =3D <ADC5_GEN4_DIE_TEMP(0, 3)>;
> +		label =3D "pmcx0102_d_e0_die_temp";
> +	};
> +
> +	channel@38e {
> +		reg =3D <ADC5_GEN4_VPH_PWR(0, 3)>;
> +		label =3D "pmcx0102_d_e0_vph_pwr";
> +	};
> +};
> +
> +&pmh0110_h_e0_temp_alarm {
> +	io-channels =3D <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
> +	io-channel-names =3D "thermal";
> +};

[Severity: Low]
Should these PMIC-internal VADC channels and temp_alarm io-channels live in
the shared power-grid DTSI layer (glymur-cob.dtsi, glymur-sip.dtsi,
mahua.dtsi) instead of the CRD board files?

That layer already owns the PMIC topology and deletes absent PMICs.  Keeping
these definitions in glymur-crd.dtsi and the individual *-crd.dts files
duplicates the pmcx0102_d_e0 block in glymur-sip-crd.dts and
pmh0110_h_e0_temp_alarm across kalambo-crd.dts and mahua-crd.dts, while
leaving non-CRD boards such as glymur-qcb, mahua-qcb, and the OEM laptops
without PMIC ADC support.

> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/d=
ts/qcom/glymur-crd.dtsi
> index 5960980a67dc2..bf9a35ed97d8e 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi

[ ... ]

> @@ -688,6 +708,21 @@ &pcie6_port0 {
>  	wake-gpios =3D <&tlmm 151 GPIO_ACTIVE_LOW>;
>  };
> =20
> +&pmcx0102_c_e0_temp_alarm {
> +	io-channels =3D <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 2)>;
> +	io-channel-names =3D "thermal";
> +};

[Severity: Medium]
Does adding io-channels to the PMIC temp_alarm nodes break their probe when
no driver matches qcom,spmi-adc5-gen4?

pmk8850_vadc uses compatible =3D "qcom,spmi-adc5-gen4", which has no matchi=
ng
driver in the tree.  When qpnp_tm_probe() calls devm_iio_channel_get() for
"thermal", __fwnode_iio_channel_get() finds no bound device on iio_bus_type
and returns -EPROBE_DEFER.

qpnp_tm_probe() propagates -EPROBE_DEFER before registering the thermal zone
or requesting the over-temperature alarm IRQ, so all PMIC temp_alarm devices
on these four CRD boards regress from working stage-based monitoring to
permanently deferred probe.

[ ... ]

> +&pmk8850_vadc {

[ ... ]

> +	channel@700 {
> +		reg =3D <ADC5_GEN4_OFFSET_REF(0, 7)>;
> +		label =3D "pmh0110_h_e0_offset_ref";
> +	};
> +
> +	channel@701 {
> +		reg =3D <ADC5_GEN4_1P25VREF(0, 7)>;
> +		label =3D "pmh0110_h_e0_vref_1p25";
> +	};
> +
> +	channel@703 {
> +		reg =3D <ADC5_GEN4_DIE_TEMP(0, 7)>;
> +		label =3D "pmh0110_h_e0_die_temp";
> +	};
> +
> +	channel@78e {
> +		reg =3D <ADC5_GEN4_VPH_PWR(0, 7)>;
> +		label =3D "pmh0110_h_e0_vph_pwr";
> +	};

[Severity: Medium]
Does placing channel@700 through channel@78e in glymur-crd.dtsi expose four
pmh0110_h_e0 ADC channels on glymur-sip-crd?

glymur-sip-crd.dts includes glymur-sip.dtsi, which deletes &pmh0110_h_e0
because that PMIC is not populated on SiP designs, and then includes
glymur-crd.dtsi without deleting these channels.  Unlike
pmh0110_h_e0_temp_alarm, which is only added in the CoB board files, these
VADC channels remain in glymur-sip-crd.dtb and cause IIO reads to attempt
conversions against a non-existent PMIC.

Moving these four channel nodes into the CoB board files (or deleting them =
in
glymur-sip-crd.dts) would keep them aligned with pmh0110_h_e0_temp_alarm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-gen4_adc_d=
t-v1-0-0e0a9903e8cd@oss.qualcomm.com?part=3D4
