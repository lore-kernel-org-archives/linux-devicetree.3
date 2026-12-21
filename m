Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849182;
	b=YJ+eTz6V8wkwTex/tNc8I3LLgf02kdSKIzIhpTNJ3y0SrhHqdt06KbS1w72c3AWlJNTO
	 ek0ErUa204lKOynKyEyiUCfjUQEaRsUhijJJs5E3ZLxWzymRS00zmKyc3Oo80odTjY4js
	 YYJoOd3zjMHd8Jyk4JjT08hH96cUa0xZt9wyNMSU4SK7urPmqMwkbE78w0ACV7uNJ/CVT
	 too4rsswlNHVx/UtoxZtxKjSNhCbqKlY6fgApQiM/k1VMNz4sRkg8gA1wYfeIELAin7gh
	 7MaCKYIPdhj4g1FJs/oNkI4im43Fiu0z0qJLlFxNu8tTfby15CIkfFNaLLi2iwZ+F9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849182;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=48Px6y0krTGLpY0nGB2gsmayxSktFk4rDoJf93vs/ic=;
	b=5Sgh5xDAcmusONM1cV+PXYuu/BKz940NPyzI8CjSuKhz0rah4ls7cZZ1KgHXC0tdy7Wa
	 /JmYM7SxkYbY1D+kNrk+jKA+FQEU/1vb8JPxpOmbUmYP3eSjVspKlKB9zZ0LheeZ/LQH0
	 IaryTOv3vA7AEgJAYhL1zO8d1JuwrnjNts6LBFa33Xb6gMEYgVPnjVf/+Xl48OOb6itN1
	 nVYpGkwcgOtsdwYKxYIL3G+kY2EsTczYlg6wT/Bz4kXGqfEzIeU9r0DUaSzp2LLPt/rKV
	 zrFQeBx/KsTgiziqBoqj8NTU+T+F/8xVJu6sgGS8v4elOrdCDP0AI40C8/SCGAj9LXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9j4+rer;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CA3606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9j4+rer
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67DB11F000D9;
	Mon, 21 Dec 2026 10:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849182;
	bh=48Px6y0krTGLpY0nGB2gsmayxSktFk4rDoJf93vs/ic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B9j4+rer67sIDLYokMhoTywzW9IHt2fydXuh0XlWNpqBVJwA14E/RFO1M+bWKthy+
	 i+big8RIjg/Hbo+/wrfnWNlM+iq4/G5U+hGr+gSMLwxwm0+vSMZSWNBWonkxYNrN9m
	 eESKt8ec2SW/WTKma4vqPYiLe2fBvqcNZ47nm3sX6bAiOmVOhZvkOT8Q8v29VTmp/1
	 QnIlRKihaPlU6X8qY22Ilew4vNng/1+FPhMl/HjIp+Q6njfO2GUkM+AmXVA4XaaDZS
	 yGai6eyZQ2V3pKLNYi+Sg2o35xWJ9m43uZRt+4XPtFv4d+cNsNTAz6OjbATcMXZv34
	 3d3ZhDtsn8fUw==
Message-ID: <sashiko-outbox-281485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/11] iio: frequency: admv1355: add filter and gain
 LUT support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-admv1355-driver-v2-7-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
 <20261221-admv1355-driver-v2-7-c8e081967204@analog.com>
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
Date: Mon, 21 Dec 2026 10:32:59 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] iio: admv1355: missing rollback on regmap failure in LUT
  enable functions
- [Medium] iio: admv1355: broken firmware upload cancellation and long
  lock hold on writes
- [Medium] iio: admv1355: async LUT firmware upload races with
  admv1355_suspend()
- [Medium] iio: admv1355: GPO_OE and RF filter mux switched while LUT is
  disabled
- [Low] iio: admv1355: commit message contradicts -EBUSY on frequency
  read with LUT
- [Low] iio: admv1355: admv1355_run_lo_nulling() returns -EINVAL instead
  of -EBUSY
- [Low] iio: admv1355: filter LUT enable does not update
  ADMV1355_REG_LON_SELECT
- [Low] iio: admv1355: cross-page filter preset switch applies
  intermediate LUT entry
--

commit 6839e31216256c96db46cb251ec26a6a51ee1d22
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add filter and gain LUT support

This commit adds support for the ADMV1355 filter and gain lookup tables,
loading them through the firmware upload interface and controlling them
via filter_preset and hardwaregain_preset sysfs attributes.

> While a LUT is enabled, the channel attributes of the settings it
> controls return the values applied by the LUT, read back from the
> device, and writing them, or running the automatic LO nulling for the
> filter LUT, returns -EBUSY.

[Severity: Low]
Does this match what admv1355_read_raw() does for IIO_CHAN_INFO_FREQUENCY?
When st->filter_lut_en is set, reading in_altvoltage0_frequency returns
-EBUSY rather than a readback value, even when an LO input clock keeps
updating st->lo_rate.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> index cd707ce06b8e6..dcfa547e9974f 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

[ ... ]

> @@ -453,6 +606,92 @@ static int admv1355_set_lo_filters(struct admv1355_s=
tate *st, u64 rate)
>  				  rate_mhz >=3D table->band_high_mhz);
>  }
> =20
> +static const struct reg_sequence admv1355_filter_lut_off_seq[] =3D {
> +	{ ADMV1355_REG_FILTER_LUT_EN, 0x00 },
> +	{ ADMV1355_REG_FILTER_LOAD_EN, 0x00 },
> +};

[ ... ]

> +static int admv1355_filter_lut_on(struct admv1355_state *st)
> +{
> +	const struct admv1355_lut_cfg *cfg =3D &st->filter_lut_cfg;
> +	const struct reg_sequence seq[] =3D {
> +		{ ADMV1355_REG_FILTER_SM_STEP, cfg->sm_step },
> +		{ ADMV1355_REG_FILTER_SM_START, cfg->sm_start_wrap },
> +		{ ADMV1355_REG_FILTER_SM_STOP, cfg->sm_stop },
> +		{ ADMV1355_REG_FILTER_LUT_MODE, cfg->mode },
> +		/* Restart the state machine from zero */
> +		{ ADMV1355_REG_FILTER_SM_RESET, 0x00 },
> +		{ ADMV1355_REG_FILTER_SM_RESET, 0x01 },
> +		{ ADMV1355_REG_FILTER_LOAD_EN, cfg->load_en },
> +		{ ADMV1355_REG_FILTER_LUT_EN, 0x01 },
> +	};
> +	int ret;
> +
> +	ret =3D regmap_update_bits(st->regmap, ADMV1355_REG_GPO_OE_L,
> +				 ADMV1355_GPO_F_OE_MSK, cfg->gpo_oe);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D admv1355_rf_filters_direct(st, false);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_multi_reg_write(st->regmap, seq, ARRAY_SIZE(seq));
> +	if (ret)
> +		return ret;
> +
> +	st->filter_lut_en =3D true;
> +
> +	return 0;
> +}

[Severity: Medium]
Can a mid-sequence SPI error here leave the hardware partially enabled while
st->filter_lut_en stays false?

If admv1355_rf_filters_direct() or regmap_multi_reg_write() fails, GPO_F
output enables, the RF filter bypass muxes, and FILTER_LOAD_EN are not
rolled back.  Writing -1 to filter_preset cannot recover because
admv1355_write_filter_preset() and admv1355_filter_lut_off() return early
when st->filter_lut_en is false.

admv1355_gain_lut_on() has the same issue: a failure after enabling GPO_G
outputs or GAIN_LUT_EN leaves st->gain_lut_en false, making
admv1355_gain_lut_off() a no-op and allowing firmware uploads to overwrite
LUT RAM while it is enabled in hardware.

> +/*
> + * Disable the filter LUT, so that the settings it controls follow their
> + * direct settings again.
> + */
> +static int admv1355_filter_lut_off(struct admv1355_state *st)
> +{
> +	int ret;
> +
> +	if (!st->filter_lut_en)
> +		return 0;
> +
> +	ret =3D regmap_multi_reg_write(st->regmap, admv1355_filter_lut_off_seq,
> +				     ARRAY_SIZE(admv1355_filter_lut_off_seq));
> +	if (ret)
> +		return ret;
> +
> +	ret =3D admv1355_rf_filters_direct(st, true);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_clear_bits(st->regmap, ADMV1355_REG_GPO_OE_L,
> +				ADMV1355_GPO_F_OE_MSK);
> +	if (ret)
> +		return ret;
> +
> +	st->filter_lut_en =3D false;
> +
> +	return 0;
> +}

[Severity: Medium]
Does switching GPO_OE and the RF filter muxes while the LUT is disabled
glitch the RF filter path and external GPO pins?

In admv1355_filter_lut_on(), GPO_F output enables are turned on and the RF
LPF/HPF bypass muxes are switched away from direct mode eight SPI writes
before ADMV1355_REG_FILTER_LUT_EN is set, and admv1355_filter_lut_off()
disables the LUT before restoring bypass and clearing GPO_F_OE.
admv1355_gain_lut_on() and admv1355_gain_lut_off() do the same with GPO_G
output enables around GAIN_LUT_EN and GAIN_LUT_BYPASS.

Enabling the LUT before switching the muxes and GPO output enables (and
reversing that order on disable) would avoid transiently exposing
uninitialized direct-register states onto the RF filters and GPO pins.

[ ... ]

> @@ -729,6 +977,10 @@ static int admv1355_run_lo_nulling(struct admv1355_s=
tate *st)
>  	if (ret)
>  		return ret;
> =20
> +	/* The filter LUT controls the RF band and the LO nulling offsets */
> +	if (st->filter_lut_en)
> +		return -EBUSY;
> +
>  	ret =3D regmap_read(st->regmap, ADMV1355_REG_RF_BAND_PHASE_Q, &val);

[Severity: Low]
Should st->filter_lut_en be checked before the st->lo_rate check in
admv1355_lon_check()?

When no LO input clock is present and no direct frequency has been written,
st->lo_rate is 0, so admv1355_lon_check() returns -EINVAL before reaching
this check instead of the documented -EBUSY.

> @@ -779,7 +1031,8 @@ static int admv1355_lon_restore(struct admv1355_stat=
e *st)
> =20
>  	val &=3D ADMV1355_LON_EN_MSK | ADMV1355_LON_Q_SELECT_MSK |
>  	       ADMV1355_LON_I_SELECT_MSK;
> -	if (val !=3D ADMV1355_LON_EN_MSK)
> +	/* Not in use, or the filter LUT controls the LO nulling offsets */
> +	if (val !=3D ADMV1355_LON_EN_MSK || st->filter_lut_en)
>  		return 0;

[Severity: Low]
Does ADMV1355_REG_FILTER_LUT_EN override ADMV1355_REG_LON_SELECT in
hardware?

admv1355_write_calibbias() clears ADMV1355_LON_EN_MSK and sets
ADMV1355_LON_I_SELECT_MSK | ADMV1355_LON_Q_SELECT_MSK to apply the
0x808/0x809 offsets, but admv1355_filter_lut_on() leaves
ADMV1355_REG_LON_SELECT untouched.  If silicon does not override it when
FILTER_LUT_EN is set, enabling the filter LUT after automatic LO nulling
keeps the automatic loop offsets active, and a temperature read while
st->filter_lut_en is set will corrupt them while admv1355_lon_restore()
skips restoration.

[ ... ]

> @@ -813,9 +1066,282 @@ static ssize_t admv1355_write_lon_calibration(stru=
ct iio_dev *indio_dev,

[ ... ]

> +static int admv1355_set_filter_preset(struct admv1355_state *st,
> +				      unsigned int preset)
> +{
> +	const struct reg_sequence seq[] =3D {
> +		{ ADMV1355_REG_FILTER_LUT_SELECT,
> +		  preset / ADMV1355_FILTER_LUT_PAGE_SIZE },
> +		{ ADMV1355_REG_FILTER_SPI_POINTER,
> +		  preset % ADMV1355_FILTER_LUT_PAGE_SIZE },
> +	};
> +	int ret;
> +
> +	if (!st->filter_lut_loaded)
> +		return -ENODATA;
> +
> +	/* While the LUT is enabled, the entry switch is immediate */
> +	ret =3D regmap_multi_reg_write(st->regmap, seq, ARRAY_SIZE(seq));

[Severity: Low]
When switching between filter LUT pages while the LUT is enabled in
SPI-pointer mode with load_en =3D=3D 0, does this transiently apply an
unintended LUT entry?

Because ADMV1355_REG_FILTER_LUT_SELECT and ADMV1355_REG_FILTER_SPI_POINTER
are written in two separate SPI transfers, switching from e.g. preset 5 to
preset 40 briefly selects preset 37 (new page, old pointer) until the
second transfer finishes.

[ ... ]

> @@ -1348,6 +1891,255 @@ static int admv1355_lo_clk_notifier(struct notifi=
er_block *nb,

[ ... ]

> +static enum fw_upload_err admv1355_filter_fwu_prepare(struct fw_upload *=
fwl,
> +						      const u8 *data, u32 size)
> +{
> +	const struct admv1355_filter_lut_fw *fw =3D (const void *)data;
> +	struct admv1355_state *st =3D fwl->dd_handle;
> +
> +	scoped_guard(mutex, &st->lock) {
> +		if (st->filter_lut_en)
> +			return FW_UPLOAD_ERR_BUSY;
> +
> +		st->filter_fwu_cancel =3D false;
> +	}

[ ... ]

> +static enum fw_upload_err admv1355_filter_fwu_write(struct fw_upload *fw=
l,
> +						    const u8 *data, u32 offset,
> +						    u32 size, u32 *written)
> +{
> +	const struct admv1355_filter_lut_fw *fw =3D (const void *)data;
> +	struct admv1355_state *st =3D fwl->dd_handle;
> +	unsigned int i, j;
> +	int ret;
> +
> +	if (offset)
> +		return FW_UPLOAD_ERR_INVALID_SIZE;
> +
> +	guard(mutex)(&st->lock);
> +
> +	if (st->filter_fwu_cancel)
> +		return FW_UPLOAD_ERR_CANCELED;
> +
> +	/* The LUT contents are only replaced while the LUT is disabled */
> +	if (st->filter_lut_en)
> +		return FW_UPLOAD_ERR_BUSY;
> +
> +	st->filter_lut_loaded =3D false;
> +
> +	for (i =3D 0; i < ADMV1355_FILTER_LUT_ENTRIES; i++) {
> +		for (j =3D 0; j < ADMV1355_FILTER_LUT_ENTRY_SIZE; j++) {
> +			if (j =3D=3D ADMV1355_FILTER_LUT_UNUSED)
> +				continue;
> +
> +			ret =3D regmap_write(st->regmap,
> +					   ADMV1355_REG_FILTER_LUT +
> +					   i * ADMV1355_FILTER_LUT_ENTRY_SIZE + j,
> +					   fw->entries[i][j]);
> +			if (ret)
> +				return FW_UPLOAD_ERR_RW_ERROR;
> +		}
> +	}

[ ... ]

> +static void admv1355_filter_fwu_cancel(struct fw_upload *fwl)
> +{
> +	struct admv1355_state *st =3D fwl->dd_handle;
> +
> +	guard(mutex)(&st->lock);
> +	st->filter_fwu_cancel =3D true;
> +}

[Severity: Medium]
Can firmware upload cancellation be lost before prepare() and blocked
during write()?

fw_upload_start() sets fwlp->progress to FW_UPLOAD_PROG_RECEIVING before
queuing fw_upload_main(), so a cancel request can run before
admv1355_filter_fwu_prepare() acquires st->lock:

CPU0 (userspace / unbind)         CPU1 (system_long_wq)
fw_upload_start()
  progress =3D RECEIVING
  queue_work(&fwlp->work)
cancel_store()
  lock(&fwlp->lock)
  admv1355_filter_fwu_cancel()
    st->filter_fwu_cancel =3D true
  unlock(&fwlp->lock)
                                  fw_upload_main()
                                    admv1355_filter_fwu_prepare()
                                      st->filter_fwu_cancel =3D false
                                      <-- cancel lost, upload proceeds

In addition, admv1355_filter_fwu_write() holds st->lock across all 768
synchronous spi_write() calls without chunking via offset and *written or
checking st->filter_fwu_cancel in the loop.  Because
admv1355_filter_fwu_cancel() acquires st->lock while cancel_store() or
firmware_upload_unregister() holds fwlp->lock, a cancel arriving during
write() cannot abort the transfer and stalls fwlp->lock readers and
unrelated st->lock callers until all 768 SPI writes finish.

admv1355_gain_fwu_prepare(), admv1355_gain_fwu_write(), and
admv1355_gain_fwu_cancel() have the same issues across 134 SPI writes.

[ ... ]

> @@ -1720,6 +2512,10 @@ static int admv1355_probe(struct spi_device *spi)
>  		admv1355_lo_clk_work(&st->lo_clk->work);
>  	}
> =20
> +	ret =3D admv1355_fwu_register(st, indio_dev);
> +	if (ret)
> +		return ret;
> +
>  	indio_dev->name =3D "admv1355";

[Severity: Medium]
Can an asynchronous LUT firmware upload race with admv1355_suspend()?

fw_upload_start() queues fw_upload_main() on system_long_wq, which is not
freezable, and admv1355_suspend() powers down the chip without tracking
suspended state or synchronizing with pending uploads:

kworker (system_long_wq)          PM suspend
fw_upload_main()
  admv1355_filter_fwu_prepare()
                                  admv1355_suspend()
                                    lock(&st->lock)
                                    power down chip
                                    unlock(&st->lock)
                                  suspend SPI controller
  admv1355_filter_fwu_write()
    lock(&st->lock)
    st->filter_lut_loaded =3D false
    regmap_write()                <-- __spi_sync() warns, -ESHUTDOWN

The same race applies to admv1355_gain_fwu_write().  Besides triggering
__spi_sync()'s suspend warning and failing with FW_UPLOAD_ERR_RW_ERROR,
clearing filter_lut_loaded or gain_lut_loaded before the loop invalidates
any previously loaded LUT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-admv1355-d=
river-v2-0-c8e081967204@analog.com?part=3D7
