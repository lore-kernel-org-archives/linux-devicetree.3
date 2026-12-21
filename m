Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848755;
	b=Fbo1K+48Z+6ADiW3Y/KJ3xFL/uogmv1RN4GsXVSg+XOc8Y97++tmjUmtlrr6Kh63KhvY
	 LJX/BpNfkBZywSjd6ovMJg69wEzgvp3sP+oLTSTNkZQn9jGZqxYQUsHw5RbG2WewfCkzV
	 5mnRlGJeNY4vqqUycYf+wRLuTQ+jFsIdrGleI+LhD1xWHwQP5zQMsORXtpwQipdCufz5p
	 f6Ar9jx4dFITps519jKx2NXEtMn6ei10P4ZIv3cc/tg1NkNGQsKz3aZtZ0XcvHNIOm/gv
	 TxvCPluc/kFfYisFO9BmO4bq4x+qlo5hKkkgvwrZbGi0/TRU2bDCi3vb3nHPW9+FXQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IZ2od2PjqUW0ob0JBAi+9jrhUFWThkr8IMEjpc7wOi4=;
	b=VqjjriwjMljM1I66lzYtCN2Jyu4jJ2XHqkVi+RDyqyuE850CsDqRJUoWFEMCO4ZynNo3
	 TncuoRLqfX5AYe1OraaAKO47lv/Wu8NZDIE5HaqqLFDC0osYb+WPHnd/GFAb8QQYxOWdv
	 lzI5968vZRyVHIr77j937SHn1vIVbkaP9Gj55BFEsCEWbP2ULwceb+rgTk7amjjA4OjTg
	 O78sJUXDnArP0EUvn1B9Kra9OBvFbpYhd0AFndJvbQt/QfrNtvUOrvBYEHSw+fag7VudI
	 EcXlgIQsbcB6CFmaYIHRUosdXcKUMsWhfvd7L019J7O+r/Fmav5KnXnZ8ijK0DTauoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fsL5aJF/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D9C606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsL5aJF/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E58C41F000D9;
	Mon, 21 Dec 2026 10:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848755;
	bh=IZ2od2PjqUW0ob0JBAi+9jrhUFWThkr8IMEjpc7wOi4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fsL5aJF/2ArA1I35z2dv+3GObIQmx/7TazYdtc69+oUkYJwS+BEEEF0z/MD2fgS4i
	 DAiE0gnkIvPr/mog+GeWTVWrjptYlkH1tITehkCGp1FyWjGIBr3d8nkPl93aCALwPV
	 vZaYVc4nMT8ZAiG3FVUElDaJoKgS964p/EIiXcyhJI5FuQAtUMvTZrOF0G+gWaA5a7
	 ZH/64Cy7t8DR94XI/PJWqeGd3BGuld8F3KKRcweVHW3RUneCOnPXdUI5sMnvckO3Hq
	 O6/nWntRColOhAQwkctYKNeb9f3rC89kSCcpJnmI4hcDV1spdmWUUkHJiHPkEk+fqw
	 Aa2Iq/0S9MhLQ==
Message-ID: <sashiko-outbox-281458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/11] iio: frequency: admv1355: add temperature
 sensor support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-admv1355-driver-v2-3-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
 <20261221-admv1355-driver-v2-3-c8e081967204@analog.com>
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
Date: Mon, 21 Dec 2026 10:25:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: admv1355: admv1355_read_temp() aborts teardown and
  latches dirty state
--

commit 1b434ca414cc8d9f25eabf80458093b9c82cfbeb
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add temperature sensor support

This commit adds an in_temp0 IIO channel for the ADMV1355 on-chip temperatu=
re
sensor, configuring the shared internal ADC for each read and restoring the
prior LO nulling and power-down settings afterward.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> index 81c313f556cb3..6f1104bf09eab 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

[ ... ]

> +static int admv1355_read_temp(struct admv1355_state *st, int *val)
> +{
> +	unsigned int saved[ARRAY_SIZE(admv1355_temp_saved_regs)];
> +	unsigned int code, i;
> +	int ret, ret2;
> +
> +	guard(mutex)(&st->lock);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(admv1355_temp_saved_regs); i++) {
> +		ret =3D regmap_read(st->regmap, admv1355_temp_saved_regs[i],
> +				  &saved[i]);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D regmap_multi_reg_write(st->regmap, admv1355_temp_start_seq,
> +				     ARRAY_SIZE(admv1355_temp_start_seq));
> +	if (!ret)
> +		ret =3D regmap_read(st->regmap, ADMV1355_REG_ADC_OUT, &code);
> +
> +	/*
> +	 * Disable the ADC and restore the previous state, which also powers
> +	 * down the sensor and the ADC reference, even if the conversion failed.
> +	 */
> +	ret2 =3D regmap_multi_reg_write(st->regmap, admv1355_temp_stop_seq,
> +				      ARRAY_SIZE(admv1355_temp_stop_seq));
> +	for (i =3D 0; i < ARRAY_SIZE(admv1355_temp_saved_regs) && !ret2; i++)
> +		ret2 =3D regmap_write(st->regmap, admv1355_temp_saved_regs[i],
> +				    saved[i]);

[Severity: Medium]
Can a transient SPI error during teardown leave the ADC and temperature sen=
sor
powered on indefinitely?

regmap_multi_reg_write() stops on its first write error, and the restore lo=
op
bails out as soon as ret2 is non-zero.  A single failure skips the remaining
teardown writes, including disabling ADMV1355_REG_ADC_CTRL and restoring
ADMV1355_REG_POWER_DOWN and ADMV1355_REG_ADC_MUX.

Because the next admv1355_read_temp() reads those live hardware registers i=
nto
saved[], any un-restored mid-conversion values are captured and written back
on every subsequent read, permanently latching the sensor and ADC reference
powered on until reset or re-probe.

Attempting each stop and restore write on a best-effort basis while keeping
the first error would avoid aborting teardown and latching dirty state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-admv1355-d=
river-v2-0-c8e081967204@analog.com?part=3D3
