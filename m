Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697116;
	b=bVPuJNHi3FDVuumx1/8QdCO7OVNoVN9BjgmfcaNpXHzDyhjvgrkZXOfqrCfF31wpRu+h
	 UYuyQBrAJzvx9UjDLk7RXUQd/IrlI2ewkwm259qlN07Z668AypWYZnh1eDWQdAXuKH4vU
	 +u1N1UZ6QA2sE0A6XqP8qunEXlkCat8XtaxIOMXjtHqZ2beD2Otx8mrXvmZJSeOso2KAH
	 phHlR1IAby6mKsdMPhY3nMYyEtsshmXepvJUDO+oBZc9UZ/7Wwl5Qwb7fOihAyjRbMMwl
	 wxtZqZTnntXYKVc+rAXvtmrmKEEjyHWkVypaS1xbGaP9AQEm0ZmGQQs0j7IuMoAQJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fwJGyc/1L8fgUvgdLMW/BsnmdPKNtLvokaJTm5efad0=;
	b=THHP99DCbkhHBOOC2elNlS6gVgS6q5dXEZerAJ9nhtJ6+lgPVxczvIclwDjuTscbfMAT
	 n6ZAxaf2ilXkIHrPhRbJnXWIpXadnFigIEx8o6gjY2sVctE3Wg9hMczIfmyZnEaYv7LE/
	 fwLi8hP0FH2mtvgAFKRiqSwG/dZk8h6lJ5VKMqpxM4KuDxLmMaACS+ZltslmFRjJ6PN5B
	 l94na6z/XfsP54CPsXmpXmlO9QDk1yy/RwMDulKQPP5nTF3S2+hLmbGm+99XTgYd0E616
	 bTX5/xXVXqE4pnJPbqnBIqSFc2pzONT30P39Hu+xoC7aVA+tdvJxgQaogWvwtIt9KhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Dwkm/rmV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EFF606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dwkm/rmV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4320A1F0092B;
	Tue,  8 Dec 2026 02:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697116;
	bh=fwJGyc/1L8fgUvgdLMW/BsnmdPKNtLvokaJTm5efad0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dwkm/rmV7xBBwws0R6wTbtiHQQ8OZwuIWOr/lqlWju7+akvZqWuQYO151Z/xwSDh7
	 9/xtjb+g3bUvDd2rPk2p24sHPFMn+WWgveU/QhZ4CP8a1qaPn/nHoaZP/hsoYr/LLO
	 24R6f/UUoCoLNXFzc71/shh4vQnileTDlidklftDFwCxm4fVM75wIts89J14JqvH26
	 k9PD9PP+We0iRmzh3LwuUMJOGd7u9TS+hxqYxECM1SZBTyZfL67o3lr0GeN4DxmKuh
	 ZsAJNJuK9sCDWmTY9lB6OjtrHAWick0gxyQD3rQns6c7ChGemAPB7CARKFR9YIkzmw
	 pO+GFyEO3vtgA==
Message-ID: <sashiko-outbox-255643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/11] iio: frequency: admv1355: add RF filter control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-admv1355-driver-v1-9-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-9-4d025b50725c@analog.com>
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
Date: Tue, 08 Dec 2026 02:31:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: admv1355: low-band LPF overflow in
  admv1355_read_rf_filter_lut()
--

commit 0bb114a829dc3db479676cd6a3ddbfd8e05b692f
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add RF filter control

This commit adds filter_low_pass_raw and filter_high_pass_raw attributes
to the RF output channel, using the bypass registers on write and reading
back the scaled filter LUT setting when bypass is disabled.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> index af95f8a8ed54b..d92655f67c1fc 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

[ ... ]

> @@ -1069,6 +1080,154 @@ static ssize_t admv1355_write_lon_calibration(str=
uct iio_dev *indio_dev,
>  	return len;
>  }
> =20
> +enum admv1355_rf_filter {
> +	ADMV1355_RF_LPF,
> +	ADMV1355_RF_HPF,
> +};
> +
> +/* Read back the RF filter setting applied by the filter LUT */
> +static int admv1355_read_rf_filter_lut(struct admv1355_state *st,
> +				       enum admv1355_rf_filter filter,
> +				       unsigned int *val)
> +{
> +	unsigned int band, data;
> +	int ret;
> +
> +	ret =3D admv1355_filter_readback(st, ADMV1355_REG_RF_FILTER, &data);
> +	if (ret)
> +		return ret;
> +
> +	if (filter =3D=3D ADMV1355_RF_HPF) {
> +		*val =3D FIELD_GET(ADMV1355_RF_HPF_MSK, data) *
> +		       ADMV1355_RF_HPF_LUT_SCALE;
> +		return 0;
> +	}
> +
> +	ret =3D admv1355_filter_readback(st, ADMV1355_REG_RF_BAND_PHASE_Q, &ban=
d);
> +	if (ret)
> +		return ret;
> +
> +	*val =3D FIELD_GET(ADMV1355_RF_LPF_MSK, data);
> +	if (!FIELD_GET(ADMV1355_RF_BAND_SELECT_MSK, band))
> +		*val *=3D ADMV1355_RF_LPF_LB_LUT_SCALE;

[Severity: Medium]
Can this return values above 15 for filter_low_pass_raw in low band?

ADMV1355_RF_LPF_MSK extracts all 4 bits (0..15), and
admv1355_filter_fwu_prepare() does not validate LUT entry bytes, so a
low-band entry with bit 3 set produces 16..30.  That exceeds the [0 1 15]
range advertised as available and fails with -EINVAL if written back.

Depending on how the hardware decodes bit 3 in low band, masking to 0..7
before scaling or clamping to FIELD_MAX(ADMV1355_LPF_BYPASS_VALUE_MSK)
would keep the readback in range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-admv1355-d=
river-v1-0-4d025b50725c@analog.com?part=3D9
