Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561328;
	b=uoUDLr7sq3C4xCs+8Oi0H5P6F5YM9fPEgMIbjo4Midk+r2yu1T/AUEazxUghw0I8C41a
	 eeMxLEKqdFdkZoDZeNtcXNUwlYXnBVMMbsLidnZTIOrPu5PxKOM5NdEdzSrttF5QfIZ5y
	 vCtGpExJwCVNVPjuF4GrqP/cFMMUzOpkQLrxhhfyQJbesgovO/vWyoE5HoJjnbLdkixR8
	 WmkfxDTaiXHTfpuFJbIkNB7NzOVlTLDZQ1kOGohyPId2+EHdaqdZR+hdarGTrPyq07N/F
	 K6B93DELirMns1X2TsatvWo3JxlFgMjsDzDaq12yP8HVRaCZXPSWusNYn/vyEAgR+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fqFa04TmlDfpGTyoV7RfcT4ua78E0XxLDjU6e38Nq00=;
	b=VRofNuzuLF3rRQXyIL07oxIGPXz5KxOgGyXjlwf3Z98ApCivugdpSEh2UjuwHhFMM06D
	 OvqzfKDkQSrwb7Qoiy1NjVQSalQSPzsXRAWUWVuGT2fRfe4KCO0L1iAvDavaeLvxg4ruJ
	 y8T0X9SkVlhYKRQFvysilVACVeErqCqoE/K8tDjjcOkms3UR0tsi5K0BzeFANO90aDkHR
	 YHAZzV0goX4GDkOnehdJVhtqwtdwVVECG7qPcUVhX42E2SfgqcYOwGN1YfiohRZtOBWZh
	 qSy0fEpP7JqC6OY8WC6+Qv4qxgP5/4Yxi5DTcok5/A/EAhH7OoTfw2RvMP0ZSMf0I3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gO4xiOdZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCE3606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gO4xiOdZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500421F000D9;
	Fri, 18 Dec 2026 02:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561327;
	bh=fqFa04TmlDfpGTyoV7RfcT4ua78E0XxLDjU6e38Nq00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gO4xiOdZS+2aGces4gEuZ0/vGRXYk5YKUWO71+4d9w2fKY5Ht/bCWVtAz9gsmo43W
	 71jcY/40H3U1jB6SGrlo+dg0QZobQhOr3mAYkiCfYVrAfuc7rwU1TMThdBWguCwKCA
	 kz4/GVtH1zl6wWu1D6Z/162xu3Urt9/OinE7XHSd743HI6MCkRtafMoBkNN0QChhDy
	 6W1cH4jwIvIpL3WBubB1rYfueYo70/L8s1RYpNUQqkFa//70LeJmhW3k2r+QhLTayo
	 5qTcqiXvFYJRyyYIK8tR40tYpt7HJIslnHN/pkliPf6bwtN6Nlt1pTX6Ytb+sYR9SC
	 lvscQy9dIPgQQ==
Message-ID: <sashiko-outbox-276580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] thermal: amlogic: Add support for A9 thermal
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-a9-thermal-v6-2-7e7896eff6c7@amlogic.com>
References: <20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com>
 <20261218-a9-thermal-v6-2-7e7896eff6c7@amlogic.com>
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
Date: Fri, 18 Dec 2026 02:35:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] thermal: amlogic: unclamped reset_temp_code overflows 12-bit
  register
- [Medium] thermal: amlogic: amlogic_thermal_disable() leaves hw reset
  enabled
- [Low] thermal: amlogic: separate RMW writes in
  amlogic_tsensor_setup_hw_reset()
- [Low] thermal: amlogic: duplicate calibration constants and trim_info
  decoding
--

commit 1d89c717d7454fb750a9720032bb588a60c691b9
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

thermal: amlogic: Add support for A9 thermal controller

This commit adds support for the Amlogic A9 thermal controller, including i=
ts
calibration parameters and hardware over-temperature reset configuration.

> diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_=
thermal.c
> index 8971c5304e5dd..aeb4a5c7fd399 100644
> --- a/drivers/thermal/amlogic_thermal.c
> +++ b/drivers/thermal/amlogic_thermal.c
> @@ -45,6 +45,19 @@
>  		 TSENSOR_CFG_REG1_DEM_EN |	\
>  		 TSENSOR_CFG_REG1_CH_SEL)
> =20
> +#define TSENSOR_CFG_REG2			0x8
> +	#define TSENSOR_CFG_REG2_HITEMP_EN	BIT(31)
> +	#define TSENSOR_CFG_REG2_REBOOT_EN	BIT(30)
> +	#define TSENSOR_CFG_REG2_REBOOT_CODE	GENMASK(15, 4)
> +	#define TSENSOR_CFG_REG2_REBOOT_TIME	GENMASK(23, 16)
> +	#define TSENSOR_CFG_REG2_ENABLE		\
> +		(TSENSOR_CFG_REG2_HITEMP_EN |	\
> +		 TSENSOR_CFG_REG2_REBOOT_EN)
> +
> +#define TSENSOR_REBOOT_TIME_MAX		(0xff << 16)
> +
> +#define TSENSOR_TEMP_CAL		1

[Severity: Low]
Could this reuse the existing definitions in this file?  TSENSOR_TEMP_CAL
duplicates TSENSOR_CALIB_OFFSET, the literal 0x4 shifts duplicate
TSENSOR_CALIB_SHIFT, and TSENSOR_REBOOT_TIME_MAX could use
FIELD_PREP(TSENSOR_CFG_REG2_REBOOT_TIME, 0xff) since linux/bitfield.h is
already included.

Similarly, the uefuse sign-magnitude decoding in
amlogic_thermal_millicelsius_to_code() is duplicated verbatim from
amlogic_thermal_code_to_millicelsius() and could be shared in a small helpe=
r.

[ ... ]

> @@ -139,6 +155,53 @@ static int amlogic_thermal_code_to_millicelsius(stru=
ct amlogic_thermal *pdata,
>  	return temp;
>  }
> =20
> +/*
> + * Calculate a temperature code from a temperature value .
> + * The unit of the temperature is degree milliCelsius.
> + */
> +static u32 amlogic_thermal_millicelsius_to_code(struct amlogic_thermal *=
pdata)
> +{
> +	const struct amlogic_thermal_soc_calib_data *param =3D
> +					pdata->data->calibration_parameters;
> +	int millicelsius =3D pdata->data->reset_temp;
> +
> +	s64 factor, uptat, uefuse;
> +	u32 temp_code;
> +
> +	uefuse =3D pdata->trim_info & TSENSOR_TRIM_SIGN_MASK ?
> +			     ~(pdata->trim_info & TSENSOR_TRIM_TEMP_MASK) + 1 :
> +			     (pdata->trim_info & TSENSOR_TRIM_TEMP_MASK);
> +
> +	factor =3D param->B + div_s64(millicelsius, 100);
> +	factor =3D BIT(16) * factor;
> +	factor =3D div_s64(factor, param->A);
> +	factor =3D factor - uefuse;
> +
> +	uptat =3D param->n * factor;
> +	uptat =3D div_s64(uptat, BIT(16));
> +	uptat =3D param->m - uptat;
> +
> +	factor =3D factor * 100;
> +	if (!uptat)
> +		factor =3D (TSENSOR_TEMP_MASK - TSENSOR_TEMP_CAL) << 0x4;
> +	else
> +		factor =3D div_s64(factor, uptat);
> +
> +	temp_code =3D ((factor >> 0x4) & TSENSOR_TEMP_MASK) + TSENSOR_TEMP_CAL;
> +
> +	return temp_code;
> +}

[Severity: Medium]
Can temp_code overflow the 12-bit TSENSOR_CFG_REG2_REBOOT_CODE field?

amlogic_thermal_probe_sm() stores the raw secure monitor value in
pdata->trim_info, so uefuse can exceed factor (27511 on A9) and make it
negative.  When the divided factor is in [-16, -1], adding TSENSOR_TEMP_CAL
outside TSENSOR_TEMP_MASK yields 0x1000.

amlogic_tsensor_setup_hw_reset() shifts 0x1000 left by 4 and masks it with
TSENSOR_CFG_REG2_REBOOT_CODE to 0x0000, programming a zero reboot threshold
right before enabling hardware reset.

Also, uptat is only checked for zero rather than uptat <=3D 0, and larger
out-of-range factor values wrap modulo 4096 instead of clamping temp_code to
[0, TSENSOR_TEMP_MASK].

> +static void amlogic_tsensor_setup_hw_reset(struct amlogic_thermal *data)
> +{
> +	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2, TSENSOR_CFG_REG2_REB=
OOT_CODE,
> +			   data->reset_temp_code << 0x4);
> +	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2, TSENSOR_CFG_REG2_REB=
OOT_TIME,
> +			   TSENSOR_REBOOT_TIME_MAX);
> +	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2,
> +			   TSENSOR_CFG_REG2_ENABLE, TSENSOR_CFG_REG2_ENABLE);
> +}

[Severity: Low]
Should amlogic_tsensor_setup_hw_reset() clear TSENSOR_CFG_REG2_ENABLE before
reprogramming the reboot fields?

If hardware reset is already enabled from the bootloader or a prior suspend,
updating REBOOT_CODE before REBOOT_TIME in separate writes leaves a window
with the new threshold and a stale debounce time.  Clearing
TSENSOR_CFG_REG2_ENABLE first and updating both fields together avoids this.

> @@ -147,6 +210,9 @@ static int amlogic_thermal_enable(struct amlogic_ther=
mal *data)
>  	if (ret)
>  		return ret;
> =20
> +	if (data->reset_temp_code)
> +		amlogic_tsensor_setup_hw_reset(data);
> +
>  	regmap_update_bits(data->regmap, TSENSOR_CFG_REG1,
>  			   TSENSOR_CFG_REG1_ENABLE, TSENSOR_CFG_REG1_ENABLE);

[Severity: Medium]
Should amlogic_thermal_disable() also clear TSENSOR_CFG_REG2_ENABLE?

amlogic_thermal_enable() arms TSENSOR_CFG_REG2_ENABLE when reset_temp_code =
is
non-zero, but amlogic_thermal_disable() only clears TSENSOR_CFG_REG1_ENABLE
and disables the clocks.  On probe rollback, unbind, or s2idle suspend, the
reset bits stay armed when clocks are re-enabled on resume or rebind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-a9-thermal=
-v6-0-7e7896eff6c7@amlogic.com?part=3D2
