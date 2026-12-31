Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710587;
	b=V0OIVpVW+mP91ftEdl0HB4yY5/ckZlE+IJ15dSXTrq9JA6BtBIAwcSuYd7Iko1VaeLfc
	 V3qUK4xn9jkduc7ey9oR0FvQN1XtU6eEgfRncpHT+UNp8163aAR5U/BKcy44QUGKF6lBE
	 FG66dcT3wi0qq+TJrk6Wqig1GlddcI5ehrvoi/cGAJbw7KrnfWA9huz5Kabaf1IXbZGOQ
	 eup7R5LqlHYFKceSv5Zxj4ygNnUq/gNAllamZbdPs5mcjYNxx+JBHyNF/SdDsVjTP9psV
	 70JKGNDIXmhxp18nfQYo8HKaDYKA+R7d5J5tsWYJUIsYX1KtoSX1CcQVvikIQGtqp2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XzS/noHsdPJx3yWlcVhfzuorGkvgGyrzgIde8i51zp4=;
	b=RAn2INAAkbjSjPFcXsK+bZnoTdwvrluaQUwwvJ/qE6RdV3pr+PLerRCu9+MUB8mDllht
	 mwZNEdD5H3+3K/efPgNesvybEQ4QReu/qZ0JwfH79rvAM1d6V5XN2EwM3RRF8Xq8AuHM7
	 ZEpZCZygT8uNHQb03wvJliJsq8dMJ/54zkzHm0DTYc9ee6Q4IEQR8fHxMITQ2lZJrWLu0
	 i7V8zjtXLb/IXlPo9xFwGyWCGoC16tCNsa6z5BmS3QQRLv0611L83tgtAImKAMPcmgNZ1
	 k0oETUiE4L1jAY/qrTA6B3ZY7XBNS/7JOlZNatu8hES3xLnoEALFlArz+5qavVktoSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFYY5Luw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC581606A31F;
	Thu, 31 Dec 2026 09:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFYY5Luw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 546CD1F000DB;
	Thu, 31 Dec 2026 09:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710587;
	bh=XzS/noHsdPJx3yWlcVhfzuorGkvgGyrzgIde8i51zp4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CFYY5LuwCOjca7CnHxrEacHAYOi84MR9AYegoVtCEjH97E9zxjZjtVjp7hmKZybnr
	 qd0a7JDGW7/rjMNrtRm/YXdb3ulo9NZJpiBrl3bskL92E/rvy83mYb4S7sm6mHpf6j
	 ZKHppnD3iH0Qv9s791+OUAfHkIqi5zF6EHAwf+YiO5cZhDkCOnCMQka+Nb5WZRxAnu
	 O8E3yLbXEYj6fyBprbwjM+Ilbvq8Chc5yFr0fw6sYPy2EdwhhJ8UCvWIyrkYmq0n19
	 s0av9qXKsHDPafkgpja2CoxcAwXodRsDwEctrfFicZxcYs6a8ZDhU4DzGlGzjNnqOs
	 orTMoYWAZjXYQ==
Message-ID: <sashiko-outbox-293811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/10] iio: adc: qcom-spmi-adc5-gen3: Add support for
 QCOM PMIC5 Gen4 ADC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-pmic5_gen4_adc-v3-6-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
 <20261231-pmic5_gen4_adc-v3-6-e0a9dd66e52a@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 09:49:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: adc: Gen4 DIV20 voltage channels typed as IIO_TEMP
- [Low] iio: adc: Gen4 default decimation 340 contradicts DT binding
  default 1360
--

commit de8850140e8ee5a4f8ff467c6ef79be6c6d4c684
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

iio: adc: qcom-spmi-adc5-gen3: Add support for QCOM PMIC5 Gen4 ADC

This commit adds PMIC5 Gen4 ADC channel definitions, per-channel data
selection via the "qcom,adc5-gen4" DT property, 16-bit ratiometric raw
code handling, and extended SID and bus-index encoding for PMIC arbiter
v8.

> diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom=
-spmi-adc5-gen3.c
> index ce21d8215b269..24937648776ae 100644
> --- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> +++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c

[ ... ]

> @@ -433,6 +439,27 @@ static const struct adc5_channels adc5_gen3_chans_pm=
ic[ADC5_MAX_CHANNEL] =3D {
>  					SCALE_HW_CALIB_THERM_100K_PU_PM7)
>  };
> =20
> +static const struct adc5_channels adc5_gen4_chans_pmic[ADC5_MAX_CHANNEL]=
 =3D {
> +	[ADC5_GEN4_OFFSET_REF]		=3D ADC5_CHAN_VOLT(0, SCALE_HW_CALIB_DEFAULT)
> +	[ADC5_GEN4_1P25VREF]		=3D ADC5_CHAN_VOLT(0, SCALE_HW_CALIB_DEFAULT)
> +	[ADC5_GEN4_VPH_PWR]		=3D ADC5_CHAN_VOLT(1, SCALE_HW_CALIB_DEFAULT)
> +	[ADC5_GEN4_VBAT_SNS_QBG]	=3D ADC5_CHAN_VOLT(1, SCALE_HW_CALIB_DEFAULT)
> +	[ADC5_GEN4_USB_SNS_DIV20]	=3D ADC5_CHAN_TEMP(4, SCALE_HW_CALIB_DEFAULT)
> +	[ADC5_GEN4_VIN_DIV20_MUX]	=3D ADC5_CHAN_TEMP(4, SCALE_HW_CALIB_DEFAULT)

[Severity: Medium]
Should ADC5_GEN4_USB_SNS_DIV20 and ADC5_GEN4_VIN_DIV20_MUX use
ADC5_CHAN_VOLT instead of ADC5_CHAN_TEMP?

Both are 1:20 voltage-divider channels scaled to microvolts by
SCALE_HW_CALIB_DEFAULT.  Registering them as IIO_TEMP exposes microvolt
readings under in_temp*_input instead of in_voltage*_input.

[ ... ]

> @@ -448,15 +475,30 @@ static const struct adc5_data adc5_gen3_data_pmic =
=3D {
>  			     16000, 32000, 64000, 128000 },
>  };
> =20
> +static const struct adc5_data adc5_gen4_data_pmic =3D {
> +	.full_scale_code_volt =3D 0x70e4,
> +	.full_scale_code_raw =3D 0xffff,
> +	.default_decimation =3D ADC5_GEN4_DECIMATION_DEFAULT,
> +	.adc_chans =3D adc5_gen4_chans_pmic,
> +	.info =3D &adc5_gen3_info,
> +	.decimation =3D (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
> +			   { 85, 340, 1360 },

[Severity: Low]
Should adc5_gen4_data_pmic use a default decimation of 340
(ADC5_GEN4_DECIMATION_DEFAULT =3D 1) when the DT binding specifies 1360?

Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
unconditionally documents default: 1360 for qcom,decimation, and the
commit message does not mention changing the default for Gen4 channels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-pmic5_gen4=
_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com?part=3D6
