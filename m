Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992926;
	b=1iFSYvZ7ddY3eBoBWpA3BwJEfhWNsC8F+uJYCxB0ZZGziRxEmcYvlRGWwbqoXlndK35S
	 lXLSMP5/J5+8P7+IevLl6wWVy8//qqEOKvWtt6GrzUqMQ6JN/WLJ34I0nBnIbKroxBXBr
	 0+SHwc5EEDoyq0zM6+ls86KMO8b+dmrgYkuKq1uSyuJkKyV5kE1NAQEChiT8hUm+BnszO
	 wcQTm5f06Rq3pQj8xNEep+rveR2kKnIcGlb0yOmdjuH+uSZo2QJRprE0g97x1Y/kjol12
	 zZ1ieWxGPkxihELCpIKxWAeQvJB8u0dKYrm7uDt+siyQSwaUrPrhpVBmpG9KCtWV9OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dSw4TQuaLcRLqBYk+jUYwUuf8noP0MfvrtYerb40I8Y=;
	b=Rja5//egO5cOdIrqt4Y8uZpRe4nr0UZaxNY37rCqaAug74q6iAFjf2LtXJ8RtYhW3IKv
	 XmlmcJeVdMslAw2SCm6yxHdaInSnu/4NW2Tehlj/lBYQbq42BkAiRmc7j4UzztFYmCzb9
	 QCfZQOgeWrrOwXjHL9Dbrw/AzR1b4L1wGUvRGVh3N/8uka7JFcvNIvZTAavLuMahJ2Jaf
	 nup5Sc1LOV7Q4bok9vgwFlEKlX60a81gPJbkgVpMHGolo6Cqlldq//FmxYO1KzpBcV63D
	 IiUy+sYrtOSu1EHsnzRX2lM8KTe8pRvlRsIjNew8/hdOUWMeAytk6DUdJoJWi3wFo9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GikX5jEL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30AA606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 02:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GikX5jEL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4F61F000D9;
	Wed, 23 Dec 2026 02:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797992926;
	bh=dSw4TQuaLcRLqBYk+jUYwUuf8noP0MfvrtYerb40I8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GikX5jELOEckL4tfECXoulxunxvx2g40nxwD5O2NZx4o5IXbkJuwiYX4YoLI3D6dx
	 WwFGUr8ET9m2nJ3MUAmAmaDdovkxmzUBKnFRF5/oIdcQNOdcyKSj7koqN6rMqixrYU
	 344RA4pUQcMD2f5G1SI81GfWTRUWCzDJDz7BffNFUY0qhxARmtmN6CIsG0qZzeWqlG
	 kW0rnWnZA2Iz6dzFGoOlTiFA32181qtbeN83LSmLQn0SpJdeYtKqulMp/qN2vIeZDA
	 AG0fFhurIetOsXls9UyDK/ZH/gylPFbG8DctaArNNcqVdDNs9rX8HloPaoB/dxCD1m
	 2kR9xiq+VvWEg==
Message-ID: <sashiko-outbox-285271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] thermal: amlogic: Add support for A9 thermal
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261223-a9-thermal-v7-2-c0caca5835c9@amlogic.com>
References: <20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com>
 <20261223-a9-thermal-v7-2-c0caca5835c9@amlogic.com>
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
Date: Wed, 23 Dec 2026 02:28:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] thermal: amlogic: premature mask in
  amlogic_thermal_millicelsius_to_code()
--

commit 945e8f1f372af15ce8571d4c30924ec318cbb8d2
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

thermal: amlogic: Add support for A9 thermal controller

This commit adds support for the Amlogic A9 thermal controller, including
its calibration parameters and hardware over-temperature reset
configuration.

> diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_=
thermal.c
> index 8971c5304e5dd..81a5710329622 100644
> --- a/drivers/thermal/amlogic_thermal.c
> +++ b/drivers/thermal/amlogic_thermal.c

[ ... ]

> @@ -139,6 +153,56 @@ static int amlogic_thermal_code_to_millicelsius(stru=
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
> +	if (uptat <=3D 0)
> +		return TSENSOR_TEMP_MASK;
> +
> +	factor =3D div_s64(factor, uptat);
> +	temp_code =3D ((factor >> TSENSOR_CALIB_SHIFT) & TSENSOR_TEMP_MASK) + T=
SENSOR_CALIB_OFFSET;
> +	if (temp_code > TSENSOR_TEMP_MASK)
> +		return TSENSOR_TEMP_MASK;
> +
> +	return temp_code;
> +}

[Severity: Medium]
Can masking factor with TSENSOR_TEMP_MASK before bounds checking wrap
temp_code and defeat the clamp?

If uefuse is large enough to make factor negative, masking
(factor >> TSENSOR_CALIB_SHIFT) with TSENSOR_TEMP_MASK wraps it to a
near-maximum code.  That programs a near-maximum threshold into
TSENSOR_CFG_REG2_REBOOT_CODE, defeating over-temperature reset protection.

If (factor >> TSENSOR_CALIB_SHIFT) exceeds TSENSOR_TEMP_MASK, the mask
strips the upper bits before the temp_code > TSENSOR_TEMP_MASK check.  An
overflowed value then wraps into a low threshold, risking spurious resets.

Clamping factor against 0 and comparing the unmasked shifted value plus
TSENSOR_CALIB_OFFSET to TSENSOR_TEMP_MASK avoids both wraps.  If negative
values clamp to 0, amlogic_thermal_enable() and amlogic_thermal_disable()
should check data->data->reset_temp rather than data->reset_temp_code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-a9-thermal=
-v7-0-c0caca5835c9@amlogic.com?part=3D2
