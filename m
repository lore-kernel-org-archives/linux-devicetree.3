Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919824;
	b=BZSD+ZFnW1NTBn56GLlOuen9m1HAlvayW339DP0AS7k5s0KqFahGB8G84mrrbwgsFyEI
	 FRZKATJUnae+ORIz92YAlSmgc620g/+xzCb/gP6uvOPaSWhjV1xqIAwlGK5fSS58VszBj
	 x51u8KL55+VklTDBnvijvjQV6il+Fe2usfC1hYI4OYhoPXdt4aZa9KGHFwwHxCH3vav30
	 PdURDwE5a9ODQ0BxBN3jojiRgJEUQLys+K8LjZPztJCdw2RSnU/HF/9mIkfgoOviykqzl
	 oKlTHoto1Uss+sX9gFX4sFmvLecBW6oFDk1A5leMgpwQGfqKASU4ZQP4D0ySe/l8rMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MguonjsdNwkGPyjV1XMmGv1kNWJcr3RtgGcmB22IVmQ=;
	b=PzndGymSfDCvqVJzup1lCSoE24eDyY0oRMcWiWJdzW3tYkjfmacOPt3+SfYEGz6ASq9z
	 30gr3mUEXJ4Kp5W8asVR2ILdCT1LPmLF6yx57V67PfIVWbHXdQhZfyQFy9LEGHlFsjDHG
	 e+B03TxRNO+9G4FvYk9OP7IlJULcOR4aNV1vvA4eutCPSB/gwh5PIcfyxH/Pr5o+Pi8s9
	 G1Q0d/rQY4AYY3qNzcjOX1XE7gf2Z+IPUfzr3mIGir9uIlci1+ChyQIO+VnH1dlEaNAjc
	 Pq+sDZnnfjEl9GpABxqsVb6im9Jy9tvF80PWhVJ3gDmPJ+kO6N8qyTRhIxzMvteO4ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZwiSbWG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E15606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZwiSbWG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BEF41F00936;
	Thu, 10 Dec 2026 16:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919824;
	bh=MguonjsdNwkGPyjV1XMmGv1kNWJcr3RtgGcmB22IVmQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gZwiSbWGmuGHSfGVdGtyS7TdIgG03a4g1sXsXxiN28OQTMNRENliog1gO/4Cf0odv
	 PIYMio6O7nv+og9bVTZaDI1SQJd/DYedZvUE1YbtfE6CZllpiQ4PdXtVBpGYroU7PW
	 mC19nvTZC/OM0N12kRIVXj5CeIHCcoS4uINbB+Kb/E/ukEyj/xWXpDNzslFoaKjP5I
	 GZknfi7O52gz+9kJlalLpcv9YFlynbUSkZhPNhbgyKGdxoNulOLzuapzHd2L12YnA8
	 aF+VgkhLlOc4jtWDNMnwm+mCEmBrugrb6n7mHb949wZhdTv3XDWvZx/TmDZ9ZRPTxZ
	 Tn98Or9Zn1Y4w==
Message-ID: <sashiko-outbox-261591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/18] iio: adc: ad4170-4: Add support for AD4171-8,
 AD4190-8 and AD4195-8
Reply-To: sashiko-reviews@lists.linux.dev
To: "Janani Sunil" <janani.sunil@analog.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-ad419x-release-v2-18-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
 <20261210-ad419x-release-v2-18-f51041539ebe@analog.com>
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
Date: Thu, 10 Dec 2026 16:23:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: adc: ad4170-4: regmap_write() to CLOCK_CTRL zeros upper
  CLOCKDIV bits
--

commit 7e7830f4c10e498b4c60c449738f67cd3a5adefc
Author: Janani Sunil <janani.sunil@analog.com>

iio: adc: ad4170-4: Add support for AD4171-8, AD4190-8 and AD4195-8

This commit adds support for the AD4171-8, AD4190-8, and AD4195-8 ADCs
by moving the analog pin count into chip_info and handling the dedicated
AINCOM input during channel and excitation pin validation.

> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index aea4e74b9e53e..96e4aff8d9b57 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c

[ ... ]

> @@ -389,8 +404,29 @@ static const struct ad4170_chip_info ad4195_chip_inf=
o =3D {
>  	.name =3D "ad4195-4",
>  	.sinc5_filt_fs_tbl =3D ad4190_sinc5_filt_fs_tbl,
>  	.sinc5_filt_fs_tbl_size =3D ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
> +	.num_analog_pins =3D 9,
> +	.clock_div =3D 2,
> +	.num_current_src =3D 2,
> +};
> +
> +static const struct ad4170_chip_info ad4190_8_chip_info =3D {
> +	.name =3D "ad4190-8",
> +	.sinc5_filt_fs_tbl =3D ad4190_sinc5_filt_fs_tbl,
> +	.sinc5_filt_fs_tbl_size =3D ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
> +	.num_analog_pins =3D 16,
> +	.clock_div =3D 2,
> +	.num_current_src =3D 2,
> +	.has_aincom =3D true,
> +};
> +
> +static const struct ad4170_chip_info ad4195_8_chip_info =3D {
> +	.name =3D "ad4195-8",
> +	.sinc5_filt_fs_tbl =3D ad4190_sinc5_filt_fs_tbl,
> +	.sinc5_filt_fs_tbl_size =3D ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
> +	.num_analog_pins =3D 16,
>  	.clock_div =3D 2,
>  	.num_current_src =3D 2,
> +	.has_aincom =3D true,
>  };

[Severity: Medium]
Does writing st->clock_ctrl with regmap_write() overwrite the hardware
CLOCKDIV reset default on AD4190-8 and AD4195-8?

Both entries set clock_div =3D 2, relying on CLOCKDIV in the 16-bit
AD4170_CLOCK_CTRL_REG keeping its divide-by-2 reset value.  Because
st->clock_ctrl only sets AD4170_CLOCK_CTRL_CLOCKSEL_MSK, regmap_write()
in ad4170_parse_firmware() and ad4170_sel_clk() zeros bits 15:2.

If CLOCKDIV has a non-zero reset encoding and is writable, clearing it
breaks the assumed divide-by-2 clock, causing wrong sampling rates and
settling times (or a reserved divider).  Using regmap_update_bits() with
AD4170_CLOCK_CTRL_CLOCKSEL_MSK would preserve the untouched fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-ad419x-rel=
ease-v2-0-f51041539ebe@analog.com?part=3D18
