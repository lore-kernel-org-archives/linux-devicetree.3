Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626892;
	b=MCQP7fP483qSCqjm3ntE81GVWUoYRRXZZlMMgim41JHbMgRCu42EwcoGPzyFuqlCC6u3
	 wqlCJb5VXvBdAikgRJTSpQlbgFVSqHHrWhZapkWK/IyZtKz6q6jW1qPIw77PGiXdXWZWn
	 TmTTBDXA9ssUR8zmmpqfP321CFEuZDb5YJWU5kiEVsGIUgWl1Kg0SQPlnhjW0NBAa8XOt
	 +okoFtei7B+E4s+613tRezJquUsiu1v2DLr7XOxQbwUWgfPD2Me2MnB9k50U+PHS4lRsN
	 k7YPA0mjBWYuaqqAdgetILhEd4G87IvTMsbcROGSbjuYD2THVqNIIB/I2i8KuNksCtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626892;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hQAd1TzqRRyJldoxZO04tyon5H37pv5B6TpMET5W1aY=;
	b=IgKVphgJebkqjiPxYPNXUJkYj1pzQYw/xoNGUqCckDBjVdW3hrI4NNgHTkmn2sWYUZBR
	 EdJir4QuZmeYxY+QevCecZRcrs954h+yCzxpey5/7yrq94BRkOXxFaywyfm3C9YXTg+cd
	 ljD2RvKIsB2oEmv7ZMOjVD7lgvNiO8skH0Tv1/eRW6wOtUwYw2GqR5EEmF4pKgV5hIEyI
	 kwoNvFU1+/T7Is+UrCMggFrUSaVqT75ALB7XnWaITzPShiK6O/JgfBFCWbKBnru2r43/t
	 +rOzorlIY8TqEi3r/I4bw3risr9d4KWol0oMUrI6qi7wxY3rI6lySon75Be63zJf2bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrghcnBu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B587606A335;
	Wed, 30 Dec 2026 10:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrghcnBu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4B011F000D9;
	Wed, 30 Dec 2026 10:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626892;
	bh=hQAd1TzqRRyJldoxZO04tyon5H37pv5B6TpMET5W1aY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XrghcnBuAOIMHdwC8UJaUCJd6a3P4FpFcrsbNIpiNJRUfobV3A+yi+HZgbFoZ5M19
	 3qgtGq7/Oy4YWwKjCBVRbtdHDZpqpxZYGc/pn+bXy+iykBbqPjtGhOKxZnn1mjFLDg
	 UXoFI/jqtsI136nZYQtvOltkoaZsRyzzT2psiCbOqQNDptyKT/D+P0v4OwMyuf/DYc
	 KBstrJb2AHFY+Zrqe5kyCJV/ToL7FKQPLNnBCKE6iV8djGFTK8xr9bnuIqZJeu1NO2
	 qXycEzBC6zg7bxHOizzW9856xT78Xr0lNvkX9qxHvJYN/N5BM19Fh5BVA1A2P4RFCo
	 A/z5CALzeUIaA==
Message-ID: <sashiko-outbox-292701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] arm64: dts: qcom: add the Radxa rCore-Q8280 module
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-b4-ps786-dts-v1-3-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
 <20261230-b4-ps786-dts-v1-3-75d7b44a4204@radxa.com>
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
Date: Wed, 30 Dec 2026 10:34:51 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: pmc8280c-thermal overwrites critical trip1,
  breaks cooling
- [Medium] arm64: dts: qcom: pmk8280_rtc omits status okay, leaving PMIC
  RTC disabled
- [Medium] arm64: dts: qcom: iris omits status okay, leaving video codec
  disabled
- [Low] arm64: dts: qcom: gpio-leds non-generic name and deprecated
  label
--

commit ead68c5f6329f4620f42beb08fec07984cd54a22
Author: Songjun Li <lisongjun@radxa.com>

arm64: dts: qcom: add the Radxa rCore-Q8280 module

This commit adds the base devicetree include for the Radxa rCore-Q8280
SC8280XP system-on-module, describing its on-module PMIC regulators,
thermistors, debug UART, EEPROM, GPU, and remote processors.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi b/a=
rch/arm64/boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi
> new file mode 100644
> index 0000000000000..04d1e14f70c31
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi

[ ... ]

> +	gpio-leds {
> +		compatible =3D "gpio-leds";
> +		pinctrl-0 =3D <&user_led>;
> +		pinctrl-names =3D "default";
> +
> +		user-led {
> +			label =3D "som::blue:status";
> +			color =3D <LED_COLOR_ID_BLUE>;
> +			function =3D LED_FUNCTION_STATUS;
> +			gpios =3D <&tlmm 4 GPIO_ACTIVE_HIGH>;
> +			linux,default-trigger =3D "heartbeat";
> +		};
> +	};

[Severity: Low]
Should this node use the generic name leds instead of gpio-leds, and drop t=
he
deprecated label property?

In led_parse_fwnode_props(), the presence of label causes an early return so
color and function are ignored, registering the LED with the malformed
"som::blue:status" name.

[ ... ]

> +		pmc8280c-thermal {
> +			cooling-maps {
> +				map0 {
> +					trip =3D <&pmc8280c_alert1>;
> +					/* Throttle X1C cores to 2496MHz at 105C */
> +					cooling-device =3D <&cpu4 5 5>,
> +							 <&cpu5 5 5>,
> +							 <&cpu6 5 5>,
> +							 <&cpu7 5 5>;
> +				};
> +			};
> +
> +			trips {
> +				pmc8280c_alert0: trip0 {
> +					temperature =3D <95000>;
> +					hysteresis =3D <0>;
> +					type =3D "passive";
> +				};
> +
> +				pmc8280c_alert1: trip1 {
> +					temperature =3D <105000>;
> +					hysteresis =3D <0>;
> +					type =3D "passive";
> +				};
> +			};
> +		};

[Severity: High]
Does reusing the node name trip1 overwrite the 115C shutdown trip from
sc8280xp-pmics.dtsi and leave the 105C throttling map unreachable?

DTC merges child nodes by name, so trip1 replaces the inherited 115000 mC
shutdown trip.  qpnp_tm_configure_trip_temp() then passes THERMAL_TEMP_INVA=
LID
on the failed thermal_zone_get_crit_temp() lookup, leaving abrupt hardware
Stage 2 power-off active at 110C (or 105C on GEN2 rev2).

Because pmc8280c_temp_alarm has no io-channels ADC binding,
qpnp_tm_update_temp_no_adc() only reports discrete steps (92C at Stage 1 un=
der
THRESH_MIN, or 97C even with a 115C shutdown trip).  Reported temperature
never reaches 105C before Stage 2 cuts power, so map0 never throttles cpu4-=
7.

Keeping the 115C shutdown trip under its own node name and matching the
passive trip to what the sensor reports (or wiring its die-temp ADC channel)
would avoid this.

[ ... ]

> +&iris {
> +	firmware-name =3D "qcom/vpu/vpu20_p4_gen2_s6.mbn";
> +	memory-region =3D <&pil_video_mem>;
> +};

[Severity: Medium]
Is status =3D "okay" missing on &iris?

sc8280xp.dtsi marks iris disabled by default, so without enabling it here t=
he
video codec never probes while the 7 MiB no-map pil_video_mem carveout rema=
ins
unused.

[ ... ]

> +&pmk8280_rtc {
> +	qcom,uefi-rtc-info;
> +};

[Severity: Medium]
Should &pmk8280_rtc also set status =3D "okay"?

sc8280xp-pmics.dtsi marks pmk8280_rtc disabled by default, so without enabl=
ing
it here the qcom,uefi-rtc-info property has no effect and the module has no
working PMIC RTC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-b4-ps786-d=
ts-v1-0-75d7b44a4204@radxa.com?part=3D3
