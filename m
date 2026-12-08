Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696761;
	b=ilmelaZBpak6DjRYimoVVCe7MYQmOiQp+1MvG4WZzxCvnHXvbVTsIB3SSvusUCuLo5Qb
	 WQcYIaHFP6Vc/A3j2CU14Tvx+qfXTItSwma2IZIxxiP/kJw/SmogGxr1F+qAx5bH/iMTO
	 +V+QiV5z9QDCWTUA3zztsHDxNk1Xko1a+rHEuCuAEhFfDtQRSw1VnecM/xo6hmcEXPKg7
	 H57j+sDfKeLfNNwsu3TLVZDfI8ZxudF0XpE5t//GI/sbZ3igD8mWyn4gYBMkC9rUufkiD
	 Uljc/WVDvbMoZZLO2G6y47h4qkfgLCM/iB/REc0zsKfBckAbk0ZpmUAsV8ePCo9jB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z6zWuqosPjlsNqI3h40uXsU0swIBNOvmQPkFm0OLGi4=;
	b=evbb/XS4uKlU7sv12MPl1942T/2Mut50A0V1toY9uiEjRgEfgXZFJ5w5wWYxR5Z/hlQW
	 pGPRzXrQZUW+DlzP0TpSyCl7pSizeZiAVAHLqYcjW9XkCLpNVJ/+eq21NQqEV55yXTiSJ
	 gRGcsz2ZeORDI91s/4Xl8opHvWNMpujv1hnnTOuUTlYCKyYjsMapA6lA1i3+c855xT8sB
	 w/pXHx9gusTqhK1FXHGAA7kOs3Z2z3eN97KXpBCL0TJzmDAEaZ5broHzWjNLOD5LoWqfq
	 5p3rFqCtJtOiiJ5iwT3sAJg4c/JjOW0irvDzVwCeEc5cMXxJvZE15iLbly3MH164qRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HE2a0Esl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F787606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HE2a0Esl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AE731F00936;
	Tue,  8 Dec 2026 02:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696761;
	bh=z6zWuqosPjlsNqI3h40uXsU0swIBNOvmQPkFm0OLGi4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HE2a0EslKQW473tjaUInoD//eN8HWEXYaPCpuiIo/31aHFIrLiUAJoYr4uWZPbksy
	 gH53QIi5ncUKTp5myerRRJZGJbCrZsmryi+GiKQPcaLKFPiUwVB0QF4+LASgdvCMNO
	 QcH4PSWftnZpLivid++B29sbSjsqTrZHj1orgnytChTvigr54sdioNJ+xMpl/7hwTb
	 CDwmR9W5NIRL6y2IxtfIdihTIKhrecsZcwPFrND6N5/enSNjq6EuN34dDAfcmFyvRs
	 Tbi8u571c+c/g4OkvhausXo4NJVxJ10QvdbaiN6WfzdyJE62USuojBLq9QWRItZFi4
	 uGSVV6NkIxrLQ==
Message-ID: <sashiko-outbox-255630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/11] iio: frequency: admv1355: add automatic LO
 nulling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-admv1355-driver-v1-6-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-6-4d025b50725c@analog.com>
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
Date: Tue, 08 Dec 2026 02:26:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: admv1355: LON_SELECT not restored on
  admv1355_lon_start() error
- [Medium] iio: admv1355: admv1355_read_temp() skips
  admv1355_lon_restore() on error
--

commit 20eab37cd2d3196ea2388d3a7e1c023fec30450e
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add automatic LO nulling

This commit adds automatic LO nulling support to the ADMV1355 driver via
the in_altvoltage0_calibbias_calibration attribute, and re-runs it after
temperature reads when active.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> index 5393bee277681..89e8e456e0970 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

[ ... ]

> @@ -639,6 +650,155 @@ static ssize_t admv1355_write_calibphase(struct iio=
_dev *indio_dev,
>  	return len;
>  }
> =20
> +static const unsigned int admv1355_lon_saved_regs[] =3D {
> +	ADMV1355_REG_POWER_DOWN,
> +	ADMV1355_REG_ADC_MUX,
> +};
> +
> +/* Automatic LO nulling, see datasheet Rev. A p. 72 */
> +static const struct reg_sequence admv1355_lon_setup_seq[] =3D {
> +	{ ADMV1355_REG_ADC_LON_CTRL, ADMV1355_ADC_RESET_MSK },
> +	{ ADMV1355_REG_ADC_CTRL, ADMV1355_ADC_EN_MSK | ADMV1355_ADC_CLK_EN_MSK =
},
> +	{ ADMV1355_REG_LON_TAP, ADMV1355_LON_RESET_MSK },
> +	/* Also selects the automatic I/Q offsets */
> +	{ ADMV1355_REG_LON_SELECT, ADMV1355_LON_EN_MSK },
> +	{ ADMV1355_REG_POWER_DOWN, 0x00 },
> +	{ ADMV1355_REG_ADC_MUX, ADMV1355_ADC_MUX_LON },
> +};

[ ... ]

> +	ret =3D admv1355_lon_start(st, tap);
> +
> +	/* Stop the loop and restore the previous state, even on failure */
> +	ret2 =3D regmap_multi_reg_write(st->regmap, admv1355_lon_stop_seq,
> +				      ARRAY_SIZE(admv1355_lon_stop_seq));
> +	for (i =3D 0; i < ARRAY_SIZE(admv1355_lon_saved_regs) && !ret2; i++)
> +		ret2 =3D regmap_write(st->regmap, admv1355_lon_saved_regs[i],
> +				    saved[i]);
> +
> +	return ret ?: ret2;
> +}

[Severity: Medium]
Should ADMV1355_REG_LON_SELECT be saved and restored when
admv1355_lon_start() fails?

admv1355_lon_setup_seq writes ADMV1355_LON_EN_MSK to
ADMV1355_REG_LON_SELECT before the remaining setup, tap, and run writes.
If a later write fails, admv1355_run_lo_nulling() leaves the device in
automatic mode with uncalibrated offsets despite returning an error.

Because admv1355_lon_restore() checks ADMV1355_REG_LON_SELECT to tell if
automatic LO nulling is active, later temperature reads will also run
automatic LO nulling unexpectedly.

[ ... ]

> @@ -933,6 +1098,10 @@ static int admv1355_read_temp(struct admv1355_state=
 *st, int *val)
>  	       (int)DIV_ROUND_CLOSEST(code * ADMV1355_TEMP_SCALE_NUM,
>  				      ADMV1355_TEMP_SCALE_DEN);
> =20
> +	ret =3D admv1355_lon_restore(st);
> +	if (ret)
> +		return ret;
> +
>  	return IIO_VAL_INT;
>  }

[Severity: Medium]
Can admv1355_read_temp() skip admv1355_lon_restore() on an ADC read
error?

If reading ADMV1355_REG_ADC_OUT fails after admv1355_temp_start_seq has
run the loop on the temperature sensor, admv1355_read_temp() restores
admv1355_temp_saved_regs and returns ret before calling
admv1355_lon_restore(), leaving the automatic LO offsets clobbered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-admv1355-d=
river-v1-0-4d025b50725c@analog.com?part=3D6
