Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574379;
	b=STAV0/pXKJZM3L6UnOi+vydxiSge1hX9IVXjf2Dg+G2g7B2EQpGp5AmRaqKxKD9gZCeV
	 xrMAWXw5sELQb9D19OPggUr3EtAfOz/6h8phBeJk18IBGFWLAzFtuCb4+eBnxvyRoIZ94
	 a9d9YAQ0yrY5O9AnKdSz+fyJLfDr1Syzuatz7QqdAYPwBYamPVR3uZJsHGx1JnYbgXn0F
	 TC5KaOMXYii0BnxFosGp4D0soJ1yb3nTRLt4WYT5kavIcDUBzzC1fHiwICHp30iFeT8n8
	 aXiyK/dUTeIOLh2WnRaZCYbe9PlIUAAj1k4mPhXAtYKAnQSu8l4ezPIQzsEi5+aIikA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=an5TE7NNQBJGRVRJcY7jqE7qoyk7D4dxyzuOKS56WjE=;
	b=sP4hkBkwwmCC6QFV1cMiTRyiKEoShwXxyxWMjn3x8uSE7H/Cv3Ma0GxGxPYEZw8HpWpz
	 uSe0IB5HrKEzTYWdyfFJ4vCyE0QODQJfEoL3Db6ppQhwFlO2O/wIl00313pXnyisJ71Xr
	 G++jIm4oQ484uP40OUa8MdrgWXAJx5csEijri1Yasv2JTzml9K1abzr0WRQlWRXTHZ5bk
	 pV+o8t4ENbZnEbU1hMIUxfb1td5elgBNOFeho9Wi7FCyu4XFqRqq3xiEdcKUVtMFKEQyU
	 c0au8p7GZjni1yXPQZUbkyQ437GyY5CkLwMh1jYVXvg3h28GT/qtcp/iH0oLKgoO3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFbRwxdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E40F606A68A
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFbRwxdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2F931F000E4;
	Tue, 29 Dec 2026 19:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574379;
	bh=an5TE7NNQBJGRVRJcY7jqE7qoyk7D4dxyzuOKS56WjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DFbRwxdhJ+U3u1TFNPSn8dDoF6JMt4PLcbOW+cEX6al4xi16pLa7/dLBuqv9LchgI
	 zUMwl98AY38w6jBD1gUulV1Xv5uXsA988vNVsCHGO6/CHmZvpykqYOYKDI0LVJyvgA
	 Xkbjan02GKAUnc+Itl7TE5KCdUSICZz2gTbPWMGNDJo2r901E+yw9TFSKIkU4AXI6A
	 qrq4EcZthupD/w/iOAYLmFODvLWfZIObsppYb3R+SCBb5GUNTpmROdbvnxCKAMuyMG
	 vHoPyXi75tPRJV9YS2c2WzoCXcoSTm7EKTtbmtO2+f0892yBy5zQCnAfKH4tOQR66N
	 xaMfW8CtSHqJQ==
Message-ID: <sashiko-outbox-292041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] iio: adc: Add support for ADA4355 and similar
 ADCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marcelo Schmitt" <marcelo.schmitt@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <1090e6ba282b2244e70fdca9cde3493ec0a51e4f.1798572990.git.marcelo.schmitt@analog.com>
References: <cover.1798572990.git.marcelo.schmitt@analog.com>
 <1090e6ba282b2244e70fdca9cde3493ec0a51e4f.1798572990.git.marcelo.schmitt@analog.com>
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
Date: Tue, 29 Dec 2026 19:59:38 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] iio: adc: ada4355_setup() uses non-forced regmap_set_bits()
  on transfer reg
- [Medium] iio: adc: ada4355_probe() enables sample clock before power
  supplies
- [Medium] iio: adc: ada4355_setup() leaves adi,vld-en GPIO high on
  error or removal
- [Medium] iio: adc: ada4355_set_scale() in-place bitmap mutation causes
  OOB read
- [Low] iio: adc: ada4355_calibrate_stop_unprepare() discards backend
  errors
- [Low] iio: adc: redundant non-NULL check on gpio_vld_en in
  ada4355_setup()
- [Low] iio: adc: ada4355_setup() glitches adi,vld-en GPIO and has dead
  NULL check
--

commit a67b7431d0572227c812c4a3e145883ad698c988
Author: Marcelo Schmitt <marcelo.schmitt@analog.com>

iio: adc: Add support for ADA4355 and similar ADCs

This commit adds an IIO ADC driver for the Analog Devices ADA4355 and
ADA4356 current-to-bits receiver modules, supporting SPI configuration,
debugfs register access, and buffered data capture through the IIO backend
framework.

> diff --git a/drivers/iio/adc/ada4355.c b/drivers/iio/adc/ada4355.c
> new file mode 100644
> index 0000000000000..b2eba000f6a26
> --- /dev/null
> +++ b/drivers/iio/adc/ada4355.c

[ ... ]

> +static int ada4355_set_scale(struct ada4355_state *st, int val, int val2)
> +{
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	for (unsigned long gsel =3D 0; gsel < st->scale_tb_size; gsel++) {
> +		if (st->scale_tb[gsel][0] !=3D val || st->scale_tb[gsel][1] !=3D val2)
> +			continue;
> +
> +		ret =3D gpiod_multi_set_value_cansleep(st->gsel, &gsel);
> +		if (ret)
> +			return ret;
> +
> +		st->scale_idx =3D gsel;
> +		return 0;
> +	}
> +
> +	return -EINVAL;
> +}

[Severity: Medium]
Can passing &gsel to gpiod_multi_set_value_cansleep() corrupt st->scale_idx
and cause an out-of-bounds read in ada4355_get_scale()?

When adi,gsel-gpios starts at hardware GPIO offset 0 of a gpiochip and at
least one pin is active-low, gpiolib mutates the caller's value_bitmap in
place:

drivers/gpio/gpiolib.c:gpiod_set_array_value_complex() {
	...
	if (!raw && !bitmap_empty(array_info->invert_mask, array_size))
		bitmap_xor(value_bitmap, value_bitmap,
			   array_info->invert_mask, array_size);
	...
}

For example, if GSEL0 is active-low and gsel is 2 (ADA4355_TZ2), gsel is
flipped to 3 and stored in st->scale_idx.  A later read of in_current_scale
then indexes st->scale_tb[3] past the 3-entry table.  Passing a local copy =
of
gsel to gpiod_multi_set_value_cansleep() avoids the mutation.

[ ... ]

> +static int ada4355_calibrate_stop_unprepare(struct ada4355_state *st)
> +{
> +	int ret;
> +
> +	/*
> +	 * Proceed even on error, so backend channel disable is not skkiped and
> +	 * device output is not left on test mode.
> +	 */
> +	ret =3D iio_backend_calibration_source_set(st->back, IIO_BACKEND_CALIB_=
SOURCE_NONE, 0);
> +	if (ret)
> +		dev_err(&st->spi->dev, "calib source set error: %d\n", ret);
> +
> +	ret =3D iio_backend_chan_disable(st->back, 0);
> +	if (ret)
> +		dev_err(&st->spi->dev, "backend chan disable error: %d\n", ret);
> +
> +	return ada4355_calibrate_unprepare(st);
> +}

[Severity: Low]
Does ada4355_calibrate_stop_unprepare() discard errors from
iio_backend_calibration_source_set() and iio_backend_chan_disable()?

If either backend teardown call fails while ada4355_calibrate_unprepare()
succeeds, ada4355_calibrate() returns 0 to ada4355_probe() or
ada4355_update_clock() even though backend channel 0 may still be enabled or
the calibration source mask may still be set.  Preserving and returning the
first non-zero error across all three steps keeps the full teardown while
propagating the failure.

[ ... ]

> +static int ada4355_setup(struct ada4355_state *st,
> +			 struct ada4355_chip_info const *chip_info)
> +{
> +	struct device *dev =3D &st->spi->dev;
> +	struct gpio_desc *gpio_vld_en;
> +	struct gpio_desc *gpio_fsel;
> +	unsigned int id;
> +	int ret;
> +
> +	gpio_vld_en =3D devm_gpiod_get(dev, "adi,vld-en", GPIOD_OUT_LOW);
> +	if (IS_ERR(gpio_vld_en))
> +		return dev_err_probe(dev, PTR_ERR(gpio_vld_en),
> +				     "Failed to find adi,vld-en-gpios\n");
> +
> +	if (gpio_vld_en) {

[Severity: Low]
Is the if (gpio_vld_en) check redundant here?  devm_gpiod_get() is
non-optional and returns either a valid descriptor or an ERR_PTR(), never
NULL, so the branch is always taken and makes adi,vld-en-gpios look optional
when it is required.

> +		gpiod_set_value_cansleep(gpio_vld_en, 1);
> +		fsleep(1000);
> +	}

[Severity: Medium]
Should a devm cleanup action drive gpio_vld_en back low on probe failure or
device removal?

devm_gpiod_release() only frees the descriptor without changing the pin
state, so on a later probe error (such as -EPROBE_DEFER from
devm_iio_backend_get()) or driver unbind, VLDEN stays driven high even after
the vcc, vea, and ved regulators are disabled.

[Severity: Low]
Can requesting gpio_vld_en with GPIOD_OUT_LOW and immediately setting it to=
 1
with no delay produce an unintended low pulse on VLDEN?

Because ada4355_setup() runs before devm_iio_backend_get(), a deferred probe
retry re-enters ada4355_setup() with VLDEN already high and briefly glitches
it low.  Requesting the pin with GPIOD_OUT_HIGH (or adding a discharge delay
if a power cycle is intended) avoids the uncontrolled pulse.

[ ... ]

> +	ret =3D regmap_update_bits(st->regmap, ADA4355_SERIAL_OUT_DATA_CNTRL_RE=
G,
> +				 ADA4355_SERIAL_OUT_LANE_MODE_MASK,
> +				 FIELD_PREP(ADA4355_SERIAL_OUT_LANE_MODE_MASK,
> +					    ADA4355_DDR_TWO_LANE_BITWISE));
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_set_bits(st->regmap, ADA4355_TRANSFER_REG,
> +			      ADA4355_TRANSFER_OVERRIDE);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_write(st->regmap, ADA4355_OUTPUT_MODE_REG,
> +			   ADA4355_OUTPUT_MODE_TWOSCOMP);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_write(st->regmap, ADA4355_RESOLUTION_SAMPLE_RATE_REG,
> +			    ADA4355_125MSPS);
> +}

[Severity: Medium]
Should ADA4355_TRANSFER_REG be written with regmap_write() or
regmap_write_bits() instead of regmap_set_bits()?

regmap_set_bits() passes force =3D false to regmap_update_bits_base(), so
_regmap_update_bits() reads register 0xFF first and skips the SPI write if
bit 0 already reads back as 1, leaving the lane-mode update in
ADA4355_SERIAL_OUT_DATA_CNTRL_REG unlatched.

Also, ADA4355_OUTPUT_MODE_REG and ADA4355_RESOLUTION_SAMPLE_RATE_REG are
written after ADA4355_TRANSFER_REG without a subsequent transfer write,
unlike ad9467_outputmode_set() which writes 0xFF after 0x14; do those
registers also need the transfer strobe?

[ ... ]

> +	st->clk =3D devm_clk_get_enabled(dev, NULL);
> +	if (IS_ERR(st->clk))
> +		return PTR_ERR(st->clk);
> +
> +	indio_dev->name =3D chip_info->name;
> +	indio_dev->channels =3D &ada4355_channel;
> +	indio_dev->num_channels =3D 1;
> +	indio_dev->info =3D &ada4355_iio_info;
> +
> +	ret =3D devm_regulator_get_enable(dev, "vcc");
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "failed to get vcc supply\n");
> +
> +	ret =3D devm_regulator_get_enable_optional(dev, "vea");
> +	if (ret < 0 && ret !=3D -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to enable vea supply\n");
> +
> +	ret =3D devm_regulator_get_enable_optional(dev, "ved");
> +	if (ret < 0 && ret !=3D -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to enable ved supply\n");

[Severity: Medium]
Does enabling st->clk before the vcc, vea, and ved regulators drive the
sample clock into an unpowered ADA4355?

Because devm unwinds in LIFO order, probe failure or driver unbind also
disables the power supplies while the clock is still running.  Acquiring and
enabling the regulators before devm_clk_get_enabled() orders both bring-up
and teardown safely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798572990.gi=
t.marcelo.schmitt@analog.com?part=3D5
