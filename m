Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605366;
	b=Tl2VfgVlVFhuePh0jnBkK72IBm2+EO4j+hVuHoOpFAveqXuIptHI99qIL5OJUFPa9JYq
	 wS5bTxPmcPuGr53V+aXj/qZQaUbhtz5TmPoizN8Yf4DbGAFrlX8aEEeUK9dCJ81OJEpCg
	 Ya7uL0jX0JTXRszl8UEQ1AINQ/Q65N8O3sl55Hi6plgnLRCHaRcbFLn7ZdrcJnIPUmkIg
	 sFleCQeunJe4NgGeAJ8+W3oTYq+GyYL9RDDhqXnFJ5cnOlomvDpMgpF5qdeFrLqLHduHM
	 IC75WaoKXW8qnLAtY3upYEr3V3e9pSnCTC0f+nNCt1Zg9QxP7NaF0H/uq6HzgWYgiLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=chce/QdXiXR+633sJVZ9Y3qfTyHiAC8tKYN3UbDtVQw=;
	b=oMGiqNYEONR7JUEmCPo6vAKSnA1DwDrhwoAP1mkFNI3ahPaKjgL8LxbfQ2dR8Bhctf4h
	 o/i7aFEtDzBPH3TtOtwBPVNFBb7fqihvIa925z9yuAWCSyVd+kfRKGhTXOTA3enPT/Y0b
	 C9idcsNZbF5/dbmwSxtI4G0ftcy5P8W004YYQQF58qn2hd0Xys0qbj5/exnXFRNXuHY47
	 C1JxOCkJb2VcJryzYwvDiSTMGm4cjxZZNZprW/HJQj9m4JGkuIaM1e120BoOFspqMST0e
	 Uv43fDWwjY+Z9pgcwMtOm3a8vFYQrvEDJjMGkxE9yATheMJcmqQ53r2GG9IWWYYmTGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6iiNgne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B95A606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 04:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6iiNgne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3321F000D9;
	Wed, 30 Dec 2026 04:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798605365;
	bh=chce/QdXiXR+633sJVZ9Y3qfTyHiAC8tKYN3UbDtVQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g6iiNgneIUVEx1tBcnCSTf4/R64ObZipo93xy4OzTL6gS6nLW1kZg/zz4Aww/6pR3
	 K2FOVjQAWWz4U0dUFWxceImZvP7QNPaRsv/3g4Bs2XsaD8Lls1N/TzzChb+1/wuVp6
	 LP7GsJK6SYTydAIPiTPnHuCRhIEPWdMoh72wcPWWafPOWBjzCIFwOlk5yWI1EkTffY
	 ffuIr9wYzzy3kHho4idbg0M0rwkbEY/PrUat0sxoT5umq5tOWTssis6K3ClcFpy+8P
	 41qByj2tZA44cjKf4AhfNGKMs7UnCNldZgWq9Mu8jfCdAX+kUQs1uxCbvs2NK9dswp
	 KMZGE7qazxykg==
Message-ID: <sashiko-outbox-292295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] iio: imu: Add initial support for Bosch BMI423
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Zichun" <zichun.zhang.dev@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230042634.107495-3-zichun.zhang.dev@gmail.com>
References: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
 <20261230042634.107495-3-zichun.zhang.dev@gmail.com>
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
Date: Wed, 30 Dec 2026 04:36:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iio: imu: bmi423: signed int pointers passed to regmap_read()
--

commit a5260f1a691c1e7825e53ca97cd31819e5b1088e
Author: Zhang Zichun <zichun.zhang.dev@gmail.com>

iio: imu: Add initial support for Bosch BMI423

This commit adds initial IIO driver support for the Bosch BMI423 6-axis IMU
over I2C, split into core and I2C modules.  It provides basic accelerometer
and gyroscope raw readings with fixed scale values.

> diff --git a/drivers/iio/imu/bmi423/bmi423_core.c b/drivers/iio/imu/bmi42=
3/bmi423_core.c
> new file mode 100644
> index 0000000000000..f39448b0c1e5c
> --- /dev/null
> +++ b/drivers/iio/imu/bmi423/bmi423_core.c
> @@ -0,0 +1,311 @@

[ ... ]

> +static int bmi423_init(struct bmi423_data *data)
> +{
> +	int ret, val, chip_id;
> +	struct device *dev =3D regmap_get_device(data->regmap);
> +
> +	ret =3D regmap_read(data->regmap, BMI423_CHIP_ID_REG, &val);
> +	if (ret)
> +		return ret;
> +
> +	chip_id =3D FIELD_GET(BMI423_CHIP_ID_MASK, val);
> +	if (chip_id !=3D BMI423_CHIP_ID_VAL)
> +		dev_info(dev, "Unknown chip id: 0x%04x\n", chip_id);

[ ... ]

> +static int bmi423_configure_imu(struct bmi423_data *data)
> +{
> +	int ret, val, error;
> +	struct device *dev =3D regmap_get_device(data->regmap);

[ ... ]

> +	ret =3D regmap_read(data->regmap, BMI423_ERR_REG, &error);

[Severity: Low]
Should val, chip_id, and error be declared as unsigned int instead of int?

regmap_read() expects an unsigned int * output parameter, so passing &val
in bmi423_init() and &error in bmi423_configure_imu() is a pointer
signedness mismatch.  Using unsigned int also matches the bitfields passed
to regmap_write() and regmap_update_bits() and the 0x%04x format specifier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230042634.1074=
95-1-zichun.zhang.dev@gmail.com?part=3D2
