Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948978;
	b=3Qjo+SKCEs0s1ReaRwrOIymrauuqnW7ZqRaPfp+9ONX/EJxPIMLczoBlSiUBCv/h9B8X
	 f5yzvHXQ4twVqlFsjOjJYaCdfdYCJJ7cIzVeYFf9e26YRbetwRpqpTVTpo/t6o/jMv1az
	 AYihS3orfkRkv4nVM2+n3dxlrTjq1qCUFpzpOUtKxRhpOdBCaVOPWwtiot0Xq4L5iFQXd
	 dr4BVNF8vPCx/MS50nnYMJrcCnKsyzXbeO9BHItkjY0Nxxw7jp8qfGc89jNjayBePWFp3
	 u76TTVvbdF5KXCs7wQULoBEkvE8oPgs3vSVrKkwlcJT4vUQAxJqgL1lJRBDQn++74lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gOJ8kyCW6McAhHIemaQG7uurh6fS+YhvEXr2K0/m5VE=;
	b=nG9X8IBWr7t/2VmUTV4ekfvW1jaRpDERx8oCoggtbjTN4b2e08Du+NpsosJfyo7wBc/2
	 1BzfdOe245x53/cc4FdG08iBxHJtcB6DKunA/Ht9lNaIHef+ISts7r6l8+QOksMmM32X6
	 vxivdQbBg5B8vGjzmIqwK8txd/o6ThRGiRyxLGaDucLbv70NFiBJ49WF3dws7EVnu2UVv
	 4O90aKEt08YYtvkk/yzPtrKxOIxmPsAW9naUz1WhNC3zrMTpbzTNyeyHlswM8AfqJ4QH5
	 HCmDlYcSmP56oFqAzOxdYhNOHO5rcRCJMz6pktkg91IRXaOR5PtVxKhEOvoqqMd2exg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXCZg3EI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4F7606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXCZg3EI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17211F000DA;
	Tue, 22 Dec 2026 14:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797948977;
	bh=gOJ8kyCW6McAhHIemaQG7uurh6fS+YhvEXr2K0/m5VE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dXCZg3EI79CG+c/AmXhv83kCq/94805fvDuS4JObTLd4YVc+QD6144jUPfTd333fp
	 Q5ezbvefDCy9zwgXVyCp+1nCphUV2JylP1QIa1t0n9/tRAG3a6lybeOGbQ4dX+4Fuu
	 Cya1yFTZI83gy4HTtQNZBNRfvVyXGZixSDpM5WJ7+Pz9r7vDIiWKXaMgeA/SdvcI0w
	 nspMomNaKqDgzCJ9c9Fh50rSnbK9R9TT1oYUj3yR8G1n1RyxzcWkM1OHgJ8jgGTBS/
	 4FaAMaW16nj2yKxvB8RHA+LXCkJ4pvaMvhc+iess0E/wsqjtJWXwgSO7X/VMO/I4q6
	 lsrIrQplt6nzw==
Message-ID: <sashiko-outbox-284450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iio: magnetometer: Add Bosch BMM350 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <893553c2247f0de388dc73965b76af5e66c047ee.1797947225.git.me@jakkapong.dev>
References: <cover.1797947225.git.me@jakkapong.dev>
 <893553c2247f0de388dc73965b76af5e66c047ee.1797947225.git.me@jakkapong.dev>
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
Date: Tue, 22 Dec 2026 14:16:17 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] iio: bmm350: bmm350_resume() skips chip reinitialization
  after power loss
- [Medium] iio: bmm350: missing PMU_CMD_UPD_OAE commit and staging
  register read
- [Low] iio: bmm350: use pm_sleep_ptr() for bmm350_pm_ops in
  bmm350_driver
- [Low] iio: bmm350: ignored regmap_config.max_raw_read and unchecked
  rx_buf read size
- [Low] iio: bmm350: signed 64-bit multiplication overflow in
  bmm350_q16_div()
--

commit 4cabedabab886969967093872f614697bcfd5fac
Author: Jakkapong Saksrisuwan <me@jakkapong.dev>

iio: magnetometer: Add Bosch BMM350 driver

This commit adds an IIO driver for the Bosch BMM350 three-axis magnetometer
over I2C with a custom regmap bus, OTP calibration loading, fixed-point
compensation, and direct channel reads.

> diff --git a/drivers/iio/magnetometer/bmm350.c b/drivers/iio/magnetometer=
/bmm350.c
> new file mode 100644
> index 0000000000000..d83e9d08c8130
> --- /dev/null
> +++ b/drivers/iio/magnetometer/bmm350.c

[ ... ]

> +	msgs[1].len =3D val_size + BMM350_DUMMY_BYTES;
> +	msgs[1].buf =3D data->rx_buf;

[ ... ]

> +static const struct regmap_bus bmm350_regmap_bus =3D {
> +	.read =3D bmm350_regmap_i2c_read,
> +	.write =3D bmm350_regmap_i2c_write,
> +};
> +
> +static const struct regmap_config bmm350_regmap_config =3D {
> +	.reg_bits =3D 8,
> +	.val_bits =3D 8,
> +	.max_register =3D BMM350_REG_CMD,
> +	.max_raw_read =3D BMM350_MAX_DATA_LEN,
> +};

[Severity: Low]
Is .max_raw_read in bmm350_regmap_config ignored here?  In __regmap_init(),
when a regmap_bus is provided, map->max_raw_read is copied only from
bus->max_raw_read, leaving it at 0 (unlimited) instead of chunking reads to
BMM350_MAX_DATA_LEN.

Because bmm350_regmap_i2c_read() also does not check val_size against
BMM350_MAX_DATA_LEN, any future raw or bulk read larger than 12 bytes would
overflow the 14-byte data->rx_buf.  Moving .max_raw_read to
bmm350_regmap_bus and rejecting val_size > BMM350_MAX_DATA_LEN in
bmm350_regmap_i2c_read() would avoid this.

[ ... ]

> +static int bmm350_q16_div(s64 numerator, s64 denominator, s64 *result)
> +{
> +	if (!denominator)
> +		return -ERANGE;
> +
> +	*result =3D div64_s64(numerator * BMM350_Q16_ONE, denominator);
> +	return 0;
> +}

[Severity: Low]
Can numerator * BMM350_Q16_ONE overflow s64 here?  With extreme or corrupted
OTP calibration values, bmm350_comp_axis() can divide by a tiny non-zero
denominator (such as 1) and pass an amplified value larger than
S64_MAX / BMM350_Q16_ONE into bmm350_comp_cross().

When bmm350_comp_cross() then calls bmm350_q16_div(), the multiplication
wraps around to a bogus result instead of returning -ERANGE.  Using
check_mul_overflow() would catch this cleanly.

[ ... ]

> +/* 100 Hz, two-sample averaging, and all three axes. */
> +static int bmm350_configure(struct bmm350_data *data)
> +{
> +	int ret;
> +
> +	ret =3D regmap_write(data->regmap, BMM350_REG_PMU_CMD_AGGR_SET,
> +			   FIELD_PREP(BMM350_AVG_MASK, BMM350_AVG_2) |
> +			   FIELD_PREP(BMM350_ODR_MASK, BMM350_ODR_100HZ));
> +	if (ret)
> +		return ret;
> +
> +	return regmap_write(data->regmap, BMM350_REG_PMU_CMD_AXIS_EN,
> +			    BMM350_AXIS_EN_ALL);
> +}

[Severity: Medium]
Does bmm350_configure() ever commit the staged ODR, averaging, and
axis-enable settings?  On the BMM350, PMU_CMD_AGGR_SET and PMU_CMD_AXIS_EN
are staging registers that only take effect after writing PMU_CMD_UPD_OAE
(0x02) to BMM350_REG_PMU_CMD; transitioning directly to normal mode via
bmm350_set_normal() leaves the chip at its reset default of 1-sample
averaging instead of BMM350_AVG_2.

In addition, bmm350_read_config() reads the staging register
BMM350_REG_PMU_CMD_AGGR_SET rather than the active PMU_CMD_STATUS_1 (0x08)
register, so in_magn_oversampling_ratio reports 2 even when the hardware is
still using 1-sample averaging.

[ ... ]

> +static int bmm350_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev =3D i2c_get_clientdata(to_i2c_client(dev));
> +	struct bmm350_data *data =3D iio_priv(indio_dev);
> +
> +	guard(mutex)(&data->lock);
> +
> +	return bmm350_set_normal(data);
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(bmm350_pm_ops, bmm350_suspend, bmm350_re=
sume);

[Severity: Medium]
Will bmm350_resume() leave the chip unconfigured or fail with -EIO after
power loss?  DEFINE_SIMPLE_DEV_PM_OPS() also wires bmm350_resume() to
hibernation .restore, and a system sleep state may cut the vdd and vddio
rails.

After a power-on reset, entering normal mode requires powering off OTP
(BMM350_OTP_CMD_PWR_OFF_OTP), running bmm350_magnetic_reset(), and
re-applying bmm350_configure() before bmm350_set_normal().

[ ... ]

> +static struct i2c_driver bmm350_driver =3D {
> +	.driver =3D {
> +		.name =3D "bmm350",
> +		.of_match_table =3D bmm350_of_match,
> +		.pm =3D &bmm350_pm_ops,
> +	},
> +	.probe =3D bmm350_probe,
> +	.id_table =3D bmm350_id,
> +};

[Severity: Low]
Should .pm use pm_sleep_ptr(&bmm350_pm_ops) here?  Taking the address
directly prevents the compiler from discarding the empty struct dev_pm_ops
when CONFIG_PM_SLEEP is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797947225.gi=
t.me@jakkapong.dev?part=3D2
