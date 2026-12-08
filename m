Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696919;
	b=jZq+OTOloJvMDWZoWLegJLwJF49diLtBlHatQUzVjXNlgdm+6Jyk43J4prDDhxaXpXmo
	 ZhHMkIJNBybWgqzWxXxKcu0bLn5yXLPEICVwnqSBa6d3CaVJOkY02wDPfzIhOAncTl7tZ
	 wOSXtiLrPvkFQxP6Y2nV7vY54YHBzj0Mdd0TTbtan07aaGFPQWYrYMBLl9zce+QphDcVx
	 sCnHk37MfADfdAw5H/rdCpvHbRW5xF5nNzfr2cnVIQEOj3rLkQ3XolQVNOWj5WSycxuLO
	 AVEO7dCyURyQkHWzCaFlL0tR3pIFC/+ZG5Yq+0Bm7ZgfTHiSIhtykiOlKeAqkon9EeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IrZa5CmgbGPZ2FWM9SYcc6bMKOWZdmNxyTC4vXvXYws=;
	b=d2HylRMYhAI0hE3/7ovOdZk1+BqDaWWXwutOobB4W6qbQ4VHvoOvJ5lFqWKBAfmwNZmZ
	 uDtpJG47xGKJLGld7c6QV2Gxw8CNOy3Nkf7UXxvEbz/0RweZDA3775cSziSZAIA+elzyk
	 P5SQH6bEd2LB+FN9xZK3IkhKeseLbMZe9fEZC5sGNPt0SdtuOPrIg+/l3XfOc3/SQ/e/F
	 PatTN4C70wg34Bzvx2+w0g7XevE8KTxBDPWhKi5WAl2S5RsXX1/cXcrYs7yr2WDWnR9jr
	 /sUivkLbOQvjVApTk62odSKdKNm+Qsd+NyEFScTVmU3ApWtxFLwNNDYE4xewA4/oWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GR8uKPyC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AB2606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GR8uKPyC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 765D31F00936;
	Tue,  8 Dec 2026 02:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696918;
	bh=IrZa5CmgbGPZ2FWM9SYcc6bMKOWZdmNxyTC4vXvXYws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GR8uKPyCYJQc3ZYbbnIGhQRSvZod7PIcI80doj7uNMliun7Kc7wX5zmPJRD5YZDvM
	 vcoYHAM0Mtq2nPcwceI86aLcbOOG4qaIbL6ozw6Dx6UHZwuS1FXcuoiibSzZbbfjzZ
	 eLZ9b5Qqub3r5epCcrpbnbtFuv7PD53MaxQkYWKLVZ7kNDoAIZ60y9HyKSHivc7gVu
	 pjUUqxkF0cjHYcU6Kt/01nL/6+8OgVXrrwwT5N3lGRNHrIp43IATrSFbe4wRH3jeqI
	 amOHM5Q0z1DPDp437F/JnJXHqdsz5x1fyFPvvNVs6Mo09dfN20WhuihldBg7ViW1wr
	 p5XWYDKNOqDlw==
Message-ID: <sashiko-outbox-255637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/11] iio: frequency: admv1355: add filter and gain LUT
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-admv1355-driver-v1-7-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-7-4d025b50725c@analog.com>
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
Date: Tue, 08 Dec 2026 02:28:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iio: admv1355: admv1355_filter_lut_off() does not restore
  automatic LO nulling
- [Medium] iio: admv1355: admv1355_gain_lut_off_seq omits clearing
  GAIN_LUT_EN
- [Medium] iio: admv1355: async LUT firmware upload races with
  admv1355_suspend()
- [Medium] iio: admv1355: missing rollback on SPI error in LUT enable
  functions
--

commit 9b25f7bc56d4c776f77b8c449be2bc952eef995a
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

iio: frequency: admv1355: add filter and gain LUT support

This commit adds support for loading the ADMV1355 filter and gain lookup
tables via the firmware upload interface and selecting or disabling LUT
presets through IIO attributes.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/adm=
v1355.c
> index 89e8e456e0970..ff9f805a6a687 100644
> --- a/drivers/iio/frequency/admv1355.c
> +++ b/drivers/iio/frequency/admv1355.c

[ ... ]

> @@ -447,6 +599,92 @@ static int admv1355_set_lo_filters(struct admv1355_s=
tate *st, u64 rate)

[ ... ]

> +static int admv1355_filter_lut_on(struct admv1355_state *st)
> +{

[ ... ]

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
> +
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

[Severity: Medium]
If a regmap write fails partway through admv1355_filter_lut_on(), should
the earlier register writes be rolled back?

If admv1355_rf_filters_direct() or regmap_multi_reg_write() fails, GPO_F
outputs remain enabled and the RF filters stay detached from direct
bypass, while st->filter_lut_en stays false.  Because
admv1355_filter_lut_off() returns early when !st->filter_lut_en, writing
-1 to filter_preset becomes a no-op and cannot restore direct mode.

admv1355_gain_lut_on() and admv1355_gain_lut_off() have the same issue
if admv1355_gain_lut_gpo_oe() or regmap_multi_reg_write() fails partway
through.

[ ... ]

> @@ -765,7 +1016,8 @@ static int admv1355_lon_restore(struct admv1355_stat=
e *st)
> =20
>  	val &=3D ADMV1355_LON_EN_MSK | ADMV1355_LON_Q_SELECT_MSK |
>  	       ADMV1355_LON_I_SELECT_MSK;
> -	if (val !=3D ADMV1355_LON_EN_MSK)
> +	/* Not in use, or the filter LUT controls the LO nulling offsets */
> +	if (val !=3D ADMV1355_LON_EN_MSK || st->filter_lut_en)
>  		return 0;

[Severity: Medium]
Does skipping admv1355_lon_restore() while st->filter_lut_en is set leave
automatic LO nulling corrupted once the filter LUT is disabled?

Reading in_temp0_input runs the ADC loop in admv1355_read_temp(), which
clobbers the internal automatic LO nulling offsets.  If automatic LO
nulling is enabled, the filter LUT is turned on, a temperature read runs,
and filter_preset is then set to -1, admv1355_filter_lut_off() returns to
direct mode with ADMV1355_REG_LON_SELECT still selecting those clobbered
offsets.

Tracking that a restore was deferred and calling admv1355_lon_restore()
in admv1355_filter_lut_off() after clearing st->filter_lut_en would
recalibrate them.

[ ... ]

> @@ -799,9 +1051,277 @@ static ssize_t admv1355_write_lon_calibration(stru=
ct iio_dev *indio_dev,
>  	return len;
>  }
> =20
> +static const struct reg_sequence admv1355_gain_lut_off_seq[] =3D {
> +	{ ADMV1355_REG_GAIN_LUT_BYPASS, ADMV1355_GAIN_LUT_BYPASS_EN_MSK },
> +	{ ADMV1355_REG_GAIN_LOAD_EN, 0x00 },
> +};

[Severity: Medium]
Should admv1355_gain_lut_off_seq also clear ADMV1355_REG_GAIN_LUT_EN to
0x00?

admv1355_gain_lut_on() sets ADMV1355_REG_GAIN_LUT_EN to 0x01, and
admv1355_filter_lut_off_seq clears ADMV1355_REG_FILTER_LUT_EN, but
ADMV1355_REG_GAIN_LUT_EN is never cleared back to 0x00.  Once the gain
LUT has been enabled once, it stays enabled in hardware even after
admv1355_gain_lut_off(), including while admv1355_gain_fwu_write()
rewrites the gain LUT registers and while a later admv1355_gain_lut_on()
reprograms the state machine.

[ ... ]

> @@ -1310,6 +1839,255 @@ static int admv1355_lo_clk_notifier(struct notifi=
er_block *nb,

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

[Severity: Medium]
Can admv1355_filter_fwu_write() and admv1355_gain_fwu_write() run SPI
transfers after admv1355_suspend() has powered down the chip and the SPI
controller has suspended?

fw_upload_start() queues fw_upload_main() on system_long_wq, which is not
freezable, and admv1355_suspend() does not mark the device suspended or
synchronize with in-flight firmware uploads:

CPU0                                kworker (system_long_wq)
admv1355_suspend()
  lock(&st->lock)
  gpiod_set_value_cansleep(..., 0)
  regmap_set_bits(...CHIP_PD_MSK)
  unlock(&st->lock)
spi_controller_suspend()
                                    fw_upload_main()
                                      admv1355_filter_fwu_write()
                                        lock(&st->lock)
                                        st->filter_lut_loaded =3D false
                                        regmap_write(...)
                                          <-- SPI transfer while suspended

The regmap writes then hit __spi_sync() on a suspended controller,
triggering a warning and -ESHUTDOWN, and leave st->filter_lut_loaded
cleared even if a LUT was previously loaded.  The same race affects
admv1355_gain_fwu_write().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-admv1355-d=
river-v1-0-4d025b50725c@analog.com?part=3D7
