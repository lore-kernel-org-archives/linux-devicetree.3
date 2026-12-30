Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625020;
	b=eW/M56U2fH7uo54C8u17K3zzTT6vGkVXO95VZRftRY9vDqx3HFrSGzh+xqE/O2Ne6Yvz
	 9G3QvdtLCebvssRZDsYWI+m3wWn9aH6hOeRjY7qxJmu6s6G8lu4U1mtj/QcDRW1YNvLCe
	 49oSRHNOVF000pJUpCV/pyFgIJihxkRmVhTF2vhLHQzKkBT6hjCbdyLd+5kuc+FLtquix
	 ieb7g6FUYIz+vOPmdMAESPL2US1lH45QU+kTWXJtnPUEqWNjyBV8kblz/5AKgaPTgmJxl
	 Nr+8OzLjSONOgZS8QPugPf+NgnedFKqnRm4gvny7wcxW42mmFfk+NyfojwTstKVz3dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zxMS4J7b5b8XcpwCqRpcV0P4I+Sb7KjbM1mgUYlEfsQ=;
	b=zUdlqGhf/FL7llNOafP4a6/kX5+GHwCy7nFGC80zU7ABZO5CBZd4jbXXjlGm7SjZbuD3
	 3IdHWUPhSc/8d9r62fqGN5/UbyAiMcbJnpoDgt1ce3hKeyYztnZNYBYyFPymnienErThi
	 EaUWc9ke1NStlL/ciYLFgMZqoQVmyEdyGsRrBS448xM2Z0jjr+/ElT1sYilqgXCZAvF+O
	 cbmCX7hAmTuytGSkZLSqeLCLPKAdCrHmoZpxRqt8oNOFxZeWd7YtUi+OJ75sgXbNOqUSW
	 ZvBouQpM6eNCFZeGBDrd5GVtX2ZVUamSuP5LxVB/9WcBJuRhlcmQfX6nbswkHdEgZ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxU0cH+l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E09606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxU0cH+l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069161F000DA;
	Wed, 30 Dec 2026 10:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625020;
	bh=zxMS4J7b5b8XcpwCqRpcV0P4I+Sb7KjbM1mgUYlEfsQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RxU0cH+l4Gq/AIDVOmJHmZZJAQkdnKDuFeJZED6BHnpTWGFk/s2xMRRke5Jz+9SUw
	 7fHNqvLoVnJxcKHtGDpn+PXpBqaGNf2Kqeur7aj+z4WWn/s40/PxPrUW3GnoGvtxFe
	 7ZVIYnWiXV+N6ftnDLmaTd8yaVWP/DL7tl4ZYjY8V1kUGYRk6EKyTrLWk2+paHYYQn
	 xLuaayb/qu6HfbrgRN0shJWuUJXsKpgAgb/3P9hgv96KwOXSSVNw4l/TfR6SjXWSVN
	 g+6sAEyQ51PPgQKzmtOrrMqAmthJsyJG8E997RzcuTeZpMvByDaK6/H53EoaQn3CXZ
	 JZ13pDQI7qguw==
Message-ID: <sashiko-outbox-292663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] iio: magnetometer: Add Bosch BMM350 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230095035.33492-3-me@jakkapong.dev>
References: <20261230095035.33492-1-me@jakkapong.dev>
 <20261230095035.33492-3-me@jakkapong.dev>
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
Date: Wed, 30 Dec 2026 10:03:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iio: bmm350: bmm350_configure() omits UPD_OAE commit; reads
  staging reg
- [Medium] iio: bmm350: bmm350_resume() fails to reinitialize chip after
  power loss
- [Low] iio: bmm350: bmm350_load_otp() leaves OTP powered on after read
  failure
- [Low] iio: bmm350: unused BMM350_REG_CHIP_ID and BMM350_CHIP_ID macros
--

commit c9e684d5108db9fbd6c100493d78e06ab086fe4e
Author: Jakkapong Saksrisuwan <me@jakkapong.dev>

iio: magnetometer: Add Bosch BMM350 driver

This commit adds an IIO driver for the Bosch BMM350 three-axis I2C
magnetometer, supporting direct reads of X, Y, and Z with factory OTP
calibration at a fixed 100 Hz output data rate and two-sample averaging.

> diff --git a/drivers/iio/magnetometer/bmm350.c b/drivers/iio/magnetometer=
/bmm350.c
> new file mode 100644
> index 0000000000000..89039362b602f
> --- /dev/null
> +++ b/drivers/iio/magnetometer/bmm350.c
> @@ -0,0 +1,902 @@

[ ... ]

> +#define BMM350_REG_CHIP_ID			0x00
> +#define   BMM350_CHIP_ID			0x33

[Severity: Low]
Are BMM350_REG_CHIP_ID and BMM350_CHIP_ID still needed?  Neither macro is
referenced anywhere in the driver; if the chip ID check is intentionally
omitted, these can be dropped (or read after soft reset with a non-fatal
dev_info()/dev_warn() on mismatch).

[ ... ]

> +static int bmm350_load_otp(struct bmm350_data *data)
> +{
> +	u16 otp[BMM350_OTP_DATA_LENGTH];
> +	int ret;
> +
> +	for (unsigned int i =3D 0; i < BMM350_OTP_DATA_LENGTH; i++) {
> +		ret =3D bmm350_read_otp_word(data, i, &otp[i]);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	bmm350_update_comp(data, otp);
> +
> +	/* The boot phase ends by writing PWR_OFF_OTP (datasheet, OTP chapter).=
 */
> +	return regmap_write(data->regmap, BMM350_REG_OTP_CMD_REG,
> +			    BMM350_OTP_CMD_PWR_OFF_OTP);
> +}

[Severity: Low]
Should this error path still write BMM350_OTP_CMD_PWR_OFF_OTP before
returning?  If bmm350_read_otp_word() fails with an OTP error or timeout
on a board with always-on or shared supplies, probe unwinds without
powering off the OTP block.

[ ... ]

> +/* 100 Hz, two-sample averaging, and all three axes. */
> +static int bmm350_configure(struct bmm350_data *data)
> +{
> +	int ret;
> +
> +	ret =3D regmap_write(data->regmap, BMM350_REG_PMU_CMD_AGGR_SET,
> +			   FIELD_PREP(BMM350_AVG_MASK, BMM350_AVG_2) |
> +			   FIELD_PREP(BMM350_ODR_MASK, bmm350_odrs[ODR_100HZ].reg));
> +	if (ret)
> +		return ret;
> +
> +	return regmap_write(data->regmap, BMM350_REG_PMU_CMD_AXIS_EN,
> +			    BMM350_AXIS_EN_ALL);
> +}
> +
> +static int bmm350_init(struct bmm350_data *data)
> +{
> +	int ret;
> +
> +	ret =3D bmm350_soft_reset(data);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D bmm350_load_otp(data);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D bmm350_magnetic_reset(data);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D bmm350_configure(data);
> +	if (ret)
> +		return ret;
> +
> +	return bmm350_set_normal(data);
> +}

[Severity: Medium]
Does bmm350_configure() need to send BMM350_PMU_CMD_UPD_OAE to commit
these writes?  AGGR_SET and AXIS_EN are staging registers, so switching
straight to normal mode leaves the chip at its post-reset default of no
averaging rather than BMM350_AVG_2.

Separately, bmm350_read_config() reads back BMM350_REG_PMU_CMD_AGGR_SET
instead of the active status register PMU_CMD_STATUS_1 (0x08), so
in_magn_oversampling_ratio reports 2 even when averaging was not latched.

[ ... ]

> +static int bmm350_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev =3D dev_get_drvdata(dev);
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
As reported by Jonathan Cameron on v1 [1], can bmm350_resume() recover the
chip if power was lost during sleep or hibernation?  DEFINE_SIMPLE_DEV_PM_O=
PS
wires .restore to bmm350_resume(), and after a power-on reset the chip
returns to its OTP boot phase with default registers.

Calling only bmm350_set_normal() skips PWR_OFF_OTP, magnetic reset, and
bmm350_configure(), which can cause resume to fail with -EIO or leave the
magnetometer unconfigured.

[1] https://lore.kernel.org/r/20261222171549.3788bbd0@jic23-hlaptop

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095035.3349=
2-1-me@jakkapong.dev?part=3D2
