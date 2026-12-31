Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710890;
	b=1KM5TZIGHGAAskO63X+CE9AzMjGrGbN+0X1SMbZ6K8xtIY528TQjlIwb5xXpWOYLQoLQ
	 UTb7wzcJ3oUWSLDokpG6vDFsmnjiYKxf3LU2NAc4D7UyRxIOvH9Rf3yeRQkWTriRa9Tl9
	 CufrHNeYjkLV9UknndobUud2KTZRAaKrRMAyGst7cJoNJmn6+Kk8/mIVPEoT81XflKETm
	 NFskZGZyzsSaMcatTGsIKTHiZDay116HbTTCL8EFD1YLBGJFv7AmlqK480Q4blx5Bi39n
	 YGDrhjalK3Pb7gBk9R2pNhSF6C9RIiY0atdzXFK9If6YJQ/CfcIRYStR89zwltotNbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GNzpewiR9NJEKbGo2XL8V3szP5wKKfvzlKhBwBgycmY=;
	b=Z/9v7IcM/tofdcyPu3FGHkPA6o94izRD2MRvmTFYuLJRdaCNOiul+pY6VK5JeYmtWgYt
	 IRvpKsSaGJ2dLEEJw8aUy/dGjpJ2baei9uPIfGrmVt0X7xE5AmyUAxCtui9dqYlIwj9tc
	 dEXNuRdYy/bcF5HpHy6cPjFLx1hCD+82TsLPlkjUgFaHEQ+/Z5QH9lIIZJvWqqodE/zsc
	 OT6wjpSvaqASFTiSREzaIBDfsBGcWIHTgqemE9QUMQiwJSCEL4CMtE6f86DkIgmzn8/NY
	 DgJ8DQLkgXP/Npz8sVUuiym85lqRjRSPKnygQCZ4ZQb54IfJXR0UEKuREAMySH1Yjqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjnSCiT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363AE606A31F;
	Thu, 31 Dec 2026 09:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjnSCiT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AF631F000DB;
	Thu, 31 Dec 2026 09:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710889;
	bh=GNzpewiR9NJEKbGo2XL8V3szP5wKKfvzlKhBwBgycmY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AjnSCiT7kwCzYHlv+gd5C3ayZNV401Qvxqrw8X27BEuAHu4XiVYt7YOyu9abksNdf
	 8x/vC8fJgV6zbMsMr8yMbyy5gCa9DxHemG1+oGabxSy8j6sKyLmQkucx2WDeh7pihT
	 f1UFFhyJBUZnLO5N5Vb6pCo4N9TvFlztCyOI/f4fs60FynnR4qlpzZjgLw5/mLqU16
	 qcpCsGFQ9jbN9ajccTJWtWoIjZ5jwHvWcAq6DcuM9BwoJ7HzXGzCYeGnae+BKtaiKO
	 PEn0ykZpWn2uKXu+a0PIAh74gRgMYFkSHBkDVPC+BJm9jKY7DrUwVsH5+huhhEVjEL
	 pGfHa4u5P0j+w==
Message-ID: <sashiko-outbox-293824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/10] iio: adc: qcom-spmi-adc5-gen3: Add support for
 Gen4 ADC master PMICs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-pmic5_gen4_adc-v3-10-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
 <20261231-pmic5_gen4_adc-v3-10-e0a9dd66e52a@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 09:54:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] iio: adc: Gen4 voltage divider channels declared with
  ADC5_CHAN_TEMP
- [Low] iio: adc: adc5_gen3_probe() hardcodes spmi-adc5-gen3 name for
  Gen4 PMICs
- [Low] iio: adc: Gen4 default decimation (340) contradicts DT binding
  (1360)
--

commit 1f851fa195951e0dea4b73def920b3ff877a9bd7
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

iio: adc: qcom-spmi-adc5-gen3: Add support for Gen4 ADC master PMICs

This commit adds the "qcom,spmi-adc5-gen4" compatible string for Gen4 ADC
master PMICs and a "qcom,adc5-gen3" channel property so channels without an
explicit generation property inherit the top-level match data.

> diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom=
-spmi-adc5-gen3.c
> index 24937648776ae..a2dcb7cdf77eb 100644
> --- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> +++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> @@ -527,8 +527,10 @@ static int adc5_gen3_get_fw_channel_data(struct adc5=
_chip *adc,
> =20
>  	if (fwnode_property_read_bool(fwnode, "qcom,adc5-gen4"))
>  		data =3D &adc5_gen4_data_pmic;
> -	else
> +	else if (fwnode_property_read_bool(fwnode, "qcom,adc5-gen3"))
>  		data =3D &adc5_gen3_data_pmic;
> +	else
> +		data =3D adc->data;
>  	prop->common_props.data =3D data;

[Severity: Low]
Does falling back to adc5_gen4_data_pmic here contradict the DT binding's
default for qcom,decimation?

adc5_gen4_data_pmic sets default_decimation to ADC5_GEN4_DECIMATION_DEFAULT
(340), whereas the qcom,spmi-adc5-gen3.yaml binding unconditionally
documents default: 1360.  Should the binding document the
generation-dependent default, or should the driver match 1360?

[ ... ]

> @@ -597,6 +599,10 @@ static const struct of_device_id adc5_match_table[] =
=3D {
>  		.compatible =3D "qcom,spmi-adc5-gen3",
>  		.data =3D &adc5_gen3_data_pmic,
>  	},
> +	{
> +		.compatible =3D "qcom,spmi-adc5-gen4",
> +		.data =3D &adc5_gen4_data_pmic,
> +	},
>  	{ }
>  };

[Severity: Low]
Should indio_dev->name reflect the Gen4 compatible instead of staying
hardcoded to "spmi-adc5-gen3"?

adc5_gen3_probe() unconditionally sets indio_dev->name =3D "spmi-adc5-gen3",
so a qcom,spmi-adc5-gen4 master PMIC will misidentify itself in
/sys/bus/iio/devices/iio:deviceX/name, which will be hard to change later
without breaking userspace ABI.  Could the name come from struct adc5_data?

[Severity: Medium]
Should ADC5_GEN4_USB_SNS_DIV20 and ADC5_GEN4_VIN_DIV20_MUX in
adc5_gen4_chans_pmic use ADC5_CHAN_VOLT instead of ADC5_CHAN_TEMP?

Both use ADC5_CHAN_TEMP(4, SCALE_HW_CALIB_DEFAULT), which exposes them as
IIO_TEMP (in_temp*_input) even though prescale 4 is a 1:20 voltage divider
and SCALE_HW_CALIB_DEFAULT scales codes to microvolts via
qcom_vadc_scale_hw_calib_volt().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-pmic5_gen4=
_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com?part=3D10
