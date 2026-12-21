Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849088;
	b=rfNDViFVQL8sE18kd11opxnxVGbuLVf7yb+E81K/uigXsqPT1MvnQg1FBywsfTWaPaPT
	 xPWa48NHvLwamo9eDjmyW91ZWcHra8qXfueE2kLt+Lnd/9fjnpqjk/WW5yKdb+p3ylCUr
	 V30YrZ6dl+NJoVh4hFqX1WVmwwVR9QyurtYTMEZfZVRs/VYbBIEB+f42VPlCiU+FvaYJJ
	 JQf9ZOudPfuBeASLOpcDvjZxF0VvtmO0b+rVzAxdcXcX6paaGiFdNTyxA5ytVCBQEPiED
	 DKhCPqfCPc6pgsxydMQyk1aPpyJSK8gBmrmANYoSlh7Al2uBoaK4XkO1YFfEVLZ6L/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t9VnYAi4PYB9gnVWoCyGN0S3EhzkNvuPRS4UxQs58Sc=;
	b=pv66Db2Zez36uPssg2xv/SwtibcLx/R7x96FLjVnUK7P7zqyEgML7LmLfrTyPbIZK7Zj
	 gr78DTotO2nFY6h1GyQ1B+f6qH1vsigtBEVBqHGKB6ciUXz+OVpQ7jN6vAGs5EBCP4taX
	 72d73xiiFMFof18VUupAormbb2yhuuIG2ZvLEFIwoc/ENuaED4lokwIV0ovQ1S5as8Fvm
	 PdvDn3Fk4EaBMDOCot6E74l/Ufm6++d4FpYkSc/ZC7Ny8y0AEFCa7URkiRmTpCRHwZGxV
	 qShGdo/SzPS9TBDWxQ7viw2XtvJ6YQ96KhmpWwNXFbXER09a80irv4LfiAmRPIbDnZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSrrqtyr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86760606A33A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSrrqtyr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C5591F000DA;
	Mon, 21 Dec 2026 10:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849088;
	bh=t9VnYAi4PYB9gnVWoCyGN0S3EhzkNvuPRS4UxQs58Sc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSrrqtyrMeirJrzy/Amgw4MH2Y28VgawrrnL2/F+PqL3Um8HjELzfy9txyIj1CH+y
	 tQDugxQbdj9njr09BY2M2mz6n022DWSs98fqyByqNcOB3YD1zjwWsI+s3Dlj5kBuPt
	 wPA/GUi4nutnyzeNIqKvtURRQyKwl5RsOfS3CG2L9deQEooWLqYU+8EPh1S1w+r+d1
	 pZMvH6qkLXdbFFF+KX+vsZzw3pOU/B+mODu6SEEEi7WolZefqsPtfC2B3tqKuEPqpS
	 WcIm3nETmBSAVMOduTzAvtlCtYg2dhN9Ob2KTWzswd10Mm/6ycXX/xfdXebjG+umvR
	 ua/srbDEEVJpw==
Message-ID: <sashiko-outbox-281481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/11] iio: frequency: admv1355: add automatic LO
 nulling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-admv1355-driver-v2-6-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
 <20261221-admv1355-driver-v2-6-c8e081967204@analog.com>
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
Date: Mon, 21 Dec 2026 10:31:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] iio: admv1355: admv1355_lon_restore() leaves stale auto LO
  nulling enabled
- [Medium] iio: admv1355: unprivileged in_temp0_input read triggers LO
  recalibration
- [Low] iio: admv1355: admv1355_run_lo_nulling() mutates LON regs on
  error unwind
--

commit 927071babf0420a46a2523e088e987ab739c9763
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add automatic LO nulling

This commit adds automatic LO nulling support via the
in_altvoltage0_calibbias_calibration attribute and re-runs it after
temperature reads when active.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> index 52c6a13e1a0d4..cd707ce06b8e6 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

[ ... ]

> @@ -646,6 +656,163 @@ static ssize_t admv1355_write_calibphase(struct iio=
_dev *indio_dev,
>  	return len;
>  }
> =20
> +static const unsigned int admv1355_lon_saved_regs[] =3D {
> +	ADMV1355_REG_POWER_DOWN,
> +	ADMV1355_REG_ADC_MUX,
> +};

[ ... ]

> +static const struct reg_sequence admv1355_lon_stop_seq[] =3D {
> +	{ ADMV1355_REG_ADC_LON_CTRL,
> +	  ADMV1355_LON_CURRENT_SEL_MSK | ADMV1355_ADC_RESET_MSK },
> +	{ ADMV1355_REG_LON_TAP, ADMV1355_LON_RESET_MSK },
> +	{ ADMV1355_REG_ADC_CTRL, 0x00 },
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
> +	/* Without new offsets, keep the previous ones selected */
> +	if (ret && !ret2)
> +		ret2 =3D regmap_write(st->regmap, ADMV1355_REG_LON_SELECT, select);
> +
> +	return ret ?: ret2;
> +}

[Severity: Low]
Should admv1355_run_lo_nulling() also save and restore
ADMV1355_REG_ADC_LON_CTRL and ADMV1355_REG_LON_TAP on failure, like
admv1355_read_temp() does?

If admv1355_lon_start() fails before writing ADMV1355_REG_LON_CURRENT,
admv1355_lon_stop_seq leaves ADMV1355_LON_CURRENT_SEL_MSK enabled
without ADMV1355_REG_LON_CURRENT configured, and mutates
ADMV1355_REG_LON_TAP.

> +
> +/*
> + * The ADC conversions also run the LO nulling loop, which loses the aut=
omatic
> + * LO nulling offsets when it is enabled. Run the automatic LO nulling a=
gain,
> + * if it is in use and still supported.
> + */
> +static int admv1355_lon_restore(struct admv1355_state *st)
> +{
> +	unsigned int val;
> +	int ret;
> +
> +	ret =3D regmap_read(st->regmap, ADMV1355_REG_LON_SELECT, &val);
> +	if (ret)
> +		return ret;
> +
> +	val &=3D ADMV1355_LON_EN_MSK | ADMV1355_LON_Q_SELECT_MSK |
> +	       ADMV1355_LON_I_SELECT_MSK;
> +	if (val !=3D ADMV1355_LON_EN_MSK)
> +		return 0;
> +
> +	if (admv1355_lon_check(st))
> +		return 0;
> +
> +	return admv1355_run_lo_nulling(st);
> +}

[Severity: Medium]
Does returning 0 here leave ADMV1355_LON_EN_MSK enabled with corrupted
offsets after a temperature read?

If automatic LO nulling is run at LO >=3D 12.5 GHz and the LO rate is then
lowered below 12.5 GHz via admv1355_write_lo_rate(), reading
in_temp0_input runs the shared ADC loop and wipes the internal automatic
offsets.

admv1355_lon_check() then fails and returns 0 without clearing
ADMV1355_LON_EN_MSK or switching ADMV1355_REG_LON_SELECT back to manual
offsets, leaving the mixer applying stale offsets from the temperature
conversion.

[ ... ]

> @@ -931,6 +1103,9 @@ static int admv1355_read_temp(struct admv1355_state =
*st, int *val)
>  	for (i =3D 0; i < ARRAY_SIZE(admv1355_temp_saved_regs) && !ret2; i++)
>  		ret2 =3D regmap_write(st->regmap, admv1355_temp_saved_regs[i],
>  				    saved[i]);
> +	/* Even if the conversion failed, as the ADC loop ran */
> +	if (!ret2)
> +		ret2 =3D admv1355_lon_restore(st);
>  	if (ret)
>  		return ret;
>  	if (ret2)

[Severity: Medium]
Can an unprivileged user trigger LO nulling recalibration by reading
in_temp0_input?

in_altvoltage0_calibbias_calibration is write-only (mode 0200), while
in_temp0_input is world-readable.  Once automatic LO nulling is active,
any local user reading in_temp0_input wipes the offsets and invokes
admv1355_run_lo_nulling().

That clears ADMV1355_REG_POWER_DOWN, taps the RF envelope detector, and
overwrites the admin-calibrated LO leakage offsets during live
transmission while holding st->lock across the settling delays.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-admv1355-d=
river-v2-0-c8e081967204@analog.com?part=3D6
