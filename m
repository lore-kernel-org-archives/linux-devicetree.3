Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963267;
	b=Sr8SwezGT/EdSaLpZuhQ1lCVNCrYYSa70m8+/Ve2/98riROFiFWocTutR67Bd5CiLvfS
	 qAkrQw0/bUBMRHxkYuhLYyKWLDQRO1Yt8HaJPhJk3WsjOMADoFDIpczsCN771C9RNmpFS
	 vLraZlC5dWm/Foy33ysjEQsJBO4Po2FkU+KcXemGOEpiXoCCSqCe94ZKs7K1iMoHjXtm5
	 L9Yr9yGD1w53szbF9I/ZCsZro7Q/0Z8lpcq2KCIaBnfK+hhyuUDYPzBQ7d6oTd5ILaifB
	 78sa2q2nswDqqYImX8cNCrnpZgbBCZ3OqEv7EIwOYXLQCVtWSj0ZWs+dps3kPnQxfXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uHlFe+hzkCBS9qwKCofb7Efq8DRO9S4ZBQuLPl9WUrg=;
	b=t9CSHiBnaNPytxkMonzl2Z+/y9gmcEfycoEkSRC0ylxlCNk9AUpwG/p53fj2t0W+eldp
	 CuS6j6lee53pXOLymWaqb+Z+Pvc6PBhcISZash7qwcKMsOam77ZPDR8ikQrSHND6MpP5B
	 f7xVBjyl2nwG2sO9Eg4SP0Kwsh5HiDWI7cQ94QvYGbND1ypc48sHVUSg2UDuVLaTSZRCl
	 /3i2Vtzi2q9dL3bDPbJkyj8pyrBF80v55tHAQBrbF/LGgHv9NEclx/8p+JMbue52oFBcf
	 k7IrFzdVLy5w/gv3y2mhE8HLA19vMPdajE8N2byWkG4+tWO9WaqDz+8SP2oRFjdKkSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO4A6Y2D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66569606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 18:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO4A6Y2D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16BF81F000D9;
	Tue, 22 Dec 2026 18:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963267;
	bh=uHlFe+hzkCBS9qwKCofb7Efq8DRO9S4ZBQuLPl9WUrg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lO4A6Y2DawxoUq911CDPknq4gK3ajRUA22HTuxrU8zndgmtbXgUXY+5Cv8Xe5ISTX
	 EXd4KwyOQ9m8B/y3XbVquKH6KuzVugMOYJIuq5aMnT9u6zSz5kA77DscGltJgixcQR
	 gjJrcrCAwcey/1zRKH3ay+dXaJDPfryUien3l9BwcyFILOXCcYg7sHzO/fzf4rf2kV
	 DHO8Z9yaGNU9Dciso6gIYrPqmI55UcItdgmRzzh1YT+ltPMuuja1a2aR2PQgeCIJBO
	 ACE/0YeWS3GwkDqszohVGZZJ/mxqbKjnm5/4PJCJtln7Pgg2OsM9DGNgLBRWU6YWnp
	 cGruDTbyJANNg==
Message-ID: <sashiko-outbox-284787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] iio: adc: Add support for ADA4355 and similar
 ADCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marcelo Schmitt" <marcelo.schmitt@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <1dea198b957440a86489e1848600dd419bf87d74.1797961545.git.marcelo.schmitt@analog.com>
References: <cover.1797961545.git.marcelo.schmitt@analog.com>
 <1dea198b957440a86489e1848600dd419bf87d74.1797961545.git.marcelo.schmitt@analog.com>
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
Date: Tue, 22 Dec 2026 18:14:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] iio: adc: ada4355_setup() requests adi,lfp GPIO instead of
  adi,fsel-gpios
- [High] iio: adc: stack OOB write and wrong bulk type in
  ada4355_calibrate_prepare()
- [High] iio: adc: missing use_single_write in ada4355_regmap_config for
  bulk write
- [Medium] iio: adc: incomplete calibration error cleanup in ada4355
- [Medium] iio: adc: missing rollback on reset/calib error in
  ada4355_update_clock()
--

commit e762746eb1b8325c3ecf38d78dad6cac4e22a800
Author: Marcelo Schmitt <marcelo.schmitt@analog.com>

iio: adc: Add support for ADA4355 and similar ADCs

This commit adds an IIO ADC driver for the Analog Devices ADA4355 and
ADA4356 transimpedance receiver modules, using SPI for configuration and
an IIO backend for buffered LVDS data capture.

> diff --git a/drivers/iio/adc/ada4355.c b/drivers/iio/adc/ada4355.c
> new file mode 100644
> index 0000000000000..c4462f57ca26c
> --- /dev/null
> +++ b/drivers/iio/adc/ada4355.c

[ ... ]

> +static const struct regmap_config ada4355_regmap_config =3D {
> +	.reg_bits =3D 16,
> +	.val_bits =3D 8,
> +	.read_flag_mask =3D BIT(7),
> +};

[Severity: High]
Does ada4355_regmap_config need .use_single_write =3D true for
regmap_bulk_write() in ada4355_calibrate_prepare()?

Without it, regmap_bulk_write() issues a single multi-byte raw SPI write
with the 2-byte header [0x00, 0x19].  In the ADI AN-877 SPI protocol this
header encodes a 1-byte transfer (W1:W0 =3D 00), and in default MSB-first
mode multi-byte streaming decrements addresses rather than incrementing
them, so registers 0x1A..0x1C are not programmed and LVDS calibration
fails.  Setting .use_single_write =3D true (or using
regmap_multi_reg_write()) would split this into single-register writes.

[ ... ]

> +static int ada4355_calibrate_prepare(struct ada4355_state *st)
> +{
> +	unsigned int reg_vals[ADA4355_USER_PATT2_MSB_REG - ADA4355_USER_PATT1_L=
SB_REG];
> +	struct iio_backend_data_fmt data =3D {
> +		.enable =3D false,
> +	};
> +	int ret;
> +
> +	/*
> +	 * The channel spec already accounts for the 14-bit sample being left
> +	 * aligned in a 16-bit word, so the backend format conversion stays off
> +	 * both during and after the calibration.
> +	 */
> +	ret =3D iio_backend_data_format_set(st->back, 0, &data);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D ada4355_testmode_set(st, ADA4355_TEST_MODE_USER);
> +	if (ret)
> +		return ret;
> +
> +	reg_vals[0] =3D FIELD_GET(ADA4355_USER_PATT_LSB_MASK, ADA4355_CALIB_PAT=
TERN);
> +	reg_vals[1] =3D FIELD_GET(ADA4355_USER_PATT_MSB_MASK, ADA4355_CALIB_PAT=
TERN);
> +	reg_vals[2] =3D FIELD_GET(ADA4355_USER_PATT_LSB_MASK, ADA4355_CALIB_PAT=
TERN);
> +	reg_vals[3] =3D FIELD_GET(ADA4355_USER_PATT_MSB_MASK, ADA4355_CALIB_PAT=
TERN);
> +
> +	ret =3D regmap_bulk_write(st->regmap, ADA4355_USER_PATT1_LSB_REG, reg_v=
als,
> +				ARRAY_SIZE(reg_vals));
> +	if (ret)
> +		return ret;
> +
> +	return iio_backend_chan_enable(st->back, 0);
> +}

[Severity: High]
Can reg_vals[3] overflow the stack array here?

ADA4355_USER_PATT2_MSB_REG - ADA4355_USER_PATT1_LSB_REG is 3 (0x1C - 0x19),
so reg_vals[] only has three elements.  Writing reg_vals[3] overflows the
stack buffer by 4 bytes, and ARRAY_SIZE(reg_vals) is 3 so register 0x1C is
never written.

Because ada4355_regmap_config sets .val_bits =3D 8, regmap_bulk_write() also
copies val_count single-byte values directly from the buffer.  Passing an
unsigned int array sends raw bytes of reg_vals[0] instead of the four
pattern bytes; declaring reg_vals as a 4-element u8 array fixes both
issues.

> +
> +static int ada4355_calibrate_stop(struct ada4355_state *st)
> +{
> +	int ret;
> +
> +	ret =3D iio_backend_calibration_source_set(st->back, IIO_BACKEND_CALIB_=
SOURCE_NONE, 0);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D iio_backend_chan_disable(st->back, 0);
> +	if (ret)
> +		return ret;
> +
> +	return ada4355_testmode_set(st, ADA4355_TEST_MODE_OFF);
> +}

[Severity: Medium]
Could a calibration error leave the ADC stuck in ADA4355_TEST_MODE_USER or
the backend channel enabled?

In ada4355_calibrate_prepare(), if regmap_bulk_write() or
iio_backend_chan_enable() fails after ada4355_testmode_set(), the error
returns directly to ada4355_calibrate() without turning test mode back off.
Similarly, an early return in ada4355_calibrate_stop() skips disabling the
backend channel or clearing test mode.

When triggered during a runtime sampling frequency change in
ada4355_update_clock(), the device stays registered while outputting test
patterns instead of conversion samples.

[ ... ]

> +static int ada4355_update_clock(struct ada4355_state *st, long r_clk)
> +{
> +	unsigned long sample_rate;
> +	int ret;
> +
> +	/* Avoid unnecessary calibration if the clock won't change. */
> +	sample_rate =3D clk_get_rate(st->clk);
> +	if (sample_rate =3D=3D r_clk)
> +		return 0;
> +
> +	guard(mutex)(&st->lock);
> +
> +	ret =3D clk_set_rate(st->clk, r_clk);
> +	if (ret)
> +		return ret;
> +
> +	fsleep(ADA4355_DCS_RELOCK_US);
> +
> +	/*
> +	 * Changing the rate under the running state machine counts as clock
> +	 * instability, so put the digital side back into a known state.
> +	 */
> +	ret =3D ada4355_digital_reset(st);
> +	if (ret)
> +		return ret;
> +
> +	if (iio_backend_has_caps(st->back, IIO_BACKEND_CAP_CALIBRATION))
> +		return ada4355_calibrate(st);
> +
> +	return 0;
> +}

[Severity: Medium]
Should ada4355_update_clock() roll st->clk back to sample_rate if
ada4355_digital_reset() or ada4355_calibrate() fails?

Leaving st->clk at r_clk leaves the ADC uncalibrated at the new rate,
causes IIO_CHAN_INFO_SAMP_FREQ reads to report the failed rate as active,
and makes any retry of r_clk hit the sample_rate =3D=3D r_clk early return =
and
silently succeed without resetting or calibrating the link.

[ ... ]

> +	gpio_lfp =3D devm_gpiod_get(dev, "adi,lfp", GPIOD_OUT_LOW);
> +	if (IS_ERR(gpio_lfp))
> +		return dev_err_probe(dev, PTR_ERR(gpio_lfp),
> +				     "Failed to find adi,lfp-gpios\n");

[Severity: High]
Isn't this GPIO named "adi,fsel" in the binding?

Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml defines and
requires adi,fsel-gpios (with unevaluatedProperties: false), so
ada4355_probe() will fail with -ENOENT on any schema-compliant devicetree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797961545.gi=
t.marcelo.schmitt@analog.com?part=3D5
