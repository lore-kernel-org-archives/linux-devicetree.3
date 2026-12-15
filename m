Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294310;
	b=N3fJojQhvrcd10DwxgA///Qlzj03gDfSw1LKjV5J5oHkCB1XqXysluIyBFqwUMgU16Hw
	 4ADJFeFt5+xzWt0mtbdTs3W6IeJTTj3u5xQE2ZdHsajdG3fQr0mteDtZedpigHxvDv9fx
	 l8N61DKaqDASGvs1NWJeaIL17hEgLQpUXsVdKk8AgQ8Hl466h+rnnwjMjW/J05vQXvnaF
	 TtfJDmHFlsF1m8UU+0evl2qJ4Jao7M58Hqxz7H7UHcj5O8oD5mywWScydSHRFsrOXJQYA
	 ZMS0fkPk/Xd0+7rHwvqDloUIHm7NzCNlxixMXd3x5iST5f+2h5hbZd4Yv0mKhY4zGcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=weMMdbotqJId8XPiYjCSb5GEbDW38HnPaSdyZwInyVU=;
	b=xijbXxIN8oa69JNNVokKE4BRV5qh2iIGIzIbfQBFe3TtKbzuHIsv6L1uVmLhPx+i20GG
	 MUI46oC8/YnhhZzWD2YhKQtyWbUczTQWe8/prWreQkY9ucxHzb80EYXMuLnXv99392bDF
	 qfoKvkw3lyKlcLGhdCE8sMACUqKYZZE+fKd2aSlUQQLaw22mHSOgBrxjzuySVs3wcDqRV
	 vDgkfHhPVxHKWdhPkB3Br7ECJRBTdPxz2Ew9+wm+ghXkXBn22BqLl53cOON7nM5cxKyqq
	 FYA2+uLTMIXnlKAyWi1/O4ZErGbDzZDyLdXDpwmE5DNA4Mo6ZFa9uTUO8Et0E5K2/ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jF/aGert";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11046606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jF/aGert
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4F191F01565;
	Tue, 15 Dec 2026 00:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294309;
	bh=weMMdbotqJId8XPiYjCSb5GEbDW38HnPaSdyZwInyVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jF/aGert+QD0z20w+gjIdYO728lu00IvVkj2JVwb21HXTbHrvh2CS5LGWuWDyI7La
	 W9apliGNRiXm1aXlJsgLXtj5Iw8q0IJBGQ7bb7xXsK+6Kd+T+G1O5k3Bk/W0icLQn4
	 GjEDO2BKjFct8VQMPg7kmZDq+Nz9zk0O7NeehSKrvQJqY2Ykx5ieBavVUzWrSngj3l
	 PSp+rBbb3eSGOKBjxfIqoktabxwffQrn0nunxhgSSgIfN7pKiiDLEQv/aB4XIddvxc
	 h5aAXEAqlItGBplWCzpWvwNUaEhJ8bB45pTuplqbZRCxzA1tM5SZv3VhkqM4pT4ehT
	 ZfOkPMEQB5S3g==
Message-ID: <sashiko-outbox-269701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] iio: accel: add a driver for the Bosch BMA530
 and BMA580
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haipeng Lin" <jimmie.lin@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-b4-bma530-v2-2-b309a8948973@gmail.com>
References: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
 <20261214-b4-bma530-v2-2-b309a8948973@gmail.com>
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
Date: Tue, 15 Dec 2026 00:25:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: accel: bma530: bma530_set_config() leaves sensor
  disabled on error
- [Medium] iio: accel: bma530: missing data->lock in bma530_read_raw()
  register reads
--

commit ad114178824c4f125d7d0b384e10642432bc0d3f
Author: Haipeng Lin <jimmie.lin@gmail.com>

iio: accel: add a driver for the Bosch BMA530 and BMA580

This commit adds an I2C IIO driver for the Bosch BMA530 and BMA580
triaxial accelerometers with on-demand acceleration and temperature
reads, configurable scale and sampling frequency, and mount matrix
support.

> diff --git a/drivers/iio/accel/bma530.c b/drivers/iio/accel/bma530.c
> new file mode 100644
> index 0000000000000..83192ff5f2c8d
> --- /dev/null
> +++ b/drivers/iio/accel/bma530.c
> @@ -0,0 +1,589 @@

[ ... ]

> +static int bma530_set_config(struct bma530_data *data, u8 odr, u8 range)
> +{
> +	unsigned int status;
> +	int ret;
> +
> +	/* The accelerometer must be disabled while it is being configured. */
> +	ret =3D bma530_set_enabled(data, false);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_write(data->regmap, BMA530_REG_ACC_CONF_1,
> +			   BMA530_POWER_MODE_HPM |
> +			   FIELD_PREP(BMA530_ACC_BWP, BMA530_ACC_BWP_NORMAL) |
> +			   FIELD_PREP(BMA530_ACC_ODR, odr));
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_update_bits(data->regmap, BMA530_REG_ACC_CONF_2,
> +				 BMA530_ACC_RANGE,
> +				 FIELD_PREP(BMA530_ACC_RANGE, range));
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_read(data->regmap, BMA530_REG_CONFIG_STATUS, &status);
> +	if (ret)
> +		return ret;
> +	if (status & BMA530_ACC_CONF_ERR)
> +		return -EINVAL;
> +
> +	ret =3D bma530_set_enabled(data, true);
> +	if (ret)
> +		return ret;
> +
> +	data->odr =3D odr;
> +	data->range =3D range;
> +
> +	return 0;
> +}

[Severity: Medium]
Does bma530_set_config() leave the accelerometer disabled if an
intermediate register transfer fails or BMA530_ACC_CONF_ERR is set?

When called from bma530_write_raw(), any error return after
bma530_set_enabled(data, false) skips re-enabling the sensor, so later
raw acceleration reads poll until -ETIMEDOUT or return stale samples.
A mid-sequence failure also leaves BMA530_REG_ACC_CONF_1 or
BMA530_REG_ACC_CONF_2 out of sync with cached data->odr and
data->range, which bma530_read_raw() queries directly from hardware.

Restoring the previous configuration and re-enabling the sensor on
error paths would keep hardware and cached state consistent.

[ ... ]

> +static int bma530_read_raw(struct iio_dev *indio_dev,
> +			   struct iio_chan_spec const *chan,
> +			   int *val, int *val2, long mask)
> +{
> +	struct bma530_data *data =3D iio_priv(indio_dev);
> +	unsigned int regval;
> +	int ret;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW: {
> +		if (chan->type =3D=3D IIO_TEMP)
> +			return bma530_read_temp(data, val);
> +
> +		guard(mutex)(&data->lock);
> +		return bma530_read_accel(data, chan->address, val);
> +	}
> +	case IIO_CHAN_INFO_OFFSET:
> +		*val =3D BMA530_TEMP_OFFSET;
> +		return IIO_VAL_INT;
> +	case IIO_CHAN_INFO_SCALE:
> +		if (chan->type =3D=3D IIO_TEMP) {
> +			*val =3D MILLIDEGREE_PER_DEGREE;
> +			return IIO_VAL_INT;
> +		}
> +		ret =3D regmap_read(data->regmap, BMA530_REG_ACC_CONF_2, &regval);
> +		if (ret)
> +			return ret;
> +		regval =3D FIELD_GET(BMA530_ACC_RANGE, regval);
> +		*val =3D bma530_scale_table[regval][0];
> +		*val2 =3D bma530_scale_table[regval][1];
> +		return IIO_VAL_INT_PLUS_NANO;
> +	case IIO_CHAN_INFO_SAMP_FREQ:
> +		ret =3D regmap_read(data->regmap, BMA530_REG_ACC_CONF_1, &regval);
> +		if (ret)
> +			return ret;
> +		regval =3D FIELD_GET(BMA530_ACC_ODR, regval);
> +		if (regval < BMA530_ODR_MIN ||
> +		    regval >=3D BMA530_ODR_MIN + ARRAY_SIZE(bma530_odr_table))
> +			return -EINVAL;
> +		regval -=3D BMA530_ODR_MIN;
> +		*val =3D bma530_odr_table[regval][0];
> +		*val2 =3D bma530_odr_table[regval][1];
> +		return IIO_VAL_INT_PLUS_MICRO;
> +	default:
> +		return -EINVAL;
> +	}
> +}

[Severity: Medium]
Should the IIO_TEMP, IIO_CHAN_INFO_SCALE, and IIO_CHAN_INFO_SAMP_FREQ
branches of bma530_read_raw() also hold data->lock?

iio_read_channel_info() calls read_raw() without a driver lock, and
regmap only serializes individual bus transactions.  A concurrent read
can interleave with bma530_write_raw() -> bma530_set_config():

CPU0                                CPU1
bma530_write_raw()
  guard(mutex)(&data->lock)
  bma530_set_config()
    bma530_set_enabled(..., false)
    regmap_write(...ACC_CONF_1...)
                                    bma530_read_raw()
                                      regmap_read(...ACC_CONF_1...)
                                        <-- uncommitted ODR value
    regmap_read(...CONFIG_STATUS...)
    bma530_set_enabled(..., true)

A concurrent IIO_TEMP read can likewise hit BMA530_TEMP_DATA_INVALID
(-EAGAIN) while the sensor is disabled, and these unlocked paths can
also race with bma530_resume() during I2C interface re-selection, the
bma530_wake() delay, and register restoration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-bma530-=
v2-0-b309a8948973@gmail.com?part=3D2
